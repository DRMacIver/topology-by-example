/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.RoundedDomain
import TopologyByExample.OpenProblems.Resolved.MetricLayers
import TopologyByExample.OpenProblems.Resolved.RoundedThresholds
import Mathlib.Data.Nat.Pairing

/-!
# Scott domains for completely metrizable spaces (TBE-OP-1841)

This is a direct proof of the complete metric space result of R. Kopperman,
H.-P. A. Künzi and P. Waszkiewicz, *Bounded complete models of topological
spaces*, Topology and its Applications 139 (2004), 285–297,
https://doi.org/10.1016/j.topol.2003.12.001.

At each scale use a cover by a sequence of discrete layers. At that scale
every pairwise intersecting family of cover elements is finite. Interpolate
between the closed cores and their open enlargements simultaneously across
all scales, preserving finite intersections as described in RoundedThresholds.

Take a rounded family of basic sets contained in a proper filter. If it uses
arbitrarily fine scales, completeness gives a limit, and roundedness places
this limit in every member. Otherwise only finitely many cover elements are
involved. The interpolation lemma gives a common point even though there
might be infinitely many different thresholds on those elements.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts

namespace CompleteMetricModel

variable {I X : Type}

private def step (p q : I × ℚ) := p.1 = q.1 ∧ q.2 < p.2

private def regularize (B : I × ℚ → Set X) (p : I × ℚ) : Set X :=
  ⋃ r > p.2, B (p.1, r)

private theorem of_interpolation [MetricSpace X] [CompleteSpace X]
    (K O : I → Set X)
    (fine : ∀ x : X, ∀ ε > 0, ∃ i, x ∈ K i ∧ O i ⊆ Metric.ball x ε)
    (small : ∀ t : Set I, (∀ i ∈ t, ∀ j ∈ t, (O i ∩ O j).Nonempty) →
      ¬t.Finite → ∀ ε > 0, ∃ i ∈ t, ∀ x ∈ O i, ∀ y ∈ O i, dist x y < ε)
    (B : I × ℚ → Set X)
    (hb : ∀ p, IsOpen (B p) ∧ K p.1 ⊆ B p ∧ closure (B p) ⊆ O p.1)
    (mono : ∀ i (q r : ℚ), q < r → closure (B (i,r)) ⊆ B (i,q))
    (attain : ∀ s : Set (I × ℚ), s.Nonempty → (Prod.fst '' s).Finite →
      (∀ p ∈ s, ∃ q ∈ s, q.1 = p.1 ∧ p.2 < q.2) →
      (∀ t : Set (I × ℚ), t.Finite → t ⊆ s → ∃ x, ∀ p ∈ t, x ∈ B p) →
      ∃ x, ∀ p ∈ s, x ∈ B p) :
    IsScottDomainRepresentable X := by
  have sub (p : I × ℚ) : regularize B p ⊆ B p := by
    intro x hx
    obtain ⟨r, hr, h⟩ := mem_iUnion₂.mp hx
    exact mono p.1 p.2 r hr (subset_closure h)
  have inside (p : I × ℚ) : B p ⊆ O p.1 := subset_closure.trans (hb p).2.2
  refine represent_filter step (regularize B) ?_ ?_ ?_ ?_ ?_ ?_
  · exact fun _ _ _ h g ↦ ⟨h.1.trans g.1, g.2.trans h.2⟩
  · intro p q h
    obtain ⟨r, hr, hr'⟩ := exists_between h.2
    exact ⟨(p.1, r), ⟨rfl, hr'⟩, h.1, hr⟩
  · rintro ⟨i,r⟩ ⟨j,q⟩ ⟨hij,h⟩ x hx
    change i = j at hij
    subst j
    exact mem_iUnion₂.mpr ⟨r, h, sub _ hx⟩
  · intro p x hx
    obtain ⟨r, hr, h⟩ := mem_iUnion₂.mp hx
    obtain ⟨q, hq, hq'⟩ := exists_between hr
    exact ⟨(p.1, q), ⟨rfl, hq⟩, mem_iUnion₂.mpr ⟨r, hq', h⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨p, rfl⟩
      exact isOpen_iUnion fun r ↦ isOpen_iUnion fun _ ↦ (hb (p.1, r)).1
    · intro x U hx hU
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x hx
      obtain ⟨i, hi, ho⟩ := fine x ε hε
      exact ⟨_, ⟨(i, 0), rfl⟩, mem_iUnion₂.mpr ⟨1, zero_lt_one, (hb (i, 1)).2.1 hi⟩,
        (sub (i, 0)).trans ((inside _).trans (ho.trans hball))⟩
  intro s hr F hF h
  have hmem (p) (hp : p ∈ s) : B p ∈ F := mem_of_superset (h p hp) (sub p)
  have common : ∃ x, ∀ p ∈ s, x ∈ B p := by
    rcases s.eq_empty_or_nonempty with rfl | hs
    · obtain ⟨x, _⟩ := hF.nonempty_of_mem (univ_mem : (univ : Set X) ∈ F)
      exact ⟨x, by simp⟩
    by_cases fin : (Prod.fst '' s).Finite
    · refine attain s hs fin hr ?_
      intro t ht hts
      have ht' : (⋂ p ∈ t, B p) ∈ F := (biInter_mem ht).mpr fun p hp ↦ hmem p (hts hp)
      obtain ⟨x, hx⟩ := hF.nonempty_of_mem ht'
      exact ⟨x, mem_iInter₂.mp hx⟩
    have ho (i) (hi : i ∈ Prod.fst '' s) : O i ∈ F := by
      obtain ⟨p, hp, rfl⟩ := hi
      exact mem_of_superset (hmem p hp) (inside p)
    have hc : Cauchy F := by
      refine Metric.cauchy_iff.mpr ⟨hF, fun ε hε ↦ ?_⟩
      obtain ⟨i, hi, hdiam⟩ := small _ (fun i hi j hj ↦
        hF.nonempty_of_mem (inter_mem (ho i hi) (ho j hj))) fin ε hε
      exact ⟨O i, ho i hi, hdiam⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hc
    refine ⟨x, ?_⟩
    rintro ⟨i,r⟩ hp
    obtain ⟨⟨j,q⟩, hq, he, hlt⟩ := hr _ hp
    change j = i at he
    subst j
    exact mono i r q hlt (mem_closure_iff_nhds.mpr fun U hu ↦
      hF.nonempty_of_mem (inter_mem (hx hu) (hmem _ hq)))
  obtain ⟨x, hx⟩ := common
  refine ⟨x, fun p hp ↦ ?_⟩
  obtain ⟨q, hq, he, hlt⟩ := hr _ hp
  exact mem_iUnion₂.mpr ⟨q.2, hlt, by rw [← he]; exact hx q hq⟩

private def code {J : ℕ → Type} (l : ∀ n, J n → ℕ) (i : Σ n, J n) :=
  Nat.pair i.1 (l i.1 i.2)

private theorem combine {J : ℕ → Type} [TopologicalSpace X] (l : ∀ n, J n → ℕ)
    (O : ∀ n, J n → Set X)
    (loc : ∀ n m, LocallyFinite (fun i : {i // l n i = m} ↦ O n i.val)) :
    ∀ k, LocallyFinite (fun i : {i // code l i = k} ↦ O i.val.1 i.val.2) := by
  intro k
  obtain ⟨n, m, rfl⟩ : ∃ n m, Nat.pair n m = k := ⟨_, _, Nat.pair_unpair k⟩
  let g (i : {i // l n i = m}) : {i // code l i = Nat.pair n m} :=
    ⟨⟨n, i.val⟩, congrArg (Nat.pair n) i.property⟩
  refine LocallyFinite.of_comp_surjective (g := g) ?_ ?_
  · rintro ⟨⟨n', i⟩, he⟩
    obtain ⟨rfl, hi⟩ := Nat.pair_eq_pair.mp he
    exact ⟨⟨i, hi⟩, rfl⟩
  · exact loc n m

private theorem metric (X : Type) [MetricSpace X] [CompleteSpace X] :
    IsScottDomainRepresentable X := by
  classical
  let δ (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  choose J l K O hc ho hk cover disj loc diam fin using
    fun n ↦ layers X (δ n) (by unfold δ; positivity)
  let P (i : Σ n, J n) := K i.1 i.2
  let U (i : Σ n, J n) := O i.1 i.2
  have hd (i j : Σ n, J n) (he : code l i = code l j) (hne : i ≠ j) :
      Disjoint (U i) (U j) := by
    obtain ⟨n, i⟩ := i
    obtain ⟨m, j⟩ := j
    obtain ⟨rfl, h⟩ := Nat.pair_eq_pair.mp he
    exact disj _ i j h (fun hij ↦ hne (congrArg (Sigma.mk _) hij))
  obtain ⟨B, hb, mono, attain⟩ := interpolate (code l) P U (fun i ↦ hc _ i.2)
    (fun i ↦ ho _ i.2) (fun i ↦ hk _ i.2) hd (combine l O loc)
  refine of_interpolation P U ?_ ?_ B hb mono attain
  · intro x ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨i, hi⟩ := cover n x
    exact ⟨⟨n,i⟩, hi, fun y hy ↦ (diam n i y hy x (hk n i hi)).trans hn⟩
  intro t hp hinf ε hε
  have finite (n : ℕ) : {i : J n | (⟨n,i⟩ : Σ n, J n) ∈ t}.Finite :=
    fin n _ fun i hi j hj ↦ hp ⟨n,i⟩ hi ⟨n,j⟩ hj
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  have ex : ∃ i ∈ t, m ≤ i.1 := by
    by_contra! h
    apply hinf
    refine ((finite_Iio m).biUnion fun n _ ↦ (finite n).image (Sigma.mk n)).subset ?_
    rintro ⟨n,i⟩ hi
    exact mem_biUnion (h _ hi) (mem_image_of_mem _ hi)
  obtain ⟨⟨n,i⟩, hi, hn⟩ := ex
  have le : δ n ≤ δ m := by
    apply one_div_le_one_div_of_le (by positivity)
    exact add_le_add_left (Nat.cast_le.mpr hn) _
  exact ⟨⟨n,i⟩, hi, fun x hx y hy ↦ (diam n i x hx y hy).trans_le (le.trans hm.le)⟩

end CompleteMetricModel

/-- Martin, Mislove and Reed, Recent Progress in General Topology II, Chapter 14,
Section 3. Every completely metrizable space has a Scott domain model. -/
public theorem completely_metrizable :
    MartinMisloveReedCompleteMetricHasScottDomainModel := by
  intro X _ h
  let := upgradeIsCompletelyMetrizable X
  exact CompleteMetricModel.metric X

end TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts
