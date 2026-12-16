/-
Copyright (c) 2026 Mira, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mira, David R. MacIver
-/
module

public import Mathlib.Data.List.OfFn
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Tactic.Choose
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Neighborhoods

/-!
# `TopologyByExample.Vendor.TallIdealPart01`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Vendor.TallIdeal.Basic
section _Consolidated_001

/-!
# Tall ideals with the hereditary positive Ramsey property

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TallIdeal

/-- Read a binary sequence as the subset of naturals where its bit is true. -/
def decode (x : ℕ → Bool) : Set ℕ := {i | x i = true}

/-- Characteristic-function coding of a family of subsets. -/
def codes (I : Set (Set ℕ)) : Set (ℕ → Bool) := {x | decode x ∈ I}

/-- Proper ideals on the natural numbers containing all finite sets. -/
structure Law (I : Set (Set ℕ)) : Prop where
  proper : Set.univ ∉ I
  lower : ∀ {s t : Set ℕ}, s ⊆ t → t ∈ I → s ∈ I
  union : ∀ {s t : Set ℕ}, s ∈ I → t ∈ I → s ∪ t ∈ I
  finite : ∀ {s : Set ℕ}, s.Finite → s ∈ I

/-- Every infinite set contains an infinite small subset. -/
def Tall (I : Set (Set ℕ)) : Prop :=
  ∀ s : Set ℕ, s.Infinite → ∃ t : Set ℕ, t ⊆ s ∧ t.Infinite ∧ t ∈ I

/-- Colors are read only on increasing pairs from the given positive set.
An arbitrary coloring of such pairs can be extended arbitrarily elsewhere. -/
def Ramsey (I : Set (Set ℕ)) : Prop :=
  ∀ s : Set ℕ, s ∉ I → ∀ c : ℕ → ℕ → Bool,
    ∃ t : Set ℕ, t ⊆ s ∧ t ∉ I ∧ ∃ b : Bool,
      ∀ i ∈ t, ∀ j ∈ t, i < j → c i j = b

/-- A continuous parametrization of the small sets by Baire space. -/
structure Param (I : Set (Set ℕ)) where
  /-- The continuous map coding all members of the ideal. -/
  f : (ℕ → ℕ) → (ℕ → Bool)
  cont : Continuous f
  small : ∀ y, decode (f y) ∈ I
  onto : ∀ s ∈ I, ∃ y, decode (f y) = s

/-- Every sequence of small pieces chosen from the respective levels
has small union. Levels avoid the initial segment of their index. -/
structure Tower (I : Set (Set ℕ)) (R : Set ℕ) (U : Ultrafilter ℕ) where
  /-- The sequence of large sets forming the levels of the tower. -/
  A : ℕ → Set ℕ
  large : ∀ i, A i ∈ U
  sub : ∀ i, A i ⊆ R
  above : ∀ i, ∀ n ∈ A i, i ≤ n
  small : ∀ B : ℕ → Set ℕ, (∀ i, B i ⊆ A i) → (∀ i, B i ∈ I) → (⋃ i, B i) ∈ I

end TallIdeal

end

end _Consolidated_001

-- Source: TopologyByExample.Vendor.TallIdeal.Cover
section _Consolidated_002

/-!
# Finite covering modulo an ideal

The ultrafilter argument is carried out directly via a filter consisting
of sets containing a finite-cover remainder modulo the ideal.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TallIdeal

/-- If every ultrafilter concentrating on R and disjoint from I accepts
one of the given sets, a finite subfamily covers R modulo I. -/
theorem finite_cover {I : Set (Set ℕ)} (hI : Law I) (R : Set ℕ) (good : Set (Set ℕ))
    (hits : ∀ U : Ultrafilter ℕ, (∀ s ∈ I, s ∉ U) → R ∈ U → ∃ A ∈ good, A ∈ U) :
    ∃ F : Set (Set ℕ), F ⊆ good ∧ F.Finite ∧ R \ ⋃₀ F ∈ I := by
  classical
  by_contra h
  let f : Filter ℕ := {
    sets := {s | ∃ F : Set (Set ℕ), F ⊆ good ∧ F.Finite ∧ (R \ ⋃₀ F) \ s ∈ I}
    univ_sets := by
      refine ⟨∅, Set.empty_subset _, Set.finite_empty, ?_⟩
      simpa using hI.finite Set.finite_empty
    sets_of_superset := by
      rintro s t ⟨F, hF, hf, hs⟩ hst
      exact ⟨F, hF, hf, hI.lower (sdiff_subset_sdiff_right hst) hs⟩
    inter_sets := by
      rintro s t ⟨F, hF, hf, hs⟩ ⟨G, hG, hg, ht⟩
      refine ⟨F ∪ G, union_subset hF hG, hf.union hg, hI.lower ?_ (hI.union hs ht)⟩
      rw [Set.sUnion_union]
      rintro i ⟨⟨hir, hfg⟩, hist⟩
      by_cases hi : i ∈ s
      · exact Or.inr ⟨⟨hir, fun hig => hfg (Or.inr hig)⟩, fun hit => hist ⟨hi, hit⟩⟩
      · exact Or.inl ⟨⟨hir, fun hif => hfg (Or.inl hif)⟩, hi⟩ }
  have : f.NeBot := by
    apply Filter.neBot_iff.mpr
    intro he
    obtain ⟨F, hF, hf, hem⟩ := Filter.empty_mem_iff_bot.mpr he
    exact h ⟨F, hF, hf, by simpa using hem⟩
  obtain ⟨U, hU⟩ := Ultrafilter.exists_le f
  have so : ∀ s ∈ I, s ∉ U := by
    intro s hs
    apply Ultrafilter.compl_mem_iff_notMem.mp
    apply Ultrafilter.mem_coe.mp
    apply hU
    refine ⟨∅, Set.empty_subset _, Set.finite_empty, hI.lower ?_ hs⟩
    exact fun _ hi => not_not.mp hi.2
  have hR : R ∈ U := by
    apply Ultrafilter.mem_coe.mp
    apply hU
    exact ⟨∅, Set.empty_subset _, Set.finite_empty, by simpa using hI.finite Set.finite_empty⟩
  obtain ⟨A, hA, ha⟩ := hits U so hR
  suffices Aᶜ ∈ U from Ultrafilter.compl_mem_iff_notMem.mp this ha
  apply Ultrafilter.mem_coe.mp
  apply hU
  refine ⟨{A}, singleton_subset_iff.mpr hA, Set.finite_singleton _, ?_⟩
  rw [sUnion_singleton]
  exact hI.lower (fun _ hi => (hi.2 hi.1.2).elim) (hI.finite Set.finite_empty)

end TallIdeal

end

end _Consolidated_002

-- Source: TopologyByExample.Vendor.TallIdeal.Cylinders
section _Consolidated_003

/-!
# Restricting rows to open slices

All row arrays are encoded by one stream over a discrete alphabet. Pinning
finitely many entries is an open map and hence preserves residual sets on
pullback. Pairing two streams is done by a homeomorphism.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TallIdeal

variable {A : Type*}

section
variable [TopologicalSpace A] [DiscreteTopology A]

/-- Every neighborhood of a stream contains one of its prefix cylinders. -/
theorem prefix_mem {x : ℕ → A} {s : Set (ℕ → A)} (h : s ∈ 𝓝 x) :
    ∃ n, PiNat.cylinder x n ⊆ s := by
  obtain ⟨t, ⟨y, n, rfl⟩, hx, ht⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ => A)).mem_nhds_iff.mp h
  refine ⟨n, fun z hz => ht ?_⟩
  exact PiNat.mem_cylinder_iff.mpr fun i hi =>
    (PiNat.mem_cylinder_iff.mp hz i hi).trans (PiNat.mem_cylinder_iff.mp hx i hi)

/-- Fix the first n entries, leaving all later entries at their original indices. -/
def pin (p : ℕ → A) (n : ℕ) (x : ℕ → A) (i : ℕ) : A :=
  if i < n then p i else x i

omit [TopologicalSpace A] [DiscreteTopology A] in
theorem pin_mem (p : ℕ → A) (n : ℕ) (x : ℕ → A) :
    pin p n x ∈ PiNat.cylinder p n :=
  PiNat.mem_cylinder_iff.mpr fun _ hi => ite_eq_left hi

omit [DiscreteTopology A] in
theorem pin_continuous (p : ℕ → A) (n : ℕ) : Continuous (pin p n) := by
  apply continuous_pi
  intro i
  by_cases h : i < n
  · simp only [pin, ite_eq_left h]
    exact continuous_const
  · simp only [pin, ite_eq_right h]
    exact continuous_apply i

theorem pin_open (p : ℕ → A) (n : ℕ) : IsOpenMap (pin p n) := by
  intro s hs
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨k, hk⟩ := prefix_mem (hs.mem_nhds hx)
  refine mem_of_superset ((PiNat.isOpen_cylinder (fun _ => A) (pin p n x) (max k n)).mem_nhds
      (PiNat.self_mem_cylinder _ _)) ?_
  intro y hy
  have hy' := PiNat.mem_cylinder_iff.mp hy
  refine ⟨pin x n y, hk (PiNat.mem_cylinder_iff.mpr ?_), ?_⟩
  · intro i hi
    by_cases h : i < n
    · exact ite_eq_left h
    · simpa [pin, h] using hy' i (lt_of_lt_of_le hi (le_max_left k n))
  · funext i
    by_cases h : i < n
    · simpa [pin, h] using (hy' i (lt_of_lt_of_le h (le_max_right k n))).symm
    · simp [pin, h]

/-- Pin one further entry at the end of a prefix. -/
def fixNext (p : ℕ → A) (n : ℕ) (a : A) : (ℕ → A) → ℕ → A :=
  pin (Function.update p n a) (n+1)

omit [TopologicalSpace A] [DiscreteTopology A] in
theorem fixNext_mem (p : ℕ → A) (n : ℕ) (a : A) (x : ℕ → A) :
    fixNext p n a x ∈ PiNat.cylinder p n := by
  refine PiNat.mem_cylinder_iff.mpr fun i hi => ?_
  simp [fixNext, pin, Nat.lt_succ_of_lt hi, Function.update_of_ne hi.ne]

omit [TopologicalSpace A] [DiscreteTopology A] in
theorem fixNext_here (p : ℕ → A) (n : ℕ) (a : A) (x : ℕ → A) :
    fixNext p n a x n = a := by
  simp [fixNext, pin]

omit [TopologicalSpace A] [DiscreteTopology A] in
theorem fixNext_other (p : ℕ → A) {n i : ℕ} (hi : i ≠ n)
    (a b : A) (x : ℕ → A) : fixNext p n a x i = fixNext p n b x i := by
  simp [fixNext, pin, Function.update_of_ne hi]

end

/-- Identify one stream with two independent streams. -/
def splitRows (A : Type*) [TopologicalSpace A] :
    (ℕ → A) ≃ₜ (ℕ → A) × (ℕ → A) :=
  (Homeomorph.piCongrLeft (Y := fun _ => A) Equiv.natSumNatEquivNat).symm.trans
    (Homeomorph.sumPiEquivProdPi ℕ ℕ (fun _ => A))

theorem splitRows_mono [TopologicalSpace A] [Preorder A] :
    Monotone (splitRows A) := by
  intro x y h
  exact ⟨fun i => h (Equiv.natSumNatEquivNat (.inl i)),
    fun i => h (Equiv.natSumNatEquivNat (.inr i))⟩

theorem pin_mono [Preorder A] (p : ℕ → A) (n : ℕ) : Monotone (pin p n) := by
  intro x y h i
  by_cases hi : i < n
  · simp [pin, hi]
  · simpa [pin, hi] using h i

/-- A slice of a two-row cylinder, leaving all but a finite prefix free. -/
def slice [TopologicalSpace A] (p q : ℕ → A) (m n : ℕ) (a : A) :
    (ℕ → A) → (ℕ → A) × (ℕ → A) :=
  Prod.map (pin p m) (fixNext q n a) ∘ splitRows A

theorem slice_continuous [TopologicalSpace A]
    (p q : ℕ → A) (m n : ℕ) (a : A) : Continuous (slice p q m n a) :=
  ((pin_continuous _ _).prodMap (pin_continuous _ _)).comp (splitRows A).continuous

theorem slice_open [TopologicalSpace A] [DiscreteTopology A]
    (p q : ℕ → A) (m n : ℕ) (a : A) : IsOpenMap (slice p q m n a) :=
  ((pin_open _ _).prodMap (pin_open _ _)).comp (splitRows A).isOpenMap

theorem slice_mono [TopologicalSpace A] [Preorder A]
    (p q : ℕ → A) (m n : ℕ) (a : A) : Monotone (slice p q m n a) := by
  intro x y h
  exact ⟨pin_mono p m (splitRows_mono h).1,
    pin_mono (Function.update q n a) (n+1) (splitRows_mono h).2⟩

/-- Pullback to every choice of the next entry at once. -/
theorem slices_residual [TopologicalSpace A] [DiscreteTopology A]
    {s : Set ((ℕ → A) × (ℕ → A))} {U : Set ((ℕ → A) × (ℕ → A))}
    (ho : IsOpen U) (hne : U.Nonempty) (h : ∀ᶠ z in residual _, z ∈ U → z ∈ s) :
    ∃ (p q : ℕ → A) (m n : ℕ), ∀ a : A, slice p q m n a ⁻¹' s ∈ residual _ := by
  obtain ⟨⟨p, q⟩, hpq⟩ := hne
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hpq)
  obtain ⟨m, hm⟩ := prefix_mem hu
  obtain ⟨n, hn⟩ := prefix_mem hv
  refine ⟨p, q, m, n, fun a => ?_⟩
  have ht := tendsto_residual_of_isOpenMap (slice_continuous p q m n a) (slice_open p q m n a)
  filter_upwards [ht.eventually h] with x hx
  exact hx (huv ⟨hm (pin_mem _ _ _), hn (fixNext_mem _ _ _ _)⟩)

end TallIdeal

end

end _Consolidated_003

-- Source: TopologyByExample.Vendor.TallIdeal.Pairs
section _Consolidated_004

/-!
# Explicit color domains for the tall-ideal obstruction

The literal domain of a coloring on X is the type of two-element subsets of X.
The increasing-pair convention is equivalent by restriction and extension.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TallIdeal

/-- Unordered pairs of distinct elements of X. -/
abbrev Pairs (X : Set ℕ) := {s : Finset ℕ // s.card = 2 ∧ (↑s : Set ℕ) ⊆ X}

/-- A two-coloring of the unordered pairs of any positive set admits
a homogeneous positive subset. -/
def PairRamsey (I : Set (Set ℕ)) : Prop :=
  ∀ X ∉ I, ∀ c : Pairs X → Bool, ∃ Y ⊆ X, Y ∉ I ∧ ∃ b : Bool,
    ∀ p : Pairs X, (↑p.val : Set ℕ) ⊆ Y → c p = b

/-- Restrict a total coloring to increasing enumerations of pairs.
In the reverse direction extend a coloring arbitrarily off its domain. -/
theorem pairRamsey_iff {I : Set (Set ℕ)} : PairRamsey I ↔ Ramsey I := by
  classical
  constructor
  · intro h X hX c
    have hn (p : Pairs X) : p.val.Nonempty :=
      Finset.card_pos.mp (by rw [p.property.1]; exact Nat.zero_lt_succ 1)
    let d (p : Pairs X) := c (p.val.min' (hn p)) (p.val.max' (hn p))
    obtain ⟨Y, hY, hp, b, hb⟩ := h X hX d
    refine ⟨Y, hY, hp, b, ?_⟩
    intro i hi j hj hij
    have hsub : (↑({i, j} : Finset ℕ) : Set ℕ) ⊆ Y := by
      intro n hn'
      simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hn'
      rcases hn' with rfl | rfl
      · exact hi
      · exact hj
    have he := hb ⟨{i, j}, Finset.card_pair hij.ne, hsub.trans hY⟩ hsub
    simpa only [d, Finset.min'_pair, Finset.max'_pair, min_eq_left hij.le,
      max_eq_right hij.le] using he
  · intro h X hX c
    let d (i j : ℕ) := if e : ({i, j} : Finset ℕ).card = 2 ∧
        (↑({i, j} : Finset ℕ) : Set ℕ) ⊆ X then c ⟨{i, j}, e⟩ else false
    obtain ⟨Y, hY, hp, b, hb⟩ := h X hX d
    refine ⟨Y, hY, hp, b, ?_⟩
    have good (i j : ℕ) (hij : i < j) (hs : (↑({i, j} : Finset ℕ) : Set ℕ) ⊆ Y)
        (e : ({i, j} : Finset ℕ).card = 2 ∧ (↑({i, j} : Finset ℕ) : Set ℕ) ⊆ X) :
        c ⟨{i, j}, e⟩ = b := by
      have he := hb i (hs (by simp)) j (hs (by simp)) hij
      simpa only [d, dite_eq_left e] using he
    rintro ⟨s, hs⟩ hsub
    have sorted : ∃ i j, i < j ∧ s = {i, j} := by
      obtain ⟨i, j, hij, he⟩ := Finset.card_eq_two.mp hs.1
      rcases lt_or_gt_of_ne hij with hij | hij
      · exact ⟨i, j, hij, he⟩
      · exact ⟨j, i, hij, he.trans (Finset.pair_comm _ _)⟩
    obtain ⟨i, j, hij, rfl⟩ := sorted
    exact good i j hij hsub hs

end TallIdeal

end

end _Consolidated_004

-- Source: TopologyByExample.Vendor.TallIdeal.Param
section _Consolidated_005

/-!
# Continuous witnesses for an analytic ideal

Using a continuous parametrization of the entire ideal allows all limits below
to be taken in Baire space alone. Smallness of the resulting output then uses
downward closure.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TallIdeal

variable {I : Set (Set ℕ)}

/-- Analyticity yields a total parametrization since an ideal contains the empty set. -/
theorem param_exists (hI : Law I) (ha : MeasureTheory.AnalyticSet (codes I)) :
    Nonempty (Param I) := by
  classical
  have hex : ∀ s : Set ℕ, ∃ x : ℕ → Bool, decode x = s := by
    intro s
    refine ⟨fun i => decide (i ∈ s), ?_⟩
    ext i
    simp [decode]
  have rep : codes I = ∅ ∨ ∃ f : (ℕ → ℕ) → ℕ → Bool, Continuous f ∧ range f = codes I := by
    obtain ⟨Y, _, _, g, hg, he⟩ := MeasureTheory.analyticSet_iff_exists_polishSpace_range.mp ha
    rw [← he]
    cases isEmpty_or_nonempty Y with
    | inl h => exact Or.inl (range_eq_empty g)
    | inr _ =>
      obtain ⟨f, hf, hsurj⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
      exact Or.inr ⟨g ∘ f, hg.comp hf, hsurj.range_comp g⟩
  rcases rep with he | ⟨f, hc, hf⟩
  · obtain ⟨x, hx⟩ := hex ∅
    have hx' : x ∈ codes I := by
      change decode x ∈ I
      rw [hx]
      exact hI.finite Set.finite_empty
    rw [he] at hx'
    exact (Set.notMem_empty x hx').elim
  · refine ⟨⟨f, hc, ?_, ?_⟩⟩
    · intro y
      change f y ∈ codes I
      rw [← hf]
      exact mem_range_self y
    · intro s hs
      obtain ⟨x, hx⟩ := hex s
      have hx' : x ∈ codes I := show decode x ∈ I from hx.symm ▸ hs
      rw [← hf] at hx'
      obtain ⟨y, hy⟩ := hx'
      exact ⟨y, by rw [hy, hx]⟩

/-- A Borel set of binary sequences is analytic. -/
theorem codes_analytic (hb : MeasurableSet (codes I)) : MeasureTheory.AnalyticSet (codes I) := by
  let : PolishSpace (ℕ → Bool) := { }
  exact hb.analyticSet

/-- Continuity of a map to the Cantor set, expressed as clopenness of each bit. -/
def ClopenBits {X : Type*} [TopologicalSpace X] (g : X → Set ℕ) : Prop :=
  ∀ i, IsClopen {x | i ∈ g x}

theorem ClopenBits.comp {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {g : X → Set ℕ} (hg : ClopenBits g) {h : Y → X} (hh : Continuous h) :
    ClopenBits (g ∘ h) :=
  fun i => (hg i).preimage hh

theorem ClopenBits.union {X : Type*} [TopologicalSpace X]
    {g h : X → Set ℕ} (hg : ClopenBits g) (hh : ClopenBits h) :
    ClopenBits (fun x => g x ∪ h x) :=
  fun i => (hg i).union (hh i)

theorem clopenBits_const {X : Type*} [TopologicalSpace X] (s : Set ℕ) :
    ClopenBits (fun _ : X => s) := by
  intro i
  by_cases h : i ∈ s
  · simpa [h] using (isClopen_univ : IsClopen (Set.univ : Set X))
  · simpa [h] using (isClopen_empty : IsClopen (∅ : Set X))

/-- A witness starting with the first n digits of s and covering D. -/
def Param.Starts (p : Param I) (n : ℕ) (s : ℕ → ℕ) (D : Set ℕ) : Prop :=
  ∃ y : ℕ → ℕ, (∀ i < n, y i = s i) ∧ D ⊆ decode (p.f y)

theorem Param.starts_mono {p : Param I} {n : ℕ} {s : ℕ → ℕ} {C D : Set ℕ}
    (h : p.Starts n s D) (hCD : C ⊆ D) : p.Starts n s C := by
  obtain ⟨y, hy, hD⟩ := h
  exact ⟨y, hy, hCD.trans hD⟩

theorem Param.starts_extend {p : Param I} {n : ℕ} {s : ℕ → ℕ} {D : Set ℕ}
    (h : p.Starts n s D) : ∃ j, p.Starts (n+1) (Function.update s n j) D := by
  obtain ⟨y, hy, hD⟩ := h
  refine ⟨y n, y, ?_, hD⟩
  intro i hi
  by_cases he : i = n
  · simp [he]
  · rw [Function.update_of_ne he]
    exact hy i (by omega)

/-- The witness relation with a fixed prefix is closed, including for
nonseparable spaces of input rows. -/
theorem Param.isClosed_starts {X : Type*} [TopologicalSpace X] (p : Param I)
    (n : ℕ) (s : ℕ → ℕ) {g : X → Set ℕ} (hg : ClopenBits g) :
    IsClosed {z : X × (ℕ → ℕ) | (∀ i < n, z.2 i = s i) ∧
      g z.1 ⊆ decode (p.f z.2)} := by
  rw [Set.ofPred_and]
  apply IsClosed.inter
  · change IsClosed {z : X × (ℕ → ℕ) | ∀ i < n, z.2 i = s i}
    simp only [ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_eq ((continuous_apply i).comp continuous_snd) continuous_const
  · change IsClosed {z : X × (ℕ → ℕ) | ∀ i, i ∈ g z.1 → p.f z.2 i = true}
    simp only [imp_iff_not_or, ofPred_forall]
    refine isClosed_iInter fun i => ?_
    exact ((hg i).2.preimage continuous_fst).isClosed_compl.union
      (isClosed_eq ((continuous_apply i).comp (p.cont.comp continuous_snd)) continuous_const)

end TallIdeal

end

end _Consolidated_005

-- Source: TopologyByExample.Vendor.TallIdeal.Path
section _Consolidated_006

/-!
# Positive paths in finitely branching reservoir systems

Two uses of the hereditary Ramsey hypothesis suffice. The first makes a
positive set decide every reachable option modulo finite sets. The second
spaces its points far enough apart to play the chosen options in order.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TallIdeal

namespace Path

variable {I : Set (Set ℕ)}

/-- All sufficiently late points of H belong to A. -/
def TailIn (H A : Set ℕ) : Prop :=
  ∃ k : ℕ, ∀ p ∈ H, k ≤ p → p ∈ A

/-- The nondecreasing color in the lexicographic order on membership vectors. -/
def LexLE (B : ℕ → Set ℕ) (p q : ℕ) : Prop :=
  ∀ i : ℕ, (∀ j < i, p ∈ B j ↔ q ∈ B j) → p ∈ B i → q ∈ B i

/-- A bit that propagates forward eventually stabilizes. -/
lemma stabilize {H A : Set ℕ} (k : ℕ)
    (mono : ∀ p ∈ H, k ≤ p → ∀ q ∈ H, p < q → p ∈ A → q ∈ A) :
    TailIn H A ∨ TailIn H Aᶜ := by
  by_cases h : ∃ p ∈ H, k ≤ p ∧ p ∈ A
  · obtain ⟨p, hp, hkp, hA⟩ := h
    exact Or.inl ⟨p+1, fun q hq hpq => mono p hp hkp q hq hpq hA⟩
  · exact Or.inr ⟨k, fun p hp hkp hA => h ⟨p, hp, hkp, hA⟩⟩

/-- If the earlier bits agree, the decreasing color propagates nonmembership. -/
lemma reverseStep {B : ℕ → Set ℕ} {p q i : ℕ} (h : ¬ LexLE B p q)
    (e : ∀ j < i, p ∈ B j ↔ q ∈ B j) (hp : p ∉ B i) : q ∉ B i := by
  intro hq
  apply h
  intro j hj hpj
  rcases lt_trichotomy j i with hji | rfl | hij
  · exact (e j hji).mp hpj
  · exact (hp hpj).elim
  · exact (hp ((hj i hij).mpr hq)).elim

/-- Homogeneity for lexicographic comparison decides one more bit at each step. -/
lemma lexDecides {B : ℕ → Set ℕ} {H : Set ℕ} (b : Bool)
    (hom : ∀ p ∈ H, ∀ q ∈ H, p < q → (LexLE B p q ↔ b = true)) :
    ∀ i : ℕ, TailIn H (B i) ∨ TailIn H (B i)ᶜ := by
  intro i
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    have prev : ∀ j < i, ∃ k : ℕ, ∀ p ∈ H, k ≤ p → ∀ q ∈ H, k ≤ q →
        (p ∈ B j ↔ q ∈ B j) := by
      intro j hj
      rcases ih j hj with ⟨k, hk⟩ | ⟨k, hk⟩
      · exact ⟨k, fun p hp ep q hq eq =>
          iff_of_true (hk p hp ep) (hk q hq eq)⟩
      · exact ⟨k, fun p hp ep q hq eq =>
          iff_of_false (hk p hp ep) (hk q hq eq)⟩
    choose! f hf using prev
    obtain ⟨k, hk⟩ := ((finite_Iio i).image f).bddAbove
    have agree : ∀ p ∈ H, k ≤ p → ∀ q ∈ H, p < q →
        ∀ j < i, p ∈ B j ↔ q ∈ B j := by
      intro p hp hkp q hq hpq j hj
      have hfp : f j ≤ p := (hk (mem_image_of_mem f (show j ∈ Iio i from hj))).trans hkp
      exact hf j hj p hp hfp q hq (hfp.trans hpq.le)
    cases b with
    | true =>
      apply stabilize k
      intro p hp hkp q hq hpq
      exact (hom p hp q hq hpq).mpr rfl i (agree p hp hkp q hq hpq)
    | false =>
      have st : TailIn H (B i)ᶜ ∨ TailIn H ((B i)ᶜ)ᶜ := by
        apply stabilize k
        intro p hp hkp q hq hpq
        have h : ¬ LexLE B p q := fun he => Bool.false_ne_true ((hom p hp q hq hpq).mp he)
        exact reverseStep h (agree p hp hkp q hq hpq)
      rw [compl_compl] at st
      exact st.symm

/-- Decide a prescribed countable family on a single positive set. -/
lemma decideFamily (hI : Law I) (hRam : Ramsey I)
    (C : Set (Set ℕ)) (hC : C.Countable) :
    ∃ H : Set ℕ, H ∉ I ∧ ∀ A ∈ C, TailIn H A ∨ TailIn H Aᶜ := by
  classical
  obtain ⟨B, hB⟩ := countable_iff_exists_subset_range.mp hC
  obtain ⟨H, _, hH, b, hom⟩ :=
    hRam univ hI.proper (fun p q => decide (LexLE B p q))
  refine ⟨H, hH, ?_⟩
  intro A hA
  obtain ⟨i, rfl⟩ := hB hA
  apply lexDecides b _ i
  intro p hp q hq hpq
  have eq : decide (LexLE B p q) = b := hom p hp q hq hpq
  rw [← eq, decide_eq_true_iff]

/-- Positive sets remain positive when an initial segment is discarded. -/
lemma trim (hI : Law I) {H : Set ℕ} (hH : H ∉ I) (k : ℕ) :
    H ∩ Ici k ∉ I := by
  intro h
  apply hH
  refine hI.lower ?_ (hI.union h (hI.finite (finite_Iio k)))
  intro p hp
  rcases le_or_gt k p with hkp | hpk
  · exact Or.inl ⟨hp, hkp⟩
  · exact Or.inr hpk

/-- A positive set deciding the members of a finite cover modulo the ideal
must eventually lie in at least one of them. -/
lemma goodOption (hI : Law I) {H R : Set ℕ} (hH : H ∉ I) (hR : TailIn H R)
    {F : Set (Set ℕ)} (hF : F.Finite) (hc : R \ ⋃₀ F ∈ I)
    (hd : ∀ A ∈ F, TailIn H A ∨ TailIn H Aᶜ) :
    ∃ A ∈ F, TailIn H A := by
  by_contra h
  have allOut : ∀ A ∈ F, ∃ n : ℕ, ∀ p ∈ H, n ≤ p → p ∉ A :=
    fun A hA => (hd A hA).resolve_left (fun ha => h ⟨A, hA, ha⟩)
  choose! f hf using allOut
  obtain ⟨k, hk⟩ := (hF.image f).bddAbove
  obtain ⟨n, hn⟩ := hR
  apply trim hI hH (max k n)
  refine hI.lower ?_ hc
  rintro p ⟨hp, hkp⟩
  obtain ⟨h₁, h₂⟩ := max_le_iff.mp (mem_Ici.mp hkp)
  refine ⟨hn p hp h₂, ?_⟩
  intro hu
  obtain ⟨A, hA, hpA⟩ := mem_sUnion.mp hu
  exact hf A hA p hp ((hk (mem_image_of_mem f hA)).trans h₁) hpA

/-- A second coloring spaces successive choices far enough apart. The
increasing enumeration has positive range, even after an initial cutoff. -/
lemma spaced (hI : Law I) (hRam : Ramsey I) {H : Set ℕ} (hH : H ∉ I)
    (k : ℕ) (g : ℕ → ℕ) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ range a ∉ I ∧ (∀ n, a n ∈ H) ∧
      k ≤ a 0 ∧ ∀ n, g (a n) ≤ a (n+1) := by
  obtain ⟨Y, hY, hpos, b, hom⟩ :=
    hRam (H ∩ Ici k) (trim hI hH k) (fun p q => decide (g p ≤ q))
  have hi : Y.Infinite := fun hf => hpos (hI.finite hf)
  have hb : b = true := by
    obtain ⟨p, hp⟩ := hi.nonempty
    obtain ⟨q, hq, lt⟩ := hi.exists_gt (max p (g p))
    obtain ⟨hpq, hgq⟩ := max_lt_iff.mp lt
    exact (hom p hp q hq hpq).symm.trans (decide_eq_true hgq.le)
  let a := Nat.nth (fun p => p ∈ Y)
  have hmono : StrictMono a := Nat.nth_strictMono hi
  have hmem : ∀ n, a n ∈ Y := Nat.nth_mem_of_infinite hi
  have hrange : range a = Y := Nat.range_nth_of_infinite hi
  refine ⟨a, hmono, by rwa [hrange], fun n => (hY (hmem n)).1, (hY (hmem 0)).2, ?_⟩
  intro n
  exact of_decide_eq_true ((hom _ (hmem n) _ (hmem (n+1))
    (hmono (Nat.lt_succ_self n))).trans hb)

variable {S : Type*} (F : S → Set (Set ℕ)) (go : S → Set ℕ → ℕ → S) (root : S)

/-- An overestimate of states reachable using outputs below the given bound.
At stage n we may skip n or take a transition with output n. We include even
the default transitions for options whose reservoir does not contain n. -/
def reach : ℕ → Set S
  | 0 => {root}
  | n+1 => reach n ∪ ⋃ b ∈ reach n, (fun A => go b A n) '' F b

lemma reachMono : Monotone (reach F go root) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [reach]
  exact subset_union_left

lemma reachFinite (hF : ∀ b, (F b).Finite) (n : ℕ) :
    (reach F go root n).Finite := by
  induction n with
  | zero => exact finite_singleton root
  | succ n ih =>
    rw [reach]
    exact ih.union (ih.biUnion (fun b _ => (hF b).image _))

lemma reachNext {n : ℕ} {b : S} {A : Set ℕ}
    (hb : b ∈ reach F go root n) (hA : A ∈ F b) :
    go b A n ∈ reach F go root (n+1) := by
  rw [reach]
  exact Or.inr (mem_iUnion₂.mpr ⟨b, hb, mem_image_of_mem _ hA⟩)

end Path

open Path in
/-- Given a finite cover modulo I at each state, suppose one can output any
point of any offered set and continue with its strict upper tail as reservoir.
Then there is a path from the given root with strictly increasing outputs and
positive range. No countability hypothesis on the space of states is needed. -/
theorem positivePath {I : Set (Set ℕ)} (hI : Law I) (hRam : Ramsey I)
    {S : Type*} (R : S → Set ℕ) (Step : S → ℕ → S → Prop)
    (root : S) (hroot : R root = univ)
    (hcover : ∀ b, ∃ F : Set (Set ℕ), F.Finite ∧ R b \ ⋃₀ F ∈ I ∧
      ∀ A ∈ F, ∀ a ∈ A, ∃ c, Step b a c ∧ R c = A ∩ Ioi a) :
    ∃ (b : ℕ → S) (a : ℕ → ℕ), b 0 = root ∧ StrictMono a ∧ range a ∉ I ∧
      ∀ n, Step (b n) (a n) (b (n+1)) := by
  choose F hF hc ht using hcover
  choose! go hstep hres using ht
  -- Decide all the options on the countable union of the finite levels.
  let T := reach F go root
  have hfin : ∀ n, (T n).Finite := reachFinite F go root hF
  have hmono : Monotone T := reachMono F go root
  let C : Set (Set ℕ) := ⋃ n, ⋃ b ∈ T n, F b
  have hC : C.Countable :=
    countable_iUnion fun n => ((hfin n).biUnion (fun b _ => hF b)).countable
  obtain ⟨H, hH, hd⟩ := decideFamily hI hRam C hC
  -- Fix one of the options containing a tail of H at each relevant state.
  have good : ∀ b, (∃ n, b ∈ T n) → TailIn H (R b) → ∃ A ∈ F b, TailIn H A := by
    rintro b ⟨n, hb⟩ hR
    apply goodOption hI hH hR (hF b) (hc b)
    exact fun A hA => hd A (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨b, hb, hA⟩⟩)
  choose! opt hop cut hcut using good
  -- Bound every cutoff at level p+1 in order to choose the point after p.
  have bounds : ∀ p : ℕ, ∃ m, ∀ b ∈ T (p+1), cut b ≤ m := by
    intro p
    obtain ⟨m, hm⟩ := ((hfin (p+1)).image cut).bddAbove
    exact ⟨m, fun b hb => hm (mem_image_of_mem cut hb)⟩
  choose g hg using bounds
  obtain ⟨a, ha, hpos, hmem, hzero, hgap⟩ := spaced hI hRam hH (cut root) g
  let b : ℕ → S := Nat.rec root (fun n s => go s (opt s) (a n))
  have next (n : ℕ) : b (n+1) = go (b n) (opt (b n)) (a n) := rfl
  have inv : ∀ n, b n ∈ T (a n) ∧ TailIn H (R (b n)) ∧ cut (b n) ≤ a n := by
    intro n
    induction n with
    | zero =>
      have hr : root ∈ T 0 := mem_singleton root
      refine ⟨hmono (Nat.zero_le (a 0)) hr, ?_, hzero⟩
      change TailIn H (R root)
      rw [hroot]
      exact ⟨0, fun _ _ _ => mem_univ _⟩
    | succ n ih =>
      obtain ⟨hb, htail, hle⟩ := ih
      have hr : ∃ k, b n ∈ T k := ⟨_, hb⟩
      have ho := hop (b n) hr htail
      have hnow := hcut (b n) hr htail (a n) (hmem n) hle
      have hn : b (n+1) ∈ T (a n+1) := reachNext F go root hb ho
      refine ⟨hmono (Nat.succ_le_of_lt (ha (Nat.lt_succ_self n))) hn, ?_,
        (hg (a n) _ hn).trans (hgap n)⟩
      rw [next, hres _ _ ho _ hnow]
      refine ⟨a n + 1, ?_⟩
      intro p hp hnp
      exact ⟨hcut (b n) hr htail p hp (hle.trans (Nat.le_of_succ_le hnp)), hnp⟩
  refine ⟨b, a, rfl, ha, hpos, ?_⟩
  intro n
  obtain ⟨hb, htail, hle⟩ := inv n
  have hr : ∃ k, b n ∈ T k := ⟨_, hb⟩
  exact hstep _ _ (hop _ hr htail) _ (hcut _ hr htail _ (hmem n) hle)

end TallIdeal

end

end _Consolidated_006

-- Source: TopologyByExample.Vendor.TallIdeal.ResidualSelection
section _Consolidated_007

/-!
# Locally constant choices on a residual set

A family of open sets with dense union admits a selector which is locally
constant on a dense open set. This applies to arbitrary index types, as
needed in both category arguments of §2 of the analytic obstruction.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
namespace TallIdeal

open Set Filter Topology

/-- Choose the first available tag in a well-order. For a nonempty open
test region, the first tag meeting it is the choice throughout their
intersection. The values outside the union do not matter. -/
theorem exists_residual_locallyConstant {T Y : Type*} [Nonempty T] [TopologicalSpace Y]
    (U : T → Set Y) (hU : ∀ t, IsOpen (U t)) (hd : Dense (⋃ t, U t)) :
    ∃ f : Y → T, ∀ᶠ y in residual Y, y ∈ U (f y) ∧ ∀ᶠ z in 𝓝 y, f z = f y := by
  obtain ⟨ord, wf⟩ := exists_wellFoundedLT T
  have hsel (y : Y) : ∃ t : T, ∀ i, y ∈ U i → y ∈ U t ∧ t ≤ i := by
    by_cases h : {i | y ∈ U i}.Nonempty
    · obtain ⟨t, ht, hmin⟩ := wellFounded_lt.has_min _ h
      exact ⟨t, fun i hi => ⟨ht, le_of_not_gt (hmin i hi)⟩⟩
    · exact ⟨Classical.arbitrary T, fun i hi => (h ⟨i, hi⟩).elim⟩
  choose f hf using hsel
  refine ⟨f, mem_of_superset (residual_of_dense_open isOpen_interior ?_) interior_subset⟩
  apply dense_iff_inter_open.mpr
  intro W hW hne
  have hex : {t | (W ∩ U t).Nonempty}.Nonempty := by
    obtain ⟨y, hy, hu⟩ := hd.inter_open_nonempty W hW hne
    obtain ⟨t, ht⟩ := mem_iUnion.mp hu
    exact ⟨t, y, hy, ht⟩
  obtain ⟨t, ⟨y, hy, ht⟩, hmin⟩ := wellFounded_lt.has_min _ hex
  have hconst (z : Y) (hz : z ∈ W ∩ U t) : f z = t := by
    obtain ⟨hu, hle⟩ := hf z t hz.2
    exact le_antisymm hle (le_of_not_gt (hmin _ ⟨z, hz.1, hu⟩))
  have ho := hW.inter (hU t)
  refine ⟨y, hy, mem_interior.mpr ⟨W ∩ U t, ?_, ho, hy, ht⟩⟩
  intro z hz
  refine ⟨(hf z t hz.2).1, ?_⟩
  exact mem_of_superset (ho.mem_nhds hz) fun w hw => (hconst w hw).trans (hconst z hz).symm

end TallIdeal

end
end

end _Consolidated_007

-- Source: TopologyByExample.Vendor.TallIdeal.FactA
section _Consolidated_008

/-!
# The Baire property for projections with Baire-space witnesses

The base need not be second countable, metrizable or a Baire space.
We use the closed sets of points where a given projection is locally
nonmeagre. Off a meagre exception, membership in the closed set for a
prefix implies membership in one of the closed sets for its children.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
namespace TallIdeal

open Filter Set Topology

variable {X : Type*} [TopologicalSpace X]

theorem exists_open_of_not_isMeagre {s : Set X}
    (hs : BaireMeasurableSet s) (hm : ¬ IsMeagre s) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ᶠ x in residual X, x ∈ U → x ∈ s := by
  obtain ⟨U, hU, he⟩ := hs.residualEq_isOpen
  have he' := eventuallyEqSet_iff.mp he
  refine ⟨U, hU, ?_, he'.mono fun _ hx => hx.mpr⟩
  by_contra h
  apply hm
  exact he'.mono fun x hx hxs => h ⟨x, hx.mp hxs⟩

namespace FactA

/-- Points where the set is nonmeagre on every open neighborhood. -/
def core (E : Set X) : Set X :=
  {x | ∀ U : Set X, IsOpen U → x ∈ U → ¬ IsMeagre (U ∩ E)}

lemma isClosed_core (E : Set X) : IsClosed (core E) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  change ¬ ∀ U : Set X, IsOpen U → x ∈ U → ¬ IsMeagre (U ∩ E) at hx
  push Not at hx
  obtain ⟨U, hU, hxU, hm⟩ := hx
  exact mem_of_superset (hU.mem_nhds hxU) (fun _ hy h => h _ hU hy hm)

lemma core_subset_closure {E S : Set X} (h : ∀ᶠ x in residual X, x ∈ E → x ∈ S) :
    core E ⊆ closure S := by
  intro x hx
  by_contra hxc
  exact hx _ isClosed_closure.isOpen_compl hxc
    (h.mono fun _ hy hmem => hmem.1 (subset_closure (hy hmem.2)))

lemma core_minimal {E S : Set X} (hS : BaireMeasurableSet S)
    (h : ∀ᶠ x in residual X, x ∈ E → x ∈ S) :
    ∀ᶠ x in residual X, x ∈ core E → x ∈ S := by
  obtain ⟨U, hU, hsu⟩ := hS.residualEq_isOpen
  have heu : ∀ᶠ x in residual X, x ∈ E → x ∈ U := by
    filter_upwards [h, eventuallyEqSet_iff.mp hsu] with x hx he
    exact fun hxE => he.mp (hx hxE)
  filter_upwards [eventuallyEqSet_iff.mp (closure_residualEq hU.isLocallyClosed),
    eventuallyEqSet_iff.mp hsu] with x hc he
  exact fun hx => he.mpr (hc.mp (core_subset_closure heu hx))

/-- The first k entries of a Baire-space point. -/
def pref (y : ℕ → ℕ) (k : ℕ) : List ℕ := List.ofFn (fun i : Fin k => y i)

lemma pref_succ (y : ℕ → ℕ) (k : ℕ) :
    pref y (k + 1) = (pref y k).concat (y k) := by
  unfold pref
  rw [List.ofFn_succ']
  rfl

/-- Project to the first coordinate after restricting the second to the given prefix. -/
def proj (C : Set (X × (ℕ → ℕ))) (t : List ℕ) : Set X :=
  {x | ∃ y, (x, y) ∈ C ∧ pref y t.length = t}

omit [TopologicalSpace X] in
lemma proj_subset_iUnion (C : Set (X × (ℕ → ℕ))) (t : List ℕ) :
    proj C t ⊆ ⋃ d : ℕ, proj C (t.concat d) := by
  rintro x ⟨y, hy, ht⟩
  refine mem_iUnion.mpr ⟨y t.length, y, hy, ?_⟩
  rw [List.length_concat, pref_succ, ht]

lemma mem_of_forall_closure {C : Set (X × (ℕ → ℕ))} (hC : IsClosed C)
    {x : X} {y : ℕ → ℕ} (h : ∀ k, x ∈ closure (proj C (pref y k))) : (x, y) ∈ C := by
  by_contra hxy
  have hmem : Cᶜ ∈ 𝓝 (x,y) := hC.isOpen_compl.mem_nhds hxy
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hmem
  obtain ⟨U, hU, V, hV, huv⟩ := hmem
  have aux (k : ℕ) : ∃ b : ℕ → ℕ, b ∉ V ∧ pref b k = pref y k := by
    obtain ⟨a, hau, b, hab, hb⟩ := mem_closure_iff_nhds.mp (h k) U hU
    have hl : (pref y k).length = k := List.length_ofFn
    rw [hl] at hb
    exact ⟨b, fun hbv => huv (show (a,b) ∈ U ×ˢ V from ⟨hau,hbv⟩) hab, hb⟩
  choose b hneg hpre using aux
  have ht : Tendsto b atTop (𝓝 y) := by
    rw [tendsto_pi_nhds]
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with k hik
    exact (congrFun (List.ofFn_injective (hpre k)) ⟨i,hik⟩).symm
  obtain ⟨k, hk⟩ := (ht.eventually (show ∀ᶠ v in 𝓝 y, v ∈ V from hV)).exists
  exact hneg k hk

omit [TopologicalSpace X] in
lemma branch {F : List ℕ → Set X} {x : X} (hroot : x ∈ F [])
    (hnext : ∀ t, x ∈ F t → ∃ d, x ∈ F (t.concat d)) :
    ∃ y : ℕ → ℕ, ∀ k, x ∈ F (pref y k) := by
  classical
  have aux (t : List ℕ) : ∃ d, x ∈ F t → x ∈ F (t.concat d) := by
    by_cases ht : x ∈ F t
    · obtain ⟨d, hd⟩ := hnext t ht
      exact ⟨d, fun _ => hd⟩
    · exact ⟨0, fun h => (ht h).elim⟩
  choose digit hdigit using aux
  let path : ℕ → List ℕ := Nat.rec [] (fun _ t => t.concat (digit t))
  let y : ℕ → ℕ := fun k => digit (path k)
  have he (k : ℕ) : pref y k = path k := by
    induction k with
    | zero => simp [pref, path]
    | succ k ih =>
      rw [pref_succ, ih]
  refine ⟨y, fun k => ?_⟩
  rw [he]
  induction k with
  | zero => exact hroot
  | succ k ih => exact hdigit (path k) ih

lemma dense_open_sequence {s : Set X} (h : s ∈ residual X) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ n, Dense (U n)) ∧
      ∀ x, (∀ n, x ∈ U n) → x ∈ s := by
  obtain ⟨S, hop, hd, hc, hsub⟩ := mem_residual_iff.mp h
  obtain ⟨U, hU⟩ := (hc.insert univ).exists_eq_range (Set.insert_nonempty _ _)
  have hall (n) : U n ∈ insert (univ : Set X) S := by
    rw [hU]
    exact mem_range_self n
  refine ⟨U, ?_, ?_, ?_⟩
  · intro n
    rcases Set.mem_insert_iff.mp (hall n) with he | hs
    · rw [he]
      exact isOpen_univ
    · exact hop _ hs
  · intro n
    rcases Set.mem_insert_iff.mp (hall n) with he | hs
    · rw [he]
      exact dense_univ
    · exact hd _ hs
  · intro x hx
    apply hsub
    rw [mem_sInter]
    intro V hV
    have hv' : V ∈ insert (univ : Set X) S := Set.mem_insert_of_mem _ hV
    rw [hU] at hv'
    obtain ⟨n, rfl⟩ := hv'
    exact hx n

/-- A residual locally constant selector can splice arbitrarily many
open dense conditions into one residual condition. -/
lemma selected_dense {T : Type*} {f : X → T}
    (hf : ∀ᶠ x in residual X, ∀ᶠ y in 𝓝 x, f y = f x)
    (U : T → Set X) (ho : ∀ t, IsOpen (U t)) (hd : ∀ t, Dense (U t)) :
    ∀ᶠ x in residual X, x ∈ U (f x) := by
  let D := interior {x | x ∈ U (f x)}
  filter_upwards [hf, eventuallyEqSet_iff.mp (closure_residualEq
    (show IsOpen D from isOpen_interior).isLocallyClosed)] with x hx hcl
  apply interior_subset (hcl.mp ?_)
  rw [mem_closure_iff]
  intro W hw hxw
  obtain ⟨V, hV, hVo, hxV⟩ := eventually_nhds_iff.mp hx
  obtain ⟨y, ⟨hyw, hyv⟩, hyu⟩ := (hd (f x)).inter_open_nonempty
    (W ∩ V) (hw.inter hVo) ⟨x, hxw, hxV⟩
  refine ⟨y, hyw, mem_interior.mpr ⟨V ∩ U (f x), ?_, hVo.inter (ho _), hyv, hyu⟩⟩
  intro z hz
  change z ∈ U (f z)
  rw [hV z hz.1]
  exact hz.2

/-- The part of a set outside its core is locally meagre, hence meagre. -/
lemma cover (E : Set X) : ∀ᶠ x in residual X, x ∈ E → x ∈ core E := by
  let B := E \ core E
  let T := {u : Set X // IsOpen u ∧ IsMeagre (u ∩ B)}
  have : Nonempty T := ⟨⟨∅, isOpen_empty, by rw [empty_inter]; exact IsMeagre.empty⟩⟩
  let U : T → Set X := fun t => t.val
  have hd : Dense (⋃ t, U t) := by
    rw [dense_iff_inter_open]
    intro W hw hne
    by_cases h : (W ∩ B).Nonempty
    · obtain ⟨x, hxW, _, hxcore⟩ := h
      change ¬ ∀ V : Set X, IsOpen V → x ∈ V → ¬ IsMeagre (V ∩ E) at hxcore
      push Not at hxcore
      obtain ⟨V, hV, hxV, hm⟩ := hxcore
      let t : T := ⟨V, hV, IsMeagre.mono (s := V ∩ E) (t := V ∩ B) (fun _ hy => ⟨hy.1, hy.2.1⟩) hm⟩
      exact ⟨x, hxW, mem_iUnion.mpr ⟨t, hxV⟩⟩
    · have hm : IsMeagre (W ∩ B) := by
        rw [Set.not_nonempty_iff_eq_empty.mp h]
        exact IsMeagre.empty
      obtain ⟨x, hx⟩ := hne
      exact ⟨x, hx, mem_iUnion.mpr ⟨⟨W, hw, hm⟩, hx⟩⟩
  obtain ⟨f, hf⟩ := exists_residual_locallyConstant U (fun t => t.property.1) hd
  choose G hop hden hsub using fun t : T =>
    dense_open_sequence (s := (U t ∩ B)ᶜ) t.property.2
  have hall : ∀ᶠ x in residual X, ∀ n, x ∈ G (f x) n :=
    eventually_countable_forall.mpr fun n =>
      selected_dense (hf.mono fun _ hx => hx.2) (fun t => G t n)
        (fun t => hop t n) (fun t => hden t n)
  filter_upwards [hf, hall] with x hx hg
  intro hxE
  by_contra hxcore
  exact hsub (f x) x hg ⟨hx.1, hxE, hxcore⟩

end FactA

open FactA in
/-- Closed projections with Baire-space witnesses have the Baire property
in an arbitrary topological space. -/
theorem baireMeasurableSet_projection {C : Set (X × (ℕ → ℕ))} (hC : IsClosed C) :
    BaireMeasurableSet {x | ∃ y, (x, y) ∈ C} := by
  let F (t : List ℕ) := core (proj C t)
  have hF (t) : BaireMeasurableSet (F t) := by
    exact ((isClosed_core (proj C t)).isOpen_compl.baireMeasurableSet).of_compl
  have hn (t) : ∀ᶠ x in residual X, x ∈ F t → ∃ d, x ∈ F (t.concat d) := by
    have hu : ∀ᶠ x in residual X, x ∈ proj C t → x ∈ ⋃ d : ℕ, F (t.concat d) := by
      filter_upwards [eventually_countable_forall.mpr
        (fun d : ℕ => cover (proj C (t.concat d)))] with x hx
      intro ht
      obtain ⟨d,hd⟩ := mem_iUnion.mp (proj_subset_iUnion C t ht)
      exact mem_iUnion.mpr ⟨d,hx d hd⟩
    have hi := core_minimal (BaireMeasurableSet.iUnion
      (fun d : ℕ => hF (t.concat d))) hu
    exact hi.mono fun _ hx hf => mem_iUnion.mp (hx hf)
  apply (hF []).congr
  rw [eventuallyEqSet_iff]
  filter_upwards [cover (proj C []), eventually_countable_forall.mpr hn] with x hx hn'
  constructor
  · intro hroot
    obtain ⟨y, hy⟩ := branch (F := F) hroot hn'
    exact ⟨y, mem_of_forall_closure hC fun k =>
      core_subset_closure (.of_forall fun _ he => he) (hy k)⟩
  · rintro ⟨y, hy⟩
    exact hx ⟨y, hy, by simp [pref]⟩

end TallIdeal

end
end

end _Consolidated_008

-- Source: TopologyByExample.Vendor.TallIdeal.FactB
section _Consolidated_009

/-!
# Fact B of the analytic obstruction

Comeager sections of a downward relation with the Baire property give a
comeager relation. The first factor is a stream of elements of a discrete
partially ordered set with bottom. Neither factor needs a countable base.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
namespace TallIdeal

open Set Filter Topology PiNat

variable {α Y : Type*} [TopologicalSpace α] [DiscreteTopology α] [TopologicalSpace Y]

namespace FactB

/-- Extract a sequence of dense open sets without assuming the ambient
space is Baire. -/
private lemma dense_opens {s : Set Y} (hs : s ∈ residual Y) :
    ∃ G : ℕ → Set Y, (∀ n, IsOpen (G n)) ∧ (∀ n, Dense (G n)) ∧
      ∀ y, (∀ n, y ∈ G n) → y ∈ s := by
  obtain ⟨S, ho, hd, hc, hsub⟩ := mem_residual_iff.mp hs
  rcases S.eq_empty_or_nonempty with h | h
  · subst S
    exact ⟨fun _ => univ, fun _ => isOpen_univ, fun _ => dense_univ,
      fun y _ => hsub (by simp)⟩
  obtain ⟨G, rfl⟩ := hc.exists_eq_range h
  rw [sInter_range] at hsub
  exact ⟨G, fun i => ho _ (mem_range_self i), fun i => hd _ (mem_range_self i),
    fun y hy => hsub (mem_iInter.mpr hy)⟩

private lemma cylinder_nhds {x : ℕ → α} {U : Set (ℕ → α)} (hu : U ∈ 𝓝 x) :
    ∃ m, cylinder x m ⊆ U := by
  obtain ⟨V, hsub, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨_, ⟨z, m, rfl⟩, hz, hinc⟩ :=
    (isTopologicalBasis_cylinders (fun _ => α)).exists_subset_of_mem_open hx ho
  exact ⟨m, (mem_cylinder_iff_eq.mp hz) ▸ hinc.trans hsub⟩

private lemma rectangle {G : Set ((ℕ → α) × Y)} (ho : IsOpen G) {x : ℕ → α} {y : Y}
    (hp : (x, y) ∈ G) :
    ∃ m V, IsOpen V ∧ y ∈ V ∧ cylinder x m ×ˢ V ⊆ G := by
  obtain ⟨A, hA, B, hB, hsub⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hp)
  obtain ⟨m, hm⟩ := cylinder_nhds hA
  exact ⟨m, interior B, isOpen_interior, mem_interior_iff_mem_nhds.mpr hB,
    (Set.prod_mono hm interior_subset).trans hsub⟩

private structure Tag (α : Type*) where
  seq : ℕ → α
  len : ℕ

private abbrev Tags (α Y : Type*) [TopologicalSpace Y] :=
  {t : Y → Tag α // ∀ᶠ y in residual Y, ∀ᶠ z in 𝓝 y, t z = t y}

variable [PartialOrder α] [OrderBot α]

/-- The cutoff k is an absolute coordinate. Between the old length and k
the lower stream must take the least value. -/
private def Step (G : Set ((ℕ → α) × Y)) (k : ℕ) (y : Y) (a b : Tag α) : Prop :=
  a.len < b.len ∧ k ≤ b.len ∧ b.seq ∈ cylinder a.seq a.len ∧
    (∀ i, a.len ≤ i → i < k → b.seq i = ⊥) ∧
    ∀ z ∈ cylinder b.seq b.len, (z, y) ∈ G

variable [BaireSpace Y]

/-- Advance all tags, first meeting the padding requirement and then
refining to a rectangle in the prescribed dense open set. -/
private lemma advance {G : Set ((ℕ → α) × Y)} (ho : IsOpen G) (hd : Dense G)
    (k : ℕ) (a : Tags α Y) :
    ∃ b : Tags α Y, ∀ᶠ y in residual Y, Step G k y (a.val y) (b.val y) := by
  let U (b : Tag α) := interior {y | Step G k y (a.val y) b}
  have hu : Dense (⋃ b, U b) := by
    apply dense_iff_inter_open.mpr
    intro W hW hne
    obtain ⟨y, hy, hloc⟩ := (dense_of_mem_residual a.property).inter_open_nonempty W hW hne
    obtain ⟨V, hinc, hv, hyv⟩ := mem_nhds_iff.mp (inter_mem (hW.mem_nhds hy) hloc)
    let t := a.val y
    let x (i : ℕ) := if i < t.len then t.seq i else ⊥
    let m := max (t.len + 1) k
    obtain ⟨⟨z, y'⟩, ⟨hz, hy'⟩, hg⟩ := hd.inter_open_nonempty (cylinder x m ×ˢ V)
      ((isOpen_cylinder _ x m).prod hv) ⟨(x, y), self_mem_cylinder _ _, hyv⟩
    obtain ⟨n, D, hD, hyD, hsub⟩ := rectangle ho hg
    change z ∈ cylinder x m at hz
    refine ⟨y', (hinc hy').1, mem_iUnion.mpr ⟨⟨z, max m n⟩, ?_⟩⟩
    apply mem_interior.mpr
    refine ⟨V ∩ D, ?_, hv.inter hD, hy', hyD⟩
    rintro y'' ⟨hyV, hyD'⟩
    have heq : a.val y'' = t := (hinc hyV).2
    change Step G k y'' (a.val y'') ⟨z, max m n⟩
    rw [heq]
    refine ⟨by dsimp [m]; omega, by dsimp [m]; omega, ?_, ?_, ?_⟩
    · intro i hi
      change z i = _
      rw [hz i (by unfold m; omega), show x i = _ from ite_eq_left hi]
    · intro i hli hik
      change z i = _
      rw [hz i (by unfold m; omega), show x i = _ from ite_eq_right hli.not_gt]
    · intro z' hz'
      exact hsub ⟨cylinder_anti _ (le_max_right m n) hz', hyD'⟩
  let _ : Nonempty (Tag α) := ⟨⟨fun _ => ⊥, 0⟩⟩
  obtain ⟨b, hb⟩ := exists_residual_locallyConstant U (fun _ => isOpen_interior) hu
  exact ⟨⟨b, hb.mono fun _ h => h.2⟩, hb.mono fun y h =>
    show y ∈ {z | Step G k z (a.val z) (b y)} from interior_subset h.1⟩

/-- For a chosen point y all finite histories of cutoffs are available
simultaneously. We store each history in reverse chronological order. -/
private lemma tag_tree (G : ℕ → Set ((ℕ → α) × Y)) (ho : ∀ n, IsOpen (G n))
    (hd : ∀ n, Dense (G n)) (V : Set Y) (hv : IsOpen V) (hne : V.Nonempty)
    (t : Tag α) :
    ∃ y ∈ V, ∃ b : List ℕ → Tag α, b [] = t ∧
      ∀ h k, Step (G h.length) k y (b h) (b (k :: h)) := by
  have hex (n k : ℕ) (a : Tags α Y) :
      ∃ b : Tags α Y, ∀ᶠ y in residual Y, Step (G n) k y (a.val y) (b.val y) :=
    advance (ho n) (hd n) k a
  choose next hnext using hex
  let start : Tags α Y :=
    ⟨fun _ => t, Eventually.of_forall fun _ => Eventually.of_forall fun _ => rfl⟩
  let B : List ℕ → Tags α Y := List.rec start (fun k h b => next h.length k b)
  have hall : ∀ᶠ y in residual Y, ∀ (h : List ℕ) (k : ℕ),
      Step (G h.length) k y ((B h).val y) ((B (k :: h)).val y) :=
    eventually_countable_forall.mpr fun h => eventually_countable_forall.mpr fun k =>
      hnext h.length k (B h)
  obtain ⟨y, hy, hp⟩ := (dense_of_mem_residual hall).inter_open_nonempty V hv hne
  exact ⟨y, hy, fun h => (B h).val y, rfl, hp⟩

/-- Read each coordinate from the first stage at which it is guaranteed
to have stabilized. This is the fusion step for both streams. -/
private lemma fuse {β : Type*} (s : ℕ → ℕ → β) (m : ℕ → ℕ)
    (hinc : ∀ n, m n < m (n + 1)) (hfix : ∀ n, s (n + 1) ∈ cylinder (s n) (m n)) :
    ∀ n, (fun i => s (i + 1) i) ∈ cylinder (s n) (m n) := by
  have hm : StrictMono m := strictMono_nat_of_lt_succ hinc
  have hstable (i n k : ℕ) (hn : n ≤ k) (hi : i < m n) : s k i = s n i := by
    induction k, hn using Nat.le_induction with
    | base => rfl
    | succ k hnk ih => exact (hfix k i (hi.trans_le (hm.monotone hnk))).trans ih
  intro n i hi
  rcases le_total n (i + 1) with h | h
  · exact hstable _ _ _ h hi
  · exact (hstable _ _ _ h ((Nat.lt_succ_self i).trans_le (hm.id_le (i + 1)))).symm

/-- The upper stream together with the history selecting the lower tag. -/
private structure State (b : List ℕ → Tag α) where
  hist : List ℕ
  seq : ℕ → α
  le : (b hist).seq ≤ seq

omit [TopologicalSpace Y] [BaireSpace Y] in
/-- Given the tree of lower tags, the upper stream can meet an arbitrary
sequence of dense open sets. At each stage its next decision is made before
asking the tree to pad the lower stream to the corresponding cutoff. -/
private lemma play {G : ℕ → Set ((ℕ → α) × Y)} {y : Y} (b : List ℕ → Tag α)
    (hb : ∀ h k, Step (G h.length) k y (b h) (b (k :: h)))
    (H : ℕ → Set (ℕ → α)) (ho : ∀ n, IsOpen (H n)) (hd : ∀ n, Dense (H n)) :
    ∃ x z : ℕ → α, z ≤ x ∧ z ∈ cylinder (b []).seq (b []).len ∧
      (∀ n, x ∈ H n) ∧ ∀ n, (z, y) ∈ G n := by
  have hstep (s : State b) :
      ∃ s' : State b, s'.hist.length = s.hist.length + 1 ∧
        (b s.hist).len < (b s'.hist).len ∧
        s'.seq ∈ cylinder s.seq (b s.hist).len ∧
        (b s'.hist).seq ∈ cylinder (b s.hist).seq (b s.hist).len ∧
        cylinder s'.seq (b s'.hist).len ⊆ H s.hist.length ∧
        ∀ z ∈ cylinder (b s'.hist).seq (b s'.hist).len, (z, y) ∈ G s.hist.length := by
    obtain ⟨p, hp, hh⟩ := (hd s.hist.length).inter_open_nonempty
      (cylinder s.seq (b s.hist).len) (isOpen_cylinder _ _ _) ⟨_, self_mem_cylinder _ _⟩
    obtain ⟨m, hm⟩ := cylinder_nhds ((ho _).mem_nhds hh)
    let k := max (b s.hist).len m
    let t := b (k :: s.hist)
    obtain ⟨hinc, hkt, hfix, hbot, hg⟩ := hb s.hist k
    let q (i : ℕ) := if i < k then p i else t.seq i
    have hle : t.seq ≤ q := by
      intro i
      by_cases hi : i < k
      · rw [show q i = p i from ite_eq_left hi]
        by_cases hj : i < (b s.hist).len
        · exact (hfix i hj).le.trans ((s.le i).trans (hp i hj).symm.le)
        · exact (hbot i (le_of_not_gt hj) hi).le.trans bot_le
      · exact (show q i = t.seq i from ite_eq_right hi).symm.le
    refine ⟨⟨k :: s.hist, q, hle⟩, rfl, hinc, ?_, hfix, ?_, hg⟩
    · intro i hi
      exact (show q i = p i from ite_eq_left (hi.trans_le (le_max_left _ _))).trans (hp i hi)
    · intro x hx
      apply hm
      intro i hi
      have hik : i < k := hi.trans_le (le_max_right _ _)
      exact (hx i (hik.trans_le hkt)).trans (show q i = p i from ite_eq_left hik)
  choose next hnext using hstep
  let start : State b := ⟨[], (b []).seq, le_rfl⟩
  let S : ℕ → State b := Nat.rec start (fun _ => next)
  let A (n : ℕ) := (S n).seq
  let B (n : ℕ) := (b (S n).hist).seq
  let m (n : ℕ) := (b (S n).hist).len
  have hlen (n : ℕ) : (S n).hist.length = n := by
    induction n with
    | zero => rfl
    | succ n ih => exact (hnext (S n)).1.trans (congrArg Nat.succ ih)
  have hinc (n : ℕ) : m n < m (n + 1) := (hnext (S n)).2.1
  have ha := fuse A m hinc (fun n => (hnext (S n)).2.2.1)
  have hb' := fuse B m hinc (fun n => (hnext (S n)).2.2.2.1)
  refine ⟨_, _, fun i => (S (i + 1)).le i, hb' 0, ?_, ?_⟩
  · intro n
    exact hlen n ▸ (hnext (S n)).2.2.2.2.1 (ha (n + 1))
  · intro n
    exact hlen n ▸ (hnext (S n)).2.2.2.2.2 _ (hb' (n + 1))

end FactB

open FactB in
/-- Fact B. A downward relation with the Baire property and comeager
sections is comeager in the product. We use global dense open sets
witnessing agreement with an open set U, and prove that U meets every
nonempty open rectangle. -/
theorem factB [PartialOrder α] [OrderBot α] [BaireSpace Y]
    {P : Set ((ℕ → α) × Y)} (hP : BaireMeasurableSet P)
    (hdown : ∀ ⦃x z : ℕ → α⦄ ⦃y : Y⦄, z ≤ x → (x, y) ∈ P → (z, y) ∈ P)
    (hsec : ∀ y : Y, {x | (x, y) ∈ P} ∈ residual (ℕ → α)) :
    P ∈ residual ((ℕ → α) × Y) := by
  obtain ⟨U, ho, he⟩ := hP.residualEq_isOpen
  have hres : {p | p ∈ P ↔ p ∈ U} ∈ residual ((ℕ → α) × Y) := eventuallyEqSet_iff.mp he
  obtain ⟨G, hGo, hGd, hG⟩ := dense_opens hres
  have hu : Dense U := by
    apply dense_iff_inter_open.mpr
    rintro W hW ⟨⟨p, q⟩, hpq⟩
    obtain ⟨m, V, hv, hq, hsub⟩ := rectangle hW hpq
    obtain ⟨y, hy, b, hstart, hb⟩ := tag_tree G hGo hGd V hv ⟨q, hq⟩ ⟨p, m⟩
    obtain ⟨H, hHo, hHd, hH⟩ := dense_opens (hsec y)
    obtain ⟨x, z, hle, hz, hxH, hzy⟩ := play b hb H hHo hHd
    rw [hstart] at hz
    have hx : (x, y) ∈ P := hH x hxH
    have heq : (z, y) ∈ P ↔ (z, y) ∈ U := hG (z, y) hzy
    exact ⟨(z, y), hsub ⟨hz, hy⟩, heq.mp (hdown hle hx)⟩
  exact mem_of_superset (inter_mem hres (residual_of_dense_open ho hu))
    fun _ h => h.1.mpr h.2

end TallIdeal

end
end

end _Consolidated_009

-- Source: TopologyByExample.Vendor.TallIdeal.Rows
section _Consolidated_010

/-!
# Small pieces in a tower

The alphabet consists of small subsets of naturals, ordered by inclusion
and given the discrete topology. A stream codes one small piece per level,
intersected with that level before taking the union.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TallIdeal

variable {I : Set (Set ℕ)}

/-- One letter of the alphabet of small sets. -/
structure Cell (hI : Law I) where
  /-- The subset represented by this letter. -/
  val : Set ℕ
  small : val ∈ I

variable {hI : Law I}

instance : PartialOrder (Cell hI) :=
  PartialOrder.lift Cell.val (by
    rintro ⟨s, hs⟩ ⟨t, ht⟩ h
    change s = t at h
    subst t
    rfl)

instance : OrderBot (Cell hI) where
  bot := ⟨∅, hI.finite Set.finite_empty⟩
  bot_le _ := Set.empty_subset _

instance : TopologicalSpace (Cell hI) := ⊥
instance : DiscreteTopology (Cell hI) := ⟨rfl⟩

/-- The row space, homeomorphic to any finite nonzero power of itself. -/
abbrev Row (hI : Law I) := ℕ → Cell hI

namespace Tower

variable {R : Set ℕ} {U : Ultrafilter ℕ} (t : Tower I R U)

/-- Union of the pieces of a row along their tower levels. -/
def collect (x : Row hI) : Set ℕ := ⋃ i, (x i).val ∩ t.A i

theorem collect_small (x : Row hI) : t.collect x ∈ I :=
  t.small _ (fun _ => inter_subset_right)
    (fun i => hI.lower inter_subset_left (x i).small)

theorem collect_sub (x : Row hI) : t.collect x ⊆ R :=
  iUnion_subset fun i => inter_subset_right.trans (t.sub i)

theorem collect_mono : Monotone (t.collect (hI := hI)) := by
  intro x y h
  exact iUnion_mono fun i _ hi => ⟨h i hi.1, hi.2⟩

/-- Membership of j only depends on letters of index at most j. -/
theorem collect_bits : ClopenBits (t.collect (hI := hI)) := by
  intro j
  let E (i : ℕ) := {x : Row hI | j ∈ (x i).val ∩ t.A i}
  have he : {x : Row hI | j ∈ t.collect x} = ⋃ i ∈ Finset.range (j+1), E i := by
    ext x
    simp only [mem_ofPred, collect, mem_iUnion, Finset.mem_range, E]
    constructor
    · rintro ⟨i, hi⟩
      exact ⟨i, Nat.lt_succ_of_le (t.above i j hi.2), hi⟩
    · rintro ⟨i, -, hi⟩
      exact ⟨i, hi⟩
  rw [he]
  exact isClopen_biUnion_finset fun i _ =>
    (isClopen_discrete {a : Cell hI | j ∈ a.val ∩ t.A i}).preimage (continuous_apply i)

/-- Replacing a pinned empty letter with a subset of its level simply
adjoins that set to the collected output. -/
theorem collect_fixNext (q : Row hI) (n : ℕ) (a : Cell hI) (ha : a.val ⊆ t.A n)
    (x : Row hI) :
    t.collect (fixNext q n a x) = t.collect (fixNext q n ⊥ x) ∪ a.val := by
  ext j
  simp only [collect, mem_union, mem_iUnion, mem_inter_iff]
  constructor
  · rintro ⟨i, hi, hj⟩
    by_cases he : i = n
    · subst i
      rw [fixNext_here] at hi
      exact Or.inr hi
    · rw [fixNext_other q he a ⊥] at hi
      exact Or.inl ⟨i, hi, hj⟩
  · rintro (⟨i, hi, hj⟩ | hj)
    · by_cases he : i = n
      · subst i
        rw [fixNext_here] at hi
        exact (Set.notMem_empty j hi).elim
      · rw [fixNext_other q he ⊥ a] at hi
        exact ⟨i, hi, hj⟩
    · exact ⟨n, by rw [fixNext_here]; exact hj, ha hj⟩

/-- Keep the old contribution from the first stream and use the second
stream to provide additional output from the tower. -/
def mix (G : Row hI → Set ℕ) (z : Row hI × Row hI) : Set ℕ :=
  G z.1 ∪ t.collect z.2

theorem mix_mono {G : Row hI → Set ℕ} (hG : Monotone G) : Monotone (t.mix G) := by
  intro x y h
  exact union_subset_union (hG h.1) (t.collect_mono h.2)

theorem mix_bits {G : Row hI → Set ℕ} (hG : ClopenBits G) : ClopenBits (t.mix G) :=
  (hG.comp continuous_fst).union (t.collect_bits.comp continuous_snd)

theorem mix_slice (G : Row hI → Set ℕ) (p q : Row hI) (m n : ℕ)
    (a : Cell hI) (ha : a.val ⊆ t.A n) (x : Row hI) :
    t.mix G (slice p q m n a x) = t.mix G (slice p q m n ⊥ x) ∪ a.val := by
  change G (pin p m (splitRows _ x).1) ∪ t.collect (fixNext q n a (splitRows _ x).2) =
    G (pin p m (splitRows _ x).1) ∪ t.collect (fixNext q n ⊥ (splitRows _ x).2) ∪ a.val
  rw [t.collect_fixNext q n a ha, union_assoc]

end Tower

end TallIdeal

end

end _Consolidated_010

-- Source: TopologyByExample.Vendor.TallIdeal.State
section _Consolidated_011

/-!
# States and the smallness of every path

A state stores its old rows as a single continuous monotone set-valued
function on an unconstrained stream. Fixed letters and omitted coordinates
are built into that function. Only the residual invariant is needed to
obtain compatible finite approximations to an infinite witness.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TallIdeal

variable {I : Set (Set ℕ)}

/-- A reservoir, witness prefix, output so far and residual invariant. -/
structure State (hI : Law I) (p : Param I) where
  /-- The current reservoir of available numbers. -/
  R : Set ℕ
  /-- Length of the prescribed witness prefix. -/
  n : ℕ
  /-- A sequence whose first n values prescribe the witness prefix. -/
  s : ℕ → ℕ
  /-- Numbers already chosen for the output. -/
  out : Set ℕ
  /-- The set contributed by each auxiliary row. -/
  G : Row hI → Set ℕ
  bits : ClopenBits G
  mono : Monotone G
  good : ∀ F ∈ I, F ⊆ R → {x | p.Starts n s (out ∪ G x ∪ F)} ∈ residual (Row hI)

namespace State

variable {hI : Law I} {p : Param I}

/-- Initially there are no constraints on witness, output or reservoir. -/
def root (hI : Law I) (p : Param I) : State hI p where
  R := univ
  n := 0
  s := fun _ => 0
  out := ∅
  G := fun _ => ∅
  bits := clopenBits_const _
  mono := monotone_const
  good := by
    intro F hF _
    obtain ⟨y, hy⟩ := p.onto F hF
    exact Eventually.of_forall fun _ => ⟨y, by simp, by simp [hy]⟩

/-- Add an output point and extend the witness prefix by one digit. -/
def Step (b : State hI p) (a : ℕ) (c : State hI p) : Prop :=
  c.n = b.n + 1 ∧ (∀ i < b.n, c.s i = b.s i) ∧ c.out = insert a b.out

/-- Each state admits some witness to the entire output so far. -/
theorem feasible (b : State hI p) : p.Starts b.n b.s b.out := by
  obtain ⟨x, hx⟩ := (dense_of_mem_residual
    (b.good ∅ (hI.finite Set.finite_empty) (Set.empty_subset _))).nonempty
  exact Param.starts_mono hx (subset_union_left.trans subset_union_left)

/-- The witness prefixes force convergence of arbitrary choices of witnesses.
Continuity of the parametrization keeps each previously emitted point in
the limiting small set. -/
theorem path_small (b : ℕ → State hI p) (a : ℕ → ℕ)
    (hroot : b 0 = root hI p) (step : ∀ n, Step (b n) (a n) (b (n + 1))) :
    range a ∈ I := by
  have hlen : ∀ n, (b n).n = n := by
    intro n
    induction n with
    | zero => rw [hroot]; rfl
    | succ n ih => rw [(step n).1, ih]
  have he : ∀ n, ∃ y, (∀ i < n, y i = (b n).s i) ∧ (b n).out ⊆ decode (p.f y) := by
    intro n
    have h := (b n).feasible
    rw [hlen] at h
    exact h
  choose y hy hout using he
  let z (i : ℕ) := (b (i+1)).s i
  have lim : Tendsto y atTop (𝓝 z) := by
    apply tendsto_pi_nhds.mpr
    intro i
    rw [nhds_discrete, tendsto_pure, eventually_atTop]
    refine ⟨i+1, ?_⟩
    intro n hn
    rw [hy n i hn]
    induction n, hn using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact ((step n).2.1 i (by rw [hlen]; exact hn)).trans ih
  refine hI.lower ?_ (p.small z)
  rintro _ ⟨i, rfl⟩
  have hmem (n : ℕ) (hn : i+1 ≤ n) : a i ∈ (b n).out := by
    induction n, hn using Nat.le_induction with
    | base => rw [(step i).2.2]; exact mem_insert _ _
    | succ n _ ih => rw [(step n).2.2]; exact mem_insert_of_mem _ ih
  have hlim : Tendsto (fun n => p.f (y n) (a i)) atTop (𝓝 (p.f z (a i))) :=
    (((continuous_apply (a i)).comp p.cont).tendsto z).comp lim
  rw [nhds_discrete, tendsto_pure, eventually_atTop] at hlim
  obtain ⟨k, hk⟩ := hlim
  change p.f z (a i) = true
  rw [← hk (max k (i+1)) (le_max_left _ _)]
  exact hout _ (hmem _ (le_max_right _ _))

end State

end TallIdeal

end

end _Consolidated_011

-- Source: TopologyByExample.Vendor.TallIdeal.Tower
section _Consolidated_012

/-!
# A tower for a tall parametrized Ramsey ideal

A sparse witness for a set bounds its Baire-space parameters by finite subsets
of the set. This lets us pass from all finite subsets to the whole set.
To find the tower, we keep a finite node if it admits such an infinite extension
obeying every prescribed sequence of ultrafilter constraints on pairs.
A diagonal argument shows that a kept node has many kept successors.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TallIdeal

namespace TowerProof

variable {I : Set (Set ℕ)} {U : Ultrafilter ℕ} {p : Param I}

private lemma tail_mem (hI : Law I) (hu : ∀ s ∈ I, s ∉ U) (k : ℕ) :
    ∀ᶠ i in (U : Filter ℕ), k < i := by
  have ht : ∀ᶠ i in (U : Filter ℕ), i ∉ Iic k :=
    Ultrafilter.compl_mem_iff_notMem.mpr (hu _ (hI.finite (finite_Iic k)))
  exact ht.mono fun _ hi => lt_of_not_ge hi

private lemma build_chain (P : ℕ → ℕ → Prop) (h : ∀ i, ∃ j, i < j ∧ P i j) :
    ∃ b : ℕ → ℕ, StrictMono b ∧ ∀ i, P (b i) (b (i + 1)) := by
  choose step hs using h
  let b : ℕ → ℕ := Nat.rec 0 (fun _ k => step k)
  exact ⟨b, strictMono_nat_of_lt_succ fun i => (hs (b i)).1, fun i => (hs (b i)).2⟩

/-- Every subset of size more than `j` gives a uniform bound on the `j`-th digit. -/
private def Fits (p : Param I) (X : Set ℕ) : Prop :=
  ∃ y, X ⊆ decode (p.f y) ∧
    ∀ t : Finset ℕ, (↑t : Set ℕ) ⊆ X → ∀ j < t.card, y j ≤ t.sup id

private lemma Fits.mono {X Y : Set ℕ} (h : Fits p X) (hY : Y ⊆ X) : Fits p Y := by
  obtain ⟨y, hy, hbound⟩ := h
  exact ⟨y, hY.trans hy, fun t ht => hbound t (ht.trans hY)⟩

/-- Thin an infinite small set until each term dominates the corresponding digit. -/
private lemma thin (p : Param I) (ht : Tall I) {S : Set ℕ} (hS : S.Infinite) :
    ∃ X : Set ℕ, X ⊆ S ∧ X.Infinite ∧ Fits p X := by
  obtain ⟨T, hTS, hT, hsmall⟩ := ht S hS
  obtain ⟨y, hy⟩ := p.onto T hsmall
  obtain ⟨b, hb, hstep⟩ := build_chain
      (fun k m => m ∈ T ∧ (Finset.range (k + 1)).sup y ≤ m) (by
    intro k
    obtain ⟨m, hm, hkm⟩ := hT.exists_gt (max k ((Finset.range (k + 1)).sup y))
    exact ⟨m, (le_max_left _ _).trans_lt hkm, hm, (le_max_right _ _).trans hkm.le⟩)
  let X := Set.range (fun i => b (i + 1))
  have hXT : X ⊆ T := by
    rintro _ ⟨i, rfl⟩
    exact (hstep i).1
  refine ⟨X, hXT.trans hTS, infinite_range_of_injective ?_, y, hy.symm ▸ hXT, ?_⟩
  · intro i j he
    exact Nat.succ.inj (hb.injective he)
  intro t htX j hj
  by_contra h
  have hsub : t ⊆ (Finset.range j).image (fun i => b (i + 1)) := by
    intro m hm
    obtain ⟨i, rfl⟩ := htX hm
    refine Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr ?_, rfl⟩
    by_contra! hji
    have hjb : j ∈ Finset.range (b i + 1) :=
      Finset.mem_range.mpr (Nat.lt_succ_of_le (hji.trans (hb.id_le i)))
    exact h (((Finset.le_sup (f := y) hjb).trans (hstep i).2).trans
      (Finset.le_sup (f := id) hm))
  exact hj.not_ge (by
    simpa using (Finset.card_le_card hsub).trans Finset.card_image_le)

/-- Take an ultrafilter limit of the witnesses for the finite initial pieces.
The bounds for a fixed digit apply on a tail, so that digit is eventually constant. -/
private lemma small_of_finite_fits (hI : Law I) (hu : ∀ s ∈ I, s ∉ U)
    {X : Set ℕ} (hX : X.Infinite) (hfit : ∀ s : Finset ℕ, ↑s ⊆ X → Fits p ↑s) : X ∈ I := by
  classical
  let S := fun i => (Finset.range i).filter (· ∈ X)
  have hS : ∀ i, Fits p ↑(S i) :=
    fun i => hfit _ (fun _ hm => (Finset.mem_filter.mp hm).2)
  unfold Fits at hS
  choose y hcover hbound using hS
  have hdigit : ∀ j, ∃ b, ∀ᶠ i in (U : Filter ℕ), y i j = b := by
    intro j
    obtain ⟨t, ht, hc⟩ := hX.exists_subset_card_eq (j + 1)
    have he : ∀ᶠ i in (U : Filter ℕ), ∃ b : Fin (t.sup id + 1), y i j = b.val := by
      refine (tail_mem hI hu (t.sup id)).mono fun i hi => ?_
      have hsub : (↑t : Set ℕ) ⊆ ↑(S i) := by
        intro m hm
        exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr
          ((Finset.le_sup (f := id) hm).trans_lt hi), ht hm⟩
      exact ⟨⟨y i j, Nat.lt_succ_of_le (hbound i t hsub j (hc ▸ Nat.lt_succ_self j))⟩, rfl⟩
    obtain ⟨b, hb⟩ := Ultrafilter.eventually_exists_iff.mp he
    exact ⟨b.val, hb⟩
  choose w hw using hdigit
  have hy : Tendsto y (U : Filter ℕ) (𝓝 w) :=
    tendsto_pi_nhds.mpr fun j => tendsto_nhds_of_eventually_eq (hw j)
  refine hI.lower ?_ (p.small w)
  intro m hm
  have hc := tendsto_pi_nhds.mp ((p.cont.tendsto w).comp hy) m
  rw [nhds_discrete Bool, tendsto_pure] at hc
  obtain ⟨i, hi, hmi⟩ := (hc.and (tail_mem hI hu m)).exists
  change p.f (y i) m = p.f w m at hi
  change p.f w m = true
  rw [← hi]
  exact hcover i (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hmi, hm⟩)

private def Follows (g : ℕ → Set ℕ) (X : Set ℕ) : Prop :=
  ∀ i ∈ X, ∀ j ∈ X, i < j → j ∈ g i

/-- A kept node has an infinite extension for each sequence of large sets. -/
private def Possible (p : Param I) (U : Ultrafilter ℕ) (s : Finset ℕ) : Prop :=
  ∀ g : ℕ → Set ℕ, (∀ i, g i ∈ U) →
    ∃ X : Set ℕ, X.Infinite ∧ Follows g X ∧ Fits p (↑s ∪ X)

private lemma Possible.fits {s : Finset ℕ} (hs : Possible p U s) : Fits p ↑s := by
  obtain ⟨X, _, _, hf⟩ := hs (fun _ => univ) (fun _ => univ_mem)
  exact hf.mono subset_union_left

private lemma possible_empty (hI : Law I) (ht : Tall I) (p : Param I)
    (hu : ∀ s ∈ I, s ∉ U) : Possible p U ∅ := by
  intro g hg
  obtain ⟨b, hb, hstep⟩ := build_chain
      (fun k m => ∀ i ∈ Finset.range (k + 1), m ∈ g i) (by
    intro k
    have he : ∀ᶠ m in (U : Filter ℕ), ∀ i ∈ Finset.range (k + 1), m ∈ g i :=
      (eventually_all_finset _).mpr fun i _ => hg i
    exact ((tail_mem hI hu k).and he).exists)
  have hfol : Follows g (Set.range b) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    cases j with
    | zero => exact False.elim ((not_lt_of_ge (hb.monotone (Nat.zero_le i))) hij)
    | succ j =>
      exact hstep j _ (Finset.mem_range.mpr
        (Nat.lt_succ_of_le (hb.monotone (Nat.le_of_lt_succ (hb.lt_iff_lt.mp hij)))))
  obtain ⟨X, hXb, hX, hfit⟩ := thin p ht (infinite_range_of_injective hb.injective)
  exact ⟨X, hX, fun i hi j hj => hfol i (hXb hi) j (hXb hj), by simpa using hfit⟩

/-- If many successors fail, choose a prohibiting sequence for each. Intersect
these constraints diagonally and require every point after the first to fail.
The tail after any such point contradicts its own prohibition. -/
private lemma Possible.successors {s : Finset ℕ} (hs : Possible p U s) :
    ∀ᶠ m in (U : Filter ℕ), Possible p U (insert m s) := by
  classical
  by_contra hn
  have hbad : ∀ᶠ m in (U : Filter ℕ), ¬ Possible p U (insert m s) :=
    Ultrafilter.compl_mem_iff_notMem.mpr hn
  have hprohibit : ∀ m, ∃ g : ℕ → Set ℕ, (∀ i, g i ∈ U) ∧
      (¬ Possible p U (insert m s) →
        ¬ ∃ X : Set ℕ, X.Infinite ∧ Follows g X ∧ Fits p (↑(insert m s : Finset ℕ) ∪ X)) := by
    intro m
    by_cases hm : Possible p U (insert m s)
    · exact ⟨fun _ => univ, fun _ => univ_mem, fun h => False.elim (h hm)⟩
    unfold Possible at hm
    obtain ⟨g, hg⟩ := not_forall.mp hm
    obtain ⟨ha, hb⟩ := not_imp.mp hg
    exact ⟨g, ha, fun _ => hb⟩
  choose g hg hfail using hprohibit
  let d := fun i => {q | ¬ Possible p U (insert q s) ∧
    ∀ m ∈ Finset.range (i + 1), q ∈ g m i}
  have hd : ∀ i, d i ∈ U := by
    intro i
    exact hbad.and ((eventually_all_finset _).mpr fun m _ => hg m i)
  obtain ⟨X, hX, hfol, hfit⟩ := hs d hd
  obtain ⟨i, hi⟩ := hX.nonempty
  obtain ⟨m, hm, him⟩ := hX.exists_gt i
  refine hfail m (hfol i hi m hm him).1
    ⟨X \ Iic m, hX.sdiff (finite_Iic m), ?_, hfit.mono ?_⟩
  · intro a ha b hb hab
    have hma : m < a := lt_of_not_ge ha.2
    exact (hfol a ha.1 b hb.1 hab).2 m (Finset.mem_range.mpr (Nat.lt_succ_of_le hma.le))
  · rintro q (hq | hq)
    · rcases Finset.mem_insert.mp hq with rfl | hq
      · exact Or.inr hm
      · exact Or.inl hq
    · exact Or.inr hq.1

/-- At level `i` meet all the successor requirements for nodes supported on
`{0, …, i}`. There are only finitely many such nodes. -/
private def levels (p : Param I) (U : Ultrafilter ℕ) (R : Set ℕ) (i : ℕ) : Set ℕ :=
  {q | q ∈ R ∧ i ≤ q ∧ ∀ s ∈ (Finset.range (i + 1)).powerset,
    Possible p U s → Possible p U (insert q s)}

private lemma levels_large (hI : Law I) (hu : ∀ s ∈ I, s ∉ U) (p : Param I)
    {R : Set ℕ} (hR : R ∈ U) (i : ℕ) : levels p U R i ∈ U := by
  have hr : ∀ᶠ q in (U : Filter ℕ), q ∈ R := hR
  refine hr.and (((tail_mem hI hu i).mono fun _ h => h.le).and ?_)
  refine (eventually_all_finset _).mpr fun s _ => ?_
  by_cases hs : Possible p U s
  · exact hs.successors.mono fun _ h _ => h
  exact Eventually.of_forall fun _ h => False.elim (hs h)

private lemma small_prefix (hI : Law I) {B : ℕ → Set ℕ} (hB : ∀ i, B i ∈ I) (m : ℕ) :
    {j | ∃ l ≤ m, j ∈ B l} ∈ I := by
  induction m with
  | zero =>
    refine hI.lower ?_ (hB 0)
    rintro j ⟨l, hl, hj⟩
    exact Nat.eq_zero_of_le_zero hl ▸ hj
  | succ m ih =>
    refine hI.lower ?_ (hI.union ih (hB (m + 1)))
    rintro j ⟨l, hl, hj⟩
    rcases hl.eq_or_lt with rfl | hl
    · exact Or.inr hj
    · exact Or.inl ⟨l, Nat.le_of_lt_succ hl, hj⟩

/-- Color increasing pairs by whether the later point belongs to a piece
with index above the earlier point. A negative homogeneous set has a tail
covered by finitely many pieces. -/
private lemma homogeneous (hI : Law I) (hr : Ramsey I)
    {B : ℕ → Set ℕ} (hB : ∀ i, B i ∈ I) (hpos : (⋃ i, B i) ∉ I) :
    ∃ X : Set ℕ, X ⊆ ⋃ i, B i ∧ X ∉ I ∧
      ∀ i ∈ X, ∀ j ∈ X, i < j → ∃ l, i < l ∧ j ∈ B l := by
  classical
  obtain ⟨X, hsub, hX, b, hcol⟩ :=
    hr _ hpos (fun i j => decide (∃ l, i < l ∧ j ∈ B l))
  cases b with
  | true =>
    exact ⟨X, hsub, hX, fun i hi j hj hij => of_decide_eq_true (hcol i hi j hj hij)⟩
  | false =>
    have hinf : X.Infinite := fun h => hX (hI.finite h)
    obtain ⟨i, hi⟩ := hinf.nonempty
    refine False.elim (hX (hI.lower ?_ (hI.union (hI.finite (finite_Iic i))
      (small_prefix hI hB i))))
    intro j hj
    rcases le_or_gt j i with hji | hij
    · exact Or.inl hji
    obtain ⟨l, hl⟩ := mem_iUnion.mp (hsub hj)
    refine Or.inr ⟨l, le_of_not_gt ?_, hl⟩
    intro hil
    have hc := hcol i hi j hj hij
    simp [show ∃ l, i < l ∧ j ∈ B l from ⟨l, hil, hl⟩] at hc

/-- On a positive homogeneous set, successive maxima really do extend kept
nodes. Thus each finite subset has a sparse witness. -/
private lemma levels_small (hI : Law I) (ht : Tall I) (hr : Ramsey I)
    (hu : ∀ s ∈ I, s ∉ U) {R : Set ℕ} (B : ℕ → Set ℕ)
    (hsub : ∀ i, B i ⊆ levels p U R i) (hB : ∀ i, B i ∈ I) : (⋃ i, B i) ∈ I := by
  by_contra hpos
  obtain ⟨X, hXsub, hX, hcol⟩ := homogeneous hI hr hB hpos
  have hinf : X.Infinite := fun h => hX (hI.finite h)
  refine hX (small_of_finite_fits (p := p) hI hu hinf ?_)
  intro s hs
  apply Possible.fits (U := U)
  induction s using Finset.induction_on_max with
  | empty => exact possible_empty hI ht p hu
  | insert a s ha ih =>
    have hsmall : (↑s : Set ℕ) ⊆ X := fun _ h => hs (Finset.mem_insert_of_mem h)
    have haX : a ∈ X := hs (Finset.mem_insert_self _ _)
    have hindex : ∃ l, a ∈ B l ∧ ∀ i ∈ s, i ≤ l := by
      by_cases hn : s.Nonempty
      · have hm := s.max'_mem hn
        obtain ⟨l, hl, hal⟩ := hcol _ (hsmall hm) a haX (ha _ hm)
        exact ⟨l, hal, fun i hi => (s.le_max' i hi).trans hl.le⟩
      obtain ⟨l, hal⟩ := mem_iUnion.mp (hXsub haX)
      exact ⟨l, hal, fun i hi => False.elim (hn ⟨i, hi⟩)⟩
    obtain ⟨l, hal, hl⟩ := hindex
    exact (hsub l hal).2.2 s (Finset.mem_powerset.mpr fun i hi =>
      Finset.mem_range.mpr (Nat.lt_succ_of_le (hl i hi))) (ih hsmall)

end TowerProof

open TowerProof in
/-- Every large set for an ultrafilter disjoint from a tall parametrized
Ramsey ideal contains a tower for that ultrafilter. -/
theorem tower_exists {I : Set (Set ℕ)} (hI : Law I) (ht : Tall I) (hr : Ramsey I)
    (p : Param I) (U : Ultrafilter ℕ) (hu : ∀ s ∈ I, s ∉ U)
    (R : Set ℕ) (hR : R ∈ U) : Nonempty (Tower I R U) :=
  ⟨{ A := levels p U R
     large := levels_large hI hu p hR
     sub := fun _ _ h => h.1
     above := fun _ _ h => h.2.1
     small := levels_small hI ht hr hu }⟩

end TallIdeal

end

end _Consolidated_012

-- Source: TopologyByExample.Vendor.TallIdeal.Transition
section _Consolidated_013

/-!
# Advancing the residual invariant

Each ultrafilter disjoint from the ideal and containing the current
reservoir supplies a tower. After choosing a witness digit on a cylinder,
pin its first unrestricted tower letter. All small subsets of this level
are admissible, giving a new reservoir accepted by the ultrafilter.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TallIdeal

variable {I : Set (Set ℕ)} {hI : Law I} {p : Param I}

/-- Fact A applied to the relation between the rows and the witness. -/
theorem Param.starts_baire {X : Type*} [TopologicalSpace X] (p : Param I)
    (n : ℕ) (s : ℕ → ℕ) {g : X → Set ℕ} (hg : ClopenBits g) :
    BaireMeasurableSet {x | p.Starts n s (g x)} :=
  baireMeasurableSet_projection (p.isClosed_starts n s hg)

/-- Choose a digit and a cylinder where the child relation holds
residually, also after pinning any value at the next letter. -/
theorem Param.choose_slices {g : Row hI × Row hI → Set ℕ} (hg : ClopenBits g)
    {n : ℕ} {s : ℕ → ℕ} (h : {z | p.Starts n s (g z)} ∈ residual _) :
    ∃ (j : ℕ) (u v : Row hI) (m r : ℕ), ∀ a : Cell hI,
      {x | p.Starts (n+1) (Function.update s n j) (g (slice u v m r a x))} ∈ residual _ := by
  let E (j : ℕ) := {z | p.Starts (n+1) (Function.update s n j) (g z)}
  have he : ∃ j, ¬ IsMeagre (E j) := by
    by_contra! hm
    apply not_isMeagre_of_mem_residual h
    exact IsMeagre.mono (fun _ hx => mem_iUnion.mpr (Param.starts_extend hx))
      (isMeagre_iUnion hm)
  obtain ⟨j, hj⟩ := he
  obtain ⟨U, ho, hne, hU⟩ := exists_open_of_not_isMeagre
    (p.starts_baire (n+1) (Function.update s n j) hg) hj
  exact ⟨j, slices_residual ho hne hU⟩

namespace State

variable (b : State hI p) {U : Ultrafilter ℕ} (t : Tower I b.R U)

/-- The new row is free before extending the witness prefix. -/
theorem mixed_residual :
    {z | p.Starts b.n b.s (b.out ∪ t.mix b.G z)} ∈ residual _ := by
  apply factB (p.starts_baire b.n b.s
    ((clopenBits_const b.out).union (t.mix_bits b.bits)))
  · intro x z y h hx
    exact Param.starts_mono hx
      (union_subset_union (Subset.refl _) (t.mix_mono b.mono
        (show (z, y) ≤ (x, y) from ⟨h, le_rfl⟩)))
  · intro y
    change {x | p.Starts b.n b.s (b.out ∪ (b.G x ∪ t.collect y))} ∈ residual _
    simpa only [union_assoc] using
      b.good (t.collect y) (t.collect_small y) (t.collect_sub y)

/-- Offered sets permit every point choice and the ensuing tail update. -/
def Offers (A : Set ℕ) : Prop :=
  ∀ a ∈ A, ∃ c : State hI p, Step b a c ∧ c.R = A ∩ Ioi a

include t in
/-- The first unrestricted level supplies an offer accepted by U.
The invariant at an output a is obtained by pinning the letter F ∪ {a}
while retaining the empty letter in the new state's row map. -/
theorem tower_offers : ∃ A, b.Offers A ∧ A ∈ U := by
  obtain ⟨j, u, v, m, r, h⟩ := Param.choose_slices
    ((clopenBits_const b.out).union (t.mix_bits b.bits)) (b.mixed_residual t)
  refine ⟨t.A r, ?_, t.large r⟩
  intro a ha
  let W := t.mix b.G ∘ slice u v m r ⊥
  have inv : ∀ F ∈ I, F ⊆ t.A r ∩ Ioi a →
      {x | p.Starts (b.n+1) (Function.update b.s b.n j)
        (insert a b.out ∪ W x ∪ F)} ∈ residual _ := by
    intro F hF hf
    let d : Cell hI := ⟨{a} ∪ F, hI.union (hI.finite (finite_singleton _)) hF⟩
    have hd : d.val ⊆ t.A r :=
      union_subset (singleton_subset_iff.mpr ha) (hf.trans inter_subset_left)
    refine mem_of_superset (h d) ?_
    intro x hx
    change p.Starts _ _ (b.out ∪ t.mix b.G (slice u v m r d x)) at hx
    rw [t.mix_slice b.G u v m r d hd x] at hx
    apply Param.starts_mono hx
    rintro i ((hi | hi) | hi)
    · rcases hi with he | hi
      · exact Or.inr (Or.inr (Or.inl he))
      · exact Or.inl hi
    · exact Or.inr (Or.inl hi)
    · exact Or.inr (Or.inr (Or.inr hi))
  let c : State hI p := {
    R := t.A r ∩ Ioi a
    n := b.n + 1
    s := Function.update b.s b.n j
    out := insert a b.out
    G := W
    bits := (t.mix_bits b.bits).comp (slice_continuous _ _ _ _ _)
    mono := (t.mix_mono b.mono).comp (slice_mono _ _ _ _ _)
    good := inv }
  exact ⟨c, ⟨rfl, fun _ hi => Function.update_of_ne hi.ne _ _, rfl⟩, rfl⟩

/-- A finite list of possible reservoirs covers the current one modulo I. -/
theorem transitions (ht : Tall I) (hr : Ramsey I) :
    ∃ F : Set (Set ℕ), F.Finite ∧ b.R \ ⋃₀ F ∈ I ∧
      ∀ A ∈ F, ∀ a ∈ A, ∃ c : State hI p, Step b a c ∧ c.R = A ∩ Ioi a := by
  have hit : ∀ U : Ultrafilter ℕ, (∀ s ∈ I, s ∉ U) → b.R ∈ U →
      ∃ A ∈ {A | b.Offers A}, A ∈ U := by
    intro U hu hR
    obtain ⟨t⟩ := tower_exists hI ht hr p U hu b.R hR
    exact b.tower_offers t
  obtain ⟨F, hsub, hf, hc⟩ := finite_cover hI b.R _ hit
  exact ⟨F, hf, hc, fun _ hA => hsub hA⟩

end State

end TallIdeal

end

end _Consolidated_013

-- Source: TopologyByExample.Vendor.TallIdeal.Main
section _Consolidated_014

/-!
# No tall Borel ideal is Ramsey on every positive set

A continuous parametrization already suffices for the obstruction. Thus
the nonexistence applies to analytic ideals, including Borel ideals under
characteristic-function coding. No definability of the coideal is assumed.

Adapted from Mira's *No tall analytic ideal is Ramsey*. The original code
is MIT-licensed (see Vendor/TallIdeal/MIT.txt and LICENSING.md).

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
namespace TallIdeal

/-- The finite reservoir covers force a positive path, although every
path in the witness construction has small output. -/
theorem not_ramsey_of_param {I : Set (Set ℕ)} (hI : Law I) (ht : Tall I)
    (p : Param I) : ¬ Ramsey I := by
  intro hr
  obtain ⟨b, a, hb, _, ha, hs⟩ := positivePath hI hr State.R State.Step
    (State.root hI p) rfl (fun b => b.transitions ht hr)
  exact ha (State.path_small b a hb hs)

/-- Stronger analytic form of nonexistence. -/
theorem noTallAnalyticRamsey :
    ¬ ∃ I : Set (Set ℕ), Law I ∧ Tall I ∧ MeasureTheory.AnalyticSet (codes I) ∧ Ramsey I := by
  rintro ⟨I, hI, ht, ha, hr⟩
  obtain ⟨p⟩ := param_exists hI ha
  exact not_ramsey_of_param hI ht p hr

/-- The measurable space on binary sequences is the Borel
sigma algebra for the product topology of the discrete two-point space. -/
theorem noTallBorelRamsey :
    ¬ ∃ I : Set (Set ℕ), Law I ∧ Tall I ∧ MeasurableSet (codes I) ∧ Ramsey I := by
  rintro ⟨I, hI, ht, hb, hr⟩
  exact noTallAnalyticRamsey ⟨I, hI, ht, codes_analytic hb, hr⟩

/-- The statement with all ideal laws expanded, explicit product Borel
sigma algebra and colors defined precisely on two-element subsets. -/
theorem noTallBorelPairRamsey :
    ¬ ∃ I : Set (Set ℕ), univ ∉ I ∧
      (∀ s t : Set ℕ, s ⊆ t → t ∈ I → s ∈ I) ∧
      (∀ s t : Set ℕ, s ∈ I → t ∈ I → s ∪ t ∈ I) ∧
      (∀ s : Set ℕ, s.Finite → s ∈ I) ∧
      (∀ s : Set ℕ, s.Infinite → ∃ t ⊆ s, t.Infinite ∧ t ∈ I) ∧
      @MeasurableSet (ℕ → Bool) (borel _) {x | {i | x i = true} ∈ I} ∧
      PairRamsey I := by
  rintro ⟨I, hp, hl, hu, hf, ht, hb, hr⟩
  rw [← show (inferInstance : MeasurableSpace (ℕ → Bool)) = borel _
    from BorelSpace.measurable_eq] at hb
  exact noTallBorelRamsey ⟨I, ⟨hp, fun {_ _} => hl _ _, fun {_ _} => hu _ _,
    fun {_} => hf _⟩, ht, hb, pairRamsey_iff.mp hr⟩

end TallIdeal

end

end _Consolidated_014
