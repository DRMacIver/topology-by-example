/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver (adapted portions), David R. MacIver, Deklan Webster,
  Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
import Mathlib.Data.Nat.Pairing
import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactness.LocallyFinite
import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.DomainProfiles
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.BingExampleHCone
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Spaces.CuratedPruningPass2Spaces
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Spaces.SpikeSpace
import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.CofiniteHereditarilySeparable
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactPerfectlyNormalSeparable
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CorsonCcc.Independence
public import TopologyByExample.Theorems.CorsonCompactGroups
public import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.HomogeneousMoreArithmetic
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.SierpinskiContinuum
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WeightCardinality
import all TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Spaces.RigidCWComponent
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CWSubmetrizable
import TopologyByExample.Theorems.CWSums
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.MetricSigmaBasis
import TopologyByExample.Theorems.OrdinalPerfectNormality

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCatalogue`

Consolidated from 22 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Adaptive.lean
section _Consolidated_001

/-!
# A countable coherent core-compact space with no compact singleton neighborhood

We adapt the basis and cover argument from David R. MacIver's
`CountableCoreExampleTopology`. The ground space has rational heights. Its
basic opens are lower rays with finitely many points and branch tails deleted.
Passing to nonempty finite subsets with the lower Vietoris topology makes
coherence follow from continuity of union.

The new step is to build a branch for each potential compact family surrounding
a singleton. A branch has a permanent set and a sequence of finite blocks. The
permanent set contains no member of the family, while adding any one block
suffices to contain a member. Hence deleting successive blocks from the branch
gives a decreasing sequence of closed tails. The opens consisting of finite
sets that meet a tail complement then cover the family with no finite subcover.

To retain core compactness we also control the heights along each branch.
At each stage we test one rational interval. The test either raises the lower
bound for future heights or places a permanent point in the interval. Repeating
each test arbitrarily late gives the dichotomy in `Index.alternatives`.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.Adaptive

open FrontierMined

open DomainProfiles

noncomputable section

private def repeatSeq (α : Type) [Countable α] [Nonempty α] (n : ℕ) : α :=
  (exists_surjective_nat α).choose (Nat.unpair n).1

private theorem late {α : Type} [Countable α] [Nonempty α] (a : α) (N : ℕ) :
    ∃ n ≥ N, repeatSeq α n = a := by
  obtain ⟨m, hm⟩ := (exists_surjective_nat α).choose_spec a
  exact ⟨Nat.pair m N, by simpa using Nat.unpair_right_le (Nat.pair m N),
    by simpa [repeatSeq] using hm⟩

private structure E where
  rank : ℕ
  tag : ℕ
  bits : Finset ℕ
  deriving DecidableEq

private instance : Countable E :=
  Function.Injective.countable (f := fun x : E ↦ (x.rank, x.tag, x.bits)) (by
    rintro ⟨_, _, _⟩ ⟨_, _, _⟩
    simp)

private def height (x : E) := repeatSeq ℚ x.rank

private abbrev Family := Set (Finset E)

private def number : Finset E → ℕ := (Countable.exists_injective_nat (Finset E)).choose

/-- Code the family by longer and longer prefixes of its characteristic function. -/
private def poolPoint (K : Family) (i n : ℕ) : E := by
  classical
  exact ⟨n, i, (Finset.range n).filter (· ∈ number '' K)⟩

private def pool (K : Family) (i : ℕ) := range (poolPoint K i)

private theorem bit {K : Family} {F : Finset E} {i n : ℕ} (hn : number F < n) :
    number F ∈ (poolPoint K i n).bits ↔ F ∈ K := by
  have hi : Function.Injective number := (Countable.exists_injective_nat (Finset E)).choose_spec
  simp [poolPoint, hn, hi.mem_set_image]

private theorem pools_finite {K L : Family} {i j : ℕ} (hne : (K, i) ≠ (L, j)) :
    (pool K i ∩ pool L j).Finite := by
  by_cases hij : i = j
  · subst j
    obtain ⟨f, hf⟩ : ∃ f, ¬(f ∈ K ↔ f ∈ L) := by
      by_contra! h
      exact hne (by rw [Set.ext h])
    refine ((finite_Iic (number f)).image (poolPoint K i)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
    have hmn : n = m := congrArg E.rank he
    subst n
    refine ⟨m, mem_Iic.mpr (le_of_not_gt (fun h ↦ hf ?_)), rfl⟩
    rw [← bit (K := K) (i := i) h, ← he, bit h]
  refine finite_empty.subset ?_
  rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
  exact (hij (congrArg E.tag he).symm).elim

private theorem fresh (K : Family) (i : ℕ) (u : ℚ) (N : ℕ) :
    ∃ x ∈ pool K i, N ≤ x.rank ∧ height x = u := by
  obtain ⟨n, hn, he⟩ := late u N
  exact ⟨_, mem_range_self n, hn, he⟩

private def Eligible (p : Family × ℕ) : Prop :=
  IsUpperSet p.1 ∧
    (∃ a : ℚ, ∃ N : ℕ, ∀ x ∈ pool p.1 p.2, N ≤ x.rank → height x < a → {x} ∈ p.1) ∧
    ∃ b : ℚ, ∀ F ∈ p.1, ∃ x ∈ F, height x < b

private abbrev Index := {p : Family × ℕ // Eligible p}

namespace Index

private def K (k : Index) : Family := k.val.1
private def P (k : Index) : Set E := pool k.val.1 k.val.2
private def cap (k : Index) : ℚ := k.property.2.2.choose

variable (k : Index)

/-- A threshold allows arbitrarily late witnesses above it. The empty
extension is permitted, so failure in particular implies that F lies outside K. -/
private def Good (F : Finset E) (t : ℚ) : Prop :=
  ∀ N : ℕ, ∃ G : Finset E, F ∪ G ∈ k.K ∧
    ∀ x ∈ G, x ∈ k.P ∧ N ≤ x.rank ∧ t < height x

private theorem weaken {F F' : Finset E} {t s : ℚ} (h : k.Good F t) (hf : F ⊆ F')
    (hs : s ≤ t) : k.Good F' s := by
  intro N
  obtain ⟨G, hg, he⟩ := h N
  refine ⟨G, k.property.1 (Finset.union_subset_union hf (Finset.Subset.refl G)) hg, fun x hx ↦ ?_⟩
  obtain ⟨h1, h2, h3⟩ := he x hx
  exact ⟨h1, h2, hs.trans_lt h3⟩

private structure State where
  F : Finset E
  low : ℚ
  good : k.Good F low
  bad : ¬k.Good F k.cap

private theorem start : ∃ s : State k, s.F = ∅ := by
  obtain ⟨a, N, h⟩ := k.property.2.1
  refine ⟨⟨∅, a - 2, ?_, ?_⟩, rfl⟩
  · intro n
    obtain ⟨x, hx, hn, hh⟩ := fresh k.K k.val.2 (a-1) (max n N)
    refine ⟨{x}, by simpa [K] using h x hx (le_max_right _ _ |>.trans hn) (by linarith), ?_⟩
    intro y hy
    obtain rfl := Finset.mem_singleton.mp hy
    exact ⟨hx, (le_max_left _ _).trans hn, by linarith⟩
  intro he
  obtain ⟨G, hg, hp⟩ := he 0
  rw [Finset.empty_union] at hg
  obtain ⟨x, hx, ht⟩ := k.property.2.2.choose_spec G hg
  exact ht.not_ge (hp x hx).2.2.le

/-- After a failed threshold test we can safely add a sufficiently late
point above the threshold. Otherwise that point together with a later
witness at the cap would contradict the failure. -/
private theorem extend (s : State k) (t u : ℚ) (ht : ¬k.Good s.F t)
    (hu : min t k.cap < u) (n : ℕ) :
    ∃ y ∈ k.P, n ≤ y.rank ∧ height y = u ∧ ¬k.Good (insert y s.F) k.cap := by
  have bad : ¬k.Good s.F (min t k.cap) := by
    rcases min_choice t k.cap with h | h
    · rwa [h]
    rw [h]
    exact s.bad
  unfold Good at bad
  push Not at bad
  obtain ⟨N, hb⟩ := bad
  obtain ⟨y, hy, hn, he⟩ := fresh k.K k.val.2 u (max n N)
  refine ⟨y, hy, (le_max_left _ _).trans hn, he, fun h ↦ ?_⟩
  obtain ⟨G, hg, hp⟩ := h N
  have hm : s.F ∪ insert y G ∈ k.K := by simpa [Finset.union_insert] using hg
  obtain ⟨x, hx, hbad⟩ := hb _ hm
  have hh : x ∈ k.P ∧ N ≤ x.rank ∧ min t k.cap < height x := by
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact ⟨hy, (le_max_right _ _).trans hn, he.symm ▸ hu⟩
    obtain ⟨h1, h2, h3⟩ := hp x hx
    exact ⟨h1, h2, (min_le_right _ _).trans_lt h3⟩
  exact hh.2.2.not_ge (hbad hh.1 hh.2.1)

/-- Test the scheduled pair `(a,b)`. For `low < a < b`, success at `a`
raises the lower bound to `a`, and failure places a permanent point
at height `b`. A point above the cap is always safe as a fallback. -/
private theorem step (s : State k) (n : ℕ) :
    ∃ (s' : State k) (y : E) (G : Finset E),
      s'.F = insert y s.F ∧ s.low ≤ s'.low ∧
      y ∈ k.P ∧ n ≤ y.rank ∧ s.low < height y ∧
      (∀ u v : ℚ, repeatSeq (ℚ × ℚ) n = (u,v) → u < v → s'.low < u → height y = v) ∧
      s'.F ∪ G ∈ k.K ∧ (∀ x ∈ G, x ∈ k.P ∧ n ≤ x.rank ∧ s.low < height x) := by
  obtain ⟨a, b, hab⟩ : ∃ a b, repeatSeq (ℚ × ℚ) n = (a,b) :=
    ⟨_, _, Prod.mk.eta.symm⟩
  have pick :
      ∃ (y : E) (l : ℚ), y ∈ k.P ∧ n ≤ y.rank ∧ s.low < height y ∧
        ¬k.Good (insert y s.F) k.cap ∧ s.low ≤ l ∧ k.Good s.F l ∧
        (a < b → l < a → height y = b) := by
    by_cases h : a < b ∧ ¬k.Good s.F a
    · have hlt : s.low < a :=
        lt_of_not_ge fun h' ↦ h.2 (k.weaken s.good Subset.rfl h')
      obtain ⟨y, hy, hn, he, hd⟩ :=
        k.extend s a b h.2 ((min_le_left _ _).trans_lt h.1) n
      exact ⟨y, s.low, hy, hn, by linarith [h.1], hd, le_rfl, s.good, fun _ _ ↦ he⟩
    obtain ⟨y, hy, hn, he, hd⟩ := k.extend s k.cap (k.cap + 1) s.bad
      (by rw [min_self]; exact lt_add_one _) n
    have hl : s.low < k.cap :=
      lt_of_not_ge fun h' ↦ s.bad (k.weaken s.good Subset.rfl h')
    by_cases ht : s.low < a ∧ a < b
    · have ha : k.Good s.F a := by_contra fun hbad ↦ h ⟨ht.2, hbad⟩
      exact ⟨y, a, hy, hn, by linarith, hd, ht.1.le, ha, fun _ h ↦ (lt_irrefl _ h).elim⟩
    exact ⟨y, s.low, hy, hn, by linarith, hd, le_rfl, s.good, fun h1 h2 ↦ (ht ⟨h2, h1⟩).elim⟩
  obtain ⟨y, l, hy, hn, hlt, hb, hl, hg, hv⟩ := pick
  let s' : State k := ⟨insert y s.F, l, k.weaken hg (Finset.subset_insert _ _) le_rfl, hb⟩
  obtain ⟨G, hm, hp⟩ := (k.weaken s'.good Subset.rfl hl) n
  refine ⟨s', y, G, rfl, hl, hy, hn, hlt, ?_, hm, hp⟩
  intro u v he
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (hab.symm.trans he)
  exact hv

private structure Move (s : State k) (n : ℕ) where
  next : State k
  y : E
  G : Finset E
  nextF : next.F = insert y s.F
  mono : s.low ≤ next.low
  ypool : y ∈ k.P
  yrank : n ≤ y.rank
  yheight : s.low < height y
  probe : ∀ u v : ℚ, repeatSeq (ℚ × ℚ) n = (u,v) → u < v → next.low < u → height y = v
  witness : next.F ∪ G ∈ k.K
  block : ∀ x ∈ G, x ∈ k.P ∧ n ≤ x.rank ∧ s.low < height x

private def play (s : State k) (n : ℕ) : Move k s n := Classical.choice (by
  obtain ⟨t, y, G, ht, hm, hy, hn, hh, hp, hw, hG⟩ := k.step s n
  exact ⟨⟨t, y, G, ht, hm, hy, hn, hh, hp, hw, hG⟩⟩)

private def state : ℕ → State k := Nat.rec k.start.choose (fun n s ↦ (k.play s n).next)

private def turn (n : ℕ) := k.play (k.state n) n

private theorem nextF (n : ℕ) :
    (k.state (n+1)).F = insert (k.turn n).y (k.state n).F := (k.turn n).nextF

private theorem monoF : Monotone (fun n ↦ (k.state n).F) := by
  refine monotone_nat_of_le_succ fun n ↦ ?_
  simp only [nextF]
  exact Finset.subset_insert _ _

private def upper := Set.range (fun n ↦ (k.turn n).y)

private def tail (n : ℕ) : Set E := k.upper ∪ ⋃ j ≥ n, ((k.turn j).G : Set E)

private theorem anti : Antitone k.tail := by
  intro n m h x hx
  rcases hx with h' | h'
  · exact Or.inl h'
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp h'
  exact Or.inr (mem_iUnion₂.mpr ⟨j, h.trans hj, h'⟩)

private theorem tail_sub (n : ℕ) : k.tail n ⊆ k.P := by
  rintro x (⟨j, rfl⟩ | h)
  · exact (k.turn j).ypool
  obtain ⟨j, _, h⟩ := mem_iUnion₂.mp h
  exact ((k.turn j).block _ h).1

private theorem diff_tail (n : ℕ) : (k.tail 0 \ k.tail n).Finite := by
  refine ((finite_Iio n).biUnion (t := fun j ↦ ((k.turn j).G : Set E))
    fun j _ ↦ (k.turn j).G.finite_toSet).subset ?_
  rintro x ⟨hu | h, hn⟩
  · exact (hn (Or.inl hu)).elim
  obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨j, lt_of_not_ge fun he ↦
    hn (Or.inr (mem_iUnion₂.mpr ⟨j, he, hj⟩)), hj⟩

private theorem witness (n : ℕ) : ∃ F ∈ k.K, (F : Set E) ⊆ k.tail n := by
  have h : ∀ j, ↑(k.state j).F ⊆ k.upper := by
    intro j
    induction j with
    | zero =>
      have hz : (k.state 0).F = ∅ := k.start.choose_spec
      simp [hz]
    | succ j ih =>
      rw [nextF, Finset.coe_insert]
      exact insert_subset ⟨j, rfl⟩ ih
  refine ⟨_, (k.turn n).witness, ?_⟩
  intro x hx
  rcases Finset.mem_union.mp hx with hx | hx
  · exact Or.inl (h (n+1) hx)
  exact Or.inr (mem_iUnion₂.mpr ⟨n, le_rfl, hx⟩)

private theorem escapes {F : Finset E} (hf : F ∈ k.K) :
    ∃ n, ∃ x ∈ F, x ∉ k.tail n := by
  by_contra! ha
  have hs : (F : Set E) ⊆ k.upper := by
    intro x hx
    rcases ha (x.rank+1) x hx with hu | h
    · exact hu
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
    exact (Nat.not_succ_le_self _ (hj.trans ((k.turn j).block x h).2.1)).elim
  have h : ∀ᶠ n in atTop, ∀ x ∈ F, x ∈ (k.state n).F := by
    refine (eventually_all_finset F).mpr fun x hx ↦ ?_
    obtain ⟨j, rfl⟩ := hs hx
    filter_upwards [eventually_ge_atTop (j+1)] with n hn
    apply k.monoF hn
    simp only [k.nextF]
    exact Finset.mem_insert_self _ _
  obtain ⟨n, hn⟩ := h.exists
  refine (k.state n).bad fun N ↦ ⟨∅, ?_, by simp⟩
  rw [Finset.union_empty]
  exact k.property.1 (show F ⊆ (k.state n).F from fun x hx ↦ hn x hx) hf

/-- Either the branch has finite trace below d or its permanent part
has points of arbitrarily high rank between d and c. -/
private theorem alternatives {d c : ℚ} (hdc : d < c) :
    {x ∈ k.tail 0 | height x < d}.Finite ∨
      ∀ N, ∃ x ∈ k.upper, N ≤ x.rank ∧ d < height x ∧ height x < c := by
  by_cases h : ∃ n, d ≤ (k.state n).low
  · obtain ⟨n, hn⟩ := h
    have hm : Monotone (fun j ↦ (k.state j).low) :=
      monotone_nat_of_le_succ fun j ↦ (k.turn j).mono
    left
    refine ((k.diff_tail n).union ((finite_Iio n).image fun j ↦ (k.turn j).y)).subset ?_
    rintro x ⟨hx, hh⟩
    by_cases ht : x ∈ k.tail n
    · rcases ht with ⟨j, rfl⟩ | ht
      · exact Or.inr ⟨j, mem_Iio.mpr (lt_of_not_ge fun he ↦
          hh.not_ge ((hn.trans (hm he)).trans (k.turn j).yheight.le)), rfl⟩
      obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp ht
      exact (hh.not_ge ((hn.trans (hm hj)).trans ((k.turn j).block _ he).2.2.le)).elim
    exact Or.inl ⟨hx, ht⟩
  push Not at h
  right
  intro N
  obtain ⟨b, hdb, hbc⟩ := exists_between hdc
  obtain ⟨j, hj, he⟩ := late (d,b) N
  have hb := (k.turn j).probe d b he hdb (h (j+1))
  exact ⟨_, ⟨j, rfl⟩, hj.trans (k.turn j).yrank, hb.symm ▸ hdb, hb.symm ▸ hbc⟩

end Index

private abbrev Cut := Index × ℕ
private def branch (p : Cut) := p.1.tail p.2

/-- A lower ray with finitely many points and branches removed. -/
def basic (a : ℚ) (s : Finset Cut) (F : Finset E) : Set E :=
  {x | height x < a ∧ x ∉ F ∧ ∀ k ∈ s, x ∉ branch k}

instance : TopologicalSpace E :=
  generateFrom {U | ∃ a s F, U = basic a s F}

/-- The punctured lower rays form a basis. -/
theorem basis : IsTopologicalBasis {U | ∃ a s F, U = basic a s F} := by
  classical
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨a, s, F, rfl⟩ _ ⟨b, t, G, rfl⟩ x ⟨hx, hy⟩
    refine ⟨_, ⟨min a b, s ∪ t, F ∪ G, rfl⟩, ?_, ?_⟩
    · refine ⟨lt_min hx.1 hy.1, ?_, fun k hk ↦ ?_⟩
      · simp [hx.2.1, hy.2.1]
      · exact (Finset.mem_union.mp hk).elim (hx.2.2 k) (hy.2.2 k)
    · rintro y ⟨h, hF, hs⟩
      simp only [Finset.mem_union, not_or] at hF
      exact ⟨⟨(lt_min_iff.mp h).1, hF.1, fun k hk ↦ hs k (Finset.mem_union_left _ hk)⟩,
        ⟨(lt_min_iff.mp h).2, hF.2, fun k hk ↦ hs k (Finset.mem_union_right _ hk)⟩⟩
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, ⟨height x + 1, ∅, ∅, rfl⟩, ?_⟩
    simp [basic]

/-- Every punctured lower ray is open. -/
theorem isOpen_basic (a : ℚ) (s : Finset Cut) (F : Finset E) :
    IsOpen (basic a s F) := basis.isOpen ⟨a, s, F, rfl⟩

instance instT1Space : T1Space E where
  t1 x := by
    classical
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun y hy ↦
      ⟨_, ?_, isOpen_basic (height y + 1) ∅ {x}, ?_⟩)
    · exact fun z hz ↦ by simpa using hz.2.1
    · simp_all [basic]

private theorem open_ray (a : ℚ) : IsOpen {x | height x < a} := by
  simpa [basic] using isOpen_basic a ∅ ∅

private theorem open_tail_compl (k : Index) (n : ℕ) : IsOpen (k.tail n)ᶜ := by
  classical
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨_, ?_, isOpen_basic (height x + 1) {(k,n)} ∅, ?_⟩
  · exact fun y hy ↦ hy.2.2 _ (Finset.mem_singleton_self _)
  · simpa [basic, branch] using hx

/-- A fresh tag avoids the finitely many deleted branches, and sufficiently
high rank avoids the individual deleted points. -/
private theorem clean (K : Family) (s : Finset Cut) (F : Finset E) :
    ∃ i N, ∀ x ∈ pool K i, N ≤ x.rank →
      x ∉ F ∧ ∀ p ∈ s, x ∉ branch p := by
  obtain ⟨i, hi⟩ := (s.finite_toSet.image (fun p ↦ p.1.val.2)).exists_notMem
  obtain ⟨m, hm⟩ := (F.finite_toSet.image E.rank).bddAbove
  refine ⟨i, m+1, fun x hx h ↦ ⟨fun hf ↦ ?_, fun p hp he ↦ ?_⟩⟩
  · exact (Nat.not_succ_le_self m) (h.trans (hm ⟨x, hf, rfl⟩))
  · obtain ⟨j, hj⟩ := hx
    obtain ⟨n, hn⟩ := p.1.tail_sub p.2 he
    exact hi ⟨p, hp, congrArg E.tag (hn.trans hj.symm)⟩

private theorem fresh_basic {a q : ℚ} (h : q < a) (s : Finset Cut) (F : Finset E) :
    ∃ x ∈ basic a s F, height x = q := by
  obtain ⟨i, n, hi⟩ := clean ∅ s F
  obtain ⟨x, hx, hn, he⟩ := fresh ∅ i q n
  exact ⟨x, ⟨he.trans_lt h, hi x hx hn⟩, he⟩

private theorem exceptions (k : Index) (s : Finset Cut) (F : Finset E)
    (h : ∀ p ∈ s, k ≠ p.1) :
    {x ∈ k.P | x ∈ F ∨ ∃ p ∈ s, x ∈ branch p}.Finite := by
  have ht : (⋃ p ∈ (s : Set Cut), k.P ∩ p.1.P).Finite :=
    s.finite_toSet.biUnion fun p hp ↦ pools_finite fun he ↦ h p hp (Subtype.ext he)
  refine (F.finite_toSet.union ht).subset ?_
  rintro x ⟨hx, hF | ⟨p, hp, he⟩⟩
  · exact Or.inl hF
  · exact Or.inr (mem_iUnion₂.mpr ⟨p, hp, hx, p.1.tail_sub _ he⟩)

private theorem cover_branch {a b : ℚ} (hba : b < a) (s : Finset Cut) (F : Finset E)
    {𝒰 : Set (Set E)} (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : basic a s F ⊆ ⋃₀ 𝒰)
    (p : Cut) : ∃ W ∈ 𝒰, ((branch p ∩ basic b s F) \ W).Finite := by
  obtain ⟨z, hz, _⟩ := fresh_basic hba s F
  obtain ⟨U, hU, _⟩ := mem_sUnion.mp (hc hz)
  have sub : branch p ⊆ p.1.tail 0 := p.1.anti (Nat.zero_le p.2)
  by_cases h : ∀ r ∈ s, p.1 ≠ r.1
  · rcases p.1.alternatives hba with hf | ha
    · exact ⟨U, hU, hf.subset fun _ hx ↦ ⟨sub hx.1.1, hx.1.2.1⟩⟩
    obtain ⟨m, hm⟩ := ((exceptions _ _ F h).image E.rank).bddAbove
    obtain ⟨x, hx, hr, hb, hxa⟩ := ha (m+1)
    have hu : x ∈ basic a s F := by
      refine ⟨hxa, ?_⟩
      by_contra! he
      have he' : x ∈ F ∨ ∃ r ∈ s, x ∈ branch r := or_iff_not_imp_left.mpr he
      exact Nat.not_succ_le_self _ (hr.trans (hm ⟨x, ⟨p.1.tail_sub 0 (Or.inl hx), he'⟩, rfl⟩))
    obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp (hc hu)
    obtain ⟨_, ⟨c, t, G, rfl⟩, ht, hsub⟩ := basis.exists_subset_of_mem_open hxw (ho W hw)
    have hkt : ∀ r ∈ t, p.1 ≠ r.1 := by
      intro r hr he
      apply ht.2.2 r hr
      unfold branch
      rw [← he]
      exact Or.inl hx
    refine ⟨W, hw, (exceptions _ _ G hkt).subset fun y hy ↦ ?_⟩
    refine ⟨p.1.tail_sub _ hy.1.1, ?_⟩
    by_contra! he
    exact hy.2 (hsub ⟨hy.1.2.1.trans (hb.trans ht.1), he⟩)
  push Not at h
  obtain ⟨r, hr, he⟩ := h
  refine ⟨U, hU, (p.1.diff_tail r.2).subset fun y hy ↦ ⟨sub hy.1.1, ?_⟩⟩
  rw [he]
  exact hy.1.2.2.2 r hr

instance instCoreCompactSpace : CoreCompactSpace E where
  exists_wayBelowOpen U hU x hx := by
    obtain ⟨_, ⟨a, s, F, rfl⟩, hxa, hsub⟩ := basis.exists_subset_of_mem_open hx hU
    obtain ⟨b, hxb, hba⟩ := exists_between hxa.1
    have hsmall : basic b s F ⊆ U := fun _ h ↦ hsub ⟨h.1.trans hba, h.2⟩
    refine ⟨_, isOpen_basic b s F, ⟨hxb, hxa.2⟩, hsmall, fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨q, hbq, hqa⟩ := exists_between hba
    obtain ⟨y, hy, rfl⟩ := fresh_basic hqa s F
    obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp (hc (hsub hy))
    obtain ⟨_, ⟨c, t, G, rfl⟩, hyc, hW⟩ := basis.exists_subset_of_mem_open hyw (ho W hw)
    choose A hA hf using cover_branch hba s F ho (hsub.trans hc)
    let B := insert W (A '' (t : Set Cut))
    have hB : B ⊆ 𝒰 := insert_subset hw (image_subset_iff.mpr fun k _ ↦ hA k)
    have hfin : B.Finite := (t.finite_toSet.image A).insert W
    have hrest : (basic b s F \ ⋃₀ B).Finite := by
      refine (G.finite_toSet.union (t.finite_toSet.biUnion
        (t := fun k ↦ (branch k ∩ basic b s F) \ A k) fun k _ ↦ hf k)).subset ?_
      rintro z ⟨hz, hn⟩
      by_cases hg : z ∈ G
      · exact Or.inl hg
      right
      by_contra he
      refine hn (mem_sUnion.mpr ⟨W, Or.inl rfl, hW ⟨hz.1.trans (hbq.trans hyc.1), hg, ?_⟩⟩)
      intro k hk hzk
      apply he
      exact mem_iUnion₂.mpr ⟨k, hk, ⟨hzk, hz⟩,
        fun h ↦ hn (mem_sUnion.mpr ⟨A k, Or.inr ⟨k, hk, rfl⟩, h⟩)⟩
    have hcov' : basic b s F \ ⋃₀ B ⊆ ⋃ W ∈ 𝒰, W := by
      rw [← sUnion_eq_biUnion]
      exact sdiff_subset.trans (hsmall.trans hc)
    obtain ⟨D, hd, hd', hcov⟩ := hrest.isCompact.elim_finite_subcover_image ho hcov'
    refine ⟨B ∪ D, union_subset hB hd, hfin.union hd', ?_⟩
    rw [sUnion_union]
    have hr : basic b s F \ ⋃₀ B ⊆ ⋃₀ D := by simpa [sUnion_eq_biUnion] using hcov
    exact fun z hz ↦ or_iff_not_imp_left.mpr fun h ↦ hr ⟨hz, h⟩

/-! ### Finite subsets with the lower Vietoris topology -/

private structure X where
  val : Finset E
  ne : val.Nonempty

private theorem ext {A B : X} (h : A.val = B.val) : A = B := by
  cases A
  cases B
  congr

private instance : Countable X := Function.Injective.countable (f := X.val) fun _ _ ↦ ext

private def one (x : E) : X := ⟨{x}, Finset.singleton_nonempty _⟩

private instance : Nonempty X := ⟨one ⟨0, 0, ∅⟩⟩

private def join (p : X × X) : X :=
  ⟨p.1.val ∪ p.2.val, p.1.ne.mono Finset.subset_union_left⟩

private def hit (U : Set E) : Set X := {A | ∃ x ∈ A.val, x ∈ U}

private def generators := {W | ∃ U : Set E, IsOpen U ∧ W = hit U}

private instance : TopologicalSpace X := generateFrom generators

private theorem open_hit {U : Set E} (hU : IsOpen U) : IsOpen (hit U) :=
  isOpen_generateFrom_of_mem (g := generators) ⟨U, hU, rfl⟩

private theorem cont_one : Continuous one := by
  apply (continuous_generateFrom_iff (b := generators)).mpr
  rintro _ ⟨U, hU, rfl⟩
  simpa [hit, one, preimage] using hU

private theorem cont_join : Continuous join := by
  apply (continuous_generateFrom_iff (b := generators)).mpr
  rintro _ ⟨U, hU, rfl⟩
  have he : join ⁻¹' hit U = Prod.fst ⁻¹' hit U ∪ Prod.snd ⁻¹' hit U := by
    ext p
    simp [join, hit, or_and_right, exists_or]
  rw [he]
  exact ((open_hit hU).preimage continuous_fst).union ((open_hit hU).preimage continuous_snd)

private theorem upward {A B : X} (h : A.val ⊆ B.val) : SpecLE A B := by
  refine specLE_iff_forall_isOpen.mpr fun U hU ↦ ?_
  change GenerateOpen generators U at hU
  induction hU with
  | basic W hW =>
    obtain ⟨V, _, rfl⟩ := hW
    rintro ⟨x, hx, hV⟩
    exact ⟨x, h hx, hV⟩
  | univ => exact fun _ ↦ trivial
  | inter _ _ _ _ i j => exact fun h ↦ ⟨i h.1, j h.2⟩
  | sUnion S _ i =>
    intro h
    obtain ⟨V, hV, ha⟩ := mem_sUnion.mp h
    exact mem_sUnion.mpr ⟨V, hV, i V hV ha⟩

private instance : CoherentSpace X where
  isCompact_inter A B ha hs hb ht := by
    have he : join '' (A ×ˢ B) = A ∩ B := by
      ext x
      constructor
      · rintro ⟨⟨u, v⟩, ⟨hu, hv⟩, rfl⟩
        exact ⟨isSaturated_iff_forall_specLE.mp hs _ hu _ (upward Finset.subset_union_left),
          isSaturated_iff_forall_specLE.mp ht _ hv _ (upward Finset.subset_union_right)⟩
      · exact fun h ↦ ⟨(x, x), h, ext (Finset.union_self _)⟩
    rw [← he]
    exact (ha.prod hb).image cont_join

private instance : TDSpace X where
  isLocallyClosed_singleton A := by
    let test := fun x ↦ hit ((A.val.erase x : Finset E) : Set E)ᶜ
    refine ⟨⋂ x ∈ A.val, test x, (hit (A.val : Set E)ᶜ)ᶜ,
      isOpen_biInter_finset (fun x _ ↦ open_hit (A.val.erase x).finite_toSet.isClosed.isOpen_compl),
      (open_hit A.val.finite_toSet.isClosed.isOpen_compl).isClosed_compl, ?_⟩
    ext B
    constructor
    · rintro rfl
      exact ⟨mem_iInter₂.mpr fun x hx ↦ ⟨x, hx, Finset.notMem_erase _ _⟩,
        fun ⟨_, hx, h⟩ ↦ h hx⟩
    rintro ⟨h, h'⟩
    have hba : B.val ⊆ A.val := fun x hx ↦ by_contra fun he ↦ h' ⟨x, hx, he⟩
    refine mem_singleton_iff.mpr (ext (Finset.Subset.antisymm hba ?_))
    intro x hx
    obtain ⟨y, hy, he⟩ := mem_iInter₂.mp h x hx
    have hxy : y = x := by_contra fun hn ↦ he (Finset.mem_erase.mpr ⟨hn, hba hy⟩)
    exact hxy ▸ hy

/-- Pull covers back along a continuous map and then enlarge the covered set
upwards. This handles both the singleton and the binary union maps. -/
private theorem lift_way {Y : Type} [TopologicalSpace Y] {f : Y → X}
    (hf : Continuous f) {V U : Set Y} (h : WayBelowOpen V U) {V' U' : Set X}
    (ho' : IsOpen U') (hU : MapsTo f U U')
    (hV : ∀ A ∈ V', ∃ y ∈ V, (f y).val ⊆ A.val) : WayBelowOpen V' U' := by
  have extend : ∀ W, IsOpen W → MapsTo f V W → V' ⊆ W := by
    intro W ho hm A ha
    obtain ⟨y, hy, he⟩ := hV A ha
    exact specLE_iff_forall_isOpen.mp (upward he) W ho (hm hy)
  refine ⟨extend _ ho' fun y hy ↦ hU (h.1 hy), fun 𝒰 ho hc ↦ ?_⟩
  have hc' : U ⊆ ⋃₀ (preimage f '' 𝒰) := by
    intro y hy
    obtain ⟨W, hw, hyw⟩ := hc (hU hy)
    exact ⟨_, ⟨W, hw, rfl⟩, hyw⟩
  have hs := h.2 _ (by rintro _ ⟨W, hw, rfl⟩; exact (ho W hw).preimage hf) hc'
  obtain ⟨ℱ, hsub, hfin, hcov⟩ :=
    (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp hs
  refine ⟨ℱ, hsub, hfin, extend _ (isOpen_sUnion fun W hw ↦ ho W (hsub hw)) ?_⟩
  intro y hy
  obtain ⟨_, ⟨W, hw, rfl⟩, hyw⟩ := hcov hy
  exact ⟨W, hw, hyw⟩

private theorem shrink_hit {U : Set E} (ho : IsOpen U) (A : X) (ha : A ∈ hit U) :
    ∃ W, IsOpen W ∧ A ∈ W ∧ WayBelowOpen W (hit U) := by
  obtain ⟨x, hx, hu⟩ := ha
  obtain ⟨V, hv, hxv, h⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hu
  refine ⟨hit V, open_hit hv, ⟨x, hx, hxv⟩, lift_way cont_one h (open_hit ho) ?_ ?_⟩
  · exact fun y hy ↦ ⟨y, Finset.mem_singleton_self _, hy⟩
  · rintro B ⟨y, hy, hyv⟩
    exact ⟨y, hyv, Finset.singleton_subset_iff.mpr hy⟩

private instance : CoreCompactSpace X where
  exists_wayBelowOpen U h := by
    change GenerateOpen generators U at h
    induction h with
    | basic W hW =>
      obtain ⟨V, ho, rfl⟩ := hW
      exact shrink_hit ho
    | univ =>
      have hu : (univ : Set X) = hit univ := by
        ext A
        simpa [hit, Finset.Nonempty] using A.ne
      rw [hu]
      exact shrink_hit isOpen_univ
    | inter U V hU hV i j =>
      intro A ha
      obtain ⟨U', ho, hu, hi⟩ := i _ ha.1
      obtain ⟨V', ht, hv, hj⟩ := j _ ha.2
      have ou : IsOpen U := hU
      have ov : IsOpen V := hV
      refine ⟨_, ho.inter ht, ⟨hu, hv⟩, lift_way cont_join (hi.prod hj) (ou.inter ov) ?_ ?_⟩
      · intro p hp
        exact ⟨specLE_iff_forall_isOpen.mp
          (upward (A := p.1) (B := join p) Finset.subset_union_left) _ ou hp.1,
          specLE_iff_forall_isOpen.mp
          (upward (A := p.2) (B := join p) Finset.subset_union_right) _ ov hp.2⟩
      · exact fun B hb ↦ ⟨(B, B), hb, (Finset.union_self _).le⟩
    | sUnion S _ i =>
      intro A ha
      obtain ⟨V, hv, hV⟩ := mem_sUnion.mp ha
      obtain ⟨W, ho, hw, he⟩ := i V hv A hV
      exact ⟨W, ho, hw, WayBelowOpen.mono subset_rfl he (subset_sUnion_of_mem hv)⟩

/-! ### Failure of compact neighborhoods -/

private def ray (q : ℚ) := hit {x | height x < q}

private theorem compact_bound {L : Set X} (hc : IsCompact L) :
    ∃ b, L ⊆ ray b := by
  refine hc.elim_directed_cover ray (fun q ↦ open_hit (open_ray q)) ?_ ?_
  · intro A _
    obtain ⟨x, hx⟩ := A.ne
    exact mem_iUnion.mpr ⟨height x + 1, x, hx, lt_add_one (height x)⟩
  · have h : Monotone ray := by
      rintro a b hab A ⟨x, hx, he⟩
      exact ⟨x, hx, lt_of_lt_of_le he hab⟩
    exact h.directed_le

/-- The upward closure is recorded on all finsets, which allows the
empty set as the starting state of the construction. -/
private def family (L : Set X) : Family := {F | ∃ A ∈ L, A.val ⊆ F}

private theorem eligible {L : Set X} (hc : IsCompact L) (x : E)
    (h : L ∈ 𝓝 (one x)) : ∃ i, Eligible (family L, i) := by
  obtain ⟨U, hsub, ho, hu⟩ := mem_nhds_iff.mp (cont_one.continuousAt (x := x) h)
  obtain ⟨_, ⟨a, s, F, rfl⟩, _, hs⟩ := basis.exists_subset_of_mem_open hu ho
  obtain ⟨i, N, hi⟩ := clean (family L) s F
  obtain ⟨b, hb⟩ := compact_bound hc
  refine ⟨i, ?_, ⟨a, N, ?_⟩, b, ?_⟩
  · rintro P Q hp ⟨A, ha, he⟩
    exact ⟨A, ha, he.trans hp⟩
  · intro y hy hn hh
    exact ⟨one y, hsub (hs ⟨hh, hi y hy hn⟩), Subset.rfl⟩
  · rintro P ⟨A, ha, he⟩
    obtain ⟨y, hy, hl⟩ := hb ha
    exact ⟨y, he hy, hl⟩

private theorem not_weak : ¬WeaklyLocallyCompactSpace X := by
  intro h
  let x : E := ⟨0, 0, ∅⟩
  obtain ⟨L, hc, hn⟩ := WeaklyLocallyCompactSpace.exists_compact_mem_nhds (one x)
  obtain ⟨i, hi⟩ := eligible hc x hn
  let k : Index := ⟨(family L, i), hi⟩
  let U := fun n ↦ hit (k.tail n)ᶜ
  have cov : L ⊆ ⋃ n, U n := by
    intro A ha
    obtain ⟨n, y, hy, he⟩ := k.escapes (F := A.val) ⟨A, ha, Subset.rfl⟩
    exact mem_iUnion.mpr ⟨n, y, hy, he⟩
  have mono : Monotone U := by
    rintro n m hnm A ⟨y, hy, he⟩
    exact ⟨y, hy, fun ht ↦ he (k.anti hnm ht)⟩
  obtain ⟨n, hn⟩ := hc.elim_directed_cover U (fun n ↦ open_hit (open_tail_compl k n))
    cov mono.directed_le
  obtain ⟨G, ⟨A, ha, he⟩, hg⟩ := k.witness n
  obtain ⟨y, hy, ht⟩ := hn ha
  exact ht (hg (he hy))

private theorem not_baire : ¬BaireSpace X := by
  intro h
  have dense : ∀ q, Dense (ray q) := by
    intro q
    rw [dense_iff_inter_open]
    rintro W hw ⟨A, ha⟩
    obtain ⟨x, _, he⟩ := fresh_basic (sub_one_lt q) ∅ ∅
    exact ⟨join (A, one x), specLE_iff_forall_isOpen.mp
      (upward (A := A) (B := join (A, one x)) Finset.subset_union_left) W hw ha,
      x, Finset.mem_union_right _ (Finset.mem_singleton_self _), he.trans_lt (sub_one_lt _)⟩
  obtain ⟨A, ha⟩ := (dense_iInter_of_isOpen (fun q ↦ open_hit (open_ray q)) dense).nonempty
  obtain ⟨b, hb⟩ := (A.val.finite_toSet.image height).bddBelow
  obtain ⟨x, hx, he⟩ := mem_iInter.mp ha b
  exact (not_lt_of_ge (hb ⟨x, hx, rfl⟩)) he

/-! ### Transferring the profiles -/

private instance : T0Space X := t0Space_of_tdSpace

private theorem not_d : ¬DSpace X := by
  intro h
  have hd : DirectedOn SpecLE (univ : Set X) := fun A _ B _ ↦
    ⟨join (A, B), trivial, upward Finset.subset_union_left, upward Finset.subset_union_right⟩
  obtain ⟨A, hA, _⟩ := DSpace.exists_lub_and_mem_closure _ univ_nonempty hd
  obtain ⟨b, hb⟩ := (A.val.finite_toSet.image height).bddBelow
  obtain ⟨x, _, he⟩ := fresh_basic (sub_one_lt b) ∅ ∅
  obtain ⟨y, hy, ht⟩ := specLE_iff_forall_isOpen.mp (hA.1 (one x) trivial) _
    (open_hit (open_ray b)) ⟨x, Finset.mem_singleton_self _, he.trans_lt (sub_one_lt _)⟩
  exact (not_lt_of_ge (hb ⟨y, hy, rfl⟩)) ht

private structure Obstructions (Y : Type) [TopologicalSpace Y] : Prop where
  notLocal : ¬LocallyCompactSpace Y
  notFirst : ¬FirstCountableTopology Y
  notD : ¬DSpace Y
  notScott : ¬ScottTopologySpace Y

namespace Obstructions

variable {Y : Type} [TopologicalSpace Y] (h : Obstructions Y)

include h

private theorem notSecond : ¬SecondCountableTopology Y := fun _ ↦ h.notFirst inferInstance

private theorem add (Z : Type) [TopologicalSpace Z] : Obstructions (Y ⊕ Z) :=
  ⟨fun e ↦ h.notLocal (locallyCompactSpace_sum_iff.mp e).1,
    fun e ↦ h.notFirst (firstCountableTopology_sum_iff.mp e).1,
    fun e ↦ h.notD (dSpace_sum_iff.mp e).1,
    fun e ↦ h.notScott (scottTopologySpace_sum_iff.mp e).1⟩

private theorem closedExt : Obstructions (ClosedExtension Y) :=
  ⟨fun e ↦ h.notLocal (ClosedExtension.locallyCompactSpace_iff.mp e),
    fun e ↦ h.notFirst (ClosedExtension.firstCountableTopology_iff.mp e),
    fun e ↦ h.notD (ClosedExtension.dSpace_iff.mp e),
    fun _ ↦ h.notScott ClosedExtension.scottTopologySpace_of_closedExtension⟩

private theorem openExt : Obstructions (OpenExtension Y) :=
  ⟨fun e ↦ h.notLocal (OpenExtension.locallyCompactSpace_iff.mp e),
    fun e ↦ h.notFirst (OpenExtension.firstCountableTopology_iff.mp e),
    fun e ↦ h.notD (OpenExtension.dSpace_iff.mp e),
    fun e ↦ h.notScott (OpenExtension.scottTopologySpace_iff.mp e)⟩

end Obstructions

/-- The second summand rules out first countability and the Scott topology. -/
private abbrev Y := X ⊕ AlmostDisjointNoetherianNat

private theorem obsY : Obstructions Y :=
  ⟨fun h ↦ by
    have := (locallyCompactSpace_sum_iff.mp h).1
    exact not_weak inferInstance,
   fun e ↦ AlmostDisjointNoetherianNat.not_firstCountableTopology
     (firstCountableTopology_sum_iff.mp e).2,
   fun e ↦ not_d (dSpace_sum_iff.mp e).1,
   fun e ↦ AlmostDisjointNoetherianNat.not_scottTopologySpace
     (scottTopologySpace_sum_iff.mp e).2⟩

private theorem not_compactY : ¬CompactSpace Y := fun _ ↦ by
  have : CompactSpace X :=
    (IsClosedEmbedding.inl (Y := AlmostDisjointNoetherianNat)).compactSpace
  exact not_weak inferInstance

private theorem not_baireY : ¬BaireSpace Y := fun _ ↦
  not_baire (IsOpenEmbedding.inl (Y := AlmostDisjointNoetherianNat)).baireSpace

/-- Adding the Scott chain with a limit destroys the Tᴅ property. -/
private abbrev Z := Y ⊕ NatTopScottSpace

private theorem obsZ : Obstructions Z := obsY.add _

private theorem not_tdZ : ¬TDSpace Z := fun e ↦
  NatTopScottSpace.not_tdSpace (tdSpace_sum_iff.mp e).2

private theorem not_compactZ : ¬CompactSpace Z := fun _ ↦
  not_compactY (IsClosedEmbedding.inl (Y := NatTopScottSpace)).compactSpace

private theorem not_baireZ : ¬BaireSpace Z := fun _ ↦
  not_baireY (IsOpenEmbedding.inl (Y := NatTopScottSpace)).baireSpace

public section

/-- TBE-OP-11103. A coherent core-compact space with no compact neighborhood of a singleton. -/
theorem op11103 : Curated100Frontier11103 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-6086. The non-Tᴅ, noncompact, non-Baire profile. -/
theorem op6086 : DomainProfile00000000000100010001000 :=
  ⟨Z, inferInstance, inferInstance,
    not_tdZ,
    inferInstance, not_compactZ,
    obsZ.notLocal, inferInstance, inferInstance, obsZ.notFirst,
    not_baireZ,
    obsZ.notD, obsZ.notScott, obsZ.notSecond⟩

/-- TBE-OP-6087. The non-Tᴅ, noncompact, Baire profile. -/
theorem op6087 : DomainProfile00000000000100010001001 :=
  ⟨ClosedExtension Z, inferInstance, inferInstance,
    fun e ↦ not_tdZ (ClosedExtension.tdSpace_iff.mp e),
    inferInstance, fun e ↦ not_compactZ (ClosedExtension.compactSpace_iff.mp e),
    obsZ.closedExt.notLocal, inferInstance, inferInstance, obsZ.closedExt.notFirst,
    inferInstance,
    obsZ.closedExt.notD, obsZ.closedExt.notScott, obsZ.closedExt.notSecond⟩

/-- TBE-OP-6090. The non-Tᴅ, compact, non-Baire profile. -/
theorem op6090 : DomainProfile00000000000110010001000 :=
  ⟨OpenExtension Z, inferInstance, inferInstance,
    fun e ↦ not_tdZ (OpenExtension.tdSpace_iff.mp e),
    inferInstance, inferInstance,
    obsZ.openExt.notLocal, inferInstance, inferInstance, obsZ.openExt.notFirst,
    fun e ↦ not_baireZ (OpenExtension.baireSpace_iff.mp e),
    obsZ.openExt.notD, obsZ.openExt.notScott, obsZ.openExt.notSecond⟩

/-- TBE-OP-6091. The non-Tᴅ, compact, Baire profile. -/
theorem op6091 : DomainProfile00000000000110010001001 :=
  ⟨OpenExtension (ClosedExtension Z), inferInstance, inferInstance,
    fun e ↦ not_tdZ (ClosedExtension.tdSpace_iff.mp (OpenExtension.tdSpace_iff.mp e)),
    inferInstance, inferInstance,
    obsZ.closedExt.openExt.notLocal, inferInstance, inferInstance, obsZ.closedExt.openExt.notFirst,
    OpenExtension.baireSpace_iff.mpr inferInstance,
    obsZ.closedExt.openExt.notD, obsZ.closedExt.openExt.notScott, obsZ.closedExt.openExt.notSecond⟩

/-- TBE-OP-6136. The Tᴅ, noncompact, non-Baire profile. -/
theorem op6136 : DomainProfile10000000000100010001000 :=
  ⟨Y, inferInstance, inferInstance,
    inferInstance,
    inferInstance, not_compactY,
    obsY.notLocal, inferInstance, inferInstance, obsY.notFirst,
    not_baireY,
    obsY.notD, obsY.notScott, obsY.notSecond⟩

/-- TBE-OP-6137. The Tᴅ, noncompact, Baire profile. -/
theorem op6137 : DomainProfile10000000000100010001001 :=
  ⟨ClosedExtension Y, inferInstance, inferInstance,
    inferInstance,
    inferInstance, fun e ↦ not_compactY (ClosedExtension.compactSpace_iff.mp e),
    obsY.closedExt.notLocal, inferInstance, inferInstance, obsY.closedExt.notFirst,
    inferInstance,
    obsY.closedExt.notD, obsY.closedExt.notScott, obsY.closedExt.notSecond⟩

/-- TBE-OP-6150. The Tᴅ, compact, non-Baire profile. -/
theorem op6150 : DomainProfile10000000000110010001000 :=
  ⟨OpenExtension Y, inferInstance, inferInstance,
    inferInstance,
    inferInstance, inferInstance,
    obsY.openExt.notLocal, inferInstance, inferInstance, obsY.openExt.notFirst,
    fun e ↦ not_baireY (OpenExtension.baireSpace_iff.mp e),
    obsY.openExt.notD, obsY.openExt.notScott, obsY.openExt.notSecond⟩

/-- TBE-OP-6151. The Tᴅ, compact, Baire profile. -/
theorem op6151 : DomainProfile10000000000110010001001 :=
  ⟨OpenExtension (ClosedExtension Y), inferInstance, inferInstance,
    inferInstance,
    inferInstance, inferInstance,
    obsY.closedExt.openExt.notLocal, inferInstance, inferInstance, obsY.closedExt.openExt.notFirst,
    OpenExtension.baireSpace_iff.mpr inferInstance,
    obsY.closedExt.openExt.notD, obsY.closedExt.openExt.notScott, obsY.closedExt.openExt.notSecond⟩

end

end

end TopologyByExample.OpenProblems.Solutions.Adaptive

end _Consolidated_001

-- Source: ArithmeticBihomogeneity.lean
section _Consolidated_002

/-!
# Bihomogeneity of the Golomb and Kirch spaces

A homeomorphism interchanging two points sends the first to the second. Thus the existing
obstructions to homogeneity in these two spaces also rule out bihomogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ArithmeticBihomogeneity

/-- TBE-OP-5614. The Golomb space is not bihomogeneous. -/
public theorem golomb : ¬ FrontierMined.PartialMatchGolombSpaceHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace GolombSpace := h
  exact GolombSpace.not_homogeneous PolishSpaces.bihomogeneous_homogeneous

/-- TBE-OP-5647. The Kirch space is not bihomogeneous. -/
public theorem kirch : ¬ FrontierMined.PartialMatchKirchSpaceHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace KirchSpace := h
  exact KirchSpace.not_homogeneous PolishSpaces.bihomogeneous_homogeneous

end TopologyByExample.OpenProblems.Solutions.ArithmeticBihomogeneity

end _Consolidated_002

-- Source: AverageTransfer.lean
section _Consolidated_003

/-!
# Trading an extension operator for a linear homeomorphism

Let Z be a subspace of W with complement L. Assume a pointwise continuous
linear extension operator exists, and continuous functions on W vanishing on
Z correspond to continuous functions on L vanishing at infinity. One scalar
then turns this correspondence into a linear homeomorphism between the
function spaces on Z ⊕ L⁺ and W ⊕ {⋆}, where L⁺ is the one-point compactification.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology OnePoint
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AverageTransfer

variable {Z W L : Type} [TopologicalSpace Z] [TopologicalSpace W] [TopologicalSpace L]

/-- Information used about the extension and the remainder. -/
public structure Data (Z W L : Type) [TopologicalSpace Z] [TopologicalSpace W]
    [TopologicalSpace L] where
  /-- Inclusion of the original space. -/
  old : Z → W
  /-- Parametrization of the added points. -/
  extra : L → W
  /-- A linear rule extending functions from the original space. -/
  extFn : (Z → ℝ) → W → ℝ
  old_cont : Continuous old
  extra_cont : Continuous extra
  cover : ∀ w, (∃ z, w = old z) ∨ (∃ x, w = extra x)
  extend : ∀ f, Continuous f → Continuous (extFn f)
  agree : ∀ f z, extFn f (old z) = f z
  add : ∀ f g w, extFn (fun z ↦ f z + g z) w = extFn f w + extFn g w
  mul : ∀ (c : ℝ) f w, extFn (fun z ↦ c * f z) w = c * extFn f w
  eval : ∀ w, Continuous (fun f : Z → ℝ ↦ extFn f w)
  bound : ∀ f M, (∀ z, |f z| ≤ M) → ∀ w, |extFn f w| ≤ M
  vanish : ∀ h : W → ℝ, Continuous h → (∀ z, h (old z) = 0) →
    Tendsto (h ∘ extra) (coclosedCompact L) (𝓝 0)
  lift : ∀ h : L → ℝ, Continuous h → Tendsto h (coclosedCompact L) (𝓝 0) →
    ∃ g : W → ℝ, Continuous g ∧ (∀ z, g (old z) = 0) ∧ ∀ x, g (extra x) = h x

namespace Data

variable (d : Data Z W L)

private abbrev X (Z L : Type) := Z ⊕ OnePoint L
private abbrev Y (W : Type) := W ⊕ Unit

private def rest (f : CpSpace (X Z L)) : Z → ℝ := fun z ↦ f.val (.inl z)

private def base (f : CpSpace (X Z L)) : ℝ := f.val (.inr ∞)

private def diff (f : CpSpace (X Z L)) : L → ℝ := fun x ↦ f.val (.inr x) - base f

private theorem diff_spec (f : CpSpace (X Z L)) :
    Continuous (diff f) ∧ Tendsto (diff f) (coclosedCompact L) (𝓝 0) := by
  have h := (OnePoint.continuous_iff _).mp (f.property.comp continuous_inr)
  exact ⟨h.right.sub continuous_const, sub_self (base f) ▸
    (show Tendsto (diff f) _ (𝓝 (base f - base f)) from h.left.sub tendsto_const_nhds)⟩

private def corr (f : CpSpace (X Z L)) : W → ℝ :=
  (d.lift _ (diff_spec f).left (diff_spec f).right).choose

private theorem corr_spec (f : CpSpace (X Z L)) :
    Continuous (d.corr f) ∧ (∀ z, d.corr f (d.old z) = 0) ∧
      ∀ x, d.corr f (d.extra x) = diff f x :=
  (d.lift _ (diff_spec f).left (diff_spec f).right).choose_spec

private def forward (f : CpSpace (X Z L)) : CpSpace (Y W) :=
  ⟨Sum.elim (fun w ↦ d.extFn (rest f) w + d.corr f w) (fun _ ↦ base f),
    continuous_sum_dom.mpr ⟨(d.extend _ (f.property.comp continuous_inl)).add
      (d.corr_spec f).left, continuous_const⟩⟩

private theorem on_old (f : CpSpace (X Z L)) (z : Z) :
    (d.forward f).val (.inl (d.old z)) = f.val (.inl z) := by
  change d.extFn (rest f) (d.old z) + d.corr f (d.old z) = _
  rw [d.agree, (d.corr_spec f).right.left, add_zero]
  rfl

private theorem on_extra (f : CpSpace (X Z L)) (x : L) :
    (d.forward f).val (.inl (d.extra x)) =
      d.extFn (rest f) (d.extra x) + (f.val (.inr x) - base f) := by
  change d.extFn (rest f) (d.extra x) + d.corr f (d.extra x) = _
  rw [(d.corr_spec f).right.right]
  rfl

private def pull (g : CpSpace (Y W)) (z : Z) := g.val (.inl (d.old z))

private def errorFn (g : CpSpace (Y W)) (w : W) :=
  g.val (.inl w) - d.extFn (d.pull g) w

private def fill (g : CpSpace (Y W)) (p : OnePoint L) :=
  p.elim (g.val (.inr ())) fun x ↦ d.errorFn g (d.extra x) + g.val (.inr ())

private theorem continuous_fill (g : CpSpace (Y W)) : Continuous (d.fill g) := by
  have hc : Continuous (d.errorFn g) := (g.property.comp continuous_inl).sub
    (d.extend _ (g.property.comp (continuous_inl.comp d.old_cont)))
  have hv := d.vanish _ hc fun z ↦ by rw [errorFn, d.agree, pull, sub_self]
  apply (OnePoint.continuous_iff _).mpr
  refine ⟨?_, (hc.comp d.extra_cont).add continuous_const⟩
  have hh := hv.add (tendsto_const_nhds (x := g.val (.inr ())))
  rw [zero_add] at hh
  exact hh

private def back (g : CpSpace (Y W)) : CpSpace (X Z L) :=
  ⟨Sum.elim (d.pull g) (d.fill g), continuous_sum_dom.mpr
    ⟨g.property.comp (continuous_inl.comp d.old_cont), d.continuous_fill g⟩⟩

private theorem left (f : CpSpace (X Z L)) : d.back (d.forward f) = f := by
  apply Subtype.ext
  funext p
  rcases p with z | a
  · exact d.on_old f z
  induction a using OnePoint.rec with
  | infty => rfl
  | coe x =>
    have h : d.pull (d.forward f) = rest f := funext (d.on_old f)
    change (d.forward f).val (.inl (d.extra x)) -
      d.extFn (d.pull (d.forward f)) (d.extra x) + base f = _
    rw [d.on_extra, h]
    ring

private theorem right (g : CpSpace (Y W)) : d.forward (d.back g) = g := by
  apply Subtype.ext
  funext p
  rcases p with w | ⟨⟩
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · rw [d.on_old]
      rfl
    rw [d.on_extra]
    change d.extFn (d.pull g) (d.extra x) +
      (g.val (.inl (d.extra x)) - d.extFn (d.pull g) (d.extra x) +
        g.val (.inr ()) - g.val (.inr ())) = _
    ring
  · rfl

private theorem ev {A : Type} [TopologicalSpace A] (a : A) :
    Continuous (fun f : CpSpace A ↦ f.val a) :=
  (continuous_apply a).comp (show Continuous (fun f : CpSpace A ↦ f.val)
    from continuous_subtypeVal)

private theorem fwd_cont : Continuous d.forward := by
  suffices h : Continuous (fun f ↦ (d.forward f).val) from h.subtype_mk _
  apply continuous_pi
  rintro (w | ⟨⟩)
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · simp only [d.on_old]
      exact ev (A := X Z L) _
    simp only [d.on_extra]
    exact ((d.eval _).comp (show Continuous (rest (Z := Z) (L := L)) from
      continuous_pi fun z ↦ ev (A := X Z L) (.inl z))).add
        ((ev (A := X Z L) _).sub (ev (A := X Z L) _))
  · exact ev (A := X Z L) (.inr ∞)

private theorem back_cont : Continuous d.back := by
  suffices h : Continuous (fun g ↦ (d.back g).val) from h.subtype_mk _
  apply continuous_pi
  rintro (z | p)
  · exact ev (A := Y W) (.inl (d.old z))
  induction p using OnePoint.rec with
  | infty => exact ev (A := Y W) (.inr ())
  | coe x =>
    have hc : Continuous d.pull := continuous_pi fun z ↦ ev (A := Y W) (.inl (d.old z))
    exact ((ev (A := Y W) (.inl (d.extra x))).sub ((d.eval (d.extra x)).comp hc)).add
      (ev (A := Y W) (.inr ()))

private def homeo : CpSpace (X Z L) ≃ₜ CpSpace (Y W) where
  toFun := d.forward
  invFun := d.back
  left_inv := d.left
  right_inv := d.right
  continuous_toFun := d.fwd_cont
  continuous_invFun := d.back_cont

private theorem linear_add (f g : CpSpace (X Z L)) (y : Y W) :
    (d.forward ⟨fun t ↦ f.val t + g.val t, f.property.add g.property⟩).val y =
      (d.forward f).val y + (d.forward g).val y := by
  rcases y with w | ⟨⟩
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · erw [d.on_old, d.on_old, d.on_old]
    erw [d.on_extra, d.on_extra, d.on_extra]
    change d.extFn (fun z ↦ rest f z + rest g z) (d.extra x) +
      (f.val (.inr x) + g.val (.inr x) - (base f + base g)) = _
    rw [d.add]
    ring
  · rfl

private theorem linear_mul (c : ℝ) (f : CpSpace (X Z L)) (y : Y W) :
    (d.forward ⟨fun t ↦ c * f.val t, continuous_const.mul f.property⟩).val y =
      c * (d.forward f).val y := by
  rcases y with w | ⟨⟩
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · erw [d.on_old, d.on_old]
    erw [d.on_extra, d.on_extra]
    change d.extFn (fun z ↦ c * rest f z) (d.extra x) +
      (c * f.val (.inr x) - c * base f) = _
    rw [d.mul]
    ring
  · rfl

private theorem fwd_bound (f : CpBounded (X Z L)) : ∃ M, ∀ y, |(d.forward f.val).val y| ≤ M := by
  obtain ⟨M, h⟩ := f.property
  have hm := (abs_nonneg _).trans (h (.inr ∞))
  refine ⟨M + (M + M), ?_⟩
  rintro (w | ⟨⟩)
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · rw [d.on_old]
      exact (h _).trans (le_add_of_nonneg_right (add_nonneg hm hm))
    rw [d.on_extra]
    exact (abs_add_le _ _).trans (add_le_add
      (d.bound (rest f.val) M (fun z ↦ h (.inl z)) _)
      ((abs_sub _ _).trans (add_le_add (h _) (h _))))
  · exact (h (.inr ∞)).trans (le_add_of_nonneg_right (add_nonneg hm hm))

private theorem back_bound (g : CpBounded (Y W)) : ∃ M, ∀ x, |(d.back g.val).val x| ≤ M := by
  obtain ⟨M, h⟩ := g.property
  have hm := (abs_nonneg _).trans (h (.inr ()))
  have hl : M ≤ M + M + M := le_add_of_nonneg_left (add_nonneg hm hm)
  refine ⟨M + M + M, ?_⟩
  rintro (z | p)
  · exact (h (.inl (d.old z))).trans hl
  induction p using OnePoint.rec with
  | infty => exact (h (.inr ())).trans hl
  | coe x =>
    change |g.val.val (.inl (d.extra x)) - d.extFn (d.pull g.val) (d.extra x) +
      g.val.val (.inr ())| ≤ _
    exact (abs_add_le _ _).trans (add_le_add ((abs_sub _ _).trans (add_le_add
      (h _) (d.bound (d.pull g.val) M (fun z ↦ h (.inl (d.old z))) _))) (h _))

private def bounded : CpBounded (X Z L) ≃ₜ CpBounded (Y W) where
  toFun f := ⟨d.forward f.val, d.fwd_bound f⟩
  invFun g := ⟨d.back g.val, d.back_bound g⟩
  left_inv f := Subtype.ext (d.left f.val)
  right_inv g := Subtype.ext (d.right g.val)
  continuous_toFun := (d.fwd_cont.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (d.back_cont.comp continuous_subtypeVal).subtype_mk _

include d

/-- The same example refutes both preservation assertions. -/
public theorem counterexample [T35Space Z] [T35Space W] [LocallyCompactSpace L] [T2Space L]
    [CountablyCompactSpace Z] (hw : ¬ CountablyCompactSpace W) :
    ¬ TkachukCpVol4.LEquivPreservesCountablyCompact ∧
    ¬ TkachukCpBoundedLinHomeoPreservesCountablyCompact := by
  have : T35Space (X Z L) :=
    { toCompletelyRegularSpace := completelyRegularSpace_sum_iff.mpr
        ⟨inferInstance, inferInstance⟩ }
  have : T35Space (Y W) :=
    { toCompletelyRegularSpace := completelyRegularSpace_sum_iff.mpr
        ⟨inferInstance, inferInstance⟩ }
  have hc : CountablyCompactSpace (X Z L) :=
    countablyCompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  have hn : ¬ CountablyCompactSpace (Y W) :=
    fun h ↦ hw (countablyCompactSpace_sum_iff.mp h).left
  constructor
  · intro h
    exact hn (h (X Z L) (Y W) inferInstance inferInstance hc
      ⟨d.homeo, d.linear_add, d.linear_mul⟩)
  · intro h
    exact hn (h (X Z L) (Y W) inferInstance inferInstance
      ⟨d.bounded, fun f g y _ ↦ d.linear_add f.val g.val y,
        fun c f y _ ↦ d.linear_mul c f.val y⟩ hc)

end Data

end TopologyByExample.OpenProblems.Solutions.AverageTransfer

end
end _Consolidated_003

-- Source: BiconnectedHomotopy.lean
section _Consolidated_004

/-!
# The homotopy groups of biconnected spaces

Every path component of a biconnected space contracts. All positive homotopy
groups therefore vanish at every basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BiconnectedHomotopy

open FrontierMined

/-- A biconnected space has torsion-free fundamental groups. -/
theorem op9737 : ¬Curated100Frontier9737 := by
  rintro ⟨X, _, _, hn⟩
  exact hn BiconnectedSpace.torsionFreeFundamentalGroup

/-- A biconnected space is aspherical. -/
theorem op9739 : ¬Curated100Frontier9739 := by
  rintro ⟨X, _, _, hn⟩
  exact hn BiconnectedSpace.aspherical

/-- A biconnected space has abelian fundamental groups. -/
theorem op10186 : ¬Curated100Frontier10186 := by
  rintro ⟨X, _, _, hn⟩
  exact hn BiconnectedSpace.abelianFundamentalGroup

end TopologyByExample.OpenProblems.Solutions.BiconnectedHomotopy

end
end _Consolidated_004

-- Source: BingConeSolutions.lean
section _Consolidated_005

/-!
# The cone over Bing's Example H: contractible, perfectly normal, not metacompact

Bing's Example H is perfectly normal, but neither metacompact nor countably tight. The uniform
cone over a space is contractible, and it is perfectly normal exactly when its base is. The base
sits in the cone as a closed subspace. Metacompactness passes to closed subspaces and countable
tightness to all subspaces, so the cone over Example H is contractible, hence simply connected,
and perfectly normal, but neither metacompact nor countably tight. No set-theoretic hypothesis is
used.

This answers TBE-OP-7342, 7590, 10965 and 11048 positively.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BingCone

open FrontierMined BingExampleHCone

/-- TBE-OP-7342. The cone over Bing's Example H is contractible and perfectly normal but not
metacompact. -/
theorem op7342 : Curated100Frontier7342 :=
  ⟨Space, inferInstance, contractibleSpace, perfectlyNormalSpace, not_metacompactSpace⟩

/-- TBE-OP-7590. The cone over Bing's Example H is perfectly normal and simply connected but not
metacompact. -/
theorem op7590 : Curated100Frontier7590 :=
  ⟨Space, inferInstance, perfectlyNormalSpace, simplyConnectedSpace, not_metacompactSpace⟩

/-- TBE-OP-10965. The cone over Bing's Example H is contractible and perfectly normal but not
countably tight. -/
theorem op10965 : Curated100Frontier10965 :=
  ⟨Space, inferInstance, contractibleSpace, perfectlyNormalSpace, not_countablyTightSpace⟩

/-- TBE-OP-11048. The cone over Bing's Example H is perfectly normal and simply connected but not
countably tight. -/
theorem op11048 : Curated100Frontier11048 :=
  ⟨Space, inferInstance, perfectlyNormalSpace, simplyConnectedSpace, not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.BingCone

end
end _Consolidated_005

-- Source: BlockFan.lean
section _Consolidated_006

/-!
# Rigid spaces with two different cofinalities at the apex

Index a family of blocks by the grid ℕ × ω₁. To distinguish them, well-order
the grid and take a reversed initial segment ending at each index, with the
upper-set topology in the reversed order. Alongside these blocks put a chain
of apex points. Every open meeting the chain must contain all blocks in some
final rectangle of the grid. The apex points are recognized by the absence
of a least neighborhood. Rigidity of the blocks follows from the corresponding
result for `UpperSetSigma` by reversing the specialization order.

No well-ordered family of block points can converge to an apex. It would need
a countable cofinal subset by the first coordinate, while any countable
family is bounded in the second coordinate. With just one apex the space is
scattered. Taking ℕ for the apex chain gives a directed set with no upper bound.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.BlockFan

open FrontierMined

private structure Index where
  row : ℕ
  col : OmegaOne

open scoped Classical in
private noncomputable instance : LinearOrder Index := linearOrderOfSTO WellOrderingRel

private instance : WellFoundedLT Index :=
  ⟨(IsWellOrder.wf (α := Index) (r := WellOrderingRel)).apply⟩

private abbrev Block := UpperSetSigma Index

private inductive Fan (A : Type)
  | tip (a : A)
  | node (q : Block)

open Fan

variable {A : Type} [LinearOrder A]

private instance : TopologicalSpace (Fan A) where
  IsOpen U :=
    (∀ {i : Index} {b d : Iic i}, node ⟨i, b⟩ ∈ U → d ≤ b → node ⟨i, d⟩ ∈ U) ∧
    (∀ {a b}, tip a ∈ U → a ≤ b → tip b ∈ U) ∧
    ∀ a, tip a ∈ U → ∃ (m : ℕ) (α : OmegaOne),
      ∀ q : Block, m ≤ q.idx.row → α ≤ q.idx.col → node q ∈ U
  isOpen_univ := ⟨fun _ _ ↦ trivial, fun _ _ ↦ trivial, fun _ _ ↦ ⟨0, ⊥, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hs ht :=
    ⟨fun h l ↦ ⟨hs.1 h.1 l, ht.1 h.2 l⟩, fun h l ↦ ⟨hs.2.1 h.1 l, ht.2.1 h.2 l⟩, by
      intro a ha
      obtain ⟨m, α, hm⟩ := hs.2.2 a ha.1
      obtain ⟨n, β, hn⟩ := ht.2.2 a ha.2
      exact ⟨max m n, max α β, fun q h k ↦
        ⟨hm q (max_le_iff.mp h).1 (max_le_iff.mp k).1,
          hn q (max_le_iff.mp h).2 (max_le_iff.mp k).2⟩⟩⟩
  isOpen_sUnion _ h :=
    ⟨fun ⟨U, hu, hx⟩ l ↦ ⟨U, hu, (h U hu).1 hx l⟩,
      fun ⟨U, hu, hx⟩ l ↦ ⟨U, hu, (h U hu).2.1 hx l⟩, by
        rintro a ⟨U, hu, hx⟩
        obtain ⟨m, α, hm⟩ := (h U hu).2.2 a hx
        exact ⟨m, α, fun q l k ↦ ⟨U, hu, hm q l k⟩⟩⟩

private def corner (m : ℕ) (α : OmegaOne) : Block :=
  let i : Index := ⟨m, α⟩
  ⟨i, i, self_mem_Iic⟩

private def cone (p : Block) : Set (Fan A) :=
  {x | ∃ q, x = node q ∧ q.idx = p.idx ∧ q.el.val ≤ p.el.val}

private theorem cone_open (p : Block) : IsOpen (cone (A := A) p) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro i b d ⟨q, e, hi, hl⟩ h
    cases e
    exact ⟨⟨i, d⟩, rfl, hi, le_trans h hl⟩
  · rintro _ _ ⟨_, e, _⟩
    cases e
  · rintro _ ⟨_, e, _⟩
    cases e

omit [LinearOrder A] in
private theorem cone_self (p : Block) : node p ∈ cone (A := A) p := ⟨p, rfl, rfl, le_rfl⟩

private theorem cone_min {p : Block} {y : Fan A} (h : y ∈ cone p) : SpecLE (node p) y := by
  rcases h with ⟨q, rfl, hq, hl⟩
  apply specLE_iff_forall_isOpen.mpr
  intro U hu hx
  cases p with | mk i b =>
    cases q with | mk j d =>
      dsimp only at hq
      subst j
      exact hu.1 hx hl

private def window (P : Index → Prop) : Set (Fan A) :=
  {x | ∀ q, x = node q → P q.idx}

private theorem window_open {P : Index → Prop} (m : ℕ) (α : OmegaOne)
    (h : ∀ i, m ≤ i.row → α ≤ i.col → P i) : IsOpen (window (A := A) P) := by
  refine ⟨?_, fun _ _ _ e ↦ (by cases e), fun _ _ ↦ ⟨m, α, ?_⟩⟩
  · rintro i b d hx _ q e
    cases e
    exact hx ⟨i, b⟩ rfl
  · rintro q l k _ e
    cases e
    exact h _ l k

omit [LinearOrder A] in
private theorem tip_window (a : A) (P : Index → Prop) : tip a ∈ window P :=
  fun _ e ↦ by cases e

private theorem tip_node (a : A) (p : Block) : ¬SpecLE (tip a) (node p) := by
  intro h
  have ho := window_open (A := A) (P := fun i ↦ p.idx.row + 1 ≤ i.row) (p.idx.row + 1) ⊥
    (fun _ h _ ↦ h)
  exact (Nat.lt_succ_self _).not_ge
    (specLE_iff_forall_isOpen.mp h _ ho (tip_window _ _) p rfl)

private theorem tip_spec {a b : A} : SpecLE (tip a) (tip b) ↔ a ≤ b := by
  constructor
  · intro h
    let U : Set (Fan A) := {x | ∀ c, x = tip c → a ≤ c}
    have ho : IsOpen U := by
      refine ⟨fun _ _ _ e ↦ (by cases e), ?_, fun _ _ ↦ ⟨0, ⊥, fun _ _ _ _ e ↦ by cases e⟩⟩
      rintro c d hc hcd _ e
      cases e
      exact le_trans (hc c rfl) hcd
    exact specLE_iff_forall_isOpen.mp h U ho (fun _ e ↦ (tip.inj e) ▸ le_rfl) b rfl
  · exact fun hab ↦ specLE_iff_forall_isOpen.mpr fun _ ho hx ↦ ho.2.1 hx hab

private theorem spec_map (e : Fan A ≃ₜ Fan A) {x y} : SpecLE (e x) (e y) ↔ SpecLE x y := by
  rw [specLE_iff_specializes, specLE_iff_specializes]
  exact ⟨fun h ↦ by simpa using h.map e.symm.continuous, fun h ↦ h.map e.continuous⟩

private theorem map_tip (e : Fan A ≃ₜ Fan A) (a : A) : ∃ b, e (tip a) = tip b := by
  cases h : e (tip a) with
  | tip b => exact ⟨b, rfl⟩
  | node p =>
    have ho := (cone_open p).preimage e.continuous
    have hx : tip a ∈ e ⁻¹' cone p := by rw [mem_preimage, h]; exact cone_self p
    obtain ⟨m, α, hm⟩ := ho.2.2 _ hx
    have he := cone_min (hm (corner m α) (le_refl m) (le_refl α))
    rw [← h] at he
    exact (tip_node a _ ((spec_map e).mp he)).elim

private theorem map_node (e : Fan A ≃ₜ Fan A) (p : Block) : ∃ q, e (node p) = node q := by
  cases h : e (node p) with
  | node q => exact ⟨q, rfl⟩
  | tip a =>
    obtain ⟨b, hb⟩ := map_tip e.symm a
    rw [← h, Homeomorph.symm_apply_apply] at hb
    cases hb

private theorem fixed_node (e : Fan A ≃ₜ Fan A) (x : Block) : e (node x) = node x := by
  choose g hg using map_node e
  choose r hr using map_node e.symm
  have cont : ∀ (k : Fan A ≃ₜ Fan A) (p : Block → Block),
      (∀ z, k (node z) = node (p z)) → Continuous p := by
    intro k p hk
    refine continuous_def.mpr fun S hs ↦ ?_
    intro i b d hb hbd
    apply (UpperSetSigma.mem_open_iff_le _ _).mpr _ S hs hb
    have ht := (spec_map k).mpr (cone_min (A := A) (p := ⟨i, d⟩)
      (y := node ⟨i, b⟩) ⟨_, rfl, rfl, hbd⟩)
    rw [hk, hk] at ht
    obtain ⟨q, hq, hi, hl⟩ := specLE_iff_forall_isOpen.mp ht _ (cone_open _) (cone_self _)
    cases hq
    exact ⟨hi.symm, hl⟩
  let iso : Block ≃ₜ Block := {
    toFun := g
    invFun := r
    left_inv := fun z ↦ node.inj (show (node (r (g z)) : Fan A) = node z by
      rw [← hr, ← hg, Homeomorph.symm_apply_apply])
    right_inv := fun z ↦ node.inj (show (node (g (r z)) : Fan A) = node z by
      rw [← hg, ← hr, Homeomorph.apply_symm_apply])
    continuous_toFun := cont e g hg
    continuous_invFun := cont e.symm r hr }
  exact (hg x).trans (congrArg node (UpperSetSigma.homeo_eq_id iso x))

private theorem tip_le [WellFoundedLT A] (e : Fan A ≃ₜ Fan A) (a : A) :
    SpecLE (tip a) (e (tip a)) := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    obtain ⟨b, hb⟩ := map_tip e a
    rw [hb, tip_spec]
    by_contra! hlt
    have hle := ih b hlt
    conv_lhs at hle => rw [← hb]
    exact hlt.not_ge (tip_spec.mp ((spec_map e).mp hle))

private instance [WellFoundedLT A] : RigidSpace (Fan A) where
  out e := by
    ext x
    cases x with
    | node p => exact fixed_node e p
    | tip a =>
      obtain ⟨b, hb⟩ := map_tip e a
      have hl := tip_le e a
      have hr := tip_le e.symm b
      rw [hb] at hl
      rw [← hb, Homeomorph.symm_apply_apply, hb] at hr
      exact hb.trans (congrArg tip (le_antisymm (tip_spec.mp hr) (tip_spec.mp hl)))

private instance : ScatteredSpace (Fan Unit) where
  eq_empty_of_preperfect S h := by
    by_contra hn
    by_cases hn' : ∃ p, node p ∈ S
    · obtain ⟨p, hp⟩ := hn'
      let T := {i : Index | ∃ z, node z ∈ S ∧ z.idx = p.idx ∧ z.el.val = i}
      have ht : T.Nonempty := ⟨_, p, hp, rfl, rfl⟩
      obtain ⟨z, hz, he, hv⟩ := wellFounded_lt.min_mem T ht
      obtain ⟨_, ⟨⟨q, rfl, hq, hl⟩, hqs⟩, ne⟩ :=
        accPt_iff_nhds.mp (h _ hz) _ ((cone_open z).mem_nhds (cone_self z))
      have hi : q.el.val ∈ T := ⟨q, hqs, hq.trans he, rfl⟩
      refine ne (congrArg node (UpperSetSigma.ext hq (le_antisymm hl ?_)))
      rw [hv]
      exact le_of_not_gt (wellFounded_lt.not_lt_min _ hi)
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hn
    obtain ⟨y, ⟨_, hy⟩, ne⟩ := accPt_iff_nhds.mp (h _ hx) _ univ_mem
    cases x with
    | node p => exact hn' ⟨p, hx⟩
    | tip a =>
      cases y with
      | node p => exact hn' ⟨p, hy⟩
      | tip b => exact ne (congrArg tip (Subsingleton.elim b a))

private theorem not_d : ¬DSpace (Fan ℕ) := by
  intro h
  let u := fun n : ℕ ↦ tip n
  have hd : DirectedOn SpecLE (range u) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨u (max m n), mem_range_self _, tip_spec.mpr (le_max_left m n),
      tip_spec.mpr (le_max_right m n)⟩
  obtain ⟨x, hx, -⟩ := h.exists_lub_and_mem_closure _ (range_nonempty u) hd
  have hu (n : ℕ) := hx.1 _ (mem_range_self n)
  cases x with
  | tip n => exact (Nat.lt_succ_self n).not_ge (tip_spec.mp (hu (n+1)))
  | node p => exact tip_node 0 p (hu 0)

private theorem not_well : ¬WellFilteredSpace (Fan ℕ) :=
  haveI : T0Space (Fan ℕ) := rigid_t0Space
  fun _ ↦ not_d dSpace_of_wellFilteredSpace

private theorem not_sober : ¬SoberSpace (Fan ℕ) :=
  fun _ ↦ not_well wellFilteredSpace_of_soberSpace

private theorem tip_closure (a : A) : tip a ∈ closure (range node) := by
  rw [mem_closure_iff]
  intro U hu hx
  obtain ⟨m, α, hm⟩ := hu.2.2 a hx
  exact ⟨_, hm (corner m α) (le_refl m) (le_refl α), mem_range_self _⟩

private noncomputable def column : Fan A → OmegaOne
  | tip _ => ⊥
  | node q => q.idx.col

private theorem col_open (β : OmegaOne) :
    IsOpen (window (A := A) (fun i ↦ β < i.col)) :=
  window_open 0 (Order.succ β) fun _ _ h ↦ (Order.lt_succ β).trans_le h

private theorem row_open (m : ℕ) :
    IsOpen (window (A := A) (fun i ↦ m ≤ i.row)) :=
  window_open m ⊥ fun _ h _ ↦ h

variable [Nonempty A]

private theorem not_tight : ¬CountablyTightSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨S, hs, hc, ha⟩ := h.out _ _ (tip_closure a)
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image column)
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp ha _ (col_open β) (tip_window _ _)
  obtain ⟨q, rfl⟩ := hs hx'
  exact (hx q rfl).not_ge (hb (mem_image_of_mem column hx'))

private theorem not_seq : ¬SequentialSpace (Fan A) :=
  fun _ ↦ not_tight (A := A) CompactHausdorff.sequential_countablyTight

private theorem not_frechet : ¬FrechetUrysohnSpace (Fan A) := fun _ ↦ not_seq (A := A) inferInstance

private theorem not_first : ¬FirstCountableTopology (Fan A) :=
  fun _ ↦ not_seq (A := A) inferInstance

private theorem not_radial : ¬RadialSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨S, hne, lo, wf, hs, ht⟩ := h.out _ _ (tip_closure a)
  have stages (m : ℕ) : ∃ b : S, ∀ t ≥ b, t.val ∈ window (fun i ↦ m ≤ i.row) :=
    eventually_atTop.mp (ht.eventually ((row_open m).mem_nhds (tip_window _ _)))
  choose b hb using stages
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    (countable_range fun m ↦ column (b m).val)
  obtain ⟨s, hsc⟩ := eventually_atTop.mp
    (ht.eventually ((col_open β).mem_nhds (tip_window _ _)))
  obtain ⟨q, hq⟩ := hs s.property
  let m := q.idx.row + 1
  have hlt : s < b m := lt_of_not_ge fun hge ↦
    (Nat.lt_succ_self _).not_ge (hb m s hge q hq.symm)
  obtain ⟨r, hr⟩ := hs (b m).property
  have hle : column (b m).val ≤ β := hβ (mem_range_self m)
  rw [← hr] at hle
  exact (hsc (b m) hlt.le r hr.symm).not_ge hle

private theorem not_p : ¬PSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  have ho := h.isOpen_of_isGδ _ (IsGδ.iInter_of_isOpen row_open)
  obtain ⟨_, hx, ⟨q, rfl⟩⟩ := mem_closure_iff.mp (tip_closure a) _ ho
    (mem_iInter.mpr fun _ ↦ tip_window _ _)
  exact (Nat.lt_succ_self _).not_ge (mem_iInter.mp hx (q.idx.row + 1) q rfl)

private theorem not_alex : ¬AlexandrovDiscrete (Fan A) := by
  intro h
  apply not_p (A := A)
  refine ⟨fun _ hg ↦ ?_⟩
  obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
  exact isOpen_iInter hu

private theorem not_weak : ¬WeaklyLocallyCompactSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds (tip a)
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hk
  obtain ⟨m, α, hm⟩ := ho.2.2 a hx
  let V (n : ℕ) : Set (Fan A) := window (fun i ↦ i.row < n ∨ α < i.col)
  have hv (n) : IsOpen (V n) := window_open 0 (Order.succ α) fun _ _ h ↦
    Or.inr ((Order.lt_succ α).trans_le h)
  have hmono : Monotone V := by
    intro i j hij x hx q e
    exact (hx q e).imp_left (fun l ↦ l.trans_le hij)
  have hcov : K ⊆ ⋃ n, V n := by
    intro x _
    cases x with
    | tip b => exact mem_iUnion.mpr ⟨0, tip_window b _⟩
    | node p =>
      refine mem_iUnion.mpr ⟨p.idx.row + 1, ?_⟩
      rintro q e
      cases e
      exact Or.inl (Nat.lt_succ_self _)
  obtain ⟨n, hn⟩ := hc.elim_directed_cover V hv hcov hmono.directed_le
  let q := corner (max m n) α
  exact (hn (hu (hm q (le_max_left m n) (le_refl α))) q rfl).elim
    (not_lt_of_ge (le_max_right m n)) (lt_irrefl α)

private theorem not_connected : ¬LocallyConnectedSpace (Fan A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨_, hx, ⟨q, rfl⟩⟩ := mem_closure_iff.mp (tip_closure a) _
    isOpen_connectedComponent mem_connectedComponent
  let P := fun i : Index ↦ q.idx.row + 1 ≤ i.row
  have hc : IsClopen (window (A := A) P) := by
    refine ⟨isOpen_compl_iff.mp ?_, row_open _⟩
    refine ⟨?_, ?_, ?_⟩
    · rintro i b d h _ k
      apply h
      rintro _ e
      cases e
      exact k ⟨i, d⟩ rfl
    · exact fun h ↦ (h (tip_window _ _)).elim
    · exact fun _ h ↦ (h (tip_window _ _)).elim
  exact (Nat.lt_succ_self _).not_ge (hc.connectedComponent_subset (tip_window _ _) hx q rfl)

private theorem not_path : ¬LocallyPathConnectedSpace (Fan A) :=
  fun _ ↦ not_connected (A := A) inferInstance

public section

/-- TBE-OP-8734. Rigid, scattered, not countably tight. -/
theorem op8734 : Curated100Frontier8734 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9250. Rigid, scattered, not Alexandrov. -/
theorem op9250 : Curated100Frontier9250 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_alex⟩

/-- TBE-OP-9624. Rigid, scattered, not sequential. -/
theorem op9624 : Curated100Frontier9624 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-9733. Rigid, scattered, not Fréchet–Urysohn. -/
theorem op9733 : Curated100Frontier9733 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-9921. Rigid, scattered, not first countable. -/
theorem op9921 : Curated100Frontier9921 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_first⟩

/-- TBE-OP-9999. Rigid, scattered, not radial. -/
theorem op9999 : Curated100Frontier9999 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10505. Rigid, scattered, not locally compact. -/
theorem op10505 : Curated100Frontier10505 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance,
    (fun _ ↦ not_weak (A := Unit) inferInstance)⟩

/-- TBE-OP-10609. Rigid, scattered, not weakly locally compact. -/
theorem op10609 : Curated100Frontier10609 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-10807. Rigid, scattered, not locally connected. -/
theorem op10807 : Curated100Frontier10807 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_connected⟩

/-- TBE-OP-10893. Rigid, scattered, not locally path connected. -/
theorem op10893 : Curated100Frontier10893 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_path⟩

/-- TBE-OP-11069. Rigid, scattered, not a $P$-space. -/
theorem op11069 : Curated100Frontier11069 :=
  ⟨Fan Unit, inferInstance, inferInstance, inferInstance, not_p⟩

/-- TBE-OP-8408. Rigid, not Fréchet–Urysohn, not well-filtered. -/
theorem op8408 : Curated100Frontier8408 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_frechet, not_well⟩

/-- TBE-OP-8559. Rigid, not first countable, not well-filtered. -/
theorem op8559 : Curated100Frontier8559 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_first, not_well⟩

/-- TBE-OP-8628. Rigid, not sequential, not well-filtered. -/
theorem op8628 : Curated100Frontier8628 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_seq, not_well⟩

/-- TBE-OP-8825. Rigid, not countably tight, not a $d$-space. -/
theorem op8825 : Curated100Frontier8825 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_tight, not_d⟩

/-- TBE-OP-8892. Rigid, not a $d$-space, not sequential. -/
theorem op8892 : Curated100Frontier8892 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_d, not_seq⟩

/-- TBE-OP-9133. Rigid, not countably tight, not well-filtered. -/
theorem op9133 : Curated100Frontier9133 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_tight, not_well⟩

/-- TBE-OP-9291. Rigid, not a $d$-space, not radial. -/
theorem op9291 : Curated100Frontier9291 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_d, not_radial⟩

/-- TBE-OP-9351. Rigid, not a $d$-space, not first countable. -/
theorem op9351 : Curated100Frontier9351 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_d, not_first⟩

/-- TBE-OP-9451. Rigid, not a $d$-space, not Fréchet–Urysohn. -/
theorem op9451 : Curated100Frontier9451 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_d, not_frechet⟩

/-- TBE-OP-9459. Rigid, not radial, not well-filtered. -/
theorem op9459 : Curated100Frontier9459 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_radial, not_well⟩

/-- TBE-OP-9668. Rigid, not radial, not sober. -/
theorem op9668 : Curated100Frontier9668 :=
  ⟨Fan ℕ, inferInstance, inferInstance, not_radial, not_sober⟩

end

end TopologyByExample.OpenProblems.Solutions.BlockFan

end _Consolidated_006

-- Source: BoxAndShiftImplications.lean
section _Consolidated_007

/-!
# Two reductions for box powers and shift orbits

Failure of normality in Lawrence’s box power rules out paracompactness.
For shift orbits in the remainder of the integers, a point lying outside all maximal orbit
closures would give an infinite ascending chain, the configuration excluded by Zelenyuk.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.BoxAndShiftImplications

/-- An orbit not contained in any maximal orbit closure generates a strictly increasing chain. -/
public theorem ascending_of_no_maximal :
    BetaNatAndUltrafilters.ExistsUltrafilterOutsideMaximalShiftOrbitClosure →
    PearlTopologyProceedings1.PearlS03ShiftOrbitClosuresBetaIntAscending := by
  classical
  rintro ⟨u, h⟩
  let C (v : BetaDiscreteRemainder ℤ) := closure
    {w : BetaDiscreteRemainder ℤ | ∃ k : ℤ, w.val = v.val.map (fun z ↦ z + k)}
  let P := {v : BetaDiscreteRemainder ℤ // u ∈ C v}
  have hu : u ∈ C u := subset_closure ⟨0, by simp⟩
  have step (p : P) : ∃ q : P, C p.val ⊂ C q.val := by
    obtain ⟨v, hv⟩ := h p.val p.property
    exact ⟨⟨v, hv.le p.property⟩, hv⟩
  let chain : ℕ → P := Nat.rec ⟨u, hu⟩ (fun _ p ↦ (step p).choose)
  exact ⟨fun n ↦ (chain n).val, fun n ↦ (step (chain n)).choose_spec⟩

/-- Hausdorffness of a box power suffices to turn paracompactness into normality. -/
public theorem box_normal_of_paracompact :
    Opit1SetTheoretic.RudinBoxOmegaPlusOneOmegaOneParacompact →
    SetTheoreticFlagship.BoxOmegaPlusOneOmegaOneNormal := by
  classical
  let X := OmegaOne → OnePoint ℕ
  let t : TopologicalSpace X := generateFrom {S | ∃ U : OmegaOne → Set (OnePoint ℕ),
    (∀ i, IsOpen (U i)) ∧ S = Set.pi univ U}
  intro hp
  let : TopologicalSpace X := t
  let : ParacompactSpace X := hp
  have liftOpen (i : OmegaOne) (U : Set (OnePoint ℕ)) (hU : IsOpen U) :
      IsOpen {f : X | f i ∈ U} := by
    apply isOpen_generateFrom_of_mem
    refine ⟨fun j ↦ if j = i then U else univ, fun j ↦ ?_, ?_⟩
    · by_cases h : j = i <;> simp [h, hU]
    · ext f
      constructor
      · intro hf j _
        by_cases h : j = i <;> simp_all
      · intro hf
        simpa using hf i (mem_univ i)
  let : T2Space X := by
    constructor
    intro f g hfg
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hfg
    obtain ⟨U, V, ho, hv, hf, hg, hd⟩ := t2_separation hi
    exact ⟨_, _, liftOpen i U ho, liftOpen i V hv, hf, hg, hd.preimage (fun f : X ↦ f i)⟩
  exact inferInstanceAs (NormalSpace X)

end TopologyByExample.OpenProblems.Solutions.BoxAndShiftImplications

end _Consolidated_007

-- Source: CWCounting.lean
section _Consolidated_008


/-!
# Countability and metrizability of CW complexes

A locally compact CW complex splits as a topological sum of Polish
components. A σ-compact CW complex is a union of countably many
second-countable spaces, so all its subspaces are separable.

The lexicographic plane supplies a complementary example. It is a sum
of uncountably many lines, so a countable set misses an entire line.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CWCounting

open FrontierMined CWComplexes

variable {X : Type} [TopologicalSpace X] [h : CWComplexSpace X]

private theorem metrizable [WeaklyLocallyCompactSpace X] : MetrizableSpace X := by
  have := h.t2
  have := cw_locallyConnected (X := X)
  let f := fun x : X ↦ (x : ConnectedComponents X)
  have hf (i : ConnectedComponents X) : IsClopen {x | f x = i} := by
    obtain ⟨x,rfl⟩ := ConnectedComponents.surjective_coe i
    change IsClopen (f ⁻¹' {f x})
    rw [show f ⁻¹' {f x} = connectedComponent x from connectedComponents_preimage_singleton]
    exact isClopen_connectedComponent
  have (i : ConnectedComponents X) : IsCompletelyMetrizableSpace {x // f x = i} := by
    obtain ⟨x,rfl⟩ := ConnectedComponents.surjective_coe i
    change IsCompletelyMetrizableSpace ↥(f ⁻¹' {f x})
    rw [show f ⁻¹' {f x} = connectedComponent x from connectedComponents_preimage_singleton]
    have := CWComplexSpace.of_isClopen (isClopen_connectedComponent (x := x))
    have := isConnected_iff_connectedSpace.mp (isConnected_connectedComponent (x := x))
    have := (isClopen_connectedComponent (x := x)).isClosed.locallyCompactSpace
    exact cw_connected_locallyCompact_polish.1
  let e := (Equiv.sigmaFiberEquiv f).toHomeomorphOfContinuousOpen
    (continuous_sigma_iff.mpr (fun _ ↦ continuous_subtypeVal))
    (isOpenMap_sigma.mpr (fun i ↦ (hf i).isOpen.isOpenMap_subtypeVal))
  exact e.symm.isEmbedding.metrizableSpace

private theorem hereditary [SigmaCompactSpace X] : HereditarilySeparableSpace X := by
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  constructor
  intro S
  apply isSeparable_univ_iff.mp
  let K (n : ℕ) := (Subtype.val : S → X) ⁻¹' compactCovering X n
  have he : (univ : Set S) = ⋃ n, K n := by
    simp [K, ← preimage_iUnion, iUnion_compactCovering]
  rw [he]
  apply isSeparable_iUnion.mpr
  intro n
  have := cw_isCompact_secondCountable (isCompact_compactCovering X n)
  let g : K n → compactCovering X n := fun x ↦ ⟨x.val.val,x.property⟩
  have hc : Continuous g := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  have hi : IsEmbedding (fun x : K n ↦ (x.val.val : X)) :=
    (IsEmbedding.subtypeVal (p := (· ∈ S))).comp IsEmbedding.subtypeVal
  have hg : IsEmbedding g := IsEmbedding.of_comp hc continuous_subtypeVal hi
  have := hg.secondCountableTopology
  exact IsSeparable.of_subtype _

/-- TBE-OP-7093. First-countable CW complexes are metrizable. -/
public theorem op7093 : ¬Curated100Frontier7093 := by
  rintro ⟨Y,t,hy,hf,hn⟩
  have := cw_firstCountable_locallyCompact (X := Y)
  exact hn metrizable

/-- TBE-OP-7989. Locally compact CW complexes admit a σ-locally finite base. -/
public theorem op7989 : ¬Curated100Frontier7989 := by
  rintro ⟨Y,t,hy,⟨-,hl⟩,hn⟩
  have := metrizable (X := Y)
  exact hn sigmaLocallyFiniteBase_of_metrizableSpace

/-- TBE-OP-8084. σ-compact CW complexes are hereditarily separable. -/
public theorem op8084 : ¬Curated100Frontier8084 := by
  rintro ⟨Y,t,hy,⟨hs,-⟩,hn⟩
  exact hn hereditary

/-- TBE-OP-8162. Orderable CW complexes are metrizable. -/
public theorem op8162 : ¬Curated100Frontier8162 := by
  rintro ⟨Y,t,hy,ho,hn⟩
  have := cw_perfectlyNormal (X := Y)
  have := firstCountable_of_linearlyOrderable_perfectlyNormal ho
  have := cw_firstCountable_locallyCompact (X := Y)
  exact hn metrizable

/-- TBE-OP-9765. Failure of CDH implies separability, hence hereditary separability. -/
public theorem op9765 : ¬Curated100Frontier9765 := by
  rintro ⟨Y,t,hy,hc,hn⟩
  have : SeparableSpace Y := by
    by_contra h
    exact hc ⟨fun S _ hs hd _ _ ↦ (h ⟨S,hs,hd⟩).elim⟩
  have := cw_separable_sigmaCompact (X := Y)
  exact hn hereditary


open Prod.Lex

private abbrev Plane := ℝ ×ₗ ℝ
private instance : TopologicalSpace Plane := Preorder.topology Plane
private instance : OrderTopology Plane := ⟨rfl⟩

private def fibre (x t : ℝ) : Plane := toLex (x,t)

private theorem fibre_open (x : ℝ) : IsOpenEmbedding (fibre x) := by
  have mono : StrictMono (fibre x) := fun _ _ h ↦ toLex_lt_toLex.mpr (.inr ⟨rfl,h⟩)
  have between (a b : ℝ) : Icc (fibre x a) (fibre x b) ⊆ range (fibre x) := by
    intro z hz
    obtain ⟨⟨y,t⟩,rfl⟩ := toLex.surjective z
    have h : y = x := le_antisymm (monotone_fst _ _ hz.2) (monotone_fst _ _ hz.1)
    subst y
    exact ⟨t,rfl⟩
  have hc : OrdConnected (range (fibre x)) := by
    constructor
    rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩
    exact between a b
  refine ⟨mono.isEmbedding_of_ordConnected hc,isOpen_iff_forall_mem_open.mpr ?_⟩
  rintro _ ⟨t,rfl⟩
  obtain ⟨a,ha⟩ := exists_lt t
  obtain ⟨b,hb⟩ := exists_gt t
  exact ⟨_,Ioo_subset_Icc_self.trans (between a b),isOpen_Ioo,mono ha,mono hb⟩

private theorem plane_homeo : Nonempty ((Σ _ : ℝ, ℝ) ≃ₜ Plane) := by
  let e : (Σ _ : ℝ, ℝ) ≃ Plane :=
    { toFun := fun p ↦ fibre p.1 p.2
      invFun := fun z ↦ ⟨(ofLex z).1,(ofLex z).2⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  let h := e.toHomeomorphOfContinuousOpen
    (continuous_sigma_iff.mpr fun i ↦ (fibre_open i).continuous)
    (isOpenMap_sigma.mpr fun i ↦ (fibre_open i).isOpenMap)
  exact ⟨h⟩

private instance plane_cw : CWComplexSpace Plane := by
  obtain ⟨h⟩ := plane_homeo
  exact (Homeomorph.cwComplexSpace_iff h).mp
    (sigma_cwComplexSpace fun _ ↦ CWManifolds.realLine_cwComplexSpace)

private theorem no_dispersion : ¬HasCountableDispersionSet Plane := by
  rintro ⟨S,hs,hd⟩
  obtain ⟨x,hx⟩ : ∃ x : ℝ, x ∉ (fun z : Plane ↦ (ofLex z).1) '' S := by
    by_contra! h
    exact (not_countable_iff.mpr (inferInstance : Uncountable ℝ)) (countable_univ_iff.mp
      ((hs.image (fun z ↦ (ofLex z).1)).mono fun x _ ↦ h x))
  have sub : range (fibre x) ⊆ Sᶜ := by
    rintro _ ⟨t,rfl⟩ ht
    exact hx ⟨_,ht,rfl⟩
  have ht := hd _ sub (isPreconnected_range (fibre_open x).continuous)
  exact zero_ne_one ((fibre_open x).injective (ht (mem_range_self 0) (mem_range_self 1)))

private instance : IsCompletelyMetrizableSpace Plane := by
  obtain ⟨h⟩ := plane_homeo
  exact h.symm.isClosedEmbedding.IsCompletelyMetrizableSpace

/-- TBE-OP-9541. The lexicographic plane is perfectly normal. -/
public theorem op9541 : Curated100Frontier9541 :=
  ⟨Plane,inferInstance,⟨inferInstance,inferInstance⟩,cw_perfectlyNormal,no_dispersion⟩

/-- TBE-OP-10136. The lexicographic plane admits a metric. -/
public theorem op10136 : Curated100Frontier10136 :=
  ⟨Plane,inferInstance,⟨inferInstance,inferInstance⟩,inferInstance,no_dispersion⟩

/-- TBE-OP-10428. The lexicographic plane admits a complete metric. -/
public theorem op10428 : Curated100Frontier10428 :=
  ⟨Plane,inferInstance,inferInstance,⟨inferInstance,inferInstance⟩,no_dispersion⟩

/-- TBE-OP-10639. The lexicographic plane is submetrizable. -/
public theorem op10639 : Curated100Frontier10639 :=
  ⟨Plane,inferInstance,⟨inferInstance,inferInstance⟩,cw_submetrizable,no_dispersion⟩

/-- TBE-OP-10982. The lexicographic plane is a sum of uncountably many lines. -/
public theorem op10982 : Curated100Frontier10982 :=
  ⟨Plane,inferInstance,plane_cw,⟨inferInstance,inferInstance⟩,no_dispersion⟩

private theorem dispersion_of_separable {Y : Type} [TopologicalSpace Y]
    [LinearOrder Y] [OrderTopology Y] [SeparableSpace Y] : HasCountableDispersionSet Y := by
  obtain ⟨S,hs,hd⟩ := exists_countable_dense Y
  refine ⟨S,hs,?_⟩
  intro T ht hc
  have aux (x y : Y) (hx : x ∈ T) (hy : y ∈ T) (hxy : x < y) : False := by
    have cov : T ⊆ Iio y ∪ Ioi x := by
      intro z _
      rcases lt_or_ge z y with h|h
      · exact Or.inl h
      exact Or.inr (hxy.trans_le h)
    obtain ⟨z,_,hzy,hxz⟩ := hc _ _ isOpen_Iio isOpen_Ioi cov ⟨x,hx,hxy⟩ ⟨y,hy,hxy⟩
    obtain ⟨w,hw,hws⟩ := hd.inter_open_nonempty (Ioo x y) isOpen_Ioo ⟨z,hxz,hzy⟩
    exact ht (hc.Icc_subset hx hy (Ioo_subset_Icc_self hw)) hws
  intro x hx y hy
  exact le_antisymm (not_lt.mp (aux y x hy hx)) (not_lt.mp (aux x y hx hy))

/-- TBE-OP-9766. In a linearly ordered non-CDH space a countable dense set disperses. -/
public theorem op9766 : ¬Curated100Frontier9766 := by
  rintro ⟨Y,t,⟨o,ho⟩,hc,hn⟩
  have : SeparableSpace Y := by
    by_contra h
    exact hc ⟨fun S _ hs hd _ _ ↦ (h ⟨S,hs,hd⟩).elim⟩
  exact hn dispersion_of_separable

/-- TBE-OP-9922. Every separable ordered space has a countable dispersion set. -/
public theorem op9922 : ¬Curated100Frontier9922 := by
  rintro ⟨Y,t,⟨o,ho⟩,hs,hn⟩
  exact hn dispersion_of_separable

/-- TBE-OP-10574. Every contractible ordered space has a countable dispersion set. -/
public theorem op10574 : ¬Curated100Frontier10574 := by
  rintro ⟨Y,t,hc,⟨o,ho⟩,hn⟩
  have := separableSpace_of_contractibleSpace_orderTopology (X := Y)
  exact hn dispersion_of_separable

end TopologyByExample.OpenProblems.Solutions.CWCounting

end _Consolidated_008

-- Source: CantorSpikeSweep.lean
section _Consolidated_009

/-!
# A second countable Hausdorff space that is not countably metacompact: nineteen questions

The Cantor spike space is second countable, so it is Lindelöf, hereditarily Lindelöf and
hereditarily separable, and it has a σ-locally finite base. It is totally separated, so totally
disconnected and Hausdorff, and it is semiregular. It is not regular and not countably
metacompact, hence not metacompact. With no set-theoretic hypothesis this answers positively:

* TBE-OP-11085, which asks for a semiregular, totally separated space that is not regular;
* eighteen questions that ask for a space with one of these countability properties and one of
  these separation properties that is not (countably) metacompact: TBE-OP-7718, 7873, 8067,
  8075, 8269, 8489, 8939, 8959, 9087, 9125, 9126, 9198, 9412, 9482, 9890, 9942, 9958 and 10134.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep

open FrontierMined

/-! ### Not regular -/

/-- TBE-OP-11085. The Cantor spike space is semiregular and totally separated but not
regular. -/
theorem op11085 : Curated100Frontier11085 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_regularSpace⟩

/-! ### Not countably metacompact -/

/-- TBE-OP-7718. The Cantor spike space is second countable and totally separated but not
countably metacompact. -/
theorem op7718 : Curated100Frontier7718 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-8075. The Cantor spike space is second countable and totally disconnected but not
countably metacompact. -/
theorem op8075 : Curated100Frontier8075 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-8269. The Cantor spike space is second countable and semiregular but not countably
metacompact. -/
theorem op8269 : Curated100Frontier8269 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-8959. The Cantor spike space has a σ-locally finite base and is totally disconnected
but not countably metacompact. -/
theorem op8959 : Curated100Frontier8959 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9198. The Cantor spike space has a σ-locally finite base and is totally separated
but not countably metacompact. -/
theorem op9198 : Curated100Frontier9198 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9087. The Cantor spike space is hereditarily separable and semiregular but not
countably metacompact. -/
theorem op9087 : Curated100Frontier9087 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-10134. The Cantor spike space is hereditarily separable and totally separated but
not countably metacompact. -/
theorem op10134 : Curated100Frontier10134 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9890. The Cantor spike space is hereditarily separable and totally disconnected but
not countably metacompact. -/
theorem op9890 : Curated100Frontier9890 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9958. The Cantor spike space is semiregular with a σ-locally finite base but not
countably metacompact. -/
theorem op9958 : Curated100Frontier9958 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-! ### Not metacompact -/

/-- TBE-OP-7873. The Cantor spike space is Lindelöf and totally disconnected but not
metacompact. -/
theorem op7873 : Curated100Frontier7873 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-8067. The Cantor spike space is Lindelöf and semiregular but not metacompact. -/
theorem op8067 : Curated100Frontier8067 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-8489. The Cantor spike space is Lindelöf and totally separated but not
metacompact. -/
theorem op8489 : Curated100Frontier8489 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-8939. The Cantor spike space has a σ-locally finite base and is totally disconnected
but not metacompact. -/
theorem op8939 : Curated100Frontier8939 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9125. The Cantor spike space is hereditarily Lindelöf and totally disconnected but
not metacompact. -/
theorem op9125 : Curated100Frontier9125 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9126. The Cantor spike space is hereditarily Lindelöf and totally separated but not
metacompact. -/
theorem op9126 : Curated100Frontier9126 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9412. The Cantor spike space is hereditarily Lindelöf and semiregular but not
metacompact. -/
theorem op9412 : Curated100Frontier9412 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9482. The Cantor spike space has a σ-locally finite base and is totally separated
but not metacompact. -/
theorem op9482 : Curated100Frontier9482 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9942. The Cantor spike space is semiregular with a σ-locally finite base but not
metacompact. -/
theorem op9942 : Curated100Frontier9942 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep

end
end _Consolidated_009

-- Source: CdhCofinite.lean
section _Consolidated_010

/-!
# Countable dense homogeneity in the cofinite topology

On an uncountable set with the cofinite topology the countable dense sets are
precisely the countably infinite subsets. Every bijection between two of them
extends to a permutation of the whole space, hence to a homeomorphism.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.CdhCofinite

/-- Any two countable dense subsets of an uncountable cofinite space are equivalent. -/
theorem cofinite_cdh {X : Type*} [Uncountable X] :
    CountableDenseHomogeneousSpace (CofiniteTopology X) where
  out A B hA hdA hB hdB := by
    have hx : ℵ₀ < #(CofiniteTopology X) :=
      (aleph0_lt_mk_iff.mpr (inferInstance : Uncountable X)).trans_eq
        (mk_congr CofiniteTopology.of)
    have card (S : Set (CofiniteTopology X)) (hc : S.Countable) (hd : Dense S) : #S = ℵ₀ := by
      have hi : S.Infinite := by
        intro hf
        have he : S = Set.univ := hf.isClosed.closure_eq.symm.trans hd.closure_eq
        apply hx.not_ge
        simpa only [he, mk_univ] using le_aleph0_iff_set_countable.mpr hc
      have := hc.to_subtype
      have := hi.to_subtype
      exact mk_eq_aleph0 S
    obtain ⟨e⟩ := Cardinal.eq.mp ((card A hA hdA).trans (card B hB hdB).symm)
    let i : A ↪ CofiniteTopology X := ⟨fun x ↦ e x, Subtype.val_injective.comp e.injective⟩
    obtain ⟨f, hf⟩ := extend_function_of_lt i ((card A hA hdA).trans_lt hx) ⟨Equiv.refl _⟩
    let g : CofiniteTopology X ≃ₜ CofiniteTopology X :=
      ⟨f, CofiniteTopology.continuous_of_injective f.injective,
        CofiniteTopology.continuous_of_injective f.symm.injective⟩
    refine ⟨g, Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨x, hxA, rfl⟩
      change f (⟨x, hxA⟩ : A) ∈ B
      rw [hf]
      exact (e ⟨x, hxA⟩).property
    · intro y hy
      refine ⟨_, (e.symm ⟨y, hy⟩).property, ?_⟩
      exact (hf (e.symm ⟨y, hy⟩)).trans
        (congrArg Subtype.val (e.apply_symm_apply ⟨y, hy⟩))

private abbrev R := CofiniteTopology ℝ

private theorem not_unique : ¬UniqueSequentialLimitsSpace R := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne R
  have hu := CofiniteTopology.tendsto_of_injective (Infinite.natEmbedding R).injective
  exact hxy (h.eq_of_tendsto (hu x) (hu y))

private theorem not_semiregular : ¬SemiregularSpace R := by
  intro h
  have : PreirreducibleSpace R := CofiniteTopology.preirreducibleSpace
  exact not_subsingleton_iff_nontrivial.mpr (inferInstance : Nontrivial R)
    (subsingleton_iff_indiscreteTopology.mpr
      indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace)

private abbrev Large := Set (Set ℝ)

private theorem large_card : 2 ^ 𝔠 < #Large := by
  rw [← mk_real, ← mk_set]
  exact (Cardinal.cantor _).trans_eq mk_set.symm

private instance : Uncountable Large :=
  aleph0_lt_mk_iff.mp ((aleph0_lt_continuum.trans (Cardinal.cantor _)).trans large_card)

private theorem large_bound : ¬ #(CofiniteTopology Large) ≤ 2 ^ 𝔠 :=
  (large_card.trans_eq (mk_congr CofiniteTopology.of)).not_ge

/-- TBE-OP-7158. -/
theorem op7158 : Curated100Frontier7158 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7161. -/
theorem op7161 : Curated100Frontier7161 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7246. -/
theorem op7246 : Curated100Frontier7246 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun h ↦ by
      have := h.1
      exact CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7339. -/
theorem op7339 : Curated100Frontier7339 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7362. -/
theorem op7362 : Curated100Frontier7362 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7418. -/
theorem op7418 : Curated100Frontier7418 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    not_unique⟩

/-- TBE-OP-7423. -/
theorem op7423 : Curated100Frontier7423 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    DomainTheorySeedValues.cofiniteReal_not_kcSpace⟩

/-- TBE-OP-7545. -/
theorem op7545 : Curated100Frontier7545 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7546. -/
theorem op7546 : Curated100Frontier7546 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    fun _ ↦
      DomainTheorySeedValues.cofiniteReal_not_kcSpace kcSpace_of_kcSquare⟩

/-- TBE-OP-7551. -/
theorem op7551 : Curated100Frontier7551 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦
      DomainTheorySeedValues.cofiniteReal_not_kcSpace kcSpace_of_kcSquare⟩

/-- TBE-OP-7557. -/
theorem op7557 : Curated100Frontier7557 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7559. -/
theorem op7559 : Curated100Frontier7559 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    DomainTheorySeedValues.cofiniteReal_not_kcSpace⟩

/-- TBE-OP-7564. -/
theorem op7564 : Curated100Frontier7564 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7618. -/
theorem op7618 : Curated100Frontier7618 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7668. -/
theorem op7668 : Curated100Frontier7668 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace⟩

/-- TBE-OP-7703. -/
theorem op7703 : Curated100Frontier7703 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦
      DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace wellFilteredSpace_of_soberSpace⟩

/-- TBE-OP-7831. -/
theorem op7831 : Curated100Frontier7831 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7880. -/
theorem op7880 : Curated100Frontier7880 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    not_unique⟩

/-- TBE-OP-8036. -/
theorem op8036 : Curated100Frontier8036 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace⟩

/-- TBE-OP-8282. -/
theorem op8282 : Curated100Frontier8282 :=
  ⟨CofiniteTopology Large, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    large_bound⟩

/-- TBE-OP-8417. -/
theorem op8417 : Curated100Frontier8417 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-8650. -/
theorem op8650 : Curated100Frontier8650 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_firstCountableTopology inferInstance⟩

/-- TBE-OP-8741. -/
theorem op8741 : Curated100Frontier8741 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    not_semiregular⟩

/-- TBE-OP-8755. -/
theorem op8755 : Curated100Frontier8755 :=
  ⟨CofiniteTopology Large, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    large_bound⟩

/-- TBE-OP-8800. -/
theorem op8800 : Curated100Frontier8800 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-9099. -/
theorem op9099 : Curated100Frontier9099 :=
  ⟨CofiniteTopology Large, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    fun h ↦ large_bound h.mk_le_two_power⟩

/-- TBE-OP-9121. -/
theorem op9121 : Curated100Frontier9121 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    CofiniteReal.not_firstCountableTopology⟩

/-- TBE-OP-9446. -/
theorem op9446 : Curated100Frontier9446 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CdhCofinite

end
end _Consolidated_010

-- Source: CdhSeparation.lean
section _Consolidated_011

/-!
# Separation axioms for countable dense homogeneous spaces

For the T₁ theorem see M. Hevessy, Countable dense homogeneous spaces
(Charles University, 2024), Theorem 2.1, crediting B. Fitzpatrick Jr.,
J. M. S. White and H. X. Zhou. Here we give a different proof.

In a countable dense set, retain the first point of each nonempty open set.
Every singleton closure in the resulting dense subspace is finite. Countable
dense homogeneity makes this true in the ambient space. We can therefore
enlarge a countable dense set by closing all its singletons. Homogeneity
transfers this closure property to every countable dense set.

Under second countability, a dense set meeting each basic frontier only finitely
many times yields metrizability. First shrink neighbourhoods up to finite errors.
Then every point has only countably many inseparable partners. Saturation of
countable dense sets gives Hausdorff separation, which removes the errors.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.CdhSeparation

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]
  [CountableDenseHomogeneousSpace X]

private theorem finite_singleton_closure (x : X) : (closure {x}).Finite := by
  classical
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  obtain ⟨r, hr⟩ := Set.countable_iff_exists_injOn.mp hc
  let E := {y ∈ D | ∀ z ∈ D, z ⤳ y → r y ≤ r z}
  have hED : E ⊆ D := fun _ hy ↦ hy.1
  have he : Dense E := by
    rw [dense_iff_inter_open]
    intro U hU hn
    obtain ⟨a, ha, haD⟩ := dense_iff_inter_open.mp hd U hU hn
    have h : ∃ n, ∃ y ∈ U ∩ D, r y = n := ⟨r a, a, ⟨ha, haD⟩, rfl⟩
    obtain ⟨y, hy, hy'⟩ := Nat.find_spec h
    refine ⟨y, hy.1, hy.2, fun z hz hzy ↦ ?_⟩
    rw [hy']
    exact Nat.find_min' h ⟨z, ⟨hzy.mem_open hU hy.1, hz⟩, rfl⟩
  by_contra hi
  obtain ⟨S, hS, hSc, hSi⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out (insert x (S ∪ D)) E
    ((hSc.union hc).insert x)
    (hd.mono fun _ hz ↦ mem_insert_of_mem _ (Or.inr hz)) (hc.mono hED) he
  have hfx : f x ∈ E := hf ▸ mem_image_of_mem f (mem_insert x (S ∪ D))
  have hfs : MapsTo f S E := by
    intro y hy
    rw [← hf]
    exact mem_image_of_mem f (mem_insert_of_mem _ (Or.inl hy))
  have hinj : InjOn (r ∘ f) S :=
    hr.comp f.injective.injOn (fun _ hy ↦ hED (hfs hy))
  refine infinite_of_injOn_mapsTo hinj (t := Iic (r (f x))) ?_ hSi (finite_Iic _)
  intro y hy
  exact (hfs hy).2 _ hfx.1 ((specializes_iff_mem_closure.mpr (hS hy)).map f.continuous)

/-- Separable countable dense homogeneous spaces have closed singletons. -/
theorem t1_of_separable_cdh : T1Space X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let E := ⋃ z ∈ D, closure ({z} : Set X)
  have he : E.Countable := hc.biUnion fun z _ ↦ (finite_singleton_closure z).countable
  have hed : Dense E :=
    hd.mono fun z hz ↦ mem_biUnion hz (subset_closure (mem_singleton z))
  refine t1Space_iff_specializes_imp_eq.mpr ?_
  intro x y hxy
  let S := insert x (D \ {y})
  have hs : Dense S := by
    rw [dense_iff_inter_open]
    intro U hU hn
    obtain ⟨a, ha, haD⟩ := dense_iff_inter_open.mp hd U hU hn
    by_cases h : a = y
    · subst a
      exact ⟨x, hxy.mem_open hU ha, mem_insert _ _⟩
    exact ⟨a, ha, mem_insert_of_mem _ ⟨haD, h⟩⟩
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out S E
    ((hc.mono (show D \ {y} ⊆ D from fun _ h ↦ h.1)).insert x) hs he hed
  have hfx : f x ∈ E := hf ▸ mem_image_of_mem f (mem_insert x (D \ {y}))
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hfx
  have hfy : f y ∈ E :=
    mem_biUnion hz (specializes_iff_closure_subset.mp
      (specializes_iff_mem_closure.mpr hxz) (specializes_iff_mem_closure.mp
        (hxy.map f.continuous)))
  rw [← hf] at hfy
  have hy : y ∈ S := (f.injective.mem_set_image.mp hfy)
  rcases hy with hy | hy
  · exact hy.symm
  · exact (hy.2 rfl).elim

/-- TBE-OP-7476. -/
theorem op7476 : ¬ Curated100Frontier7476 := by
  rintro ⟨X, t, hc, hs, h⟩
  exact h t1_of_separable_cdh

/-- TBE-OP-7667. -/
theorem op7667 : ¬ Curated100Frontier7667 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : SeparableSpace X := CompactHausdorff.hereditarilySeparable_separable
  exact h t1_of_separable_cdh

/-- TBE-OP-8228. -/
theorem op8228 : ¬ Curated100Frontier8228 := by
  rintro ⟨X, t, hc, hs, h⟩
  exact h t1_of_separable_cdh

section SecondCountable

variable {Y : Type*} [TopologicalSpace Y]

/-- A countable basis admits a dense selector meeting each basic frontier finitely often. -/
private theorem dense_finite_frontiers {B : Set (Set Y)} (hc : B.Countable)
    (he : ∅ ∉ B) (hb : IsTopologicalBasis B) :
    ∃ E : Set Y, E.Countable ∧ Dense E ∧ ∀ U ∈ B, (E ∩ frontier U).Finite := by
  classical
  have avoid (F : Set B) (hf : F.Finite) (U : Set Y) (ho : IsOpen U) (hn : U.Nonempty) :
      ∃ x ∈ U, ∀ V ∈ F, x ∉ frontier V.val := by
    induction F, hf using Set.Finite.induction_on generalizing U with
    | empty =>
      obtain ⟨x, hx⟩ := hn
      exact ⟨x, hx, by simp⟩
    | @insert V F _ _ ih =>
      have hd : Dense (frontier V.val)ᶜ := by
        rw [← interior_eq_empty_iff_dense_compl, ← frontier_compl V.val]
        exact interior_frontier (hb.isOpen V.property).isClosed_compl
      obtain ⟨x, hx, h⟩ := ih _ (ho.inter isClosed_frontier.isOpen_compl)
        (hd.inter_open_nonempty _ ho hn)
      refine ⟨x, hx.1, ?_⟩
      rintro W (rfl | hw)
      · exact hx.2
      exact h W hw
  obtain ⟨r, hr⟩ := Set.countable_iff_exists_injective.mp hc
  choose p hp hp' using fun U : B ↦
    avoid (r ⁻¹' Iic (r U)) ((finite_Iic _).preimage hr.injOn) U.val (hb.isOpen U.property)
      (Set.ne_empty_iff_nonempty.mp fun h ↦ he (h ▸ U.property))
  have := hc.to_subtype
  refine ⟨range p, countable_range _, dense_iff_inter_open.mpr ?_, ?_⟩
  · rintro U hU ⟨x, hx⟩
    obtain ⟨V, hv, _, hvu⟩ := hb.exists_subset_of_mem_open hx hU
    exact ⟨p ⟨V, hv⟩, hvu (hp ⟨V, hv⟩), mem_range_self _⟩
  intro V hv
  let v : B := ⟨V, hv⟩
  refine (((finite_Iio (r v)).preimage hr.injOn).image p).subset ?_
  rintro _ ⟨⟨u, rfl⟩, hu⟩
  exact ⟨u, show r u < r v from lt_of_not_ge fun h ↦ hp' u v h hu, rfl⟩

variable [SecondCountableTopology Y] [CountableDenseHomogeneousSpace Y]

/-- One can shrink a neighbourhood so that only finitely many points of the closure
lie outside the original neighbourhood. -/
private theorem finite_exceptions {W : Set Y} {x : Y} (ho : IsOpen W) (hx : x ∈ W) :
    ∃ V : Set Y, IsOpen V ∧ x ∈ V ∧ (closure V \ W).Finite := by
  classical
  obtain ⟨B, hc, he, hb⟩ := exists_countable_basis Y
  obtain ⟨E, hEc, hEd, hEf⟩ := dense_finite_frontiers hc he hb
  by_contra hn
  let I := {U : B // x ∈ U.val}
  have := hc.to_subtype
  have hbad (U : I) : (closure U.val.val \ W).Infinite :=
    fun hf ↦ hn ⟨_, hb.isOpen U.val.property, U.property, hf⟩
  choose S hS hSc hSi using fun U : I ↦ (hbad U).exists_subset_countable_infinite
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out ((⋃ i, S i) ∪ E) E
    ((countable_iUnion hSc).union hEc) (hEd.mono subset_union_right) hEc hEd
  obtain ⟨A, ha, hxa, haw⟩ :=
    hb.exists_subset_of_mem_open (mem_image_of_mem f hx) (f.isOpenMap W ho)
  obtain ⟨U, hu, hxu, hua⟩ := hb.exists_subset_of_mem_open
    (show x ∈ f ⁻¹' A from hxa) ((hb.isOpen ha).preimage f.continuous)
  let i : I := ⟨⟨U, hu⟩, hxu⟩
  refine infinite_of_injOn_mapsTo f.injective.injOn ?_ (hSi i) (hEf A ha)
  intro y hy
  refine ⟨?_, ?_⟩
  · rw [← hf]
    exact mem_image_of_mem f (Or.inl (mem_iUnion.mpr ⟨i, hy⟩))
  rw [(hb.isOpen ha).frontier_eq]
  refine ⟨?_, fun h ↦ (hS i hy).2 (f.injective.mem_set_image.mp (haw h))⟩
  change y ∈ f ⁻¹' closure A
  rw [f.preimage_closure]
  exact closure_mono hua (hS i hy).1

private def contacts (x : Y) : Set Y :=
  {y | ∀ U : Set Y, IsOpen U → x ∈ U → y ∈ closure U}

private theorem countable_contacts (x : Y) : (contacts x).Countable := by
  have : T1Space Y := t1_of_separable_cdh
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis Y
  let I := {U : B // x ∈ U.val}
  have := hc.to_subtype
  have hf (i : I) : (contacts x \ i.val.val).Countable := by
    obtain ⟨V, ho, hx, h⟩ := finite_exceptions (hb.isOpen i.val.property) i.property
    apply h.countable.mono
    intro y hy
    exact ⟨hy.1 V ho hx, hy.2⟩
  refine ((countable_iUnion hf).insert x).mono ?_
  intro y hy
  by_cases h : y = x
  · exact Or.inl h
  obtain ⟨U, hu, hxu, hsub⟩ := hb.exists_subset_of_mem_open
    (show x ∈ ({y} : Set Y)ᶜ from Ne.symm h) isOpen_compl_singleton
  exact Or.inr (mem_iUnion.mpr ⟨⟨⟨U, hu⟩, hxu⟩, hy, fun h' ↦ hsub h' rfl⟩)

/-- Distinct points in a second-countable CDH space have disjoint neighbourhoods. -/
theorem t2_of_secondCountable_cdh : T2Space Y where
  t2 := by
    intro x y hne
    by_contra hn
    have hxy : y ∈ contacts x := by
      intro U ho hx
      by_contra h
      exact hn ⟨U, (closure U)ᶜ, ho, isClosed_closure.isOpen_compl, hx, h,
        Set.disjoint_left.mpr fun _ hu h' ↦ h' (subset_closure hu)⟩
    obtain ⟨D, hc, hd⟩ := exists_countable_dense Y
    let F (s : Set Y) := ⋃ z ∈ s, contacts z
    let E := ⋃ n : ℕ, F^[n] D
    have hEc : E.Countable := by
      apply countable_iUnion
      intro n
      induction n with
      | zero => exact hc
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact ih.biUnion fun z _ ↦ countable_contacts z
    have hEd : Dense E := hd.mono fun z hz ↦ mem_iUnion.mpr ⟨0, hz⟩
    let S := insert x (D \ {y})
    have hs : Dense S := by
      rw [dense_iff_inter_open]
      intro U hU hu
      have h' : (U \ {y}).Nonempty := by
        by_contra he
        have hsub : U ⊆ {y} := fun z hz ↦ Classical.byContradiction fun h ↦ he ⟨z, hz, h⟩
        obtain ⟨z, hz⟩ := hu
        have hy : z = y := hsub hz
        subst z
        have : T1Space Y := t1_of_separable_cdh
        exact hn ⟨{y}ᶜ, U, isOpen_compl_singleton, hU, hne, hz,
          Set.disjoint_left.mpr fun _ h h' ↦ h (hsub h')⟩
      have : T1Space Y := t1_of_separable_cdh
      obtain ⟨z, hz, hzd⟩ := dense_iff_inter_open.mp hd _ (hU.sdiff isClosed_singleton) h'
      exact ⟨z, hz.1, Or.inr ⟨hzd, hz.2⟩⟩
    obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out S E
      ((hc.mono (show D \ {y} ⊆ D from fun _ h ↦ h.1)).insert x) hs hEc hEd
    have hfx : f x ∈ E := hf ▸ mem_image_of_mem f (mem_insert x (D \ {y}))
    obtain ⟨n, hn'⟩ := mem_iUnion.mp hfx
    have hfy : f y ∈ E := by
      refine mem_iUnion.mpr ⟨n + 1, ?_⟩
      rw [Function.iterate_succ_apply']
      refine mem_biUnion hn' ?_
      intro U ho hx
      change y ∈ f ⁻¹' closure U
      rw [f.preimage_closure]
      exact hxy _ (ho.preimage f.continuous) hx
    rw [← hf] at hfy
    have hy : y ∈ S := f.injective.mem_set_image.mp hfy
    exact hy.elim (fun h ↦ hne h.symm) (fun h ↦ h.2 rfl)

/-- Every second-countable CDH space is metrizable. -/
theorem metrizable_of_secondCountable_cdh : MetrizableSpace Y := by
  have : T2Space Y := t2_of_secondCountable_cdh
  have : RegularSpace Y := by
    apply ((regularSpace_tfae Y).out 1 4).mpr
    intro x s hs
    obtain ⟨W, hws, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨V, hv, hxv, hf⟩ := finite_exceptions ho hx
    obtain ⟨A, B, ha, hb, hfa, hxb, hab⟩ :=
      hf.isCompact.separation_of_notMem (show x ∉ closure V \ W from fun h ↦ h.2 hx)
    refine ⟨closure V ∩ Aᶜ, ?_, isClosed_closure.inter ha.isClosed_compl, ?_⟩
    · exact Filter.mem_of_superset ((hv.inter hb).mem_nhds ⟨hxv, hxb⟩)
        fun _ h ↦ ⟨subset_closure h.1, fun h' ↦ Set.disjoint_left.mp hab h' h.2⟩
    exact fun y hy ↦ hws (Classical.byContradiction fun h ↦ hy.2 (hfa ⟨hy.1, h⟩))
  infer_instance

end SecondCountable

/-- TBE-OP-7092. -/
theorem op7092 : ¬ Curated100Frontier7092 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩

/-- TBE-OP-7265. -/
theorem op7265 : ¬ Curated100Frontier7265 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7366. -/
theorem op7366 : ¬ Curated100Frontier7366 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h soberSpace_of_t2Space

/-- TBE-OP-7528. -/
theorem op7528 : ¬ Curated100Frontier7528 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7536. -/
theorem op7536 : ¬ Curated100Frontier7536 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7558. -/
theorem op7558 : ¬ Curated100Frontier7558 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7656. -/
theorem op7656 : ¬ Curated100Frontier7656 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7787. -/
theorem op7787 : ¬ Curated100Frontier7787 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7845. -/
theorem op7845 : ¬ Curated100Frontier7845 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h fullyT4Space_of_normalSpace_of_paracompactSpace

/-- TBE-OP-7846. -/
theorem op7846 : ¬ Curated100Frontier7846 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h ⟨fun S ↦ by infer_instance⟩

/-- TBE-OP-7895. -/
theorem op7895 : ¬ Curated100Frontier7895 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h ⟨fun _ _ h₁ _ h₂ _ ↦ h₁.inter_right h₂.isClosed⟩

/-- TBE-OP-8292. -/
theorem op8292 : ¬ Curated100Frontier8292 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-8334. -/
theorem op8334 : ¬ Curated100Frontier8334 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-8513. -/
theorem op8513 : ¬ Curated100Frontier8513 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.CdhSeparation

end
end _Consolidated_011

-- Source: Clouds.lean
section _Consolidated_012

/-!
# Semiregular extensions by isolated points

Give every point of a space its own uncountable set of isolated neighbours.
An open set must contain all but countably many of the neighbours of each
old point it contains. The old space embeds as a closed subspace.

Trim an open set by removing the neighbours of every old point outside
it. The result is regular open, since each excluded old point has
uncountably many isolated neighbours missing from the closure. This gives
a basis of regular open sets.

Countable subsets of the added points are closed and discrete. This
preserves sequential discreteness and anticompactness. We apply this to
the cocountable real line and the split ultrafilter space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.Clouds

open FrontierMined

private inductive Y (X : Type)
  | old (x : X)
  | point (x : X) (r : ℝ)

open Y

variable {X : Type} [TopologicalSpace X]

private instance : TopologicalSpace (Y X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ x, old x ∈ U → {r | point x r ∉ U}.Countable
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun x h ↦ ((hu.2 x h.1).union (hv.2 x h.2)).mono ?_⟩
    exact fun _ hn ↦ not_and_or.mp hn
  isOpen_sUnion A ha := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ha U hu).1
    · rintro x ⟨U, hu, h⟩
      refine ((ha U hu).2 x h).mono ?_
      exact fun _ hn hx ↦ hn (mem_sUnion.mpr ⟨_, hu, hx⟩)

private theorem isolated {V : Set (Y X)} (h : ∀ x, old x ∉ V) : IsOpen V := by
  refine ⟨?_, fun x hx ↦ (h x hx).elim⟩
  rw [show old ⁻¹' V = ∅ from eq_empty_iff_forall_notMem.mpr h]
  exact isOpen_empty

private theorem closed_old : IsClosedEmbedding (old : X → Y X) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · exact continuous_def.mpr fun _ ho ↦ ho.1
  · exact fun _ _ h ↦ old.inj h
  · intro S hs
    apply isOpen_compl_iff.mp
    constructor
    · rw [preimage_compl, preimage_image_eq _ (show Function.Injective (@old X)
        from fun _ _ h ↦ old.inj h)]
      exact hs.isOpen_compl
    · intro x _
      simp

private theorem point_open (x : X) (r : ℝ) : IsOpen ({point x r} : Set (Y X)) :=
  isolated (by simp)

private theorem point_closed (x : X) (r : ℝ) : IsClosed ({point x r} : Set (Y X)) := by
  apply isOpen_compl_iff.mp
  constructor
  · simp [preimage]
  · intro y _
    exact (countable_singleton r).mono (by simp [subset_def])

private instance [T1Space X] : T1Space (Y X) where
  t1 z := by
    cases z with
    | old x => rw [← image_singleton]; exact closed_old.isClosedMap _ isClosed_singleton
    | point x r => exact point_closed x r

private def proj : Y X → X
  | old x => x
  | point x _ => x

private theorem cont_proj : Continuous (proj : Y X → X) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu, fun x h ↦ ?_⟩
  change x ∈ U at h
  simp [proj, h]

private instance : SemiregularSpace (Y X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  intro z U hz hu
  cases z with
  | point x r =>
    refine ⟨_, ?_, mem_singleton (point x r), singleton_subset_iff.mpr hz⟩
    exact isRegularOpen_iff.mpr
      (by rw [(point_closed x r).closure_eq, (point_open x r).interior_eq])
  | old x =>
    let V := U ∩ proj ⁻¹' (old ⁻¹' U)
    have hv : IsOpen V := hu.inter (hu.1.preimage cont_proj)
    refine ⟨V, ?_, ⟨hz, hz⟩, inter_subset_left⟩
    apply isRegularOpen_iff.mpr
    refine Subset.antisymm ?_ (hv.subset_interior_iff.mpr subset_closure)
    have hc (y : X) (r : ℝ) (h : point y r ∈ closure V) : point y r ∈ V := by
      obtain ⟨w, hw, hwv⟩ := mem_closure_iff.mp h _ (point_open y r) rfl
      exact (mem_singleton_iff.mp hw) ▸ hwv
    rintro (y | ⟨y, r⟩) h
    · have hcnt : {r | point y r ∉ interior (closure V)}.Countable :=
        (show IsOpen (interior (closure V)) from isOpen_interior).2 y h
      obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp
        (fun he ↦ not_countable_univ (he ▸ hcnt : (univ : Set ℝ).Countable))
      have hy := (hc y r (interior_subset (not_not.mp hr))).2
      exact ⟨hy, hy⟩
    · exact hc y r (interior_subset h)

private def label : Y X → ℝ
  | old _ => 0
  | point _ r => r

private theorem avoid {S : Set (Y X)} (hs : S.Countable) (h : ∀ x, old x ∉ S) :
    IsClosed S := by
  apply isOpen_compl_iff.mp
  constructor
  · convert isOpen_univ using 1
    exact eq_univ_of_forall h
  · intro x _
    refine (hs.image label).mono ?_
    exact fun r hr ↦ ⟨point x r, not_not.mp hr, rfl⟩

private instance [SequentiallyDiscreteSpace X] : SequentiallyDiscreteSpace (Y X) where
  eventually_eq_of_tendsto u z h := by
    cases z with
    | point x r => exact h ((point_open x r).mem_nhds rfl)
    | old x =>
      let S := range u \ range old
      have hs : IsClosed S := avoid ((countable_range u).mono sdiff_subset)
        (fun y hy ↦ hy.2 (mem_range_self _))
      have hp : Tendsto (proj ∘ u) atTop (𝓝 x) := (cont_proj.tendsto _).comp h
      filter_upwards [h (hs.isOpen_compl.mem_nhds (show old x ∉ S from
        fun hy ↦ hy.2 (mem_range_self _))),
        SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hp] with n hn he
      obtain ⟨y, hy⟩ := by_contra (p := u n ∈ range old)
        fun h' ↦ hn ⟨mem_range_self n, h'⟩
      change proj (u n) = x at he
      rw [← hy] at he ⊢
      exact congrArg old he

private instance [SequentiallyDiscreteSpace X] : UniqueSequentialLimitsSpace (Y X) where
  eq_of_tendsto ha hb := by
    obtain ⟨_, h, k⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ha).and
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hb)).exists
    exact h.symm.trans k

private instance [AnticompactSpace X] : AnticompactSpace (Y X) where
  finite_of_isCompact K hk := by
    have hbase := AnticompactSpace.finite_of_isCompact _ (hk.image cont_proj)
    have hfin : (K \ range old).Finite := by
      by_contra h
      obtain ⟨S, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite h
      have he (x : X) (hx : old x ∈ S) : False := (hs hx).2 (mem_range_self x)
      have hclosed := avoid hc he
      have hsub : S ⊆ K := hs.trans sdiff_subset
      refine hi ((hk.of_isClosed_subset hclosed hsub).finite ?_)
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rintro (x | ⟨x, r⟩) hx
      · exact (he _ hx).elim
      · exact ⟨_, point_open x r, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    refine (hfin.union (hbase.image old)).subset fun z hz ↦ ?_
    cases z with
    | old x => exact Or.inr ⟨x, ⟨_, hz, rfl⟩, rfl⟩
    | point x r => exact Or.inl ⟨hz, by simp⟩

private abbrev C := Y (CocountableTopology ℝ)
private abbrev D := Y DoubleUltrafilter.Space

private instance : SequentiallyDiscreteSpace (CocountableTopology ℝ) :=
  AnticompactSpace.sequentiallyDiscreteSpace

private instance : KCSquare C := kcSquare_of_t1Space_of_anticompactSpace
private instance : KCSpace C := kcSpace_of_kcSquare
private instance : DSpace C := dSpace_of_t1Space

private theorem not_sober : ¬SoberSpace C := by
  intro h
  exact DomainTheorySeedValues.cocountableReal_not_soberSpace
    { toQuasiSober := closed_old.quasiSober, toT0Space := inferInstance }

private instance : SequentiallyDiscreteSpace DoubleUltrafilter.Space :=
  DoubleUltrafilter.sequentiallyDiscreteSpace

private theorem incoherent : ¬CoherentSpace D := by
  intro h
  have hs (S : Set D) : IsSaturated S := by
    refine isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_
    have he : a = b := by simpa [SpecLE] using hab
    exact he ▸ ha
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun A B ha _ hb _ ↦ ?_⟩
  have hi := h.isCompact_inter _ _ (ha.image closed_old.continuous) (hs _)
    (hb.image closed_old.continuous) (hs _)
  rw [← image_inter closed_old.injective] at hi
  exact closed_old.isInducing.isCompact_iff.mpr hi

private theorem not_kc : ¬KCSpace D :=
  fun _ ↦ incoherent coherentSpace_of_kcSpace

private theorem not_square : ¬KCSquare D :=
  fun _ ↦ not_kc kcSpace_of_kcSquare

private theorem not_t2 : ¬T2Space D :=
  fun _ ↦ not_kc kcSpace_of_t2Space

public section

/-- TBE-OP-8634. Semiregular, sequentially discrete, not coherent. -/
theorem op8634 : Curated100Frontier8634 :=
  ⟨D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9176. Semiregular, sequentially discrete, not KC. -/
theorem op9176 : Curated100Frontier9176 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9614. A $d$-space, semiregular, not sober. -/
theorem op9614 : Curated100Frontier9614 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9655. Semiregular, $T_1$, not sober. -/
theorem op9655 : Curated100Frontier9655 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9700. Semiregular, sequentially discrete, not Hausdorff. -/
theorem op9700 : Curated100Frontier9700 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_t2⟩

/-- TBE-OP-9745. Semiregular, sequentially discrete, not KC square. -/
theorem op9745 : Curated100Frontier9745 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_square⟩

/-- TBE-OP-9985. Semiregular, sequentially discrete, not sober. -/
theorem op9985 : Curated100Frontier9985 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10029. KC, semiregular, not sober. -/
theorem op10029 : Curated100Frontier10029 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10114. Semiregular, unique sequential limits, not sober. -/
theorem op10114 : Curated100Frontier10114 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10227. KC square, semiregular, not sober. -/
theorem op10227 : Curated100Frontier10227 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10346. Semiregular, totally path disconnected, not sober. -/
theorem op10346 : Curated100Frontier10346 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10530. Semiregular, unique sequential limits, not coherent. -/
theorem op10530 : Curated100Frontier10530 :=
  ⟨D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10885. Semiregular, not coherent, not admitting a nontrivial convergent sequence. -/
theorem op10885 : Curated100Frontier10885 :=
  ⟨D, inferInstance, inferInstance, incoherent,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

open Cardinal in
/-- TBE-OP-10868. A regular open set is determined by its trace on a dense subset. -/
theorem op10868 : ¬Curated100Frontier10868 := by
  rintro ⟨Z, _, h, _, hn⟩
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense Z
  let B := {U : Set Z | IsRegularOpen U}
  let trace (U : B) := (Subtype.val : D → Z) ⁻¹' U.val
  have he (U : B) : interior (closure (Subtype.val '' trace U)) = U.val := by
    have hp : IsRegularOpen U.val := U.property
    have hs : Subtype.val '' trace U = D ∩ U.val := by
      ext z
      exact ⟨by rintro ⟨d, hd, rfl⟩; exact ⟨d.property, hd⟩,
        fun hz ↦ ⟨⟨z, hz.1⟩, hz.2, rfl⟩⟩
    rw [hs, show closure (D ∩ U.val) = closure U.val from
      Subset.antisymm (closure_mono inter_subset_right)
        (closure_minimal (fun z hz ↦ hp.isOpen.closure_inter ⟨hdense z, hz⟩) isClosed_closure)]
    exact hp
  have hi : Function.Injective trace := by
    intro U V h
    exact Subtype.ext (by rw [← he U, ← he V, h])
  refine hn ⟨B, h.isTopologicalBasis, (mk_le_of_injective hi).trans ?_⟩
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hd)

end

end TopologyByExample.OpenProblems.Solutions.Clouds

end _Consolidated_012

-- Source: CofiniteRays.lean
section _Consolidated_013

/-!
# Noetherian spaces without nonconstant paths

Give a well-order the topology in which neighbourhoods of a point contain
all but finitely many points above it. This varies the construction in
`Spaces/CofiniteRightRayOmegaOnePlusOne.lean` by allowing all final
segments as open sets. A map into this space from a second-countable
space has countable range. Indeed each value is the minimum of the
image of some basic open set. Sierpiński's theorem then rules out
nonconstant paths.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CofiniteRays

open FrontierMined

private def X (A : Type) := A

variable {A : Type} [LinearOrder A]

private instance : LinearOrder (X A) := inferInstanceAs (LinearOrder A)
private instance [WellFoundedLT A] : WellFoundedLT (X A) := inferInstanceAs (WellFoundedLT A)

private instance : TopologicalSpace (X A) where
  IsOpen U := ∀ x ∈ U, (Ici x \ U).Finite
  isOpen_univ := by simp
  isOpen_inter S T hs ht x hx := by
    rw [sdiff_inter]
    exact (hs x hx.1).union (ht x hx.2)
  isOpen_sUnion U hu x hx := by
    obtain ⟨V,hv,hx⟩ := mem_sUnion.mp hx
    exact (hu V hv x hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hv))

private instance : T1Space (X A) := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  intro y _
  exact (finite_singleton x).subset fun _ h ↦ not_not.mp h.2

private instance [WellFoundedLT A] : NoetherianSpace (X A) := by
  classical
  apply noetherianSpace_iff_isCompact.mpr
  intro S
  rcases S.eq_empty_or_nonempty with rfl|hne
  · exact isCompact_empty
  obtain ⟨x,hx,hmin⟩ := wellFounded_lt.has_min S hne
  apply isCompact_of_finite_subcover
  intro ι U ho hU
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hU hx)
  have hf : (S \ U i).Finite := (ho i x hi).subset
    (sdiff_subset_sdiff_left fun y hy ↦ le_of_not_gt (hmin y hy))
  obtain ⟨s,hs⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hU)
  refine ⟨insert i s,fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,h⟩
  obtain ⟨j,hj,hj'⟩ := mem_iUnion₂.mp (hs ⟨hy,h⟩)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hj'⟩

private theorem tail (x : X A) : IsOpen (Ici x) := by
  intro y hy
  rw [sdiff_eq_empty.mpr (Ici_subset_Ici.mpr hy)]
  exact finite_empty

private theorem countable_image {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    {f : Y → X A} (hf : Continuous f) : (range f).Countable := by
  obtain ⟨B,hb,_,ht⟩ := exists_countable_basis Y
  have aux (x : range f) : ∃ U : B, IsLeast (f '' U.val) x.val := by
    obtain ⟨y,hy⟩ := x.property
    obtain ⟨V,hv,hx,hv'⟩ := ht.exists_subset_of_mem_open
      (show y ∈ f ⁻¹' Ici x.val from hy.ge) ((tail _).preimage hf)
    exact ⟨⟨V,hv⟩,⟨y,hx,hy⟩,fun _ ⟨_,hy',he⟩ ↦ he ▸ hv' hy'⟩
  choose g hg using aux
  have hi : Function.Injective g := by
    intro x y he
    have hx := hg x
    rw [he] at hx
    exact Subtype.ext (hx.unique (hg y))
  have : Countable B := hb
  obtain ⟨e,he⟩ := Countable.exists_injective_nat B
  exact Set.countable_iff_exists_injective.mpr ⟨e ∘ g,he.comp hi⟩

private instance : TotallyPathDisconnectedSpace (X A) := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  have := (countable_image p.continuous).to_subtype
  have h := PreconnectedSpace.constant_of_countable (Y := range p) (x := (0 : unitInterval))
    (y := 1) inferInstance (p.continuous.subtype_mk fun t ↦ mem_range_self t)
  simpa using congrArg Subtype.val h

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private abbrev K : Type := (𝔠 : Cardinal).ord.ToType

private theorem large : ¬ #(X J) ≤ 2 ^ 𝔠 := by
  change ¬ #J ≤ 2 ^ 𝔠
  rw [mk_ord_toType]
  exact (Order.lt_succ _).not_ge

private theorem small : #(X K) = 𝔠 := mk_ord_toType _

/-- TBE-OP-10452. A large Noetherian space without nonconstant paths. -/
public theorem op10452 : Curated100Frontier10452 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,large⟩

/-- TBE-OP-10776. A Noetherian space of at least continuum size without nonconstant paths. -/
public theorem op10776 : Curated100Frontier10776 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,small.ge.not_gt⟩

/-- TBE-OP-10865. The large example also has weight greater than continuum. -/
public theorem op10865 : Curated100Frontier10865 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,fun _ ↦ large
    CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

/-- TBE-OP-10947. A Noetherian space of continuum size without nonconstant paths. -/
public theorem op10947 : Curated100Frontier10947 :=
  ⟨X K,inferInstance,small,inferInstance,inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CofiniteRays

end _Consolidated_013

-- Source: CompactClosures.lean
section _Consolidated_014

/-!
# Compact closures in core-compact spaces

A cover of a closure extends to the whole space using the complement.
For each point, find an open neighbourhood whose closure is covered by
finitely many members. Local finiteness gives this directly. Alternatively
use two successive point-star refinements. The way-below condition now
reduces the cover to finitely many neighbourhoods.

The paracompact case extends the point-closure argument of
Theorems/ParaClosures.lean to sets way below the whole space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CompactClosures

open FrontierMined

variable {X : Type} [TopologicalSpace X]

private def RefinesClosures (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type) (U : ι → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i) = univ →
    ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∃ s : Finset ι, closure V ⊆ ⋃ i ∈ s, U i

private theorem compact_closure (h : RefinesClosures X) {V : Set X}
    (hv : WayBelowOpen V univ) : IsCompact (closure V) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  rcases (closure V).eq_empty_or_nonempty with he|⟨a,ha⟩
  · exact ⟨∅,he ▸ empty_subset _⟩
  let W (i : ι) := U i ∪ (closure V)ᶜ
  obtain ⟨j,hj⟩ := mem_iUnion.mp (hc ha)
  have hw : (⋃ i, W i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ closure V
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (hc hx)
      exact mem_iUnion.mpr ⟨i,.inl hi⟩
    exact mem_iUnion.mpr ⟨j,.inr hx⟩
  let D := {B : Set X | IsOpen B ∧ ∃ s : Finset ι, closure B ⊆ ⋃ i ∈ s, W i}
  have hd : univ ⊆ ⋃₀ D := by
    intro x _
    obtain ⟨B,hb,hx,hs⟩ := h _ W (fun i ↦ (ho i).union isClosed_closure.isOpen_compl) hw x
    exact mem_sUnion.mpr ⟨B,⟨hb,hs⟩,hx⟩
  obtain ⟨A,ha',hf,hsub⟩ := hv.2 D (fun _ h ↦ h.1) hd
  have : Finite A := hf
  choose s hs using fun B : A ↦ (ha' B.property).2
  let F := ⋃ B : A, (s B : Set ι)
  have hfin : F.Finite := finite_iUnion fun _ ↦ Finset.finite_toSet _
  have hcl : closure V ⊆ ⋃ B : A, closure B.val := by
    apply closure_minimal _ (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)
    intro x hx
    obtain ⟨B,hb,hx'⟩ := mem_sUnion.mp (hsub hx)
    exact mem_iUnion.mpr ⟨⟨B,hb⟩,subset_closure hx'⟩
  refine ⟨hfin.toFinset, fun x hx ↦ ?_⟩
  obtain ⟨B,hx'⟩ := mem_iUnion.mp (hcl hx)
  obtain ⟨i,hi,hxi⟩ := mem_iUnion₂.mp (hs B hx')
  exact mem_iUnion₂.mpr ⟨i,hfin.mem_toFinset.mpr (mem_iUnion.mpr ⟨B,hi⟩),
    hxi.resolve_right (fun he ↦ he hx)⟩

private theorem para [ParacompactSpace X] : RefinesClosures X := by
  classical
  intro ι U ho hc x
  obtain ⟨V,hv,hcover,hf,hs⟩ := precise_refinement U ho hc
  obtain ⟨N,hn,hfin⟩ := hf x
  refine ⟨interior N,isOpen_interior,mem_interior_iff_mem_nhds.mpr hn,
    hfin.toFinset,fun y hy ↦ ?_⟩
  obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hcover y
  obtain ⟨z,hz,hz'⟩ := mem_closure_iff.mp hy _ (hv i) hi
  exact mem_iUnion₂.mpr ⟨i,hfin.mem_toFinset.mpr ⟨z,hz,interior_subset hz'⟩,hs i hi⟩

private theorem star [FullyT4Space X] : RefinesClosures X := by
  classical
  intro ι U ho hc x
  obtain ⟨V,hv,hcov,hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨i,rfl⟩; exact ho i) (by simpa using hc)
  obtain ⟨W,hw,hcov',hstar'⟩ := FullyT4Space.pointStar_refinement V hv hcov
  obtain ⟨B,hb,hx⟩ := mem_sUnion.mp (hcov'.symm ▸ mem_univ x : x ∈ ⋃₀ W)
  obtain ⟨_,⟨i,rfl⟩,hi⟩ := hstar x
  refine ⟨B,hw _ hb,hx,{i},fun y hy ↦ ?_⟩
  obtain ⟨C,hc,hyc⟩ := mem_sUnion.mp (hcov'.symm ▸ mem_univ y : y ∈ ⋃₀ W)
  obtain ⟨z,hzc,hzb⟩ := mem_closure_iff.mp hy _ (hw _ hc) hyc
  obtain ⟨A,ha,hz⟩ := hstar' z
  exact mem_iUnion₂.mpr ⟨i,Finset.mem_singleton_self _,hi A ha (hz B hb hzb hx) (hz C hc hzc hyc)⟩

private theorem local_relative [CoreCompactSpace X] (h : RefinesClosures X) :
    LocallyRelativelyCompactSpace X where
  exists_isOpen_isCompact_closure x := by
    obtain ⟨V,hv,hx,hv'⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_univ x trivial
    exact ⟨V,hv,hx,compact_closure h hv'⟩

private theorem restrict {V U : Set X} (hu : IsOpen U) (hv : WayBelowOpen V U) :
    WayBelowOpen (Subtype.val ⁻¹' V : Set U) univ := by
  refine ⟨subset_univ _, fun C ho hcov ↦ ?_⟩
  let f (A : Set U) := Subtype.val '' A
  have hopen : ∀ B ∈ f '' C, IsOpen B := by
    rintro _ ⟨A,ha,rfl⟩
    exact hu.isOpenMap_subtypeVal _ (ho A ha)
  have cover : U ⊆ ⋃₀ (f '' C) := by
    intro x hx
    obtain ⟨A,ha,hxa⟩ := mem_sUnion.mp (hcov (mem_univ (⟨x,hx⟩ : U)))
    exact mem_sUnion.mpr ⟨_,⟨A,ha,rfl⟩,_,hxa,rfl⟩
  obtain ⟨F,hf,hfin,hs⟩ := hv.2 _ hopen cover
  obtain ⟨D,hd,hfd,rfl⟩ := hfin.exists_subset_finite_image_eq hf
  refine ⟨D,hd,hfd,fun x hx ↦ ?_⟩
  obtain ⟨_,⟨A,ha,rfl⟩,y,hy,he⟩ := mem_sUnion.mp (hs hx)
  exact mem_sUnion.mpr ⟨A,ha,Subtype.ext he ▸ hy⟩

private theorem hereditary [CoreCompactSpace X] [HereditarilyParacompactSpace X] :
    LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U,hs,hu,hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V,hv,hx',hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ hu x hx
    have : ParacompactSpace U := HereditarilyParacompactSpace.out U
    have hc := (compact_closure para (restrict hu hw)).image continuous_subtypeVal
    refine ⟨_,Filter.mem_of_superset (hv.mem_nhds hx') ?_,?_,hc⟩
    · exact fun y hy ↦ ⟨⟨y,hw.1 hy⟩,subset_closure hy,rfl⟩
    · rintro _ ⟨y,_,rfl⟩
      exact hs y.property


/-- TBE-OP-9237. Paracompactness gives compact closures. -/
public theorem op9237 : ¬Curated100Frontier9237 := by
  rintro ⟨X,t,hc,hp,hn⟩
  exact hn (local_relative para)

/-- TBE-OP-10213. Point-star refinements give compact neighbourhoods. -/
public theorem op10213 : ¬Curated100Frontier10213 := by
  rintro ⟨X,t,hc,hp,hn⟩
  have := local_relative (X := X) star
  exact hn inferInstance

/-- TBE-OP-10214. Hereditary paracompactness gives compact neighbourhoods. -/
public theorem op10214 : ¬Curated100Frontier10214 := by
  rintro ⟨X,t,hc,hp,hn⟩
  have := hereditary (X := X)
  exact hn inferInstance

/-- TBE-OP-10308. Point-star refinements give compact closures. -/
public theorem op10308 : ¬Curated100Frontier10308 := by
  rintro ⟨X,t,hc,hp,hn⟩
  exact hn (local_relative star)

/-- TBE-OP-10309. Hereditary paracompactness gives compact closures. -/
public theorem op10309 : ¬Curated100Frontier10309 := by
  rintro ⟨X,t,hc,hp,hn⟩
  have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
  exact hn (local_relative para)

/-- TBE-OP-10478. Paracompactness gives compact neighbourhoods. -/
public theorem op10478 : ¬Curated100Frontier10478 := by
  rintro ⟨X,t,hc,hp,hn⟩
  have := local_relative (X := X) para
  exact hn inferInstance

/-- TBE-OP-10967. Apply the compact closure argument within each open subspace. -/
public theorem op10967 : ¬Curated100Frontier10967 := by
  rintro ⟨X,t,hc,hp,hn⟩
  exact hn hereditary

end TopologyByExample.OpenProblems.Solutions.CompactClosures

end _Consolidated_014

-- Source: CompactCompletelyNormalFrontier.lean
section _Consolidated_015

/-!
# A Hausdorff reduction for compact completely normal spaces

The subspace of closed points of any compact T₀ space is compact. Any
convergent subsequence of a sequence of closed specializations gives a
convergent subsequence of the original sequence. For completely normal spaces
the closed-point subspace is Hausdorff, so TBE-OP-4870 is equivalent to its
restriction to Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman (lucaswiman). Codex (OpenAI's AI model) added the catalogue equivalence
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Conditional.OtherProperties

open FrontierMined

private theorem completelyNormalSpace_quotient (X : Type*) [TopologicalSpace X]
    [CompletelyNormalSpace X] : CompletelyNormalSpace (SeparationQuotient X) where
  completely_normal := by
    intro s t hs ht
    let q : X → SeparationQuotient X := SeparationQuotient.mk
    have hc (u : Set (SeparationQuotient X)) : closure (q ⁻¹' u) = q ⁻¹' closure u := by
      rw [SeparationQuotient.isInducing_mk.closure_eq_preimage_closure_image,
        image_preimage_eq _ SeparationQuotient.surjective_mk]
    rw [← disjoint_comap_iff SeparationQuotient.surjective_mk,
      SeparationQuotient.comap_mk_nhdsSet, SeparationQuotient.comap_mk_nhdsSet]
    exact completely_normal (by rw [hc]; exact hs.preimage q) (by rw [hc]; exact ht.preimage q)

private theorem seqCompactSpace_of_quotient (X : Type*) [TopologicalSpace X]
    [SeqCompactSpace (SeparationQuotient X)] : SeqCompactSpace X := by
  refine ⟨(SeparationQuotient.isInducing_mk.isSeqCompact_iff).2 ?_⟩
  rw [image_univ, SeparationQuotient.range_mk]
  exact isSeqCompact_univ

private theorem isCompact_closedPoints (X : Type*) [TopologicalSpace X]
    [T0Space X] [CompactSpace X] : IsCompact {x : X | IsClosed ({x} : Set X)} := by
  apply isCompact_iff_finite_subcover.2
  intro ι U hU hcover
  have hcoverUniv : (univ : Set X) ⊆ ⋃ i, U i := by
    intro x _
    by_contra hx
    obtain ⟨y, hy, hclosed⟩ := (isOpen_iUnion hU).isClosed_compl.exists_closed_singleton
      ⟨x, hx⟩
    exact hy (hcover hclosed)
  obtain ⟨I, hI⟩ := isCompact_univ.elim_finite_subcover U hU hcoverUniv
  exact ⟨I, (subset_univ _).trans hI⟩

private theorem seqCompactSpace_of_closedPoints (X : Type*) [TopologicalSpace X]
    [T0Space X] [CompactSpace X]
    [SeqCompactSpace {x : X | IsClosed ({x} : Set X)}] : SeqCompactSpace X := by
  rw [seqCompactSpace_iff]
  intro s _
  have hclosed n := (isClosed_closure (s := ({s n} : Set X))).exists_closed_singleton
    ⟨s n, subset_closure (mem_singleton _)⟩
  choose y hy hcl using hclosed
  let g (n : ℕ) : {x : X | IsClosed ({x} : Set X)} := ⟨y n, hcl n⟩
  obtain ⟨z, _, φ, hφ, hlim⟩ := isSeqCompact_univ (x := g) (fun _ ↦ mem_univ _)
  refine ⟨z.val, mem_univ _, φ, hφ, ?_⟩
  have hlim' : Tendsto (y ∘ φ) atTop (𝓝 z.val) :=
    continuous_subtypeVal.continuousAt.tendsto.comp hlim
  refine tendsto_nhds.2 fun U hU hz ↦ ?_
  filter_upwards [hlim'.eventually (hU.mem_nhds hz)] with n hn
  exact (specializes_iff_mem_closure.2 (hy (φ n))).mem_open hU hn

/-- TBE-OP-4870 is equivalent to its restriction to Hausdorff spaces. -/
theorem op4870_iff_hausdorff :
    OtherPropsFrontier17T5AndCompactAndNotSeqCompact ↔
      ∃ (X : Type) (_ : TopologicalSpace X),
        CompletelyNormalSpace X ∧ CompactSpace X ∧ T2Space X ∧ ¬ SeqCompactSpace X := by
  constructor
  · rintro ⟨X, _, _, _, hn⟩
    let Y := SeparationQuotient X
    let Z := {y : Y | IsClosed ({y} : Set Y)}
    let : CompletelyNormalSpace Y := completelyNormalSpace_quotient X
    let : CompactSpace Z := isCompact_iff_compactSpace.mp (isCompact_closedPoints Y)
    let : T1Space Z := ⟨fun z ↦ by
      convert z.property.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ Z)) using 1
      ext w
      simp [Subtype.ext_iff]⟩
    refine ⟨Z, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
    exact fun _ ↦ hn (let : SeqCompactSpace Y := seqCompactSpace_of_closedPoints Y
      seqCompactSpace_of_quotient X)
  · rintro ⟨X, _, hN, hC, _, hn⟩
    exact ⟨X, _, hN, hC, hn⟩

/-- The Hausdorff restriction is precisely the compact Hausdorff question 1343. -/
theorem op4870_iff_1343 :
    OtherPropsFrontier17T5AndCompactAndNotSeqCompact ↔ ChZfcBoundary05NotSeqCompactAndT5 := by
  rw [op4870_iff_hausdorff]
  constructor
  · rintro ⟨X, t, hn, hc, ht, hs⟩
    exact ⟨X, t, hc, ht, hs, hn⟩
  · rintro ⟨X, t, hc, ht, hs, hn⟩
    exact ⟨X, t, hn, hc, ht, hs⟩

/-- Fedorchuk's compactum witnesses the Hausdorff formulation under diamond. -/
theorem op1343_of_diamond (h : OrdinalCombinatorics.Diamond) :
    ChZfcBoundary05NotSeqCompactAndT5 :=
  ⟨Fedorchuk.Space h, inferInstance, inferInstance, inferInstance,
    Fedorchuk.not_seqCompactSpace h, inferInstance⟩

/-- TBE-OP-4870 fails under OCA and the Moore–Mrówka property. -/
theorem not_op4870_of_oca_and_mooreMrowka
    (hOCA : SetTheory.OCA)
    (hMM : ∀ (Y : Type) [TopologicalSpace Y],
      CompactSpace Y → T2Space Y → CountablyTightSpace Y → SequentialSpace Y) :
    ¬ OtherPropsFrontier17T5AndCompactAndNotSeqCompact := by
  intro h
  obtain ⟨X, _, _, _, _, hn⟩ := op4870_iff_hausdorff.mp h
  exact hn (CompactHausdorff.compact_t2_completelyNormal_sequentiallyCompact_of_oca_and_mooreMrowka
    hOCA hMM)

end TopologyByExample.OpenProblems.Conditional.OtherProperties

end
end _Consolidated_015

-- Source: CompactComponents.lean
section _Consolidated_016

/-!
# Metrizability of locally connected perfectly normal compacta

Pass to the separation quotient, then take one of its finitely many clopen components.
This reduces the three existence questions to the connected Hausdorff case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CompactComponents

open FrontierMined

private theorem component {X : Type} [TopologicalSpace X] [CompactSpace X]
    [LocallyConnectedSpace X] (hn : ¬ SecondCountableTopology X) :
    ∃ x : X, ¬ SecondCountableTopology (connectedComponent x) := by
  by_contra! h
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun x : X ↦ connectedComponent x) (fun _ ↦ isOpen_connectedComponent)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_connectedComponent⟩)
  have : ∀ i : s, SecondCountableTopology (connectedComponent (i : X)) := fun i ↦ h i
  apply hn
  apply secondCountableTopology_of_countable_cover
    (U := fun i : s ↦ connectedComponent (i : X)) (fun _ ↦ isOpen_connectedComponent)
  apply eq_univ_of_forall
  intro x
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact mem_iUnion.mpr ⟨⟨y, hy⟩, hm⟩

/-- Taking one component suffices to recover the connected version of 5012. -/
theorem op5012_iff_1781 :
    ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 ↔
      Vol1ZfcCompactT6LocallyConnectedNonMetrizable := by
  constructor
  · rintro ⟨X, _, _, _, hn, _, _⟩
    obtain ⟨x, hx⟩ := component (X := X) (fun _ ↦ hn inferInstance)
    have := isCompact_iff_compactSpace.mp (isClosed_connectedComponent (x := x)).isCompact
    exact ⟨↥(connectedComponent x), inferInstance, inferInstance, inferInstance,
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent,
      isOpen_connectedComponent.locallyConnectedSpace, inferInstance, fun _ ↦ hx inferInstance⟩
  · rintro ⟨X, _, hc, _, -, hl, hp, hn⟩
    exact ⟨X, _, hc, hl, hn, hp, inferInstance⟩

/-- The separation quotient removes the missing separation hypothesis in 5226. -/
theorem op5226_iff_5012 :
    OtherPropertiesRowMUA4x098PerfectlyNormalAndLocallyConnectedAndNotSecondCHC85853 ↔
      ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 := by
  constructor
  · rintro ⟨X, _, _, _, _, hn⟩
    have hl : LocallyConnectedSpace (SeparationQuotient X) :=
      SeparationQuotient.isQuotientMap_mk.isCoinducing.locallyConnectedSpace
    refine ⟨SeparationQuotient X, inferInstance, inferInstance, hl, ?_, inferInstance,
      inferInstance⟩
    intro hm
    have : SecondCountableTopology (SeparationQuotient X) := inferInstance
    exact hn SeparationQuotient.isInducing_mk.secondCountableTopology
  · rintro ⟨X, _, hc, hl, hn, hp, _⟩
    exact ⟨X, _, hc, hl, hp, fun _ ↦ hn inferInstance⟩

/-- A normal binary Souslin tree gives a single connected witness for the three questions. -/
theorem op1781_of_tree (h : SuslinLine.ExistsBinarySouslinTree) :
    Vol1ZfcCompactT6LocallyConnectedNonMetrizable := by
  refine ⟨SuslinProductCone.Interval h, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, ?_⟩
  intro hm
  have : SecondCountableTopology (SuslinProductCone.Interval h) := inferInstance
  exact SuslinProductCone.interval_not_separable h inferInstance

end TopologyByExample.OpenProblems.Solutions.CompactComponents

end
end _Consolidated_016

-- Source: CompactLayers.lean
section _Consolidated_017

/-!
# Paracompactness from locally relatively compact covers

No separation axiom is needed. Suppose a space admits a countable union
of locally finite families of open sets with compact closures, covering the
space. Assign each set a stage by which its closure is covered by the first
few families. Delete each closure from every later family. A point is still
covered at its first occurrence and now has a neighborhood missing every
sufficiently late family. Compactness of the closures allows each remaining
open to be split into finitely many pieces refining any given cover.

For Alexandrov spaces there is another argument. A compact closed
neighborhood can be covered by finitely many principal opens. This both
produces maximal principal opens and shows they form a locally finite cover.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.CompactLayers

open FrontierMined

variable {X : Type} [TopologicalSpace X] [LocallyRelativelyCompactSpace X]

private theorem layers {I : Type} (U : I → Set X) (r : I → ℕ)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ i, IsCompact (closure (U i)))
    (hcov : ∀ x, ∃ i, x ∈ U i)
    (hf : ∀ (K : Set X), IsCompact K → ∀ n, {i | r i ≤ n ∧ (U i ∩ K).Nonempty}.Finite) :
    ParacompactSpace X := by
  classical
  let W (n : ℕ) := ⋃ i : {i // r i ≤ n}, U i.val
  have hw (n) : IsOpen (W n) := isOpen_iUnion fun _ ↦ ho _
  have mono : Monotone W := by
    intro m n h x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨⟨_, i.property.trans h⟩, hi⟩
  have cover (K : Set X) : K ⊆ ⋃ n, W n := by
    intro x _
    obtain ⟨i, hi⟩ := hcov x
    exact mem_iUnion.mpr ⟨r i, mem_iUnion.mpr ⟨⟨i, le_rfl⟩, hi⟩⟩
  choose b hb using fun i ↦ (hc i).elim_directed_cover W hw (cover _) mono.directed_le
  let J (n : ℕ) := {i // max (r i) (b i) < n}
  let F (n : ℕ) := ⋃ i : J n, closure (U i.val)
  have hF (n) : IsClosed (F n) := by
    have hlf : LocallyFinite fun i : J n ↦ U i.val := by
      intro x
      obtain ⟨K, hk, hx, hck⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
      refine ⟨K, hk.mem_nhds hx, ((hf _ hck n).preimage Subtype.val_injective.injOn).subset ?_⟩
      rintro i ⟨y, hy, hy'⟩
      exact ⟨(le_max_left _ _).trans i.property.le, y, hy, subset_closure hy'⟩
    exact hlf.closure.isClosed_iUnion fun _ ↦ isClosed_closure
  refine ⟨fun α V hv hvu ↦ ?_⟩
  choose t ht using fun i ↦ (hc i).elim_finite_subcover V hv
    (show closure (U i) ⊆ ⋃ a, V a by rw [hvu]; exact subset_univ _)
  let P := (i : I) × ↥(t i)
  let R (p : P) := (U p.1 \ F (r p.1)) ∩ V p.2.val
  refine ⟨P, R, fun p ↦ ((ho _).sdiff (hF _)).inter (hv _), ?_, ?_,
    fun p ↦ ⟨_, inter_subset_right⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi, hmin⟩ := exists_minimalFor_of_wellFoundedLT (fun i ↦ x ∈ U i) r (hcov x)
    have hnot : x ∉ F (r i) := by
      intro h
      obtain ⟨j, hj⟩ := mem_iUnion.mp h
      obtain ⟨k, hk⟩ := mem_iUnion.mp (hb j.val hj)
      have hl := k.property.trans_lt (max_lt_iff.mp j.property).2
      exact hl.not_ge (hmin hk hl.le)
    obtain ⟨a, ha, hx⟩ := mem_iUnion₂.mp (ht i (subset_closure hi))
    exact mem_iUnion.mpr ⟨⟨i, a, ha⟩, ⟨hi, hnot⟩, hx⟩
  · intro x
    obtain ⟨i, hi⟩ := hcov x
    let N := max (r i) (b i)
    have hfin := hf _ (hc i) N
    refine ⟨U i, (ho i).mem_nhds hi,
      (hfin.biUnion (fun j _ ↦ finite_range (fun a : ↥(t j) ↦ (⟨j, a⟩ : P)))).subset ?_⟩
    rintro ⟨j, a⟩ ⟨y, ⟨⟨hy, hy'⟩, _⟩, hyi⟩
    have hle : r j ≤ N := le_of_not_gt fun h ↦
      hy' (mem_iUnion.mpr ⟨⟨i, h⟩, subset_closure hyi⟩)
    exact mem_iUnion₂.mpr ⟨j, ⟨hle, y, hy, subset_closure hyi⟩, a, rfl⟩

private theorem lindelof [LindelofSpace X] : ParacompactSpace X := by
  choose U ho hx hc using
    (LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X))
  obtain ⟨S, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have : Countable S := hs.to_subtype
  obtain ⟨r, hr⟩ := Countable.exists_injective_nat S
  refine layers (fun i : S ↦ U i.val) r (fun _ ↦ ho _) (fun _ ↦ hc _) ?_ ?_
  · intro x
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    exact ⟨⟨i, hi⟩, h⟩
  · exact fun _ _ n ↦ ((finite_Iic n).preimage hr.injOn).subset (fun _ h ↦ h.1)

private theorem sigma [SigmaLocallyFiniteBase X] : ParacompactSpace X := by
  obtain ⟨B, hb, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let I := {p : ℕ × Set X // p.2 ∈ B p.1 ∧ IsCompact (closure p.2)}
  let U (i : I) := i.val.2
  refine layers U (fun i ↦ i.val.1)
    (fun i ↦ hb.isOpen (mem_iUnion.mpr ⟨_, i.property.1⟩)) (fun i ↦ i.property.2) ?_ ?_
  · intro x
    obtain ⟨K, ho, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    obtain ⟨V, hv, hxv, hsub⟩ := hb.exists_subset_of_mem_open hx ho
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact ⟨⟨(n, V), hn, hc.of_isClosed_subset isClosed_closure (closure_mono hsub)⟩, hxv⟩
  · intro K hk n
    have hfin := (finite_Iic n).biUnion (fun m _ ↦
      ((hlf m).finite_nonempty_inter_compact hk).image (fun v : B m ↦ (m, v.val)))
    refine (hfin.preimage Subtype.val_injective.injOn).subset ?_
    rintro i ⟨hi, hx⟩
    exact mem_iUnion₂.mpr ⟨_, hi, ⟨_, i.property.1⟩, hx, rfl⟩


section Alexandrov

variable [AlexandrovDiscrete X]

private def cone (x : X) := nhdsKer {x}

omit [LocallyRelativelyCompactSpace X] [AlexandrovDiscrete X] in
private theorem cone_self (x : X) : x ∈ cone x :=
  mem_nhdsKer_singleton.mpr (specializes_refl _)

omit [LocallyRelativelyCompactSpace X] in
private theorem cone_open (x : X) : IsOpen (cone x) := isOpen_nhdsKer

omit [LocallyRelativelyCompactSpace X] in
private theorem cone_sub {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) : cone x ⊆ U :=
  nhdsKer_singleton_subset_iff_mem_nhds.mpr (ho.mem_nhds hx)

private def family (X : Type) [TopologicalSpace X] :=
  {U : Set X | ∃ x : X, U = cone x ∧ ∀ y : X, x ∈ cone y → cone y ⊆ U}

omit [LocallyRelativelyCompactSpace X] in
private theorem finite_cones {K : Set X} (hk : IsCompact K) :
    ∃ t : Finset X, K ⊆ ⋃ x ∈ t, cone x :=
  hk.elim_finite_subcover cone cone_open (fun x _ ↦ mem_iUnion.mpr ⟨x, cone_self x⟩)

private theorem maximal_cone (x : X) : ∃ U ∈ family X, x ∈ U := by
  obtain ⟨K, -, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
  obtain ⟨t, ht⟩ := finite_cones hc
  let S := {y | y ∈ t ∧ x ∈ cone y}
  have hs : S.Nonempty := by
    obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp (ht (subset_closure hx))
    exact ⟨z, hz, h⟩
  obtain ⟨y, ⟨-, hxy⟩, hm⟩ := (t.finite_toSet.subset
    (show S ⊆ (t : Set X) from fun _ h ↦ h.1)).exists_maximalFor cone S hs
  refine ⟨cone y, ⟨y, rfl, ?_⟩, hxy⟩
  intro z hyz
  have hxz := cone_sub (cone_open _) hyz hxy
  have hz : z ∈ closure K := (mem_nhdsKer_singleton.mp hxz).mem_closed
    isClosed_closure (subset_closure hx)
  obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.mp (ht hz)
  have hle := cone_sub (cone_open _) hzw
  exact hle.trans (hm ⟨hw, hle hxz⟩ ((cone_sub (cone_open _) hyz).trans hle))

private theorem alex : ParacompactSpace X := by
  refine ⟨fun α U ho hcov ↦ ⟨family X, Subtype.val, ?_, ?_, ?_, ?_⟩⟩
  · rintro ⟨_, x, rfl, _⟩
    exact cone_open _
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨T, ht, hx⟩ := maximal_cone x
    exact mem_iUnion.mpr ⟨⟨T, ht⟩, hx⟩
  · intro x
    obtain ⟨K, hk, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    obtain ⟨t, ht⟩ := finite_cones hc
    refine ⟨K, hk.mem_nhds hx,
      ((t.finite_toSet.image cone).preimage Subtype.val_injective.injOn).subset ?_⟩
    rintro ⟨_, y, rfl, hm⟩ ⟨z, hzy, hz⟩
    have hy : y ∈ closure K :=
      (mem_nhdsKer_singleton.mp hzy).mem_closed isClosed_closure (subset_closure hz)
    obtain ⟨w, hw, hyw⟩ := mem_iUnion₂.mp (ht hy)
    exact ⟨w, hw, Subset.antisymm (hm _ hyw) (cone_sub (cone_open _) hyw)⟩
  · rintro ⟨_, x, rfl, _⟩
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov x
    exact ⟨i, cone_sub (ho i) hi⟩

end Alexandrov

private theorem anti_basis [AnticompactSpace X] : SigmaLocallyFiniteBase X := by
  have : AlexandrovDiscrete X :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  have hl : LocallyFinite (cone (X := X)) := by
    intro x
    obtain ⟨K, ho, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    refine ⟨K, ho.mem_nhds hx, (AnticompactSpace.finite_of_isCompact _ hc).subset ?_⟩
    rintro y ⟨z, hzy, hz⟩
    exact (mem_nhdsKer_singleton.mp hzy).mem_closed isClosed_closure (subset_closure hz)
  refine ⟨fun _ ↦ range cone, ?_, fun _ ↦ hl.on_range⟩
  rw [iUnion_const]
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦
    ⟨_, mem_range_self x, cone_self x, cone_sub ho hx⟩
  rintro _ ⟨x, rfl⟩
  exact cone_open x

private theorem anti_hereditary [AnticompactSpace X] : HereditarilyParacompactSpace X := by
  have : SigmaLocallyFiniteBase X := anti_basis
  refine ⟨fun S ↦ ?_⟩
  have : LocallyRelativelyCompactSpace S := by
    apply locallyRelativelyCompactSpace_iff_closed.mpr
    intro x
    obtain ⟨K, hk, ho, hc⟩ := locallyRelativelyCompactSpace_iff_closed.mp
      (inferInstance : LocallyRelativelyCompactSpace X) x.val
    exact ⟨Subtype.val ⁻¹' K, continuous_subtypeVal.continuousAt hk,
      ho.preimage continuous_subtypeVal,
      ((AnticompactSpace.finite_of_isCompact _ hc).preimage Subtype.val_injective.injOn).isCompact⟩
  exact sigma

public section

/-- TBE-OP-7004. The hypotheses imply paracompactness. -/
theorem op7004 : ¬Curated100Frontier7004 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7842. The hypotheses imply metacompactness. -/
theorem op7842 : ¬Curated100Frontier7842 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7844. The hypotheses imply metacompactness. -/
theorem op7844 : ¬Curated100Frontier7844 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7887. The hypotheses imply paracompactness. -/
theorem op7887 : ¬Curated100Frontier7887 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7889. The hypotheses imply paracompactness. -/
theorem op7889 : ¬Curated100Frontier7889 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7891. The hypotheses imply metacompactness. -/
theorem op7891 : ¬Curated100Frontier7891 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-8575. The hypotheses imply metacompactness. -/
theorem op8575 : ¬Curated100Frontier8575 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-8598. The hypotheses imply countable paracompactness. -/
theorem op8598 : ¬Curated100Frontier8598 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : AlexandrovDiscrete X :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-8653. The hypotheses imply paracompactness. -/
theorem op8653 : ¬Curated100Frontier8653 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-9147. The hypotheses imply metacompactness. -/
theorem op9147 : ¬Curated100Frontier9147 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : AlexandrovDiscrete X :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-9179. The hypotheses imply paracompactness. -/
theorem op9179 : ¬Curated100Frontier9179 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : AlexandrovDiscrete X :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-9425. The hypotheses imply paracompactness. -/
theorem op9425 : ¬Curated100Frontier9425 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := sigma
  exact h inferInstance

/-- TBE-OP-9480. The hypotheses imply countable paracompactness. -/
theorem op9480 : ¬Curated100Frontier9480 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := sigma
  exact h inferInstance

/-- TBE-OP-9604. The hypotheses imply countable paracompactness. -/
theorem op9604 : ¬Curated100Frontier9604 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-9824. The hypotheses imply paracompactness. -/
theorem op9824 : ¬Curated100Frontier9824 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-10276. The hypotheses imply metacompactness. -/
theorem op10276 : ¬Curated100Frontier10276 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-10408. The hypotheses imply metacompactness. -/
theorem op10408 : ¬Curated100Frontier10408 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := sigma
  exact h inferInstance

/-- TBE-OP-10550. The hypotheses imply hereditary paracompactness. -/
theorem op10550 : ¬Curated100Frontier10550 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  exact h anti_hereditary

/-- TBE-OP-11071. The hypotheses imply a σ-locally finite base. -/
theorem op11071 : ¬Curated100Frontier11071 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  exact h anti_basis

end

end TopologyByExample.OpenProblems.Solutions.CompactLayers

end _Consolidated_017

-- Source: CompactRefinements.lean
section _Consolidated_018

/-!
# Compact neighbourhoods with compact closure

In a weakly locally compact space, cover by the interiors of compact sets.
A locally finite refinement forces every compact set to have compact closure.
Two successive point-star refinements give a neighbourhood with compact closure
at every point. Both arguments work without separation axioms.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CompactRefinements

open FrontierMined

variable {X : Type} [TopologicalSpace X] [WeaklyLocallyCompactSpace X]

private theorem para [ParacompactSpace X] : LocallyRelativelyCompactSpace X := by
  choose K hk hn using fun x : X ↦ exists_compact_mem_nhds x
  have hcov : ⋃ x, interior (K x) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,mem_interior_iff_mem_nhds.mpr (hn x)⟩
  obtain ⟨ι,V,ho,hv,hf,hr⟩ := ParacompactSpace.locallyFinite_refinement X
    (fun x ↦ interior (K x)) (fun _ ↦ isOpen_interior) hcov
  choose a ha using hr
  apply locallyRelativelyCompactSpace_iff_closed.mpr
  intro x
  refine ⟨closure (K x),Filter.mem_of_superset (hn x) subset_closure,isClosed_closure,?_⟩
  have hfin := hf.finite_nonempty_inter_compact (hk x)
  have hc := hfin.isCompact_biUnion (f := K ∘ a) fun i _ ↦ hk (a i)
  apply hc.of_isClosed_subset isClosed_closure
  intro y hy
  obtain ⟨i,hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, V i by rw [hv]; trivial)
  exact mem_iUnion₂.mpr ⟨i,mem_closure_iff.mp hy (V i) (ho i) hi,interior_subset (ha i hi)⟩

private theorem stars [FullyT4Space X] : LocallyRelativelyCompactSpace X := by
  choose K hk hn using fun x : X ↦ exists_compact_mem_nhds x
  let U (x : X) := interior (K x)
  have hcov : ⋃₀ range U = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨U x,mem_range_self x,mem_interior_iff_mem_nhds.mpr (hn x)⟩
  obtain ⟨V,hv,hvc,hvs⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨x,rfl⟩; exact isOpen_interior) hcov
  obtain ⟨W,hw,hwc,hws⟩ := FullyT4Space.pointStar_refinement V hv hvc
  have hw' (y : X) := mem_sUnion.mp (show y ∈ ⋃₀ W by rw [hwc]; trivial)
  constructor
  intro x
  obtain ⟨A,ha,hx⟩ := hw' x
  obtain ⟨_,⟨p,rfl⟩,hp⟩ := hvs x
  refine ⟨A,hw A ha,hx,(hk p).of_isClosed_subset isClosed_closure ?_⟩
  intro y hy
  obtain ⟨B,hb,hyb⟩ := hw' y
  obtain ⟨z,hzb,hza⟩ := mem_closure_iff.mp hy B (hw B hb) hyb
  obtain ⟨C,hc,hz⟩ := hws z
  exact interior_subset (hp C hc (hz A ha hza hx) (hz B hb hzb hyb))

private theorem hereditary [HereditarilyParacompactSpace X] : LocallyRelativelyCompactSpace X := by
  have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
  exact para

/-- TBE-OP-8432. Local finiteness controls compact closures. -/
public theorem op8432 : ¬ Curated100Frontier8432 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn para

/-- TBE-OP-8682. Local finiteness controls compact closures. -/
public theorem op8682 : ¬ Curated100Frontier8682 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn para

/-- TBE-OP-8950. Two point-star refinements give compact closures. -/
public theorem op8950 : ¬ Curated100Frontier8950 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn stars

/-- TBE-OP-9186. Lindelöfness reduces the cover to a countable one. -/
public theorem op9186 : ¬ Curated100Frontier9186 := by
  rintro ⟨Y, t, h, ⟨s, k⟩, hn⟩
  have : ParacompactSpace Y := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  exact hn para

/-- TBE-OP-9472. Two point-star refinements give compact closures. -/
public theorem op9472 : ¬ Curated100Frontier9472 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn stars

/-- TBE-OP-9693. Two point-star refinements give compact closures. -/
public theorem op9693 : ¬ Curated100Frontier9693 := by
  rintro ⟨Y, t, h, ⟨s, k⟩, hn⟩
  exact hn stars

/-- TBE-OP-9779. Two point-star refinements give compact closures. -/
public theorem op9779 : ¬ Curated100Frontier9779 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn stars

/-- TBE-OP-9780. Apply the paracompact result to the whole space. -/
public theorem op9780 : ¬ Curated100Frontier9780 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-9861. Apply the paracompact result to the whole space. -/
public theorem op9861 : ¬ Curated100Frontier9861 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10055. Local finiteness controls compact closures. -/
public theorem op10055 : ¬ Curated100Frontier10055 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn para

/-- TBE-OP-10328. Apply the paracompact result to the whole space. -/
public theorem op10328 : ¬ Curated100Frontier10328 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10442. Apply the paracompact result to the whole space. -/
public theorem op10442 : ¬ Curated100Frontier10442 := by
  rintro ⟨Y, t, h, ⟨s, k⟩, hn⟩
  exact hn hereditary

end TopologyByExample.OpenProblems.Solutions.CompactRefinements

end _Consolidated_018

-- Source: CorsonCcc.lean
section _Consolidated_019

/-!
# Corson compact spaces with the countable chain condition: three catalogue questions

The catalogue asks whether there is a Corson compact space with the countable chain condition
that is not metrizable (TBE-OP-7198), not perfectly normal (TBE-OP-8437), or not first countable
(TBE-OP-9206). Each of the three catalogue statements is equivalent, by a theorem proved in
Lean, to the existence of a ccc complex on an uncountable set, and so, read in the universe
`ZFSet.{0}`, to the sentence `.not smallPrecaliberSentence` of set theory. That sentence holds
in the constructible model and fails in the library's model of Martin's axiom at `ℵ₁`.

Each certificate below is therefore a statement about that one sentence: it is independent of
ZFC, and it is faithful to the catalogue statement in Lean's own universe of sets.

That the existence of a non-metrizable Corson compact space with the countable chain condition
is equivalent to the failure of Martin's axiom at `ℵ₁` follows from a theorem of Leiderman,
Spadaro and Todorcevic on ccc Corson compacta without a dense metrizable subspace, which uses a
theorem of Todorčević and Veličković. The space of a ccc complex on an uncountable set has a point
that is not a `G_δ`, so it is neither first countable nor perfectly normal; this gives the other
two questions.

## References

* A. Leiderman, S. Spadaro, S. Todorcevic, *Dense metrizable subspaces in powers of Corson
  compacta*, Proc. Amer. Math. Soc. 150 (2022), 3177–3187 (arXiv:2403.15799).
* S. Todorčević, B. Veličković, *Martin's axiom and partitions*, Compositio Math. 63 (1987),
  391–408, Theorem 3.4.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.CorsonCcc

open TopologyByExample.Forcing FrontierMined

/-- Independence certificate for TBE-OP-7198 (a Corson compact space with the countable chain
condition that is not metrizable): the sentence `.not smallPrecaliberSentence` is independent of
ZFC and is faithful to the catalogue statement. -/
def independent7198 : IndependentOfZFC Curated100Frontier7198 :=
  corsonCccNotMetrizableIndependentOfZFC

/-- Independence certificate for TBE-OP-8437 (a Corson compact space with the countable chain
condition that is not perfectly normal): the sentence `.not smallPrecaliberSentence` is
independent of ZFC and is faithful to the catalogue statement. -/
def independent8437 : IndependentOfZFC Curated100Frontier8437 :=
  corsonCccNotPerfectlyNormalIndependentOfZFC

/-- Independence certificate for TBE-OP-9206 (a Corson compact space with the countable chain
condition that is not first countable): the sentence `.not smallPrecaliberSentence` is
independent of ZFC and is faithful to the catalogue statement. -/
def independent9206 : IndependentOfZFC Curated100Frontier9206 :=
  corsonCccNotFirstCountableIndependentOfZFC

/-- The catalogue statements of TBE-OP-7198 and TBE-OP-8437 are equivalent. -/
theorem curated100Frontier7198_iff_8437 : Curated100Frontier7198 ↔ Curated100Frontier8437 :=
  TopologyByExample.CorsonCcc.existsCccComplex_iff_not_metrizableSpace.symm.trans
    TopologyByExample.CorsonCcc.existsCccComplex_iff_not_perfectlyNormalSpace

/-- The catalogue statements of TBE-OP-7198 and TBE-OP-9206 are equivalent. -/
theorem curated100Frontier7198_iff_9206 : Curated100Frontier7198 ↔ Curated100Frontier9206 :=
  TopologyByExample.CorsonCcc.existsCccComplex_iff_not_metrizableSpace.symm.trans
    TopologyByExample.CorsonCcc.existsCccComplex_iff_not_firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.CorsonCcc

end
end _Consolidated_019

-- Source: CorsonCharacter.lean
section _Consolidated_020

/-!
# Homogeneous Corson compacta are first countable

In the Σ-product, order points by extension on the nonzero coordinates.
Compactness gives an upper bound for every chain. At a maximal point
the projection onto its countable support has singleton fibre. Since the
projection is closed, this gives a countable neighbourhood basis there.
Homogeneity transports the basis to every point.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CorsonCharacter

open FrontierMined

variable {X : Type} [TopologicalSpace X]

private theorem maximal {Γ : Type} [CompactSpace X] [Nonempty X]
    {e : X → (Γ → ℝ)} (he : Continuous e) :
    ∃ x : X, ∀ y : X, (∀ i, e x i ≠ 0 → e y i = e x i) → e x = e y := by
  let r := fun x y : X ↦ ∀ i, e x i ≠ 0 → e y i = e x i
  have tr {x y z} (h : r x y) (k : r y z) : r x z :=
    fun i hi ↦ (k i (by rw [h i hi]; exact hi)).trans (h i hi)
  have bound (C : Set X) (hc : IsChain r C) (hn : C.Nonempty) :
      ∃ y, ∀ x ∈ C, r x y := by
    let U := fun x : C ↦ {y | r x.val y}
    have : Nonempty C := ⟨⟨hn.choose,hn.choose_spec⟩⟩
    have hcl (x) : IsClosed (U x) := by
      have h : U x = ⋂ i, ⋂ _ : e x.val i ≠ 0, {y : X | e y i = e x.val i} := by
        ext y
        simp only [U,r,mem_ofPred,mem_iInter]
      rw [h]
      exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
        isClosed_eq ((continuous_apply i).comp he) continuous_const
    have hd : Directed (· ⊇ ·) U := by
      intro x y
      by_cases hxy : x.val = y.val
      · obtain rfl := Subtype.ext hxy
        exact ⟨x,subset_rfl,subset_rfl⟩
      rcases hc x.property y.property hxy with h|h
      · exact ⟨y,fun _ hy ↦ tr h hy,subset_rfl⟩
      · exact ⟨x,subset_rfl,fun _ hx ↦ tr h hx⟩
    obtain ⟨y,hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      U hd (fun x ↦ ⟨x.val,fun _ _ ↦ rfl⟩) (fun i ↦ (hcl i).isCompact) hcl
    exact ⟨y,fun x hx ↦ mem_iInter.mp hy ⟨x,hx⟩⟩
  obtain ⟨x,hx⟩ := exists_maximal_of_nonempty_chains_bounded bound tr
  refine ⟨x,fun y hy ↦ funext fun i ↦ ?_⟩
  by_cases h : e x i = 0
  · by_cases h' : e y i = 0
    · exact h.trans h'.symm
    exact hx y hy i h'
  exact (hy i h).symm

private theorem first [CorsonCompactSpace X] [HomogeneousSpace X] :
    FirstCountableTopology X where
  nhds_generated_countable y := by
    have : Nonempty X := ⟨y⟩
    obtain ⟨hk,_,Γ,e,he,hs⟩ := CorsonCompactSpace.out (X := X)
    obtain ⟨x,hx⟩ := maximal he.continuous
    let S := {i | e x i ≠ 0}
    have : Countable S := hs x
    let f := fun z : X ↦ fun i : S ↦ e z i.val
    have hf : Continuous f := continuous_pi fun _ ↦ (continuous_apply _).comp he.continuous
    have heq : f ⁻¹' {f x} = {x} := by
      ext z
      exact ⟨fun hz ↦ he.injective (hx z (fun i hi ↦ congrFun
        (show f z = f x from hz) ⟨i,hi⟩)).symm, by rintro rfl; rfl⟩
    have hm := hf.isClosedMap.comap_nhds_eq hf (f x)
    rw [heq,nhdsSet_singleton] at hm
    have hg : (𝓝 x).IsCountablyGenerated := by rw [← hm]; infer_instance
    obtain ⟨g,hg'⟩ := HomogeneousSpace.out x y
    rw [← hg',← g.map_nhds_eq]
    infer_instance

private theorem size [CorsonCompactSpace X] [HomogeneousSpace X] : Cardinal.mk X ≤ 𝔠 := by
  obtain ⟨hk,ht,-⟩ := CorsonCompactSpace.out (X := X)
  have : FirstCountableTopology X := first
  exact CompactHausdorff.arhangelskii_firstCountable_compact_t2

/-- TBE-OP-6771. Topological groups are homogeneous. -/
public theorem op6771 : ¬Curated100Frontier6771 := by
  rintro ⟨X,t,hg,hc,hn⟩
  have : BihomogeneousSpace X := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  exact hn first

/-- TBE-OP-7580. First countability follows from a maximal support. -/
public theorem op7580 : ¬Curated100Frontier7580 := by
  rintro ⟨X,t,hc,hh,hn⟩
  exact hn first

/-- TBE-OP-7830. Combine the local bases using Arhangel'skiĭ's cardinal bound. -/
public theorem op7830 : ¬Curated100Frontier7830 := by
  rintro ⟨X,t,hc,hh,hn⟩
  have : FirstCountableTopology X := first
  exact hn (firstCountable_cardAtMostContinuum_weightAtMostContinuum size)

/-- TBE-OP-7956. The cardinality is at most the continuum. -/
public theorem op7956 : ¬Curated100Frontier7956 := by
  rintro ⟨X,t,hc,hh,hn⟩
  exact hn (size.trans (Cardinal.cantor _).le)

end TopologyByExample.OpenProblems.Solutions.CorsonCharacter

end _Consolidated_020

-- Source: CpIntervalPseudocompact/Defs.lean
section _Consolidated_021

/-!
# Shared definitions for the cofinally Polish `C_p(X, [0, 1])` files

* `OmegaFull X`: the space `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`,
  that is, every function from a countable subset of `X` to `[0, 1]` is the restriction of a
  continuous function `X → [0, 1]`. The target is given as a function on all of `X`, of which
  only the values on the countable set matter.
* `angleOf`: the map `[0, 1] → ℝ / 2πℤ`, `x ↦ 2πx`, which wraps the
  interval once around the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.CpIntervalPseudocompact

/-- The space `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`: every function on a countable subset of
`X` extends to a continuous function `X → [0, 1]`. -/
def OmegaFull (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, A.Countable → ∀ s : X → Icc (0 : ℝ) 1,
    ∃ f : OpenProblems.QagtPartQ3.CpUnitInterval X, ∀ x ∈ A, f.val x = s x

/-- The map `[0, 1] → ℝ / 2πℤ` sending `x` to the angle `2πx`. -/
def angleOf (x : Icc (0 : ℝ) 1) : Real.Angle := ((2 * Real.pi * x : ℝ) : Real.Angle)

end TopologyByExample.CpIntervalPseudocompact

end
end
end _Consolidated_021

-- Source: CuratedRefutations/Misc.lean
section _Consolidated_022

/-!
# Compact groups and extremally disconnected submetrizable spaces

A compact space admitting a compatible topological group structure carries a Haar measure, which
is positive on nonempty open sets, so it satisfies the countable chain condition. A Corson compact
space is compact, Hausdorff and Fréchet–Urysohn, hence countably tight; a compact Hausdorff
countably tight space with the countable chain condition has weight at most `𝔠`, and a Corson
compact space of weight at most `𝔠` has at most `𝔠` points. This answers TBE-OP-8585, 7227,
7224 and 7460 negatively.

An extremally disconnected Hausdorff space is sequentially discrete, and a sequentially discrete
submetrizable space is anticompact. This answers TBE-OP-10448 negatively.

None of these uses a set-theoretic hypothesis beyond ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedRefutations.Misc

open FrontierMined CompactHausdorff

/-! ### Compact groups -/

/-- TBE-OP-8585. A compact space admitting a topological group structure satisfies the countable
chain condition. -/
theorem disproved8585 : ¬ Curated100Frontier8585 := by
  rintro ⟨X, _, _, _, h⟩
  exact h compact_admitsGroup_implies_ccc

/-- TBE-OP-7227. A Corson compact space admitting a topological group structure satisfies the
countable chain condition. -/
theorem disproved7227 : ¬ Curated100Frontier7227 := by
  rintro ⟨X, _, _, _, h⟩
  have := corsonCompact_compact (X := X)
  exact h compact_admitsGroup_implies_ccc

/-- TBE-OP-7224. A Corson compact space admitting a topological group structure has weight at
most `𝔠`. -/
theorem disproved7224 : ¬ Curated100Frontier7224 := by
  rintro ⟨X, _, _, _, h⟩
  exact h CorsonCompactGroups.weightAtMostContinuum

/-- TBE-OP-7460. A Corson compact space admitting a topological group structure has at most
`2 ^ 𝔠` points. -/
theorem disproved7460 : ¬ Curated100Frontier7460 := by
  rintro ⟨X, _, _, _, h⟩
  exact h (cardinalityAtMostContinuum_le_two_to_c CorsonCompactGroups.mk_le_continuum)

/-! ### Extremally disconnected submetrizable spaces -/

/-- TBE-OP-10448. An extremally disconnected submetrizable space is anticompact. -/
theorem disproved10448 : ¬ Curated100Frontier10448 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace

end TopologyByExample.OpenProblems.Solutions.CuratedRefutations.Misc

end
end _Consolidated_022
