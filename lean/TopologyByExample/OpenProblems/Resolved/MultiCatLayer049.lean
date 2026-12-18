/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver (adapted portions), David R. MacIver, Lucas Wiman
-/
module

import Mathlib.Data.Nat.Pairing
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.DefinitionBridges
public import TopologyByExample.OpenProblems.DomainProfiles
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.HeDcpo
public import TopologyByExample.Theorems.CofiniteHereditarilySeparable
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.HurewiczSquare.Main
public import TopologyByExample.Theorems.SparseTwin089
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer049`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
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
  simp only [poolPoint, mem_image, Finset.mem_filter, Finset.mem_range, hn, hi.mem_set_image,
      true_and]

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
  have hm : s.F ∪ insert y G ∈ k.K := by simpa only [Finset.union_insert,
      Finset.insert_union] using hg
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
      simp only [hz, Finset.coe_empty, empty_subset]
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
      · simp only [Finset.mem_union, hx.2.1, hy.2.1, or_self, not_false_eq_true]
      · exact (Finset.mem_union.mp hk).elim (hx.2.2 k) (hy.2.2 k)
    · rintro y ⟨h, hF, hs⟩
      simp only [Finset.mem_union, not_or] at hF
      exact ⟨⟨(lt_min_iff.mp h).1, hF.1, fun k hk ↦ hs k (Finset.mem_union_left _ hk)⟩,
        ⟨(lt_min_iff.mp h).2, hF.2, fun k hk ↦ hs k (Finset.mem_union_right _ hk)⟩⟩
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, ⟨height x + 1, ∅, ∅, rfl⟩, ?_⟩
    simp only [basic, Finset.notMem_empty, not_false_eq_true, IsEmpty.forall_iff, implies_true,
        and_self, and_true, mem_ofPred_eq, lt_add_iff_pos_right, zero_lt_one]

/-- Every punctured lower ray is open. -/
theorem isOpen_basic (a : ℚ) (s : Finset Cut) (F : Finset E) :
    IsOpen (basic a s F) := basis.isOpen ⟨a, s, F, rfl⟩

instance instT1Space : T1Space E where
  t1 x := by
    classical
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun y hy ↦
      ⟨_, ?_, isOpen_basic (height y + 1) ∅ {x}, ?_⟩)
    · exact fun z hz ↦ by simpa only [mem_compl_iff, mem_singleton_iff,
        Finset.mem_singleton] using hz.2.1
    · simp_all only [mem_compl_iff, mem_singleton_iff, basic, Finset.mem_singleton,
        Finset.notMem_empty, IsEmpty.forall_iff, implies_true, and_true, mem_ofPred_eq,
        lt_add_iff_pos_right, zero_lt_one, not_false_eq_true, and_self]

private theorem open_ray (a : ℚ) : IsOpen {x | height x < a} := by
  simpa only [basic, Finset.notMem_empty, not_false_eq_true, IsEmpty.forall_iff, implies_true,
      and_self, and_true] using isOpen_basic a ∅ ∅

private theorem open_tail_compl (k : Index) (n : ℕ) : IsOpen (k.tail n)ᶜ := by
  classical
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨_, ?_, isOpen_basic (height x + 1) {(k,n)} ∅, ?_⟩
  · exact fun y hy ↦ hy.2.2 _ (Finset.mem_singleton_self _)
  · simpa only [basic, Finset.notMem_empty, not_false_eq_true, Finset.mem_singleton, branch,
      forall_eq, true_and, mem_ofPred_eq, lt_add_iff_pos_right, zero_lt_one, mem_compl_iff] using hx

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
    have hr : basic b s F \ ⋃₀ B ⊆ ⋃₀ D := by simpa only [sUnion_eq_biUnion,
        sdiff_le_iff] using hcov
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
  simpa only [preimage, hit, one, mem_ofPred_eq, Finset.mem_singleton, exists_eq_left,
      ofPred_mem_eq] using hU

private theorem cont_join : Continuous join := by
  apply (continuous_generateFrom_iff (b := generators)).mpr
  rintro _ ⟨U, hU, rfl⟩
  have he : join ⁻¹' hit U = Prod.fst ⁻¹' hit U ∪ Prod.snd ⁻¹' hit U := by
    ext p
    simp only [hit, preimage_ofPred_eq, join, Finset.mem_union, or_and_right, exists_or,
        mem_ofPred_eq, mem_union]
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
        simpa only [mem_univ, hit, and_true, mem_ofPred_eq, true_iff, Finset.Nonempty] using A.ne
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

-- Source: BoxAndShiftImplications.lean
section _Consolidated_002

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
        simpa only [mem_ofPred_eq, ↓reduceIte] using hf i (mem_univ i)
  let : T2Space X := by
    constructor
    intro f g hfg
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hfg
    obtain ⟨U, V, ho, hv, hf, hg, hd⟩ := t2_separation hi
    exact ⟨_, _, liftOpen i U ho, liftOpen i V hv, hf, hg, hd.preimage (fun f : X ↦ f i)⟩
  exact inferInstanceAs (NormalSpace X)

end TopologyByExample.OpenProblems.Solutions.BoxAndShiftImplications

end _Consolidated_002

-- Source: CdhCofinite.lean
section _Consolidated_003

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

end _Consolidated_003

-- Source: CompactCompletelyNormalFrontier.lean
section _Consolidated_004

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

end _Consolidated_004

-- Source: DimHereditary.lean
section _Consolidated_005

/-!
# Heredity from Gδ subspaces

A countable family of disjoint closed pairs in a subspace extends to a countable family of
disjoint closed pairs in a larger Gδ subspace. To obtain the larger subspace, remove the
intersections of the ambient closures of the two members of each pair.

This proves the Gδ-heredity criteria for weak infinite-dimensionality and for w-m-C spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.CoverTests

open Opit2Ch57To70

variable {X : Type} [TopologicalSpace X]

private def extendClosed {S G : Set X} (F : Set S) : Set G :=
  (Subtype.val : G → X) ⁻¹' closure ((Subtype.val : S → X) '' F)

private theorem isClosed_extendClosed {S G : Set X} (F : Set S) :
    IsClosed (extendClosed (G := G) F) :=
  isClosed_closure.preimage continuous_subtypeVal

private theorem preimage_extendClosed {S G : Set X} (hSG : S ⊆ G) {F : Set S}
    (hF : IsClosed F) : (inclusion hSG) ⁻¹' extendClosed F = F :=
  (IsEmbedding.subtypeVal.closure_eq_preimage_closure_image F).symm.trans hF.closure_eq

private theorem exists_gdelta_separating_pairs {S : Set X} {ι : Type} [Countable ι]
    (A B : ι → Set S)
    (hAB : ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) :
    ∃ G : Set X, IsGδ G ∧ S ⊆ G ∧ ∀ i, Disjoint (extendClosed (G := G) (A i))
      (extendClosed (G := G) (B i)) := by
  let C (F : Set S) : Set X := closure (Subtype.val '' F)
  let G := ⋂ i, (C (A i) ∩ C (B i))ᶜ
  refine ⟨G, IsGδ.iInter_of_isOpen (fun _ ↦ (isClosed_closure.inter isClosed_closure).isOpen_compl),
    ?_, ?_⟩
  · intro x hx
    refine mem_iInter.mpr fun i hmem ↦ ?_
    obtain ⟨ha, hb, hd⟩ := hAB i
    have hxA : (⟨x, hx⟩ : S) ∈ A i :=
      ha.closure_eq ▸ (IsEmbedding.subtypeVal.closure_eq_preimage_closure_image (A i)).symm ▸ hmem.1
    have hxB : (⟨x, hx⟩ : S) ∈ B i :=
      hb.closure_eq ▸ (IsEmbedding.subtypeVal.closure_eq_preimage_closure_image (B i)).symm ▸ hmem.2
    exact Set.disjoint_left.mp hd hxA hxB
  · intro i
    exact Set.disjoint_left.mpr fun x hxA hxB ↦ (mem_iInter.mp x.property i) ⟨hxA, hxB⟩

/-- TBE-OP-4489. Weak infinite-dimensionality of every Gδ subspace implies the same property
for every subspace. -/
theorem tbe_op_4489 : QagtPartQ1.FedorchukGDeltaWidImpliesHereditarilyWid := by
  intro X _ _ _ H S A B hAB
  obtain ⟨G, hG, hSG, hd⟩ := exists_gdelta_separating_pairs A B hAB
  let e := inclusion hSG
  obtain ⟨U, V, hUV, hcov⟩ := H G hG (fun n ↦ extendClosed (A n)) (fun n ↦ extendClosed (B n))
    (fun n ↦ ⟨isClosed_extendClosed (A n), isClosed_extendClosed (B n), hd n⟩)
  refine ⟨fun n ↦ e ⁻¹' U n, fun n ↦ e ⁻¹' V n, ?_, ?_⟩
  · intro n
    obtain ⟨hu, hv, huv, ha, hb⟩ := hUV n
    refine ⟨hu.preimage (continuous_inclusion hSG), hv.preimage (continuous_inclusion hSG),
      huv.preimage e, ?_, ?_⟩
    · simpa only [e, preimage_extendClosed hSG (hAB n).1] using preimage_mono (f := e) ha
    · simpa only [e, preimage_extendClosed hSG (hAB n).2.1] using preimage_mono (f := e) hb
  · apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    apply eq_empty_iff_forall_notMem.mp hcov (e x)
    exact mem_iInter.mpr fun n ↦ mem_iInter.mp hx n

/-- TBE-OP-4678. In a hereditarily normal T₁ space, the w-m-C property is hereditary
if it holds for each Gδ subspace. -/
theorem tbe_op_4678 : FedorchukGDeltaHereditaryWeakMC := by
  classical
  intro m _ X _ hcn ht H S
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Φ hΦ hess
  have (n : ℕ) : Finite (Φ n) := (hΦ n).2.2.1.to_subtype
  let I := Σ n : ℕ, {p : Φ n × Φ n // p.1 ≠ p.2}
  let A (i : I) : Set S := i.2.val.1.val
  let B (i : I) : Set S := i.2.val.2.val
  have hAB (i : I) : IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i) := by
    refine ⟨(hΦ i.1).1 _ i.2.val.1.property, (hΦ i.1).1 _ i.2.val.2.property, ?_⟩
    exact (hΦ i.1).2.1 i.2.val.1.property i.2.val.2.property
      (fun he ↦ i.2.property (Subtype.ext he))
  obtain ⟨G, hG, hSG, hd⟩ := exists_gdelta_separating_pairs A B hAB
  let e := inclusion hSG
  let c : Set S → Set G := extendClosed
  let Ψ (n : ℕ) : Set (Set G) := c '' Φ n
  have hΨ (n : ℕ) : (∀ F ∈ Ψ n, IsClosed F) ∧ (Ψ n).PairwiseDisjoint id ∧
      (Ψ n).Finite ∧ (Ψ n).ncard ≤ m := by
    refine ⟨?_, ?_, (hΦ n).2.2.1.image c, (ncard_image_le (hΦ n).2.2.1).trans (hΦ n).2.2.2⟩
    · rintro _ ⟨F, _, rfl⟩
      exact isClosed_extendClosed F
    · rintro _ ⟨F, hF, rfl⟩ _ ⟨K, hK, rfl⟩ hne
      exact hd ⟨n, ⟨(⟨F, hF⟩, ⟨K, hK⟩), fun he ↦ hne (congrArg (c ∘ Subtype.val) he)⟩⟩
  have hΨne : ∃ n, (Ψ n).Nonempty := by
    obtain ⟨n, hn⟩ := hess.1
    exact ⟨n, hn.image c⟩
  have hex : ∃ O : ℕ → Set G → Set G,
      (∀ n, (∀ F ∈ Ψ n, IsOpen (O n F) ∧ F ⊆ O n F) ∧ (Ψ n).PairwiseDisjoint (O n)) ∧
      ⋃ n, ⋃ F ∈ Ψ n, O n F = univ := by
    by_contra hno
    exact (H G hG).2.2 Ψ hΨ ⟨hΨne, hno⟩
  obtain ⟨O, hO, hcov⟩ := hex
  apply hess.2
  refine ⟨fun n F ↦ e ⁻¹' O n (c F), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · intro F hF
    have ho := (hO n).1 _ (mem_image_of_mem c hF)
    refine ⟨ho.1.preimage (continuous_inclusion hSG), ?_⟩
    simpa only [e, c, preimage_extendClosed hSG ((hΦ n).1 F hF)] using
      preimage_mono (f := e) ho.2
  · intro F hF K hK hne
    have hne' : c F ≠ c K := by
      intro he
      apply hne
      rw [← preimage_extendClosed hSG ((hΦ n).1 F hF),
        ← preimage_extendClosed hSG ((hΦ n).1 K hK)]
      exact congrArg (fun W ↦ e ⁻¹' W) he
    exact ((hO n).2 (mem_image_of_mem c hF) (mem_image_of_mem c hK) hne').preimage e
  · apply eq_univ_of_forall
    intro x
    have hx : e x ∈ ⋃ n, ⋃ F ∈ Ψ n, O n F := hcov ▸ mem_univ _
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨_, ⟨F, hF, rfl⟩, hxF⟩ := mem_iUnion₂.mp hn
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨F, hF, hxF⟩⟩

/-- A disjoint expansion for a sequence with prescribed row sizes. Indices are
retained even when several closed sets in one row are empty. -/
def ExpandsIndexed (k : ℕ → ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ F : ∀ n, Fin (k n) → Set X, (∀ n i, IsClosed (F n i)) →
    (∀ n, Pairwise fun i j ↦ Disjoint (F n i) (F n j)) →
    ∃ O : ∀ n, Fin (k n) → Set X, (∀ n i, IsOpen (O n i) ∧ F n i ⊆ O n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (O n i) (O n j)) ∧
      ∀ x, ∃ n i, x ∈ O n i

/-- The same heredity statement holds for the indexed closed systems in Fedorchuk's
Definition 1.12. It works for each sequence of row sizes separately. -/
theorem expandsIndexed_of_gdelta (k : ℕ → ℕ)
    (h : ∀ G : Set X, IsGδ G → ExpandsIndexed k G) (S : Set X) : ExpandsIndexed k S := by
  intro F hf hd
  let I := Σ n : ℕ, {p : Fin (k n) × Fin (k n) // p.1 ≠ p.2}
  let A (i : I) := F i.1 i.2.val.1
  let B (i : I) := F i.1 i.2.val.2
  obtain ⟨G, hg, hsg, hd'⟩ := exists_gdelta_separating_pairs A B fun i ↦
    ⟨hf _ _, hf _ _, hd _ i.2.property⟩
  obtain ⟨O, ho, hdis, hc⟩ := h G hg (fun n i ↦ extendClosed (F n i))
    (fun _ _ ↦ isClosed_extendClosed _)
    (fun n i j hij ↦ hd' ⟨n, ⟨(i, j), hij⟩⟩)
  refine ⟨fun n i ↦ inclusion hsg ⁻¹' O n i, ?_,
    fun n _ _ hij ↦ (hdis n hij).preimage _, fun x ↦ hc (inclusion hsg x)⟩
  intro n i
  refine ⟨(ho n i).1.preimage (continuous_inclusion hsg), ?_⟩
  simpa only [preimage_extendClosed hsg (hf n i)] using
    preimage_mono (f := inclusion hsg) (ho n i).2

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_005

-- Source: ExploitAudit/RestatementDuplicates.lean
section _Consolidated_006

/-!
# Duplicates created by stating conditional problems plainly

Several catalogue problems were posed in their sources under an extra set-theoretic hypothesis
and are now stated without it. Each theorem below shows that such a statement is the same
proposition as another catalogue problem (or its negation).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.RestatementDuplicates

open TopologyByExample.OpenProblems

/-- TBE-OP-1715 is TBE-OP-0266: every productively Lindelöf metrizable space is σ-compact. -/
theorem tallDominating_iff_tallProductivelyLindelof :
    QagtPartQ1.TallDominatingAlephOneImpliesProductivelyLindelofSigmaCompact ↔
      QagtPartQ1.TallProductivelyLindelofMetrizableIsSigmaCompact :=
  Iff.rfl

/-- TBE-OP-1087 is TBE-OP-0305: `C_p(X)` is `ψ`-separable for every Tychonoff `X`. -/
theorem tkachukGchGeneral_iff_tkachukGeneral :
    QagtPartQ3.TkachukGchCpPsiSeparableGeneral ↔ QagtPartQ3.TkachukCpPsiSeparableGeneral :=
  Iff.rfl

/-- TBE-OP-3162 is TBE-OP-0438: `C_p(K)` is `ψ`-separable for every compact Hausdorff `K`. -/
theorem tkachukGchCompact_iff_tkachukCompact :
    QagtPartQ3.TkachukGchCpCompactPsiSeparable ↔ QagtPartQ3.TkachukCpCompactPsiSeparable :=
  Iff.rfl

/-- TBE-OP-4519 is TBE-OP-2178: `Split(Λ, Λ)` is preserved by unions of two sets of reals. -/
theorem splitLambdaLambdaAdditive_iff_spmCh :
    SelectionAndReals.SplitLambdaLambdaAdditive ↔
      SpmAndArxivSurveys.SpmChSplitLambdaLambdaFiniteUnion :=
  Iff.rfl

/-- TBE-OP-2588 is TBE-OP-1291: some compact Hausdorff sequential space has sequential order
greater than `4`. -/
theorem beqC_iff_zfcCompactSequentialOrder :
    RecentProgress3Part1.BeqCCompactSequentialOrderGtFour ↔
      RecentProgress3Part1.ZfcCompactSequentialOrderGtFour :=
  Iff.rfl

/-- TBE-OP-0753 is TBE-OP-0099: a locally compact Dowker space exists. -/
theorem chLocallyCompactDowker_iff_locallyCompactDowker :
    SetTheoreticFlagship.ChImpliesLocallyCompactDowker ↔
      SetTheoreticFlagship.LocallyCompactDowkerSpaceZfc :=
  Iff.rfl

/-- TBE-OP-3000 is the negation of TBE-OP-2557: there are two `P_𝔠`-points of `ω*` with no
autohomeomorphism taking one to the other exactly when not every pair of `P_𝔠`-points is so
related. -/
theorem twoNonAutohomeoPcPoints_iff_not_pcPointsAutohomeo :
    EncyclopediaAndHandbook.MaImpliesTwoNonAutohomeoPcPointsOmegaStar ↔
      ¬ Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo := by
  unfold EncyclopediaAndHandbook.MaImpliesTwoNonAutohomeoPcPointsOmegaStar
    Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo
  simp only [not_forall, not_exists, exists_prop]

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.RestatementDuplicates

end

end _Consolidated_006

-- Source: HeSolutions.lean
section _Consolidated_007

/-!
# A locally compact non-sober Scott dcpo for TBE-OP-1414 and TBE-OP-5124

Both results use a variant of Zhengmao He's construction in
*A locally compact dcpo is not Scott sober*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HeSolutions

open FrontierMined SpmAndArxivSurveys

/-- TBE-OP-1414: local compactness does not imply sobriety for a Scott dcpo. -/
theorem op1414 : ¬ XuZhaoLocallyCompactScottSober := by
  intro h
  apply HeDcpo.not_soberSpace
  apply ScottBool.isSoberSpace_iff_soberSpace.mp
  refine h HeDcpo inferInstance ?_ ?_ inferInstance
  · intro D hn hd
    obtain ⟨z,hz,_⟩ := HeDcpo.complete D hn hd
    exact ⟨z,hz⟩
  · intro U
    exact ⟨fun hu ↦ ⟨fun _ hx _ hxy ↦ hu.1 hxy hx,hu.2⟩,
      fun hu ↦ ⟨fun _ _ hxy hx ↦ hu.1 _ hx _ hxy,hu.2⟩⟩

/-- TBE-OP-5124: the same counterexample in the intrinsic specialization order. -/
theorem op5124 :
    NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact :=
  ⟨HeDcpo, inferInstance, inferInstance, inferInstance, inferInstance, HeDcpo.not_soberSpace,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.HeSolutions

end

end _Consolidated_007

-- Source: TbeOp1771.lean
section _Consolidated_008

/-!
# A Hurewicz set whose square is Menger and fails the Hurewicz property

The construction is
`TopologyByExample.HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz`; this file
restates it with the catalogue's covering properties. This answers Samet and Tsaban,
SPM Bulletin 18, Problem 3.4 (https://arxiv.org/abs/math/0609401).

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1771

private theorem cat_menger {Z : Type} [TopologicalSpace Z] :
    OpenProblems.IsMengerSpace Z ↔ Menger Z := by
  classical
  constructor
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    refine ⟨fun n ↦ (hF n).1.toFinset, ?_, ?_⟩
    · simpa only [Set.Finite.coe_toFinset] using fun n ↦ (hF n).2
    · simpa only [Set.Finite.coe_toFinset] using hcover
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hcover⟩

/-- Under CH a Hurewicz set of reals can have a Menger square that fails the Hurewicz property. -/
theorem ch_hurewicz_square_menger_not_hurewicz :
    OpenProblems.SpmAndArxivSurveys.SpmChHurewiczSquareMengerNotHurewicz := by
  intro hCH
  obtain ⟨S, hS, hM, hn⟩ := HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz hCH
  exact ⟨S, OpenProblems.isHurewiczSpace_iff_hurewicz.mpr hS, cat_menger.mpr hM,
    fun h ↦ hn (OpenProblems.isHurewiczSpace_iff_hurewicz.mp h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1771

end

end _Consolidated_008

-- Source: TwoPoles.lean
section _Consolidated_009

/-!
# The one-point Lindelöf extension of a discrete space with its limit point doubled

Isolate all reals except 0 and 1. At either of these two points take the
cocountable neighbourhoods. The space is a T₁ P-space, so its compact sets
are finite, but the two poles cannot be separated. Every space with only
finitely many nonisolated points is hereditarily paracompact.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TwoPoles

open FrontierMined

private theorem para {Y : Type} [TopologicalSpace Y] {P : Set Y}
    (hf : P.Finite) (hi : ∀ y ∉ P, IsOpen ({y} : Set Y)) : ParacompactSpace Y := by
  classical
  refine ⟨fun ι U ho hcov ↦ ?_⟩
  choose a ha using fun y : Y ↦ mem_iUnion.mp (show y ∈ ⋃ i, U i by rw [hcov]; trivial)
  let V := ⋃ y ∈ P, U (a y)
  let F (y : Y) := if y ∈ P then U (a y) else if y ∈ V then ∅ else {y}
  have hsub (y : Y) : F y ⊆ U (a y) := by
    unfold F
    split_ifs <;> simp [ha]
  have hp : P ⊆ V := fun y hy ↦ mem_iUnion₂.mpr ⟨y,hy,ha y⟩
  have hv : IsOpen V := isOpen_biUnion fun _ _ ↦ ho _
  refine ⟨Y,F,?_,?_,?_,fun y ↦ ⟨_, hsub y⟩⟩
  · intro y
    unfold F
    split_ifs with hy
    · exact ho _
    · exact isOpen_empty
    · exact hi y hy
  · apply eq_univ_of_forall
    intro y
    by_cases h : y ∈ V
    · obtain ⟨z,hz,h⟩ := mem_iUnion₂.mp h
      exact mem_iUnion.mpr ⟨z,by simpa [F,hz] using h⟩
    · exact mem_iUnion.mpr ⟨y,by simp [F,mt (@hp y) h,h]⟩
  · intro y
    by_cases h : y ∈ V
    · refine ⟨V,hv.mem_nhds h,hf.subset ?_⟩
      rintro z ⟨x,hx,hv⟩
      by_contra hz
      by_cases h' : z ∈ V
      · simp [F,hz,h'] at hx
      · have he : x = z := by simpa [F,hz,h'] using hx
        exact h' (he ▸ hv)
    · refine ⟨{y},(hi y (mt (@hp y) h)).mem_nhds rfl,(hf.insert y).subset ?_⟩
      rintro z ⟨x,hx,(rfl : x = y)⟩
      by_cases hz : z ∈ P
      · exact Or.inr hz
      by_cases h' : z ∈ V
      · simp only [hz, ↓reduceIte, h', mem_empty_iff_false, F] at hx
      · exact Or.inl (show x = z by simpa [F,hz,h'] using hx).symm

private theorem hereditary {Y : Type} [TopologicalSpace Y] {P : Set Y}
    (hf : P.Finite) (hi : ∀ y ∉ P, IsOpen ({y} : Set Y)) :
    HereditarilyParacompactSpace Y := by
  refine ⟨fun S ↦ para (hf.preimage
    (show InjOn (Subtype.val : S → Y) _ from Subtype.val_injective.injOn)) ?_⟩
  intro x hx
  convert (hi x hx).preimage (continuous_subtypeVal (p := (· ∈ S))) using 1
  ext y
  exact (Subtype.val_injective.eq_iff).symm

private def X := ℝ

private def a : X := (0 : ℝ)
private def b : X := (1 : ℝ)
private def P : Set X := {a,b}
private theorem ne : a ≠ b := zero_ne_one (α := ℝ)

private instance : Uncountable X := inferInstanceAs (Uncountable ℝ)

private instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ P, x ∈ U → Uᶜ.Countable
  isOpen_univ := by simp only [mem_univ, compl_univ, countable_empty, imp_self, implies_true]
  isOpen_inter U V hu hv x hx h := by
    rw [compl_inter]
    exact (hu x hx h.1).union (hv x hx h.2)
  isOpen_sUnion F hF x hx h := by
    obtain ⟨U,hu,hx'⟩ := h
    exact (hF U hu x hx hx').mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

private theorem isolated (x : X) (hx : x ∉ P) : IsOpen ({x} : Set X) :=
  fun _ h (he : _ = x) ↦ (hx (he ▸ h)).elim

private theorem closed {A : Set X} (h : A.Countable) : IsClosed A :=
  isOpen_compl_iff.mp (fun _ _ _ ↦ by simpa using h)

private instance : T1Space X := ⟨fun _ ↦ closed (countable_singleton _)⟩

private instance : HereditarilyParacompactSpace X :=
  hereditary (show P.Finite by simp [P]) isolated

private instance : PSpace X := by
  constructor
  intro U hu
  obtain ⟨s,ho,rfl⟩ := hu.eq_iInter_nat
  intro x hx h
  rw [compl_iInter]
  exact countable_iUnion fun n ↦ ho n x hx (mem_iInter.mp h n)

private instance : AnticompactSpace X := anticompactSpace_of_pSpace_of_t1Space

private instance : KCSquare X := kcSquare_of_t1Space_of_anticompactSpace

private instance : KCSpace X := kcSpace_of_kcSquare

private instance : SequentiallyDiscreteSpace X := by
  constructor
  intro u x h
  have hc : IsClosed (range u \ {x}) := closed ((countable_range u).mono sdiff_subset)
  filter_upwards [h.eventually (hc.isOpen_compl.eventually_mem (by simp))] with n hn
  exact by_contradiction fun he ↦ hn ⟨mem_range_self _,he⟩

private instance : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : S ⊆ P
  · obtain ⟨x,hx⟩ := hs
    have hc : IsClosed (S \ {x}) := closed (((show P.Finite by simp [P]).subset h).countable.mono
      sdiff_subset)
    exact ⟨x,hx,_,hc.isOpen_compl.mem_nhds (by simp),by grind⟩
  obtain ⟨y,hy,hn⟩ := not_subset.mp h
  exact ⟨y,hy,_,(isolated y hn).mem_nhds rfl,inter_subset_left⟩

private theorem inseparable_poles {U : Set X} (ho : IsOpen U) (ha : a ∈ U) :
    b ∈ closure U := by
  apply mem_closure_iff.mpr
  intro V hv hb
  have hc : (V ∩ U)ᶜ.Countable := by
    rw [compl_inter]
    exact (hv b (by simp [P]) hb).union (ho a (by simp [P]) ha)
  by_contra h
  rw [not_nonempty_iff_eq_empty.mp h,compl_empty] at hc
  exact not_countable_univ hc

private theorem not_t2 : ¬ T2Space X := by
  intro h
  obtain ⟨U,V,hu,hv,ha,hb,hd⟩ := t2_separation ne
  exact (not_disjoint_iff_nonempty_inter.mpr
    (mem_closure_iff.mp (inseparable_poles hu ha) V hv hb)) hd.symm

private theorem not_normal : ¬ NormalSpace X := fun _ ↦ not_t2 inferInstance

private theorem not_realcompact : ¬ RealcompactSpace X :=
  fun h ↦ not_t2 h.isClosedEmbedding_realEvaluation.isEmbedding.t2Space

private theorem not_semiregular : ¬ SemiregularSpace X := by
  intro h
  obtain ⟨U,hr,ha,hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show a ∈ ({b}ᶜ : Set X) from ne) isClosed_singleton.isOpen_compl
  have hu := h.isTopologicalBasis.isOpen hr
  have he : interior (closure U) = U := hr
  have ho : IsOpen (closure U) := by
    intro _ _ _
    exact (hu a (by simp [P]) ha).mono (compl_subset_compl.mpr subset_closure)
  exact hsub ((ho.interior_eq.symm.trans he) ▸ inseparable_poles hu ha) rfl

private theorem not_zero : ¬ ZeroDimensionalSpace X := by
  intro h
  obtain ⟨U,hu,ha,hsub⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp h).exists_subset_of_mem_open
      (show a ∈ ({b}ᶜ : Set X) from ne) isClosed_singleton.isOpen_compl
  exact hsub (hu.isClosed.closure_eq ▸ inseparable_poles hu.isOpen ha) rfl

/-- TBE-OP-7205. KC holds because all compact sets are finite. -/
public theorem op7205 : Curated100Frontier7205 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-7307. The square is KC but the poles cannot be separated. -/
public theorem op7307 : Curated100Frontier7307 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-7448. A convergent sequence is eventually constant. -/
public theorem op7448 : Curated100Frontier7448 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_t2⟩

/-- TBE-OP-7467. Every realcompact space is Hausdorff. -/
public theorem op7467 : Curated100Frontier7467 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7472. Even KC of the square does not yield realcompactness. -/
public theorem op7472 : Curated100Frontier7472 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7753. The poles obstruct a real embedding. -/
public theorem op7753 : Curated100Frontier7753 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-8361. Clopen sets cannot separate the two poles. -/
public theorem op8361 : Curated100Frontier8361 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_t2 inferInstance⟩

/-- TBE-OP-8505. Regular open sets cannot separate the poles. -/
public theorem op8505 : Curated100Frontier8505 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_semiregular⟩

/-- TBE-OP-8703. No clopen basis exists at either pole. -/
public theorem op8703 : Curated100Frontier8703 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_zero⟩

/-- TBE-OP-9035. The closure of every neighbourhood of a pole is open. -/
public theorem op9035 : Curated100Frontier9035 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_semiregular⟩

/-- TBE-OP-9208. Semiregularity fails despite sequential discreteness. -/
public theorem op9208 : Curated100Frontier9208 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_semiregular⟩

/-- TBE-OP-11124. This scattered T₁ P-space is totally disconnected. -/
public theorem op11124 : Curated100Frontier11124 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TwoPoles

end _Consolidated_009

-- Source: WeakDimension/Finite.lean
section _Consolidated_010

/-!
# Finite-dimensional fibers and weak infinite-dimensionality

Compact metrizable spaces of finite covering dimension are countable-dimensional and therefore
weakly infinite-dimensional. Thus the map question for weakly infinite-dimensional fibers
implies the question for finite-dimensional fibers, which in turn implies the question for
zero-dimensional fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The two open neighborhoods determine their separating partition, and conversely each
partition comes with two such neighborhoods. -/
theorem weak_iff_partitions :
    IsWeaklyInfiniteDimensional X ↔
      ∀ A B : ℕ → Set X,
        (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
        ∃ L : ℕ → Set X, (⋂ n, L n = ∅) ∧
          ∀ n, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
            A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ := by
  constructor
  · intro h A B hab
    obtain ⟨U, V, hUV, hcov⟩ := h A B hab
    refine ⟨fun n ↦ (U n ∪ V n)ᶜ, hcov, fun n ↦ ?_⟩
    obtain ⟨hu, hv, hd, ha, hb⟩ := hUV n
    exact ⟨U n, V n, hu, hv, hd, ha, hb, (compl_compl _).symm⟩
  · intro h A B hab
    obtain ⟨L, hcov, hL⟩ := h A B hab
    choose U V hu hv hd ha hb hUV using hL
    refine ⟨U, V, fun n ↦ ⟨hu n, hv n, hd n, ha n, hb n⟩, ?_⟩
    simpa only [hUV, compl_compl] using hcov

/-- The formulations by open neighborhoods and by closed partitions agree. -/
theorem weak_iff_weaklyInfiniteDimensionalSpace :
    IsWeaklyInfiniteDimensional X ↔ WeaklyInfiniteDimensionalSpace X := by
  rw [weak_iff_partitions]
  constructor
  · intro h
    refine ⟨fun A B hab ↦ ?_⟩
    obtain ⟨L, hcov, hL⟩ := h A B hab
    refine ⟨L, fun n ↦ ?_, hcov⟩
    obtain ⟨U, V, hu, hv, hd, ha, hb, he⟩ := hL n
    have hclosed : IsClosed (L n) := by
      rw [← compl_compl (L n), ← he]
      exact (hu.union hv).isClosed_compl
    exact ⟨hclosed, U, V, hu, hv, hd, ha, hb, he⟩
  · intro h A B hab
    obtain ⟨L, hL, hcov⟩ := h.out A B hab
    exact ⟨L, hcov, fun n ↦ (hL n).2⟩

/-- Weak infinite-dimensionality is invariant under homeomorphisms. -/
theorem weak_iff_of_homeomorph {Y : Type*} [TopologicalSpace Y] (e : X ≃ₜ Y) :
    IsWeaklyInfiniteDimensional X ↔ IsWeaklyInfiniteDimensional Y := by
  rw [weak_iff_weaklyInfiniteDimensionalSpace, weak_iff_weaklyInfiniteDimensionalSpace]
  exact TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff e

/-- A compact metrizable space with finite covering dimension is weakly infinite-dimensional. -/
theorem weak_of_coveringDimLe [CompactSpace X] [MetrizableSpace X] {d : ℕ}
    (hd : CoveringDimLe d X) : IsWeaklyInfiniteDimensional X := by
  have : FiniteDimensionalSpace X :=
    ⟨d, Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe hd⟩
  have : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact weak_iff_weaklyInfiniteDimensionalSpace.mpr
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-0253 implies TBE-OP-3375, since each finite-dimensional fiber is compact,
metrizable and hence weakly infinite-dimensional. -/
theorem tbe_op_0253_implies_3375
    (h : RecentProgress2.PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid) :
    QagtPartQ1.FedorchukFiniteDimMapOntoWidCompactum := by
  intro X Y _ _ f hcX hmX hcY hmY hf hdim hw
  refine h X Y f hcX hmX hcY hmY hf hw fun y ↦ ?_
  have : CompactSpace ↥(f ⁻¹' {y}) :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hf).isCompact)
  obtain ⟨d, hd⟩ := hdim y
  exact weak_of_coveringDimLe hd

/-- TBE-OP-3375 implies TBE-OP-0699 by taking the dimension bound of every fiber to be zero. -/
theorem tbe_op_3375_implies_0699
    (h : QagtPartQ1.FedorchukFiniteDimMapOntoWidCompactum) :
    ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim := by
  intro X Y _ _ hcX hmX hcY hmY f hf _ hdim hw
  exact weak_iff_partitions.mp
    (h X Y f hcX hmX hcY hmY hf (fun y ↦ ⟨0, hdim y⟩) (weak_iff_partitions.mpr hw))

private def fst_fiberHomeomorph {Y : Type*} [TopologicalSpace Y] (x : X) :
    ↥(Prod.fst ⁻¹' {x} : Set (X × Y)) ≃ₜ Y where
  toFun p := p.val.2
  invFun y := ⟨(x, y), rfl⟩
  left_inv p := Subtype.ext (Prod.ext (mem_singleton_iff.mp p.property).symm rfl)
  right_inv _ := rfl
  continuous_toFun := continuous_snd.comp continuous_subtypeVal
  continuous_invFun := (continuous_const.prodMk continuous_id).subtype_mk _

/-- TBE-OP-0253 implies TBE-OP-0086 by applying it to the first projection. -/
theorem tbe_op_0253_implies_0086
    (h : RecentProgress2.PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid) :
    ContinuaAndDimension.ProductWeaklyInfiniteDimCompacta := by
  intro X Y _ _ hcX hmX hcY hmY hx hy
  apply weak_iff_partitions.mp
  refine h (X × Y) X Prod.fst inferInstance inferInstance hcX hmX continuous_fst
    (weak_iff_partitions.mpr hx) fun x ↦ ?_
  exact (weak_iff_of_homeomorph (fst_fiberHomeomorph x)).mpr (weak_iff_partitions.mpr hy)

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_010
