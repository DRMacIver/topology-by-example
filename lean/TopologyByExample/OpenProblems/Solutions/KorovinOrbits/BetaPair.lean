/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.NovakRecursion
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Constructions

/-!
# Two subspaces of `βω` with countably compact countable powers meeting in `ω`

We model `βω` as `Ultrafilter ℕ` with its usual topology, `ω` as the principal ultrafilters
`Set.range pure`, and build subsets `X` and `Y` of `βω`, both containing `ω`, with `X ∩ Y ⊆ ω`
and with `X^ω` and `Y^ω` countably compact. Such a pair is Lemma 5 of C. Hernández and
M. Tkachenko, *Three examples of pseudocompact quasitopological groups*, Topology Appl. 153 (2006)
3615–3620, who obtain it by refining Novák's construction of two countably compact subspaces of
`βω` whose product is not pseudocompact. The construction below is different.

It takes as a hypothesis an avoidance principle, proved in `KorovinOrbits.BetaAvoid`: every
sequence `s` in `(βω)^ω` has a cluster point `x` each of whose coordinates `x n` either is a
coordinate `s k n` of the sequence or lies outside a prescribed set `D` of fewer than `2^𝔠`
ultrafilters.

The construction is a single simultaneous recursion of length `κ = 2^𝔠`. Since
`(2^𝔠)^ℵ₀ = 2^𝔠`, the sequences in `(βω)^ω` can be listed as `s_α`, `α < κ`. At stage `α` we
choose a cluster point `x_α` of `s_α` avoiding every earlier `y_β n`, then a cluster point `y_α`
of `s_α` avoiding every earlier `x_β n` and every `x_α n`. Then `X` is `ω` together with the
coordinates `x_α n` that are not coordinates `s_α k n`, and `Y` likewise. Every sequence in
`X^ω` is some `s_α`, and `x_α` is a cluster point of it lying in `X^ω`; a coordinate in both
`X` and `Y` would be excluded at the later of the two stages that produced it. This argument
is our own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Filter Topology TopologyByExample.NovakRecursion

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

namespace BetaPair

/-- The avoidance principle for `βω`: a sequence in `(βω)^ω` has a cluster point each of whose
coordinates is a coordinate of the sequence or avoids a given set of fewer than `2^𝔠` points. -/
def AvoidHyp : Prop :=
  ∀ (s : ℕ → ℕ → Ultrafilter ℕ) (D : Set (Ultrafilter ℕ)),
    #D < 2 ^ 𝔠 → ∃ x : ℕ → Ultrafilter ℕ, MapClusterPt x atTop s ∧
      ∀ n, x n ∈ Set.range (fun k ↦ s k n) ∨ x n ∉ D

/-- The stages of the recursion: the initial ordinal of `2^𝔠`. -/
abbrev Stage : Type := Index ((2 : Cardinal) ^ 𝔠)

/-- The pair of points of `(βω)^ω` chosen at a stage. -/
abbrev Pair : Type := (ℕ → Ultrafilter ℕ) × (ℕ → Ultrafilter ℕ)

/-- `2^𝔠` is uncountable. -/
theorem aleph0_lt_kappa : ℵ₀ < (2 : Cardinal) ^ 𝔠 :=
  aleph0_le_continuum.trans_lt (cantor _)

/-- There are at most `2^𝔠` sequences in `(βω)^ω`. -/
theorem mk_seq_le : #(ℕ → ℕ → Ultrafilter ℕ) ≤ #Stage := by
  rw [mk_ord_toType, ← power_def, ← power_def, mk_nat, ← power_mul, aleph0_mul_aleph0,
    mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0, ← power_mul,
    mul_aleph0_eq aleph0_le_continuum]

/-- An embedding of the sequences in `(βω)^ω` into the stages. -/
def seqEmb : (ℕ → ℕ → Ultrafilter ℕ) ↪ Stage := Classical.choice ((le_def _ _).1 mk_seq_le)

/-- A listing of all sequences in `(βω)^ω` by the stages. -/
def enum : Stage → ℕ → ℕ → Ultrafilter ℕ := Function.invFun seqEmb

/-- Every sequence in `(βω)^ω` occurs in the listing. -/
theorem enum_surjective : Function.Surjective enum :=
  Function.invFun_surjective seqEmb.injective

/-- Fewer than `2^𝔠` points are chosen before any stage. -/
theorem mk_range_old_lt (a : Stage) (f : Iio a × ℕ → Ultrafilter ℕ) :
    #(range f) < 2 ^ 𝔠 := by
  refine mk_range_le.trans_lt ?_
  rw [mk_prod, lift_id, lift_id, mk_nat]
  exact mul_lt_of_lt aleph0_lt_kappa.le (cardinal_initial _ a) aleph0_lt_kappa

/-- A single point of `(βω)^ω` has fewer than `2^𝔠` coordinates. -/
theorem mk_range_seq_lt (x : ℕ → Ultrafilter ℕ) : #(range x) < 2 ^ 𝔠 :=
  mk_range_le.trans_lt (by rw [mk_nat]; exact aleph0_lt_kappa)

/-- The first coordinates of the pairs chosen before stage `a`. -/
def oldX {a : Stage} (old : ∀ b, b < a → Pair) : Set (Ultrafilter ℕ) :=
  range fun p : Iio a × ℕ ↦ (old p.1 p.1.property).1 p.2

/-- The second coordinates of the pairs chosen before stage `a`. -/
def oldY {a : Stage} (old : ∀ b, b < a → Pair) : Set (Ultrafilter ℕ) :=
  range fun p : Iio a × ℕ ↦ (old p.1 p.1.property).2 p.2

variable (h : AvoidHyp)

/-- The first point chosen at stage `a`: a cluster point of `enum a` avoiding `oldY`. -/
def pickX (a : Stage) (old : ∀ b, b < a → Pair) : ℕ → Ultrafilter ℕ :=
  (h (enum a) (oldY old) (mk_range_old_lt a _)).choose

/-- The second point chosen at stage `a`: a cluster point of `enum a` avoiding `oldX` and the
first point of the same stage. -/
def pickY (a : Stage) (old : ∀ b, b < a → Pair) : ℕ → Ultrafilter ℕ :=
  (h (enum a) (oldX old ∪ range (pickX h a old))
    ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_kappa.le (mk_range_old_lt a _)
      (mk_range_seq_lt _)))).choose

/-- The recursion: the pair chosen at every stage. -/
def pairs : Stage → Pair :=
  wellFounded_lt.fix fun a old ↦ (pickX h a old, pickY h a old)

/-- The recursion equation of `pairs`. -/
theorem pairs_eq (a : Stage) :
    pairs h a = (pickX h a fun b _ ↦ pairs h b, pickY h a fun b _ ↦ pairs h b) :=
  wellFounded_lt.fix_eq _ _

/-- The first point of a stage is a cluster point of the listed sequence, and each of its
coordinates is a coordinate of that sequence or differs from every earlier second coordinate. -/
theorem fst_spec (a : Stage) :
    MapClusterPt (pairs h a).1 atTop (enum a) ∧ ∀ n, (pairs h a).1 n ∈
      range (fun k ↦ enum a k n) ∨ ∀ b < a, ∀ m, (pairs h a).1 n ≠ (pairs h b).2 m := by
  rw [pairs_eq]
  obtain ⟨h1, h2⟩ := (h (enum a) (oldY fun b (_ : b < a) ↦ pairs h b)
    (mk_range_old_lt a _)).choose_spec
  refine ⟨h1, fun n ↦ (h2 n).imp id fun hn b hb m he ↦ hn ⟨(⟨b, hb⟩, m), he.symm⟩⟩

/-- The second point of a stage is a cluster point of the listed sequence, and each of its
coordinates is a coordinate of that sequence or differs from every first coordinate chosen at
that stage or earlier. -/
theorem snd_spec (a : Stage) :
    MapClusterPt (pairs h a).2 atTop (enum a) ∧ ∀ n, (pairs h a).2 n ∈
      range (fun k ↦ enum a k n) ∨ ∀ b ≤ a, ∀ m, (pairs h a).2 n ≠ (pairs h b).1 m := by
  obtain ⟨h1, h2⟩ := (h (enum a) (oldX (fun b (_ : b < a) ↦ pairs h b) ∪
    range (pickX h a fun b _ ↦ pairs h b))
      ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_kappa.le (mk_range_old_lt a _)
        (mk_range_seq_lt _)))).choose_spec
  have hx : (pairs h a).1 = pickX h a fun b _ ↦ pairs h b := by rw [pairs_eq]
  rw [pairs_eq]
  refine ⟨h1, fun n ↦ (h2 n).imp id fun hn b hb m he ↦ hn ?_⟩
  rcases hb.lt_or_eq with hb | rfl
  · exact Or.inl ⟨(⟨b, hb⟩, m), he.symm⟩
  · exact Or.inr ⟨m, (congrFun hx m).symm.trans he.symm⟩

/-- The coordinates of `f` that are not the corresponding coordinates of the sequence `s`. -/
def newPts (f : ℕ → Ultrafilter ℕ) (s : ℕ → ℕ → Ultrafilter ℕ) : Set (Ultrafilter ℕ) :=
  {u | ∃ n, f n = u ∧ u ∉ range fun k ↦ s k n}

/-- The first subspace: `ω` together with the new coordinates of the first points. -/
def setX : Set (Ultrafilter ℕ) := range pure ∪ ⋃ a, newPts (pairs h a).1 (enum a)

/-- The second subspace: `ω` together with the new coordinates of the second points. -/
def setY : Set (Ultrafilter ℕ) := range pure ∪ ⋃ a, newPts (pairs h a).2 (enum a)

/-- New first coordinates and new second coordinates never coincide. -/
theorem newPts_disjoint (a b : Stage) :
    Disjoint (newPts (pairs h a).1 (enum a)) (newPts (pairs h b).2 (enum b)) := by
  refine disjoint_left.2 ?_
  rintro u ⟨n, rfl, hn⟩ ⟨m, he, hm⟩
  rcases lt_or_ge b a with hab | hab
  · exact (((fst_spec h a).2 n).resolve_left hn) b hab m he.symm
  · rw [← he] at hm
    exact (((snd_spec h b).2 m).resolve_left hm) a hab n he

/-- A subset `S` of `βω` has countably compact countable power as soon as every sequence in
`S^ω` has a cluster point in `(βω)^ω` with all coordinates in `S`. -/
theorem countablyCompactSpace_pi (S : Set (Ultrafilter ℕ))
    (hS : ∀ s : ℕ → ℕ → Ultrafilter ℕ, (∀ k n, s k n ∈ S) →
      ∃ x : ℕ → Ultrafilter ℕ, MapClusterPt x atTop s ∧ ∀ n, x n ∈ S) :
    CountablyCompactSpace (ℕ → S) := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.2 fun σ _ ↦ ?_⟩
  obtain ⟨x, hx, hxS⟩ := hS (fun k n ↦ σ k n) fun k n ↦ (σ k n).property
  have hind : IsInducing (Pi.map fun _ : ℕ ↦ ((↑) : S → Ultrafilter ℕ)) :=
    IsInducing.piMap fun _ ↦ IsInducing.subtypeVal
  refine ⟨fun n ↦ ⟨x n, hxS n⟩, mem_univ _, ?_⟩
  rw [MapClusterPt, ← hind.mapClusterPt_iff, MapClusterPt, map_map]
  exact hx

end BetaPair

open BetaPair in
/-- Two subspaces `X`, `Y` of `βω` containing `ω`, with `X ∩ Y ⊆ ω` and with `X^ω`, `Y^ω`
countably compact, built from the avoidance principle `havoid` by one recursion of length
`2^𝔠`. This replaces Lemma 5 of Hernández and Tkachenko (2006). -/
theorem exists_pair_of_avoid (havoid : ∀ (s : ℕ → ℕ → Ultrafilter ℕ) (D : Set (Ultrafilter ℕ)),
    Cardinal.mk D < 2 ^ Cardinal.continuum → ∃ x : ℕ → Ultrafilter ℕ, MapClusterPt x atTop s ∧
      ∀ n, x n ∈ Set.range (fun k ↦ s k n) ∨ x n ∉ D) :
    ∃ X Y : Set (Ultrafilter ℕ), Set.range pure ⊆ X ∧ Set.range pure ⊆ Y ∧
      X ∩ Y ⊆ Set.range pure ∧ CountablyCompactSpace (ℕ → X) ∧
        CountablyCompactSpace (ℕ → Y) := by
  refine ⟨setX havoid, setY havoid, subset_union_left, subset_union_left, ?_, ?_, ?_⟩
  · rintro u ⟨hu | hu, hv | hv⟩
    · exact hu
    · exact hu
    · exact hv
    · obtain ⟨a, ha⟩ := mem_iUnion.1 hu
      obtain ⟨b, hb⟩ := mem_iUnion.1 hv
      exact ((newPts_disjoint havoid a b).ne_of_mem ha hb rfl).elim
  · refine countablyCompactSpace_pi _ fun s hs ↦ ?_
    obtain ⟨a, rfl⟩ := enum_surjective s
    refine ⟨_, (fst_spec havoid a).1, fun n ↦ ?_⟩
    by_cases hn : (pairs havoid a).1 n ∈ range fun k ↦ enum a k n
    · obtain ⟨k, hk⟩ := hn
      exact hk ▸ hs k n
    · exact Or.inr (mem_iUnion.2 ⟨a, n, rfl, hn⟩)
  · refine countablyCompactSpace_pi _ fun s hs ↦ ?_
    obtain ⟨a, rfl⟩ := enum_surjective s
    refine ⟨_, (snd_spec havoid a).1, fun n ↦ ?_⟩
    by_cases hn : (pairs havoid a).2 n ∈ range fun k ↦ enum a k n
    · obtain ⟨k, hk⟩ := hn
      exact hk ▸ hs k n
    · exact Or.inr (mem_iUnion.2 ⟨a, n, rfl, hn⟩)

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits
