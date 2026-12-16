/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Constructions
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Consolidated.FreeBoolean
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.General.Bundle02

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.KorovinOrbits`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: KorovinOrbits/BetaAvoid.lean
section _Consolidated_001

/-!
# Cluster points of sequences in `(βℕ)^ℕ` avoiding a small set

Let `s : ℕ → (ℕ → βℕ)` be a sequence in the countable power of `βℕ` and let `D ⊆ βℕ` have
cardinality less than `2 ^ 𝔠`. We show that `s` has a cluster point `x` (along the cofinite
filter) such that every coordinate `x n` either is one of the values `s k n` or lies outside `D`.

The proof refines the index set coordinate by coordinate: for each coordinate `n` an infinite set
`J_n` of indices is chosen, decreasing in `n`, on which `k ↦ s k n` is either constant or has
pairwise disjoint supports. A pseudo-intersection `K` of the `J_n` carries `2 ^ 𝔠` free
ultrafilters `u`, and each gives the cluster point `x^u` with `x^u n` the `u`-limit of
`k ↦ s k n`. On a constant coordinate `x^u n` is the constant value; on a disjointly supported
coordinate `u ↦ x^u n` is injective, so fewer than `2 ^ 𝔠` of the `u` send some coordinate into
`D` off the values of the sequence.

This is an ultrafilter-limit variant of Lemma 4 of C. Hernández and M. Tkachenko, *Three
examples of pseudocompact quasitopological groups*, Topology Appl. 153 (2006) 3615–3620, which
states that if `Y ⊆ βω ∖ ω` has cardinality at most `𝔠`, then `(βω ∖ Y)^ω` is countably compact.
The formulation and proof here are our own; the result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology
open TopologyByExample.NovakUltrafilterEmbedding TopologyByExample.NovakAccumulation

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

namespace BetaAvoid

/-- A sequence of ultrafilters is *tame* on an index set `J` if it is constant on `J` or has
pairwise disjoint supports there. -/
def Tame (t : ℕ → Ultrafilter ℕ) (J : Set ℕ) : Prop :=
  (∃ c, ∀ k ∈ J, t k = c) ∨
    ∃ A : ℕ → Set ℕ, (∀ k ∈ J, A k ∈ t k) ∧ Pairwise (fun k l ↦ Disjoint (A k) (A l))

/-- Every infinite index set contains an infinite index set on which a given sequence of
ultrafilters is tame. -/
theorem exists_tame (t : ℕ → Ultrafilter ℕ) {I : Set ℕ} (hI : I.Infinite) :
    ∃ J ⊆ I, J.Infinite ∧ Tame t J := by
  classical
  by_cases h : ∃ c, {k | k ∈ I ∧ t k = c}.Infinite
  · obtain ⟨c, hc⟩ := h
    exact ⟨{k | k ∈ I ∧ t k = c}, fun k hk ↦ hk.1, hc, Or.inl ⟨c, fun k hk ↦ hk.2⟩⟩
  push Not at h
  have himg : (t '' I).Infinite := by
    intro hfin
    apply hI
    refine (hfin.biUnion fun c _ ↦ h c).subset ?_
    intro k hk
    exact mem_biUnion (mem_image_of_mem t hk) ⟨hk, rfl⟩
  obtain ⟨p, A, hpS, hpA, hA⟩ := NovakDisjointSupports.exists_disjoint_supports himg
  choose g hgI hg using hpS
  have hp : Function.Injective p := by
    intro a b hab
    by_contra hne
    have hb : A b ∈ p a := by rw [hab]; exact hpA b
    have he := inter_mem (hpA a) hb
    rw [(hA hne).eq_bot] at he
    exact Ultrafilter.empty_notMem he
  have hgi : Function.Injective g := by
    intro a b hab
    apply hp
    rw [← hg a, ← hg b, hab]
  refine ⟨range g, ?_, infinite_range_of_injective hgi, Or.inr ⟨fun k ↦ ⋃ m, ⋃ (_ : g m = k), A m,
    ?_, ?_⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact hgI n
  · rintro _ ⟨m, rfl⟩
    rw [hg m]
    exact mem_of_superset (hpA m) (subset_iUnion₂_of_subset m rfl subset_rfl)
  · intro k l hkl
    simp only [disjoint_iUnion_left, disjoint_iUnion_right]
    intro m hm m' hm'
    apply hA
    rintro rfl
    exact hkl (hm'.symm.trans hm)

/-- One refinement step: an infinite subset of `I` on which `t` is tame. -/
def step (t : ℕ → Ultrafilter ℕ) (I : {I : Set ℕ // I.Infinite}) : {J : Set ℕ // J.Infinite} :=
  ⟨Classical.choose (exists_tame t I.property),
    (Classical.choose_spec (exists_tame t I.property)).2.1⟩

/-- The refinement step stays inside the given set. -/
theorem step_subset (t : ℕ → Ultrafilter ℕ) (I : {I : Set ℕ // I.Infinite}) :
    (step t I).val ⊆ I.val :=
  (Classical.choose_spec (exists_tame t I.property)).1

/-- The sequence is tame on the refinement. -/
theorem step_tame (t : ℕ → Ultrafilter ℕ) (I : {I : Set ℕ // I.Infinite}) :
    Tame t (step t I).val :=
  (Classical.choose_spec (exists_tame t I.property)).2.2

/-- The decreasing chain of index sets: the `n`-th handles coordinate `n`. -/
def chain (s : ℕ → ℕ → Ultrafilter ℕ) : ℕ → {J : Set ℕ // J.Infinite}
  | 0 => step (fun k ↦ s k 0) ⟨univ, infinite_univ⟩
  | n + 1 => step (fun k ↦ s k (n + 1)) (chain s n)

/-- Coordinate `n` is tame on the `n`-th index set. -/
theorem chain_tame (s : ℕ → ℕ → Ultrafilter ℕ) (n : ℕ) :
    Tame (fun k ↦ s k n) (chain s n).val := by
  cases n <;> exact step_tame _ _

/-- The index sets decrease. -/
theorem chain_antitone (s : ℕ → ℕ → Ultrafilter ℕ) : Antitone (fun n ↦ (chain s n).val) :=
  antitone_nat_of_succ_le fun _ ↦ step_subset _ _

/-- A strictly increasing selection with `pick s n ∈ chain s n`. -/
def pick (s : ℕ → ℕ → Ultrafilter ℕ) : ℕ → ℕ
  | 0 => (chain s 0).property.nonempty.some
  | n + 1 => Classical.choose ((chain s (n + 1)).property.exists_gt (pick s n))

/-- The `n`-th selected index lies in the `n`-th index set. -/
theorem pick_mem (s : ℕ → ℕ → Ultrafilter ℕ) (n : ℕ) : pick s n ∈ (chain s n).val := by
  cases n with
  | zero => exact (chain s 0).property.nonempty.some_mem
  | succ n => exact (Classical.choose_spec ((chain s (n + 1)).property.exists_gt (pick s n))).1

/-- The selection is strictly increasing. -/
theorem pick_strictMono (s : ℕ → ℕ → Ultrafilter ℕ) : StrictMono (pick s) :=
  strictMono_nat_of_lt_succ fun n ↦
    (Classical.choose_spec ((chain s (n + 1)).property.exists_gt (pick s n))).2

/-- Every free ultrafilter containing the range of `pick s` contains every `chain s n`. -/
theorem chain_mem (s : ℕ → ℕ → Ultrafilter ℕ) {u : Ultrafilter ℕ}
    (hK : range (pick s) ∈ u) (hu : (u : Filter ℕ) ≤ cofinite) (n : ℕ) :
    (chain s n).val ∈ u := by
  have hfin : (range (pick s) \ (chain s n).val).Finite := by
    refine ((finite_Iio n).image (pick s)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hmn
    exact hm (chain_antitone s (not_lt.mp hmn) (pick_mem s m))
  have hc : (range (pick s) \ (chain s n).val)ᶜ ∈ u := hu hfin.compl_mem_cofinite
  refine mem_of_superset (inter_mem hK hc) ?_
  rintro k ⟨hk, hk'⟩
  by_contra hkn
  exact hk' ⟨hk, hkn⟩

/-- The `u`-limit of a sequence in `(βℕ)^ℕ` is a cluster point along `atTop` when `u` is free. -/
theorem mapClusterPt_extension (s : ℕ → ℕ → Ultrafilter ℕ) {u : Ultrafilter ℕ}
    (hu : (u : Filter ℕ) ≤ cofinite) :
    MapClusterPt (fun n ↦ extension (fun k ↦ s k n) u) atTop s := by
  have ht : Tendsto s u (𝓝 fun n ↦ extension (fun k ↦ s k n) u) := by
    refine tendsto_pi_nhds.2 fun n ↦ ?_
    have h := ((continuous_extension (fun k ↦ s k n)).tendsto u).comp
      (Ultrafilter.tendsto_pure_self u)
    have he : (extension (fun k ↦ s k n) ∘ pure) = fun k ↦ s k n :=
      funext (extension_pure _)
    rwa [he] at h
  exact ClusterPt.mono ht.mapClusterPt (map_mono (hu.trans Nat.cofinite_eq_atTop.le))

end BetaAvoid

open BetaAvoid in
/-- A sequence in `(βℕ)^ℕ` has a cluster point each of whose coordinates is a value of the
sequence in that coordinate or avoids a prescribed set of fewer than `2 ^ 𝔠` points. -/
theorem exists_mapClusterPt_avoiding (s : ℕ → ℕ → Ultrafilter ℕ) (D : Set (Ultrafilter ℕ))
    (hD : Cardinal.mk D < 2 ^ Cardinal.continuum) :
    ∃ x : ℕ → Ultrafilter ℕ, MapClusterPt x atTop s ∧
      ∀ n, x n ∈ Set.range (fun k ↦ s k n) ∨ x n ∉ D := by
  classical
  set K := range (pick s)
  set U : Set (Ultrafilter ℕ) := {u | K ∈ u} \ principals
  have hfree : ∀ u ∈ U, (u : Filter ℕ) ≤ cofinite := by
    intro u hu
    rcases u.le_cofinite_or_eq_pure with h | ⟨a, rfl⟩
    · exact h
    · exact absurd ⟨a, rfl⟩ hu.2
  have hJ : ∀ u ∈ U, ∀ n, (chain s n).val ∈ u := fun u hu ↦ chain_mem s hu.1 (hfree u hu)
  -- `U` has the full cardinality
  have hU : #U = κ := by
    have hi : {u : Ultrafilter ℕ | K ∈ u}.Infinite := by
      refine ((infinite_range_of_injective (pick_strictMono s).injective).image
        Ultrafilter.pure_injective.injOn).mono ?_
      rintro _ ⟨k, hk, rfl⟩
      exact Ultrafilter.mem_pure.2 hk
    have hc := NovakDisjointSupports.cardinal_infinite_closed (ultrafilter_isClosed_basic K) hi
    have hs : #principals < #{u : Ultrafilter ℕ | K ∈ u} := by
      rw [hc]
      exact (le_aleph0_iff_set_countable.mpr principals_countable).trans_lt aleph0_lt_kappa
    exact (mk_sdiff_eq_left hi hs).trans hc
  -- the bad ultrafilters for coordinate `n`
  let x : Ultrafilter ℕ → ℕ → Ultrafilter ℕ := fun u n ↦ extension (fun k ↦ s k n) u
  let Bad : ℕ → Set (Ultrafilter ℕ) := fun n ↦
    {u | u ∈ U ∧ x u n ∉ range (fun k ↦ s k n) ∧ x u n ∈ D}
  have hinj : ∀ n, ∀ u ∈ Bad n, ∀ v ∈ Bad n, x u n = x v n → u = v := by
    intro n u hu v hv huv
    rcases chain_tame s n with ⟨c, hc⟩ | ⟨A, hAmem, hA⟩
    · -- constant coordinate: `x u n` is the constant value, a value of the sequence
      exfalso
      have hxc : x u n = c := Ultrafilter.eq_of_le fun B hB ↦ by
        refine (mem_extension _ _ _).2 (mem_of_superset (hJ u hu.1 n) fun k hk ↦ ?_)
        change B ∈ s k n
        rw [show s k n = c from hc k hk]
        exact hB
      exact hu.2.1 ⟨pick s n, (hc _ (pick_mem s n)).trans hxc.symm⟩
    · -- disjointly supported coordinate: the limit determines the ultrafilter
      by_contra hne
      obtain ⟨W, hWu, hWv⟩ : ∃ W, W ∈ u ∧ W ∉ v := by
        by_contra! hall
        apply hne
        ext W
        refine ⟨hall W, fun hW ↦ ?_⟩
        by_contra hWu
        exact (Ultrafilter.compl_mem_iff_notMem.mp (hall _
          (Ultrafilter.compl_mem_iff_notMem.mpr hWu))) hW
      set J := (chain s n).val
      set B := ⋃ k ∈ W ∩ J, A k
      have key : ∀ k ∈ J, B ∈ s k n → k ∈ W ∩ J := by
        intro k hk hB
        by_contra hkW
        have hd : Disjoint (A k) B := by
          refine disjoint_iUnion₂_right.2 fun l hl ↦ hA ?_
          rintro rfl
          exact hkW hl
        have he := inter_mem (hAmem k hk) hB
        rw [hd.eq_bot] at he
        exact Ultrafilter.empty_notMem he
      have hBu : B ∈ x u n := by
        rw [mem_extension]
        refine mem_of_superset (inter_mem hWu (hJ u hu.1 n)) fun k hk ↦ ?_
        exact mem_of_superset (hAmem k hk.2) (subset_iUnion₂_of_subset k hk subset_rfl)
      rw [huv, mem_extension] at hBu
      refine hWv (mem_of_superset (inter_mem hBu (hJ v hv.1 n)) ?_)
      rintro k ⟨hk, hkJ⟩
      exact (key k hkJ hk).1
  have hBad : ∀ n, #(Bad n) ≤ #D := by
    intro n
    refine mk_le_of_injective (f := fun u : Bad n ↦ (⟨x u n, u.property.2.2⟩ : D)) ?_
    intro u v huv
    exact Subtype.ext (hinj n u u.property v v.property (congrArg Subtype.val huv))
  have hsmall : #(⋃ n, Bad n) < κ := by
    refine (mk_iUnion_le Bad).trans_lt ?_
    rw [mk_nat]
    exact mul_lt_of_lt aleph0_lt_kappa.le aleph0_lt_kappa
      ((ciSup_le' hBad).trans_lt hD)
  obtain ⟨u, hu, hgood⟩ : ∃ u ∈ U, ∀ n, u ∉ Bad n := by
    by_contra! h
    have hsub : U ⊆ ⋃ n, Bad n := fun u hu ↦ by
      obtain ⟨n, hn⟩ := h u hu
      exact mem_iUnion.2 ⟨n, hn⟩
    exact (mk_le_mk_of_subset hsub).not_gt (hU ▸ hsmall)
  refine ⟨x u, mapClusterPt_extension s (hfree u hu), fun n ↦ ?_⟩
  by_contra! h
  exact hgood n ⟨hu, h.1, h.2⟩

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits

end
end _Consolidated_001

-- Source: KorovinOrbits/BetaPair.lean
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: KorovinOrbits/Defs.lean
section _Consolidated_003

/-!
# Korovin mappings: the definition

A map `f : G → X` from a group to a set is a *Korovin mapping* if every prescription of values
on a countable subset of `G` is realised by some translate of `f`: for every countable `M ⊆ G` and
every `h : G → X` there is `a ∈ G` with `f (m * a) = h m` for all `m ∈ M`. The terminology is that
of Arhangel'skii and Hušek, following Korovin's construction of pseudocompact quasitopological
groups, as recalled by Hernández and Tkachenko (Topology Appl. 153 (2006) 3615–3620, §2).

The *orbit map* sends `a` to the translate `x ↦ f (x * a)`; the Korovin group `KorovinGroup f`
is `G` with the topology induced by the orbit map from the product topology of `G → X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

variable {G X : Type*} [Group G]

/-- `f` is a *Korovin mapping*: every assignment of values on a countable subset of `G` is
realised by a translate of `f`. -/
def IsKorovin (f : G → X) : Prop :=
  ∀ M : Set G, M.Countable → ∀ h : G → X, ∃ a : G, ∀ m ∈ M, f (m * a) = h m

/-- The orbit map of `f`: `a` goes to the translate `x ↦ f (x * a)`. -/
def orbitMap (f : G → X) (a : G) : G → X := fun x ↦ f (x * a)

/-- The group `G` carrying the Korovin topology of `f`, the topology induced by the orbit map. -/
def KorovinGroup (_f : G → X) : Type _ := G

namespace KorovinGroup

variable {G : Type*} [CommGroup G] (f : G → X)

instance : CommGroup (KorovinGroup f) := inferInstanceAs (CommGroup G)

/-- The identification of the Korovin group with the underlying group. -/
def toGroup : KorovinGroup f ≃* G := MulEquiv.refl G

instance [TopologicalSpace X] : TopologicalSpace (KorovinGroup f) :=
  TopologicalSpace.induced (fun a : KorovinGroup f ↦ orbitMap f (toGroup f a)) inferInstance

end KorovinGroup

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits

end
end _Consolidated_003

