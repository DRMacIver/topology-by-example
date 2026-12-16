/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.NumberTheory.Divisors
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin015

/-!
# `TopologyByExample.Spaces.SparseTwin029`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.DivisorTopology
section _Consolidated_001

/-!
# The divisor topology

The *divisor topology* is the set `{2, 3, 4, …}` of natural numbers at least `2` whose open sets
are the sets closed under taking divisors (at least `2`): a set `U` is open if `m ∣ n` and
`n ∈ U` imply `m ∈ U`. These are the lower sets of the divisibility order, so the space is
Mathlib's lower set topology of that partial order, and the smallest neighbourhood of `n` is the
set of its divisors.

## Choice of type

`TopologyByExample.DivisorTopology` is a structure wrapping a natural number `val` with
`2 ≤ val`, so that the usual order of `ℕ` does not leak in. It carries the divisibility order
(`TopologyByExample.DivisorTopology.le_def`) and the topology `Topology.lowerSet`, with the
instance `Topology.IsLowerSet`.

## The values

* `TopologyByExample.DivisorTopology.instAlexandrovDiscrete` (Alexandrov, by instance),
  `instCountable`, `anticompactSpace` (compact sets are finite);
* `ultraconnectedSpace`: the closures of `m` and `n` meet at `m * n`;
* `scatteredSpace`: a divisibility-minimal element of a set is isolated in it;
* `not_preirreducibleSpace`: `{2}` and `{3}` are disjoint open sets;
* `not_completelyNormalSpace`: `4` and `6` are separated but every neighbourhood of either
  contains `2`;
* `not_semiregularSpace`: the interior of the closure of `{2, 4}` contains `8`;
* `not_countablyParacompactSpace`: the cover by the sets of divisors has no locally finite open
  refinement;
* `not_locallyRelativelyCompactSpace`: the closure of every neighbourhood of `2` contains the
  even numbers, which form an infinite closed set.

## Results

* `TopologyByExample.DivisorTopology.closure_singleton`: the closure of `n` is the set of its
  multiples;
* `TopologyByExample.DivisorTopology.isOpen_singleton_iff`: the isolated points are the primes.

## References

The space is π-Base's S000049 (CC BY 4.0) and Example 57 of *Counterexamples in Topology*.

## Tags

divisor topology, Alexandrov topology, lower set topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The divisor topology: the natural numbers at least `2`, ordered by divisibility, whose open
sets are the sets closed under taking divisors (the lower set topology). -/
@[ext]
structure DivisorTopology : Type where
  /-- The natural number. -/
  val : ℕ
  /-- It is at least `2`. -/
  two_le : 2 ≤ val

namespace DivisorTopology

/-- An element is determined by its number. -/
theorem val_injective : Function.Injective val := fun _ _ ↦ DivisorTopology.ext

/-- Every element is positive. -/
theorem val_pos (a : DivisorTopology) : 0 < a.val := by have := a.two_le; omega

/-- The divisibility order. -/
instance : PartialOrder DivisorTopology where
  le a b := a.val ∣ b.val
  le_refl _ := dvd_refl _
  le_trans _ _ _ := dvd_trans
  le_antisymm _ _ h h' := DivisorTopology.ext (Nat.dvd_antisymm h h')

/-- The order is divisibility. -/
theorem le_def {a b : DivisorTopology} : a ≤ b ↔ a.val ∣ b.val := Iff.rfl

/-- The topology whose open sets are the sets closed under taking divisors. -/
instance : TopologicalSpace DivisorTopology := Topology.lowerSet DivisorTopology

/-- The topology is the lower set topology of divisibility. -/
instance : Topology.IsLowerSet DivisorTopology := ⟨rfl⟩

/-- The divisor topology is nonempty: it contains `2`. -/
instance : Nonempty DivisorTopology := ⟨⟨2, le_rfl⟩⟩

/-- The divisor topology is countable. -/
instance instCountable : Countable DivisorTopology := val_injective.countable

/-- The divisor topology is Alexandrov: open sets are the lower sets. -/
instance instAlexandrovDiscrete : AlexandrovDiscrete DivisorTopology := inferInstance

/-- The point `2`. -/
def two : DivisorTopology := ⟨2, le_rfl⟩

/-- The open sets are the sets closed under taking divisors. -/
theorem isOpen_iff {s : Set DivisorTopology} :
    IsOpen s ↔ ∀ a b : DivisorTopology, a.val ∣ b.val → b ∈ s → a ∈ s :=
  Topology.IsLowerSet.isOpen_iff_isLowerSet.trans
    ⟨fun h _ _ hab hb ↦ h hab hb, fun h _ _ hab hb ↦ h _ _ hab hb⟩

/-- The set of divisors of `a` (the closed initial ray `Iic a`) is open. -/
theorem isOpen_Iic (a : DivisorTopology) : IsOpen (Iic a) :=
  Topology.IsLowerSet.isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic a)

/-- The set of divisors of `a` is finite. -/
theorem finite_Iic (a : DivisorTopology) : (Iic a).Finite :=
  ((a.val.divisors.finite_toSet).preimage val_injective.injOn).subset fun _ hx ↦
    Nat.mem_divisors.2 ⟨le_def.1 hx, a.val_pos.ne'⟩

/-- The closure of a point `a` is the set of its multiples. -/
theorem closure_singleton (a : DivisorTopology) :
    closure {a} = {b : DivisorTopology | a.val ∣ b.val} :=
  Topology.IsLowerSet.closure_singleton

/-- The isolated points of the divisor topology are exactly the primes. -/
theorem isOpen_singleton_iff (a : DivisorTopology) : IsOpen ({a} : Set DivisorTopology) ↔
    a.val.Prime := by
  rw [isOpen_iff, Nat.prime_def]
  refine ⟨fun h ↦ ⟨a.two_le, fun m hm ↦ ?_⟩, fun h b c hbc hc ↦ ?_⟩
  · rcases Nat.lt_or_ge m 2 with hm2 | hm2
    · obtain rfl | rfl : m = 0 ∨ m = 1 := by omega
      · exact absurd (Nat.eq_zero_of_zero_dvd hm) a.val_pos.ne'
      · exact Or.inl rfl
    · exact Or.inr (congrArg val (h ⟨m, hm2⟩ a hm rfl))
  · rw [mem_singleton_iff] at hc ⊢
    subst hc
    rcases h.2 b.val hbc with h1 | h1
    · exact absurd b.two_le (by omega)
    · exact DivisorTopology.ext h1

/-- Every compact subset of the divisor topology is finite. -/
theorem anticompactSpace : AnticompactSpace DivisorTopology :=
  ⟨fun _ hs ↦ Topology.IsLowerSet.finite_of_isCompact finite_Iic hs⟩

/-- The divisor topology is ultraconnected: the closures of `a` and `b` meet at `a * b`. -/
theorem ultraconnectedSpace : UltraconnectedSpace DivisorTopology := by
  refine ⟨fun a b ↦ ⟨⟨a.val * b.val, ?_⟩, ?_, ?_⟩⟩
  · have := a.two_le; have := b.two_le; nlinarith
  · rw [closure_singleton]; exact Dvd.intro _ rfl
  · rw [closure_singleton]; exact Dvd.intro_left _ rfl

/-- Divisibility is well-founded on the divisor topology: a proper divisor is smaller. -/
instance : WellFoundedLT DivisorTopology :=
  StrictMono.wellFoundedLT (f := val) fun _ b h ↦
    lt_of_le_of_ne (Nat.le_of_dvd b.val_pos (le_def.1 h.le)) fun he ↦ h.ne (DivisorTopology.ext he)

/-- The divisor topology is scattered: a divisibility-minimal element of a nonempty set is
isolated in it. -/
theorem scatteredSpace : ScatteredSpace DivisorTopology := Topology.IsLowerSet.scatteredSpace

/-- The divisor topology is not hyperconnected: `{2}` and `{3}` are disjoint nonempty open
sets. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace DivisorTopology := fun h ↦ by
  let three : DivisorTopology := ⟨3, by norm_num⟩
  obtain ⟨z, -, hz2, hz3⟩ := h.isPreirreducible_univ (Iic two) (Iic three) (isOpen_Iic _)
    (isOpen_Iic _) ⟨two, trivial, mem_Iic.2 le_rfl⟩ ⟨three, trivial, mem_Iic.2 le_rfl⟩
  have h2 : z.val ∣ 2 := hz2
  have h3 : z.val ∣ 3 := hz3
  have := Nat.le_of_dvd (by norm_num) h2
  have hz : z.val = 2 := by have := z.two_le; omega
  rw [hz] at h3
  norm_num at h3

/-- The divisor topology is not completely normal: `{4}` and `{6}` are separated, but every
neighbourhood of either contains `2`. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace DivisorTopology := fun h ↦ by
  let a : DivisorTopology := ⟨4, by norm_num⟩
  let b : DivisorTopology := ⟨6, by norm_num⟩
  have hab : Disjoint (closure {a}) {b} := by
    rw [closure_singleton, disjoint_singleton_right]
    change ¬(4 ∣ 6)
    decide
  have hba : Disjoint ({a} : Set DivisorTopology) (closure {b}) := by
    rw [closure_singleton, disjoint_singleton_left]
    change ¬(6 ∣ 4)
    decide
  have := h.completely_normal hab hba
  rw [nhdsSet_singleton, nhdsSet_singleton, Topology.IsLowerSet.nhds_eq_principal_Iic,
    Topology.IsLowerSet.nhds_eq_principal_Iic, disjoint_principal_principal] at this
  exact this.ne_of_mem (show two ≤ a from (by decide : (2 : ℕ) ∣ 4))
    (show two ≤ b from (by decide : (2 : ℕ) ∣ 6)) rfl

/-- The divisor topology is not semiregular: the only open set containing `4` inside the set
`{2, 4}` of its divisors is that set, and the interior of its closure contains `8`. -/
theorem not_semiregularSpace : ¬SemiregularSpace DivisorTopology := fun h ↦ by
  let a : DivisorTopology := ⟨4, by norm_num⟩
  let e : DivisorTopology := ⟨8, by norm_num⟩
  obtain ⟨t, ht, hat, hts⟩ :=
    h.isTopologicalBasis.mem_nhds_iff.1 ((isOpen_Iic a).mem_nhds (mem_Iic.2 le_rfl))
  have ht' : interior (closure t) = t := ht
  have hto : IsOpen t := ht' ▸ isOpen_interior
  have htwo : two ∈ t :=
    Topology.IsLowerSet.isOpen_iff_isLowerSet.1 hto
      (show two ≤ a from (by decide : (2 : ℕ) ∣ 4)) hat
  have he : e ∈ interior (closure t) := by
    rw [mem_interior_iff_mem_nhds, Topology.IsLowerSet.nhds_eq_principal_Iic, mem_principal,
      Topology.IsLowerSet.closure_eq_upperClosure]
    intro x hx
    have hx8 : x.val ∣ 8 := hx
    refine mem_upperClosure.2 ⟨two, htwo, ?_⟩
    change 2 ∣ x.val
    obtain ⟨k, -, hk⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 (show x.val ∣ 2 ^ 3 from hx8)
    have hk0 : k ≠ 0 := by
      rintro rfl
      have := x.two_le
      rw [hk, pow_zero] at this
      omega
    rw [hk]
    exact dvd_pow_self 2 hk0
  rw [ht'] at he
  have : (8 : ℕ) ∣ 4 := hts he
  norm_num at this

/-- The even numbers, the multiples of `2`, form an infinite set. -/
theorem infinite_Ici_two : (Ici two).Infinite :=
  infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (⟨2 * (n + 1), by omega⟩ : DivisorTopology))
    (fun m n h ↦ by have := congrArg val h; simp at this; omega)
    fun n ↦ show (2 : ℕ) ∣ 2 * (n + 1) from Dvd.intro _ rfl

/-- The divisor topology is not countably paracompact: in a locally finite open refinement of
the countable cover by the sets of divisors every member is finite, and every member containing
an even number contains `2`, so finitely many finite members would cover the even numbers. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace DivisorTopology := fun h ↦ by
  obtain ⟨V, hVo, hVU, hlf, hVref⟩ := h.locallyFinite_refinement (range Iic) (countable_range _)
    (by rintro _ ⟨a, rfl⟩; exact isOpen_Iic a)
    (eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨Iic x, mem_range_self x, mem_Iic.2 le_rfl⟩)
  have hfin : ∀ v ∈ V, v.Finite := fun v hv ↦ by
    obtain ⟨_, ⟨a, rfl⟩, hva⟩ := hVref v hv
    exact (finite_Iic a).subset hva
  obtain ⟨s, hs, hsfin⟩ := hlf two
  have h2s : two ∈ s := mem_of_mem_nhds hs
  refine infinite_Ici_two ((hsfin.biUnion fun i _ ↦ hfin i i.property).subset fun x hx ↦ ?_)
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 (hVU ▸ mem_univ x)
  refine mem_iUnion₂.2 ⟨⟨v, hvV⟩, ⟨two, ?_, h2s⟩, hxv⟩
  exact Topology.IsLowerSet.isOpen_iff_isLowerSet.1 (hVo v hvV) hx hxv

