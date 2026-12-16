/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Algebra.Order.GroupWithZero.OrderIso
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Int
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Basic.Denumerable
public import Mathlib.Data.Finset.Lattice.Basic
public import Mathlib.Data.Int.Basic
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Order.Hom.Basic
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Algebra.Monoid.Defs
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
import Mathlib.Topology.CWComplex.Classical.Subcomplex
public import Mathlib.Topology.Closure
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle04
public import TopologyByExample.Spaces.General.Bundle02
import all TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.SeparationVariants

/-!
# `TopologyByExample.Theorems.General.Bundle01`

Consolidated from 26 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AbelianCog
section _Consolidated_001

/-!
# Specialisation in abelian groups of homeomorphisms

With open orbits and commuting homeomorphisms, a specialisation within
an orbit lifts to a specialisation in the compact-open topology. Continuity
of inversion then forces the original specialisation to be symmetric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem pointwise_specializes {f g : X ≃ₜ X} :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    f ⤳ g ↔ ∀ x, f x ⤳ g x := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hi : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  change f ⤳ g ↔ ∀ x, f x ⤳ g x
  rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi]
  rfl

private theorem restrict_to_orbit [OpenOrbitsSpace X] (x : X) (g : X ≃ₜ X) :
    ∃ f : X ≃ₜ X, f x = g x ∧ ∀ y, f y = y ∨ ∃ h : X ≃ₜ X, h x = y ∧ f y = g y := by
  classical
  let S := {y | ∃ h : X ≃ₜ X, h x = y}
  have ho : IsOpen S := OpenOrbitsSpace.out x
  have inv (e : X ≃ₜ X) {y} (hy : y ∈ S) : e y ∈ S := by
    obtain ⟨h, rfl⟩ := hy
    exact ⟨h.trans e, rfl⟩
  have hc : IsOpen Sᶜ := by
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    refine Filter.mem_of_superset ((OpenOrbitsSpace.out y).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_
    rintro _ ⟨h, rfl⟩ hz
    exact hy (by simpa using inv h.symm hz)
  let p (e : X ≃ₜ X) (y : X) := if y ∈ S then e y else y
  have cont (e : X ≃ₜ X) : Continuous (p e) := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hy : y ∈ S
    · apply (e.continuous.continuousAt (x := y)).congr
      filter_upwards [ho.mem_nhds hy] with z hz using (ite_eq_left hz).symm
    apply continuousAt_id.congr
    filter_upwards [hc.mem_nhds hy] with z hz using (ite_eq_right hz).symm
  have left (e : X ≃ₜ X) : Function.LeftInverse (p e.symm) (p e) := by
    intro y
    by_cases hy : y ∈ S
    · simp [p, hy, inv e hy]
    simp [p, hy]
  refine ⟨⟨⟨p g, p g.symm, left g, left g.symm⟩, cont _, cont _⟩,
    ite_eq_left (show x ∈ S from ⟨Homeomorph.refl X, rfl⟩), fun y ↦ ?_⟩
  by_cases hy : y ∈ S
  · obtain ⟨h, hh⟩ := hy
    exact .inr ⟨h, hh, ite_eq_left ⟨h, hh⟩⟩
  exact .inl (ite_eq_right hy)

/-- Open orbits, abelianness and continuous compact-open group operations
force symmetric specialisation. -/
theorem r0Space_of_openOrbits_abelian_compactOpenHomeoGroup [OpenOrbitsSpace X]
    [AbelianHomeomorphismGroup X] [CompactOpenHomeoGroup X] : R0Space X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨g, hg⟩ := h.mem_open (OpenOrbitsSpace.out y) ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨f, hf, hs⟩ := restrict_to_orbit y g
  have hspec : f ⤳ Homeomorph.refl X := by
    apply pointwise_specializes.mpr
    intro z
    rcases hs z with hz | ⟨k, rfl, hk⟩
    · rw [hz]
      exact specializes_rfl
    have he : g (k y) = k (g y) :=
      congrArg (fun e : X ≃ₜ X ↦ e y) (AbelianHomeomorphismGroup.out k g)
    rw [hk, he, hg]
    exact h.map k.continuous
  have back : f.symm x ⤳ x :=
    pointwise_specializes.mp (hspec.map CompactOpenHomeoGroup.continuous_symm) x
  have he : f.symm x = y := f.symm_apply_eq.mpr (hf.trans hg).symm
  rwa [he] at back

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.AlmostDisjointFamily
section _Consolidated_002

/-!
# Infinite maximal almost-disjoint families on the naturals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- An almost-disjoint family consists of infinite sets with finite pairwise intersections. -/
structure IsAlmostDisjointFamily (𝒜 : Set (Set ℕ)) : Prop where
  /-- Each member is infinite. -/
  infinite_members : ∀ A ∈ 𝒜, A.Infinite
  /-- Distinct members meet in a finite set. -/
  finite_inter : 𝒜.Pairwise fun A B => (A ∩ B).Finite

/-- A maximal almost-disjoint family meets every infinite set infinitely in some member. -/
structure IsMaximalAlmostDisjointFamily (𝒜 : Set (Set ℕ)) : Prop
    extends IsAlmostDisjointFamily 𝒜 where
  /-- Every infinite set has infinite intersection with a member. -/
  meets_infinite : ∀ B : Set ℕ, B.Infinite → ∃ A ∈ 𝒜, (A ∩ B).Infinite

/-- Every almost-disjoint family extends to a maximal almost-disjoint family. -/
theorem IsAlmostDisjointFamily.exists_maximal_extension {𝒮 : Set (Set ℕ)}
    (h𝒮 : IsAlmostDisjointFamily 𝒮) :
    ∃ 𝒜, 𝒮 ⊆ 𝒜 ∧ IsMaximalAlmostDisjointFamily 𝒜 := by
  classical
  have hbound : ∀ c ⊆ {𝒜 | IsAlmostDisjointFamily 𝒜},
      IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {𝒜 | IsAlmostDisjointFamily 𝒜}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    refine ⟨⋃₀ c, ?_, fun s hs => subset_sUnion_of_mem hs⟩
    constructor
    · intro A hA
      obtain ⟨s, hs, hAs⟩ := hA
      exact (hc hs).infinite_members A hAs
    · intro A hA B hB hAB
      obtain ⟨s, hs, hAs⟩ := hA
      obtain ⟨t, ht, hBt⟩ := hB
      rcases hchain.total hs ht with hst | hts
      · exact (hc ht).finite_inter (hst hAs) hBt hAB
      · exact (hc hs).finite_inter hAs (hts hBt) hAB
  obtain ⟨𝒜, hsub, hmax⟩ := zorn_subset_nonempty
    {𝒜 | IsAlmostDisjointFamily 𝒜} hbound 𝒮 h𝒮
  refine ⟨𝒜, hsub, hmax.1, ?_⟩
  intro B hB
  by_contra hn
  have hfin : ∀ A ∈ 𝒜, (A ∩ B).Finite := by
    intro A hA
    exact not_infinite.mp (fun hi => hn ⟨A, hA, hi⟩)
  have hins : IsAlmostDisjointFamily (insert B 𝒜) := by
    constructor
    · intro A hA
      rcases hA with rfl | hA
      · exact hB
      · exact hmax.1.infinite_members A hA
    · intro C hC D hD hCD
      rcases hC with rfl | hC <;> rcases hD with rfl | hD
      · exact (hCD rfl).elim
      · simpa only [inter_comm] using hfin D hD
      · exact hfin C hC
      · exact hmax.1.finite_inter hC hD hCD
  have hBA : B ∈ 𝒜 := hmax.2 hins (subset_insert B 𝒜) (mem_insert B 𝒜)
  exact hB (by simpa using hfin B hBA)

/-- One column of the standard pairing of pairs of naturals with naturals. -/
def natPairColumn (n : ℕ) : Set ℕ := range (Nat.pair n)

/-- Every pairing column is infinite. -/
theorem infinite_natPairColumn (n : ℕ) : (natPairColumn n).Infinite := by
  apply infinite_range_of_injective
  intro a b hab
  exact (Nat.pair_eq_pair.mp hab).2

/-- Distinct pairing columns are disjoint. -/
theorem disjoint_natPairColumn {m n : ℕ} (hmn : m ≠ n) :
    Disjoint (natPairColumn m) (natPairColumn n) := by
  apply disjoint_left.mpr
  rintro x ⟨a, rfl⟩ ⟨b, hb⟩
  exact hmn (Nat.pair_eq_pair.mp hb).1.symm

/-- The pairing columns form an infinite family. -/
theorem infinite_range_natPairColumn : (range natPairColumn).Infinite := by
  apply infinite_range_of_injective
  intro m n hmn
  by_contra hne
  have hd := disjoint_natPairColumn hne
  have hm : Nat.pair m 0 ∈ natPairColumn m := mem_range_self 0
  exact disjoint_left.mp hd hm (hmn ▸ hm)

/-- The pairing columns form an almost-disjoint family. -/
theorem almostDisjoint_natPairColumns : IsAlmostDisjointFamily (range natPairColumn) := by
  constructor
  · rintro A ⟨n, rfl⟩
    exact infinite_natPairColumn n
  · rintro A ⟨m, rfl⟩ B ⟨n, rfl⟩ hmn
    have hd := disjoint_natPairColumn (fun h => hmn (congrArg natPairColumn h))
    rw [hd.inter_eq]
    exact finite_empty

/-- There exists an infinite maximal almost-disjoint family on the naturals. -/
theorem exists_infinite_maximalAlmostDisjointFamily :
    ∃ 𝒜 : Set (Set ℕ), 𝒜.Infinite ∧ IsMaximalAlmostDisjointFamily 𝒜 := by
  obtain ⟨𝒜, hsub, h𝒜⟩ := almostDisjoint_natPairColumns.exists_maximal_extension
  exact ⟨𝒜, infinite_range_natPairColumn.mono hsub, h𝒜⟩

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.AlmostDisjointnessPrinciples
section _Consolidated_003

/-!
# Almost disjointness principles and Q-space cardinals

We formalise the core ZFC theorems of V. de O. Rodrigues (*Almost Disjointness Principles and
Q-Space Cardinals*, arXiv:2605.11326):

* `exists_almostDisjoint_refinement` (Theorem 2.1): every family `(a_i : i ∈ I)` of infinite
  subsets of `ℕ` with `#I < 𝔠` admits a pairwise almost disjoint refinement `(a'_i : i ∈ I)`
  with each `a'_i ⊆ a_i` infinite.
* `adp_eq_dp` (Theorem 2.2, settling Problem 12 of Banakh–Bazylevych): in ZFC, `adp = dp`.
* `adp2_eq_ap` (Theorem 2.3): in ZFC, `adp₂ = ap`.
* `isGδ_diagonal_of_secondCountable_urysohn` (Lemma 4.3): every second-countable Urysohn space
  has a `G_δ`-diagonal.

## References

* V. de O. Rodrigues, *Almost Disjointness Principles and Q-Space Cardinals*,
  arXiv:2605.11326 (2026), preprint, Theorems 2.1–2.3 and Lemma 4.3.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.AlmostDisjointnessPrinciples

/-- Two subsets of `ℕ` are almost disjoint if their intersection is finite. -/
def AlmostDisjoint (a b : Set ℕ) : Prop := (a ∩ b).Finite

/-- Two families of subsets of `ℕ` are orthogonal (`A ⊥ B`) if every `a ∈ A` and `b ∈ B` are
almost disjoint. -/
def FamilyOrthogonal (A B : Set (Set ℕ)) : Prop :=
  ∀ a ∈ A, ∀ b ∈ B, AlmostDisjoint a b

/-- A family `A` is an almost disjoint family on `ℕ` if its members are infinite and pairwise
almost disjoint. -/
def IsADFamily (A : Set (Set ℕ)) : Prop :=
  (∀ a ∈ A, a.Infinite) ∧ A.Pairwise AlmostDisjoint

/-- `A` is weakly separated from `B` if some `X ⊆ ℕ` meets every `a ∈ A` infinitely and every
`b ∈ B` finitely. -/
def WeaklySeparated (A B : Set (Set ℕ)) : Prop :=
  ∃ X : Set ℕ, (∀ a ∈ A, (a ∩ X).Infinite) ∧ (∀ b ∈ B, (b ∩ X).Finite)

/-- The cardinal `dp`: least cardinality of `A ∪ B` for families `A, B ⊆ [ℕ]^{ℵ₀}` with `A ⊥ B`
such that `A` is not weakly separated from `B`. -/
def dp : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A B : Set (Set ℕ),
    (∀ a ∈ A, a.Infinite) ∧ (∀ b ∈ B, b.Infinite) ∧
    FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧ #(A ∪ B : Set (Set ℕ)) = κ}

/-- The cardinal `adp`: same as `dp`, requiring `A` to be an almost disjoint family. -/
def adp : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A B : Set (Set ℕ),
    IsADFamily A ∧ (∀ b ∈ B, b.Infinite) ∧
    FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧ #(A ∪ B : Set (Set ℕ)) = κ}

/-- The cardinal `adp₂`: same as `dp`, requiring `B` to be an almost disjoint family. -/
def adp2 : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A B : Set (Set ℕ),
    (∀ a ∈ A, a.Infinite) ∧ IsADFamily B ∧
    FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧ #(A ∪ B : Set (Set ℕ)) = κ}

/-- The cardinal `ap`: same as `dp`, requiring `A ∪ B` to be an almost disjoint family. -/
def ap : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A B : Set (Set ℕ),
    IsADFamily (A ∪ B) ∧ FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧
    #(A ∪ B : Set (Set ℕ)) = κ}

/-! ### An almost disjoint family of size `𝔠` inside any infinite subset of `ℕ` -/

/-- The branch of finite prefixes of `x : ℕ → Bool` inside `List Bool`. -/
def branchSet (x : ℕ → Bool) : Set (List Bool) :=
  Set.range fun n : ℕ ↦ List.ofFn (fun i : Fin n ↦ x i.val)

theorem branchSet_infinite (x : ℕ → Bool) : (branchSet x).Infinite := by
  refine Set.infinite_range_of_injective fun m n hmn ↦ ?_
  have hlen := congrArg List.length hmn
  simpa using hlen

theorem branchSet_almostDisjoint {x y : ℕ → Bool} (hxy : x ≠ y) :
    (branchSet x ∩ branchSet y).Finite := by
  have hex : ∃ k, x k ≠ y k := by
    by_contra h
    push Not at h
    exact hxy (funext h)
  obtain ⟨k, hk⟩ := hex
  refine ((Set.finite_lt_nat (k + 1)).image (fun n ↦ List.ofFn (fun i : Fin n ↦ x i.val))).subset ?_
  rintro l ⟨⟨m, rfl⟩, ⟨n, hn⟩⟩
  have hmn : m = n := by
    have := congrArg List.length hn
    simpa using this.symm
  subst hmn
  have hmk : m < k + 1 := by
    by_contra hge
    have hkm : k < m := by omega
    have hget := congrArg (fun u : List Bool ↦ u[k]?) hn
    simp [hkm] at hget
    exact hk hget.symm
  exact ⟨m, hmk, rfl⟩

/-- Every infinite subset `a ⊆ ℕ` contains an almost disjoint family of cardinality `𝔠`
indexed by `ℕ → Bool`. -/
theorem exists_ad_family_continuum_subset {a : Set ℕ} (ha : a.Infinite) :
    ∃ b : (ℕ → Bool) → Set ℕ,
      (∀ x, b x ⊆ a ∧ (b x).Infinite) ∧
      ∀ x y, x ≠ y → AlmostDisjoint (b x) (b y) := by
  have : Infinite a := ha.to_subtype
  have : Infinite (List Bool) := Infinite.of_injective (fun n : ℕ ↦ List.replicate n false)
    (fun m n h ↦ by simpa using congrArg List.length h)
  have hmkL : #(List Bool) = ℵ₀ :=
    le_antisymm (Cardinal.mk_le_aleph0) (Cardinal.aleph0_le_mk (List Bool))
  have hmkA : #a = ℵ₀ :=
    le_antisymm (Cardinal.mk_le_aleph0_iff.mpr (Set.to_countable a)) (Cardinal.aleph0_le_mk a)
  let e : List Bool ≃ a := Classical.choice (Cardinal.eq.mp (hmkL.trans hmkA.symm))
  let b : (ℕ → Bool) → Set ℕ := fun x ↦ Subtype.val '' (e '' branchSet x)
  refine ⟨b, ?_, ?_⟩
  · intro x
    refine ⟨?_, ?_⟩
    · rintro _ ⟨u, -, rfl⟩
      exact u.property
    · exact ((branchSet_infinite x).image e.injective.injOn).image Subtype.val_injective.injOn
  · intro x y hxy
    have hfin := branchSet_almostDisjoint hxy
    have hinj : Function.Injective (fun l : List Bool ↦ (e l).val) :=
      Subtype.val_injective.comp e.injective
    have heq : b x ∩ b y = (fun l : List Bool ↦ (e l).val) '' (branchSet x ∩ branchSet y) := by
      ext m
      simp only [b, mem_inter_iff, mem_image]
      constructor
      · rintro ⟨⟨u, ⟨l₁, hl₁, rfl⟩, rfl⟩, ⟨v, ⟨l₂, hl₂, rfl⟩, hv⟩⟩
        have hl : l₁ = l₂ := hinj hv.symm
        subst hl
        exact ⟨l₁, ⟨hl₁, hl₂⟩, rfl⟩
      · rintro ⟨l, ⟨hl₁, hl₂⟩, rfl⟩
        exact ⟨⟨e l, ⟨l, hl₁, rfl⟩, rfl⟩, ⟨e l, ⟨l, hl₂, rfl⟩, rfl⟩⟩
    change (b x ∩ b y).Finite
    rw [heq]
    exact hfin.image _

/-- Every infinite subset `a ⊆ ℕ` contains an almost disjoint family indexed by any type `ι`
of cardinality at most `𝔠`. -/
theorem exists_ad_family_subset {ι : Type} (hι : #ι ≤ Cardinal.continuum)
    {a : Set ℕ} (ha : a.Infinite) :
    ∃ b : ι → Set ℕ,
      (∀ ξ, b ξ ⊆ a ∧ (b ξ).Infinite) ∧
      ∀ ξ η, ξ ≠ η → AlmostDisjoint (b ξ) (b η) := by
  have hmkB : #(ℕ → Bool) = Cardinal.continuum := by
    simp [Cardinal.two_power_aleph0]
  have hle : #ι ≤ #(ℕ → Bool) := hι.trans_eq hmkB.symm
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp hle
  obtain ⟨b, hb_sub, hb_ad⟩ := exists_ad_family_continuum_subset ha
  exact ⟨fun ξ ↦ b (f ξ), fun ξ ↦ hb_sub (f ξ), fun ξ η hne ↦ hb_ad _ _ (f.injective.ne hne)⟩

/-- **Theorem 2.1** of Rodrigues (`arXiv:2605.11326`):
Every family `(a_i : i ∈ I)` of infinite subsets of `ℕ` with `#I < 𝔠` admits a pairwise almost
disjoint refinement `(a'_i : i ∈ I)` with each `a'_i ⊆ a_i` infinite. -/
theorem exists_almostDisjoint_refinement {I : Type} (hI : #I < Cardinal.continuum)
    (a : I → Set ℕ) (ha : ∀ i, (a i).Infinite) :
    ∃ a' : I → Set ℕ,
      (∀ i, a' i ⊆ a i ∧ (a' i).Infinite) ∧
      ∀ i j, i ≠ j → AlmostDisjoint (a' i) (a' j) := by
  classical
  let lam : Cardinal.{0} := max ℵ₀ #I
  have hlam_inf : ℵ₀ ≤ lam := le_max_left _ _
  have hlam_lt : lam < Cardinal.continuum := max_lt Cardinal.aleph0_lt_continuum hI
  have hsucc_le : Order.succ lam ≤ Cardinal.continuum := Order.succ_le_of_lt hlam_lt
  let : LinearOrder I := linearOrderOfSTO WellOrderingRel
  have hwf : WellFounded ((· < ·) : I → I → Prop) :=
    (inferInstance : IsWellOrder I WellOrderingRel).wf
  let LamPlus : Type := (Order.succ lam).ord.ToType
  have hmkLamPlus : #LamPlus = Order.succ lam := by simp [LamPlus]
  have had : ∀ α : I, ∃ b : LamPlus → Set ℕ,
      (∀ ξ, b ξ ⊆ a α ∧ (b ξ).Infinite) ∧
      ∀ ξ η, ξ ≠ η → AlmostDisjoint (b ξ) (b η) :=
    fun α ↦ exists_ad_family_subset (hmkLamPlus.le.trans hsucc_le) (ha α)
  choose b hb_sub hb_ad using had
  let good (β α : I) : Set LamPlus := {ξ : LamPlus | ¬ AlmostDisjoint (b β ξ) (a α)}
  have hgood_self : ∀ α : I, #(good α α) = Order.succ lam := by
    intro α
    have heq : good α α = Set.univ := by
      ext ξ
      simp only [good, mem_ofPred_eq, mem_univ, iff_true, AlmostDisjoint]
      have hsub := (hb_sub α ξ).1
      rw [Set.inter_eq_left.mpr hsub]
      exact (hb_sub α ξ).2
    rw [heq, Cardinal.mk_univ, hmkLamPlus]
  have hFne : ∀ α : I, {β : I | β ≤ α ∧ #(good β α) = Order.succ lam}.Nonempty :=
    fun α ↦ ⟨α, le_rfl, hgood_self α⟩
  let F : I → I := fun α ↦ hwf.min _ (hFne α)
  have hF_le : ∀ α, F α ≤ α := fun α ↦ (hwf.min_mem _ (hFne α)).1
  have hF_card : ∀ α, #(good (F α) α) = Order.succ lam := fun α ↦ (hwf.min_mem _ (hFne α)).2
  have hF_min : ∀ α β, β < F α → #(good β α) < Order.succ lam := by
    intro α β hlt
    have hnot : β ∉ {γ : I | γ ≤ α ∧ #(good γ α) = Order.succ lam} :=
      fun hmem ↦ hwf.not_lt_min _ hmem hlt
    have hle : #(good β α) ≤ Order.succ lam := (Cardinal.mk_set_le _).trans_eq hmkLamPlus
    exact lt_of_le_of_ne hle fun heq ↦ hnot ⟨hlt.le.trans (hF_le α), heq⟩
  let Y : Set LamPlus := ⋃ p : {p : I × I // p.2 < F p.1}, good p.val.2 p.val.1
  have hY_le : #Y ≤ lam := by
    have h1 : #Y ≤ Cardinal.sum (fun p : {p : I × I // p.2 < F p.1} ↦ #(good p.val.2 p.val.1)) :=
      Cardinal.mk_iUnion_le_sum_mk
    have h2 : ∀ p : {p : I × I // p.2 < F p.1}, #(good p.val.2 p.val.1) ≤ lam :=
      fun p ↦ Order.le_of_lt_succ (hF_min p.val.1 p.val.2 p.property)
    have h3 : Cardinal.sum (fun p : {p : I × I // p.2 < F p.1} ↦ #(good p.val.2 p.val.1)) ≤
        #{p : I × I // p.2 < F p.1} * lam := by
      calc Cardinal.sum (fun p : {p : I × I // p.2 < F p.1} ↦ #(good p.val.2 p.val.1))
          ≤ Cardinal.sum (fun _p : {p : I × I // p.2 < F p.1} ↦ lam) := Cardinal.sum_le_sum _ _ h2
        _ = #{p : I × I // p.2 < F p.1} * lam := by simp [Cardinal.sum_const]
    have h4 : #{p : I × I // p.2 < F p.1} ≤ lam := by
      calc #{p : I × I // p.2 < F p.1}
          ≤ #(I × I) := Cardinal.mk_subtype_le _
        _ = #I * #I := by simp [Cardinal.mk_prod]
        _ ≤ lam * lam := mul_le_mul' (le_max_right _ _) (le_max_right _ _)
        _ = lam := Cardinal.mul_eq_self hlam_inf
    calc #Y ≤ #{p : I × I // p.2 < F p.1} * lam := h1.trans h3
      _ ≤ lam * lam := mul_le_mul' h4 le_rfl
      _ = lam := Cardinal.mul_eq_self hlam_inf
  have hdiff_card : ∀ α : I, #(good (F α) α \ Y : Set LamPlus) = Order.succ lam := by
    intro α
    apply le_antisymm
    · exact (Cardinal.mk_subtype_mono Set.sdiff_subset).trans_eq (hF_card α)
    · by_contra hlt
      push Not at hlt
      have hsub : good (F α) α ⊆ (good (F α) α \ Y) ∪ Y := fun x hx ↦ by
        by_cases hxY : x ∈ Y
        · exact Or.inr hxY
        · exact Or.inl ⟨hx, hxY⟩
      have hle : #(good (F α) α) ≤ #(good (F α) α \ Y : Set LamPlus) + #Y :=
        (Cardinal.mk_subtype_mono hsub).trans (Cardinal.mk_union_le _ _)
      rw [hF_card α] at hle
      have hlt1 : #(good (F α) α \ Y : Set LamPlus) ≤ lam := Order.le_of_lt_succ hlt
      have hsum : lam + lam = lam := Cardinal.add_eq_self hlam_inf
      exact not_lt_of_ge (hle.trans ((add_le_add hlt1 hY_le).trans_eq hsum)) (Order.lt_succ lam)
  have hstep : ∀ δ : I, ∀ prev : ∀ γ, γ < δ → LamPlus,
      ∃ ξ : LamPlus, ξ ∈ good (F δ) δ \ Y ∧ ∀ γ (hγ : γ < δ), prev γ hγ ≠ ξ := by
    intro δ prev
    let used : Set LamPlus := Set.range fun γ : {γ : I // γ < δ} ↦ prev γ.val γ.property
    have hused_le : #used ≤ lam :=
      (Cardinal.mk_range_le).trans ((Cardinal.mk_subtype_le _).trans (le_max_right _ _))
    have hne : ((good (F δ) δ \ Y) \ used).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
      have hle := (Cardinal.mk_subtype_mono hempty).trans hused_le
      rw [hdiff_card δ] at hle
      exact not_lt_of_ge hle (Order.lt_succ lam)
    obtain ⟨ξ, hξ1, hξ2⟩ := hne
    refine ⟨ξ, hξ1, fun γ hγ heq ↦ hξ2 ⟨⟨γ, hγ⟩, heq⟩⟩
  let stepFn : ∀ δ : I, (∀ γ, γ < δ → LamPlus) → LamPlus := fun δ prev ↦ (hstep δ prev).choose
  let G : I → LamPlus := hwf.fix stepFn
  have hG_mem : ∀ δ : I, G δ ∈ good (F δ) δ \ Y := fun δ ↦ by
    change hwf.fix stepFn δ ∈ good (F δ) δ \ Y
    rw [hwf.fix_eq]
    exact (hstep δ _).choose_spec.1
  have hG_inj : Function.Injective G := by
    intro δ γ hEq
    rcases lt_trichotomy δ γ with hlt | rfl | hgt
    · exfalso
      have hspec : G δ ≠ stepFn γ (fun x _ ↦ G x) :=
        (hstep γ (fun x _ ↦ G x)).choose_spec.2 δ hlt
      have hfix : stepFn γ (fun x _ ↦ G x) = G γ := (hwf.fix_eq stepFn γ).symm
      exact hspec (hEq.trans hfix.symm)
    · rfl
    · exfalso
      have hspec : G γ ≠ stepFn δ (fun x _ ↦ G x) :=
        (hstep δ (fun x _ ↦ G x)).choose_spec.2 γ hgt
      have hfix : stepFn δ (fun x _ ↦ G x) = G δ := (hwf.fix_eq stepFn δ).symm
      exact hspec (hEq.symm.trans hfix.symm)
  refine ⟨fun δ ↦ a δ ∩ b (F δ) (G δ), ?_, ?_⟩
  · intro δ
    refine ⟨Set.inter_subset_left, ?_⟩
    have hnotAD : ¬ (b (F δ) (G δ) ∩ a δ).Finite := (hG_mem δ).1
    dsimp only
    rwa [Set.inter_comm]
  · intro δ γ hne
    rcases lt_trichotomy (F δ) (F γ) with hlt | heq | hgt
    · have hnotY : G δ ∉ Y := (hG_mem δ).2
      have hAD : AlmostDisjoint (b (F δ) (G δ)) (a γ) := by
        by_contra hnot
        exact hnotY (Set.mem_iUnion.mpr ⟨⟨(γ, F δ), hlt⟩, hnot⟩)
      exact hAD.subset fun x hx ↦ ⟨hx.1.2, hx.2.1⟩
    · have hGne : G δ ≠ G γ := hG_inj.ne hne
      have hAD : AlmostDisjoint (b (F δ) (G δ)) (b (F δ) (G γ)) := hb_ad (F δ) _ _ hGne
      change ((a δ ∩ b (F δ) (G δ)) ∩ (a γ ∩ b (F γ) (G γ))).Finite
      rw [← heq]
      exact hAD.subset fun x hx ↦ ⟨hx.1.2, hx.2.2⟩
    · have hnotY : G γ ∉ Y := (hG_mem γ).2
      have hAD : AlmostDisjoint (b (F γ) (G γ)) (a δ) := by
        by_contra hnot
        exact hnotY (Set.mem_iUnion.mpr ⟨⟨(δ, F γ), hgt⟩, hnot⟩)
      exact hAD.subset fun x hx ↦ ⟨hx.2.2, hx.1.1⟩

/-! ### Nonemptiness, continuum upper bound, and the equalities `adp = dp` and `adp₂ = ap` -/

/-- There exist orthogonal subfamilies `A, B` of a continuum-sized AD family with `A ∪ B` of size
`𝔠` such that `A` is not weakly separated from `B`. -/
theorem exists_unseparated_ad_pair_continuum :
    ∃ A B : Set (Set ℕ),
      IsADFamily (A ∪ B) ∧ FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧
      #(A ∪ B : Set (Set ℕ)) = Cardinal.continuum := by
  obtain ⟨b, hb_sub, hb_ad⟩ := exists_ad_family_continuum_subset Set.infinite_univ
  have hb_inj : Function.Injective b := by
    intro x y hxy
    by_contra hne
    have hfin : (b x ∩ b y).Finite := hb_ad x y hne
    rw [hxy, Set.inter_self] at hfin
    exact (hb_sub y).2 hfin
  let M : Set (Set ℕ) := Set.range b
  have hM_ad : IsADFamily M := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact (hb_sub x).2
    · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
      exact hb_ad x y (fun h ↦ hne (congrArg b h))
  have hM_card : #M = Cardinal.continuum := by
    rw [Cardinal.mk_range_eq b hb_inj]
    simp [Cardinal.two_power_aleph0]
  have hex : ∃ A : Set (Set ℕ), A ⊆ M ∧ ¬ WeaklySeparated A (M \ A) := by
    by_contra hall
    push Not at hall
    have hchoose : ∀ A : Set M, ∃ X : Set ℕ,
        (∀ a ∈ Subtype.val '' A, (a ∩ X).Infinite) ∧
        (∀ c ∈ M \ (Subtype.val '' A), (c ∩ X).Finite) :=
      fun A ↦ hall (Subtype.val '' A) (Subtype.coe_image_subset M A)
    choose φ hφ1 hφ2 using hchoose
    have hφ_inj : Function.Injective φ := by
      intro A₁ A₂ hEq
      ext m
      constructor
      · intro hm
        by_contra hm2
        have hinf : (m.val ∩ φ A₁).Infinite := hφ1 A₁ m.val ⟨m, hm, rfl⟩
        have hfin : (m.val ∩ φ A₂).Finite := hφ2 A₂ m.val ⟨m.property, fun ⟨m', hm', heq⟩ ↦
          hm2 (Subtype.ext heq ▸ hm')⟩
        rw [hEq] at hinf
        exact hinf hfin
      · intro hm
        by_contra hm1
        have hinf : (m.val ∩ φ A₂).Infinite := hφ1 A₂ m.val ⟨m, hm, rfl⟩
        have hfin : (m.val ∩ φ A₁).Finite := hφ2 A₁ m.val ⟨m.property, fun ⟨m', hm', heq⟩ ↦
          hm1 (Subtype.ext heq ▸ hm')⟩
        rw [hEq] at hfin
        exact hinf hfin
    have hle : #(Set M) ≤ #(Set ℕ) := Cardinal.mk_le_of_injective hφ_inj
    rw [Cardinal.mk_set, hM_card, Cardinal.mk_set, Cardinal.mk_nat,
      Cardinal.two_power_aleph0] at hle
    exact not_lt_of_ge hle (Cardinal.cantor Cardinal.continuum)
  obtain ⟨A, hAM, hnotws⟩ := hex
  have hunion : A ∪ (M \ A) = M := Set.union_sdiff_cancel hAM
  refine ⟨A, M \ A, ?_, ?_, hnotws, ?_⟩
  · rwa [hunion]
  · intro a ha c hc
    exact hM_ad.2 (hAM ha) hc.1 (fun h ↦ hc.2 (h ▸ ha))
  · rw [hunion, hM_card]

theorem ap_le_continuum : ap ≤ Cardinal.continuum :=
  csInf_le (OrderBot.bddBelow _) exists_unseparated_ad_pair_continuum

theorem adp_le_ap : adp ≤ ap := by
  refine le_csInf ⟨Cardinal.continuum, exists_unseparated_ad_pair_continuum⟩ ?_
  rintro κ ⟨A, B, hAD, horth, hnotws, hcard⟩
  refine csInf_le (OrderBot.bddBelow _) ⟨A, B, ?_, ?_, horth, hnotws, hcard⟩
  · exact ⟨fun a ha ↦ hAD.1 a (Or.inl ha), hAD.2.mono Set.subset_union_left⟩
  · exact fun b hb ↦ hAD.1 b (Or.inr hb)

theorem adp_le_continuum : adp ≤ Cardinal.continuum :=
  adp_le_ap.trans ap_le_continuum

theorem dp_le_adp : dp ≤ adp := by
  obtain ⟨A, B, hAD, horth, hnotws, hcard⟩ := exists_unseparated_ad_pair_continuum
  refine le_csInf ⟨Cardinal.continuum, A, B,
    ⟨fun a ha ↦ hAD.1 a (Or.inl ha), hAD.2.mono Set.subset_union_left⟩,
    fun b hb ↦ hAD.1 b (Or.inr hb), horth, hnotws, hcard⟩ ?_
  rintro κ ⟨A', B', hA', hB', horth', hnotws', hcard'⟩
  exact csInf_le (OrderBot.bddBelow _) ⟨A', B', hA'.1, hB', horth', hnotws', hcard'⟩

theorem adp2_le_ap : adp2 ≤ ap := by
  refine le_csInf ⟨Cardinal.continuum, exists_unseparated_ad_pair_continuum⟩ ?_
  rintro κ ⟨A, B, hAD, horth, hnotws, hcard⟩
  refine csInf_le (OrderBot.bddBelow _) ⟨A, B, ?_, ?_, horth, hnotws, hcard⟩
  · exact fun a ha ↦ hAD.1 a (Or.inl ha)
  · exact ⟨fun b hb ↦ hAD.1 b (Or.inr hb), hAD.2.mono Set.subset_union_right⟩

/-- **Theorem 2.2** of Rodrigues (`arXiv:2605.11326`, settling Problem 12 of Banakh–Bazylevych):
In ZFC, `adp = dp`. -/
theorem adp_eq_dp : adp = dp := by
  classical
  apply le_antisymm _ dp_le_adp
  obtain ⟨A₀, B₀, hAD₀, horth₀, hnotws₀, hcard₀⟩ := exists_unseparated_ad_pair_continuum
  refine le_csInf ⟨Cardinal.continuum, A₀, B₀,
    fun a ha ↦ hAD₀.1 a (Or.inl ha), fun b hb ↦ hAD₀.1 b (Or.inr hb), horth₀, hnotws₀, hcard₀⟩ ?_
  rintro κ ⟨A, B, hA, hB, horth, hnotws, rfl⟩
  by_contra hlt
  push Not at hlt
  have hA_lt : #A < Cardinal.continuum :=
    (Cardinal.mk_subtype_mono Set.subset_union_left).trans_lt (hlt.trans_le adp_le_continuum)
  obtain ⟨a', ha'_sub, ha'_ad⟩ := exists_almostDisjoint_refinement hA_lt
    (fun a : A ↦ a.val) (fun a ↦ hA a.val a.property)
  let A' : Set (Set ℕ) := Set.range a'
  have hA'_ad : IsADFamily A' := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact (ha'_sub x).2
    · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
      exact ha'_ad x y (fun h ↦ hne (congrArg a' h))
  have hA'_orth : FamilyOrthogonal A' B := by
    rintro _ ⟨x, rfl⟩ b hb
    exact (horth x.val x.property b hb).subset (Set.inter_subset_inter_left b (ha'_sub x).1)
  have hA'_notws : ¬ WeaklySeparated A' B := by
    rintro ⟨X, hX1, hX2⟩
    refine hnotws ⟨X, ?_, hX2⟩
    intro a ha
    exact (hX1 (a' ⟨a, ha⟩) ⟨⟨a, ha⟩, rfl⟩).mono (Set.inter_subset_inter_left X (ha'_sub ⟨a, ha⟩).1)
  have hcard_le : #(A' ∪ B : Set (Set ℕ)) ≤ #(A ∪ B : Set (Set ℕ)) := by
    have hsurj : Function.Surjective (fun p : (A ∪ B : Set (Set ℕ)) ↦
        if hp : p.val ∈ A then
          (⟨a' ⟨p.val, hp⟩, Or.inl ⟨⟨p.val, hp⟩, rfl⟩⟩ : (A' ∪ B : Set (Set ℕ)))
        else ⟨p.val, Or.inr (p.property.resolve_left hp)⟩) := by
      rintro ⟨s, ⟨x, rfl⟩ | hsB⟩
      · refine ⟨⟨x.val, Or.inl x.property⟩, ?_⟩
        simp [x.property]
      · by_cases hsA : s ∈ A
        · exfalso
          exact (hB s hsB) ((horth s hsA s hsB).subset (by simp))
        · refine ⟨⟨s, Or.inr hsB⟩, ?_⟩
          simp [hsA]
    exact Cardinal.mk_le_of_surjective hsurj
  have hle_adp : adp ≤ #(A' ∪ B : Set (Set ℕ)) :=
    csInf_le (OrderBot.bddBelow _) ⟨A', B, hA'_ad, hB, hA'_orth, hA'_notws, rfl⟩
  exact not_lt_of_ge (hle_adp.trans hcard_le) hlt

/-- **Theorem 2.3** of Rodrigues (`arXiv:2605.11326`):
In ZFC, `adp₂ = ap`. -/
theorem adp2_eq_ap : adp2 = ap := by
  classical
  apply le_antisymm adp2_le_ap
  obtain ⟨A₀, B₀, hAD₀, horth₀, hnotws₀, hcard₀⟩ := exists_unseparated_ad_pair_continuum
  refine le_csInf ⟨Cardinal.continuum, A₀, B₀,
    fun a ha ↦ hAD₀.1 a (Or.inl ha),
    ⟨fun b hb ↦ hAD₀.1 b (Or.inr hb), hAD₀.2.mono Set.subset_union_right⟩,
    horth₀, hnotws₀, hcard₀⟩ ?_
  rintro κ ⟨A, B, hA, hB, horth, hnotws, rfl⟩
  by_contra hlt
  push Not at hlt
  have hA_lt : #A < Cardinal.continuum :=
    (Cardinal.mk_subtype_mono Set.subset_union_left).trans_lt (hlt.trans_le ap_le_continuum)
  obtain ⟨a', ha'_sub, ha'_ad⟩ := exists_almostDisjoint_refinement hA_lt
    (fun a : A ↦ a.val) (fun a ↦ hA a.val a.property)
  let A' : Set (Set ℕ) := Set.range a'
  have hA'_orth : FamilyOrthogonal A' B := by
    rintro _ ⟨x, rfl⟩ b hb
    exact (horth x.val x.property b hb).subset (Set.inter_subset_inter_left b (ha'_sub x).1)
  have hAD_union : IsADFamily (A' ∪ B) := by
    refine ⟨?_, ?_⟩
    · rintro s (⟨x, rfl⟩ | hsB)
      · exact (ha'_sub x).2
      · exact hB.1 s hsB
    · rintro s (⟨x, rfl⟩ | hsB) t (⟨y, rfl⟩ | htB) hne
      · exact ha'_ad x y (fun h ↦ hne (congrArg a' h))
      · exact hA'_orth _ ⟨x, rfl⟩ t htB
      · rw [AlmostDisjoint, Set.inter_comm]
        exact hA'_orth _ ⟨y, rfl⟩ s hsB
      · exact hB.2 hsB htB hne
  have hA'_notws : ¬ WeaklySeparated A' B := by
    rintro ⟨X, hX1, hX2⟩
    refine hnotws ⟨X, ?_, hX2⟩
    intro a ha
    exact (hX1 (a' ⟨a, ha⟩) ⟨⟨a, ha⟩, rfl⟩).mono (Set.inter_subset_inter_left X (ha'_sub ⟨a, ha⟩).1)
  have hcard_le : #(A' ∪ B : Set (Set ℕ)) ≤ #(A ∪ B : Set (Set ℕ)) := by
    have hsurj : Function.Surjective (fun p : (A ∪ B : Set (Set ℕ)) ↦
        if hp : p.val ∈ A then
          (⟨a' ⟨p.val, hp⟩, Or.inl ⟨⟨p.val, hp⟩, rfl⟩⟩ : (A' ∪ B : Set (Set ℕ)))
        else ⟨p.val, Or.inr (p.property.resolve_left hp)⟩) := by
      rintro ⟨s, ⟨x, rfl⟩ | hsB⟩
      · refine ⟨⟨x.val, Or.inl x.property⟩, ?_⟩
        simp [x.property]
      · by_cases hsA : s ∈ A
        · exfalso
          exact (hB.1 s hsB) ((horth s hsA s hsB).subset (by simp))
        · refine ⟨⟨s, Or.inr hsB⟩, ?_⟩
          simp [hsA]
    exact Cardinal.mk_le_of_surjective hsurj
  have hle_ap : ap ≤ #(A' ∪ B : Set (Set ℕ)) :=
    csInf_le (OrderBot.bddBelow _) ⟨A', B, hAD_union, hA'_orth, hA'_notws, rfl⟩
  exact not_lt_of_ge (hle_ap.trans hcard_le) hlt

/-! ### Second-countable Urysohn spaces have a `G_δ`-diagonal (Lemma 4.3) -/

/-- **Lemma 4.3** of Rodrigues (`arXiv:2605.11326`):
Every second-countable Urysohn space has a `G_δ`-diagonal. -/
theorem isGδ_diagonal_of_secondCountable_urysohn (X : Type*) [TopologicalSpace X]
    [SecondCountableTopology X] [T25Space X] :
    IsGδ (Set.diagonal X) := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis X
  let P : Set (Set X × Set X) := {p ∈ B ×ˢ B | Disjoint (closure p.1) (closure p.2)}
  have hPc : P.Countable := (hBc.prod hBc).mono (Set.sep_subset (B ×ˢ B) _)
  let W : P → Set (X × X) := fun p ↦
    ((closure p.val.1)ᶜ ×ˢ (closure p.val.1)ᶜ) ∪ ((closure p.val.2)ᶜ ×ˢ (closure p.val.2)ᶜ)
  have hWo : ∀ p : P, IsOpen (W p) := fun p ↦
    (isClosed_closure.isOpen_compl.prod isClosed_closure.isOpen_compl).union
      (isClosed_closure.isOpen_compl.prod isClosed_closure.isOpen_compl)
  have hdiag : Set.diagonal X = ⋂ p : P, W p := by
    ext ⟨x, y⟩
    simp only [Set.mem_diagonal_iff, Set.mem_iInter, W, Set.mem_union, Set.mem_prod,
      Set.mem_compl_iff]
    constructor
    · rintro rfl p
      by_cases hx : x ∈ closure p.val.1
      · right
        have hnot : x ∉ closure p.val.2 := Set.disjoint_left.mp p.property.2 hx
        exact ⟨hnot, hnot⟩
      · left
        exact ⟨hx, hx⟩
    · intro h
      by_contra hxy
      obtain ⟨U, ⟨hxU, hUo⟩, V, ⟨hyV, hVo⟩, hdisj⟩ :=
        (((nhds_basis_opens x).lift' (monotone_closure X)).disjoint_iff
          ((nhds_basis_opens y).lift' (monotone_closure X))).mp
          (disjoint_lift'_closure_nhds.mpr hxy)
      obtain ⟨U', hU'B, hxU', hU'U⟩ := hB.exists_subset_of_mem_open hxU hUo
      obtain ⟨V', hV'B, hyV', hV'V⟩ := hB.exists_subset_of_mem_open hyV hVo
      have hdisj' : Disjoint (closure U') (closure V') :=
        hdisj.mono (closure_mono hU'U) (closure_mono hV'V)
      have hp : (U', V') ∈ P := ⟨⟨hU'B, hV'B⟩, hdisj'⟩
      rcases h ⟨(U', V'), hp⟩ with ⟨hx', _⟩ | ⟨_, hy'⟩
      · exact hx' (subset_closure hxU')
      · exact hy' (subset_closure hyV')
  rw [hdiag]
  have : Countable P := hPc.to_subtype
  exact IsGδ.iInter_of_isOpen hWo

end TopologyByExample.AlmostDisjointnessPrinciples

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.BaloghCatalogue
section _Consolidated_004

/-!
# Countable patterns in Balogh's construction

A finite root records a collection of predicates and their values at an index.
Maximal families with disjoint petals yield a countable collection of representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

namespace TopologyByExample.Balogh
open Set Function
variable {ι : Type*}

private abbrev Key (ι : Type*) := Finset (Set ι) × Finset (Set ι) × ℕ

private def fitsRoot (f : ι → ℕ) (g : ι → Finset (Set ι)) (k : Key ι) (a : ι) : Prop :=
  f a = k.2.2 ∧ k.1 ⊆ g a ∧ ∀ c ∈ k.1, (a ∈ c ↔ c ∈ k.2.1)

private def petal (g : ι → Finset (Set ι)) (k : Key ι) (a : ι) : Set (Set ι) :=
  (g a : Set (Set ι)) \ k.1

private theorem maximalFamily (f : ι → ℕ) (g : ι → Finset (Set ι)) (k : Key ι) :
    ∃ K : Set ι, Maximal (fun S ↦ (∀ a ∈ S, fitsRoot f g k a) ∧
      S.PairwiseDisjoint (petal g k)) K := by
  apply zorn_subset {S : Set ι | (∀ a ∈ S, fitsRoot f g k a) ∧ S.PairwiseDisjoint (petal g k)}
  intro chain hc hchain
  refine ⟨⋃₀ chain, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
  · rintro a ⟨S, hS, ha⟩
    exact (hc hS).1 a ha
  · rintro a ⟨S, hS, ha⟩ b ⟨T, hT, hb⟩ hne
    rcases hchain.total hS hT with h | h
    · exact (hc hT).2 (h ha) hb hne
    · exact (hc hS).2 ha (h hb) hne

private def keys (M : Set (Set ι)) : Set (Key ι) :=
  {k | (k.1 : Set (Set ι)) ⊆ M ∧ (k.2.1 : Set (Set ι)) ⊆ M}

private theorem keys_countable {M : Set (Set ι)} (hM : M.Countable) :
    (keys M).Countable := by
  let E : Set (Finset (Set ι)) := {t | (t : Set (Set ι)) ⊆ M}
  have hE : E.Countable := by
    apply Set.MapsTo.countable_of_injOn (f := fun t : Finset (Set ι) ↦ (t : Set (Set ι)))
      (t := {s | s.Finite ∧ s ⊆ M}) _ Finset.coe_injective.injOn
    · exact countable_ofPred_finite_subset hM
    · exact fun t ht ↦ ⟨t.finite_toSet, ht⟩
  apply (hE.prod (hE.prod (countable_univ (α := ℕ)))).mono
  rintro k ⟨h₁, h₂⟩
  exact ⟨h₁, h₂, trivial⟩

private def small (K : Key ι → Set ι) (M : Set (Set ι)) : Set ι :=
  ⋃ k ∈ {k ∈ keys M | (K k).Countable}, K k

private theorem small_countable (K : Key ι → Set ι) {M : Set (Set ι)} (hM : M.Countable) :
    (small K M).Countable :=
  ((keys_countable hM).mono (sep_subset _ _)).biUnion fun _ hk ↦ hk.2

private def step (g : ι → Finset (Set ι)) (K : Key ι → Set ι) (M : Set (Set ι)) :
    Set (Set ι) := M ∪ ⋃ a ∈ small K M, (g a : Set (Set ι))

private theorem step_countable (g : ι → Finset (Set ι)) (K : Key ι → Set ι)
    {M : Set (Set ι)} (hM : M.Countable) : (step g K M).Countable :=
  hM.union ((small_countable K hM).biUnion fun a _ ↦ (g a).countable_toSet)

private theorem finite_at_stage {α : Type*} (S : ℕ → Set α) (hS : Monotone S)
    (t : Finset α) (ht : (t : Set α) ⊆ ⋃ n, S n) : ∃ n, (t : Set α) ⊆ S n := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert a t ha ih =>
    obtain ⟨i, hi⟩ := mem_iUnion.mp (ht (Finset.mem_insert_self a t))
    obtain ⟨j, hj⟩ := ih (fun _ hx ↦ ht (Finset.mem_insert_of_mem hx))
    refine ⟨max i j, fun b hb ↦ ?_⟩
    rcases Finset.mem_insert.mp hb with rfl | hb
    · exact hS (le_max_left _ _) hi
    · exact hS (le_max_right _ _) (hj hb)

private theorem closedCountable (g : ι → Finset (Set ι)) (K : Key ι → Set ι) :
    ∃ M : Set (Set ι), M.Countable ∧ ∀ k ∈ keys M, (K k).Countable →
      ∀ a ∈ K k, (g a : Set (Set ι)) ⊆ M := by
  let S (n : ℕ) : Set (Set ι) := (step g K)^[n] ∅
  have hs (n : ℕ) : S (n + 1) = step g K (S n) := Function.iterate_succ_apply' ..
  have hm : Monotone S := monotone_nat_of_le_succ fun n ↦ by
    rw [hs]; exact subset_union_left
  have hcount (n : ℕ) : (S n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => rw [hs]; exact step_countable g K ih
  refine ⟨⋃ n, S n, countable_iUnion hcount, ?_⟩
  intro k hk hK a ha c hc
  obtain ⟨i, hi⟩ := finite_at_stage S hm k.1 hk.1
  obtain ⟨j, hj⟩ := finite_at_stage S hm k.2.1 hk.2
  let n := max i j
  have hk' : k ∈ keys (S n) := ⟨hi.trans (hm (le_max_left _ _)), hj.trans (hm (le_max_right _ _))⟩
  apply mem_iUnion.mpr ⟨n + 1, ?_⟩
  rw [hs]
  exact Or.inr (mem_iUnion₂.mpr ⟨a, mem_iUnion₂.mpr ⟨k, ⟨hk', hK⟩, ha⟩, hc⟩)

private theorem freshPetal {g : ι → Finset (Set ι)} {k : Key ι} {K : Set ι}
    (hu : ¬ K.Countable) (hp : K.PairwiseDisjoint (petal g k))
    {M : Set (Set ι)} (hm : M.Countable) :
    ∃ a ∈ K, Disjoint (petal g k a) M := by
  classical
  by_contra! h
  have witness (a : K) : ∃ c : M, c.val ∈ petal g k a.val := by
    obtain ⟨c, hc, hcM⟩ := not_disjoint_iff_nonempty_inter.mp (h a a.property)
    exact ⟨⟨c, hcM⟩, hc⟩
  choose w hw using witness
  have inj : Injective w := by
    intro a b hab
    by_contra hne
    exact disjoint_left.mp (hp a.property b.property (Subtype.coe_injective.ne hne))
      (hw a) (hab.symm ▸ hw b)
  let : Countable M := hm.to_subtype
  exact hu (countable_coe_iff.mp (inj.countable : Countable K))

private theorem chooseDisjoint {κ : Type*} [Countable κ]
    {P : κ → ι → Prop} {D : ι → Set (Set ι)}
    (hfresh : ∀ i (t : Set ι), t.Countable → ∃ a, P i a ∧ ∀ b ∈ t, Disjoint (D a) (D b)) :
    ∃ s : κ → ι, (∀ i, P i (s i)) ∧ ∀ i j, i ≠ j → Disjoint (D (s i)) (D (s j)) := by
  classical
  let _ := Encodable.ofCountable κ
  let r (j i : κ) := Encodable.encode j < Encodable.encode i
  have wf : WellFounded r := (measure (Encodable.encode (α := κ))).wf
  let prev (i : κ) (v : ∀ j, r j i → ι) : Set ι := range (fun j : {j // r j i} ↦ v j j.property)
  let chooseOne (i : κ) (v : ∀ j, r j i → ι) : ι :=
    (hfresh i (prev i v) (countable_range _)).choose
  let s : κ → ι := wf.fix chooseOne
  have eqn (i : κ) : s i = chooseOne i (fun j _ ↦ s j) := WellFounded.fix_eq ..
  have hs (i : κ) : P i (s i) ∧ ∀ j, r j i → Disjoint (D (s i)) (D (s j)) := by
    have h := (hfresh i (prev i (fun j _ ↦ s j)) (countable_range _)).choose_spec
    refine ⟨?_, ?_⟩
    · rw [eqn i]; exact h.1
    intro j hji
    rw [eqn i]
    exact h.2 (s j) (mem_range.mpr ⟨⟨j, hji⟩, rfl⟩)
  refine ⟨s, fun i ↦ (hs i).1, fun i j hij ↦ ?_⟩
  rcases lt_or_gt_of_ne (Encodable.encode_injective.ne hij) with h | h
  · exact ((hs j).2 i h).symm
  · exact (hs i).2 j h

/-- Countably many representatives suffice for the colour, the finite predicate root, and
disjoint petals outside a countable collection of predicates. -/
theorem exists_rawCatalogue (f : ι → ℕ) (g : ι → Finset (Set ι)) (h : ι → Finset ι) :
    ∃ (X : Set ι) (M : Set (Set ι)) (A : Set ι),
      X.Countable ∧ M.Countable ∧ A.Countable ∧ A ⊆ X ∧
      (∀ a ∈ A, (h a : Set ι) ⊆ X) ∧
      (∀ ⦃a⦄, a ∈ A → ∀ ⦃a'⦄, a' ∈ A → a ≠ a' →
        Disjoint ((g a : Set (Set ι)) \ M) ((g a' : Set (Set ι)) \ M)) ∧
      ∀ b ∉ X, ∃ a ∈ A, f a = f b ∧ ∀ c ∈ g a, c ∈ M → (b ∈ c ↔ a ∈ c) := by
  classical
  choose K hK using maximalFamily f g
  obtain ⟨M, hm, hM⟩ := closedCountable g K
  let G := {k ∈ keys M | ¬ (K k).Countable}
  have hG : G.Countable := (keys_countable hm).mono (sep_subset _ _)
  let : Countable G := hG.to_subtype
  let D (a : ι) := (g a : Set (Set ι)) \ M
  let P (i : G) (a : ι) := a ∈ K i.val ∧ Disjoint (petal g i.val a) M
  have hfresh (i : G) (t : Set ι) (ht : t.Countable) :
      ∃ a, P i a ∧ ∀ b ∈ t, Disjoint (D a) (D b) := by
    let N := M ∪ ⋃ b ∈ t, (g b : Set (Set ι))
    have hn : N.Countable := hm.union (ht.biUnion fun b _ ↦ (g b).countable_toSet)
    obtain ⟨a, ha, had⟩ := freshPetal i.property.2 (hK i.val).prop.2 hn
    refine ⟨a, ⟨ha, had.mono_right subset_union_left⟩, fun b hb ↦ ?_⟩
    apply had.mono
    · exact fun c hc ↦ ⟨hc.1, fun hh ↦ hc.2 (i.property.1.1 hh)⟩
    · exact fun c hc ↦ Or.inr (mem_iUnion₂.mpr ⟨b, hb, hc.1⟩)
  obtain ⟨s, hs, hpair⟩ := chooseDisjoint hfresh
  let A := range s
  let X := small K M ∪ A ∪ ⋃ a ∈ A, (h a : Set ι)
  have ha : A.Countable := countable_range _
  refine ⟨X, M, A, ((small_countable K hm).union ha).union
    (ha.biUnion fun a _ ↦ (h a).countable_toSet), hm, ha,
    fun _ hx ↦ Or.inl (Or.inr hx), fun a hab b hb ↦ Or.inr (mem_iUnion₂.mpr ⟨a, hab, hb⟩),
    ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact hpair i j (fun he ↦ hij (congrArg s he))
  · intro b hb
    let E := (g b).filter (· ∈ M)
    let k : Key ι := (E, E.filter (b ∈ ·), f b)
    have he {c : Set ι} : c ∈ E ↔ c ∈ g b ∧ c ∈ M := Finset.mem_filter
    have hkey : k ∈ keys M := ⟨fun _ hc ↦ (he.mp hc).2,
      fun _ hc ↦ (he.mp (Finset.mem_filter.mp hc).1).2⟩
    have hfits : fitsRoot f g k b := ⟨rfl, fun _ hc ↦ (he.mp hc).1,
      fun _ hc ↦ ⟨fun hy ↦ Finset.mem_filter.mpr ⟨hc, hy⟩, fun hy ↦ (Finset.mem_filter.mp hy).2⟩⟩
    have hbig : ¬(K k).Countable := by
      intro hcnt
      have hdis (a : ι) (ha : a ∈ K k) : Disjoint (petal g k b) (petal g k a) := by
        apply disjoint_left.mpr
        intro c hcb hca
        exact hcb.2 (he.mpr ⟨hcb.1, hM k hkey hcnt a ha hca.1⟩)
      have hgood : (∀ a ∈ insert b (K k), fitsRoot f g k a) ∧
          (insert b (K k)).PairwiseDisjoint (petal g k) := by
        refine ⟨?_, (hK k).prop.2.insert (fun a ha _ ↦ hdis a ha)⟩
        rintro a (rfl | ha)
        · exact hfits
        · exact (hK k).prop.1 a ha
      have hbK := (hK k).le_of_ge hgood (subset_insert b _) (mem_insert b _)
      exact hb (Or.inl (Or.inl (mem_iUnion₂.mpr ⟨k, ⟨hkey, hcnt⟩, hbK⟩)))
    let i : G := ⟨k, hkey, hbig⟩
    obtain ⟨hkA, havoid⟩ := hs i
    have hfit := (hK k).prop.1 (s i) hkA
    refine ⟨s i, mem_range_self _, hfit.1, fun c hca hcM ↦ ?_⟩
    have hcE : c ∈ E := by
      by_contra hn
      exact disjoint_left.mp havoid ⟨hca, hn⟩ hcM
    exact (hfits.2.2 c hcE).trans (hfit.2.2 c hcE).symm

end TopologyByExample.Balogh

end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.BaloghDiagonal
section _Consolidated_005

/-!
# Coding countable catalogues for the diagonal construction

An index codes a countable family of trace-owner pairs and a further freely chosen real.
Consequently a prescribed countable set of exceptions cannot exhaust the indices coding any
one catalogue. Only countably many coordinates are needed to distinguish the predicates
in a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Balogh

/-- The index set has cardinality continuum. -/
abbrev Index := Set ℕ

private abbrev CountableSet (α : Type) := {s : Set α // s.Countable}

private abbrev Catalogue := CountableSet Index × CountableSet (CountableSet Index × Index)

private def trace (d : CountableSet Index) (c : Set Index) : CountableSet Index :=
  ⟨d.val ∩ c, d.property.mono inter_subset_left⟩

private def value (k : Catalogue) (b : Index) (c : Set Index) : Prop :=
  (∃ a, (trace k.1 c, a) ∈ k.2.val ∧ a ∈ c) ∨
    (¬ ∃ a, (trace k.1 c, a) ∈ k.2.val) ∧ b ∈ c

private theorem mk_countableSet_le {α : Type} (hα : #α ≤ 𝔠) : #(CountableSet α) ≤ 𝔠 := by
  have hh := Cardinal.mk_bounded_set_le α ℵ₀
  trans #{s : Set α // #s ≤ ℵ₀}
  · exact mk_subtype_le_of_subset fun _ hs ↦ mk_le_aleph0_iff.mpr hs.to_subtype
  · calc _ ≤ max #α ℵ₀ ^ ℵ₀ := hh
         _ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (max_le hα aleph0_le_continuum)
         _ = 𝔠 := continuum_power_aleph0

private theorem mk_prod_le_continuum {α β : Type} (ha : #α ≤ 𝔠) (hb : #β ≤ 𝔠) :
    #(α × β) ≤ 𝔠 := by
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' ha hb).trans_eq continuum_mul_self

private theorem exists_code : Nonempty ((Catalogue × Index) ↪ Index) := by
  change #(Catalogue × Index) ≤ #Index
  rw [mk_set_nat]
  have hI : #Index ≤ 𝔠 := mk_set_nat.le
  exact mk_prod_le_continuum
    (mk_prod_le_continuum (mk_countableSet_le hI)
      (mk_countableSet_le (mk_prod_le_continuum (mk_countableSet_le hI) hI))) hI

private theorem exists_outside (code : (Catalogue × Index) ↪ Index) (k : Catalogue)
    {X : Set Index} (hc : X.Countable) : ∃ t, code (k, t) ∉ X := by
  by_contra! h
  let f (t : Index) : X := ⟨code (k, t), h t⟩
  have hi : Function.Injective f := fun s t he ↦
    congrArg Prod.snd (code.injective (congrArg Subtype.val he))
  have : Countable X := hc.to_subtype
  exact (not_le_of_gt aleph0_lt_continuum) <| mk_set_nat ▸
    ((mk_le_of_injective hi).trans mk_le_aleph0)

private theorem separating_coords {F : Set (Set Index)} (hc : F.Countable) :
    ∃ d : CountableSet Index, InjOn (trace d) F := by
  classical
  have choose_x (s t : F) (hne : s ≠ t) : ∃ x : Index, ¬(x ∈ s.val ↔ x ∈ t.val) := by
    by_contra! hall
    exact hne (Subtype.ext (Set.ext hall))
  let cut (p : F × F) : Index :=
    if h : p.1 ≠ p.2 then (choose_x p.1 p.2 h).choose else ∅
  have : Countable F := hc.to_subtype
  let d : CountableSet Index := ⟨range cut, countable_range _⟩
  refine ⟨d, fun s hs t ht he ↦ ?_⟩
  by_contra hne
  let p : F × F := (⟨s, hs⟩, ⟨t, ht⟩)
  have hp : p.1 ≠ p.2 := fun eq ↦ hne (congrArg Subtype.val eq)
  have hd : cut p ∈ d.val := mem_range_self _
  have hh : cut p ∈ s ↔ cut p ∈ t := by
    have hm := Set.ext_iff.mp (congrArg Subtype.val he) (cut p)
    change (cut p ∈ d.val ∧ cut p ∈ s) ↔ (cut p ∈ d.val ∧ cut p ∈ t) at hm
    simpa [hd] using hm
  have hbad := (choose_x p.1 p.2 hp).choose_spec
  exact hbad (by simpa only [cut, dite_eq_left hp] using hh)

private theorem local_catalogue {f : Index → ℕ} {g : Index → Finset (Set Index)}
    {X A : Set Index} {M : Set (Set Index)} (hM : M.Countable) (hA : A.Countable)
    (hd : ∀ ⦃a⦄, a ∈ A → ∀ ⦃a'⦄, a' ∈ A → a ≠ a' →
      Disjoint ((g a : Set (Set Index)) \ M) ((g a' : Set (Set Index)) \ M))
    (hcover : ∀ b ∉ X, ∃ a ∈ A, f a = f b ∧ ∀ c ∈ g a, c ∈ M → (b ∈ c ↔ a ∈ c)) :
    ∃ k : Catalogue, ∀ b ∉ X, ∃ a ∈ A, f a = f b ∧ ∀ c ∈ g a, (value k b c ↔ a ∈ c) := by
  classical
  let F := M ∪ ⋃ a ∈ A, (g a : Set (Set Index))
  have hF : F.Countable := hM.union (hA.biUnion fun a _ ↦ (g a).finite_toSet.countable)
  obtain ⟨d, htrace⟩ := separating_coords hF
  let owners : Set (CountableSet Index × Index) :=
    ⋃ a ∈ A, (fun c ↦ (trace d c, a)) '' ((g a : Set (Set Index)) \ M)
  have ho : owners.Countable := hA.biUnion fun a _ ↦
    (((g a).finite_toSet.subset sdiff_subset).image _).countable
  let k : Catalogue := (d, ⟨owners, ho⟩)
  have toF {a : Index} (ha : a ∈ A) {c : Set Index} (hc : c ∈ g a) : c ∈ F :=
    Or.inr (mem_iUnion₂.mpr ⟨a, ha, hc⟩)
  have howner {z : Index} {c : Set Index} (hc : c ∈ F) :
      (trace d c, z) ∈ owners ↔ z ∈ A ∧ c ∈ g z ∧ c ∉ M := by
    constructor
    · intro hh
      obtain ⟨a, ha, t, ht, he⟩ := mem_iUnion₂.mp hh
      have htc : t = c := htrace (toF ha ht.1) hc (congrArg Prod.fst he)
      have haz : a = z := congrArg Prod.snd he
      subst t
      subst z
      exact ⟨ha, ht⟩
    · rintro ⟨ha, ht⟩
      exact mem_iUnion₂.mpr ⟨z, ha, c, ht, rfl⟩
  refine ⟨k, fun b hb ↦ ?_⟩
  obtain ⟨a, ha, hf, hroot⟩ := hcover b hb
  refine ⟨a, ha, hf, fun c hc ↦ ?_⟩
  have ho' := fun z ↦ @howner z c (toF ha hc)
  change ((∃ z, (trace d c, z) ∈ owners ∧ z ∈ c) ∨
    (¬ ∃ z, (trace d c, z) ∈ owners) ∧ b ∈ c) ↔ a ∈ c
  by_cases hr : c ∈ M
  · simp [ho', hr, hroot c hc hr]
  · have hh := (ho' a).mpr ⟨ha, hc, hr⟩
    have hunique {z} (hz : (trace d c, z) ∈ owners) : z = a := by
      obtain ⟨hza, hzc, _⟩ := (ho' z).mp hz
      by_contra hne
      exact disjoint_left.mp (hd hza ha hne) ⟨hzc, hr⟩ ⟨hc, hr⟩
    constructor
    · rintro (⟨z, hz, hzc⟩ | ⟨hne, _⟩)
      · exact hunique hz ▸ hzc
      · exact (hne ⟨a, hh⟩).elim
    · exact fun h ↦ Or.inl ⟨a, hh, h⟩

/-- A countable family of partial catalogues at each colouring yields a single transformer. -/
theorem exists_diagonal_of_rawCatalogue
    (raw : ∀ (f : Index → ℕ) (g : Index → Finset (Set Index)) (h : Index → Finset Index),
      ∃ (X : Set Index) (M : Set (Set Index)) (A : Set Index),
        X.Countable ∧ M.Countable ∧ A.Countable ∧ A ⊆ X ∧
        (∀ a ∈ A, (h a : Set Index) ⊆ X) ∧
        (∀ ⦃a⦄, a ∈ A → ∀ ⦃a'⦄, a' ∈ A → a ≠ a' →
          Disjoint ((g a : Set (Set Index)) \ M) ((g a' : Set (Set Index)) \ M)) ∧
        ∀ b ∉ X, ∃ a ∈ A, f a = f b ∧ ∀ c ∈ g a, c ∈ M → (b ∈ c ↔ a ∈ c)) :
    ∃ (d : Set Index → Set Index), ∀ (f : Index → ℕ) (g : Index → Finset (Set Index))
      (h : Index → Finset Index), ∃ a b, a ≠ b ∧ f a = f b ∧ b ∉ h a ∧
      ∀ c ∈ g a, (b ∈ d c ↔ a ∈ c) := by
  classical
  let code := exists_code.some
  let d (c : Set Index) : Set Index := {b | ∃ k t, code (k, t) = b ∧ value k b c}
  refine ⟨d, fun f g h ↦ ?_⟩
  obtain ⟨X, M, A, hX, hM, hA, haX, hhX, hpair, hcover⟩ := raw f g h
  obtain ⟨k, hk⟩ := local_catalogue hM hA hpair hcover
  obtain ⟨t, ht⟩ := exists_outside code k hX
  obtain ⟨a, ha, hfa, htest⟩ := hk _ ht
  refine ⟨a, code (k, t), fun he ↦ ht (he ▸ haX ha), hfa, fun hh ↦ ht (hhX a ha hh), ?_⟩
  intro c hc
  refine Iff.trans ?_ (htest c hc)
  constructor
  · rintro ⟨k', t', he, hv⟩
    simpa [show k' = k from congrArg Prod.fst (code.injective he)] using hv
  · exact fun hv ↦ ⟨k, t, rfl, hv⟩

/-- A single transformer meets every countable colouring and finite set of constraints. -/
theorem exists_diagonal :
    ∃ (d : Set Index → Set Index), ∀ (f : Index → ℕ) (g : Index → Finset (Set Index))
      (h : Index → Finset Index), ∃ a b, a ≠ b ∧ f a = f b ∧ b ∉ h a ∧
      ∀ c ∈ g a, (b ∈ d c ↔ a ∈ c) :=
  exists_diagonal_of_rawCatalogue exists_rawCatalogue

end TopologyByExample.Balogh

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.BinaryCW
section _Consolidated_006

/-!
# CW structures on disjoint sums

A clopen part of a CW-complex is a subcomplex, since every closed cell
is connected. Conversely two disjoint closed complexes can be combined.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric

universe u

namespace TopologyByExample.CWComplexes

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem carry {A : Set X} {B : Set Y} [T2Space X] [cw : CWComplex A] (hB : IsClosed B)
    (f : C(X, Y)) (g : C(Y, X)) (hf : MapsTo f A B) (hg : MapsTo g B A)
    (hl : LeftInvOn g f A) (hr : LeftInvOn f g B) : Nonempty (CWComplex B) := by
  have hs (n) (i : cw.cell n) : (cw.map n i).target ⊆ A := by
    rw [← (cw.map n i).image_source_eq_target, cw.source_eq]
    exact CWComplex.openCell_subset_complex (C := A) n i
  let F (n) (i : cw.cell n) : PartialEquiv (Fin n → ℝ) Y := {
    toFun := f ∘ cw.map n i
    invFun := (cw.map n i).symm ∘ g
    source := (cw.map n i).source
    target := f '' (cw.map n i).target
    map_source' := fun x hx ↦ ⟨_,(cw.map n i).map_source hx,rfl⟩
    map_target' := by
      rintro _ ⟨x,hx,rfl⟩
      rw [Function.comp_apply, hl (hs n i hx)]
      exact (cw.map n i).map_target hx
    left_inv' := by
      intro x hx
      simp only [Function.comp_apply, hl (hs n i ((cw.map n i).map_source hx)),
        (cw.map n i).left_inv hx]
    right_inv' := by
      rintro _ ⟨x,hx,rfl⟩
      simp only [Function.comp_apply, hl (hs n i hx), (cw.map n i).right_inv hx]
  }
  have img (n) (i : cw.cell n) (s) : F n i '' s = f '' (cw.map n i '' s) :=
    (image_image f (cw.map n i) s).symm
  refine ⟨⟨cw.cell,F,cw.source_eq, fun n i ↦ f.continuous.comp_continuousOn
    (cw.continuousOn n i), ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro n i
    refine (cw.continuousOn_symm n i).comp g.continuous.continuousOn ?_
    rintro _ ⟨x,hx,rfl⟩
    rwa [hl (hs n i hx)]
  · intro a ha b hb hne
    change Disjoint (F a.1 a.2 '' _) (F b.1 b.2 '' _)
    rw [img,img,disjoint_left]
    rintro _ ⟨x,hx,rfl⟩ ⟨y,hy,he⟩
    have hyx : y = x := hl.injOn
      (CWComplex.openCell_subset_complex (C := A) b.1 b.2 hy)
      (CWComplex.openCell_subset_complex (C := A) a.1 a.2 hx) he
    exact disjoint_left.mp (cw.pairwiseDisjoint' ha hb hne) hx (hyx ▸ hy)
  · intro n i
    obtain ⟨J,hJ⟩ := cw.mapsTo' n i
    refine ⟨J, fun x hx ↦ ?_⟩
    have hm := hJ hx
    simp only [mem_iUnion,exists_prop] at hm ⊢
    obtain ⟨m,hmi,j,hj,y,hy,he⟩ := hm
    exact ⟨m,hmi,j,hj,y,hy,congrArg f he⟩
  · intro S hS h
    have hc : IsClosed (A ∩ f ⁻¹' S) := by
      refine cw.closed' _ inter_subset_left fun n i ↦ ?_
      simp_rw [img] at h
      have he : (A ∩ f ⁻¹' S) ∩ (cw.map n i '' closedBall 0 1) =
          A ∩ f ⁻¹' (S ∩ f '' (cw.map n i '' closedBall 0 1)) := by
        ext x
        refine ⟨fun hx ↦ ⟨hx.1.1,hx.1.2,_,hx.2,rfl⟩, ?_⟩
        rintro ⟨hx,hs',y,hy,he⟩
        have hyx := hl.injOn (CWComplex.closedCell_subset_complex (C := A) n i hy) hx he
        exact ⟨⟨hx,hs'⟩,hyx ▸ hy⟩
      rw [he]
      exact (CWComplex.isClosed (C := A)).inter ((h n i).preimage f.continuous)
    have he : S = B ∩ g ⁻¹' (A ∩ f ⁻¹' S) := by
      ext y
      constructor
      · intro hy
        exact ⟨hS hy, hg (hS hy), show f (g y) ∈ S by rwa [hr (hS hy)]⟩
      · rintro ⟨hy,_,hs'⟩
        change f (g y) ∈ S at hs'
        rwa [hr hy] at hs'
    rw [he]
    exact hB.inter (hc.preimage g.continuous)
  · simp_rw [img]
    rw [← image_iUnion₂, cw.union']
    exact Subset.antisymm hf.image_subset (fun y hy ↦ ⟨g y,hg hy,hr hy⟩)


private theorem restrict_clopen [T2Space X] [cw : CWComplex (univ : Set X)]
    {A : Set X} (ha : IsClopen A) : Nonempty (CWComplex A) := by
  let I (n) := {j : cw.cell n | cw.map n j '' closedBall 0 1 ⊆ A}
  have hcov : (⋃ n, ⋃ j : I n, CWComplex.openCell (C := (univ : Set X)) n j.val) = A := by
    apply Subset.antisymm
    · exact iUnion₂_subset fun n j ↦
        (CWComplex.openCell_subset_closedCell (C := (univ : Set X)) n j.val).trans j.property
    · intro x hx
      have hu := CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
      obtain ⟨n,i,hi⟩ := mem_iUnion₂.mp (hu.symm.subset (mem_univ x))
      have hp := (convex_closedBall (0 : Fin n → ℝ) 1).isPreconnected.image
        _ (cw.continuousOn n i)
      have hj : i ∈ I n := hp.subset_isClopen ha
        ⟨x,CWComplex.openCell_subset_closedCell (C := (univ : Set X)) n i hi,hx⟩
      exact mem_iUnion₂.mpr ⟨n,⟨i,hj⟩,hi⟩
  let E := CWComplex.Subcomplex.mk' univ A I (fun _ j ↦ j.property) hcov
  exact ⟨inferInstanceAs (CWComplex (E : Set X))⟩

private theorem merge {A B : Set X} [cw : CWComplex A] [dw : CWComplex B]
    (hd : Disjoint A B) : Nonempty (CWComplex (A ∪ B)) := by
  classical
  let F (n) := Sum.elim (cw.map n) (dw.map n)
  refine ⟨⟨fun n ↦ cw.cell n ⊕ dw.cell n,F,?_,?_,?_,?_,?_,?_,?_⟩⟩
  · rintro n (i|i)
    · exact cw.source_eq n i
    · exact dw.source_eq n i
  · rintro n (i|i)
    · exact cw.continuousOn n i
    · exact dw.continuousOn n i
  · rintro n (i|i)
    · exact cw.continuousOn_symm n i
    · exact dw.continuousOn_symm n i
  · rintro ⟨n,i|i⟩ _ ⟨m,j|j⟩ _ hne
    · exact cw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨m,j⟩)
        (fun h ↦ hne (congrArg (fun p : Σ k, cw.cell k ↦
          (⟨p.1,.inl p.2⟩ : Σ k, cw.cell k ⊕ dw.cell k)) h))
    · exact hd.mono (CWComplex.openCell_subset_complex (C := A) n i)
        (CWComplex.openCell_subset_complex (C := B) m j)
    · exact hd.symm.mono (CWComplex.openCell_subset_complex (C := B) n i)
        (CWComplex.openCell_subset_complex (C := A) m j)
    · exact dw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨m,j⟩)
        (fun h ↦ hne (congrArg (fun p : Σ k, dw.cell k ↦
          (⟨p.1,.inr p.2⟩ : Σ k, cw.cell k ⊕ dw.cell k)) h))
  · rintro n (i|i)
    · obtain ⟨J,hJ⟩ := cw.mapsTo' n i
      refine ⟨fun m ↦ (J m).image Sum.inl, fun x hx ↦ ?_⟩
      have he := hJ hx
      simp only [mem_iUnion,exists_prop] at he ⊢
      obtain ⟨m,hm,j,hj,h⟩ := he
      exact ⟨m,hm,.inl j,Finset.mem_image.mpr ⟨j,hj,rfl⟩,h⟩
    · obtain ⟨J,hJ⟩ := dw.mapsTo' n i
      refine ⟨fun m ↦ (J m).image Sum.inr, fun x hx ↦ ?_⟩
      have he := hJ hx
      simp only [mem_iUnion,exists_prop] at he ⊢
      obtain ⟨m,hm,j,hj,h⟩ := he
      exact ⟨m,hm,.inr j,Finset.mem_image.mpr ⟨j,hj,rfl⟩,h⟩
  · intro S hS h
    have hA : IsClosed (S ∩ A) := by
      refine cw.closed' _ inter_subset_right fun n i ↦ ?_
      erw [inter_assoc, inter_eq_self_of_subset_right
        (CWComplex.closedCell_subset_complex (C := A) n i)]
      exact h n (.inl i)
    have hB : IsClosed (S ∩ B) := by
      refine dw.closed' _ inter_subset_right fun n i ↦ ?_
      erw [inter_assoc, inter_eq_self_of_subset_right
        (CWComplex.closedCell_subset_complex (C := B) n i)]
      exact h n (.inr i)
    simpa only [← inter_union_distrib_left, inter_eq_self_of_subset_left hS] using hA.union hB
  · simp only [iUnion_sum, iUnion_union_distrib, F, Sum.elim_inl, Sum.elim_inr,
      cw.union', dw.union']


/-- Every discrete space is a CW-complex concentrated in dimension zero. -/
theorem discrete_cwComplexSpace [DiscreteTopology X] : CWComplexSpace X :=
  ⟨inferInstance,⟨CWComplex.OfDiscreteClosed DiscreteTopology.isDiscrete isClosed_univ⟩⟩

private theorem summand_iff (i : C(X, Y)) (r : C(Y, X)) (hi : IsClopen (range i))
    (hl : Function.LeftInverse r i) [T2Space X] [T2Space Y] :
    CWComplexSpace X ↔ Nonempty (CWComplex (range i)) := by
  have hr : LeftInvOn i r (range i) := by
    rintro _ ⟨x,rfl⟩
    rw [hl x]
  have h : MapsTo i univ (range i) := fun x _ ↦ ⟨x,rfl⟩
  constructor
  · intro hx
    obtain ⟨cw⟩ := hx.cw
    exact carry hi.1 i r h (mapsTo_univ _ _) (fun x _ ↦ hl x) hr
  · rintro ⟨cw⟩
    exact ⟨inferInstance,carry isClosed_univ r i (mapsTo_univ _ _) h hr (fun x _ ↦ hl x)⟩

/-- A disjoint sum is a CW-complex exactly when each summand is. -/
theorem sum_cwComplexSpace_iff :
    CWComplexSpace (X ⊕ Y) ↔ CWComplexSpace X ∧ CWComplexSpace Y := by
  rcases isEmpty_or_nonempty X with hx | hx
  · rw [Homeomorph.cwComplexSpace_iff (Homeomorph.emptySum Y X)]
    exact ⟨fun h ↦ ⟨discrete_cwComplexSpace,h⟩,And.right⟩
  rcases isEmpty_or_nonempty Y with hy | hy
  · rw [Homeomorph.cwComplexSpace_iff (Homeomorph.sumEmpty X Y)]
    exact ⟨fun h ↦ ⟨h,discrete_cwComplexSpace⟩,And.left⟩
  obtain ⟨x⟩ := hx
  obtain ⟨y⟩ := hy
  let A := range (Sum.inl : X → X ⊕ Y)
  let B := range (Sum.inr : Y → X ⊕ Y)
  have hA [T2Space X] [T2Space (X ⊕ Y)] : CWComplexSpace X ↔ Nonempty (CWComplex A) :=
    summand_iff ⟨Sum.inl,continuous_inl⟩
      ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
      isClopen_range_inl (fun _ ↦ rfl)
  have hB [T2Space Y] [T2Space (X ⊕ Y)] : CWComplexSpace Y ↔ Nonempty (CWComplex B) :=
    summand_iff ⟨Sum.inr,continuous_inr⟩
      ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
      isClopen_range_inr (fun _ ↦ rfl)
  constructor
  · intro h
    have := h.t2
    have : T2Space X :=
      (IsClosedEmbedding.inl (X := X) (Y := Y)).isEmbedding.t2Space
    have : T2Space Y :=
      (IsClosedEmbedding.inr (X := X) (Y := Y)).isEmbedding.t2Space
    obtain ⟨cw⟩ := h.cw
    exact ⟨hA.mpr (restrict_clopen isClopen_range_inl),
      hB.mpr (restrict_clopen isClopen_range_inr)⟩
  · rintro ⟨hx,hy⟩
    have := hx.t2
    have := hy.t2
    obtain ⟨cw⟩ := hA.mp hx
    obtain ⟨dw⟩ := hB.mp hy
    have hd : Disjoint A B := by
      rw [disjoint_left]
      rintro _ ⟨a,rfl⟩ ⟨b,he⟩
      cases he
    have hu : A ∪ B = univ := eq_univ_of_forall (Sum.rec
      (fun a ↦ Or.inl ⟨a,rfl⟩) (fun b ↦ Or.inr ⟨b,rfl⟩))
    exact ⟨inferInstance,hu ▸ merge hd⟩

end TopologyByExample.CWComplexes

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.BlockData
section _Consolidated_007

/-!
# Translation invariant block systems

We separate recognition of the translation action from the topology used
to make the blocks intrinsic.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence

/-- An almost disjoint family of countably infinite sets on which
translations act and which admits no other permutations of the points. -/
public structure BlockData (G : Type) [Group G] where
  /-- The distinguished subsets of the group. -/
  blocks : Set (Set G)
  /-- At least one block is present. -/
  nonempty : blocks.Nonempty
  /-- Each block is infinite. -/
  inf : ∀ B ∈ blocks, B.Infinite
  /-- Each block is countable. -/
  count : ∀ B ∈ blocks, B.Countable
  /-- Two distinct blocks meet only finitely often. -/
  inter : ∀ B ∈ blocks, ∀ C ∈ blocks, B ≠ C → (B ∩ C).Finite
  /-- Left translations preserve the family. -/
  left : ∀ g : G, ∀ B ∈ blocks, (fun x ↦ g * x) '' B ∈ blocks
  /-- Every permutation preserving the family is a translation. -/
  rigid : ∀ e : Equiv.Perm G, (∀ B, B ∈ blocks ↔ e '' B ∈ blocks) → ∃ g, ∀ x, e x = g * x

end TopologyByExample.Spaces.Incidence

end _Consolidated_007

-- Source: TopologyByExample.Theorems.BlockChain
section _Consolidated_008

/-!
# Countable subgroups compatible with a block system

A chain of countable subgroups captures all countable subsets. Its left cosets
either contain a block in full or meet it in at most one point.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence

/-- A well-ordered chain of countable subgroups compatible with the distinguished blocks. -/
public structure BlockChain {G : Type} [Group G] (D : BlockData G) (α : Type)
    [LinearOrder α] [WellFoundedLT α] where
  /-- Subgroups at each level. -/
  H : α → Subgroup G
  /-- Higher levels contain lower levels. -/
  mono : Monotone H
  /-- Each level is countable. -/
  count : ∀ a, (H a : Set G).Countable
  /-- Every countable set fits in a level. -/
  cover : ∀ A : Set G, A.Countable → ∃ a, A ⊆ (H a : Set G)
  /-- A coset meeting a block twice contains that entire block. -/
  trace : ∀ a (g : G) B, B ∈ D.blocks →
    (B ∩ {x | g⁻¹ * x ∈ H a}).Subsingleton ∨ B ⊆ {x | g⁻¹ * x ∈ H a}

end TopologyByExample.Spaces.Incidence

end _Consolidated_008

-- Source: TopologyByExample.Theorems.BlockPermutations
section _Consolidated_009

/-!
# Permutations of `ℕ` with prescribed cycle lengths

For `l : ℕ → ℕ` the permutation `blockPerm l` of `ℕ` is obtained by identifying `ℕ` with the
disjoint union of the blocks `Fin (l m + 1)` (`m : ℕ`) and rotating each block by one step. Its
orbits are exactly the images of the blocks, so it has one cycle of length `l m + 1` for each `m`
and no other cycles.

## Main results

* `BlockPerm.ncard_orb_blockPerm`: the orbit of a point of the `m`-th block has `l m + 1`
  elements.
* `BlockPerm.blockPerm_iter`: iterates of `blockPerm l` rotate the block.
* `BlockPerm.exists_block_avoiding`: a finite set misses all but finitely many blocks.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open scoped Fin.NatCast Fin.CommRing

namespace TopologyByExample.BlockPerm

/-- The orbit of `x` under the map `f`, as a set of iterates. -/
def orb (f : ℕ → ℕ) (x : ℕ) : Set ℕ := {y | ∃ k, f^[k] x = y}

variable (l : ℕ → ℕ)

/-- The disjoint union of the blocks `Fin (l m + 1)`. -/
abbrev Blk : Type := Σ m : ℕ, Fin (l m + 1)

instance : Infinite (Blk l) :=
  Infinite.of_injective (fun m : ℕ => (⟨m, 0⟩ : Blk l)) fun _ _ h => congrArg Sigma.fst h

/-- An identification of the blocks with `ℕ`. -/
noncomputable def enc : Blk l ≃ ℕ :=
  haveI : Denumerable (Blk l) := Denumerable.ofEncodableOfInfinite _
  Denumerable.eqv _

/-- Rotation of every block by one step. -/
def rot : Equiv.Perm (Blk l) :=
  Equiv.sigmaCongrRight fun m => Equiv.addRight (1 : Fin (l m + 1))

/-- The permutation of `ℕ` rotating each block `Fin (l m + 1)` by one step. -/
noncomputable def blockPerm : Equiv.Perm ℕ :=
  ((enc l).symm.trans (rot l)).trans (enc l)

variable {l}

theorem blockPerm_enc (m : ℕ) (i : Fin (l m + 1)) :
    blockPerm l (enc l ⟨m, i⟩) = enc l ⟨m, i + 1⟩ := by
  simp [blockPerm, rot]

theorem blockPerm_iter (k m : ℕ) (i : Fin (l m + 1)) :
    (⇑(blockPerm l))^[k] (enc l ⟨m, i⟩) = enc l ⟨m, i + (k : Fin (l m + 1))⟩ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, blockPerm_enc]
    congr 2
    push_cast
    exact add_assoc _ _ _

theorem enc_injective_snd {m : ℕ} {i j : Fin (l m + 1)} (h : enc l ⟨m, i⟩ = enc l ⟨m, j⟩) :
    i = j := by
  have := (enc l).injective h
  exact eq_of_heq (Sigma.mk.inj_iff.1 this).2

/-- The orbit of a point of the `m`-th block is the image of that block. -/
theorem orb_blockPerm (m : ℕ) (i : Fin (l m + 1)) :
    orb (blockPerm l) (enc l ⟨m, i⟩) = range (fun j : Fin (l m + 1) => enc l ⟨m, j⟩) := by
  ext y
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨_, by rw [blockPerm_iter]⟩
  · rintro ⟨j, rfl⟩
    refine ⟨(j - i).val, ?_⟩
    rw [blockPerm_iter, Fin.cast_val_eq_self]
    simp

theorem ncard_orb_blockPerm (m : ℕ) (i : Fin (l m + 1)) :
    (orb (blockPerm l) (enc l ⟨m, i⟩)).ncard = l m + 1 := by
  rw [orb_blockPerm, ← Set.image_univ,
    Set.ncard_image_of_injective _ (fun a b h => enc_injective_snd h), Set.ncard_univ,
    Nat.card_eq_fintype_card, Fintype.card_fin]

/-- Every point lies in some block. -/
theorem exists_enc (x : ℕ) : ∃ (m : ℕ) (i : Fin (l m + 1)), x = enc l ⟨m, i⟩ :=
  ⟨((enc l).symm x).1, ((enc l).symm x).2, by simp⟩

/-- If the block lengths `l m + 1` for `m` in an infinite set `M` do not divide `k`, then the
`k`-th iterate of `blockPerm l` moves infinitely many points. -/
theorem infinite_moved {k : ℕ} {M : Set ℕ} (hM : M.Infinite)
    (hnd : ∀ m ∈ M, ¬ (l m + 1) ∣ k) : {n | (⇑(blockPerm l))^[k] n ≠ n}.Infinite := by
  have hinj : Function.Injective (fun m : ℕ => enc l ⟨m, 0⟩) := fun a b h => by
    have := (enc l).injective h
    exact (Sigma.mk.inj_iff.1 this).1
  refine ((hM.image hinj.injOn).mono ?_)
  rintro _ ⟨m, hm, rfl⟩
  intro h
  rw [blockPerm_iter] at h
  have := enc_injective_snd h
  have h2 : ((k : ℕ) : Fin (l m + 1)) = 0 := by simpa using this
  exact hnd m hm (Fin.natCast_eq_zero.1 h2)

/-- A finite set misses all the blocks with index in a given infinite set, up to finitely many
exceptions. -/
theorem exists_block_avoiding {F : Set ℕ} (hF : F.Finite) {M : Set ℕ} (hM : M.Infinite) :
    ∃ m ∈ M, ∀ j : Fin (l m + 1), enc l ⟨m, j⟩ ∉ F := by
  have hB : {m | ∃ j : Fin (l m + 1), enc l ⟨m, j⟩ ∈ F}.Finite := by
    refine (hF.image fun y => ((enc l).symm y).1).subset ?_
    rintro m ⟨j, hj⟩
    exact ⟨_, hj, by simp⟩
  obtain ⟨m, hmM, hmB⟩ := (hM.sdiff hB).nonempty
  exact ⟨m, hmM, fun j hj => hmB ⟨j, hj⟩⟩

/-- The cycle structure of `blockPerm l` when `l` is injective: every point is periodic, every
orbit has size `l m + 1` for some `m`, and for each such size there is a single orbit. -/
theorem blockPerm_spectrum (hl : Function.Injective l) :
    (∀ x : ℕ, ∃ k : ℕ, 0 < k ∧ (⇑(blockPerm l))^[k] x = x) ∧
    (∀ x : ℕ, ∃ m, (orb (blockPerm l) x).ncard = l m + 1) ∧
    ∀ m : ℕ, ∃ x : ℕ, (orb (blockPerm l) x).ncard = l m + 1 ∧
      ∀ z : ℕ, (orb (blockPerm l) z).ncard = l m + 1 → ∃ k : ℕ, (⇑(blockPerm l))^[k] x = z := by
  refine ⟨?_, ?_, ?_⟩
  · intro x
    obtain ⟨m, i, rfl⟩ := exists_enc (l := l) x
    refine ⟨l m + 1, Nat.succ_pos _, ?_⟩
    rw [blockPerm_iter]
    simp
  · intro x
    obtain ⟨m, i, rfl⟩ := exists_enc (l := l) x
    exact ⟨m, ncard_orb_blockPerm m i⟩
  · intro m
    refine ⟨enc l ⟨m, 0⟩, ncard_orb_blockPerm m 0, fun z hz => ?_⟩
    obtain ⟨m', j, rfl⟩ := exists_enc (l := l) z
    rw [ncard_orb_blockPerm] at hz
    obtain rfl : m' = m := hl (by omega)
    have : enc l ⟨m', j⟩ ∈ orb (blockPerm l) (enc l ⟨m', 0⟩) := by
      rw [orb_blockPerm]
      exact ⟨j, rfl⟩
    exact this

end TopologyByExample.BlockPerm

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.BlockTransversal
section _Consolidated_010

/-!
# A transversal avoiding the identity block

Number the blocks by distinct natural numbers. In each block other than the
identity block, choose a point outside the identity block and all earlier blocks.
Only finitely many points of that block are excluded. The chosen points are
distinct, and a block meets only points chosen at or before its own number.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence

/-- An infinite set meeting each nonidentity block in a nonempty finite set
and missing the identity block. -/
public theorem exists_blockTransversal {G : Type*} [Group G] [Infinite G] [Countable G]
    {S : Set G} (h : Labels S) (hc : FC G) :
    ∃ T : Set (Point S), (∀ i, (block S i ∩ T).Finite) ∧ Disjoint (block S 1) T ∧
      (∀ i : G, i ≠ 1 → (block S i ∩ T).Nonempty) ∧ T.Infinite := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat G
  let I := ({1} : Set G)ᶜ
  have step (i : I) : ∃ x ∈ block S i.val, x ∉ block S 1 ∧
      ∀ j : G, e j < e i.val → x ∉ block S j := by
    have hprev : (⋃ j ∈ e ⁻¹' Iio (e i.val), block S i.val ∩ block S j).Finite := by
      apply ((finite_Iio _).preimage he.injOn).biUnion
      intro j hj
      exact block_inter h hc fun hij ↦
        (ne_of_lt (show e j < e i.val from hj)) (congrArg e hij.symm)
    have hbase : (block S i.val ∩ block S 1).Finite := block_inter h hc i.property
    obtain ⟨x, hx, havoid⟩ := ((block_inf h i.val).sdiff (hbase.union hprev)).nonempty
    exact ⟨x, hx, fun h1 ↦ havoid (Or.inl ⟨hx, h1⟩), fun j hj hmem ↦
      havoid (Or.inr (mem_iUnion₂.mpr ⟨j, hj, hx, hmem⟩))⟩
  choose p hp h1 hprev using step
  refine ⟨range p, ?_, ?_, ?_, ?_⟩
  · intro i
    have hinj : Function.Injective (fun j : I ↦ e j.val) := he.comp Subtype.val_injective
    apply (((finite_Iic (e i)).preimage hinj.injOn).image p).subset
    rintro _ ⟨hx, j, rfl⟩
    exact ⟨j, le_of_not_gt (fun hlt ↦ hprev j i hlt hx), rfl⟩
  · apply disjoint_left.mpr
    rintro _ hx ⟨i, rfl⟩
    exact h1 i hx
  · intro i hi
    exact ⟨p ⟨i, hi⟩, hp ⟨i, hi⟩, mem_range_self _⟩
  · have : Infinite I := (finite_singleton (1 : G)).infinite_compl.to_subtype
    apply infinite_range_of_injective
    intro i j hij
    apply Subtype.ext
    apply he
    exact le_antisymm (le_of_not_gt fun hlt ↦ hprev i _ hlt (hij.symm ▸ hp j))
      (le_of_not_gt fun hlt ↦ hprev j _ hlt (hij ▸ hp i))

end TopologyByExample.Spaces.Incidence

end _Consolidated_010

-- Source: TopologyByExample.Theorems.BrownMonotoneExtension
section _Consolidated_011

/-!
# Extending homeomorphisms by the identity

A homeomorphism of an open subspace extends over its ambient space if it fixes
the complement of a closed set contained in the subspace. This is the support
control used for radial engulfing in an increasing union of open cells.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} [TopologicalSpace X] {U K : Set X}

/-- The underlying permutation extending a subspace homeomorphism by the identity. -/
def extendEquiv (e : U ≃ₜ U) : X ≃ X := by
  classical
  exact e.toEquiv.subtypeCongr (Equiv.refl {x : X // x ∉ U})

/-- On the open subspace, the extended permutation is the given homeomorphism. -/
@[simp] theorem extendEquiv_apply_mem (e : U ≃ₜ U) (x : U) :
    extendEquiv e x = (e x : X) := by
  classical
  exact Equiv.Perm.subtypeCongr.left_apply_subtype _ _ x

/-- Outside the subspace, the extended permutation is the identity. -/
theorem extendEquiv_apply_notMem (e : U ≃ₜ U) {x : X} (hx : x ∉ U) :
    extendEquiv e x = x := by
  classical
  exact Equiv.Perm.subtypeCongr.right_apply _ _ hx

/-- Extending a homeomorphism that fixes the complement of `K` still fixes that complement. -/
theorem extendEquiv_eq_of_notMem (e : U ≃ₜ U)
    (hfix : ∀ x : U, (x : X) ∉ K → e x = x) {x : X} (hx : x ∉ K) :
    extendEquiv e x = x := by
  by_cases hxU : x ∈ U
  · simpa only [extendEquiv_apply_mem, hfix ⟨x, hxU⟩ hx] using
      extendEquiv_apply_mem e ⟨x, hxU⟩
  · exact extendEquiv_apply_notMem e hxU

/-- Support inside a closed subset of an open subspace makes extension continuous. -/
theorem continuous_extendEquiv (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U)
    (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x) :
    Continuous (extendEquiv e) := by
  apply continuous_iff_continuousAt.2
  intro x
  by_cases hx : x ∈ U
  · have hc : ContinuousOn (extendEquiv e) U := by
      rw [continuousOn_iff_continuous_domRestrict]
      change Continuous (fun x : U ↦ extendEquiv e x)
      simp_rw [extendEquiv_apply_mem]
      exact continuous_subtypeVal.comp e.continuous
    exact (hc x hx).continuousAt (hU.mem_nhds hx)
  · have hxK : x ∉ K := fun h ↦ hx (hKU h)
    apply continuousAt_id.congr_of_eventuallyEq
    filter_upwards [hK.isOpen_compl.mem_nhds hxK] with y hy
    exact extendEquiv_eq_of_notMem e hfix hy

/-- A homeomorphism with closed support in an open subspace extends by the identity. -/
def extendHomeomorph (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U)
    (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x) : X ≃ₜ X where
  toEquiv := extendEquiv e
  continuous_toFun := continuous_extendEquiv hU hK hKU e hfix
  continuous_invFun := continuous_extendEquiv hU hK hKU e.symm fun x hx ↦ by
    exact e.injective (by simpa using (hfix x hx).symm)

/-- The extension agrees with the original map on the subspace. -/
@[simp] theorem extendHomeomorph_apply_mem (hU : IsOpen U) (hK : IsClosed K)
    (hKU : K ⊆ U) (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x)
    (x : U) : extendHomeomorph hU hK hKU e hfix x = (e x : X) :=
  extendEquiv_apply_mem e x

/-- The extension fixes every point outside the prescribed support. -/
theorem extendHomeomorph_eq_of_notMem (hU : IsOpen U) (hK : IsClosed K)
    (hKU : K ⊆ U) (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x)
    {x : X} (hx : x ∉ K) : extendHomeomorph hU hK hKU e hfix x = x :=
  extendEquiv_eq_of_notMem e hfix hx

end TopologyByExample.BrownMonotone

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.BrownMonotoneGluing
section _Consolidated_012

/-!
# Gluing stabilized open embeddings

Open embeddings defined on one source space can stabilize on increasing open
subsets. If those subsets cover the source and their stabilized images cover
the target, the stabilized map is a homeomorphism. This is the final gluing
step in the monotone union argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open embeddings that stabilize on an increasing open exhaustion of their source. -/
structure StabilizingEmbeddings (X : Type*) (Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The open subsets on which the maps have already stabilized. -/
  core : ℕ → Set X
  /-- Each stabilizing subset is open. -/
  isOpen_core : ∀ n, IsOpen (core n)
  /-- The stabilized regions increase. -/
  monotone_core : Monotone core
  /-- Every point eventually lies in a stabilized region. -/
  cover_core : ⋃ n, core n = univ
  /-- The sequence of open embeddings. -/
  map : ℕ → X → Y
  /-- Every map embeds the source as an open subspace of the target. -/
  isOpenEmbedding_map : ∀ n, IsOpenEmbedding (map n)
  /-- Later maps agree on every earlier stabilized region. -/
  agree : ∀ n m, n ≤ m → EqOn (map m) (map n) (core n)
  /-- The stabilized images cover the target. -/
  cover_image : ⋃ n, map n '' core n = univ

namespace StabilizingEmbeddings

variable (D : StabilizingEmbeddings X Y)

/-- The restrictions of the maps agree whenever their domains overlap. -/
theorem compatible (n m : ℕ) {x : X} (hn : x ∈ D.core n) (hm : x ∈ D.core m) :
    D.map n x = D.map m x := by
  rcases le_total n m with h | h
  · exact (D.agree n m h hn).symm
  · exact D.agree m n h hm

/-- The stabilized map, glued from the restrictions to the open cores. -/
def limitMap : C(X, Y) :=
  ContinuousMap.liftCover D.core
    (fun n ↦ ⟨fun x ↦ D.map n x, (D.isOpenEmbedding_map n).continuous.comp
      continuous_subtypeVal⟩)
    (fun n m _ hn hm ↦ D.compatible n m hn hm)
    (fun x ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
      exact ⟨n, (D.isOpen_core n).mem_nhds hn⟩)

/-- The glued map equals every stabilized restriction. -/
theorem limitMap_eq {n : ℕ} {x : X} (hx : x ∈ D.core n) :
    D.limitMap x = D.map n x :=
  ContinuousMap.liftCover_coe (S := D.core) ⟨x, hx⟩

/-- The stabilized map is injective because two points occur in a common core. -/
theorem injective_limitMap : Function.Injective D.limitMap := by
  intro x y hxy
  obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
  obtain ⟨m, hm⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ y)
  rw [D.limitMap_eq (D.monotone_core (le_max_left n m) hn),
    D.limitMap_eq (D.monotone_core (le_max_right n m) hm)] at hxy
  exact (D.isOpenEmbedding_map (max n m)).injective hxy

/-- Exhaustion by stabilized images makes the glued map surjective. -/
theorem surjective_limitMap : Function.Surjective D.limitMap := by
  intro y
  obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.1 (D.cover_image.symm ▸ mem_univ y)
  exact ⟨x, D.limitMap_eq hx⟩

/-- The image of a set is the union of its images on the stabilized cores. -/
theorem image_limitMap (A : Set X) :
    D.limitMap '' A = ⋃ n, D.map n '' (A ∩ D.core n) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
    exact mem_iUnion.2 ⟨n, x, ⟨hx, hn⟩, (D.limitMap_eq hn).symm⟩
  · intro hy
    obtain ⟨n, x, ⟨hx, hn⟩, rfl⟩ := mem_iUnion.1 hy
    exact ⟨x, hx, D.limitMap_eq hn⟩

/-- The glued map is open because it locally agrees with an open embedding. -/
theorem isOpenMap_limitMap : IsOpenMap D.limitMap := by
  intro A hA
  rw [D.image_limitMap]
  exact isOpen_iUnion fun n ↦ (D.isOpenEmbedding_map n).isOpenMap _
    (hA.inter (D.isOpen_core n))

/-- Stabilized open embeddings with exhaustive source cores and target images glue to a
homeomorphism. -/
def homeomorph : X ≃ₜ Y :=
  (Equiv.ofBijective D.limitMap ⟨D.injective_limitMap, D.surjective_limitMap⟩)
    |>.toHomeomorphOfContinuousOpen D.limitMap.continuous D.isOpenMap_limitMap

/-- The resulting homeomorphism agrees with a given map on its stabilized core. -/
theorem homeomorph_eq {n : ℕ} {x : X} (hx : x ∈ D.core n) :
    D.homeomorph x = D.map n x := D.limitMap_eq hx

end StabilizingEmbeddings

end TopologyByExample.BrownMonotone

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.BrownMonotoneRadial
section _Consolidated_013

/-!
# Radial homeomorphisms

An increasing homeomorphism of the real line fixing zero acts on a real normed
space by changing the norm and retaining the radial direction. Specifying fixed
intervals for the radius gives exact support and fixed-core control.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.BrownMonotone

section Scalar

/-- Glue two real order isomorphisms that agree at the joining point. -/
def joinOrderIso (f g : ℝ ≃o ℝ) (a : ℝ) (h : f a = g a) : ℝ ≃o ℝ := by
  let F : ℝ → ℝ := fun x ↦ if x ≤ a then f x else g x
  have hF : StrictMono F := by
    intro x y hxy
    dsimp [F]
    split_ifs with hx hy hy
    · exact f.strictMono hxy
    · calc
        f x ≤ f a := f.monotone hx
        _ = g a := h
        _ < g y := g.strictMono (lt_of_not_ge hy)
    · exact False.elim (hx (hxy.le.trans hy))
    · exact g.strictMono hxy
  refine StrictMono.orderIsoOfRightInverse F hF
    (fun y ↦ if y ≤ f a then f.symm y else g.symm y) ?_
  intro y
  change F (if y ≤ f a then f.symm y else g.symm y) = y
  by_cases hy : y ≤ f a
  · rw [ite_eq_left hy]
    have hx : f.symm y ≤ a := by simpa using f.symm.monotone hy
    simp only [F, ite_eq_left hx, f.apply_symm_apply]
  · rw [ite_eq_right hy]
    have hx : ¬ g.symm y ≤ a := by
      intro hle
      apply hy
      simpa only [g.apply_symm_apply, ← h] using g.monotone hle
    simp only [F, ite_eq_right hx, g.apply_symm_apply]

/-- A joined order isomorphism agrees with its left component below the joining point. -/
theorem joinOrderIso_apply_le (f g : ℝ ≃o ℝ) (a : ℝ) (h : f a = g a)
    {x : ℝ} (hx : x ≤ a) : joinOrderIso f g a h x = f x := by
  change (if x ≤ a then f x else g x) = f x
  simp [hx]

/-- A joined order isomorphism agrees with its right component above the joining point. -/
theorem joinOrderIso_apply_ge (f g : ℝ ≃o ℝ) (a : ℝ) (h : f a = g a)
    {x : ℝ} (hx : a ≤ x) : joinOrderIso f g a h x = g x := by
  change (if x ≤ a then f x else g x) = g x
  rcases hx.eq_or_lt with rfl | hx
  · simp [h]
  · simp [hx.not_ge]

/-- An increasing affine real order isomorphism with prescribed center and slope. -/
def affineOrderIso (a b q : ℝ) (hq : 0 < q) : ℝ ≃o ℝ :=
  (OrderIso.addRight (-a)).trans
    ((OrderIso.mulLeft₀ q hq).trans (OrderIso.addLeft b))

/-- Formula for an increasing affine order isomorphism. -/
theorem affineOrderIso_apply (a b q : ℝ) (hq : 0 < q) (x : ℝ) :
    affineOrderIso a b q hq x = b + q * (x - a) := by
  rfl

/-- An increasing affine map sends its specified input center to its output center. -/
@[simp] theorem affineOrderIso_apply_center (a b q : ℝ) (hq : 0 < q) :
    affineOrderIso a b q hq a = b := by
  simp [affineOrderIso_apply]

/-- A piecewise affine order isomorphism moving `b` to `c` and fixing the exterior of `(a,d)`. -/
def bendOrderIso (a b c d : ℝ) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) : ℝ ≃o ℝ := by
  let f := affineOrderIso a a ((c - a) / (b - a)) (div_pos (sub_pos.2 hac) (sub_pos.2 hab))
  let g := affineOrderIso b c ((d - c) / (d - b)) (div_pos (sub_pos.2 hcd) (sub_pos.2 hbd))
  have hf : f b = c := by
    dsimp [f]
    rw [affineOrderIso_apply, div_mul_cancel₀ _ (sub_ne_zero.2 hab.ne')]
    ring
  have hg : g d = d := by
    dsimp [g]
    rw [affineOrderIso_apply, div_mul_cancel₀ _ (sub_ne_zero.2 hbd.ne')]
    ring
  let fg := joinOrderIso f g b (by simpa [g] using hf)
  let fgd := joinOrderIso fg (OrderIso.refl ℝ) d (by
    rw [joinOrderIso_apply_ge f g b _ hbd.le]
    exact hg)
  exact joinOrderIso (OrderIso.refl ℝ) fgd a (by
    rw [joinOrderIso_apply_le fg _ d _ (hab.trans hbd).le,
      joinOrderIso_apply_le f g b _ hab.le]
    simp [f])

/-- The compactly supported scalar bend fixes the lower ray. -/
theorem bendOrderIso_apply_le (a b c d : ℝ) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) {x : ℝ} (hx : x ≤ a) :
    bendOrderIso a b c d hab hbd hac hcd x = x := by
  unfold bendOrderIso
  rw [joinOrderIso_apply_le _ _ _ _ hx]
  rfl

/-- The compactly supported scalar bend fixes the upper ray. -/
theorem bendOrderIso_apply_ge (a b c d : ℝ) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) {x : ℝ} (hx : d ≤ x) :
    bendOrderIso a b c d hab hbd hac hcd x = x := by
  unfold bendOrderIso
  rw [joinOrderIso_apply_ge _ _ _ _ ((hab.trans hbd).le.trans hx),
    joinOrderIso_apply_ge _ _ _ _ hx]
  rfl

/-- The scalar bend moves the designated intermediate radius to its target. -/
theorem bendOrderIso_apply_middle (a b c d : ℝ) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) : bendOrderIso a b c d hab hbd hac hcd b = c := by
  unfold bendOrderIso
  rw [joinOrderIso_apply_ge _ _ _ _ hab.le,
    joinOrderIso_apply_le _ _ _ _ hbd.le, joinOrderIso_apply_ge _ _ _ _ le_rfl]
  exact affineOrderIso_apply_center _ _ _ _

end Scalar

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Changing the norm using a scalar order isomorphism, leaving every ray invariant. -/
def radialMap (e : ℝ ≃o ℝ) (x : E) : E := (e ‖x‖ / ‖x‖) • x

/-- Every radial map fixes the origin. -/
@[simp] theorem radialMap_zero (e : ℝ ≃o ℝ) : radialMap e (0 : E) = 0 := by
  simp [radialMap]

/-- A radial map transforms the norm by its defining order isomorphism. -/
theorem norm_radialMap (e : ℝ ≃o ℝ) (he : e 0 = 0) (x : E) :
    ‖radialMap e x‖ = e ‖x‖ := by
  by_cases hx : x = 0
  · simp [hx, he]
  · have hn : 0 < ‖x‖ := norm_pos_iff.2 hx
    have hen : 0 < e ‖x‖ := by simpa [he] using e.strictMono hn
    rw [radialMap, norm_smul, Real.norm_eq_abs, abs_of_pos (div_pos hen hn)]
    exact div_mul_cancel₀ _ hn.ne'

/-- Inverse radius changes undo a radial map. -/
theorem radialMap_symm_apply (e : ℝ ≃o ℝ) (he : e 0 = 0) (x : E) :
    radialMap e.symm (radialMap e x) = x := by
  by_cases hx : x = 0
  · simp [hx]
  · have hn : ‖x‖ ≠ 0 := norm_ne_zero_iff.2 hx
    have hen : e ‖x‖ ≠ 0 := by
      rw [← he, ne_eq, e.injective.eq_iff]
      exact hn
    rw [radialMap, norm_radialMap e he, e.symm_apply_apply, radialMap, smul_smul]
    have : ‖x‖ / e ‖x‖ * (e ‖x‖ / ‖x‖) = 1 := by field_simp
    rw [this, one_smul]

/-- A radial radius change is continuous, including at the origin. -/
theorem continuous_radialMap (e : ℝ ≃o ℝ) (he : e 0 = 0) :
    Continuous (radialMap e : E → E) := by
  apply continuous_iff_continuousAt.2
  intro x
  by_cases hx : x = 0
  · subst x
    rw [ContinuousAt, radialMap_zero, tendsto_zero_iff_norm_tendsto_zero]
    simp_rw [norm_radialMap e he]
    simpa only [ContinuousAt, Function.comp_def, norm_zero, he] using
      (e.continuous.comp (continuous_norm : Continuous (norm : E → ℝ))).continuousAt
        (x := (0 : E))
  · exact ((e.continuous.continuousAt.comp continuous_norm.continuousAt).div
      continuous_norm.continuousAt (norm_ne_zero_iff.2 hx)).smul continuousAt_id

/-- The homeomorphism obtained by changing radial distances. -/
def radialHomeomorph (e : ℝ ≃o ℝ) (he : e 0 = 0) : E ≃ₜ E where
  toFun := radialMap e
  invFun := radialMap e.symm
  left_inv := radialMap_symm_apply e he
  right_inv := radialMap_symm_apply e.symm (e.symm_apply_eq.mpr he.symm)
  continuous_toFun := continuous_radialMap e he
  continuous_invFun := continuous_radialMap e.symm (e.symm_apply_eq.mpr he.symm)

/-- A fixed radius gives a fixed point of the radial homeomorphism. -/
theorem radialHomeomorph_eq_self (e : ℝ ≃o ℝ) (he : e 0 = 0) {x : E}
    (hx : e ‖x‖ = ‖x‖) : radialHomeomorph e he x = x := by
  by_cases hzero : x = 0
  · subst x
    exact radialMap_zero e
  · change (e ‖x‖ / ‖x‖) • x = x
    rw [hx, div_self (norm_ne_zero_iff.2 hzero), one_smul]

/-- A radial bend fixes a central closed ball, moves one intermediate sphere, and fixes
everything outside a larger ball. -/
def radialBend (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) : E ≃ₜ E :=
  radialHomeomorph (bendOrderIso a b c d hab hbd hac hcd)
    (bendOrderIso_apply_le a b c d hab hbd hac hcd ha)

/-- A radial bend fixes the inner closed ball pointwise. -/
theorem radialBend_eq_of_norm_le (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b)
    (hbd : b < d) (hac : a < c) (hcd : c < d) {x : E} (hx : ‖x‖ ≤ a) :
    radialBend a b c d ha hab hbd hac hcd x = x :=
  radialHomeomorph_eq_self _ _ (bendOrderIso_apply_le a b c d hab hbd hac hcd hx)

/-- A radial bend fixes the complement of the outer open ball pointwise. -/
theorem radialBend_eq_of_le_norm (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b)
    (hbd : b < d) (hac : a < c) (hcd : c < d) {x : E} (hx : d ≤ ‖x‖) :
    radialBend a b c d ha hab hbd hac hcd x = x :=
  radialHomeomorph_eq_self _ _ (bendOrderIso_apply_ge a b c d hab hbd hac hcd hx)

/-- The designated radius threshold is carried exactly to its target threshold. -/
theorem norm_radialBend_le_iff (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b)
    (hbd : b < d) (hac : a < c) (hcd : c < d) (x : E) :
    ‖radialBend a b c d ha hab hbd hac hcd x‖ ≤ c ↔ ‖x‖ ≤ b := by
  change ‖radialMap _ x‖ ≤ c ↔ _
  rw [norm_radialMap _ (bendOrderIso_apply_le a b c d hab hbd hac hcd ha)]
  calc
    (bendOrderIso a b c d hab hbd hac hcd) ‖x‖ ≤ c ↔
        (bendOrderIso a b c d hab hbd hac hcd) ‖x‖ ≤
          (bendOrderIso a b c d hab hbd hac hcd) b := by
      rw [bendOrderIso_apply_middle]
    _ ↔ ‖x‖ ≤ b := (bendOrderIso a b c d hab hbd hac hcd).le_iff_le

/-- A radial bend maps the designated closed ball onto the target closed ball. -/
theorem radialBend_image_closedBall (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b)
    (hbd : b < d) (hac : a < c) (hcd : c < d) :
    radialBend (E := E) a b c d ha hab hbd hac hcd '' closedBall 0 b = closedBall 0 c := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    rw [mem_closedBall_zero_iff] at hx ⊢
    exact (norm_radialBend_le_iff a b c d ha hab hbd hac hcd x).2 hx
  · intro hy
    let e := radialBend (E := E) a b c d ha hab hbd hac hcd
    refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
    rw [mem_closedBall_zero_iff]
    apply (norm_radialBend_le_iff a b c d ha hab hbd hac hcd (e.symm y)).1
    change ‖e (e.symm y)‖ ≤ c
    simpa only [e.apply_symm_apply, mem_closedBall_zero_iff] using hy

end TopologyByExample.BrownMonotone

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.BrownMonotoneEngulfing
section _Consolidated_014

/-!
# Compactly supported motions in open cells

A radial homeomorphism with bounded support can be conjugated by an open chart
and extended over the ambient space. Compact subsets of a chart can consequently
be compressed into any neighborhood of its center.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.BrownMonotone

variable {E : Type*} {X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [TopologicalSpace X] [T2Space X] {U : Set X}

/-- The ambient image of a closed coordinate ball in a chart. -/
def chartClosedBall (e : U ≃ₜ E) (r : ℝ) : Set X :=
  (fun y ↦ (e.symm y : X)) '' closedBall 0 r

omit [NormedSpace ℝ E] [T2Space X] in
/-- Closed coordinate balls are compact in the ambient space. -/
theorem isCompact_chartClosedBall (e : U ≃ₜ E) (r : ℝ) :
    IsCompact (chartClosedBall e r) :=
  (isCompact_closedBall 0 r).image (continuous_subtypeVal.comp e.symm.continuous)

omit [NormedSpace ℝ E] [ProperSpace E] [T2Space X] in
/-- A closed coordinate ball lies inside the chart domain. -/
theorem chartClosedBall_subset (e : U ≃ₜ E) (r : ℝ) : chartClosedBall e r ⊆ U := by
  rintro _ ⟨y, _, rfl⟩
  exact (e.symm y).property

omit [NormedSpace ℝ E] [ProperSpace E] [T2Space X] in
/-- The inverse chart, regarded as an ambient map, is an open embedding. -/
theorem isOpenEmbedding_chart (hU : IsOpen U) (e : U ≃ₜ E) :
    IsOpenEmbedding (fun y : E ↦ (e.symm y : X)) :=
  hU.isOpenEmbedding_subtypeVal.comp e.symm.isOpenEmbedding

omit [NormedSpace ℝ E] [ProperSpace E] [T2Space X] in
/-- Membership in an ambient coordinate ball can be tested in coordinates. -/
theorem mem_chartClosedBall (e : U ≃ₜ E) (r : ℝ) (x : U) :
    (x : X) ∈ chartClosedBall e r ↔ ‖e x‖ ≤ r := by
  constructor
  · rintro ⟨y, hy, he⟩
    have hyx : e.symm y = x := Subtype.ext he
    have : y = e x := by simpa using congrArg e hyx
    simpa [this] using hy
  · intro hx
    exact ⟨e x, mem_closedBall_zero_iff.2 hx, congrArg Subtype.val (e.symm_apply_apply x)⟩

/-- A coordinate homeomorphism with bounded support extends to the ambient space. -/
def extendChartHomeomorph (hU : IsOpen U) (e : U ≃ₜ E) (h : E ≃ₜ E) (r : ℝ)
    (hfix : ∀ y : E, r ≤ ‖y‖ → h y = y) : X ≃ₜ X :=
  extendHomeomorph hU (isCompact_chartClosedBall e r).isClosed
    (chartClosedBall_subset e r) ((e.trans h).trans e.symm) (fun x hx ↦ by
      have hn : r ≤ ‖e x‖ := (lt_of_not_ge (fun hn ↦ hx ((mem_chartClosedBall e r x).2 hn))).le
      change e.symm (h (e x)) = x
      rw [hfix _ hn, e.symm_apply_apply])

omit [NormedSpace ℝ E] in
/-- The extended coordinate motion agrees with its chart formula. -/
theorem extendChartHomeomorph_apply (hU : IsOpen U) (e : U ≃ₜ E) (h : E ≃ₜ E) (r : ℝ)
    (hfix : ∀ y : E, r ≤ ‖y‖ → h y = y) (x : U) :
    extendChartHomeomorph hU e h r hfix x = (e.symm (h (e x)) : X) :=
  extendHomeomorph_apply_mem _ _ _ _ _ x

omit [NormedSpace ℝ E] in
/-- The extended coordinate motion fixes the complement of its coordinate support. -/
theorem extendChartHomeomorph_eq_of_notMem (hU : IsOpen U) (e : U ≃ₜ E)
    (h : E ≃ₜ E) (r : ℝ) (hfix : ∀ y : E, r ≤ ‖y‖ → h y = y)
    {x : X} (hx : x ∉ chartClosedBall e r) :
    extendChartHomeomorph hU e h r hfix x = x :=
  extendHomeomorph_eq_of_notMem _ _ _ _ _ hx

omit [ProperSpace E] in
/-- Every compact subset of a normed space can be compressed into a prescribed neighborhood
of the origin by a homeomorphism with bounded support. -/
theorem exists_radial_compression {K V : Set E} (hK : IsCompact K) (hV : V ∈ 𝓝 (0 : E)) :
    ∃ (h : E ≃ₜ E) (r : ℝ), (∀ x : E, r ≤ ‖x‖ → h x = x) ∧ h '' K ⊆ V := by
  obtain ⟨b, hb, hKb⟩ := hK.isBounded.subset_ball_lt 0 0
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_nhds_iff.1 hV
  let c := ε / 2
  have hc : 0 < c := half_pos hε
  let d := max b c + 1
  have hbd : b < d := (le_max_left b c).trans_lt (lt_add_one _)
  have hcd : c < d := (le_max_right b c).trans_lt (lt_add_one _)
  let h := radialBend (E := E) 0 b c d le_rfl hb hbd hc hcd
  refine ⟨h, d, fun x hx ↦ radialBend_eq_of_le_norm 0 b c d le_rfl hb hbd hc hcd hx, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  apply hεV
  rw [mem_ball_zero_iff]
  have hn : ‖h x‖ ≤ c := (norm_radialBend_le_iff 0 b c d le_rfl hb hbd hc hcd x).2
    (mem_ball_zero_iff.1 (hKb hx)).le
  exact hn.trans_lt (half_lt_self hε)

/-- A compact subset of an open cell can be compressed into any neighborhood of its chart
center by an ambient homeomorphism fixing the complement of the cell. -/
theorem exists_compression_of_open_chart (hU : IsOpen U) (e : U ≃ₜ E)
    {K B : Set X} (hK : IsCompact K) (hKU : K ⊆ U)
    (hB : B ∈ 𝓝 (e.symm 0 : X)) :
    ∃ h : X ≃ₜ X, EqOn h id Uᶜ ∧ h '' K ⊆ B := by
  have hKsub : IsCompact ((Subtype.val : U → X) ⁻¹' K) :=
    IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hK (by simpa using hKU)
  have hW : (fun y : E ↦ (e.symm y : X)) ⁻¹' B ∈ 𝓝 0 :=
    (continuous_subtypeVal.comp e.symm.continuous).continuousAt.preimage_mem_nhds hB
  obtain ⟨h, r, hfix, himage⟩ := exists_radial_compression
    (hKsub.image e.continuous) hW
  refine ⟨extendChartHomeomorph hU e h r hfix, ?_, ?_⟩
  · intro x hx
    exact extendChartHomeomorph_eq_of_notMem hU e h r hfix
      (fun hxK ↦ hx (chartClosedBall_subset e r hxK))
  · rintro _ ⟨x, hx, rfl⟩
    let z : U := ⟨x, hKU hx⟩
    have hz : h (e z) ∈ (fun y : E ↦ (e.symm y : X)) ⁻¹' B :=
      himage ⟨e z, ⟨z, hx, rfl⟩, rfl⟩
    change extendChartHomeomorph hU e h r hfix z ∈ B
    rw [extendChartHomeomorph_apply]
    exact hz

omit [T2Space X] in
/-- A homeomorphism fixing the complement of a set preserves that set. -/
theorem image_eq_self_of_eqOn_compl (h : X ≃ₜ X) {A : Set X}
    (hfix : EqOn h id Aᶜ) : h '' A = A := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    by_contra hnot
    have he : h (h x) = h x := hfix hnot
    exact hnot ((h.injective he).symm ▸ hx)
  · intro hy
    refine ⟨h.symm y, ?_, h.apply_symm_apply y⟩
    by_contra hnot
    have he : h (h.symm y) = h.symm y := hfix hnot
    rw [h.apply_symm_apply] at he
    exact hnot (he ▸ hy)

/-- Two nested open cells allow a compact subset of the outer cell to be engulfed by the
inner cell while fixing a prescribed compact subset of the inner cell. The coordinate centers
are assumed to agree; translating the outer coordinates gives this normalization. -/
theorem exists_engulfing_of_center_eq {V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ⊆ V) (eU : U ≃ₜ E) (eV : V ≃ₜ E)
    (hcenter : (eU.symm 0 : X) = (eV.symm 0 : X))
    {K L : Set X} (hK : IsCompact K) (hKU : K ⊆ U) (hL : IsCompact L) (hLV : L ⊆ V) :
    ∃ h : X ≃ₜ X, EqOn h id K ∧ EqOn h id Vᶜ ∧ L ⊆ h '' U := by
  let f : E → X := fun y ↦ (eV.symm y : X)
  have hf : IsOpenEmbedding f := isOpenEmbedding_chart hV eV
  have hzero : f 0 ∈ U := by
    change (eV.symm 0 : X) ∈ U
    rw [← hcenter]
    exact (eU.symm 0).property
  have hW : f ⁻¹' U ∈ 𝓝 (0 : E) := hf.continuous.continuousAt.preimage_mem_nhds
    (hU.mem_nhds hzero)
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.1 hW
  let r := ε / 2
  let s := r / 2
  have hr : 0 < r := half_pos hε
  have hs : 0 < s := half_pos hr
  have hsr : s < r := half_lt_self hr
  have hball : chartClosedBall eV r ⊆ U := by
    rintro _ ⟨y, hy, rfl⟩
    exact hεU (mem_ball_zero_iff.2
      ((mem_closedBall_zero_iff.1 hy).trans_lt (half_lt_self hε)))
  have hB : f '' ball 0 s ∈ 𝓝 (eU.symm 0 : X) := by
    rw [hcenter]
    exact hf.image_mem_nhds.2 (ball_mem_nhds 0 hs)
  obtain ⟨ρ, hρfix, hρK⟩ := exists_compression_of_open_chart hU eU hK hKU hB
  have hρfixV : EqOn ρ id Vᶜ := fun x hx ↦ hρfix (fun hxU ↦ hx (hUV hxU))
  have hρV : ρ '' V = V := image_eq_self_of_eqOn_compl ρ hρfixV
  have hρU : ρ '' U = U := image_eq_self_of_eqOn_compl ρ hρfix
  have hρLV : ρ '' L ⊆ V := hρV ▸ image_mono hLV
  have hcoord : IsCompact ((Subtype.val : V → X) ⁻¹' (ρ '' L)) :=
    IsEmbedding.subtypeVal.isInducing.isCompact_preimage'
      (hL.image ρ.continuous) (by simpa using hρLV)
  obtain ⟨c, hrc, hLc⟩ := (hcoord.image eV.continuous).isBounded.subset_ball_lt r 0
  let d := c + 1
  have hcd : c < d := lt_add_one c
  have hrd : r < d := hrc.trans hcd
  let σ₀ := radialBend (E := E) s r c d hs.le hsr hrd (hsr.trans hrc) hcd
  have hσfix : ∀ y : E, d ≤ ‖y‖ → σ₀ y = y := fun y hy ↦
    radialBend_eq_of_le_norm s r c d hs.le hsr hrd (hsr.trans hrc) hcd hy
  let σ := extendChartHomeomorph hV eV σ₀ d hσfix
  have hσsmall : EqOn σ id (f '' ball 0 s) := by
    rintro x ⟨y, hy, rfl⟩
    rw [extendChartHomeomorph_apply]
    simp only [eV.apply_symm_apply]
    rw [radialBend_eq_of_norm_le s r c d hs.le hsr hrd (hsr.trans hrc) hcd
      (mem_ball_zero_iff.1 hy).le]
    rfl
  have hσimage : ρ '' L ⊆ σ '' U := by
    intro x hx
    let z : V := ⟨x, hρLV hx⟩
    have hz : eV z ∈ closedBall 0 c := ball_subset_closedBall (hLc ⟨z, hx, rfl⟩)
    rw [← radialBend_image_closedBall s r c d hs.le hsr hrd (hsr.trans hrc) hcd] at hz
    obtain ⟨y, hy, he⟩ := hz
    refine ⟨f y, hball ⟨y, hy, rfl⟩, ?_⟩
    change extendChartHomeomorph hV eV σ₀ d hσfix (eV.symm y) = x
    rw [extendChartHomeomorph_apply, eV.apply_symm_apply]
    rw [he, eV.symm_apply_apply]
  refine ⟨(ρ.trans σ).trans ρ.symm, ?_, ?_, ?_⟩
  · intro x hx
    change ρ.symm (σ (ρ x)) = x
    rw [hσsmall (hρK (mem_image_of_mem ρ hx)), id_eq, ρ.symm_apply_apply]
  · intro x hx
    have hσx : σ x = x := extendChartHomeomorph_eq_of_notMem hV eV σ₀ d hσfix
      (fun hxK ↦ hx (chartClosedBall_subset eV d hxK))
    change ρ.symm (σ (ρ x)) = x
    rw [hρfixV hx, id_eq, hσx]
    exact ρ.injective (by simpa using (hρfixV hx).symm)
  · intro x hx
    obtain ⟨z, hz, he⟩ := hσimage (mem_image_of_mem ρ hx)
    obtain ⟨w, hw, rfl⟩ := hρU.symm ▸ hz
    refine ⟨w, hw, ?_⟩
    change ρ.symm (σ (ρ w)) = x
    rw [he, ρ.symm_apply_apply]

/-- Compact engulfing for nested open cells, with the earlier compact set fixed pointwise. -/
theorem exists_engulfing {V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ⊆ V) (eU : U ≃ₜ E) (eV : V ≃ₜ E)
    {K L : Set X} (hK : IsCompact K) (hKU : K ⊆ U) (hL : IsCompact L) (hLV : L ⊆ V) :
    ∃ h : X ≃ₜ X, EqOn h id K ∧ EqOn h id Vᶜ ∧ L ⊆ h '' U := by
  let p : V := ⟨eU.symm 0, hUV (eU.symm 0).property⟩
  let eV' := eV.trans (Homeomorph.subRight (eV p))
  have hp : eV' p = 0 := sub_self _
  have hc : (eU.symm 0 : X) = (eV'.symm 0 : X) := by
    have : eV'.symm 0 = p := eV'.injective (by rw [eV'.apply_symm_apply, hp])
    exact (congrArg Subtype.val this).symm
  exact exists_engulfing_of_center_eq hU hV hUV eU eV' hc hK hKU hL hLV

end TopologyByExample.BrownMonotone

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.BrownMonotoneUnion
section _Consolidated_015

/-!
# Monotone unions of open cells

An increasing countable open cover by copies of a proper real normed space has
a union homeomorphic to that space. The proof repeatedly engulfs compact sets
while keeping earlier coordinate balls fixed, then glues the stabilized maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.BrownMonotone

variable {E : Type*} {X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [TopologicalSpace X]

/-- A positive open ball is homeomorphic to its ambient real normed space. -/
def ballHomeomorph (r : ℝ) (hr : 0 < r) : E ≃ₜ ball (0 : E) r :=
  Homeomorph.unitBall.trans (OpenPartialHomeomorph.unitBallBall 0 r hr).toHomeomorphSourceTarget

/-- A chart of the union whose whole image is contained in one stage. -/
structure BoundedChart (U : ℕ → Set X) (E : Type*) [TopologicalSpace E] where
  /-- The coordinate map into the eventual union. -/
  map : E → X
  /-- Coordinates embed as an open subspace. -/
  isOpenEmbedding_map : IsOpenEmbedding map
  /-- A stage containing the whole coordinate image. -/
  index : ℕ
  /-- The image remains inside the recorded stage. -/
  range_subset : range map ⊆ U index

variable {U : ℕ → Set X}

omit [NormedSpace ℝ E] [ProperSpace E] in
/-- An increasing open cover by Hausdorff spaces is Hausdorff. -/
theorem t2Space_of_open_exhaustion (hU : ∀ n, IsOpen (U n)) (hmono : Monotone U)
    (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) : T2Space X := by
  rw [t2Space_iff_disjoint_nhds]
  intro x y hxy
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hcover.symm ▸ mem_univ x)
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hcover.symm ▸ mem_univ y)
  let a : U (max n m) := ⟨x, hmono (le_max_left n m) hn⟩
  let b : U (max n m) := ⟨y, hmono (le_max_right n m) hm⟩
  let : T2Space (U (max n m)) := (e (max n m)).symm.t2Space
  have hab : a ≠ b := fun he ↦ hxy (congrArg Subtype.val he)
  have hf := (hU (max n m)).isOpenEmbedding_subtypeVal
  rw [← hf.map_nhds_eq a, ← hf.map_nhds_eq b]
  exact (disjoint_map hf.injective).2 (disjoint_nhds_nhds.2 hab)

omit [NormedSpace ℝ E] in
/-- A countable open-cell cover supplies a countable compact cover of the union. -/
theorem exists_compact_cover (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) :
    ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ ⋃ n, K n = univ := by
  have hstage : ∀ n, IsSigmaCompact (U n) := by
    intro n
    have h := isSigmaCompact_univ.image
      (continuous_subtypeVal.comp (e n).symm.continuous)
    convert h using 1
    ext x
    simp only [mem_image, mem_univ, true_and]
    constructor
    · intro hx
      exact ⟨e n ⟨x, hx⟩, congrArg Subtype.val ((e n).symm_apply_apply ⟨x, hx⟩)⟩
    · rintro ⟨y, rfl⟩
      exact ((e n).symm y).property
  have h := isSigmaCompact_iUnion U hstage
  rw [hcover] at h
  exact h

variable [T2Space X]

/-- Enlarge a bounded chart to cover one compact target set while keeping a coordinate ball
fixed. The next, slightly larger coordinate ball contains the target set. -/
theorem BoundedChart.exists_grow (hU : ∀ n, IsOpen (U n)) (hmono : Monotone U)
    (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E)
    (s : BoundedChart U E) (n : ℕ) {L : Set X} (hL : IsCompact L) :
    ∃ t : BoundedChart U E,
      EqOn t.map s.map (closedBall 0 (n : ℝ)) ∧
        L ⊆ t.map '' ball 0 ((n : ℝ) + 1) := by
  obtain ⟨j, hj⟩ := hL.elim_directed_cover U hU (by rw [hcover]; exact subset_univ _)
    hmono.directed_le
  let k := max s.index j
  have hsk : range s.map ⊆ U k := s.range_subset.trans (hmono (le_max_left _ _))
  have hLk : L ⊆ U k := hj.trans (hmono (le_max_right _ _))
  let A := s.map '' ball 0 ((n : ℝ) + 1)
  have hA : IsOpen A := s.isOpenEmbedding_map.isOpenMap _ isOpen_ball
  have hAk : A ⊆ U k := (image_subset_range _ _).trans hsk
  let eA : A ≃ₜ E := (s.isOpenEmbedding_map.isEmbedding.homeomorphImage
    (ball 0 ((n : ℝ) + 1))).symm.trans (ballHomeomorph _ (by positivity)).symm
  have hK : IsCompact (s.map '' closedBall 0 (n : ℝ)) :=
    (isCompact_closedBall _ _).image s.isOpenEmbedding_map.continuous
  have hKA : s.map '' closedBall 0 (n : ℝ) ⊆ A :=
    image_mono (closedBall_subset_ball (lt_add_one _))
  obtain ⟨h, hfix, hfixk, hLA⟩ :=
    exists_engulfing hA (hU k) hAk eA (e k) hK hKA hL hLk
  have hk : h '' U k = U k := image_eq_self_of_eqOn_compl h hfixk
  let t : BoundedChart U E :=
    { map := h ∘ s.map
      isOpenEmbedding_map := h.isOpenEmbedding.comp s.isOpenEmbedding_map
      index := k
      range_subset := by
        rintro _ ⟨x, rfl⟩
        rw [← hk]
        exact mem_image_of_mem h (hsk (mem_range_self x)) }
  refine ⟨t, ?_, ?_⟩
  · intro x hx
    exact hfix (mem_image_of_mem s.map hx)
  · simpa only [t, A, image_comp] using hLA

/-- Brown's monotone union theorem for a proper real normed space, with Hausdorffness supplied
explicitly for the engulfing construction. -/
theorem nonempty_homeomorph_of_open_exhaustion_aux (hU : ∀ n, IsOpen (U n))
    (hmono : Monotone U) (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) :
    Nonempty (X ≃ₜ E) := by
  obtain ⟨K, hK, hKcover⟩ := exists_compact_cover hcover e
  let initial : BoundedChart U E :=
    { map := fun y ↦ ((e 0).symm y : X)
      isOpenEmbedding_map := isOpenEmbedding_chart (hU 0) (e 0)
      index := 0
      range_subset := by rintro _ ⟨y, rfl⟩; exact ((e 0).symm y).property }
  have hstep := fun n (s : BoundedChart U E) ↦ s.exists_grow hU hmono hcover e n (hK n)
  let next := fun n s ↦ Classical.choose (hstep n s)
  let S : ℕ → BoundedChart U E := fun n ↦ Nat.rec initial (fun n s ↦ next n s) n
  have hS (n : ℕ) :
      EqOn (S (n + 1)).map (S n).map (closedBall 0 (n : ℝ)) ∧
        K n ⊆ (S (n + 1)).map '' ball 0 ((n : ℝ) + 1) :=
    Classical.choose_spec (hstep n (S n))
  let D : StabilizingEmbeddings E X :=
    { core := fun n ↦ ball 0 (n : ℝ)
      isOpen_core := fun _ ↦ isOpen_ball
      monotone_core := fun n m hnm ↦ ball_subset_ball (Nat.cast_le.2 hnm)
      cover_core := iUnion_ball_nat 0
      map := fun n ↦ (S n).map
      isOpenEmbedding_map := fun n ↦ (S n).isOpenEmbedding_map
      agree := by
        intro n m hnm x hx
        induction m, hnm using Nat.le_induction with
        | base => rfl
        | succ m hnm ih =>
          rw [(hS m).1 (closedBall_subset_closedBall (Nat.cast_le.2 hnm)
            (ball_subset_closedBall hx))]
          exact ih
      cover_image := by
        apply eq_univ_of_forall
        intro x
        obtain ⟨n, hn⟩ := mem_iUnion.1 (hKcover.symm ▸ mem_univ x)
        exact mem_iUnion.2 ⟨n + 1, by simpa only [Nat.cast_add, Nat.cast_one] using (hS n).2 hn⟩ }
  exact ⟨D.homeomorph.symm⟩

omit [T2Space X] in
/-- An increasing countable union of open copies of a proper real normed space is homeomorphic
to that space. No compatibility between the individual charts is required. -/
theorem nonempty_homeomorph_of_open_exhaustion (hU : ∀ n, IsOpen (U n))
    (hmono : Monotone U) (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) :
    Nonempty (X ≃ₜ E) := by
  let : T2Space X := t2Space_of_open_exhaustion hU hmono hcover e
  exact nonempty_homeomorph_of_open_exhaustion_aux hU hmono hcover e

end TopologyByExample.BrownMonotone

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.ButterflyNonextension
section _Consolidated_016

/-!
# Butterfly wings obstruct extension from a dense subspace

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample

/-- A dense continuous map omitting a butterfly point admits an interval-valued
continuous function which cannot extend across that point. -/
theorem exists_nonextension_of_butterfly {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : Y → X)
    (he : Continuous e) (hd : DenseRange e) (p : X) (hp : ∀ y, e y ≠ p)
    (U V : Set X) (hU : IsOpen U) (hV : IsOpen V) (hUV : Disjoint U V)
    (hc : U ∪ V = {p}ᶜ) (hpU : p ∈ closure U) (hpV : p ∈ closure V) :
    ∃ f : C(Y, unitInterval), ∀ g : C(X, unitInterval), ∃ y, g (e y) ≠ f y := by
  classical
  let W : Set Y := e ⁻¹' U
  have hWc : Wᶜ = e ⁻¹' V := by
    ext y
    change (e y ∉ U) ↔ e y ∈ V
    constructor
    · intro hy
      have hmem : e y ∈ U ∪ V := by
        rw [hc]
        exact hp y
      exact hmem.resolve_left hy
    · intro hy hu
      exact disjoint_left.mp hUV hu hy
  have hW : IsClopen W :=
    ⟨isOpen_compl_iff.mp (hWc ▸ hV.preimage he), hU.preimage he⟩
  let f : C(Y, unitInterval) := ⟨fun y ↦ if e y ∈ U then 0 else 1,
    continuous_const.if (fun y hy ↦ by
      have hn : frontier W = ∅ := hW.frontier_eq
      exact (hn ▸ hy).elim) continuous_const⟩
  refine ⟨f, ?_⟩
  intro g
  by_contra hn
  push Not at hn
  have hzero : U ∩ range e ⊆ {x | g x = 0} := by
    rintro x ⟨hx, y, rfl⟩
    change g (e y) = 0
    rw [hn y]
    simp [f, hx]
  have hone : V ∩ range e ⊆ {x | g x = 1} := by
    rintro x ⟨hx, y, rfl⟩
    change g (e y) = 1
    rw [hn y]
    have hxu : e y ∉ U := fun hu ↦ disjoint_left.mp hUV hu hx
    simp [f, hxu]
  have hpu : p ∈ closure (U ∩ range e) :=
    closure_minimal (hd.open_subset_closure_inter hU) isClosed_closure hpU
  have hpv : p ∈ closure (V ∩ range e) :=
    closure_minimal (hd.open_subset_closure_inter hV) isClosed_closure hpV
  have hg0 : g p = 0 :=
    closure_minimal hzero (isClosed_eq g.continuous continuous_const) hpu
  have hg1 : g p = 1 :=
    closure_minimal hone (isClosed_eq g.continuous continuous_const) hpv
  exact zero_ne_one (hg0.symm.trans hg1)

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.CauchySequenceCompletion
section _Consolidated_017

/-!
# Completion as equivalence classes of Cauchy sequences

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Filter Topology UniformSpace Set
namespace TopologyByExample.CauchySequenceCompletion
variable (X : Type*) [MetricSpace X]

/-- The Cauchy sequences of the original metric space. -/
def Sequences := {u : ℕ → X // CauchySeq u}

variable {X}

/-- The image of a Cauchy sequence in the completion is Cauchy. -/
theorem cauchy_coe (u : Sequences X) :
    CauchySeq (fun n ↦ (u.val n : Completion X)) := by
  simpa only [CauchySeq, Filter.map_map, Function.comp_def] using
    u.property.map (Completion.uniformContinuous_coe X)

/-- The limit in the completion associated to a Cauchy sequence. -/
def sequenceLimit (u : Sequences X) : Completion X :=
  (cauchySeq_tendsto_of_complete (cauchy_coe u)).choose

/-- The canonical images converge to the associated limit. -/
theorem tendsto_sequenceLimit (u : Sequences X) :
    Tendsto (fun n ↦ (u.val n : Completion X)) atTop (𝓝 (sequenceLimit u)) :=
  (cauchySeq_tendsto_of_complete (cauchy_coe u)).choose_spec

/-- Coordinate distances converge to the distance between the associated limits. -/
theorem tendsto_distance (u v : Sequences X) :
    Tendsto (fun n ↦ dist (u.val n) (v.val n)) atTop
      (𝓝 (dist (sequenceLimit u) (sequenceLimit v))) := by
  simpa only [Completion.dist_eq] using (tendsto_sequenceLimit u).dist (tendsto_sequenceLimit v)

/-- The source equivalence relation is exactly equality of associated limits. -/
theorem equivalent_iff (u v : Sequences X) :
    Tendsto (fun n ↦ dist (u.val n) (v.val n)) atTop (𝓝 0) ↔
      sequenceLimit u = sequenceLimit v := by
  constructor
  · intro h
    exact dist_eq_zero.mp (tendsto_nhds_unique (tendsto_distance u v) h)
  · intro h
    simpa only [h, dist_self] using tendsto_distance u v

/-- Cauchy sequences are equivalent when their coordinate distances tend to zero. -/
def sequenceSetoid (X : Type*) [MetricSpace X] : Setoid (Sequences X) where
  r u v := Tendsto (fun n ↦ dist (u.val n) (v.val n)) atTop (𝓝 0)
  iseqv := ⟨fun u ↦ (equivalent_iff u u).mpr rfl,
    fun h ↦ (equivalent_iff _ _).mpr ((equivalent_iff _ _).mp h).symm,
    fun h k ↦ (equivalent_iff _ _).mpr
      (((equivalent_iff _ _).mp h).trans ((equivalent_iff _ _).mp k))⟩

/-- The quotient carrier used by the Cauchy completion construction. -/
def Space (X : Type*) [MetricSpace X] := Quotient (sequenceSetoid X)

/-- The quotient map to the uniform-space completion. -/
def toCompletion : Space X → Completion X :=
  Quotient.lift sequenceLimit (fun _ _ h ↦ (equivalent_iff _ _).mp h)

/-- This quotient map is injective. -/
theorem toCompletion_injective : Function.Injective (toCompletion (X := X)) := by
  intro a b
  induction a using Quotient.inductionOn with | h u =>
    induction b using Quotient.inductionOn with | h v =>
      intro h
      exact Quotient.sound ((equivalent_iff u v).mpr h)

/-- Every point of the completion is represented by a Cauchy sequence. -/
theorem toCompletion_surjective : Function.Surjective (toCompletion (X := X)) := by
  intro z
  obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp (Completion.denseRange_coe z)
  choose u hu using hv
  have ht' : Tendsto (fun n ↦ (u n : Completion X)) atTop (𝓝 z) := by
    simpa only [hu] using ht
  have hc : CauchySeq u := by
    apply (Completion.isUniformInducing_coe X).cauchy_map_iff.mp
    simpa only [Filter.map_map, Function.comp_def] using ht'.cauchy_map
  refine ⟨Quotient.mk _ ⟨u, hc⟩, ?_⟩
  exact tendsto_nhds_unique (tendsto_sequenceLimit ⟨u, hc⟩) ht'

/-- The metric on the sequence quotient, obtained from its injective limit map. -/
instance : MetricSpace (Space X) :=
  MetricSpace.induced toCompletion toCompletion_injective inferInstance

/-- The limit map preserves distances. -/
theorem isometry_toCompletion : Isometry (toCompletion (X := X)) :=
  isometry_iff_dist_eq.mpr (fun _ _ ↦ rfl)

/-- The source sequence quotient is isometrically equivalent to the completion. -/
def completionEquiv : Space X ≃ᵢ Completion X where
  toEquiv := Equiv.ofBijective toCompletion ⟨toCompletion_injective, toCompletion_surjective⟩
  isometry_toFun := isometry_toCompletion

/-- The sequence quotient is complete. -/
instance : CompleteSpace (Space X) := completionEquiv.completeSpace

/-- The quotient metric is exactly the limit of the distances between representatives. -/
theorem distance_limit (u v : Sequences X) :
    Tendsto (fun n ↦ dist (u.val n) (v.val n)) atTop
      (𝓝 (@dist (Space X) inferInstance
        (Quotient.mk (sequenceSetoid X) u) (Quotient.mk (sequenceSetoid X) v))) :=
  tendsto_distance u v

/-- Embed a point by its constant sequence. -/
def embed (x : X) : Space X :=
  Quotient.mk (sequenceSetoid X) ⟨fun _ ↦ x, tendsto_const_nhds.cauchy_map⟩

/-- The constant sequence corresponds to the canonical completion embedding. -/
theorem toCompletion_embed (x : X) : toCompletion (embed x) = (x : Completion X) :=
  tendsto_nhds_unique (tendsto_sequenceLimit _) tendsto_const_nhds

/-- The constant-sequence embedding preserves distances. -/
theorem isometry_embed : Isometry (embed (X := X)) := by
  apply isometry_iff_dist_eq.mpr
  intro x y
  rw [← isometry_toCompletion.dist_eq, toCompletion_embed, toCompletion_embed,
    Completion.dist_eq]

/-- The image of the original space is dense in its sequence quotient. -/
theorem denseRange_embed : DenseRange (embed (X := X)) := by
  have hd := (completionEquiv (X := X)).symm.surjective.denseRange.comp Completion.denseRange_coe
    completionEquiv.symm.continuous
  convert hd using 1
  funext x
  apply completionEquiv.injective
  simp only [Function.comp_apply, IsometryEquiv.apply_symm_apply]
  exact toCompletion_embed x

/-- Completeness and the dense isometric embedding for the sequence construction. -/
theorem completion_spec : CompleteSpace (Space X) ∧ Isometry (embed (X := X)) ∧
    DenseRange (embed (X := X)) :=
  ⟨inferInstance, isometry_embed, denseRange_embed⟩

end TopologyByExample.CauchySequenceCompletion

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.ClosedChildren
section _Consolidated_018

/-!
# An uncountable closed discrete set of children

Choose a vertex whose label exceeds that of another vertex. Select as many of
its children as the smaller label allows. At the parent we can delete all of
the selected branches at once. Elsewhere the whole subtree or its complement
gives a neighbourhood meeting the selected set in at most its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal
open TopologyByExample.Spaces.BranchCard

namespace TopologyByExample.Spaces.Branch

local instance : Fact (∀ x, ℵ₀ < BranchCard.k x) := ⟨BranchCard.large⟩

/-- The vertices with distinct uncountable labels contain an uncountable closed
discrete subspace. -/
theorem closed_discrete :
    ∃ D : Set (X BranchCard.k), IsClosed D ∧ DiscreteTopology D ∧ Uncountable D := by
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  obtain ⟨x, y, hxy⟩ : ∃ x y : List I, k y < k x := by
    rcases lt_or_gt_of_ne (BranchCard.inj.ne (List.cons_ne_nil i [])) with h | h
    · exact ⟨_, _, h⟩
    exact ⟨_, _, h⟩
  obtain ⟨S, hs⟩ := le_mk_iff_exists_set.mp (BranchCard.bound y)
  let child (j : I) := pt k (j :: x)
  let D := child '' S
  have hu : Uncountable D := by
    apply aleph0_lt_mk_iff.mp
    have hi : Function.Injective child := fun _ _ h ↦ (List.cons.inj h).1
    rw [show #D = #S from mk_image_eq hi, hs]
    exact large y
  have isolate (z : X k) : ∃ U : Set (X k), IsOpen U ∧ z ∈ U ∧ U ∩ D ⊆ {z} := by
    by_cases hz : z = pt k x
    · subst z
      have hs' : #S < k x := hs.trans_lt hxy
      refine ⟨basic k (pt k x) S, basic_open k _ _ hs', mem_basic _ _ _, ?_⟩
      rintro _ ⟨h, j, hj, rfl⟩
      rcases h with h | ⟨b, hb, hbj⟩
      · exact h
      have he : b :: x = j :: x := hbj.eq_of_length rfl
      exact (hb ((List.cons.inj he).1.symm ▸ hj)).elim
    by_cases hz' : z ∈ basic k (pt k x) ∅
    · obtain ⟨j, _, hj⟩ := Or.resolve_left hz' hz
      refine ⟨basic k z ∅, basic_open k _ _ (empty_lt _ _), mem_basic _ _ _, ?_⟩
      rintro _ ⟨h, b, _, rfl⟩
      have he : val k z = b :: x :=
        (basic_suffix k h).eq_of_length_le hj.length_le
      exact he.symm
    refine ⟨(basic k (pt k x) ∅)ᶜ, (basic_closed k _ _).isOpen_compl, hz', ?_⟩
    rintro _ ⟨h, j, _, rfl⟩
    exact (h (Or.inr ⟨j, notMem_empty j, List.suffix_refl _⟩)).elim
  refine ⟨D, ?_, ?_, hu⟩
  · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro z hz
    obtain ⟨U, ho, hzu, hu⟩ := isolate z
    refine Filter.mem_of_superset (ho.mem_nhds hzu) ?_
    intro w hw hd
    exact hz ((show w = z from hu ⟨hw, hd⟩) ▸ hd)
  · rw [discreteTopology_subtype_iff']
    intro z hz
    obtain ⟨U, ho, hzu, hu⟩ := isolate z
    exact ⟨U, ho, Subset.antisymm hu (singleton_subset_iff.mpr ⟨hzu, hz⟩)⟩

end TopologyByExample.Spaces.Branch

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.ClosureComplementWords
section _Consolidated_019

/-!
# The fourteen closure–complement words

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set
namespace TopologyByExample.ClosureComplementWords
variable {X : Type*} [TopologicalSpace X]

/-- The seven words without a final complement. -/
def positive (A : Set X) : Fin 7 → Set X
  | 0 => A
  | 1 => closure A
  | 2 => interior A
  | 3 => closure (interior A)
  | 4 => interior (closure A)
  | 5 => closure (interior (closure A))
  | 6 => interior (closure (interior A))

/-- Adding an optional final complement gives fourteen candidate words. -/
def word (A : Set X) (p : Fin 7 × Bool) : Set X :=
  if p.2 then (positive A p.1)ᶜ else positive A p.1

/-- Index transition for closure. -/
def closeIndex : Fin 7 → Fin 7
  | 0 => 1 | 1 => 1 | 2 => 3 | 3 => 3 | 4 => 5 | 5 => 5 | 6 => 3

/-- Index transition for interior. -/
def interiorIndex : Fin 7 → Fin 7
  | 0 => 2 | 1 => 4 | 2 => 2 | 3 => 6 | 4 => 4 | 5 => 4 | 6 => 6

/-- Closure preserves the seven positive words. -/
theorem closure_positive (A : Set X) (i : Fin 7) :
    closure (positive A i) = positive A (closeIndex i) := by
  fin_cases i <;> simp [positive, closeIndex]

/-- Interior preserves the seven positive words. -/
theorem interior_positive (A : Set X) (i : Fin 7) :
    interior (positive A i) = positive A (interiorIndex i) := by
  fin_cases i <;> simp [positive, interiorIndex]

/-- Sets obtainable by finitely many closures and complements. -/
inductive Reachable (A : Set X) : Set X → Prop
  | base : Reachable A A
  | close {B} : Reachable A B → Reachable A (closure B)
  | compl {B} : Reachable A B → Reachable A Bᶜ

/-- Interior is expressible using complement, closure, and complement. -/
theorem Reachable.interior {A B : Set X} (h : Reachable A B) : Reachable A (interior B) := by
  simpa only [closure_compl, compl_compl] using h.compl.close.compl

/-- Every positive word is reachable. -/
theorem reachable_positive (A : Set X) (i : Fin 7) : Reachable A (positive A i) := by
  have h := Reachable.base (A := A)
  fin_cases i
  · exact h
  · exact h.close
  · exact h.interior
  · exact h.interior.close
  · exact h.close.interior
  · exact h.close.interior.close
  · exact h.interior.close.interior

/-- Every one of the fourteen words is reachable. -/
theorem reachable_word (A : Set X) (p : Fin 7 × Bool) : Reachable A (word A p) := by
  rcases p with ⟨i, b⟩
  cases b
  · exact reachable_positive A i
  · exact (reachable_positive A i).compl

/-- Complement stays within the fourteen-word family. -/
theorem compl_word (A : Set X) (i : Fin 7) (b : Bool) :
    (word A (i, b))ᶜ = word A (i, !b) := by
  cases b <;> simp [word]

/-- Closure stays within the fourteen-word family. -/
theorem closure_word (A : Set X) (i : Fin 7) (b : Bool) :
    closure (word A (i, b)) = word A (if b then interiorIndex i else closeIndex i, b) := by
  cases b <;> simp [word, closure_positive, closure_compl, interior_positive]

/-- These fourteen words exhaust all iterated closures and complements. -/
theorem reachable_iff (A B : Set X) : Reachable A B ↔ B ∈ range (word A) := by
  constructor
  · intro h
    induction h with
    | base => exact ⟨(0, false), rfl⟩
    | @close B h ih =>
      obtain ⟨⟨i, b⟩, rfl⟩ := ih
      exact ⟨(if b then interiorIndex i else closeIndex i, b), (closure_word A i b).symm⟩
    | @compl B h ih =>
      obtain ⟨⟨i, b⟩, rfl⟩ := ih
      exact ⟨(i, !b), (compl_word A i b).symm⟩
  · rintro ⟨p, rfl⟩
    exact reachable_word A p

end TopologyByExample.ClosureComplementWords

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.ClosuresMeet
section _Consolidated_020

/-!
# Spaces in which the closures of any two nonempty open sets meet

Several classical countable connected Hausdorff spaces (the Golomb space, the Kirch space, the
irrational slope topology) are connected for the same reason: the closures of any two nonempty
open sets meet. In this file we record what that condition gives.

## Main statements

* `TopologyByExample.closure_inter_closure_nonempty_of_mem_nhds`: under the condition, the closures
  of a neighbourhood of `x` and of a neighbourhood of `y` meet.
* `TopologyByExample.preconnectedSpace_and_not_t25_of_closure_inter_closure`: under the condition,
  the space is preconnected, no two points have neighbourhoods with disjoint closures, and it is
  Urysohn (T₂½) only if it has at most one point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If the closures of any two nonempty open sets meet, then the closures of any neighbourhood
of `x` and any neighbourhood of `y` meet. -/
theorem closure_inter_closure_nonempty_of_mem_nhds
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty)
    {x y : X} {s t : Set X} (hs : s ∈ 𝓝 x) (ht : t ∈ 𝓝 y) : (closure s ∩ closure t).Nonempty :=
  (h _ _ isOpen_interior isOpen_interior ⟨x, mem_interior_iff_mem_nhds.2 hs⟩
    ⟨y, mem_interior_iff_mem_nhds.2 ht⟩).mono
    (inter_subset_inter (closure_mono interior_subset) (closure_mono interior_subset))

/-- If the closures of any two nonempty open sets meet, then the space is preconnected. -/
theorem preconnectedSpace_of_closure_inter_closure
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty) : PreconnectedSpace X := by
  refine preconnectedSpace_iff_clopen.2 fun u hu ↦ ?_
  rw [or_iff_not_imp_left, ← ne_eq, ne_empty_iff_nonempty]
  intro hne
  by_contra hne'
  have hc : uᶜ.Nonempty := by
    by_contra h'
    exact hne' (by simpa [not_nonempty_iff_eq_empty] using h')
  obtain ⟨z, hz, hz'⟩ := h u uᶜ hu.isOpen hu.compl.isOpen hne hc
  rw [hu.isClosed.closure_eq, hu.compl.isClosed.closure_eq] at *
  exact hz' hz

/-- **The closures of any two nonempty open sets meet.** In a space where the closures of any two
nonempty open sets meet, the space is preconnected, the closures of a neighbourhood of any point
and a neighbourhood of any point meet, and the space is Urysohn (T₂½) only if it has at most one
point. -/
theorem preconnectedSpace_and_not_t25_of_closure_inter_closure
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty) :
    PreconnectedSpace X ∧
      (∀ x y : X, ∀ s ∈ 𝓝 x, ∀ t ∈ 𝓝 y, (closure s ∩ closure t).Nonempty) ∧
      (T25Space X → Subsingleton X) := by
  refine ⟨preconnectedSpace_of_closure_inter_closure h,
    fun x y s hs t ht ↦ closure_inter_closure_nonempty_of_mem_nhds h hs ht, fun _ ↦ ?_⟩
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure hxy
  exact (closure_inter_closure_nonempty_of_mem_nhds h hs ht).ne_empty hst.inter_eq

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.CollapseQuotient
section _Consolidated_021

/-!
# Collapsing a closed set to a point

For a subset `A` of a space `X`, the quotient `X / A` identifies all points of `A` with each other
and nothing else. We show that collapsing a closed set preserves the T₁ property, normality,
perfect normality and paracompactness (for paracompact normal spaces), and the Baire property when
`A` has empty interior; and that collapsing a closed subset of a metrizable space that contains an
infinite closed discrete set of non-interior points gives a space that is not first countable.

## Main definitions

* `TopologyByExample.collapseSetoid A`: the equivalence relation identifying the points of `A`.
* `TopologyByExample.Collapse A`: the quotient space `X / A`.
* `TopologyByExample.Collapse.mk A`: the quotient map.

## Main statements

* `TopologyByExample.Collapse.isClosedMap_mk`: for closed `A` the quotient map is closed.
* `TopologyByExample.Collapse.t1Space`, `.normalSpace`, `.perfectlyNormalSpace`,
  `.paracompactSpace`, `.baireSpace`: what the quotient inherits.
* `TopologyByExample.Collapse.metrizable_collapse`: if `X` is metrizable and `A` is closed, then
  `X / A` is T₁, perfectly normal and paracompact.
* `TopologyByExample.Collapse.not_firstCountableTopology`: if moreover `A` contains an infinite
  closed discrete set of points that are not interior to `A`, then `X / A` is not first countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The equivalence relation on `X` identifying all points of `A` with each other, and nothing
else. -/
def collapseSetoid (A : Set X) : Setoid X where
  r x y := x = y ∨ (x ∈ A ∧ y ∈ A)
  iseqv :=
    { refl := fun _ ↦ Or.inl rfl
      symm := fun h ↦ h.elim (fun h ↦ Or.inl h.symm) fun h ↦ Or.inr ⟨h.2, h.1⟩
      trans := by
        rintro x y z (rfl | ⟨hx, hy⟩) (rfl | ⟨hy', hz⟩)
        · exact Or.inl rfl
        · exact Or.inr ⟨hy', hz⟩
        · exact Or.inr ⟨hx, hy⟩
        · exact Or.inr ⟨hx, hz⟩ }

/-- The space `X / A` obtained from `X` by collapsing `A` to a point, with the quotient
topology. -/
abbrev Collapse (A : Set X) : Type u := Quotient (collapseSetoid A)

namespace Collapse

variable {A : Set X}

/-- The quotient map `X → X / A`. -/
def mk (A : Set X) : X → Collapse A := Quotient.mk (collapseSetoid A)

omit [TopologicalSpace X] in
theorem mk_eq_mk_iff {x y : X} : mk A x = mk A y ↔ x = y ∨ (x ∈ A ∧ y ∈ A) :=
  Quotient.eq (r := collapseSetoid A)

omit [TopologicalSpace X] in
theorem mk_eq_mk_of_mem {x y : X} (hx : x ∈ A) (hy : y ∈ A) : mk A x = mk A y :=
  mk_eq_mk_iff.2 (Or.inr ⟨hx, hy⟩)

omit [TopologicalSpace X] in
theorem eq_of_mk_eq_mk_of_notMem {x y : X} (h : mk A x = mk A y) (hx : x ∉ A) : x = y :=
  (mk_eq_mk_iff.1 h).resolve_right fun h ↦ hx h.1

omit [TopologicalSpace X] in
theorem mem_of_mk_eq_mk_of_mem {x y : X} (h : mk A x = mk A y) (hy : y ∈ A) : x ∈ A := by
  rcases mk_eq_mk_iff.1 h with rfl | h
  · exact hy
  · exact h.1

omit [TopologicalSpace X] in
theorem surjective_mk : Function.Surjective (mk A) := Quotient.mk_surjective

theorem isQuotientMap_mk : IsQuotientMap (mk A) := isQuotientMap_quotient_mk'

@[continuity, fun_prop]
theorem continuous_mk : Continuous (mk A) := continuous_quotient_mk'

omit [TopologicalSpace X] in
/-- A set is *saturated* if, whenever it meets `A`, it contains `A`; then it is the preimage of
its image. -/
theorem preimage_image_mk {s : Set X} (hs : ∀ x ∈ s, x ∈ A → A ⊆ s) :
    mk A ⁻¹' (mk A '' s) = s := by
  ext y
  refine ⟨?_, fun hy ↦ ⟨y, hy, rfl⟩⟩
  rintro ⟨x, hx, hxy⟩
  rcases mk_eq_mk_iff.1 hxy with rfl | ⟨hxA, hyA⟩
  · exact hx
  · exact hs x hx hxA hyA

omit [TopologicalSpace X] in
theorem preimage_image_mk_of_disjoint {s : Set X} (hs : Disjoint s A) :
    mk A ⁻¹' (mk A '' s) = s :=
  preimage_image_mk fun _ hx hxA ↦ absurd hxA (hs.notMem_of_mem_left hx)

omit [TopologicalSpace X] in
theorem preimage_image_mk_of_subset {s : Set X} (hs : A ⊆ s) : mk A ⁻¹' (mk A '' s) = s :=
  preimage_image_mk fun _ _ _ ↦ hs

/-- The image of a saturated open set is open. -/
theorem isOpen_image_mk {s : Set X} (ho : IsOpen s) (hs : ∀ x ∈ s, x ∈ A → A ⊆ s) :
    IsOpen (mk A '' s) := by
  rw [← isQuotientMap_mk.isOpen_preimage, preimage_image_mk hs]
  exact ho

omit [TopologicalSpace X] in
/-- A preimage is saturated. -/
theorem saturated_preimage (t : Set (Collapse A)) :
    ∀ x ∈ mk A ⁻¹' t, x ∈ A → A ⊆ mk A ⁻¹' t := fun x hx hxA _ hy ↦ by
  rw [mem_preimage, mk_eq_mk_of_mem hy hxA]
  exact hx

/-- For a preimage `F` of a set, `A \ F` is either empty or `A`; in particular it is closed when
`A` is. -/
theorem isClosed_diff_preimage (hA : IsClosed A) (t : Set (Collapse A)) :
    IsClosed (A \ mk A ⁻¹' t) := by
  by_cases h : ∃ a ∈ A, a ∈ mk A ⁻¹' t
  · obtain ⟨a, ha, hat⟩ := h
    rw [sdiff_eq_empty.2 (saturated_preimage t a hat ha)]
    exact isClosed_empty
  · push Not at h
    rw [sdiff_eq_left.2 (disjoint_left.2 fun x hx hxt ↦ h x hx hxt)]
    exact hA

/-- Shrinking an open set `W ⊇ F`, where `F` is a preimage, to an open saturated set that still
contains `F`. -/
theorem saturate_open (hA : IsClosed A) (t : Set (Collapse A)) {W : Set X} (hW : IsOpen W)
    (hFW : mk A ⁻¹' t ⊆ W) :
    IsOpen (W \ (A \ mk A ⁻¹' t)) ∧ (∀ x ∈ W \ (A \ mk A ⁻¹' t), x ∈ A → A ⊆ W \ (A \ mk A ⁻¹' t))
      ∧ mk A ⁻¹' t ⊆ W \ (A \ mk A ⁻¹' t) := by
  refine ⟨hW.sdiff (isClosed_diff_preimage hA t), ?_, fun x hx ↦ ⟨hFW hx, fun h ↦ h.2 hx⟩⟩
  rintro x ⟨-, hx⟩ hxA y hy
  have hxt : x ∈ mk A ⁻¹' t := by
    by_contra hxt
    exact hx ⟨hxA, hxt⟩
  have hyt := saturated_preimage t x hxt hxA hy
  exact ⟨hFW hyt, fun h ↦ h.2 hyt⟩

/-- For closed `A`, the quotient map `X → X / A` is closed. -/
theorem isClosedMap_mk (hA : IsClosed A) : IsClosedMap (mk A) := by
  intro F hF
  rw [← isQuotientMap_mk.isClosed_preimage]
  by_cases h : (F ∩ A).Nonempty
  · obtain ⟨a, haF, haA⟩ := h
    have : mk A ⁻¹' (mk A '' F) = F ∪ A := by
      ext y
      refine ⟨?_, ?_⟩
      · rintro ⟨x, hx, hxy⟩
        rcases mk_eq_mk_iff.1 hxy with rfl | ⟨_, hy⟩
        · exact Or.inl hx
        · exact Or.inr hy
      · rintro (hy | hy)
        · exact ⟨y, hy, rfl⟩
        · exact ⟨a, haF, mk_eq_mk_of_mem haA hy⟩
    rw [this]
    exact hF.union hA
  · rw [preimage_image_mk_of_disjoint (disjoint_iff_inter_eq_empty.2
      (not_nonempty_iff_eq_empty.1 h))]
    exact hF

/-- Collapsing a closed subset of a T₁ space gives a T₁ space. -/
theorem t1Space [T1Space X] (hA : IsClosed A) : T1Space (Collapse A) := by
  refine ⟨fun q ↦ ?_⟩
  obtain ⟨x, rfl⟩ := surjective_mk q
  rw [← image_singleton]
  exact isClosedMap_mk hA _ isClosed_singleton

/-- Collapsing a closed subset of a normal space gives a normal space. -/
theorem normalSpace [NormalSpace X] (hA : IsClosed A) : NormalSpace (Collapse A) := by
  refine ⟨fun F G hF hG hFG ↦ ?_⟩
  have hF' : IsClosed (mk A ⁻¹' F) := hF.preimage continuous_mk
  have hG' : IsClosed (mk A ⁻¹' G) := hG.preimage continuous_mk
  obtain ⟨U, V, hU, hV, hFU, hGV, hUV⟩ := normal_separation hF' hG' (hFG.preimage _)
  obtain ⟨hU', hUs, hFU'⟩ := saturate_open hA F hU hFU
  obtain ⟨hV', hVs, hGV'⟩ := saturate_open hA G hV hGV
  refine ⟨_, _, isOpen_image_mk hU' hUs, isOpen_image_mk hV' hVs, ?_, ?_, ?_⟩
  · intro q hq
    obtain ⟨x, rfl⟩ := surjective_mk q
    exact ⟨x, hFU' hq, rfl⟩
  · intro q hq
    obtain ⟨x, rfl⟩ := surjective_mk q
    exact ⟨x, hGV' hq, rfl⟩
  · rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
    rintro q ⟨hqU, hqV⟩
    obtain ⟨x, rfl⟩ := surjective_mk q
    have hxU : x ∈ U \ (A \ mk A ⁻¹' F) := by
      rw [← preimage_image_mk hUs]
      exact hqU
    have hxV : x ∈ V \ (A \ mk A ⁻¹' G) := by
      rw [← preimage_image_mk hVs]
      exact hqV
    exact hUV.notMem_of_mem_left hxU.1 hxV.1

/-- Collapsing a closed subset of a perfectly normal space gives a perfectly normal space. -/
theorem perfectlyNormalSpace [PerfectlyNormalSpace X] (hA : IsClosed A) :
    PerfectlyNormalSpace (Collapse A) := by
  have := normalSpace hA
  refine ⟨fun F hF ↦ ?_⟩
  have hF' : IsClosed (mk A ⁻¹' F) := hF.preimage continuous_mk
  obtain ⟨W, hWo, hWeq⟩ := (PerfectlyNormalSpace.closed_gdelta hF').eq_iInter_nat
  have hFW : ∀ n, mk A ⁻¹' F ⊆ W n := fun n ↦ hWeq ▸ iInter_subset _ n
  have key := fun n ↦ saturate_open hA F (hWo n) (hFW n)
  have : F = ⋂ n, mk A '' (W n \ (A \ mk A ⁻¹' F)) := by
    ext q
    obtain ⟨x, rfl⟩ := surjective_mk q
    simp only [mem_iInter]
    refine ⟨fun hx n ↦ ⟨x, (key n).2.2 hx, rfl⟩, fun h ↦ ?_⟩
    have hx : ∀ n, x ∈ W n := fun n ↦ by
      have := h n
      rw [← mem_preimage, preimage_image_mk (key n).2.1] at this
      exact this.1
    have : x ∈ mk A ⁻¹' F := by
      rw [hWeq]
      exact mem_iInter.2 hx
    exact this
  rw [this]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_image_mk (key n).1 (key n).2.1

/-- Collapsing a closed subset of a paracompact normal space gives a paracompact space. -/
theorem paracompactSpace [ParacompactSpace X] [NormalSpace X] (hA : IsClosed A) :
    ParacompactSpace (Collapse A) := by
  classical
  refine ⟨fun α s hso hsu ↦ ?_⟩
  have hso' : ∀ a, IsOpen (mk A ⁻¹' s a) := fun a ↦ (hso a).preimage continuous_mk
  have hsu' : ⋃ a, mk A ⁻¹' s a = univ := by rw [← preimage_iUnion, hsu, preimage_univ]
  obtain ⟨t, hto, htu, htlf, hts⟩ := precise_refinement _ hso' hsu'
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · have hsat : ∀ (u : Set X), ∀ x ∈ u, x ∈ (∅ : Set X) → (∅ : Set X) ⊆ u :=
      fun _ _ _ h ↦ absurd h (notMem_empty _)
    refine ⟨α, fun b ↦ mk ∅ '' t b, fun b ↦ isOpen_image_mk (hto b) (hsat _), ?_, ?_,
      fun b ↦ ⟨b, by rw [image_subset_iff]; exact hts b⟩⟩
    · rw [← image_iUnion, htu, image_univ_of_surjective surjective_mk]
    · intro q
      obtain ⟨x, rfl⟩ := surjective_mk q
      obtain ⟨N, hN, hNf⟩ := htlf x
      obtain ⟨V, hVN, hVo, hxV⟩ := mem_nhds_iff.1 hN
      refine ⟨mk ∅ '' V, (isOpen_image_mk hVo (hsat _)).mem_nhds ⟨x, hxV, rfl⟩, hNf.subset ?_⟩
      rintro b ⟨_, ⟨y, hy, rfl⟩, ⟨z, hz, hzy⟩⟩
      obtain rfl := eq_of_mk_eq_mk_of_notMem hzy (notMem_empty z)
      exact ⟨z, hy, hVN hz⟩
  · obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hsu ▸ mem_univ (mk A a))
    have hAs : A ⊆ mk A ⁻¹' s a₀ := fun y hy ↦ by
      rw [mem_preimage, mk_eq_mk_of_mem hy ha]
      exact ha₀
    obtain ⟨O, hOo, hAO, hOc⟩ := normal_exists_closure_subset hA (hso' a₀) hAs
    have hdisj : ∀ b, Disjoint (t b \ closure O) A := fun b ↦
      disjoint_left.2 fun x hx hxA ↦ hx.2 (subset_closure (hAO hxA))
    let u : α → Set (Collapse A) :=
      Function.update (fun b ↦ mk A '' (t b \ closure O)) a₀ (s a₀)
    have hu : ∀ b, b ≠ a₀ → u b = mk A '' (t b \ closure O) := fun b hb ↦ by simp [u, hb]
    have hua : u a₀ = s a₀ := by simp [u]
    refine ⟨α, u, fun b ↦ ?_, ?_, ?_, fun b ↦ ⟨b, ?_⟩⟩
    · by_cases hb : b = a₀
      · rw [hb, hua]
        exact hso a₀
      · rw [hu b hb]
        exact isOpen_image_mk ((hto b).sdiff isClosed_closure)
          fun x hx hxA ↦ absurd hxA ((hdisj b).notMem_of_mem_left hx)
    · refine eq_univ_of_forall fun q ↦ ?_
      obtain ⟨x, rfl⟩ := surjective_mk q
      rw [mem_iUnion]
      by_cases hx : x ∈ closure O
      · exact ⟨a₀, hua ▸ hOc hx⟩
      · obtain ⟨b, hb⟩ := mem_iUnion.1 (htu ▸ mem_univ x)
        by_cases hba : b = a₀
        · subst hba
          exact ⟨b, hua ▸ hts b hb⟩
        · exact ⟨b, (hu b hba).symm ▸ ⟨x, ⟨hb, hx⟩, rfl⟩⟩
    · intro q
      obtain ⟨x, rfl⟩ := surjective_mk q
      by_cases hxA : x ∈ A
      · refine ⟨mk A '' O, (isOpen_image_mk hOo fun _ _ _ ↦ hAO).mem_nhds ⟨x, hAO hxA, rfl⟩,
          (finite_singleton a₀).subset ?_⟩
        rintro b ⟨_, hbu, ⟨y, hyO, rfl⟩⟩
        by_contra hb
        rw [hu b hb] at hbu
        obtain ⟨z, hz, hzy⟩ := hbu
        have hzA : z ∉ A := (hdisj b).notMem_of_mem_left hz
        obtain rfl := eq_of_mk_eq_mk_of_notMem hzy hzA
        exact hz.2 (subset_closure hyO)
      · obtain ⟨N, hN, hNf⟩ := htlf x
        obtain ⟨V, hVN, hVo, hxV⟩ := mem_nhds_iff.1 hN
        have hVA : Disjoint (V \ A) A := disjoint_sdiff_left
        refine ⟨mk A '' (V \ A), (isOpen_image_mk (hVo.sdiff hA)
          fun y hy hyA ↦ absurd hyA (hVA.notMem_of_mem_left hy)).mem_nhds ⟨x, ⟨hxV, hxA⟩, rfl⟩,
          (hNf.insert a₀).subset ?_⟩
        rintro b ⟨_, hbu, ⟨y, hyV, rfl⟩⟩
        by_cases hb : b = a₀
        · exact Or.inl hb
        · right
          rw [hu b hb] at hbu
          obtain ⟨z, hz, hzy⟩ := hbu
          obtain rfl := eq_of_mk_eq_mk_of_notMem hzy ((hdisj b).notMem_of_mem_left hz)
          exact ⟨z, hz.1, hVN hyV.1⟩
    · by_cases hb : b = a₀
      · rw [hb, hua]
      · rw [hu b hb, image_subset_iff]
        exact sdiff_subset.trans (hts b)

/-- Collapsing a closed subset with empty interior of a Baire space gives a Baire space. -/
theorem baireSpace [BaireSpace X] (hA : IsClosed A) (hAi : interior A = ∅) :
    BaireSpace (Collapse A) := by
  refine ⟨fun G hGo hGd ↦ ?_⟩
  have hd : ∀ n, Dense (mk A ⁻¹' G n) := fun n ↦ by
    rw [dense_iff_inter_open]
    rintro V hVo ⟨x, hxV⟩
    have hVA : (V \ A).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
      have := interior_maximal h hVo hxV
      rw [hAi] at this
      exact this
    have hVsat : ∀ y ∈ V \ A, y ∈ A → A ⊆ V \ A := fun y hy hyA ↦ absurd hyA hy.2
    obtain ⟨q, hqV, hqG⟩ := (hGd n).inter_open_nonempty _ (isOpen_image_mk (hVo.sdiff hA) hVsat)
      (hVA.image _)
    obtain ⟨y, hy, rfl⟩ := hqV
    exact ⟨y, hy.1, hqG⟩
  have := dense_iInter_of_isOpen_nat (fun n ↦ (hGo n).preimage continuous_mk) hd
  refine (surjective_mk.denseRange.dense_image continuous_mk this).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  exact mem_iInter.2 fun n ↦ mem_iInter.1 hx n

/-- **Collapsing a closed subset of a metrizable space.** If `X` is metrizable and `A ⊆ X` is
closed, then `X / A` is T₁, perfectly normal and paracompact. -/
theorem metrizable_collapse [MetrizableSpace X] (hA : IsClosed A) :
    T1Space (Collapse A) ∧ PerfectlyNormalSpace (Collapse A) ∧ ParacompactSpace (Collapse A) := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  exact ⟨t1Space hA, perfectlyNormalSpace hA, paracompactSpace hA⟩

/-- **The collapsed point has no countable neighbourhood base.** If `X` is metrizable, `A ⊆ X` is
closed, and `A` contains an infinite set `D`, closed and discrete in `X`, none of whose points is
interior to `A`, then `X / A` is not first countable. -/
theorem not_firstCountableTopology [MetrizableSpace X] (hA : IsClosed A) {D : Set X}
    (hDA : D ⊆ A) (hD : D.Infinite) (hDc : IsClosed D) (hDd : IsDiscrete D)
    (hDi : Disjoint D (interior A)) : ¬FirstCountableTopology (Collapse A) := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  intro hfc
  obtain ⟨a, haD⟩ := hD.nonempty
  set p := mk A a
  obtain ⟨W, hW⟩ := (𝓝 p).exists_antitone_basis
  let e := hD.natEmbedding
  have he : ∀ n, (e n : X) ∈ A := fun n ↦ hDA (e n).property
  have hpe : ∀ n, mk A (e n) = p := fun n ↦ mk_eq_mk_of_mem (he n) (hDA haD)
  -- choose `x n` near `e n`, in the preimage of `W n`, outside `A`
  have hx : ∀ n : ℕ, ∃ x, x ∈ mk A ⁻¹' W n ∧ dist x (e n) < 1 / (n + 1) ∧ x ∉ A := by
    intro n
    have hN : mk A ⁻¹' W n ∩ Metric.ball (e n : X) (1 / (n + 1)) ∈ 𝓝 (e n : X) := by
      refine inter_mem (continuous_mk.continuousAt.preimage_mem_nhds ?_)
        (Metric.ball_mem_nhds _ (by positivity))
      rw [hpe n]
      exact hW.mem n
    by_contra h
    push Not at h
    have hsub : mk A ⁻¹' W n ∩ Metric.ball (e n : X) (1 / (n + 1)) ⊆ A :=
      fun x hx' ↦ h x hx'.1 hx'.2
    exact hDi.notMem_of_mem_left (e n).property
      (interior_mono hsub (mem_interior_iff_mem_nhds.2 hN))
  choose x hxW hxd hxA using hx
  -- the points `x n` form a closed set
  have hlf : LocallyFinite fun n ↦ ({x n} : Set X) := by
    intro y
    have : ∃ r > 0, ∀ z ∈ D, dist z y < r → z = y := by
      by_cases hy : y ∈ D
      · have : IsOpen ({(⟨y, hy⟩ : D)} : Set D) := by
          have := hDd.to_subtype
          exact isOpen_discrete _
        obtain ⟨U, hUo, hU⟩ := isOpen_induced_iff.1 this
        have hyU : y ∈ U := by
          have : (⟨y, hy⟩ : D) ∈ ((↑) : D → X) ⁻¹' U := by rw [hU]; rfl
          exact this
        obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.1 hUo y hyU
        refine ⟨r, hr, fun z hz hzr ↦ ?_⟩
        have : (⟨z, hz⟩ : D) ∈ ((↑) : D → X) ⁻¹' U := hrU hzr
        rw [hU] at this
        exact congrArg Subtype.val this
      · obtain ⟨r, hr, hrD⟩ := Metric.isOpen_iff.1 hDc.isOpen_compl y hy
        exact ⟨r, hr, fun z hz hzr ↦ absurd hz (hrD hzr)⟩
    obtain ⟨r, hr, hrD⟩ := this
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hr)
    refine ⟨Metric.ball y (r / 2), Metric.ball_mem_nhds _ (half_pos hr), ?_⟩
    have hsub : {n | (e n : X) = y}.Subsingleton := fun n hn m hm ↦
      e.injective (Subtype.ext (hn.trans hm.symm))
    refine ((finite_lt_nat N).union hsub.finite).subset ?_
    rintro n ⟨_, rfl, hxn⟩
    by_cases hnN : n < N
    · exact Or.inl hnN
    · right
      have hNn : (N : ℝ) ≤ n := by exact_mod_cast not_lt.1 hnN
      have h1 : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by linarith)
      refine hrD _ (e n).property ?_
      calc dist (e n : X) y ≤ dist (e n : X) (x n) + dist (x n) y := dist_triangle _ _ _
        _ < r / 2 + r / 2 := by
          refine add_lt_add ?_ (Metric.mem_ball.1 hxn)
          rw [dist_comm]
          exact (hxd n).trans_le (h1.trans hN.le)
        _ = r := add_halves r
  have hF : IsClosed (⋃ n, ({x n} : Set X)) := hlf.isClosed_iUnion fun _ ↦ isClosed_singleton
  have hFA : Disjoint (⋃ n, ({x n} : Set X)) A := by
    refine disjoint_left.2 fun z hz hzA ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.1 hz
    rw [mem_singleton_iff] at hn
    exact hxA n (hn ▸ hzA)
  have hp : (mk A '' ⋃ n, ({x n} : Set X))ᶜ ∈ 𝓝 p := by
    refine (isClosedMap_mk hA _ hF).isOpen_compl.mem_nhds ?_
    rintro ⟨z, hz, hzp⟩
    exact hFA.notMem_of_mem_left hz (mem_of_mk_eq_mk_of_mem hzp (hDA haD))
  obtain ⟨n, -, hn⟩ := hW.toHasBasis.mem_iff.1 hp
  exact hn (hxW n) ⟨x n, mem_iUnion.2 ⟨n, rfl⟩, rfl⟩

end Collapse

end TopologyByExample

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.ConeIntegers
section _Consolidated_022

/-!
# The cone topology on the integers

The *cone topology* on `ℤ` has as a basis the sets `j + 2 ^ m ℕ = {x | j ≤ x ∧ 2 ^ m ∣ x - j}`.
It is Hausdorff, addition is jointly continuous, `2 ^ n → 0`, and every compact set is bounded
below. We record the facts about its compact sets (`ConeIntegers.IsConeCompact`): they are closed
under finite unions, intersections and translation, are bounded below, and include the sets
`{0} ∪ {2 ^ n | n ≥ N}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Pointwise

namespace TopologyByExample.ConeIntegers

/-- The integers with the cone topology. -/
def ConeInt : Type := ℤ

namespace ConeInt

instance : AddCommGroup ConeInt := inferInstanceAs (AddCommGroup ℤ)

/-- The basic open set `j + 2 ^ m ℕ`. -/
def cone (j : ℤ) (m : ℕ) : Set ℤ := {x | j ≤ x ∧ (2 : ℤ) ^ m ∣ x - j}

instance : TopologicalSpace ConeInt :=
  TopologicalSpace.generateFrom (range fun p : ℤ × ℕ ↦ cone p.1 p.2)

theorem mem_cone_self (j : ℤ) (m : ℕ) : j ∈ cone j m := ⟨le_rfl, by simp⟩

theorem isOpen_cone (j : ℤ) (m : ℕ) : IsOpen (X := ConeInt) (cone j m) :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨(j, m), rfl⟩

theorem cone_subset {j x : ℤ} {m : ℕ} (hx : x ∈ cone j m) : cone x m ⊆ cone j m := by
  rintro y ⟨hy, hd⟩
  refine ⟨hx.1.trans hy, ?_⟩
  have := dvd_add hd hx.2
  simpa using this

theorem cone_antitone (j : ℤ) : Antitone (cone j) := by
  intro m n hmn x ⟨hx, hd⟩
  exact ⟨hx, (pow_dvd_pow 2 hmn).trans hd⟩

theorem nhds_eq (x : ConeInt) : 𝓝 x = ⨅ m : ℕ, 𝓟 (cone x m) := by
  refine le_antisymm (le_iInf fun m ↦ le_principal_iff.2 ((isOpen_cone x m).mem_nhds
    (mem_cone_self x m))) ?_
  rw [TopologicalSpace.nhds_generateFrom]
  refine le_iInf₂ fun s ⟨hxs, hs⟩ ↦ ?_
  obtain ⟨⟨j, m⟩, rfl⟩ := hs
  exact iInf_le_of_le m (principal_mono.2 (cone_subset hxs))

theorem nhds_basis (x : ConeInt) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (cone x) := by
  rw [nhds_eq]
  exact hasBasis_iInf_principal (cone_antitone x).directed_ge

instance : T2Space ConeInt := by
  refine ⟨fun (x : ℤ) (y : ℤ) hxy ↦ ?_⟩
  let m := (x - y).natAbs
  refine ⟨cone x m, cone y m, isOpen_cone x m, isOpen_cone y m, mem_cone_self x m,
    mem_cone_self y m, Set.disjoint_left.2 fun z hzx hzy ↦ ?_⟩
  have hd : (2 : ℤ) ^ m ∣ x - y := by
    have := dvd_sub hzy.2 hzx.2
    convert this using 1
    ring
  have hne : x - y ≠ 0 := sub_ne_zero.2 hxy
  have h1 : 2 ^ m ∣ m := by
    have := Int.natAbs_dvd_natAbs.2 hd
    simpa [m, Int.natAbs_pow] using this
  have h2 : 2 ^ m ≤ m := Nat.le_of_dvd (by omega) h1
  exact absurd h2 (not_le.2 (Nat.lt_two_pow_self))

theorem add_mem_cone {a b c d : ℤ} {m : ℕ} (h1 : c ∈ cone a m) (h2 : d ∈ cone b m) :
    c + d ∈ cone (a + b) m := by
  refine ⟨add_le_add h1.1 h2.1, ?_⟩
  have := dvd_add h1.2 h2.2
  convert this using 1
  ring

instance : ContinuousAdd ConeInt := by
  refine ⟨continuous_iff_continuousAt.2 fun p ↦ ?_⟩
  refine ((nhds_basis p.1).prod_nhds (nhds_basis p.2)).tendsto_iff (nhds_basis _) |>.2
    fun m _ ↦ ⟨(m, m), ⟨trivial, trivial⟩, fun q hq ↦ ?_⟩
  exact add_mem_cone hq.1 hq.2

theorem isOpen_Ici (c : ℤ) : IsOpen (X := ConeInt) (Ici c : Set ℤ) := by
  refine isOpen_iff_mem_nhds.2 fun (x : ℤ) (hx : c ≤ x) ↦ (nhds_basis x).mem_iff.2 ⟨0, trivial, ?_⟩
  exact fun (y : ℤ) (hy : y ∈ cone x 0) ↦ (show c ≤ y from le_trans hx hy.1)

end ConeInt

open ConeInt

/-- A set of integers is *cone-compact* if it is compact in the cone topology. -/
def IsConeCompact (L : Set ℤ) : Prop := IsCompact (X := ConeInt) L

/-- The smearing sets `Q N = {0} ∪ {2 ^ n : n ≥ N}`. -/
def Q (N : ℕ) : Set ℤ := insert 0 (range fun n : ℕ ↦ (2 : ℤ) ^ (n + N))

theorem zero_mem_Q (N : ℕ) : (0 : ℤ) ∈ Q N := mem_insert _ _

theorem two_pow_mem_Q {N n : ℕ} (h : N ≤ n) : (2 : ℤ) ^ n ∈ Q N :=
  mem_insert_of_mem _ ⟨n - N, by simp only [Nat.sub_add_cancel h]⟩

theorem Q_antitone : Antitone Q := by
  intro M N hMN x hx
  rcases hx with rfl | ⟨n, rfl⟩
  · exact zero_mem_Q M
  · exact two_pow_mem_Q (by omega)

theorem isConeCompact_empty : IsConeCompact ∅ := isCompact_empty

theorem isConeCompact_singleton (l : ℤ) : IsConeCompact {l} := isCompact_singleton (X := ConeInt)

theorem IsConeCompact.union {L M : Set ℤ} (hL : IsConeCompact L) (hM : IsConeCompact M) :
    IsConeCompact (L ∪ M) :=
  IsCompact.union (X := ConeInt) hL hM

theorem isConeCompact_biUnion {ι : Type*} {s : Set ι} (hs : s.Finite) {L : ι → Set ℤ}
    (hL : ∀ i ∈ s, IsConeCompact (L i)) : IsConeCompact (⋃ i ∈ s, L i) :=
  hs.isCompact_biUnion (X := ConeInt) hL

theorem IsConeCompact.isClosed {L : Set ℤ} (hL : IsConeCompact L) : IsClosed (X := ConeInt) L :=
  IsCompact.isClosed (X := ConeInt) hL

theorem IsConeCompact.diff {L U : Set ℤ} (hL : IsConeCompact L) (hU : IsOpen (X := ConeInt) U) :
    IsConeCompact (L \ U) :=
  IsCompact.diff (X := ConeInt) hL hU

theorem IsConeCompact.inter {L M : Set ℤ} (hL : IsConeCompact L) (hM : IsConeCompact M) :
    IsConeCompact (L ∩ M) :=
  IsCompact.inter (X := ConeInt) hL hM

/-- The translate `{l | l - c ∈ L}` of a cone-compact set is cone-compact. -/
theorem IsConeCompact.translate {L : Set ℤ} (hL : IsConeCompact L) (c : ℤ) :
    IsConeCompact {l | l - c ∈ L} := by
  have h : {l : ℤ | l - c ∈ L} = (fun x : ℤ ↦ x + c) '' L := by
    ext l
    refine ⟨fun hl ↦ ⟨l - c, hl, by ring⟩, ?_⟩
    rintro ⟨x, hx, rfl⟩
    simpa using hx
  rw [IsConeCompact, h]
  exact IsCompact.image (X := ConeInt) (Y := ConeInt) hL
    (continuous_add_const (show ConeInt from c))

theorem isConeCompact_Q (N : ℕ) : IsConeCompact (Q N) := by
  refine Tendsto.isCompact_insert_range (X := ConeInt) ?_
  refine (nhds_basis (0 : ℤ)).tendsto_right_iff.2 fun m _ ↦ ?_
  filter_upwards [eventually_ge_atTop m] with n hn
  change (0 : ℤ) ≤ 2 ^ (n + N) ∧ (2 : ℤ) ^ m ∣ 2 ^ (n + N) - 0
  refine ⟨by positivity, ?_⟩
  rw [sub_zero]
  exact pow_dvd_pow 2 (by omega)

theorem IsConeCompact.preimage_add {L : Set ℤ} (hL : IsConeCompact L) (c : ℤ) :
    IsConeCompact {l | c + l ∈ L} := by
  convert hL.translate (-c) using 2
  simp [add_comm]

theorem IsConeCompact.add_Q {L : Set ℤ} (hL : IsConeCompact L) (N : ℕ) : IsConeCompact (L + Q N) :=
  IsCompact.add (N := ConeInt) hL (isConeCompact_Q N)

/-- Cone-compact sets are bounded below. -/
theorem IsConeCompact.exists_le {L : Set ℤ} (hL : IsConeCompact L) : ∃ b : ℤ, ∀ l ∈ L, b ≤ l := by
  obtain ⟨n, hn⟩ := IsCompact.elim_directed_cover (X := ConeInt) hL
    (fun n : ℕ ↦ (Ici (-(n : ℤ)) : Set ℤ)) (fun n ↦ isOpen_Ici _)
    (fun (x : ℤ) _ ↦ mem_iUnion.2 ⟨x.natAbs, show -(x.natAbs : ℤ) ≤ x by omega⟩)
    (Monotone.directed_le fun m n h ↦ Ici_subset_Ici.2 (by simpa using h))
  exact ⟨-n, fun l hl ↦ hn hl⟩

theorem iInter_add_Q_subset {L : Set ℤ} (hL : IsConeCompact L) : (⋂ N, L + Q N) ⊆ L := by
  intro x hx
  obtain ⟨b, hb⟩ := hL.exists_le
  let N := (x - b).toNat
  obtain ⟨l, hl, q, hq, hlq⟩ := mem_iInter.1 hx N
  rcases hq with rfl | ⟨n, rfl⟩
  · simpa [← hlq] using hl
  · have h1 : ((N : ℕ) : ℤ) < 2 ^ N := by exact_mod_cast Nat.lt_two_pow_self
    have h2 : (2 : ℤ) ^ N ≤ 2 ^ (n + N) := pow_le_pow_right₀ (by norm_num) (by omega)
    have h3 := hb l hl
    have h4 : x - b ≤ ((N : ℕ) : ℤ) := Int.self_le_toNat _
    have h5 : l + 2 ^ (n + N) = x := hlq
    omega

/-- Cone-compact sets have the finite intersection property. -/
theorem isConeCompact_inter_iInter_nonempty {ι : Type*} {L₀ : Set ℤ}
    (h₀ : IsConeCompact L₀) (L : ι → Set ℤ)
    (hL : ∀ i, IsConeCompact (L i)) (h : ∀ u : Finset ι, (L₀ ∩ ⋂ i ∈ u, L i).Nonempty) :
    (L₀ ∩ ⋂ i, L i).Nonempty :=
  IsCompact.inter_iInter_nonempty (X := ConeInt) h₀ L (fun i ↦ (hL i).isClosed) h

/-- Two distinct integers have disjoint cone-open neighbourhoods. -/
theorem exists_open_separation {p q : ℤ} (h : p ≠ q) :
    ∃ U V : Set ℤ, IsOpen (X := ConeInt) U ∧ IsOpen (X := ConeInt) V ∧ p ∈ U ∧ q ∈ V ∧
      Disjoint U V :=
  t2_separation (X := ConeInt) h

end TopologyByExample.ConeIntegers

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.CrookedWalks
section _Consolidated_023

/-!
# Finite crooked traversals

The recursive traversal goes up almost to the top, returns almost to the
bottom, then goes up to the top. Every sufficiently long vertical passage
contains a pair of visits in the opposite order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.PseudoArcChains

/-- An upward passage makes a downward return to within one unit of its ends. -/
def UpTurn (w : ℕ → ℤ) (i j : ℕ) : Prop :=
  ∃ k l, i ≤ k ∧ k ≤ l ∧ l ≤ j ∧ w j - 1 ≤ w k ∧ w l ≤ w i + 1

/-- A downward passage makes an upward return to within one unit of its ends. -/
def DownTurn (w : ℕ → ℤ) (i j : ℕ) : Prop :=
  ∃ k l, i ≤ k ∧ k ≤ l ∧ l ≤ j ∧ w k ≤ w j + 1 ∧ w i - 1 ≤ w l

/-- Every passage of height greater than two contains an opposite return. -/
def CrookedOn (w : ℕ → ℤ) (a b : ℕ) : Prop :=
  ∀ i j, a ≤ i → i ≤ j → j ≤ b →
    (w i + 2 < w j → UpTurn w i j) ∧ (w j + 2 < w i → DownTurn w i j)

/-- Restriction to an interval preserves crookedness. -/
theorem CrookedOn.mono {w : ℕ → ℤ} {a b c d : ℕ} (h : CrookedOn w a b)
    (hac : a ≤ c) (hdb : d ≤ b) : CrookedOn w c d := by
  intro i j hci hij hjd
  exact h i j (hac.trans hci) hij (hjd.trans hdb)

/-- Crookedness depends only on values on the specified interval. -/
theorem CrookedOn.congr {u v : ℕ → ℤ} {a b : ℕ} (h : CrookedOn u a b)
    (he : ∀ i, a ≤ i → i ≤ b → u i = v i) : CrookedOn v a b := by
  intro i j hai hij hjb
  have hi := he i hai (hij.trans hjb)
  have hj := he j (hai.trans hij) hjb
  constructor
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).1 (by omega)
    have hk' := he k (hai.trans hik) (hkl.trans (hlj.trans hjb))
    have hl' := he l (hai.trans (hik.trans hkl)) (hlj.trans hjb)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).2 (by omega)
    have hk' := he k (hai.trans hik) (hkl.trans (hlj.trans hjb))
    have hl' := he l (hai.trans (hik.trans hkl)) (hlj.trans hjb)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩

/-- A vertical translation preserves crookedness. -/
theorem CrookedOn.translate {w : ℕ → ℤ} {a b : ℕ} (h : CrookedOn w a b) (n : ℤ) :
    CrookedOn (fun i ↦ n + w i) a b := by
  intro i j hai hij hjb
  dsimp only [UpTurn, DownTurn]
  constructor
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).1 (by omega)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).2 (by omega)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩

/-- A vertical reflection exchanges upward and downward turns. -/
theorem CrookedOn.reflect {w : ℕ → ℤ} {a b : ℕ} (h : CrookedOn w a b) (n : ℤ) :
    CrookedOn (fun i ↦ n - w i) a b := by
  intro i j hai hij hjb
  dsimp only [UpTurn, DownTurn]
  constructor
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).2 (by omega)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).1 (by omega)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩

/-- Translate the parameter interval of a crooked walk. -/
theorem CrookedOn.shift {w : ℕ → ℤ} {b : ℕ} (h : CrookedOn w 0 b) (a : ℕ) :
    CrookedOn (fun i ↦ w (i - a)) a (a + b) := by
  intro i j hai hij hjb
  have hi' : i - a ≤ j - a := by omega
  have hj' : j - a ≤ b := by omega
  constructor
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ :=
      (h (i - a) (j - a) (Nat.zero_le _) hi' hj').1 hgap
    refine ⟨a + k, a + l, by omega, by omega, by omega, ?_, ?_⟩
    · simpa using hk
    · simpa using hl
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ :=
      (h (i - a) (j - a) (Nat.zero_le _) hi' hj').2 hgap
    refine ⟨a + k, a + l, by omega, by omega, by omega, ?_, ?_⟩
    · simpa using hk
    · simpa using hl

/-- The witnesses of an upward turn occur strictly between the endpoints. -/
theorem UpTurn.strict {w : ℕ → ℤ} {i j : ℕ} (h : UpTurn w i j)
    (hgap : w i + 2 < w j) :
    ∃ k l, i < k ∧ k < l ∧ l < j ∧ w j - 1 ≤ w k ∧ w l ≤ w i + 1 := by
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := h
  refine ⟨k, l, ?_, ?_, ?_, hk, hl⟩
  · by_contra! h
    have : k = i := by omega
    subst k
    omega
  · by_contra! h
    have : l = k := by omega
    subst l
    omega
  · by_contra! h
    have : j = l := by omega
    subst j
    omega

/-- Three overlapping height ranges support the recursive crooked traversal. -/
theorem crookedOn_three_pieces (w : ℕ → ℤ) {a b c : ℕ} {n : ℤ}
    (hab : a ≤ b) (_hbc : b ≤ c)
    (hleft : ∀ i ≤ a, 0 ≤ w i ∧ w i ≤ n - 1)
    (hmiddle : ∀ i, a ≤ i → i ≤ b → 1 ≤ w i ∧ w i ≤ n - 1)
    (hright : ∀ i, b ≤ i → i ≤ c → 1 ≤ w i ∧ w i ≤ n)
    (ha : w a = n - 1) (hb : w b = 1)
    (h₁ : CrookedOn w 0 a) (h₂ : CrookedOn w a b) (h₃ : CrookedOn w b c) :
    CrookedOn w 0 c := by
  intro i j _ hij hjc
  by_cases hia : i ≤ a
  · by_cases hja : j ≤ a
    · exact h₁ i j (Nat.zero_le i) hij hja
    · by_cases hjb : j ≤ b
      · have haj : a ≤ j := by omega
        have hi := hleft i hia
        have hj := hmiddle j haj hjb
        constructor
        · intro hgap
          obtain ⟨k, l, hik, hkl, hla, hk, hl⟩ :=
            (h₁ i a (Nat.zero_le i) hia le_rfl).1 (by omega)
          exact ⟨k, l, hik, hkl, by omega, by omega, hl⟩
        · intro hgap
          obtain ⟨k, l, hak, hkl, hlj, hk, hl⟩ :=
            (h₂ a j le_rfl haj hjb).2 (by omega)
          exact ⟨k, l, by omega, hkl, hlj, hk, by omega⟩
      · have hbj : b ≤ j := by omega
        have hi := hleft i hia
        have hj := hright j hbj hjc
        constructor
        · intro _
          exact ⟨a, b, hia, hab, hbj, by omega, by omega⟩
        · intro hgap
          obtain ⟨k, l, hak, hkl, hlb, hk, hl⟩ :=
            (h₂ a b le_rfl hab le_rfl).2 (by omega)
          exact ⟨k, l, by omega, hkl, by omega, by omega, by omega⟩
  · by_cases hib : i ≤ b
    · have hai : a ≤ i := by omega
      by_cases hjb : j ≤ b
      · exact h₂ i j hai hij hjb
      · have hbj : b ≤ j := by omega
        have hi := hmiddle i hai hib
        have hj := hright j hbj hjc
        constructor
        · intro hgap
          obtain ⟨k, l, hbk, hkl, hlj, hk, hl⟩ :=
            (h₃ b j le_rfl hbj hjc).1 (by omega)
          exact ⟨k, l, by omega, hkl, hlj, hk, by omega⟩
        · intro hgap
          obtain ⟨k, l, hik, hkl, hlb, hk, hl⟩ :=
            (h₂ i b hai hib le_rfl).2 (by omega)
          exact ⟨k, l, hik, hkl, by omega, by omega, hl⟩
    · exact h₃ i j (by omega) hij hjc

/-- A finite integer walk, allowed to pause but never to jump over an integer. -/
structure LatticeWalk where
  /-- The number of steps. -/
  length : ℕ
  /-- Values beyond the final step are immaterial. -/
  value : ℕ → ℤ
  /-- Consecutive values differ by at most one. -/
  step : ∀ i < length, |value (i + 1) - value i| ≤ 1

/-- Join walks whose endpoints agree. -/
def LatticeWalk.append (u v : LatticeWalk) (h : u.value u.length = v.value 0) : LatticeWalk where
  length := u.length + v.length
  value i := if i ≤ u.length then u.value i else v.value (i - u.length)
  step i hi := by
    by_cases hlt : i < u.length
    · simpa only [ite_eq_left (show i + 1 ≤ u.length by omega), ite_eq_left hlt.le]
        using u.step i hlt
    · by_cases heq : i = u.length
      · subst i
        simpa [h] using v.step 0 (by omega)
      · have hgt : ¬i ≤ u.length := by omega
        have hgt' : ¬i + 1 ≤ u.length := by omega
        rw [ite_eq_right hgt', ite_eq_right hgt,
          show i + 1 - u.length = (i - u.length) + 1 by omega]
        exact v.step (i - u.length) (by omega)

/-- The initial part of an appended walk is unchanged. -/
theorem LatticeWalk.append_at_left (u v : LatticeWalk) (h : u.value u.length = v.value 0)
    (i : ℕ) (hi : i ≤ u.length) : (u.append v h).value i = u.value i := by
  simp [append, hi]

/-- The final part of an appended walk is a translate of the second walk's indices. -/
theorem LatticeWalk.append_at_right (u v : LatticeWalk) (h : u.value u.length = v.value 0)
    (i : ℕ) (hi : u.length ≤ i) : (u.append v h).value i = v.value (i - u.length) := by
  by_cases heq : i = u.length
  · subst i
    simp [append, h]
  · simp [append, show ¬i ≤ u.length by omega]

/-- Reflect the heights of a walk about half of `n`. -/
def LatticeWalk.reflect (u : LatticeWalk) (n : ℤ) : LatticeWalk where
  length := u.length
  value i := n - u.value i
  step i hi := by
    convert u.step i hi using 1
    rw [show n - u.value (i + 1) - (n - u.value i) = -(u.value (i + 1) - u.value i) by ring,
      abs_neg]

/-- Translate the heights of a walk. -/
def LatticeWalk.translate (u : LatticeWalk) (n : ℤ) : LatticeWalk where
  length := u.length
  value i := n + u.value i
  step i hi := by simpa only [add_sub_add_left_eq_sub] using u.step i hi

/-- Unit steps cannot skip an integer level between two upward endpoint values. -/
theorem LatticeWalk.intermediate_up (w : LatticeWalk) {i j : ℕ} (hij : i ≤ j)
    (hj : j ≤ w.length) {z : ℤ} (hi : w.value i ≤ z) (hz : z ≤ w.value j) :
    ∃ k, i ≤ k ∧ k ≤ j ∧ w.value k = z := by
  induction j, hij using Nat.le_induction with
  | base => exact ⟨i, le_rfl, le_rfl, by omega⟩
  | succ j hij ih =>
    by_cases hzj : z ≤ w.value j
    · obtain ⟨k, hik, hkj, hk⟩ := ih (by omega) hzj
      exact ⟨k, hik, by omega, hk⟩
    · have hs := (abs_le.mp (w.step j (by omega))).2
      exact ⟨j + 1, by omega, le_rfl, by omega⟩

/-- Unit steps cannot skip an integer level between two downward endpoint values. -/
theorem LatticeWalk.intermediate_down (w : LatticeWalk) {i j : ℕ} (hij : i ≤ j)
    (hj : j ≤ w.length) {z : ℤ} (hi : z ≤ w.value i) (hz : w.value j ≤ z) :
    ∃ k, i ≤ k ∧ k ≤ j ∧ w.value k = z := by
  obtain ⟨k, hik, hkj, hk⟩ := (w.reflect 0).intermediate_up hij hj
    (z := -z) (by dsimp [reflect]; omega) (by dsimp [reflect]; omega)
  exact ⟨k, hik, hkj, by dsimp [reflect] at hk; omega⟩

/-- Crooked upward passages visit the two required integer levels in reversed order. -/
theorem LatticeWalk.exact_up_turn (w : LatticeWalk) {i j : ℕ} (hj : j ≤ w.length)
    (hturn : UpTurn w.value i j) (hgap : w.value i + 2 < w.value j) :
    ∃ k l, i < k ∧ k < l ∧ l < j ∧ w.value k = w.value j - 1 ∧
      w.value l = w.value i + 1 := by
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := hturn
  obtain ⟨a, hia, hak, ha⟩ := w.intermediate_up hik (by omega) (by omega) hk
  obtain ⟨b, hkb, hbl, hb⟩ := w.intermediate_down hkl (by omega) (by omega) hl
  refine ⟨a, b, ?_, ?_, ?_, ha, hb⟩
  · by_contra! h
    have : a = i := by omega
    subst a
    omega
  · by_contra! h
    have : a = b := by omega
    subst a
    omega
  · by_contra! h
    have : b = j := by omega
    subst b
    omega

/-- A crooked unit-step traversal from zero to a specified nonnegative height. -/
structure CrookedWalk (n : ℕ) extends LatticeWalk where
  /-- The first value is zero. -/
  start : value 0 = 0
  /-- The last value is the specified height. -/
  finish : value length = n
  /-- All values remain between the endpoints. -/
  bounds : ∀ i ≤ length, 0 ≤ value i ∧ value i ≤ n
  /-- Every long passage has a reversed pair of near-endpoint visits. -/
  crooked : CrookedOn value 0 length

/-- Traversals of height at most two are crooked without any return condition. -/
def CrookedWalk.small (n : ℕ) (hn : n ≤ 2) : CrookedWalk n where
  length := n
  value i := i
  step i _ := by simp
  start := by simp
  finish := rfl
  bounds i hi := by exact_mod_cast And.intro (Nat.zero_le i) hi
  crooked := by
    intro i j _ hij hjn
    constructor <;> intro hgap <;> dsimp only at hgap <;> omega

/-- The recursive three-piece construction increases the traversed height by one. -/
def CrookedWalk.next (n : ℕ) (u : CrookedWalk (n + 2)) (v : CrookedWalk (n + 1)) :
    CrookedWalk (n + 3) := by
  let m := v.toLatticeWalk.reflect (n + 2)
  let t := u.toLatticeWalk.translate 1
  have h₁ : u.value u.length = m.value 0 := by
    simp [m, LatticeWalk.reflect, u.finish, v.start]
  let q := u.toLatticeWalk.append m h₁
  have hq : q.length = u.length + v.length := rfl
  have h₂ : q.value q.length = t.value 0 := by
    rw [LatticeWalk.append_at_right _ _ h₁ _ (by omega)]
    simp [q, m, t, LatticeWalk.append, LatticeWalk.reflect, LatticeWalk.translate,
      v.finish, u.start]
  let w := q.append t h₂
  have hw : w.length = u.length + v.length + u.length := rfl
  have wa (i : ℕ) (hi : i ≤ u.length) : w.value i = u.value i := by
    rw [LatticeWalk.append_at_left _ _ h₂ _ (by omega),
      LatticeWalk.append_at_left _ _ h₁ _ hi]
  have wb (i : ℕ) (ha : u.length ≤ i) (hb : i ≤ u.length + v.length) :
      w.value i = (n + 2 : ℤ) - v.value (i - u.length) := by
    rw [LatticeWalk.append_at_left _ _ h₂ _ (by exact hb),
      LatticeWalk.append_at_right _ _ h₁ _ ha]
    rfl
  have wc (i : ℕ) (hi : u.length + v.length ≤ i) :
      w.value i = 1 + u.value (i - (u.length + v.length)) := by
    rw [LatticeWalk.append_at_right _ _ h₂ _ hi]
    rfl
  have hleft (i : ℕ) (hi : i ≤ u.length) :
      0 ≤ w.value i ∧ w.value i ≤ (n + 3 : ℤ) - 1 := by
    rw [wa i hi]
    have h := u.bounds i hi
    push_cast at h
    omega
  have hmiddle (i : ℕ) (ha : u.length ≤ i) (hb : i ≤ u.length + v.length) :
      1 ≤ w.value i ∧ w.value i ≤ (n + 3 : ℤ) - 1 := by
    rw [wb i ha hb]
    have h := v.bounds (i - u.length) (by omega)
    push_cast at h
    omega
  have hright (i : ℕ) (ha : u.length + v.length ≤ i) (hb : i ≤ w.length) :
      1 ≤ w.value i ∧ w.value i ≤ (n + 3 : ℤ) := by
    rw [wc i ha]
    have h := u.bounds (i - (u.length + v.length)) (by omega)
    push_cast at h
    omega
  refine
    { w with
      start := ?_
      finish := ?_
      bounds := ?_
      crooked := ?_ }
  · rw [wa 0 (Nat.zero_le _), u.start]
  · rw [wc w.length (by omega)]
    have hl : w.length - (u.length + v.length) = u.length := by omega
    rw [hl, u.finish]
    push_cast
    omega
  · intro i hi
    by_cases hia : i ≤ u.length
    · have h := hleft i hia
      push_cast
      omega
    · by_cases hib : i ≤ u.length + v.length
      · have h := hmiddle i (by omega) hib
        push_cast
        omega
      · have h := hright i (by omega) hi
        push_cast
        omega
  · apply crookedOn_three_pieces w.value
      (a := u.length) (b := u.length + v.length) (n := (n + 3 : ℤ))
      (by omega) (by omega) hleft hmiddle hright
    · rw [wa u.length le_rfl, u.finish]
      push_cast
      omega
    · rw [wb (u.length + v.length) (by omega) le_rfl]
      simp [v.finish]
    · exact u.crooked.congr fun i _ hi ↦ (wa i hi).symm
    · exact ((v.crooked.reflect (n + 2)).shift u.length).congr
        fun i hi hj ↦ (wb i hi hj).symm
    · have h := ((u.crooked.translate 1).shift (u.length + v.length)).congr
        (v := w.value) fun i hi _ ↦ (wc i hi).symm
      exact h

/-- A finite crooked integer traversal exists for every height. -/
def crookedWalk : (n : ℕ) → CrookedWalk n
  | 0 => CrookedWalk.small 0 (by omega)
  | 1 => CrookedWalk.small 1 (by omega)
  | 2 => CrookedWalk.small 2 (by omega)
  | n + 3 => CrookedWalk.next n (crookedWalk (n + 2)) (crookedWalk (n + 1))

/-- Every passage has reversed visits within two integer levels of its endpoints. -/
theorem CrookedWalk.return_levels {n : ℕ} (w : CrookedWalk n) {i j : ℕ}
    (hij : i ≤ j) (hj : j ≤ w.length) :
    ∃ k l, i ≤ k ∧ k ≤ l ∧ l ≤ j ∧
      |w.value k - w.value j| ≤ 2 ∧ |w.value l - w.value i| ≤ 2 := by
  by_cases hup : w.value i + 2 < w.value j
  · obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := w.toLatticeWalk.exact_up_turn hj
      ((w.crooked i j (Nat.zero_le _) hij hj).1 hup) hup
    exact ⟨k, l, hik.le, hkl.le, hlj.le, abs_le.mpr ⟨by omega, by omega⟩,
      abs_le.mpr ⟨by omega, by omega⟩⟩
  · by_cases hdown : w.value j + 2 < w.value i
    · have hc := w.crooked.reflect 0
      obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (w.toLatticeWalk.reflect 0).exact_up_turn hj
        ((hc i j (Nat.zero_le _) hij hj).1 (by dsimp; omega))
        (by dsimp [LatticeWalk.reflect]; omega)
      dsimp [LatticeWalk.reflect] at hk hl
      exact ⟨k, l, hik.le, hkl.le, hlj.le, abs_le.mpr ⟨by omega, by omega⟩,
        abs_le.mpr ⟨by omega, by omega⟩⟩
    · exact ⟨i, j, le_rfl, hij, le_rfl, abs_le.mpr ⟨by omega, by omega⟩,
        abs_le.mpr ⟨by omega, by omega⟩⟩

end TopologyByExample.PseudoArcChains

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.DSpaceNoConvergentSequence
section _Consolidated_024

/-!
# A `T₀` space without injective convergent sequences is a $d$-space

In a `T₀` space with no injective convergent sequence, every nonempty directed set (for the
specialisation preorder) has a greatest element. Otherwise one builds a strictly increasing
sequence in the directed set; it is injective, and it converges to its first term, because every
open set containing the first term contains all later terms. A greatest element is a least upper
bound lying in the set itself, so the space is a $d$-space.

Main result: `TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sequence increasing for the specialisation preorder converges to its first term. -/
theorem tendsto_of_specLE_succ {x : ℕ → X} (hx : ∀ n, SpecLE (x n) (x (n + 1))) :
    Tendsto x atTop (𝓝 (x 0)) := by
  have h : ∀ n, SpecLE (x 0) (x n) := by
    intro n
    induction n with
    | zero => exact specLE_refl _
    | succ n ih =>
      rw [specLE_iff_specializes] at ih ⊢
      exact (hx n |> specLE_iff_specializes.mp).trans ih
  refine tendsto_nhds.mpr fun U hU h0 ↦ Eventually.of_forall fun n ↦ ?_
  exact (specLE_iff_forall_isOpen.mp (h n)) U hU h0

/-- A sequence strictly increasing for the specialisation preorder is injective. -/
theorem injective_of_strictSpec {x : ℕ → X} (hx : ∀ n, SpecLE (x n) (x (n + 1)))
    (hx' : ∀ n, ¬ SpecLE (x (n + 1)) (x n)) : Function.Injective x := by
  have hle : ∀ m k, SpecLE (x m) (x (m + k)) := by
    intro m k
    induction k with
    | zero => exact specLE_refl _
    | succ k ih =>
      rw [specLE_iff_specializes] at ih ⊢
      exact (hx (m + k) |> specLE_iff_specializes.mp).trans ih
  have key : ∀ m n, m < n → x m ≠ x n := by
    intro m n hmn heq
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hmn
    have h1 := hle (m + 1) k
    rw [show m + 1 + k = m + k + 1 by omega, ← heq] at h1
    exact hx' m h1
  intro m n hmn
  rcases lt_trichotomy m n with h | h | h
  · exact absurd hmn (key m n h)
  · exact h
  · exact absurd hmn.symm (key n m h)

/-- In a space without injective convergent sequences, every nonempty directed set has a
greatest element for the specialisation preorder. -/
theorem exists_greatest_of_directedOn
    (hX : ¬ TopologyByExample.HasNontrivialConvergentSequence X) {D : Set X} (hne : D.Nonempty)
    (hD : DirectedOn SpecLE D) : ∃ g ∈ D, ∀ d ∈ D, SpecLE d g := by
  by_contra hcon
  push Not at hcon
  have step : ∀ x : D, ∃ z : D, SpecLE (x : X) z ∧ ¬ SpecLE (z : X) x := by
    intro x
    obtain ⟨d, hd, hdx⟩ := hcon x x.property
    obtain ⟨z, hz, hxz, hdz⟩ := hD x x.property d hd
    refine ⟨⟨z, hz⟩, hxz, fun hzx ↦ hdx ?_⟩
    rw [specLE_iff_specializes] at hdz hzx ⊢
    exact hzx.trans hdz
  choose f hf1 hf2 using step
  let x : ℕ → X := fun n ↦ (f^[n] ⟨hne.some, hne.some_mem⟩ : D)
  have hs : ∀ n, x (n + 1) = f (f^[n] ⟨hne.some, hne.some_mem⟩) := fun n ↦ by
    simp only [x, Function.iterate_succ_apply']
  have h1 : ∀ n, SpecLE (x n) (x (n + 1)) := fun n ↦ by rw [hs]; exact hf1 _
  have h2 : ∀ n, ¬ SpecLE (x (n + 1)) (x n) := fun n ↦ by rw [hs]; exact hf2 _
  exact hX ⟨⟨x, x 0, injective_of_strictSpec h1 h2, tendsto_of_specLE_succ h1⟩⟩

/-- A `T₀` space without injective convergent sequences is a $d$-space. -/
theorem dSpace_of_not_hasNontrivialConvergentSequence [T0Space X]
    (hX : ¬ TopologyByExample.HasNontrivialConvergentSequence X) : TopologyByExample.DSpace X where
  t0 := inferInstance
  exists_lub_and_mem_closure D hne hD := by
    obtain ⟨g, hg, hgD⟩ := exists_greatest_of_directedOn hX hne hD
    exact ⟨g, ⟨hgD, fun u hu ↦ hu g hg⟩, subset_closure hg⟩

end TopologyByExample

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.DenseCompleteGDelta
section _Consolidated_025

/-!
# Dense completely metrizable subspaces are G-delta

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample

/-- A dense completely metrizable subspace of a Hausdorff space is G-delta. -/
theorem isGδ_of_dense_of_completelyMetrizable {X : Type*} [TopologicalSpace X] [T2Space X]
    {S : Set X} (hS : Dense S) [IsCompletelyMetrizableSpace S] : IsGδ S := by
  let := upgradeIsCompletelyMetrizable S
  have hU : ∀ (n : ℕ) (y : S), ∃ U : Set X, IsOpen U ∧
      ((↑) : S → X) ⁻¹' U = Metric.ball y (1 / (n + 1 : ℝ)) := by
    intro n y
    exact Topology.IsInducing.subtypeVal.isOpen_iff.mp Metric.isOpen_ball
  choose U hUopen hUeq using hU
  have he : S = ⋂ n, ⋃ y : S, U n y := by
    ext x
    constructor
    · intro hx
      apply mem_iInter.mpr
      intro n
      apply mem_iUnion.mpr
      refine ⟨⟨x, hx⟩, ?_⟩
      have hm : (⟨x, hx⟩ : S) ∈ Metric.ball ⟨x, hx⟩ (1 / (n + 1 : ℝ)) :=
        Metric.mem_ball_self (by positivity)
      rwa [← hUeq n ⟨x, hx⟩] at hm
    · intro hx
      let L : Filter S := comap ((↑) : S → X) (𝓝 x)
      have : L.NeBot := hS.comap_val_nhds_neBot x
      have hc : Cauchy L := by
        apply Metric.cauchy_iff.mpr
        refine ⟨inferInstance, ?_⟩
        intro ε hε
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
        obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp hx n)
        refine ⟨((↑) : S → X) ⁻¹' U n y, ?_, ?_⟩
        · exact preimage_mem_comap ((hUopen n y).mem_nhds hy)
        · intro a ha b hb
          rw [hUeq n y] at ha hb
          have hab := dist_triangle a y b
          have ha' := Metric.mem_ball.mp ha
          have hb' := Metric.mem_ball.mp hb
          rw [dist_comm y b] at hab
          linarith
      obtain ⟨y, hy⟩ := cauchy_iff_exists_le_nhds.mp hc
      have he : (y : X) = x := tendsto_nhds_unique
        (continuous_subtypeVal.continuousAt.tendsto.mono_left hy) tendsto_comap
      exact he ▸ y.property
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion (hUopen n)

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.DenseGeneralPosition
section _Consolidated_026

/-!
# Dense subsets of the plane in general position

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set
namespace TopologyByExample

/-- The signed area determinant of three plane points. -/
def planeDet (a b c : ℝ × ℝ) : ℝ :=
  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

/-- A rectangle contains a point avoiding the first coordinates of a finite set
and every nonvertical line through two points of that set. -/
theorem exists_general_position_point (s : Set (ℝ × ℝ)) (hs : s.Finite)
    (a b c d : ℝ) (hab : a < b) (hcd : c < d) :
    ∃ p ∈ Ioo a b ×ˢ Ioo c d, p.1 ∉ Prod.fst '' s ∧
      ∀ q ∈ s, ∀ r ∈ s, q.1 ≠ r.1 → planeDet q r p ≠ 0 := by
  obtain ⟨x, hx, hxs⟩ := (Ioo_infinite hab).exists_notMem_finite (hs.image Prod.fst)
  let H : (ℝ × ℝ) × (ℝ × ℝ) → ℝ := fun qr ↦
    qr.1.2 + (x - qr.1.1) * (qr.2.2 - qr.1.2) / (qr.2.1 - qr.1.1)
  obtain ⟨y, hy, hys⟩ := (Ioo_infinite hcd).exists_notMem_finite ((hs.prod hs).image H)
  refine ⟨(x, y), ⟨hx, hy⟩, hxs, ?_⟩
  intro q hq r hr hqr heq
  apply hys
  refine ⟨(q, r), ⟨hq, hr⟩, ?_⟩
  dsimp [H]
  have hn : r.1 - q.1 ≠ 0 := sub_ne_zero.mpr (Ne.symm hqr)
  have he : (x - q.1) * (r.2 - q.2) / (r.1 - q.1) = y - q.2 := by
    apply (div_eq_iff hn).mpr
    dsimp [planeDet] at heq
    nlinarith
  rw [he]
  ring

/-- A prescribed sequence of rectangles can be met by a sequence whose first
coordinates are distinct and whose earlier pairs are noncollinear with each new point. -/
theorem exists_sequence_general_position
    (a b c d : ℕ → ℝ) (hab : ∀ n, a n < b n) (hcd : ∀ n, c n < d n) :
    ∃ u : ℕ → ℝ × ℝ, Function.Injective (fun n ↦ (u n).1) ∧
      (∀ n, u n ∈ Ioo (a n) (b n) ×ˢ Ioo (c n) (d n)) ∧
      ∀ k i j, i < k → j < k → i ≠ j → planeDet (u i) (u j) (u k) ≠ 0 := by
  classical
  obtain ⟨u, hu⟩ := Set.seq_of_forall_finite_exists
    (P := fun p s ↦ p ∈ Ioo (a s.ncard) (b s.ncard) ×ˢ
        Ioo (c s.ncard) (d s.ncard) ∧ p.1 ∉ Prod.fst '' s ∧
        ∀ q ∈ s, ∀ r ∈ s, q.1 ≠ r.1 → planeDet q r p ≠ 0)
    (fun s hs ↦ exists_general_position_point s hs _ _ _ _ (hab _) (hcd _))
  have hinj : Function.Injective (fun n ↦ (u n).1) := by
    intro i j hij
    rcases lt_trichotomy i j with h | h | h
    · exact False.elim ((hu j).2.1 ⟨u i, ⟨i, h, rfl⟩, hij⟩)
    · exact h
    · exact False.elim ((hu i).2.1 ⟨u j, ⟨j, h, rfl⟩, hij.symm⟩)
  have hui : Function.Injective u := fun i j h ↦ hinj (congrArg Prod.fst h)
  refine ⟨u, hinj, ?_, ?_⟩
  · intro n
    have hn : (u '' Iio n).ncard = n := by
      rw [ncard_image_of_injective _ hui]
      simp
    simpa only [hn] using (hu n).1
  · intro k i j hik hjk hij
    exact (hu k).2.2 (u i) ⟨i, hik, rfl⟩ (u j) ⟨j, hjk, rfl⟩
      (fun h ↦ hij (hinj h))

/-- There is a dense sequence of plane points with distinct first coordinates
and no three collinear. -/
theorem exists_dense_sequence_general_position :
    ∃ u : ℕ → ℝ × ℝ, Function.Injective (fun n ↦ (u n).1) ∧ Dense (range u) ∧
      ∀ i j k, i ≠ j → j ≠ k → k ≠ i → planeDet (u i) (u j) (u k) ≠ 0 := by
  classical
  let B := {q : (ℚ × ℚ) × (ℚ × ℚ) // q.1.1 < q.1.2 ∧ q.2.1 < q.2.2}
  have : Nonempty B := ⟨⟨((0, 1), (0, 1)), by norm_num⟩⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat B
  obtain ⟨u, hui, hu, hdet⟩ := exists_sequence_general_position
    (fun n ↦ ((b n).val.1.1 : ℝ)) (fun n ↦ ((b n).val.1.2 : ℝ))
    (fun n ↦ ((b n).val.2.1 : ℝ)) (fun n ↦ ((b n).val.2.2 : ℝ))
    (fun n ↦ by exact_mod_cast (b n).property.1)
    (fun n ↦ by exact_mod_cast (b n).property.2)
  refine ⟨u, hui, ?_, ?_⟩
  · apply dense_iff_inter_open.mpr
    rintro U hU ⟨⟨x, y⟩, hxy⟩
    obtain ⟨V, W, hV, hW, hx, hy, hVW⟩ := isOpen_prod_iff.mp hU x y hxy
    obtain ⟨a, c, hac, hVac⟩ := exists_rat_Ioo_subset hV ⟨x, hx⟩
    obtain ⟨d, f, hdf, hWdf⟩ := exists_rat_Ioo_subset hW ⟨y, hy⟩
    obtain ⟨n, hn⟩ := hb ⟨((a, c), (d, f)), hac, hdf⟩
    have hnU := hu n
    rw [hn] at hnU
    exact ⟨u n, hVW ⟨hVac hnU.1, hWdf hnU.2⟩, mem_range_self n⟩
  · intro i j k hij hjk hki
    have cyc (p q r : ℝ × ℝ) : planeDet p q r = planeDet q r p := by
      dsimp [planeDet]
      ring
    by_cases hik : i < k
    · by_cases hjk' : j < k
      · exact hdet k i j hik hjk' hij
      · rw [cyc, cyc]
        exact hdet j k i (lt_of_le_of_ne (le_of_not_gt hjk') (Ne.symm hjk))
          (hik.trans_le (le_of_not_gt hjk')) hki
    · rw [cyc]
      have hki' : k < i := lt_of_le_of_ne (le_of_not_gt hik) hki
      by_cases hji : j < i
      · exact hdet i j k hji hki' hjk
      · rw [cyc]
        exact hdet j k i (hki'.trans_le (le_of_not_gt hji))
          (lt_of_le_of_ne (le_of_not_gt hji) hij) hki

end TopologyByExample

end

end _Consolidated_026