-- Source: KorovinOrbits/Feeble.lean
section _Consolidated_004

/-!
# Feeble compactness

A space is *feebly compact* if every sequence `U₀, U₁, …` of nonempty open sets has a point every
neighbourhood of which meets `Uₙ` for infinitely many `n`. This file proves that a feebly compact
space is pseudocompact (no separation axiom is needed) and that a countably compact space is
feebly compact. The library's `IsFeeblyCompact` (in `OpenProblems.RecentProgress3Part2`) is the
locally-finite formulation of the same notion; the two are not identified here.

## Main statements

* `KorovinOrbits.FeeblyCompact.pseudocompactSpace`: feebly compact spaces are pseudocompact.
* `KorovinOrbits.feeblyCompact_of_countablyCompactSpace`: countably compact spaces are feebly
  compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

variable {X : Type*} [TopologicalSpace X]

/-- A space is *feebly compact* if every sequence of nonempty open sets has a point each of whose
neighbourhoods meets infinitely many terms of the sequence. -/
def FeeblyCompact (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    ∃ x, ∀ V ∈ 𝓝 x, ∃ᶠ n in atTop, (V ∩ U n).Nonempty

/-- On a feebly compact space every continuous real function is bounded above. -/
theorem FeeblyCompact.bddAbove_range (h : FeeblyCompact X) {g : X → ℝ} (hg : Continuous g) :
    BddAbove (range g) := by
  by_contra hb
  have hne : ∀ n : ℕ, (g ⁻¹' Ioi (n : ℝ)).Nonempty := fun n ↦ by
    obtain ⟨_, ⟨y, rfl⟩, hy⟩ := not_bddAbove_iff.1 hb n
    exact ⟨y, hy⟩
  obtain ⟨x, hx⟩ := h _ (fun n ↦ isOpen_Ioi.preimage hg) hne
  have hV : g ⁻¹' Iio (g x + 1) ∈ 𝓝 x :=
    hg.continuousAt.preimage_mem_nhds (Iio_mem_nhds (lt_add_one _))
  obtain ⟨n, hn, z, hz1, hz2⟩ := frequently_atTop.1 (hx _ hV) (⌈g x⌉₊ + 1)
  have h1 : g x + 1 ≤ (n : ℝ) := by
    have := Nat.le_ceil (g x)
    have : ((⌈g x⌉₊ + 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast hn
    push_cast at this
    linarith
  have h2 : g z < g x + 1 := hz1
  have h3 : (n : ℝ) < g z := hz2
  linarith

/-- A feebly compact space is pseudocompact. -/
theorem FeeblyCompact.pseudocompactSpace (h : FeeblyCompact X) : PseudocompactSpace X := by
  refine ⟨fun g ↦ ⟨h.bddAbove_range g.continuous, ?_⟩⟩
  obtain ⟨M, hM⟩ := h.bddAbove_range g.continuous.neg
  refine ⟨-M, ?_⟩
  rintro _ ⟨y, rfl⟩
  have : -g y ≤ M := hM ⟨y, rfl⟩
  linarith

/-- A countably compact space is feebly compact: a cluster point of a sequence `xₙ ∈ Uₙ` works. -/
theorem feeblyCompact_of_countablyCompactSpace [CountablyCompactSpace X] : FeeblyCompact X := by
  intro U _ hne
  choose x hx using hne
  obtain ⟨a, -, ha⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x (by simp)
  exact ⟨a, fun V hV ↦ (mapClusterPt_iff_frequently.1 ha V hV).mono fun n hn ↦ ⟨x n, hn, hx n⟩⟩

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits

end
end _Consolidated_004

-- Source: KorovinOrbits/Product.lean
section _Consolidated_005

/-!
# Subspaces of βℕ meeting only in ℕ have a non-pseudocompact product

If `X` and `Y` are subsets of `βℕ = Ultrafilter ℕ` containing the principal ultrafilters and
meeting only in them, then `X × Y` is not pseudocompact: the diagonal of `X × Y` is closed, and
it consists of the pairs `(n, n)`, each of which is isolated. This is the last step of Example 8
of C. Hernández, M. Tkachenko, *Three examples of pseudocompact quasitopological groups*,
Topology Appl. 153 (2006) 3615–3620, written out in our own words. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

/-- A principal ultrafilter is an isolated point of `βℕ`. -/
theorem isOpen_singleton_pure (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
  have he : ({pure n} : Set (Ultrafilter ℕ)) = {u : Ultrafilter ℕ | {n} ∈ u} := by
    ext u
    simp only [mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    · intro hu
      exact (Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hu).elim
        fun m ⟨hm, h⟩ ↦ by rw [mem_singleton_iff.mp hm] at h; exact h
  rw [he]
  exact ultrafilter_isOpen_basic {n}

/-- Subspaces of `βℕ` containing `ℕ` and meeting only in `ℕ` have a non-pseudocompact
product. -/
theorem not_pseudocompactSpace_prod {X Y : Set (Ultrafilter ℕ)} (hX : range pure ⊆ X)
    (hY : range pure ⊆ Y) (hXY : X ∩ Y ⊆ range pure) : ¬PseudocompactSpace (X × Y) := by
  let Δ : Set (X × Y) := {z | z.1.val = z.2.val}
  have hc : IsClosed Δ :=
    isClosed_eq (continuous_subtypeVal.comp continuous_fst)
      (continuous_subtypeVal.comp continuous_snd)
  have hmem : ∀ z ∈ Δ, ∃ n : ℕ, z.1.val = pure n ∧ z.2.val = pure n := by
    intro z hz
    obtain ⟨n, hn⟩ := hXY ⟨z.1.property, hz ▸ z.2.property⟩
    exact ⟨n, hn.symm, hz ▸ hn.symm⟩
  let d : ℕ → X × Y := fun n ↦ (⟨pure n, hX ⟨n, rfl⟩⟩, ⟨pure n, hY ⟨n, rfl⟩⟩)
  have hd : Function.Injective d := fun m n h ↦
    Ultrafilter.pure_injective (congrArg (fun z : X × Y ↦ z.1.val) h)
  have hinf : Δ.Infinite := by
    refine infinite_of_injective_forall_mem hd fun n ↦ ?_
    rfl
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton hinf hc fun z hz ↦ ?_
  obtain ⟨n, h1, h2⟩ := hmem z hz
  have hz' : ({z} : Set (X × Y)) =
      (Subtype.val ⁻¹' {pure n}) ×ˢ (Subtype.val ⁻¹' {pure n}) := by
    ext w
    simp only [mem_singleton_iff, mem_prod, mem_preimage]
    constructor
    · rintro rfl
      exact ⟨h1, h2⟩
    · rintro ⟨hw1, hw2⟩
      exact Prod.ext (Subtype.ext (hw1.trans h1.symm)) (Subtype.ext (hw2.trans h2.symm))
  rw [hz']
  exact ((isOpen_singleton_pure n).preimage continuous_subtypeVal).prod
    ((isOpen_singleton_pure n).preimage continuous_subtypeVal)

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits

end
end _Consolidated_005

-- Source: KorovinOrbits/KorovinExists.lean
section _Consolidated_006

/-!
# Existence of Korovin mappings

Let `κ` be an uncountable cardinal with `κ ^ ℵ₀ = κ`, let `G` be a group of cardinality `κ` and
let `X` be a nonempty set of cardinality at most `κ`. Then there is a Korovin mapping
`f : G → X`: every assignment of values on a countable subset of `G` is realised by a translate
of `f` (`exists_isKorovin`).

The existence of Korovin mappings is Korovin's theorem (A. V. Korovin, Comment. Math. Univ.
Carolin. 33 (1992) 335–343), cited as Theorem 2 by Hernández and Tkachenko (Topology Appl. 153
(2006)). Korovin's paper was not read; the proof here is our own reconstruction by transfinite
recursion, and it works with a group of cardinality `2 ^ 𝔠` rather than `𝔠`. It is not claimed
as new.

The proof enumerates all countable patterns `(m, v) : (ℕ → G) × (ℕ → X)` in order type `κ`
and chooses, for the pattern of stage `α`, a translation `a α` such that the countable set
`m α · a α` misses every set `m β · a β` of an earlier stage. The map `f` then takes the value
`v α i` at `m α i * a α`, which is well defined by disjointness.

The group used is the free Boolean group `FreeBoolean α` (`TopologyByExample.FreeBoolean`),
the finitely supported functions `α → ZMod 2` written multiplicatively; for `α` of cardinality
`2 ^ 𝔠` it carries a Korovin mapping into every nonempty set of cardinality at most `2 ^ 𝔠`
(`exists_isKorovin_freeBoolean`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

open TopologyByExample.NovakRecursion (Index cardinal_initial)

section Avoid

variable {Y : Type}

/-- One stage of the avoiding recursion: a point outside the bad sets of all earlier stages. -/
theorem exists_avoid_step (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable)
    (α : Index κ) (old : ∀ β, β < α → Y) :
    ∃ y, ∀ β (hβ : β < α), y ∉ bad α β (old β hβ) := by
  let U := ⋃ β : Iio α, bad α β (old β β.property)
  have hU : #U < κ := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt hκ.le (cardinal_initial κ α) ?_)
    refine lt_of_le_of_lt (ciSup_le' fun β ↦ ?_) hκ
    exact mk_le_aleph0_iff.mpr (hbad _ _ _).to_subtype
  have hn : U ≠ Set.univ := by
    intro h
    have : #Y ≤ #U := by rw [h, mk_univ]
    exact (hU.trans_le hY).not_ge this
  obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem U).mp hn
  exact ⟨y, fun β hβ hm ↦ hy (mem_iUnion.mpr ⟨⟨β, hβ⟩, hm⟩)⟩

/-- The points chosen by the avoiding recursion. -/
def avoid (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable) :
    Index κ → Y :=
  wellFounded_lt.fix fun α old ↦ (exists_avoid_step κ hκ hY bad hbad α old).choose

/-- The recursion equation of `avoid`. -/
theorem avoid_eq (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable)
    (α : Index κ) : avoid κ hκ hY bad hbad α =
      (exists_avoid_step κ hκ hY bad hbad α fun b _ ↦ avoid κ hκ hY bad hbad b).choose := by
  unfold avoid
  exact WellFounded.fix_eq _ _ _

/-- The point of stage `α` avoids the bad sets determined by every earlier point. -/
theorem avoid_spec (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable)
    (α β : Index κ) (hβ : β < α) :
    avoid κ hκ hY bad hbad α ∉ bad α β (avoid κ hκ hY bad hbad β) := by
  rw [avoid_eq κ hκ hY bad hbad α]
  exact (exists_avoid_step κ hκ hY bad hbad α fun b _ ↦ avoid κ hκ hY bad hbad b).choose_spec β hβ

/-- Transfinite selection avoiding countably many bad points per earlier stage: if
`ℵ₀ < κ ≤ #Y`, there is `p : Index κ → Y` with `p α ∉ bad α β (p β)` whenever `β < α`. -/
theorem exists_avoid (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable) :
    ∃ p : Index κ → Y, ∀ α β, β < α → p α ∉ bad α β (p β) :=
  ⟨avoid κ hκ hY bad hbad, avoid_spec κ hκ hY bad hbad⟩

end Avoid

section Korovin

variable {G X : Type}

/-- A pattern is *consistent* if equal points receive equal values. -/
def PatternConsistent (p : (ℕ → G) × (ℕ → X)) : Prop :=
  ∀ i j, p.1 i = p.1 j → p.2 i = p.2 j

/-- Countable patterns: there are at most `κ` of them when `#G = κ`, `#X ≤ κ`, `κ ^ ℵ₀ = κ`. -/
theorem mk_pattern_le (κ : Cardinal.{0}) (hκ : ℵ₀ ≤ κ) (hpow : κ ^ ℵ₀ = κ) (hG : #G = κ)
    (hX : #X ≤ κ) : #((ℕ → G) × (ℕ → X)) ≤ κ := by
  have h1 : #(ℕ → G) = κ := by simp [hG, hpow]
  have h2 : #(ℕ → X) ≤ κ := by
    rw [mk_arrow]; simpa [hpow] using power_le_power_right (c := ℵ₀) hX
  rw [mk_prod, lift_id, lift_id, h1]
  exact (mul_le_mul_right h2 κ).trans (mul_eq_self hκ).le

/-- **Korovin's theorem.** If `κ` is uncountable with `κ ^ ℵ₀ = κ`, every group of cardinality
`κ` admits a Korovin mapping onto any nonempty set of cardinality at most `κ`. -/
theorem exists_isKorovin [Group G] [Nonempty X] (κ : Cardinal.{0}) (hκ : ℵ₀ < κ)
    (hpow : κ ^ ℵ₀ = κ) (hG : #G = κ) (hX : #X ≤ κ) : ∃ f : G → X, IsKorovin f := by
  classical
  have hG' : Nonempty G := ⟨1⟩
  -- a surjective enumeration of the countable patterns
  have hP : #((ℕ → G) × (ℕ → X)) ≤ #(Index κ) := by
    rw [mk_ord_toType]; exact mk_pattern_le κ hκ.le hpow hG hX
  obtain ⟨ι⟩ := hP
  let e : Index κ → (ℕ → G) × (ℕ → X) := Function.invFun ι
  have he : Function.Surjective e := Function.invFun_surjective ι.injective
  -- the translations
  let bad : Index κ → Index κ → G → Set G := fun α β y ↦
    range fun ij : ℕ × ℕ ↦ ((e α).1 ij.1)⁻¹ * (e β).1 ij.2 * y
  obtain ⟨a, ha⟩ := exists_avoid κ hκ hG.ge bad (fun _ _ _ ↦ countable_range _)
  have hlt : ∀ α β i j, β < α → (e α).1 i * a α ≠ (e β).1 j * a β := by
    intro α β i j hβ heq
    refine ha α β hβ ⟨(i, j), ?_⟩
    simp only [mul_assoc, ← heq, inv_mul_cancel_left]
  have hdisj : ∀ α β i j, (e α).1 i * a α = (e β).1 j * a β → α = β := by
    intro α β i j heq
    rcases lt_trichotomy α β with h | h | h
    · exact absurd heq.symm (hlt β α j i h)
    · exact h
    · exact absurd heq (hlt α β i j h)
  -- the map
  let S : G → Prop := fun g ↦
    ∃ q : Index κ × ℕ, PatternConsistent (e q.1) ∧ g = (e q.1).1 q.2 * a q.1
  let f : G → X := fun g ↦
    if h : S g then (e h.choose.1).2 h.choose.2 else Classical.arbitrary X
  have hf : ∀ α i, PatternConsistent (e α) → f ((e α).1 i * a α) = (e α).2 i := by
    intro α i hc
    have h : S ((e α).1 i * a α) := ⟨(α, i), hc, rfl⟩
    simp only [f, h, ↓reduceDIte]
    have key : ∀ q : Index κ × ℕ, (e α).1 i * a α = (e q.1).1 q.2 * a q.1 →
        (e q.1).2 q.2 = (e α).2 i := by
      rintro ⟨β, j⟩ hq
      obtain rfl := hdisj _ _ _ _ hq
      exact (hc _ _ (mul_right_cancel hq)).symm
    exact key _ h.choose_spec.2
  refine ⟨f, fun M hM h ↦ ?_⟩
  rcases M.eq_empty_or_nonempty with rfl | hne
  · exact ⟨1, fun m hm ↦ absurd hm (notMem_empty m)⟩
  obtain ⟨m, rfl⟩ := hM.exists_eq_range hne
  obtain ⟨α, hα⟩ := he (m, h ∘ m)
  have hc : PatternConsistent (e α) := by
    rw [hα]; intro i j hij; exact congrArg h hij
  refine ⟨a α, ?_⟩
  rintro _ ⟨i, rfl⟩
  have := hf α i hc
  rw [hα] at this
  exact this

end Korovin

/-- The free Boolean group on an infinite type has the cardinality of the type. -/
theorem mk_freeBoolean {α : Type} [Infinite α] : #(FreeBoolean α) = #α := by
  change #(α →₀ ZMod 2) = #α
  rw [mk_finsupp_of_infinite]
  refine max_eq_left (le_trans ?_ (aleph0_le_mk α))
  simp [mk_fintype]

/-- `(2 ^ 𝔠) ^ ℵ₀ = 2 ^ 𝔠`. -/
theorem two_pow_continuum_pow_aleph0 : (2 ^ 𝔠 : Cardinal.{0}) ^ ℵ₀ = 2 ^ 𝔠 := by
  rw [← power_mul, continuum_mul_aleph0]

/-- `2 ^ 𝔠` is uncountable. -/
theorem aleph0_lt_two_pow_continuum : ℵ₀ < (2 ^ 𝔠 : Cardinal.{0}) :=
  aleph0_lt_continuum.trans (cantor _)

/-- The free Boolean group on a set of cardinality `2 ^ 𝔠` carries a Korovin mapping into every
nonempty set of cardinality at most `2 ^ 𝔠`. -/
theorem exists_isKorovin_freeBoolean {X : Type} [Nonempty X] (hX : #X ≤ 2 ^ 𝔠) :
    ∃ f : FreeBoolean (2 ^ 𝔠 : Cardinal.{0}).ord.ToType → X, IsKorovin f := by
  have hmk : #(2 ^ 𝔠 : Cardinal.{0}).ord.ToType = 2 ^ 𝔠 := mk_ord_toType _
  have : Infinite (2 ^ 𝔠 : Cardinal.{0}).ord.ToType :=
    infinite_iff.mpr (hmk.symm ▸ aleph0_lt_two_pow_continuum.le)
  exact exists_isKorovin _ aleph0_lt_two_pow_continuum two_pow_continuum_pow_aleph0
    (mk_freeBoolean.trans hmk) hX

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits

end
end _Consolidated_006