/-- The divisor topology is not locally relatively compact: the closure of a neighbourhood of
`2` contains the even numbers, a closed infinite set, and compact sets are finite. -/
theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace DivisorTopology :=
  fun h ↦ by
  obtain ⟨U, -, hU2, hU⟩ := h.exists_isOpen_isCompact_closure two
  have hsub : Ici two ⊆ closure U := by
    rw [← Topology.IsLowerSet.closure_singleton]
    exact closure_mono (singleton_subset_iff.2 hU2)
  have hK : IsCompact (Ici two) := hU.of_isClosed_subset
    (Topology.IsLowerSet.closure_singleton (a := two) ▸ isClosed_closure) hsub
  exact infinite_Ici_two (anticompactSpace.finite_of_isCompact _ hK)

end DivisorTopology

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.PosetTwoZeros
section _Consolidated_002

/-!
# A poset with two zeros

The set `{-1, 0₀, 0₁} ∪ {1/n : n ≥ 1}`, partially ordered so that `-1` is the least element, the
two zeros `0₀` and `0₁` are incomparable and lie below every `1/n`, and the points `1/n` are
ordered as real numbers, with the upper set topology: the open sets are the upper sets.

## Choice of type

`TopologyByExample.PosetTwoZeros` is an inductive type with constructors `neg` (the point `-1`),
`zero₀`, `zero₁` and `frac n` (the point `1/(n + 1)`), carrying the order above and the topology
`Topology.upperSet`, with the instance `Topology.IsUpperSet`.

## The values

* `instAlexandrovDiscrete` (by instance), `instCountable`;
* `compactSpace`: the only open set containing `-1` is the whole space;
* `preirreducibleSpace`: every nonempty open set contains `1`;
* `scatteredSpace`: there is no infinite strictly increasing sequence;
* `normalSpace`: every nonempty closed set contains `-1`;
* `not_completelyNormalSpace`: the two zeros are separated, but every neighbourhood of either
  contains `1`.

## References

The space is π-Base's S000152 (CC BY 4.0).

## Tags

Alexandrov topology, upper set topology, partial order

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The poset `{-1, 0₀, 0₁} ∪ {1/n : n ≥ 1}` with its upper set topology: `-1` is least, the two
zeros are incomparable and lie below every `1/n`, and the points `1/n` have the order of the
reals. -/
inductive PosetTwoZeros : Type
  /-- The least point `-1`. -/
  | neg
  /-- The first zero. -/
  | zero₀
  /-- The second zero. -/
  | zero₁
  /-- The point `1/(n + 1)`. -/
  | frac (n : ℕ)
  deriving DecidableEq

namespace PosetTwoZeros

/-- The order relation. -/
def Le : PosetTwoZeros → PosetTwoZeros → Prop
  | neg, _ => True
  | zero₀, zero₀ => True
  | zero₀, frac _ => True
  | zero₁, zero₁ => True
  | zero₁, frac _ => True
  | frac m, frac n => n ≤ m
  | _, _ => False

