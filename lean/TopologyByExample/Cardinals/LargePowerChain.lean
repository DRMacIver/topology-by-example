/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.LargePowerPlateauDense
public import TopologyByExample.Cardinals.LargePowerTail
public import TopologyByExample.Cardinals.SpacesGchCore
public import TopologyByExample.Cardinals.SparseTwin005
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.LargePowerChain`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerPuncture
section _Consolidated_001

/-!
# Punctures and duplicates in the cube of weight continuum

The continuum is the largest width of a separable binary cube. At this
width, puncturing selected fibres prescribes weight, and duplicating
subspaces prescribes cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- A duplicate of a subspace of the cube, with one extra summand to
attain the two upper bounds for character and Lindelöf degree. -/
theorem exists_wideDuplicate {μ : Cardinal.{0}} (hμ : 𝔠 ≤ μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, 𝔠, 𝔠, μ] :=
  exists_plateauAD_le aleph0_le_continuum hμ hs

/-- Partial punctures attain every weight strictly above the continuum
up to its power set, with density and Lindelöf degree countable. -/
theorem exists_partialPuncture {μ : Cardinal.{0}} (hμ : 𝔠 < μ)
    (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, ℵ₀, 𝔠, 2 ^ (𝔠 : Cardinal.{0})] :=
  exists_plateauPuncture aleph0_le_continuum le_rfl hμ hs

assert_standard_axioms exists_wideDuplicate
assert_standard_axioms exists_partialPuncture

end TopologyByExample.Cardinals

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerDense
section _Consolidated_002

/-!
# Lindelöf degree in a separable space of character continuum

The refinement of a subspace of a separable cube at a countable dense
set gives the prescribed Lindelöf degree up to the power set of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Intermediate Lindelöf degree and weight at density ℵ₀ and character continuum. -/
theorem exists_wideDense {μ : Cardinal.{0}} (hμ : 𝔠 < μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, μ, 𝔠, μ] :=
  exists_plateauDense aleph0_le_continuum le_rfl hμ hs

assert_standard_axioms exists_wideDense

end TopologyByExample.Cardinals

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerApex
section _Consolidated_003

/-!
# Prescribing character at a single point

Start with countably many copies of a separable Lindelöf space of cardinality
continuum, with a discrete subset of that size. At a new point use tails of
the sequence of copies, restricted by finite intersections from an independent
family of open sets. Choosing just μ members of the family gives character μ
for every μ from the continuum through its power set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Cardinals

namespace PartialApex

open IndepTailApex

variable {Y : Type} [TopologicalSpace Y] {w : DiscreteWitness Y}

/-- The same underlying points as the full independent-tail construction,
with a prescribed collection of tests at the apex. -/
structure Point (w : DiscreteWitness Y) (F : Set (Set w.idx)) where
  /-- The corresponding point of the full space. -/
  val : IndepTailApex Y w

variable {F : Set (Set w.idx)}

/-- A copy of the new point. -/
def top : Point w F := ⟨apex⟩

/-- The copy of a point in a numbered slice. -/
def atLevel (n : ℕ) (y : Y) : Point w F := ⟨ofPair (n, y)⟩

/-- The allowed finite tests control the tail in all sufficiently late slices. -/
instance : TopologicalSpace (Point w F) where
  IsOpen U := IsOpen (Point.mk ⁻¹' U) ∧
    (top ∈ U → ∃ (N : ℕ) (P : Finset F),
      ∀ n ≥ N, ∀ y, (∀ s ∈ P, y ∈ openIndep w s.val) → atLevel n y ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, ∅, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    classical
    refine ⟨hU.1.inter hV.1, fun ht ↦ ?_⟩
    obtain ⟨N, P, hp⟩ := hU.2 ht.1
    obtain ⟨M, Q, hq⟩ := hV.2 ht.2
    exact ⟨max N M, P ∪ Q, fun n hn y hy ↦
      ⟨hp n ((le_max_left _ _).trans hn) y (fun s hs ↦ hy s (Finset.mem_union_left _ hs)),
       hq n ((le_max_right _ _).trans hn) y (fun s hs ↦ hy s (Finset.mem_union_right _ hs))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ht ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hu, ht⟩ := mem_sUnion.mp ht
      obtain ⟨N, P, hp⟩ := (hS U hu).2 ht
      exact ⟨N, P, fun n hn y hy ↦ mem_sUnion.mpr ⟨U, hu, hp n hn y hy⟩⟩

theorem open_iff {U : Set (Point w F)} :
    IsOpen U ↔ IsOpen (Point.mk ⁻¹' U) ∧
      (top ∈ U → ∃ (N : ℕ) (P : Finset F),
        ∀ n ≥ N, ∀ y, (∀ s ∈ P, y ∈ openIndep w s.val) → atLevel n y ∈ U) := Iff.rfl

theorem continuous_mk : Continuous (Point.mk (w := w) (F := F)) :=
  continuous_def.mpr fun _ hu ↦ (open_iff.mp hu).1

theorem bijective_mk : Bijective (Point.mk (w := w) (F := F)) :=
  ⟨fun _ _ h ↦ congrArg Point.val h, fun x ↦ ⟨x.val, rfl⟩⟩

theorem open_slice (n : ℕ) {V : Set Y} (hv : IsOpen V) :
    IsOpen (atLevel (w := w) (F := F) n '' V) := by
  rw [open_iff]
  refine ⟨?_, ?_⟩
  · have he : atLevel (w := w) (F := F) n '' V =
        Point.mk '' ((fun y ↦ ofPair (n, y)) '' V) := by
      rw [image_image]
      rfl
    rw [he, preimage_image_eq _ bijective_mk.injective]
    exact isOpen_slice n hv
  · rintro ⟨y, -, h⟩
    exact absurd (congrArg Point.val h.symm) (apex_ne_ofPair _)

/-- A basic neighbourhood at the new point. -/
def tail (N : ℕ) (P : Finset F) : Set (Point w F) :=
  insert top {x | ∃ n ≥ N, ∃ y, (∀ s ∈ P, y ∈ openIndep w s.val) ∧ x = atLevel n y}

theorem open_tail (N : ℕ) (P : Finset F) : IsOpen (tail (w := w) N P) := by
  classical
  rw [open_iff]
  refine ⟨IndepTailApex.isOpen_iff.mpr ⟨?_, ?_⟩, fun _ ↦
    ⟨N, P, fun n hn y hy ↦ Or.inr ⟨n, hn, y, hy, rfl⟩⟩⟩
  · intro m
    have he : {y : Y | ofPair (m, y) ∈ Point.mk ⁻¹' tail (w := w) N P} =
        if N ≤ m then ⋂ s ∈ P, openIndep w s.val else ∅ := by
      ext y
      constructor
      · rintro (h | ⟨n, hn, z, hz, h⟩)
        · exact absurd (congrArg Point.val h.symm) (apex_ne_ofPair _)
        · have hpair : (m, y) = (n, z) := ofPair_injective (congrArg Point.val h)
          obtain ⟨rfl, rfl⟩ := Prod.mk.inj hpair
          rw [ite_eq_left hn]
          exact mem_iInter₂.mpr hz
      · split
        · exact fun hy ↦ Or.inr ⟨m, by assumption, y, mem_iInter₂.mp hy, rfl⟩
        · simp
    rw [he]
    split
    · exact isOpen_biInter_finset fun s _ ↦ isOpen_openIndep w s.val
    · exact isOpen_empty
  · intro _
    refine ⟨N, P.image Subtype.val, fun n hn y hy ↦
      Or.inr ⟨n, hn, y, fun s hs ↦ ?_, rfl⟩⟩
    exact mem_iInter₂.mp hy s.val (Finset.mem_image_of_mem _ hs)

private theorem separate (n : ℕ) :
    Disjoint (tail (w := w) (F := F) (n + 1) ∅) (atLevel n '' univ) := by
  rw [Set.disjoint_left]
  rintro _ (rfl | ⟨m, hm, y, -, rfl⟩) ⟨z, -, h⟩
  · exact absurd (congrArg Point.val h.symm) (apex_ne_ofPair _)
  · have hnm : n = m := congrArg Prod.fst (ofPair_injective (congrArg Point.val h))
    omega

instance [T2Space Y] : T2Space (Point w F) where
  t2 := by
    rintro ⟨⟨_ | ⟨n, y⟩⟩⟩ ⟨⟨_ | ⟨m, z⟩⟩⟩ hne
    · exact absurd rfl hne
    · exact ⟨_, _, open_tail (m + 1) ∅, open_slice m isOpen_univ,
        mem_insert _ _, ⟨z, trivial, rfl⟩, separate m⟩
    · exact ⟨_, _, open_slice n isOpen_univ, open_tail (n + 1) ∅,
        ⟨y, trivial, rfl⟩, mem_insert _ _, (separate n).symm⟩
    · have hpair : (n, y) ≠ (m, z) := fun he ↦
        hne (congrArg (fun p ↦ Point.mk (ofPair p)) he)
      obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := t2_separation
        (show (ofPair (w := w) (n, y)) ≠ ofPair (m, z) from fun he ↦ hpair (ofPair_injective he))
      rw [IndepTailApex.isOpen_iff] at hu hv
      refine ⟨_, _, open_slice n (hu.1 n), open_slice m (hv.1 m),
        ⟨y, hy, rfl⟩, ⟨z, hz, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
      have he' : ofPair (w := w) (m, b) = ofPair (n, a) := congrArg Point.val he
      exact Set.disjoint_left.mp hd ha (he' ▸ hb)

instance : Infinite (Point w F) :=
  Infinite.of_injective _ bijective_mk.injective

/-- Basic sets in the slices and finite tests at the apex bound the character. -/
theorem character_le {μ : Cardinal.{0}} (hμ : ℵ₀ ≤ μ)
    (hy : character Y ≤ μ) (hF : #F ≤ μ) : character (Point w F) ≤ μ := by
  rw [character_le_iff hμ]
  rintro ⟨⟨_ | ⟨n, y⟩⟩⟩
  · let f : ℕ × Finset F → Set (Point w F) := fun p ↦ tail p.1 p.2
    refine ⟨range f, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨⟨m, P⟩, rfl⟩
      exact ⟨open_tail m P, mem_insert _ _⟩
    · intro U hu ht
      obtain ⟨N, P, hp⟩ := (open_iff.mp hu).2 ht
      refine ⟨_, ⟨(N, P), rfl⟩, ?_⟩
      rintro _ (rfl | ⟨m, hm, z, hz, rfl⟩)
      · exact ht
      · exact hp m hm z hz
    · rw [mk_prod, lift_id, lift_id, mk_nat]
      have hfin := (mk_finset_le_max_aleph0 F).trans (max_le hμ hF)
      exact (mul_le_mul' hμ hfin).trans (mul_eq_self hμ).le
  · obtain ⟨B, ho, hb, hc⟩ := (character_le_iff hμ).mp hy y
    let f : Set Y → Set (Point w F) := fun U ↦ atLevel n '' U
    refine ⟨f '' B, ?_, ?_, mk_image_le.trans hc⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact ⟨open_slice n (ho _ hv).1, y, (ho _ hv).2, rfl⟩
    · intro U hu hx
      obtain ⟨V, hv, hs⟩ := hb _ ((IndepTailApex.isOpen_iff.mp (open_iff.mp hu).1).1 n) hx
      refine ⟨f V, ⟨V, hv, rfl⟩, ?_⟩
      rintro _ ⟨z, hz, rfl⟩
      exact hs hz

/-- Independence forces a local base at the apex to mention every test. -/
theorem le_character : #F ≤ character (Point w F) := by
  classical
  have := w.infinite
  obtain ⟨B, ho, hb, hc⟩ := exists_nhds_basis_mk_eq_localCharacter (top (w := w) (F := F))
  choose N P hP using fun b : B ↦ (open_iff.mp (ho b.val b.property).1).2 (ho b.val b.property).2
  have hcov : (univ : Set F) ⊆ ⋃ b : B, (P b : Set F) := by
    intro s _
    obtain ⟨b, hB, hsub⟩ := hb _ (open_tail 0 {s}) (mem_insert _ _)
    let u : B := ⟨b, hB⟩
    refine mem_iUnion.mpr ⟨u, ?_⟩
    by_contra hs
    have hdis : Disjoint ((P u).image Subtype.val) {s.val} := by
      rw [Finset.disjoint_singleton_right]
      intro h
      obtain ⟨t, ht, he⟩ := Finset.mem_image.mp h
      have ht' : t = s := Subtype.ext he
      exact hs (ht' ▸ ht)
    obtain ⟨p, hp, hn⟩ := (indepSet_bool_comb_infinite _ _ hdis).nonempty
    have hm (t : F) (ht : t ∈ P u) : w.pt (indepEquiv w p) ∈ openIndep w t.val :=
      (pt_mem_openIndep_iff w p t.val).mpr (mem_iInter₂.mp hp _ (Finset.mem_image_of_mem _ ht))
    rcases hsub (hP u (N u) le_rfl _ hm) with he | ⟨n, -, y, hy, he⟩
    · exact absurd (congrArg Point.val he.symm) (apex_ne_ofPair _)
    · have he' : w.pt (indepEquiv w p) = y :=
        congrArg Prod.snd (ofPair_injective (congrArg Point.val he))
      have ht := hy s (Finset.mem_singleton_self _)
      exact mem_iInter₂.mp hn s.val (Finset.mem_singleton_self _)
        ((pt_mem_openIndep_iff w p s.val).mp (he'.symm ▸ ht))
  calc
    #F = #(univ : Set F) := mk_univ.symm
    _ ≤ #(⋃ b : B, (P b : Set F)) := mk_le_mk_of_subset hcov
    _ ≤ Cardinal.sum (fun b : B ↦ #(P b : Set F)) := mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _ : B ↦ ℵ₀) :=
      Cardinal.sum_le_sum _ _ fun b ↦ (lt_aleph0_of_finite _).le
    _ = #B * ℵ₀ := by rw [Cardinal.sum_const, lift_id, lift_id]
    _ ≤ character (Point w F) * ℵ₀ :=
      mul_le_mul' (hc.symm ▸ localCharacter_le_character top) le_rfl
    _ = character (Point w F) := by
      rw [mul_eq_max (aleph0_le_character _) le_rfl, max_eq_left (aleph0_le_character _)]

end PartialApex

/-- A separable Lindelöf space of size continuum with weight and character
equal to any prescribed cardinal between the continuum and its power set. -/
theorem exists_partialApex {μ : Cardinal.{0}} (hμ : 𝔠 ≤ μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, ℵ₀, μ, 𝔠] := by
  let Y := DenseOnePoint (ℵ₀ : Cardinal.{0})
  let w := DenseOnePoint.discreteWitness (κ := (ℵ₀ : Cardinal.{0})) le_rfl
  have : Infinite Y := w.infinite
  have hY : card Y = 𝔠 := (DenseOnePoint.card_eq le_rfl).trans Cardinal.two_power_aleph0
  have hmk : μ ≤ #(Set w.idx) := by
    rw [mk_set, w.mk_idx_eq, ← card_eq_mk, hY]
    exact hs
  obtain ⟨F, hF⟩ := le_mk_iff_exists_set.mp hmk
  let X := PartialApex.Point w F
  have hχ : character Y ≤ 𝔠 := by
    refine (character_le_weight _).trans ((weight_subtype_le _).trans ?_)
    rw [CantorCube.weight_eq (aleph0_le_continuum.trans Cardinal.two_power_aleph0.ge),
      Cardinal.two_power_aleph0]
  have hx : character X = μ := le_antisymm
    (PartialApex.character_le (aleph0_le_continuum.trans hμ) (hχ.trans hμ) hF.le)
    (hF.ge.trans PartialApex.le_character)
  have hsurj : Surjective (PartialApex.Point.mk (w := w) (F := F)) :=
    PartialApex.bijective_mk.surjective
  have hv := classicSixVec_indepTailApex_denseOnePoint_aleph0
  have hd : density X = ℵ₀ :=
    le_antisymm ((density_le_of_continuous_surjective PartialApex.continuous_mk hsurj).trans
      (congrFun hv 1).le) (aleph0_le_density _)
  have hc : cellularity X = ℵ₀ :=
    le_antisymm ((cellularity_le_density X).trans hd.le) (aleph0_le_cellularity _)
  have hL : lindelofDegree X = ℵ₀ :=
    le_antisymm ((lindelofDegree_le_of_continuous_surjective PartialApex.continuous_mk hsurj).trans
      (congrFun hv 3).le) (aleph0_le_lindelofDegree _)
  have hcard : card X = 𝔠 := by
    have he : #(IndepTailApex Y w) = #X :=
      Cardinal.mk_congr (Equiv.ofBijective _ PartialApex.bijective_mk)
    rw [card_eq_mk, ← he, ← card_eq_mk]
    exact congrFun hv 5
  have hw : weight X = μ := by
    refine le_antisymm ((weight_le_max_card_character X).trans ?_)
      (hx.ge.trans (character_le_weight X))
    rw [hcard, hx, max_eq_right hμ]
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hx, hcard]

end TopologyByExample.Cardinals

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerChain
section _Consolidated_004

/-!
# Disjoint sums when the power set of the continuum is large

Insert five successor levels between the continuum and its power set.
The remaining levels are the original Beth chain. A nonempty finite list
of spaces gives an exact profile by taking maxima in this common order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.LargePower

/-- Enough room for five successive cardinals strictly between the
continuum and its power set. -/
abbrev Hyp : Prop :=
  (Order.succ^[5]) (𝔠 : Cardinal.{0}) < 2 ^ (𝔠 : Cardinal.{0})

/-- CH with a power set of the continuum at least ℵ_ω supplies the gap. -/
theorem of_ch_and_large_power (h : (𝔠 : Cardinal.{0}) = aleph 1 ∧
    aleph.{0} Ordinal.omega0 ≤ 2 ^ (𝔠 : Cardinal.{0})) : Hyp := by
  refine lt_of_lt_of_le ?_ h.2
  rw [h.1]
  have he (n : ℕ) : (Order.succ^[n]) (aleph.{0} 1) = aleph (n + 1 : ℕ) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, Cardinal.succ_aleph]
      simp
  rw [he]
  exact aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 _)

/-- Level zero is countable, followed by the continuum and its first
five successors, then the Beth chain from `ℶ₂` onwards. -/
noncomputable def chain : Nat → Cardinal.{0}
  | 0 => ℵ₀
  | n + 1 => if n < 6 then (Order.succ^[n]) 𝔠 else bethChain (n - 4)

theorem chain_zero : chain 0 = ℵ₀ := rfl

theorem chain_one : chain 1 = 𝔠 := rfl

theorem chain_seven : chain 7 = 2 ^ (𝔠 : Cardinal.{0}) := by
  change bethChain 2 = _
  rw [bethChain_succ, bethChain_one]

theorem chain_strictMono (h : Hyp) : StrictMono chain := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  cases n with
  | zero => exact aleph0_lt_continuum
  | succ n =>
    rcases lt_trichotomy n 5 with hn | rfl | hn
    · rw [chain, chain, ite_eq_left (by omega), ite_eq_left (by omega),
        Function.iterate_succ_apply']
      exact Order.lt_succ _
    · rw [show 5 + 1 + 1 = 7 by rfl, chain_seven]
      exact h
    · rw [chain, chain, ite_eq_right (by omega), ite_eq_right (by omega)]
      exact bethChain_strictMono (by omega)

theorem chain_succ (i : Fin 5) :
    Order.succ (chain (i.val + 1)) = chain (i.val + 2) := by
  rw [chain, chain, ite_eq_left (by omega), ite_eq_left (by omega),
    Function.iterate_succ_apply']

theorem chain_above (h : Hyp) (i : Fin 5) : (𝔠 : Cardinal.{0}) < chain (i.val + 2) :=
  chain_strictMono h (show 1 < i.val + 2 by omega)

theorem chain_below (h : Hyp) (i : Fin 5) : chain (i.val + 2) < 2 ^ (𝔠 : Cardinal.{0}) := by
  rw [← chain_seven]
  exact chain_strictMono h (by omega)

/-- Index of a Beth level after the five insertions. -/
def bethIdx : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => n + 7

theorem chain_bethIdx (n : Nat) : chain (bethIdx n) = bethChain n := by
  match n with
  | 0 => exact chain_zero
  | 1 => exact (chain_one).trans bethChain_one.symm
  | n + 2 => rw [bethIdx, chain, ite_eq_right (by omega), show n + 6 - 4 = n + 2 by omega]

/-- Basic summands at the new levels and all existing Beth summands.
The index `i : Fin 5` selects the level `i + 2`. -/
inductive Atom where
  | beth (a : ZfcAtom)
  | disc (i : Fin 5)
  | fort (i : Fin 5)
  | sig (i : Fin 5)
  | tail (i : Fin 5)
  | kat (i : Fin 5)
  | wide (i : Fin 5)
  | ad (i : Fin 5)
  | part (i : Fin 5)
  | dense (i : Fin 5)
  | apex (i : Fin 5)

/-- Exact levels of the six cardinal functions. -/
def Atom.vec : Atom → Fin 6 → Nat
  | .beth a => fun j ↦ bethIdx (a.vec j)
  | .disc i => let k := i.val + 2; ![k, k, k, k, 0, k]
  | .fort i => let k := i.val + 2; ![k, k, k, 0, k, k]
  | .sig i => let k := i.val + 2; ![0, k, k, 0, k, k]
  | .tail i => let k := i.val + 2; ![0, k, k, i.val + 1, i.val + 1, k]
  | .kat i => let k := i.val + 2; ![0, 1, k, k, 1, k]
  | .wide i => let k := i.val + 2; ![0, k, k, 1, 1, k]
  | .ad i => let k := i.val + 2; ![k, k, k, 1, 1, k]
  | .part i => ![0, 0, i.val + 2, 0, 1, 7]
  | .dense i => let k := i.val + 2; ![0, 0, k, k, 1, k]
  | .apex i => let k := i.val + 2; ![0, 0, k, 0, k, 1]

/-- Every atomic vector comes from an infinite Hausdorff space. -/
theorem Atom.realised (h : Hyp) (a : Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (a.vec j) := by
  have lo (n : Nat) : ℵ₀ ≤ chain n := by
    rw [← chain_zero]
    exact (chain_strictMono h).monotone (Nat.zero_le n)
  cases a with
  | beth b =>
    refine ⟨b.space, b.instTop, b.instInf, b.instT2, ?_⟩
    rw [b.sound]
    exact funext fun j ↦ (chain_bethIdx (b.vec j)).symm
  | disc i =>
    have hk := lo (i.val + 2)
    refine ⟨DiscreteCard (chain (i.val + 2)), inferInstance, DiscreteCard.infinite hk,
      inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, DiscreteCard.cellularity_eq hk,
      DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
      DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fort i =>
    have hk := lo (i.val + 2)
    refine ⟨FortCard (chain (i.val + 2)), inferInstance, FortCard.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, FortCard.cellularity_eq hk,
      FortCard.density_eq hk, FortCard.weight_eq hk, FortCard.lindelofDegree_eq,
      FortCard.character_eq hk, FortCard.card_eq hk]
  | sig i =>
    have hk := lo (i.val + 2)
    refine ⟨SigmaZero (chain (i.val + 2)), inferInstance, SigmaZero.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, SigmaZero.cellularity_eq,
      SigmaZero.density_eq hk, SigmaZero.weight_eq hk, SigmaZero.lindelofDegree_eq,
      SigmaZero.character_eq hk, SigmaZero.card_eq hk]
  | tail i =>
    have hk := lo (i.val + 1)
    refine ⟨FinalSegCantor _ hk, inferInstance, FinalSegTop.infinite hk,
      FinalSegCantor.t2Space hk, ?_⟩
    rw [classicSixVec_finalSegCantor hk, chain_succ i]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero]
  | kat i =>
    have hk := (chain_above h i).le
    have hs := (chain_below h i).le
    refine ⟨KatetovDenseSub 𝔠 (chain (i.val + 2)), inferInstance,
      KatetovDenseSub.infinite aleph0_le_continuum hk hs, inferInstance, ?_⟩
    rw [classicSixVec_katetovDenseSub aleph0_le_continuum hk hs]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]
  | wide i =>
    have hk : 𝔠 ≤ chain (i.val + 1) := by
      rw [← chain_one]
      exact (chain_strictMono h).monotone (by omega)
    have hs : Order.succ (chain (i.val + 1)) ≤ 2 ^ (𝔠 : Cardinal.{0}) := by
      rw [chain_succ i]
      exact (chain_below h i).le
    obtain ⟨X, t, hX, ht, hv⟩ := exists_wideTail hk hs
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv, chain_succ i]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]
  | ad i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_wideDuplicate (chain_above h i).le (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_one]
  | part i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_partialPuncture (chain_above h i) (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one, chain_seven]
  | dense i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_wideDense (chain_above h i) (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]
  | apex i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_partialApex (chain_above h i).le (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]

/-- One initial summand and any finite number of further summands. -/
abbrev Recipe := Atom × List Atom

/-- Take maxima over all summands. -/
def levels (a : Atom) : List Atom → Fin 6 → Nat
  | [] => a.vec
  | b :: bs => fun j ↦ max (b.vec j) (levels a bs j)

theorem levels_realised (h : Hyp) (a : Atom) (l : List Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (levels a l j) := by
  induction l with
  | nil => exact a.realised h
  | cons b bs ih =>
    obtain ⟨X, t, hX, ht, hv⟩ := b.realised h
    obtain ⟨Y, s, hY, hs, hw⟩ := ih
    refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
    funext j
    rw [classicSixVec_sum, congrFun hv j, congrFun hw j]
    exact ((chain_strictMono h).monotone.map_max).symm

/-- Compress the cardinal levels of a sum to a dense rank. -/
def rank (p : Recipe) : Rank8 :=
  let v := levels p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

/-- Rank evaluation of the disjoint sums is sound. -/
theorem rank_realised (h : Hyp) (p : Recipe) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  obtain ⟨X, t, hX, ht, hv⟩ := levels_realised h p.1 p.2
  refine ⟨X, t, hX, ht, ?_⟩
  let v := levels p.1 p.2
  have he : classicEightVec X = fun i ↦ chain
      ((![0, 1, v 0, v 1, v 2, v 3, v 4, v 5] : Fin 8 → Nat) i) := by
    funext i
    fin_cases i
    · exact chain_zero.symm
    · exact (chain_one).symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (chain_strictMono h)]
  rfl

end TopologyByExample.Cardinals.LargePower

end
end _Consolidated_004
