/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver (adapted portions)
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.Linarith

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

namespace TopologyByExample.AdaptiveCoreCompact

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
private def basic (a : ℚ) (s : Finset Cut) (F : Finset E) : Set E :=
  {x | height x < a ∧ x ∉ F ∧ ∀ k ∈ s, x ∉ branch k}

private instance : TopologicalSpace E :=
  generateFrom {U | ∃ a s F, U = basic a s F}

/-- The punctured lower rays form a basis. -/
private theorem basis : IsTopologicalBasis {U | ∃ a s F, U = basic a s F} := by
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
private theorem isOpen_basic (a : ℚ) (s : Finset Cut) (F : Finset E) :
    IsOpen (basic a s F) := basis.isOpen ⟨a, s, F, rfl⟩

private instance instT1Space : T1Space E where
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

private instance instCoreCompactSpace : CoreCompactSpace E where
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

/-- A coherent core-compact space with no compact neighborhood of a singleton. -/
theorem exists_coherent_coreCompact_not_weaklyLocallyCompact :
    ∃ (W : Type) (_ : TopologicalSpace W),
      CoherentSpace W ∧ CoreCompactSpace W ∧ ¬ WeaklyLocallyCompactSpace W :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- The non-Tᴅ, noncompact, non-Baire domain profile. -/
theorem exists_nonTD_nonCompact_nonBaire :
    ∃ (W : Type) (_ : TopologicalSpace W),
      T0Space W ∧ ¬ TDSpace W ∧ CoreCompactSpace W ∧ ¬ CompactSpace W ∧
      ¬ LocallyCompactSpace W ∧ CoherentSpace W ∧ Countable W ∧
      ¬ FirstCountableTopology W ∧ ¬ BaireSpace W ∧ ¬ DSpace W ∧
      ¬ ScottTopologySpace W ∧ ¬ SecondCountableTopology W :=
  ⟨Z, inferInstance, inferInstance, not_tdZ, inferInstance, not_compactZ,
    obsZ.notLocal, inferInstance, inferInstance, obsZ.notFirst,
    not_baireZ, obsZ.notD, obsZ.notScott, obsZ.notSecond⟩

/-- The non-Tᴅ, noncompact, Baire domain profile. -/
theorem exists_nonTD_nonCompact_baire :
    ∃ (W : Type) (_ : TopologicalSpace W),
      T0Space W ∧ ¬ TDSpace W ∧ CoreCompactSpace W ∧ ¬ CompactSpace W ∧
      ¬ LocallyCompactSpace W ∧ CoherentSpace W ∧ Countable W ∧
      ¬ FirstCountableTopology W ∧ BaireSpace W ∧ ¬ DSpace W ∧
      ¬ ScottTopologySpace W ∧ ¬ SecondCountableTopology W :=
  ⟨ClosedExtension Z, inferInstance, inferInstance,
    fun e ↦ not_tdZ (ClosedExtension.tdSpace_iff.mp e),
    inferInstance, fun e ↦ not_compactZ (ClosedExtension.compactSpace_iff.mp e),
    obsZ.closedExt.notLocal, inferInstance, inferInstance, obsZ.closedExt.notFirst,
    inferInstance, obsZ.closedExt.notD, obsZ.closedExt.notScott, obsZ.closedExt.notSecond⟩

/-- The non-Tᴅ, compact, non-Baire domain profile. -/
theorem exists_nonTD_compact_nonBaire :
    ∃ (W : Type) (_ : TopologicalSpace W),
      T0Space W ∧ ¬ TDSpace W ∧ CoreCompactSpace W ∧ CompactSpace W ∧
      ¬ LocallyCompactSpace W ∧ CoherentSpace W ∧ Countable W ∧
      ¬ FirstCountableTopology W ∧ ¬ BaireSpace W ∧ ¬ DSpace W ∧
      ¬ ScottTopologySpace W ∧ ¬ SecondCountableTopology W :=
  ⟨OpenExtension Z, inferInstance, inferInstance,
    fun e ↦ not_tdZ (OpenExtension.tdSpace_iff.mp e),
    inferInstance, inferInstance, obsZ.openExt.notLocal, inferInstance, inferInstance,
    obsZ.openExt.notFirst, fun e ↦ not_baireZ (OpenExtension.baireSpace_iff.mp e),
    obsZ.openExt.notD, obsZ.openExt.notScott, obsZ.openExt.notSecond⟩

/-- The non-Tᴅ, compact, Baire domain profile. -/
theorem exists_nonTD_compact_baire :
    ∃ (W : Type) (_ : TopologicalSpace W),
      T0Space W ∧ ¬ TDSpace W ∧ CoreCompactSpace W ∧ CompactSpace W ∧
      ¬ LocallyCompactSpace W ∧ CoherentSpace W ∧ Countable W ∧
      ¬ FirstCountableTopology W ∧ BaireSpace W ∧ ¬ DSpace W ∧
      ¬ ScottTopologySpace W ∧ ¬ SecondCountableTopology W :=
  ⟨OpenExtension (ClosedExtension Z), inferInstance, inferInstance,
    fun e ↦ not_tdZ (ClosedExtension.tdSpace_iff.mp (OpenExtension.tdSpace_iff.mp e)),
    inferInstance, inferInstance, obsZ.closedExt.openExt.notLocal, inferInstance, inferInstance,
    obsZ.closedExt.openExt.notFirst, OpenExtension.baireSpace_iff.mpr inferInstance,
    obsZ.closedExt.openExt.notD, obsZ.closedExt.openExt.notScott,
    obsZ.closedExt.openExt.notSecond⟩

/-- The Tᴅ, noncompact, non-Baire domain profile. -/
theorem exists_td_nonCompact_nonBaire :
    ∃ (W : Type) (_ : TopologicalSpace W),
      T0Space W ∧ TDSpace W ∧ CoreCompactSpace W ∧ ¬ CompactSpace W ∧
      ¬ LocallyCompactSpace W ∧ CoherentSpace W ∧ Countable W ∧
      ¬ FirstCountableTopology W ∧ ¬ BaireSpace W ∧ ¬ DSpace W ∧
      ¬ ScottTopologySpace W ∧ ¬ SecondCountableTopology W :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance, not_compactY,
    obsY.notLocal, inferInstance, inferInstance, obsY.notFirst,
    not_baireY, obsY.notD, obsY.notScott, obsY.notSecond⟩

/-- The Tᴅ, noncompact, Baire domain profile. -/
theorem exists_td_nonCompact_baire :
    ∃ (W : Type) (_ : TopologicalSpace W),
      T0Space W ∧ TDSpace W ∧ CoreCompactSpace W ∧ ¬ CompactSpace W ∧
      ¬ LocallyCompactSpace W ∧ CoherentSpace W ∧ Countable W ∧
      ¬ FirstCountableTopology W ∧ BaireSpace W ∧ ¬ DSpace W ∧
      ¬ ScottTopologySpace W ∧ ¬ SecondCountableTopology W :=
  ⟨ClosedExtension Y, inferInstance, inferInstance, inferInstance, inferInstance,
    fun e ↦ not_compactY (ClosedExtension.compactSpace_iff.mp e),
    obsY.closedExt.notLocal, inferInstance, inferInstance, obsY.closedExt.notFirst,
    inferInstance, obsY.closedExt.notD, obsY.closedExt.notScott, obsY.closedExt.notSecond⟩

/-- The Tᴅ, compact, non-Baire domain profile. -/
theorem exists_td_compact_nonBaire :
    ∃ (W : Type) (_ : TopologicalSpace W),
      T0Space W ∧ TDSpace W ∧ CoreCompactSpace W ∧ CompactSpace W ∧
      ¬ LocallyCompactSpace W ∧ CoherentSpace W ∧ Countable W ∧
      ¬ FirstCountableTopology W ∧ ¬ BaireSpace W ∧ ¬ DSpace W ∧
      ¬ ScottTopologySpace W ∧ ¬ SecondCountableTopology W :=
  ⟨OpenExtension Y, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    obsY.openExt.notLocal, inferInstance, inferInstance, obsY.openExt.notFirst,
    fun e ↦ not_baireY (OpenExtension.baireSpace_iff.mp e),
    obsY.openExt.notD, obsY.openExt.notScott, obsY.openExt.notSecond⟩

/-- The Tᴅ, compact, Baire domain profile. -/
theorem exists_td_compact_baire :
    ∃ (W : Type) (_ : TopologicalSpace W),
      T0Space W ∧ TDSpace W ∧ CoreCompactSpace W ∧ CompactSpace W ∧
      ¬ LocallyCompactSpace W ∧ CoherentSpace W ∧ Countable W ∧
      ¬ FirstCountableTopology W ∧ BaireSpace W ∧ ¬ DSpace W ∧
      ¬ ScottTopologySpace W ∧ ¬ SecondCountableTopology W :=
  ⟨OpenExtension (ClosedExtension Y), inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, obsY.closedExt.openExt.notLocal, inferInstance, inferInstance,
    obsY.closedExt.openExt.notFirst, OpenExtension.baireSpace_iff.mpr inferInstance,
    obsY.closedExt.openExt.notD, obsY.closedExt.openExt.notScott,
    obsY.closedExt.openExt.notSecond⟩

end

end

end TopologyByExample.AdaptiveCoreCompact