/-- The partial order: `-1` least, the zeros incomparable below every `1/n`, and
`1/(m + 1) ≤ 1/(n + 1)` iff `n ≤ m`. -/
instance : PartialOrder PosetTwoZeros where
  le := Le
  le_refl x := by cases x <;> simp [Le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> first | (simp [Le]; done) | (simp [Le]; omega)
  le_antisymm x y := by
    cases x <;> cases y <;> first | (simp [Le]; done) | (simp [Le]; omega)

/-- `-1` is the least point. -/
theorem neg_le (x : PosetTwoZeros) : neg ≤ x := trivial

/-- The order, unfolded. -/
theorem le_def {x y : PosetTwoZeros} : x ≤ y ↔ Le x y := Iff.rfl

/-- `1` is the greatest point. -/
theorem le_frac_zero (x : PosetTwoZeros) : x ≤ frac 0 := by
  rw [le_def]
  cases x <;> simp [Le]

/-- The topology whose open sets are the upper sets. -/
instance : TopologicalSpace PosetTwoZeros := Topology.upperSet PosetTwoZeros

/-- The topology is the upper set topology. -/
instance : Topology.IsUpperSet PosetTwoZeros := ⟨rfl⟩

/-- The space is nonempty. -/
instance : Nonempty PosetTwoZeros := ⟨neg⟩

/-- An injection into `ℕ`. -/
def encode : PosetTwoZeros → ℕ
  | neg => 0
  | zero₀ => 1
  | zero₁ => 2
  | frac n => n + 3

/-- The encoding into `ℕ` is injective. -/
theorem encode_injective : Function.Injective encode := by
  intro x y h
  cases x <;> cases y <;> simp_all [encode]

/-- The space is countable. -/
instance instCountable : Countable PosetTwoZeros := encode_injective.countable

/-- The space is Alexandrov: its open sets are the upper sets. -/
instance instAlexandrovDiscrete : AlexandrovDiscrete PosetTwoZeros := inferInstance

/-- The only open set containing `-1` is the whole space, so the space is compact. -/
theorem compactSpace : CompactSpace PosetTwoZeros := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.2 fun f _ ↦ ⟨neg, mem_univ _, ?_⟩⟩
  rw [Topology.IsUpperSet.nhds_eq_principal_Ici,
    show Ici neg = univ from eq_univ_of_forall neg_le, principal_univ]
  exact le_top

/-- The space is hyperconnected: every nonempty open set contains the greatest point `1`. -/
theorem preirreducibleSpace : PreirreducibleSpace PosetTwoZeros := by
  refine ⟨fun u v hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ⟨frac 0, trivial, ?_, ?_⟩⟩
  · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hu (le_frac_zero x) hx
  · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hv (le_frac_zero y) hy

/-- Every point `1/(n + 1)` is accessible for the reversed order. -/
theorem acc_frac (n : ℕ) : Acc (· > ·) (frac n) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    refine Acc.intro _ fun y hy ↦ ?_
    obtain ⟨hle, hne⟩ := lt_iff_le_and_ne.1 hy
    cases y with
    | frac m =>
      have hmn : m ≤ n := hle
      exact ih m (lt_of_le_of_ne hmn fun h ↦ hne (h ▸ rfl))
    | _ => exact absurd hle (by simp [le_def, Le])

/-- The order has no infinite strictly increasing sequence. -/
instance : WellFoundedGT PosetTwoZeros := by
  have hz : ∀ y : PosetTwoZeros, (y = zero₀ ∨ y = zero₁) → Acc (· > ·) y := by
    rintro y hy
    refine Acc.intro _ fun z hlt ↦ ?_
    obtain ⟨hle, hne⟩ := lt_iff_le_and_ne.1 hlt
    cases z with
    | frac m => exact acc_frac m
    | _ => rcases hy with rfl | rfl <;> simp_all [LE.le, Le]
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | neg =>
    refine Acc.intro _ fun z hlt ↦ ?_
    obtain ⟨-, hne⟩ := lt_iff_le_and_ne.1 hlt
    cases z with
    | neg => exact absurd rfl hne
    | zero₀ => exact hz zero₀ (Or.inl rfl)
    | zero₁ => exact hz zero₁ (Or.inr rfl)
    | frac m => exact acc_frac m
  | zero₀ => exact hz _ (Or.inl rfl)
  | zero₁ => exact hz _ (Or.inr rfl)
  | frac n => exact acc_frac n

/-- The space is scattered: a maximal element of a nonempty set is isolated in it. -/
theorem scatteredSpace : ScatteredSpace PosetTwoZeros := Topology.IsUpperSet.scatteredSpace

/-- The space is normal: every nonempty closed set is a lower set and so contains `-1`, so of two
disjoint closed sets one is empty. -/
theorem normalSpace : NormalSpace PosetTwoZeros := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hneg : ∀ u : Set PosetTwoZeros, IsClosed u → u.Nonempty → neg ∈ u := fun u hu ⟨x, hx⟩ ↦
    Topology.IsUpperSet.isClosed_iff_isLower.1 hu (neg_le x) hx
  rcases s.eq_empty_or_nonempty with rfl | hs'
  · exact SeparatedNhds.empty_left t
  rcases t.eq_empty_or_nonempty with rfl | ht'
  · exact SeparatedNhds.empty_right s
  exact absurd hst (not_disjoint_iff.2 ⟨neg, hneg s hs hs', hneg t ht ht'⟩)

/-- The space is not completely normal: the two zeros are separated, but every neighbourhood of
either contains `1`. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace PosetTwoZeros := fun h ↦ by
  have h₀₁ : ¬zero₀ ≤ zero₁ := by simp [le_def, Le]
  have h₁₀ : ¬zero₁ ≤ zero₀ := by simp [le_def, Le]
  have := h.completely_normal (s := {zero₀}) (t := {zero₁})
    (by rw [Topology.IsUpperSet.closure_singleton, disjoint_singleton_right]; exact h₁₀)
    (by rw [Topology.IsUpperSet.closure_singleton, disjoint_singleton_left]; exact h₀₁)
  rw [nhdsSet_singleton, nhdsSet_singleton, Topology.IsUpperSet.nhds_eq_principal_Ici,
    Topology.IsUpperSet.nhds_eq_principal_Ici, disjoint_principal_principal] at this
  exact this.ne_of_mem (mem_Ici.2 (le_frac_zero zero₀)) (mem_Ici.2 (le_frac_zero zero₁)) rfl

end PosetTwoZeros

end TopologyByExample

end
end _Consolidated_002
