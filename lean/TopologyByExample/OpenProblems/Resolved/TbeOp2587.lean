/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Definability.ChoiceTables
import TopologyByExample.Forcing.Poset.Inclusion
import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Preservation.KappaCC
import TopologyByExample.Forcing.Preservation.PartialFunctions
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.Preservation.ShortSequences
import TopologyByExample.Forcing.Cardinals.Cardinality
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.LargeCardinals.Supercompact
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Logic.Assignments
import TopologyByExample.Forcing.CountablePower.Sentence
import TopologyByExample.OpenProblems.Resolved.UniversalMetric
import TopologyByExample.Theorems.KojmanShelah.Club
import TopologyByExample.Theorems.KojmanShelah.Base
import Mathlib.Topology.MetricSpace.PiNat
import TopologyByExample.Forcing.ProperTreeAxiom.Ground
import TopologyByExample.Forcing.ProperTreeAxiom.Transfer
import TopologyByExample.Forcing.ProperForcingAxiom.Ultrapower

/-!
# Universal ultrametric spaces at cardinals above the continuum

It is consistent, relative to a supercompact cardinal, that for some cardinal above the continuum
no ultrametric space of that weight contains isometric copies of all ultrametric spaces of that
cardinality.

The hypothesis is that a cardinal `K`, at least the continuum, has more than `K⁺⁺` countable
sequences. If the universal spaces exist, club guessing bounds the number of countable sequences in
`K` by `K⁺⁺`, so the hypothesis refutes the existence of the universal spaces.

A model of the hypothesis is found as follows. The elementary embedding given by a supercompact
cardinal `κ` provides unboundedly many `a < κ` with a system of `a`-complete ultrafilters on the
powers of `a`, indexed by the small sets of ordinals between `a` and `κ`. Take an increasing
sequence of such `a`, with supremum `μ`, and collapse the power set of `μ` to `μ⁺`. A forcing in
the style of Gitik and Magidor then adds one point below `μ` for each term of the sequence, and at
the same time more than `μ⁺⁺⁺⁺` functions which copy these points. It has the Prikry property, so
it adds no real numbers, and its antichains have size at most `μ⁺`. In the extension `K = μ⁺⁺` has
the required number of sequences.

The part on ultrametric spaces, in the namespace `Universal`, is adapted from an earlier attempt
at this problem written by Codex (OpenAI's AI model) working under the direction of Deklan
Webster. The recursion there which chooses the clubs adapts `Theorems.KojmanShelah.Club`, written
by Codex working under the direction of David R. MacIver. The derivation of the certificate
follows `OpenProblems.Resolved.TbeOp0766`, written by Codex working under the direction of Deklan
Webster.

## References

* M. Gitik and M. Magidor, *The singular cardinal hypothesis revisited*, in *Set Theory of the
  Continuum*, 1992
* M. Kojman and S. Shelah, *Nonexistence of universal orders in many cardinals*, J. Symbolic Logic
  57, 1992

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2587

open Forcing Forcing.TransitiveModel

private abbrev Z := ZFSet.{0}
private abbrev Om : Z := ZFSet.omega
section Poset

variable {V : Set Z} [TransitiveModel V]

private theorem isfun_def : Definable1 V IsFunction :=
  (Delta0Pred.isFunction trans nonempty 0).toDefinable

/-- The value of a sequence at a natural number. -/
private def nth (f : Z) (n : ℕ) : Z := apply f (zfNat n)

/-- Every member of the first set of functions extends a member of the second. -/
private def Fine (B A : Z) : Prop := ∀ ν ∈ B, ∃ ν' ∈ A, ν' ⊆ ν

private theorem Fine.refl (A : Z) : Fine A A := fun ν h ↦ ⟨ν, h, fun _ h ↦ h⟩

private theorem Fine.trans {A B C : Z} (h : Fine C B) (k : Fine B A) : Fine C A := by
  intro ν hν
  obtain ⟨ν', h', hs⟩ := h ν hν
  obtain ⟨ν'', h'', hs'⟩ := k ν' h'
  exact ⟨ν'', h'', fun _ hx ↦ hs (hs' hx)⟩

/-- A directed system of ultrafilters on sets of small functions. Each member of `W` is a large
set of functions with a common domain. -/
private structure Sys (V : Set Z) (a K W : Z) : Prop where
  func : ∀ A ∈ W, ∀ ν ∈ A, IsFunction ν ∧ (∀ x y, ZFSet.pair x y ∈ ν → x ∈ K ∧ y ∈ a) ∧
    HasInjectionIn V (dom ν) a
  dom : ∀ A ∈ W, ∀ ν ∈ A, ∀ ν' ∈ A, dom ν = dom ν'
  ne : ∅ ∉ W
  ultra : ∀ A ∈ W, ∀ B ∈ V, B ⊆ A → B ∈ W ∨ A \ B ∈ W
  meet : ∀ F ∈ V, F ⊆ W → (∃ δ ∈ a, HasInjectionIn V F δ) →
    ∃ B ∈ W, ∀ ν ∈ B, (∀ A ∈ F, ∃ ν' ∈ A, ν' ⊆ ν) ∧
      ∀ x ∈ Forcing.dom ν, ∃ A ∈ F, ∃ ν' ∈ A, x ∈ Forcing.dom ν'
  small : ∀ A ∈ W, HasInjectionIn V A a
  split : ∀ ξ ∈ K, ∀ η ∈ K, ξ ≠ η → ∃ A ∈ W, ∀ ν ∈ A, (∀ x ∈ Forcing.dom ν, x = ξ ∨ x = η) ∧
    ∃ c d, ZFSet.pair ξ c ∈ ν ∧ ZFSet.pair η d ∈ ν ∧ c ≠ d
  move : ∀ ξ ∈ K, ∀ c ∈ V, ∃ A ∈ W, ∀ ν ∈ A, (∀ x ∈ Forcing.dom ν, x = ξ) ∧
    ξ ∈ Forcing.dom ν ∧ ZFSet.pair ξ c ∉ ν

/-- An increasing sequence of systems on disjoint sets of coordinates. -/
private structure Levels (V : Set Z) (μ a k w : Z) : Prop where
  mu : μ ∈ V
  card : IsCardinalIn V μ
  om : Om ⊆ μ
  aV : a ∈ V
  kV : k ∈ V
  wV : w ∈ V
  kf : IsFunction k
  kd : dom k = Om
  wf : IsFunction w
  wd : dom w = Om
  sys : ∀ n, Sys V (nth a n) (nth k n) (nth w n)
  lt : ∀ n, nth a n ∈ μ
  ord : ∀ n, (nth a n).IsOrdinal
  big : ∀ n, Om ∈ nth a n
  inc : ∀ n, nth a n ∈ nth a (n + 1)
  disj : ∀ m n x, x ∈ nth k m → x ∈ nth k n → m = n

/-- A condition of length `l`: a partial function on the coordinates, and a large set of functions
at each level from `l` on, whose domain is not yet used. -/
private structure Cond (V : Set Z) (μ k w f S : Z) (l : ℕ) : Prop where
  fV : f ∈ V
  SV : S ∈ V
  fn : IsFunction f
  typ : ∀ x y, ZFSet.pair x y ∈ f → (∃ n, x ∈ nth k n) ∧ y ∈ μ
  sz : HasInjectionIn V (dom f) μ
  Sn : IsFunction S
  len : ∀ x, x ∈ dom S ↔ ∃ n, l ≤ n ∧ x = zfNat n
  mem : ∀ n, l ≤ n → nth S n ∈ nth w n
  free : ∀ n, l ≤ n → ∀ ν ∈ nth S n, ∀ x ∈ dom ν, x ∉ dom f

private structure Ext (g T : Z) (m : ℕ) (f S : Z) (l : ℕ) : Prop where
  le : l ≤ m
  sub : f ⊆ g
  fine : ∀ n, m ≤ n → Fine (nth T n) (nth S n)
  pick : ∀ n, l ≤ n → n < m → ∃ ν ∈ nth S n, ν ⊆ g

private def Rel (V : Set Z) (q p : Z) : Prop := ∃ g ∈ V, ∃ T ∈ V, ∃ f ∈ V, ∃ S ∈ V,
  q = ZFSet.pair g T ∧ p = ZFSet.pair f S ∧ dom T ⊆ dom S ∧ f ⊆ g ∧
  (∀ n ∈ dom T, ∀ ν ∈ apply T n, ∃ ν' ∈ apply S n, ν' ⊆ ν) ∧
  ∀ n ∈ dom S, n ∉ dom T → ∃ ν ∈ apply S n, ν ⊆ g

private theorem rel_def : Definable2 V (Rel V) := by
  unfold Rel
  zfdef

variable {μ a k w f S g T h U : Z} {l m n : ℕ}

omit [TransitiveModel V] in
private theorem Cond.nat (c : Cond V μ k w f S l) : zfNat n ∈ dom S ↔ l ≤ n := by
  rw [c.len]
  exact ⟨fun ⟨m, h, e⟩ ↦ zfNat_injective e ▸ h, fun h ↦ ⟨n, h, rfl⟩⟩

omit [TransitiveModel V] in
private theorem rel_iff (c : Cond V μ k w f S l) (d : Cond V μ k w g T m) :
    Rel V (ZFSet.pair g T) (ZFSet.pair f S) ↔ Ext g T m f S l := by
  constructor
  · rintro ⟨g', -, T', -, f', -, S', -, e, e', h1, h2, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    refine ⟨c.nat.mp (h1 (d.nat.mpr le_rfl)), h2, fun n hn ↦ h3 _ (d.nat.mpr hn),
      fun n hn hm ↦ h4 _ (c.nat.mpr hn) fun h ↦ (d.nat.mp h).not_gt hm⟩
  · intro h
    refine ⟨g, d.fV, T, d.SV, f, c.fV, S, c.SV, rfl, rfl, fun x hx ↦ ?_, h.sub, fun x hx ↦ ?_,
      fun x hx hn ↦ ?_⟩
    · obtain ⟨n, hn, rfl⟩ := (d.len x).mp hx
      exact c.nat.mpr (h.le.trans hn)
    · obtain ⟨n, hn, rfl⟩ := (d.len x).mp hx
      exact h.fine n hn
    · obtain ⟨n, hn', rfl⟩ := (c.len x).mp hx
      exact h.pick n hn' (not_le.mp fun h ↦ hn (d.nat.mpr h))

private theorem Ext.refl : Ext f S l f S l :=
  ⟨le_rfl, fun _ h ↦ h, fun _ _ ↦ .refl _, fun _ h h' ↦ (h.not_gt h').elim⟩

private theorem Ext.trans (x : Ext h U n g T m) (y : Ext g T m f S l) : Ext h U n f S l := by
  refine ⟨y.le.trans x.le, fun _ hz ↦ x.sub (y.sub hz),
    fun i hi ↦ (x.fine i hi).trans (y.fine i (x.le.trans hi)), fun i hl hi ↦ ?_⟩
  by_cases hm : i < m
  · obtain ⟨ν, hν, hs⟩ := y.pick i hl hm
    exact ⟨ν, hν, fun _ hz ↦ x.sub (hs hz)⟩
  obtain ⟨ν, hν, hs⟩ := x.pick i (not_lt.mp hm) hi
  obtain ⟨ν', hν', hs'⟩ := y.fine i (not_lt.mp hm) ν hν
  exact ⟨ν', hν', fun _ hz ↦ hs (hs' hz)⟩

private def condSet (V : Set Z) [TransitiveModel V] (μ k w : Z) : Z :=
  ZFSet.pairSep (fun f S ↦ ∃ l ∈ Om, IsFunction f ∧ (∀ x ∈ dom f, ∃ n ∈ Om, x ∈ apply k n) ∧
    (∀ y ∈ ran f, y ∈ μ) ∧ HasInjectionIn V (dom f) μ ∧ IsFunction S ∧
    (∀ x ∈ dom S, x ∈ Om ∧ x ∉ l) ∧ ∀ n ∈ Om, n ∉ l → n ∈ dom S ∧ apply S n ∈ apply w n ∧
      ∀ ν ∈ apply S n, ∀ x ∈ dom ν, x ∉ dom f)
    (powersetIn V (ZFSet.prod (ZFSet.sUnion (ran k)) μ))
    (powersetIn V (ZFSet.prod Om (ZFSet.sUnion (ran w))))

private theorem Levels.condSet_mem (L : Levels V μ a k w) : condSet V μ k w ∈ V := by
  have hμ := L.mu
  have hk := L.kV
  have hw := L.wV
  have ho : Om ∈ V := omega_mem
  have hi := definable_hasInjectionIn (V := V)
  refine pairSep_mem ?_ (powersetIn_mem (prod_mem (sUnion_mem (ran_mem hk)) hμ))
    (powersetIn_mem (prod_mem ho (sUnion_mem (ran_mem hw))))
  zfdef [hi, isfun_def]

private theorem Levels.mem_condSet (L : Levels V μ a k w) {p : Z} :
    p ∈ condSet V μ k w ↔ ∃ f S l, p = ZFSet.pair f S ∧ Cond V μ k w f S l := by
  have hμ := L.mu
  have hk := L.kV
  have hw := L.wV
  have ho : Om ∈ V := omega_mem
  have hA := prod_mem (sUnion_mem (ran_mem hk)) hμ
  have hB := prod_mem ho (sUnion_mem (ran_mem hw))
  unfold condSet
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨f, hf, S, hS, rfl, l, hl, h1, h2, h3, h4, h5, h6, h7⟩
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    have hl' (n : ℕ) : zfNat n ∉ zfNat.{0} l ↔ l ≤ n := by rw [zfNat_mem_iff, not_lt]
    refine ⟨f, S, l, rfl, ((mem_powersetIn hA).mp hf).1, ((mem_powersetIn hB).mp hS).1, h1,
      fun x y h ↦ ?_, h4, h5, fun x ↦ ⟨fun hx ↦ ?_, ?_⟩, fun n hn ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, hx⟩ := h2 x (mem_dom.mpr ⟨y, h⟩)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨⟨n, hx⟩, h3 y (mem_ran.mpr ⟨x, h⟩)⟩
    · obtain ⟨hx, hn⟩ := h6 x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      exact ⟨n, (hl' n).mp hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩
      exact (h7 _ (zfNat_mem_omega n) ((hl' n).mpr hn)).1
    · exact (h7 _ (zfNat_mem_omega n) ((hl' n).mpr hn)).2.1
    · exact (h7 _ (zfNat_mem_omega n) ((hl' n).mpr hn)).2.2
  · rintro ⟨f, S, l, rfl, c⟩
    have hl' (n : ℕ) : zfNat n ∉ zfNat.{0} l ↔ l ≤ n := by rw [zfNat_mem_iff, not_lt]
    refine ⟨f, (mem_powersetIn hA).mpr ⟨c.fV, fun z hz ↦ ?_⟩, S,
      (mem_powersetIn hB).mpr ⟨c.SV, fun z hz ↦ ?_⟩, rfl, zfNat l, zfNat_mem_omega l, c.fn,
      fun x hx ↦ ?_, fun y hy ↦ ?_, c.sz, c.Sn, fun x hx ↦ ?_, fun x hx hn ↦ ?_⟩
    · obtain ⟨x, y, rfl⟩ := c.fn.1 z hz
      obtain ⟨⟨n, hx⟩, hy⟩ := c.typ x y hz
      refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨nth k n, ?_, hx⟩, hy⟩
      exact mem_ran.mpr ⟨_, pair_apply_mem L.kf (L.kd ▸ zfNat_mem_omega n)⟩
    · obtain ⟨x, y, rfl⟩ := c.Sn.1 z hz
      obtain ⟨n, hn, rfl⟩ := (c.len x).mp (mem_dom.mpr ⟨y, hz⟩)
      refine ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, ZFSet.mem_sUnion.mpr ⟨nth w n, ?_, ?_⟩⟩
      · exact mem_ran.mpr ⟨_, pair_apply_mem L.wf (L.wd ▸ zfNat_mem_omega n)⟩
      · rw [← apply_eq_of_mem c.Sn hz]
        exact c.mem n hn
    · obtain ⟨y, hy⟩ := mem_dom.mp hx
      obtain ⟨⟨n, hx⟩, -⟩ := c.typ x y hy
      exact ⟨_, zfNat_mem_omega n, hx⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact (c.typ x y hx).2
    · obtain ⟨n, hn, rfl⟩ := (c.len x).mp hx
      exact ⟨zfNat_mem_omega n, (hl' n).mpr hn⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      have hn := (hl' n).mp hn
      exact ⟨c.nat.mpr hn, c.mem n hn, c.free n hn⟩

private theorem image {A : Z} (hA : A ∈ V) {F : Z → Z} (hF : ∀ x ∈ A, F x ∈ V)
    (hd : Definable2 V fun x y ↦ y = F x) :
    ∃ B ∈ V, (∀ y, y ∈ B ↔ ∃ x ∈ A, y = F x) ∧ HasInjectionIn V B A := by
  obtain ⟨e, he, hef, hed, hea⟩ := mkFuncIn_mem hA hF hd
  refine ⟨ran e, ran_mem he, fun y ↦ ?_, hed ▸ hasInjectionIn_ran_dom he hef⟩
  rw [mem_ran_iff hef, hed]
  exact exists_congr fun x ↦ and_congr_right fun hx ↦ by rw [hea x hx]

omit [TransitiveModel V] in
private theorem Sys.nonempty {b K W A : Z} (s : Sys V b K W) (h : A ∈ W) : ∃ ν, ν ∈ A := by
  by_contra hn
  have : A = ∅ := (ZFSet.eq_empty A).mpr fun ν hν ↦ hn ⟨ν, hν⟩
  exact s.ne (this ▸ h)

private theorem eq_empty_of_dom {ν : Z} (h : IsFunction ν) (hd : ∀ x, x ∉ dom ν) : ν = ∅ := by
  rw [ZFSet.eq_empty]
  intro z hz
  obtain ⟨x, y, rfl⟩ := h.1 z hz
  exact hd x (mem_dom.mpr ⟨y, hz⟩)

private theorem Sys.top {b K W : Z} (s : Sys V b K W) (hb : Om ∈ b) : {∅} ∈ W := by
  obtain ⟨B, hB, h⟩ := s.meet ∅ (empty_mem V) (ZFSet.empty_subset _)
    ⟨Om, hb, hasInjectionIn_of_subset (empty_mem V) (ZFSet.empty_subset _)⟩
  have h0 : ∀ ν ∈ B, ν = ∅ := fun ν hν ↦ eq_empty_of_dom (s.func B hB ν hν).1 fun x hx ↦ by
    obtain ⟨A, hA, -⟩ := (h ν hν).2 x hx
    exact ZFSet.notMem_empty A hA
  obtain ⟨ν, hν⟩ := s.nonempty hB
  have : B = {∅} := by
    ext ν'
    rw [ZFSet.mem_singleton]
    exact ⟨h0 ν', fun e ↦ e ▸ h0 ν hν ▸ hν⟩
  exact this ▸ hB

private theorem natSet_mem (l : ℕ) : ∃ D ∈ V, ∀ x : Z, x ∈ D ↔ ∃ n, l ≤ n ∧ x = zfNat n := by
  refine ⟨Om \ zfNat l, sdiff_mem omega_mem (trans omega_mem (zfNat_mem_omega l)), fun x ↦ ?_⟩
  rw [ZFSet.mem_sdiff]
  constructor
  · rintro ⟨hx, hn⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨n, not_lt.mp fun h ↦ hn (zfNat_mem_iff.mpr h), rfl⟩
  · rintro ⟨n, hn, rfl⟩
    exact ⟨zfNat_mem_omega n, fun h ↦ hn.not_gt (zfNat_mem_iff.mp h)⟩

/-- A sequence of sets from the level `l` on with given definable values. -/
private theorem seq {F : Z → Z} (l : ℕ) (hF : ∀ n : ℕ, F (zfNat n) ∈ V)
    (hd : Definable2 V fun x y ↦ y = F x) :
    ∃ T ∈ V, IsFunction T ∧ (∀ x, x ∈ dom T ↔ ∃ n, l ≤ n ∧ x = zfNat n) ∧
      ∀ n, l ≤ n → nth T n = F (zfNat n) := by
  obtain ⟨D, hD, hm⟩ := natSet_mem (V := V) l
  obtain ⟨T, hT, hf, hd', ha⟩ := mkFuncIn_mem hD
    (fun x hx ↦ by obtain ⟨n, -, rfl⟩ := (hm x).mp hx; exact hF n) hd
  exact ⟨T, hT, hf, fun x ↦ by rw [hd', hm], fun n hn ↦ ha _ ((hm _).mpr ⟨n, hn, rfl⟩)⟩

private theorem Levels.exists_top (L : Levels V μ a k w) (l : ℕ) : ∃ S, Cond V μ k w ∅ S l ∧
    ∀ n, l ≤ n → nth S n = {∅} := by
  have h1 : ({∅} : Z) ∈ V := singleton_mem (empty_mem V)
  obtain ⟨T, hT, hf, hd, ha⟩ := seq (V := V) (F := fun _ ↦ {∅}) l (fun _ ↦ h1) (by zfdef)
  have h0 (n) (hn : l ≤ n) (ν) (h : ν ∈ nth T n) (x) : x ∉ dom ν := by
    rw [ha n hn, ZFSet.mem_singleton] at h
    rw [h, dom_empty]
    exact ZFSet.notMem_empty x
  exact ⟨T, ⟨(empty_mem V), hT, isFunction_empty, fun x y h ↦ (ZFSet.notMem_empty _ h).elim,
    hasInjectionIn_of_subset (dom_mem (empty_mem V))
      (by rw [dom_empty]; exact ZFSet.empty_subset _),
    hf, hd, fun n hn ↦ ha n hn ▸ (L.sys n).top (L.big n),
    fun n hn ν hν x hx ↦ (h0 n hn ν hν x hx).elim⟩, ha⟩

/-- The forcing poset. -/
private def Levels.pos (L : Levels V μ a k w) : ForcingPoset V :=
  ForcingPoset.ofRelation (R := Rel V) (o := ZFSet.pair ∅ (L.exists_top 0).choose) L.condSet_mem
    (L.mem_condSet.mpr ⟨_, _, _, rfl, (L.exists_top 0).choose_spec.1⟩) rel_def
    (fun p hp ↦ by
      obtain ⟨f, S, l, rfl, c⟩ := L.mem_condSet.mp hp
      exact (rel_iff c c).mpr .refl)
    (fun p q r hp hq hr h h' ↦ by
      obtain ⟨f, S, l, rfl, c⟩ := L.mem_condSet.mp hp
      obtain ⟨g, T, m, rfl, d⟩ := L.mem_condSet.mp hq
      obtain ⟨h, U, n, rfl, e⟩ := L.mem_condSet.mp hr
      exact (rel_iff e c).mpr (((rel_iff d c).mp ‹_›).trans ((rel_iff e d).mp ‹_›)))
    (fun p hp ↦ by
      obtain ⟨f, S, l, rfl, c⟩ := L.mem_condSet.mp hp
      obtain ⟨d, hd'⟩ := (L.exists_top 0).choose_spec
      have hd := fun n ↦ hd' n n.zero_le
      refine (rel_iff d c).mpr ⟨l.zero_le, ZFSet.empty_subset _, fun n _ ν _ ↦ ⟨∅, ?_,
        ZFSet.empty_subset _⟩, fun n _ _ ↦ ⟨∅, ?_, ZFSet.empty_subset _⟩⟩ <;>
      exact (hd n).symm ▸ ZFSet.mem_singleton.mpr rfl)

private theorem Levels.mem_pos (L : Levels V μ a k w) {p : Z} :
    p ∈ L.pos.P ↔ ∃ f S l, p = ZFSet.pair f S ∧ Cond V μ k w f S l := L.mem_condSet

private theorem Cond.mem_pos (L : Levels V μ a k w) (c : Cond V μ k w f S l) :
    ZFSet.pair f S ∈ L.pos.P := L.mem_pos.mpr ⟨f, S, l, rfl, c⟩

private theorem Levels.le_iff (L : Levels V μ a k w) (c : Cond V μ k w f S l)
    (d : Cond V μ k w g T m) :
    L.pos.Le (ZFSet.pair g T) (ZFSet.pair f S) ↔ Ext g T m f S l := by
  refine Iff.trans ForcingPoset.mem_relation ?_
  rw [rel_iff c d]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨d.mem_pos L, c.mem_pos L, h⟩⟩

omit [TransitiveModel V] in
private theorem Cond.len_eq (c : Cond V μ k w f S l) (d : Cond V μ k w f S m) : l = m :=
  le_antisymm (c.nat.mp (d.nat.mpr le_rfl)) (d.nat.mp (c.nat.mpr le_rfl))

private theorem Levels.mem_model (L : Levels V μ a k w) {A : Z} (h : A ∈ nth w n) : A ∈ V :=
  trans (apply_mem L.wV (zfNat_mem n)) h

omit [TransitiveModel V] in
private theorem Levels.sub_mu (L : Levels V μ a k w) {x : Z} (h : x ∈ nth a n) : x ∈ μ :=
  L.card.1.isTransitive.mem_trans h (L.lt n)

private theorem isFunction_union {ν : Z} (hf : IsFunction f) (hn : IsFunction ν)
    (h : ∀ x ∈ dom ν, x ∉ dom f) : IsFunction (f ∪ ν) := by
  refine ⟨fun z hz ↦ ?_, fun x y y' hy hy' ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hz with hz | hz
    exacts [hf.1 z hz, hn.1 z hz]
  · rcases ZFSet.mem_union.mp hy with hy | hy <;> rcases ZFSet.mem_union.mp hy' with hy' | hy'
    · exact hf.2 _ _ _ hy hy'
    · exact (h x (mem_dom.mpr ⟨_, hy'⟩) (mem_dom.mpr ⟨_, hy⟩)).elim
    · exact (h x (mem_dom.mpr ⟨_, hy⟩) (mem_dom.mpr ⟨_, hy'⟩)).elim
    · exact hn.2 _ _ _ hy hy'

private theorem mem_dom_union {ν x : Z} : x ∈ dom (f ∪ ν) ↔ x ∈ dom f ∨ x ∈ dom ν := by
  simp only [mem_dom, ZFSet.mem_union, exists_or]

/-- The tail of a sequence. -/
private def tl (S : Z) (l : ℕ) : Z := restrict S (Om \ zfNat l)

omit [TransitiveModel V] in
private theorem Cond.tl_len (c : Cond V μ k w f S l) (h : l ≤ m) (x : Z) :
    x ∈ dom (tl S m) ↔ ∃ n, m ≤ n ∧ x = zfNat n := by
  rw [tl, dom_restrict, ZFSet.mem_inter, ZFSet.mem_sdiff]
  constructor
  · rintro ⟨-, hx, hn⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨n, not_lt.mp fun h ↦ hn (zfNat_mem_iff.mpr h), rfl⟩
  · rintro ⟨n, hn, rfl⟩
    exact ⟨c.nat.mpr (h.trans hn), zfNat_mem_omega n, fun h ↦ hn.not_gt (zfNat_mem_iff.mp h)⟩

omit [TransitiveModel V] in
private theorem Cond.tl_nth (c : Cond V μ k w f S l) (h : l ≤ m) (hn : m ≤ n) :
    nth (tl S m) n = nth S n :=
  apply_restrict c.Sn (c.nat.mpr (h.trans hn)) (ZFSet.mem_sdiff.mpr ⟨zfNat_mem_omega n,
    fun h ↦ hn.not_gt (zfNat_mem_iff.mp h)⟩)

private theorem Levels.node (L : Levels V μ a k w) {A ν : Z} (hA : A ∈ nth w n) (hν : ν ∈ A) :
    ν ∈ V ∧ IsFunction ν ∧ (∀ x y, ZFSet.pair x y ∈ ν → x ∈ nth k n ∧ y ∈ μ) ∧
      HasInjectionIn V (dom ν) μ := by
  have hV := trans (L.mem_model hA) hν
  obtain ⟨h1, h2, h3⟩ := (L.sys n).func A hA ν hν
  have h4 : nth a n ⊆ μ := fun x hx ↦ L.sub_mu hx
  have ha : nth a n ∈ V := trans L.mu (L.lt n)
  exact ⟨hV, h1, fun x y h ↦ ⟨(h2 x y h).1, h4 (h2 x y h).2⟩,
    hasInjectionIn_trans (dom_mem hV) ha L.mu h3 (hasInjectionIn_of_subset ha h4)⟩

/-- Extending a condition by one function at its first level. -/
private theorem Cond.add (L : Levels V μ a k w) (c : Cond V μ k w f S l) {ν : Z}
    (hν : ν ∈ nth S l) : Cond V μ k w (f ∪ ν) (tl S (l + 1)) (l + 1) := by
  obtain ⟨hV, hf, ht, hz⟩ := L.node (c.mem l le_rfl) hν
  have hl := l.le_succ
  refine ⟨union_mem c.fV hV, restrict_mem c.SV (sdiff_mem omega_mem (zfNat_mem _)),
    isFunction_union c.fn hf (c.free l le_rfl ν hν), fun x y h ↦ ?_, ?_, isFunction_restrict c.Sn,
    c.tl_len hl, fun n hn ↦ ?_, fun n hn ν' hν' x hx ↦ ?_⟩
  · rcases ZFSet.mem_union.mp h with h | h
    · exact c.typ x y h
    · exact ⟨⟨l, (ht x y h).1⟩, (ht x y h).2⟩
  · have : dom (f ∪ ν) = dom f ∪ dom ν := by ext x; rw [mem_dom_union, ZFSet.mem_union]
    rw [this]
    exact hasInjectionIn_union_of_card L.mu L.card L.om (dom_mem c.fV) (dom_mem hV) c.sz hz
  · rw [c.tl_nth hl hn]
    exact c.mem n (hl.trans hn)
  · rw [c.tl_nth hl hn] at hν'
    rw [mem_dom_union]
    rintro (h | h)
    · exact c.free n (hl.trans hn) ν' hν' x hx h
    obtain ⟨y, hy⟩ := mem_dom.mp h
    obtain ⟨y', hy'⟩ := mem_dom.mp hx
    have := L.disj l n x (ht x y hy).1
      ((L.node (c.mem n (hl.trans hn)) hν').2.2.1 x y' hy').1
    omega

omit [TransitiveModel V] in
private theorem Cond.add_ext (c : Cond V μ k w f S l) {ν : Z} (hν : ν ∈ nth S l) :
    Ext (f ∪ ν) (tl S (l + 1)) (l + 1) f S l := by
  refine ⟨l.le_succ, fun x hx ↦ ZFSet.mem_union.mpr (.inl hx), fun n hn ↦ ?_, fun n h h' ↦ ?_⟩
  · rw [c.tl_nth l.le_succ hn]
    exact .refl _
  · obtain rfl : n = l := by omega
    exact ⟨ν, hν, fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩

omit [TransitiveModel V] in
private theorem Cond.of_longer (c : Cond V μ k w f S l) (h : Ext g T m f S l) (hl : l < m) :
    ∃ ν ∈ nth S l, ν ⊆ g ∧ Ext g T m (f ∪ ν) (tl S (l + 1)) (l + 1) := by
  obtain ⟨ν, hν, hs⟩ := h.pick l le_rfl hl
  refine ⟨ν, hν, hs, hl, fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h' ↦ h.sub h')
    (fun h' ↦ hs h'), fun n hn ↦ ?_, fun n hn hm ↦ ?_⟩
  · rw [c.tl_nth l.le_succ (Nat.succ_le_of_lt (hl.trans_le hn))]
    exact h.fine n hn
  · rw [c.tl_nth l.le_succ hn]
    exact h.pick n (l.le_succ.trans hn) hm

/-- The sequence `S` with one more value. -/
private theorem Cond.cons (c : Cond V μ k w g T (l + 1)) {A : Z} (hA : A ∈ nth w l)
    (hAV : A ∈ V) (hf : f ∈ V) (hfg : f ⊆ g) (hfr : ∀ ν ∈ A, ∀ x ∈ dom ν, x ∉ dom f) :
    ∃ U, Cond V μ k w f U l ∧ nth U l = A ∧ ∀ n, l < n → nth U n = nth T n := by
  have hx : zfNat l ∉ dom T := fun h ↦ by have := c.nat.mp h; omega
  have hn := isFunction_insert_pair (b := A) c.Sn hx
  have hl : nth (insert (ZFSet.pair (zfNat l) A) T) l = A :=
    apply_eq_of_mem hn (ZFSet.mem_insert _ _)
  have hr (n) (h : l < n) : nth (insert (ZFSet.pair (zfNat l) A) T) n = nth T n :=
    apply_eq_of_mem hn (ZFSet.mem_insert_of_mem _ (pair_apply_mem c.Sn (c.nat.mpr h)))
  have hd : dom f ⊆ dom g := fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨y, hfg hy⟩
  refine ⟨insert (ZFSet.pair (zfNat l) A) T, ⟨hf,
    insert_mem (pair_mem (zfNat_mem l) hAV) c.SV,
    ⟨fun z hz ↦ c.fn.1 z (hfg hz), fun x y y' h h' ↦ c.fn.2 x y y' (hfg h) (hfg h')⟩,
    fun x y h ↦ c.typ x y (hfg h), ?_, hn, fun x ↦ ?_, fun n hn ↦ ?_, fun n hn ↦ ?_⟩, hl, hr⟩
  · obtain ⟨e, he, hi⟩ := c.sz
    exact ⟨restrict e (dom f), restrict_mem he (dom_mem hf), isInjection_of_apply_inj
      (isFunc_restrict_of_subset hi.1 hd) fun x hx x' hx' h ↦ by
        have hx1 := (dom_eq_of_isFunc hi.1).symm ▸ hd hx
        have hx2 := (dom_eq_of_isFunc hi.1).symm ▸ hd hx'
        rw [apply_restrict (isFunction_of_isFunc hi.1) hx1 hx,
          apply_restrict (isFunction_of_isFunc hi.1) hx2 hx'] at h
        exact hi.apply_inj (hd hx) (hd hx') h⟩
  · rw [dom_insert_pair, ZFSet.mem_insert_iff, c.len]
    constructor
    · rintro (rfl | ⟨n, hn, rfl⟩)
      exacts [⟨l, le_rfl, rfl⟩, ⟨n, by omega, rfl⟩]
    · rintro ⟨n, hn, rfl⟩
      rcases hn.eq_or_lt with rfl | h
      exacts [.inl rfl, .inr ⟨n, h, rfl⟩]
  · rcases hn.eq_or_lt with rfl | h
    · rw [hl]
      exact hA
    · exact hr n h ▸ c.mem n h
  · rcases hn.eq_or_lt with rfl | h
    · rw [hl]
      exact hfr
    · rw [hr n h]
      exact fun ν hν x hx hx' ↦ c.free n h ν hν x hx (hd hx')

/-- A direct extension of an extended condition comes from a direct extension of the original
condition with the same first set. -/
private theorem Cond.pull (L : Levels V μ a k w) (c : Cond V μ k w f S l) {ν : Z}
    (hν : ν ∈ nth S l) (d : Cond V μ k w g T (l + 1))
    (h : Ext g T (l + 1) (f ∪ ν) (tl S (l + 1)) (l + 1)) :
    ∃ g' U, Cond V μ k w g' U l ∧ Ext g' U l f S l ∧ nth U l = nth S l ∧ g' ∪ ν = g ∧
      tl U (l + 1) = T := by
  obtain ⟨hV, hf, ht, hz⟩ := L.node (c.mem l le_rfl) hν
  have hsg : ν ⊆ g := fun x hx ↦ h.sub (ZFSet.mem_union.mpr (.inr hx))
  have hfr : ∀ ν' ∈ nth S l, ∀ x ∈ dom ν', x ∉ dom (g \ ν) := by
    intro ν' hν' x hx hx'
    rw [(L.sys l).dom _ (c.mem l le_rfl) ν' hν' ν hν] at hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    obtain ⟨y', hy'⟩ := mem_dom.mp hx'
    obtain ⟨h1, h2⟩ := ZFSet.mem_sdiff.mp hy'
    exact h2 (d.fn.2 x y y' (hsg hy) h1 ▸ hy)
  obtain ⟨U, hU, h1, h2⟩ := d.cons (c.mem l le_rfl) (L.mem_model (c.mem l le_rfl))
    (sdiff_mem d.fV hV) (fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1) hfr
  refine ⟨g \ ν, U, hU, ⟨le_rfl, fun x hx ↦ ?_, fun n hn ↦ ?_, fun n hn hm ↦ (hn.not_gt hm).elim⟩,
    h1, ?_, ?_⟩
  · refine ZFSet.mem_sdiff.mpr ⟨h.sub (ZFSet.mem_union.mpr (.inl hx)), fun hx' ↦ ?_⟩
    obtain ⟨y, z, rfl⟩ := hf.1 x hx'
    exact c.free l le_rfl ν hν y (mem_dom.mpr ⟨z, hx'⟩) (mem_dom.mpr ⟨z, hx⟩)
  · rcases hn.eq_or_lt with rfl | hn
    · rw [h1]
      exact .refl _
    · rw [h2 n hn, ← c.tl_nth l.le_succ hn]
      exact h.fine n hn
  · ext x
    rw [ZFSet.mem_union, ZFSet.mem_sdiff]
    exact ⟨fun h ↦ h.elim (·.1) (fun h ↦ hsg h), fun h ↦ or_iff_not_imp_right.mpr fun h' ↦ ⟨h, h'⟩⟩
  · have e1 : dom (tl U (l + 1)) = dom T := by
      ext x
      rw [hU.tl_len l.le_succ, d.len]
    have f1 : IsFunction (tl U (l + 1)) := isFunction_restrict hU.Sn
    have key : ∀ x ∈ dom T, apply (tl U (l + 1)) x = apply T x := by
      intro x hx
      obtain ⟨n, hn, rfl⟩ := (d.len x).mp hx
      exact (hU.tl_nth l.le_succ hn).trans (h2 n hn)
    exact isFunc_ext (e1 ▸ f1.isFunc_dom_ran) d.Sn.isFunc_dom_ran key

/-- Shrinking the first set of a condition. -/
private theorem Cond.shrink (L : Levels V μ a k w) (c : Cond V μ k w f S l) {A : Z}
    (hA : A ∈ nth w l) (hs : A ⊆ nth S l) :
    ∃ U, Cond V μ k w f U l ∧ Ext f U l f S l ∧ nth U l = A ∧ tl U (l + 1) = tl S (l + 1) := by
  obtain ⟨ν, hν⟩ := (L.sys l).nonempty (c.mem l le_rfl)
  obtain ⟨U, hU, h1, h2⟩ := (c.add L hν).cons hA (L.mem_model hA) c.fV
    (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) fun ν hν ↦ c.free l le_rfl ν (hs hν)
  have h3 (n) (hn : l < n) : nth U n = nth S n := (h2 n hn).trans (c.tl_nth l.le_succ hn)
  refine ⟨U, hU, ⟨le_rfl, fun _ h ↦ h, fun n hn ↦ ?_, fun n hn hm ↦ (hn.not_gt hm).elim⟩, h1, ?_⟩
  · rcases hn.eq_or_lt with rfl | hn
    · rw [h1]
      exact fun ν hν ↦ ⟨ν, hs hν, fun _ h ↦ h⟩
    · rw [h3 n hn]
      exact .refl _
  · have e1 : dom (tl U (l + 1)) = dom (tl S (l + 1)) := by
      ext x
      rw [hU.tl_len l.le_succ, c.tl_len l.le_succ]
    have f1 : IsFunction (tl U (l + 1)) := isFunction_restrict hU.Sn
    have f2 : IsFunction (tl S (l + 1)) := isFunction_restrict c.Sn
    refine isFunc_ext (e1 ▸ f1.isFunc_dom_ran) f2.isFunc_dom_ran fun x hx ↦ ?_
    obtain ⟨n, hn, rfl⟩ := (c.tl_len l.le_succ x).mp hx
    exact (hU.tl_nth l.le_succ hn).trans ((h3 n hn).trans (c.tl_nth l.le_succ hn).symm)

/-- A chain of conditions of the same length, indexed below the measurability at the level `m`,
has a lower bound of that length which keeps the sets below `m`. -/
private theorem Levels.bound (L : Levels V μ a k w) {C δ : Z} (hC : C ∈ V) (hne : ∃ p, p ∈ C)
    (hδ : δ ∈ nth a m) (hi : HasInjectionIn V C δ)
    (hc : ∀ p ∈ C, ∃ g T, p = ZFSet.pair g T ∧ Cond V μ k w g T l ∧
      ∀ n, l ≤ n → n < m → nth T n = nth S n) (hS : S ∈ V)
    (hch : ∀ g T g' T', ZFSet.pair g T ∈ C → ZFSet.pair g' T' ∈ C →
      Ext g T l g' T' l ∨ Ext g' T' l g T l) :
    ∃ g T, Cond V μ k w g T l ∧ (∀ n, l ≤ n → n < m → nth T n = nth S n) ∧
      ∀ g' T', ZFSet.pair g' T' ∈ C → Ext g T l g' T' l := by
  have hc' : ∀ g T, ZFSet.pair g T ∈ C → Cond V μ k w g T l ∧
      ∀ n, l ≤ n → n < m → nth T n = nth S n := by
    intro g T h
    obtain ⟨g', T', e, h1, h2⟩ := hc _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨h1, h2⟩
  have hδV : δ ∈ V := trans (trans L.mu (L.lt m)) hδ
  have haa : ∀ n, m ≤ n → δ ∈ nth a n := by
    intro n hn
    induction hn with
    | refl => exact hδ
    | step _ ih => exact (L.ord _).isTransitive.mem_trans ih (L.inc _)
  have hrC := ran_mem (M := V) hC
  have hdC := dom_mem (M := V) hC
  obtain ⟨D, hD, hDm⟩ := natSet_mem (V := V) l
  let Rq (n B : Z) : Prop := (n ∈ zfNat.{0} m → B = apply S n) ∧ (n ∉ zfNat.{0} m → B ∈ apply w n ∧
    ∀ ν ∈ B, (∀ T ∈ ran C, ∃ ν' ∈ apply T n, ν' ⊆ ν) ∧
      ∀ x ∈ dom ν, ∃ T ∈ ran C, ∃ ν' ∈ apply T n, x ∈ dom ν')
  have hw := L.wV
  have hmV : zfNat.{0} m ∈ V := zfNat_mem m
  have hRd : Definable2 V Rq := by
    unfold Rq
    zfdef
  have hdef (n) (hn : n ∈ V) : Definable2 V fun x y : Z ↦ y = apply x n := by zfdef
  have hex : ∀ n ∈ D, ∃ B ∈ V, Rq n B := by
    intro x hx
    obtain ⟨n, hn, rfl⟩ := (hDm x).mp hx
    by_cases h : n < m
    · exact ⟨_, apply_mem hS (zfNat_mem n), fun _ ↦ rfl, fun h' ↦ (h' (zfNat_mem_iff.mpr h)).elim⟩
    have hmn := not_lt.mp h
    obtain ⟨F, hF, hFm, hFi⟩ := image hrC (F := fun T ↦ apply T (zfNat n))
      (fun T hT ↦ apply_mem (trans hrC hT) (zfNat_mem n)) (hdef _ (zfNat_mem n))
    obtain ⟨B, hB, h1⟩ := (L.sys n).meet F hF (fun A hA ↦ by
      obtain ⟨T, hT, rfl⟩ := (hFm A).mp hA
      obtain ⟨g, hg⟩ := mem_ran.mp hT
      exact (hc' g T hg).1.mem n hn) ⟨δ, haa n hmn, hasInjectionIn_trans hF hrC hδV hFi
        (hasInjectionIn_trans hrC hC hδV (hasInjectionIn_range hC) hi)⟩
    refine ⟨B, L.mem_model hB, fun h' ↦ (h (zfNat_mem_iff.mp h')).elim, fun _ ↦ ⟨hB, fun ν hν ↦
      ⟨fun T hT ↦ (h1 ν hν).1 _ ((hFm _).mpr ⟨T, hT, rfl⟩), fun x hx ↦ ?_⟩⟩⟩
    obtain ⟨A, hA, ν', hν', h2⟩ := (h1 ν hν).2 x hx
    obtain ⟨T, hT, rfl⟩ := (hFm A).mp hA
    exact ⟨T, hT, ν', hν', h2⟩
  obtain ⟨T, hT, Y, -, hTf, hTR⟩ := exists_selector_in_model hD hRd hex
  have hlow (n) (hn : l ≤ n) (h : n < m) : nth T n = nth S n :=
    (hTR _ ((hDm _).mpr ⟨n, hn, rfl⟩)).1 (zfNat_mem_iff.mpr h)
  have hup (n) (hn : l ≤ n) (h : m ≤ n) := (hTR _ ((hDm _).mpr ⟨n, hn, rfl⟩)).2
    (fun h' ↦ h.not_gt (zfNat_mem_iff.mp h'))
  have hgm (g T) (h : ZFSet.pair g T ∈ C) : g ⊆ ZFSet.sUnion (dom C) := fun x hx ↦
    ZFSet.mem_sUnion.mpr ⟨g, mem_dom.mpr ⟨T, h⟩, hx⟩
  have hgx {x : Z} (h : x ∈ dom (ZFSet.sUnion (dom C))) :
      ∃ g T, ZFSet.pair g T ∈ C ∧ x ∈ dom g := by
    obtain ⟨y, hy⟩ := mem_dom.mp h
    obtain ⟨g, hg, hy⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨T, hT⟩ := mem_dom.mp hg
    exact ⟨g, T, hT, mem_dom.mpr ⟨y, hy⟩⟩
  have hδμ : δ ⊆ μ := fun x hx ↦
    L.sub_mu ((L.ord m).isTransitive.mem_trans hx hδ)
  refine ⟨ZFSet.sUnion (dom C), T, ⟨sUnion_mem hdC, hT, isFunction_sUnion (fun g hg ↦ ?_)
    (fun g hg g' hg' ↦ ?_), fun x y h ↦ ?_, ?_, isFunction_of_isFunc hTf, fun x ↦ ?_,
    fun n hn ↦ ?_, fun n hn ν hν x hx hx' ↦ ?_⟩, hlow, fun g' T' h ↦ ⟨le_rfl, hgm g' T' h,
    fun n hn ↦ ?_, fun n hn hn' ↦ (hn.not_gt hn').elim⟩⟩
  · obtain ⟨T, hT⟩ := mem_dom.mp hg
    exact (hc' g T hT).1.fn
  · obtain ⟨T, hT⟩ := mem_dom.mp hg
    obtain ⟨T', hT'⟩ := mem_dom.mp hg'
    exact (hch g T g' T' hT hT').symm.imp (·.sub) (·.sub)
  · obtain ⟨g, hg, h⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨T, hT⟩ := mem_dom.mp hg
    exact (hc' g T hT).1.typ x y h
  · refine hasInjectionIn_dom_sUnion L.mu L.card L.om hdC ?_ fun g hg ↦ ?_
    · exact hasInjectionIn_trans hdC hC L.mu (hasInjectionIn_domain hC)
        (hasInjectionIn_trans hC hδV L.mu hi (hasInjectionIn_of_subset hδV hδμ))
    · obtain ⟨T, hT⟩ := mem_dom.mp hg
      exact (hc' g T hT).1.sz
  · rw [dom_eq_of_isFunc hTf, hDm]
  · by_cases h : n < m
    · obtain ⟨p, hp⟩ := hne
      obtain ⟨g, T', rfl, h1, h2⟩ := hc p hp
      rw [hlow n hn h, ← h2 n hn h]
      exact h1.mem n hn
    · exact (hup n hn (not_lt.mp h)).1
  · obtain ⟨g, T', hp, hxg⟩ := hgx hx'
    obtain ⟨h1, h2⟩ := hc' g T' hp
    by_cases h : n < m
    · rw [hlow n hn h, ← h2 n hn h] at hν
      exact h1.free n hn ν hν x hx hxg
    obtain ⟨h3, h4⟩ := (hup n hn (not_lt.mp h)).2 ν hν
    obtain ⟨T1, hT1, ν1, hν1, hx1⟩ := h4 x hx
    obtain ⟨g1, hg1⟩ := mem_ran.mp hT1
    have d1 := (hc' g1 T1 hg1).1
    rcases hch g T' g1 T1 hp hg1 with e | e
    · obtain ⟨ν2, hν2, -⟩ := h3 T' (mem_ran.mpr ⟨g, hp⟩)
      obtain ⟨ν3, hν3, h5⟩ := e.fine n hn ν2 hν2
      rw [(L.sys n).dom _ (d1.mem n hn) ν1 hν1 ν3 hν3] at hx1
      obtain ⟨y, hy⟩ := mem_dom.mp hx1
      exact h1.free n hn ν2 hν2 x (mem_dom.mpr ⟨y, h5 hy⟩) hxg
    · obtain ⟨y, hy⟩ := mem_dom.mp hxg
      exact d1.free n hn ν1 hν1 x hx1 (mem_dom.mpr ⟨y, e.sub hy⟩)
  · by_cases h' : n < m
    · rw [hlow n hn h', ← (hc' g' T' h).2 n hn h']
      exact .refl _
    · exact fun ν hν ↦ ((hup n hn (not_lt.mp h')).2 ν hν).1 T' (mem_ran.mpr ⟨g', h⟩)

private def InCone (V : Set Z) [TransitiveModel V] (P : ForcingPoset V) (f S : Z) (m : ℕ) (q : Z) :
    Prop := ∃ g ∈ V, ∃ T ∈ V, q = ZFSet.pair g T ∧ dom T = dom S ∧
  ZFSet.pair q (ZFSet.pair f S) ∈ P.le ∧ ∀ n ∈ dom S, n ∈ zfNat.{0} m → apply T n = apply S n

private theorem Levels.inCone_iff (L : Levels V μ a k w) (c : Cond V μ k w f S l) {q : Z} :
    InCone V L.pos f S m q ↔ ∃ g T, q = ZFSet.pair g T ∧ Cond V μ k w g T l ∧ Ext g T l f S l ∧
      ∀ n, l ≤ n → n < m → nth T n = nth S n := by
  constructor
  · rintro ⟨g, -, T, -, rfl, hd, hle, h⟩
    obtain ⟨g', T', l', e, d⟩ := L.mem_pos.mp (ForcingPoset.Le.mem_left hle)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    obtain rfl : l' = l := by
      refine le_antisymm (d.nat.mp (hd ▸ c.nat.mpr le_rfl)) (c.nat.mp (hd ▸ d.nat.mpr le_rfl))
    exact ⟨g, T, rfl, d, (L.le_iff c d).mp hle, fun n hn hm ↦
      h _ (c.nat.mpr hn) (zfNat_mem_iff.mpr hm)⟩
  · rintro ⟨g, T, rfl, d, h, h'⟩
    refine ⟨g, d.fV, T, d.SV, rfl, ?_, (L.le_iff c d).mpr h, fun x hx hm ↦ ?_⟩
    · ext x
      rw [d.len, c.len]
    · obtain ⟨n, hn, rfl⟩ := (c.len x).mp hx
      exact h' n hn (zfNat_mem_iff.mp hm)

/-- The conditions of the same length below a given one which keep the sets below the level
`m`. -/
private def Levels.cone (L : Levels V μ a k w) (c : Cond V μ k w f S l) (m : ℕ) : ForcingPoset V :=
  ForcingPoset.ofRelation (A := ZFSet.sep (InCone V L.pos f S m) L.pos.P) (R := L.pos.Le)
    (o := ZFSet.pair f S)
    (by
      have h1 := c.SV
      have h2 := L.pos.le_mem
      have h3 := pair_mem c.fV c.SV
      have h4 : zfNat.{0} m ∈ V := zfNat_mem m
      refine sep_mem_of_definable ?_ L.pos.P_mem
      unfold InCone
      zfdef)
    (ZFSet.mem_sep.mpr ⟨c.mem_pos L, (L.inCone_iff c).mpr ⟨f, S, rfl, c, .refl, fun _ _ _ ↦ rfl⟩⟩)
    (by
      have h2 := L.pos.le_mem
      unfold ForcingPoset.Le
      zfdef)
    (fun p hp ↦ .refl (ZFSet.mem_sep.mp hp).1) (fun p q r _ _ _ h h' ↦ h.trans h')
    fun p hp ↦ by
      obtain ⟨g, T, rfl, d, h, -⟩ := (L.inCone_iff c).mp (ZFSet.mem_sep.mp hp).2
      exact (L.le_iff c d).mpr h

private theorem Levels.mem_cone (L : Levels V μ a k w) (c : Cond V μ k w f S l) {q : Z} :
    q ∈ (L.cone c m).P ↔ ∃ g T, q = ZFSet.pair g T ∧ Cond V μ k w g T l ∧ Ext g T l f S l ∧
      ∀ n, l ≤ n → n < m → nth T n = nth S n := by
  refine ZFSet.mem_sep.trans ((and_iff_right_of_imp ?_).trans (L.inCone_iff c))
  intro h
  obtain ⟨g, T, rfl, d, -⟩ := (L.inCone_iff c).mp h
  exact d.mem_pos L

private theorem Levels.cone_le (L : Levels V μ a k w) (c : Cond V μ k w f S l) {q r : Z} :
    (L.cone c m).Le q r ↔ q ∈ (L.cone c m).P ∧ r ∈ (L.cone c m).P ∧ L.pos.Le q r :=
  ForcingPoset.mem_relation

private theorem Levels.cone_closed (L : Levels V μ a k w) (c : Cond V μ k w f S l) :
    ClosedBelow (L.cone c m) (nth a m) := by
  intro δ hδ s hs hsf hd
  have hδV : δ ∈ V := trans (trans L.mu (L.lt m)) hδ
  rcases ZFSet.eq_empty_or_nonempty δ with rfl | ⟨i0, hi0⟩
  · exact ⟨_, (L.cone c m).one_mem_P, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  have hf := isFunction_of_isFunc hsf
  have hdo := dom_eq_of_isFunc hsf
  have hr : ∀ p, p ∈ ran s ↔ ∃ i ∈ δ, p = apply s i := fun p ↦ by rw [mem_ran_iff hf, hdo]
  have hP (i) (hi : i ∈ δ) := (L.mem_cone c).mp (apply_mem_codomain hsf hi)
  have hδo := (L.ord m).mem hδ
  obtain ⟨g, T, d, h1, h2⟩ := L.bound (l := l) (m := m) (S := S) (ran_mem hs)
    ⟨_, (hr _).mpr ⟨i0, hi0, rfl⟩⟩ hδ (hasInjectionIn_ran_of_func hδV hs hsf) (fun p hp ↦ by
      obtain ⟨i, hi, rfl⟩ := (hr p).mp hp
      obtain ⟨g, T, e, d, -, h⟩ := hP i hi
      exact ⟨g, T, e, d, h⟩) c.SV (by
      intro g T g' T' h h'
      obtain ⟨i, hi, e⟩ := (hr _).mp h
      obtain ⟨j, hj, e'⟩ := (hr _).mp h'
      obtain ⟨g1, T1, e1, d1, -⟩ := hP i hi
      obtain ⟨g2, T2, e2, d2, -⟩ := hP j hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e.trans e1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e'.trans e2)
      rcases (hδo.mem hi).mem_trichotomous (hδo.mem hj) with hij | rfl | hij
      · have := ((L.cone_le c).mp (hd j hj i hij)).2.2
        rw [← e, ← e'] at this
        exact .inr ((L.le_iff d1 d2).mp this)
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e.trans e'.symm)
        exact .inl .refl
      · have := ((L.cone_le c).mp (hd i hi j hij)).2.2
        rw [← e, ← e'] at this
        exact .inl ((L.le_iff d2 d1).mp this))
  obtain ⟨g0, T0, e0, d0, h0, -⟩ := hP i0 hi0
  have hq : ZFSet.pair g T ∈ (L.cone c m).P := (L.mem_cone c).mpr ⟨g, T, rfl, d,
    (h2 g0 T0 ((hr _).mpr ⟨i0, hi0, e0.symm⟩)).trans h0, h1⟩
  refine ⟨_, hq, fun i hi ↦ (L.cone_le c).mpr ⟨hq, apply_mem_codomain hsf hi, ?_⟩⟩
  obtain ⟨g1, T1, e1, d1, -⟩ := hP i hi
  rw [e1]
  exact (L.le_iff d1 d).mpr (h2 _ _ ((hr _).mpr ⟨i, hi, e1.symm⟩))

/-- Settling fewer than `a m` properties by one extension of the same length. -/
private theorem Levels.settle (L : Levels V μ a k w) (c : Cond V μ k w f S l) (m : ℕ) {δ : Z}
    (hδ : δ ∈ nth a m) {R : Z → Z → Prop} (hR : Definable2 V R)
    (hm : ∀ i ∈ δ, ∀ g T g' T', Cond V μ k w g T l → Cond V μ k w g' T' l → Ext g' T' l g T l →
      R i (ZFSet.pair g T) → R i (ZFSet.pair g' T')) :
    ∃ g T, Cond V μ k w g T l ∧ Ext g T l f S l ∧ (∀ n, l ≤ n → n < m → nth T n = nth S n) ∧
      ∀ i ∈ δ, R i (ZFSet.pair g T) ∨ ∀ g' T', Cond V μ k w g' T' l → Ext g' T' l g T l →
        (∀ n, l ≤ n → n < m → nth T' n = nth S n) → ¬ R i (ZFSet.pair g' T') := by
  obtain ⟨p, hp, -, h⟩ := (L.cone_closed c (m := m)).distributive (trans L.mu (L.lt m)) (L.ord m) hδ
    R hR (fun i hi p hp r hr hrp h ↦ by
      obtain ⟨g, T, rfl, d, -⟩ := (L.mem_cone c).mp hp
      obtain ⟨g', T', rfl, d', -⟩ := (L.mem_cone c).mp hr
      exact hm i hi g T g' T' d d' ((L.le_iff d d').mp ((L.cone_le c).mp hrp).2.2) h)
    _ (L.cone c m).one_mem_P
  obtain ⟨g, T, rfl, d, h1, h2⟩ := (L.mem_cone c).mp hp
  refine ⟨g, T, d, h1, h2, fun i hi ↦ (h i hi).imp_right fun h g' T' d' h3 h4 ↦ ?_⟩
  have hq : ZFSet.pair g' T' ∈ (L.cone c m).P :=
    (L.mem_cone c).mpr ⟨g', T', rfl, d', h3.trans h1, h4⟩
  exact h _ hq ((L.cone_le c).mpr ⟨hq, hp, (L.le_iff d d').mpr h3⟩)

/-- The condition `r` is stronger than `p` and has the same length. -/
private def Dir (V : Set Z) [TransitiveModel V] (P : ForcingPoset V) (r p : Z) : Prop :=
  ZFSet.pair r p ∈ P.le ∧ ∃ g ∈ V, ∃ T ∈ V, ∃ f ∈ V, ∃ S ∈ V, r = ZFSet.pair g T ∧
    p = ZFSet.pair f S ∧ dom T = dom S

/-- The condition `r` is stronger than `p` and is one step longer. -/
private def One (V : Set Z) [TransitiveModel V] (P : ForcingPoset V) (r p : Z) : Prop :=
  ZFSet.pair r p ∈ P.le ∧ ∃ g ∈ V, ∃ T ∈ V, ∃ f ∈ V, ∃ S ∈ V, r = ZFSet.pair g T ∧
    p = ZFSet.pair f S ∧ ∃ n ∈ Om, n ∈ dom S ∧ n ∉ dom T ∧ ∀ k ∈ dom S, k ≠ n → k ∈ dom T

/-- The condition `p` has length `n`. -/
private def Len (V : Set Z) (n p : Z) : Prop :=
  ∃ f ∈ V, ∃ S ∈ V, p = ZFSet.pair f S ∧ n ∈ dom S ∧ ∀ k ∈ n, k ∉ dom S

private theorem dir_def (P : ForcingPoset V) : Definable2 V (Dir V P) := by
  have h := P.le_mem
  unfold Dir
  zfdef

private theorem one_def (P : ForcingPoset V) : Definable2 V (One V P) := by
  have h := P.le_mem
  have ho : Om ∈ V := omega_mem
  unfold One
  zfdef

private theorem len_def : Definable2 V (Len V) := by
  unfold Len
  zfdef

private theorem Levels.dir_iff (L : Levels V μ a k w) (c : Cond V μ k w f S l)
    (d : Cond V μ k w g T m) :
    Dir V L.pos (ZFSet.pair g T) (ZFSet.pair f S) ↔ Ext g T m f S l ∧ m = l := by
  constructor
  · rintro ⟨h, g', -, T', -, f', -, S', -, e, e', hd⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact ⟨(L.le_iff c d).mp h, le_antisymm (d.nat.mp (hd ▸ c.nat.mpr le_rfl))
      (c.nat.mp (hd ▸ d.nat.mpr le_rfl))⟩
  · rintro ⟨h, rfl⟩
    refine ⟨(L.le_iff c d).mpr h, g, d.fV, T, d.SV, f, c.fV, S, c.SV, rfl, rfl, ?_⟩
    ext x
    rw [d.len, c.len]

private theorem Levels.one_iff (L : Levels V μ a k w) (c : Cond V μ k w f S l)
    (d : Cond V μ k w g T m) :
    One V L.pos (ZFSet.pair g T) (ZFSet.pair f S) ↔ Ext g T m f S l ∧ m = l + 1 := by
  constructor
  · rintro ⟨h, g', -, T', -, f', -, S', -, e, e', n, hn, h1, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    have h := (L.le_iff c d).mp h
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [c.nat] at h1
    rw [d.nat] at h2
    have h4 (j) (hj : l ≤ j) (hjn : j ≠ n) : m ≤ j :=
      d.nat.mp (h3 _ (c.nat.mpr hj) fun e ↦ hjn (zfNat_injective e))
    refine ⟨h, ?_⟩
    have h5 := h.le
    have h6 : n = l := by
      by_contra hne
      have := h4 l le_rfl (Ne.symm hne)
      omega
    have := h4 (l + 1) (by omega) (by omega)
    omega
  · rintro ⟨h, rfl⟩
    refine ⟨(L.le_iff c d).mpr h, g, d.fV, T, d.SV, f, c.fV, S, c.SV, rfl, rfl, zfNat l,
      zfNat_mem_omega l, c.nat.mpr le_rfl, fun h ↦ ?_, fun x hx hne ↦ ?_⟩
    · have := d.nat.mp h
      omega
    · obtain ⟨n, hn, rfl⟩ := (c.len x).mp hx
      rw [d.nat]
      have : n ≠ l := fun e ↦ hne (e ▸ rfl)
      omega

omit [TransitiveModel V] in
private theorem Cond.len_iff (c : Cond V μ k w f S l) :
    Len V (zfNat n) (ZFSet.pair f S) ↔ l = n := by
  constructor
  · rintro ⟨f', -, S', -, e, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    refine le_antisymm (c.nat.mp h1) (not_lt.mp fun h ↦ ?_)
    exact h2 _ (zfNat_mem_iff.mpr h) (c.nat.mpr le_rfl)
  · rintro rfl
    refine ⟨f, c.fV, S, c.SV, rfl, c.nat.mpr le_rfl, fun x hx hx' ↦ ?_⟩
    obtain ⟨n, hn, rfl⟩ := (c.len x).mp hx'
    exact hn.not_gt (zfNat_mem_iff.mp hx)

/-- The amalgamation of the extensions of the one-step extensions of a condition. -/
private theorem Cond.amalgamate (L : Levels V μ a k w) (c : Cond V μ k w f S l) {Φ : Z → Prop}
    (hΦ : Definable1 V Φ)
    (ho : ∀ g T g' T', Cond V μ k w g T (l + 1) → Cond V μ k w g' T' (l + 1) →
      Ext g' T' (l + 1) g T (l + 1) → Φ (ZFSet.pair g T) → Φ (ZFSet.pair g' T'))
    (hd : ∀ g T, Cond V μ k w g T (l + 1) → ∃ g' T', Cond V μ k w g' T' (l + 1) ∧
      Ext g' T' (l + 1) g T (l + 1) ∧ Φ (ZFSet.pair g' T')) :
    ∃ g T, Cond V μ k w g T l ∧ Ext g T l f S l ∧
      ∀ ν ∈ nth T l, Φ (ZFSet.pair (g ∪ ν) (tl T (l + 1))) := by
  have hA := c.mem l le_rfl
  have hAV := L.mem_model hA
  obtain ⟨e, he, hei⟩ := (L.sys l).small _ hA
  let R (i p : Z) : Prop := ∀ ν ∈ nth S l, apply e ν = i → ∀ r ∈ L.pos.P, One V L.pos r p →
    (∀ g ∈ V, ∀ T ∈ V, r = ZFSet.pair g T → ν ⊆ g) → Φ r
  have hPV := L.pos.P_mem
  have hR : Definable2 V R := by
    have := one_def L.pos
    unfold R
    zfdef [this, hΦ]
  obtain ⟨g, T, d, h1, h2, h3⟩ := L.settle c (l + 1) (L.inc l) hR (by
    intro i hi g T g' T' d d' h hr ν hν hei r hrP hr1 hr2
    obtain ⟨g1, T1, m, rfl, d1⟩ := L.mem_pos.mp hrP
    obtain ⟨h4, rfl⟩ := (L.one_iff d' d1).mp hr1
    exact hr ν hν hei _ hrP ((L.one_iff d d1).mpr ⟨h4.trans h, rfl⟩) hr2)
  have h2' := h2 l le_rfl l.lt_succ_self
  refine ⟨g, T, d, h1, fun ν hν ↦ ?_⟩
  have hνS : ν ∈ nth S l := h2' ▸ hν
  have hadd := d.add L hν
  rcases h3 _ (apply_mem_codomain hei.1 hνS) with h | h
  · refine h ν hνS rfl _ (hadd.mem_pos L) ((L.one_iff d hadd).mpr ⟨d.add_ext hν, rfl⟩) ?_
    intro g' _ T' _ e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)
  exfalso
  obtain ⟨g1, T1, d1, h4, h5⟩ := hd _ _ hadd
  obtain ⟨g2, T2, d2, h6, h7, rfl, rfl⟩ := d.pull L hν d1 h4
  refine h g2 T2 d2 h6 (fun n hn hn' ↦ ?_) fun ν' hν' he' r hrP hr1 hr2 ↦ ?_
  · obtain rfl : n = l := by omega
    exact h7.trans h2'
  obtain rfl := hei.apply_inj hν' hνS he'
  obtain ⟨g3, T3, m, rfl, d3⟩ := L.mem_pos.mp hrP
  obtain ⟨h8, rfl⟩ := (L.one_iff d2 d3).mp hr1
  have h9 := hr2 g3 d3.fV T3 d3.SV rfl
  obtain ⟨ν1, hν1, h10, h11⟩ := d2.of_longer h8 l.lt_succ_self
  have hν1S : ν1 ∈ nth S l := by rw [← h2', ← h7]; exact hν1
  obtain rfl : ν1 = ν' := by
    have f1 := (L.node hA hν1S).2.1
    have f2 := (L.node hA hνS).2.1
    have hdd := (L.sys l).dom _ hA ν1 hν1S ν' hνS
    refine isFunc_ext (hdd ▸ f1.isFunc_dom_ran) f2.isFunc_dom_ran fun x hx ↦ ?_
    have p1 := h10 (pair_apply_mem f1 (hdd ▸ hx))
    have p2 := h9 (pair_apply_mem f2 hx)
    exact d3.fn.2 _ _ _ p1 p2
  exact ho _ _ _ _ d1 d3 h11 h5

/-- An open property which is inherited from a dense set of extensions. -/
private structure Local (L : Levels V μ a k w) (E : Z → Prop) : Prop where
  down : ∀ p ∈ L.pos.P, ∀ q, L.pos.Le q p → E p → E q
  up : ∀ p ∈ L.pos.P, (∀ q, L.pos.Le q p → ∃ r, L.pos.Le r q ∧ E r) → E p

/-- A property holds at a condition when it holds at all one-step extensions. -/
private theorem Local.of_steps {L : Levels V μ a k w} {E : Z → Prop} (hE : Local L E)
    (c : Cond V μ k w f S l) (h : ∀ ν ∈ nth S l, E (ZFSet.pair (f ∪ ν) (tl S (l + 1)))) :
    E (ZFSet.pair f S) := by
  refine hE.up _ (c.mem_pos L) fun q hq ↦ ?_
  obtain ⟨g, T, m, rfl, d⟩ := L.mem_pos.mp hq.mem_left
  have hx := (L.le_iff c d).mp hq
  have key : ∀ {g T m}, Cond V μ k w g T m → Ext g T m f S l → l < m → E (ZFSet.pair g T) := by
    intro g T m d hx hm
    obtain ⟨ν, hν, -, h1⟩ := c.of_longer hx hm
    exact hE.down _ ((c.add L hν).mem_pos L) _ ((L.le_iff (c.add L hν) d).mpr h1) (h ν hν)
  obtain ⟨ν, hν⟩ := (L.sys m).nonempty (d.mem m le_rfl)
  have d' := d.add L hν
  have hx' := d.add_ext hν
  exact ⟨_, (L.le_iff d d').mpr hx', key d' (hx'.trans hx) (Nat.lt_succ_of_le hx.le)⟩

/-- No direct extension of the condition has the property. -/
private def Bad (L : Levels V μ a k w) (E : Z → Prop) (p : Z) : Prop :=
  ∀ q ∈ L.pos.P, Dir V L.pos q p → ¬ E q

private def Two (L : Levels V μ a k w) (E : Z → Prop) (p : Z) : Prop :=
  E p ∨ ∀ r ∈ L.pos.P, One V L.pos r p → Bad L E r

private theorem Levels.bad_def (L : Levels V μ a k w) {E : Z → Prop} (hE : Definable1 V E) :
    Definable1 V (Bad L E) := by
  have h1 := dir_def L.pos
  have h2 := L.pos.P_mem
  unfold Bad
  zfdef [h1, hE]

private theorem Levels.two_def (L : Levels V μ a k w) {E : Z → Prop} (hE : Definable1 V E) :
    Definable1 V (Two L E) := by
  have h1 := one_def L.pos
  have h2 := L.pos.P_mem
  have h3 := L.bad_def hE
  unfold Two
  zfdef [h1, hE, h3]

private theorem Levels.bad_iff (L : Levels V μ a k w) {E : Z → Prop} (c : Cond V μ k w f S l) :
    Bad L E (ZFSet.pair f S) ↔
      ∀ g T, Cond V μ k w g T l → Ext g T l f S l → ¬ E (ZFSet.pair g T) := by
  constructor
  · exact fun h g T d hx ↦ h _ (d.mem_pos L) ((L.dir_iff c d).mpr ⟨hx, rfl⟩)
  · intro h q hq hd
    obtain ⟨g, T, m, rfl, d⟩ := L.mem_pos.mp hq
    obtain ⟨hx, rfl⟩ := (L.dir_iff c d).mp hd
    exact h g T d hx

private theorem Levels.two_iff (L : Levels V μ a k w) {E : Z → Prop} (c : Cond V μ k w f S l) :
    Two L E (ZFSet.pair f S) ↔ E (ZFSet.pair f S) ∨
      ∀ g T, Cond V μ k w g T (l + 1) → Ext g T (l + 1) f S l → Bad L E (ZFSet.pair g T) := by
  refine or_congr_right ⟨fun h g T d hx ↦ h _ (d.mem_pos L) ((L.one_iff c d).mpr ⟨hx, rfl⟩), ?_⟩
  intro h q hq hd
  obtain ⟨g, T, m, rfl, d⟩ := L.mem_pos.mp hq
  obtain ⟨hx, rfl⟩ := (L.one_iff c d).mp hd
  exact h g T d hx

private theorem Levels.two_down (L : Levels V μ a k w) {E : Z → Prop} (hE : Local L E)
    (c : Cond V μ k w f S l) (d : Cond V μ k w g T l) (hx : Ext g T l f S l)
    (h : Two L E (ZFSet.pair f S)) : Two L E (ZFSet.pair g T) := by
  rw [L.two_iff c] at h
  rw [L.two_iff d]
  exact h.imp (hE.down _ (c.mem_pos L) _ ((L.le_iff c d).mpr hx))
    fun h g' T' d' h' ↦ h g' T' d' (h'.trans hx)

private theorem Levels.two_dense (L : Levels V μ a k w) {E : Z → Prop} (hE : Definable1 V E)
    (hl : Local L E) (c : Cond V μ k w f S l) :
    ∃ g T, Cond V μ k w g T l ∧ Ext g T l f S l ∧ Two L E (ZFSet.pair g T) := by
  have hB := L.bad_def hE
  obtain ⟨g, T, d, h1, h2⟩ := c.amalgamate L (Φ := fun p ↦ Bad L E p ∨ E p)
    (by zfdef [hE, hB]) (fun g T g' T' d d' hx h ↦ h.imp
      (fun h ↦ (L.bad_iff d').mpr fun g1 T1 d1 h1 ↦ (L.bad_iff d).mp h g1 T1 d1 (h1.trans hx))
      (hl.down _ (d.mem_pos L) _ ((L.le_iff d d').mpr hx))) (fun g T d ↦ by
        by_cases h : Bad L E (ZFSet.pair g T)
        · exact ⟨g, T, d, .refl, .inl h⟩
        · rw [L.bad_iff d] at h
          push Not at h
          obtain ⟨g', T', d', hx, h⟩ := h
          exact ⟨g', T', d', hx, .inr h⟩)
  have hAW := d.mem l le_rfl
  have hAV := L.mem_model hAW
  have hTl : tl T (l + 1) ∈ V := (d.add L ((L.sys l).nonempty hAW).choose_spec).SV
  have hgV := d.fV
  let B := ZFSet.sep (fun ν ↦ E (ZFSet.pair (g ∪ ν) (tl T (l + 1)))) (nth T l)
  have hBV : B ∈ V := by
    refine sep_mem_of_definable ?_ hAV
    generalize tl T (l + 1) = U at hTl
    zfdef [hE]
  rcases (L.sys l).ultra _ hAW B hBV ZFSet.sep_subset with hW | hW
  · obtain ⟨U, e, hx, h3, h4⟩ := d.shrink L hW ZFSet.sep_subset
    refine ⟨g, U, e, hx.trans h1, .inl (hl.of_steps e fun ν hν ↦ ?_)⟩
    rw [h4]
    rw [h3] at hν
    exact (ZFSet.mem_sep.mp hν).2
  · obtain ⟨U, e, hx, h3, h4⟩ := d.shrink L hW fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1
    refine ⟨g, U, e, hx.trans h1, (L.two_iff e).mpr (.inr fun g' T' d' h' ↦ ?_)⟩
    obtain ⟨ν, hν, -, h5⟩ := e.of_longer h' l.lt_succ_self
    have h6 := e.add L hν
    rw [h4] at h5 h6
    rw [h3, ZFSet.mem_sdiff] at hν
    have h7 := (h2 ν hν.1).resolve_right fun h ↦ hν.2 (ZFSet.mem_sep.mpr ⟨hν.1, h⟩)
    exact (L.bad_iff d').mpr fun g1 T1 d1 h1 ↦ (L.bad_iff h6).mp h7 g1 T1 d1 (h1.trans h5)

private def Theta (L : Levels V μ a k w) (E : Z → Prop) (n p : Z) : Prop :=
  ∀ s ∈ L.pos.P, ZFSet.pair s p ∈ L.pos.le → Len V n s → Two L E s

private theorem Levels.theta_iff (L : Levels V μ a k w) {E : Z → Prop} (c : Cond V μ k w f S l) :
    Theta L E (zfNat n) (ZFSet.pair f S) ↔
      ∀ g T, Cond V μ k w g T n → Ext g T n f S l → Two L E (ZFSet.pair g T) := by
  constructor
  · exact fun h g T d hx ↦ h _ (d.mem_pos L) ((L.le_iff c d).mpr hx) (d.len_iff.mpr rfl)
  · intro h q hq hd hn
    obtain ⟨g, T, m, rfl, d⟩ := L.mem_pos.mp hq
    obtain rfl := d.len_iff.mp hn
    exact h g T d ((L.le_iff c d).mp hd)

private theorem Levels.theta_def (L : Levels V μ a k w) {E : Z → Prop} (hE : Definable1 V E) :
    Definable2 V (Theta L E) := by
  have h1 := len_def (V := V)
  have h2 := L.pos.P_mem
  have h3 := L.two_def hE
  have h4 := L.pos.le_mem
  unfold Theta
  zfdef [h1, h3]

private theorem Levels.theta_dense (L : Levels V μ a k w) {E : Z → Prop} (hE : Definable1 V E)
    (hl : Local L E) (n : ℕ) : ∀ (j l : ℕ) (f S : Z), n ≤ l + j → Cond V μ k w f S l →
      ∃ g T, Cond V μ k w g T l ∧ Ext g T l f S l ∧ Theta L E (zfNat n) (ZFSet.pair g T) := by
  intro j
  induction j with
  | zero =>
    intro l f S hn c
    obtain ⟨g, T, d, hx, h⟩ := L.two_dense hE hl c
    refine ⟨g, T, d, hx, (L.theta_iff d).mpr fun g' T' d' h' ↦ ?_⟩
    obtain rfl : n = l := le_antisymm hn h'.le
    exact L.two_down hl d d' h' h
  | succ j ih =>
    intro l f S hn c
    have hd := L.theta_def hE
    have hnV : zfNat.{0} n ∈ V := zfNat_mem n
    obtain ⟨g, T, d, hx, h⟩ := c.amalgamate L (Φ := Theta L E (zfNat n)) (by zfdef [hd])
      (fun g T g' T' d d' hx h ↦ (L.theta_iff d').mpr fun g1 T1 d1 h1 ↦
        (L.theta_iff d).mp h g1 T1 d1 (h1.trans hx)) fun g T d ↦ ih _ g T (by omega) d
    obtain ⟨g1, T1, d1, hx1, h1⟩ := L.two_dense hE hl d
    refine ⟨g1, T1, d1, hx1.trans hx, (L.theta_iff d1).mpr fun g' T' d' h' ↦ ?_⟩
    rcases h'.le.eq_or_lt with rfl | hlt
    · exact L.two_down hl d1 d' h' h1
    · obtain ⟨ν, hν, -, h2⟩ := d.of_longer (h'.trans hx1) hlt
      exact (L.theta_iff (d.add L hν)).mp (h ν hν) g' T' d' h2

/-- Every condition has an extension of the same length which settles a given property. -/
private theorem Levels.decide (L : Levels V μ a k w) {E : Z → Prop} (hE : Definable1 V E)
    (hl : Local L E) (c : Cond V μ k w f S l) :
    ∃ g T, Cond V μ k w g T l ∧ Ext g T l f S l ∧
      (E (ZFSet.pair g T) ∨ ∀ s, L.pos.Le s (ZFSet.pair g T) → ¬ E s) := by
  obtain ⟨g, T, d, hx, -, h⟩ := L.settle c l (L.big l) (L.theta_def hE)
    fun i hi g T g' T' d d' hx h ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
      exact (L.theta_iff d').mpr fun g1 T1 d1 h1 ↦ (L.theta_iff d).mp h g1 T1 d1 (h1.trans hx)
  have hθ (n : ℕ) : Theta L E (zfNat n) (ZFSet.pair g T) := by
    refine (h _ (zfNat_mem_omega n)).resolve_right fun h ↦ ?_
    obtain ⟨g', T', d', hx', h'⟩ := L.theta_dense hE hl n n l g T (by omega) d
    exact h g' T' d' hx' (fun n hn hn' ↦ (hn.not_gt hn').elim) h'
  by_cases hb : Bad L E (ZFSet.pair g T)
  · refine ⟨g, T, d, hx, .inr fun s hs ↦ ?_⟩
    have key : ∀ (j l' : ℕ) (g' T' : Z), Cond V μ k w g' T' l' → Ext g' T' l' g T l →
        Bad L E (ZFSet.pair g' T') → ∀ g1 T1, Cond V μ k w g1 T1 (l' + j) →
        Ext g1 T1 (l' + j) g' T' l' → ¬ E (ZFSet.pair g1 T1) := by
      intro j
      induction j with
      | zero => exact fun l' g' T' d' _ hb g1 T1 d1 h1 ↦ (L.bad_iff d').mp hb g1 T1 d1 h1
      | succ j ih =>
        intro l' g' T' d' h' hb g1 T1 d1 h1
        obtain ⟨ν, hν, -, h2⟩ := d'.of_longer h1 (by omega)
        have h3 := ((L.two_iff d').mp ((L.theta_iff d).mp (hθ l') g' T' d' h')).resolve_left
          ((L.bad_iff d').mp hb g' T' d' .refl)
        have e : l' + (j + 1) = l' + 1 + j := by omega
        rw [e] at h2 d1
        exact ih _ _ _ (d'.add L hν) ((d'.add_ext hν).trans h')
          (h3 _ _ (d'.add L hν) (d'.add_ext hν)) g1 T1 d1 h2
    obtain ⟨g1, T1, m, rfl, d1⟩ := L.mem_pos.mp hs.mem_left
    have h1 := (L.le_iff d d1).mp hs
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h1.le
    exact key j l g T d .refl hb g1 T1 d1 h1
  · rw [L.bad_iff d] at hb
    push Not at hb
    obtain ⟨g', T', d', hx', h⟩ := hb
    exact ⟨g', T', d', hx'.trans hx, .inl h⟩

/-- Every condition has an extension of the same length which settles countably many properties. -/
private theorem Levels.decide_all (L : Levels V μ a k w) {R : Z → Z → Prop} (hR : Definable2 V R)
    (hl : ∀ i ∈ Om, Local L (R i)) (c : Cond V μ k w f S l) :
    ∃ g T, Cond V μ k w g T l ∧ Ext g T l f S l ∧
      ∀ i ∈ Om, R i (ZFSet.pair g T) ∨ ∀ s, L.pos.Le s (ZFSet.pair g T) → ¬ R i s := by
  have hP := L.pos.P_mem
  have hle := L.pos.le_mem
  let Q (i p : Z) : Prop := R i p ∨ ∀ s ∈ L.pos.P, ZFSet.pair s p ∈ L.pos.le → ¬ R i s
  have hQ : Definable2 V Q := by
    unfold Q
    zfdef [hR]
  obtain ⟨g, T, d, hx, -, h⟩ := L.settle c l (L.big l) hQ fun i hi g T g' T' d d' hx h ↦ h.imp
      ((hl i hi).down _ (d.mem_pos L) _ ((L.le_iff d d').mpr hx))
      fun h s hs hs' ↦ h s hs (ForcingPoset.Le.trans hs' ((L.le_iff d d').mpr hx))
  refine ⟨g, T, d, hx, fun i hi ↦ ?_⟩
  refine ((h i hi).resolve_right fun h ↦ ?_).imp_right fun h s hs ↦ h s hs.mem_left hs
  have hiV := trans (omega_mem (M := V)) hi
  obtain ⟨g', T', d', hx', h'⟩ := L.decide (E := R i) (by zfdef [hR]) (hl i hi) d
  exact h g' T' d' hx' (fun n hn hn' ↦ (hn.not_gt hn').elim)
    (h'.imp_right fun h' s _ hs ↦ h' s hs)

/-- The coordinates used by the sets of a condition. -/
private def Uses (_V : Set Z) (S x : Z) : Prop := ∃ n ∈ dom S, ∃ ν ∈ apply S n, x ∈ dom ν

private theorem uses_def : Definable2 V (Uses V) := by
  unfold Uses
  zfdef

omit [TransitiveModel V] in
private theorem Cond.uses_iff (c : Cond V μ k w f S l) {x : Z} :
    Uses V S x ↔ ∃ n, l ≤ n ∧ ∃ ν ∈ nth S n, x ∈ dom ν := by
  constructor
  · rintro ⟨y, hy, h⟩
    obtain ⟨n, hn, rfl⟩ := (c.len y).mp hy
    exact ⟨n, hn, h⟩
  · exact fun ⟨n, hn, h⟩ ↦ ⟨_, c.nat.mpr hn, h⟩

/-- Two conditions of the same length are compatible when their functions agree and neither uses a
coordinate of the other function in its sets. -/
private theorem Cond.compat (L : Levels V μ a k w) (c : Cond V μ k w f S l)
    (d : Cond V μ k w g T l)
    (h : ∀ x y y', ZFSet.pair x y ∈ f → ZFSet.pair x y' ∈ g → y = y')
    (h1 : ∀ x ∈ dom f, ¬ Uses V T x) (h2 : ∀ x ∈ dom g, ¬ Uses V S x) :
    ∃ g' T', Cond V μ k w g' T' l ∧ Ext g' T' l f S l ∧ Ext g' T' l g T l := by
  obtain ⟨D, hD, hDm⟩ := natSet_mem (V := V) l
  have hS := c.SV
  have hT := d.SV
  have hw := L.wV
  let Rq (n B : Z) : Prop := B ∈ apply w n ∧ ∀ ν ∈ B, (∃ ν' ∈ apply S n, ν' ⊆ ν) ∧
    (∃ ν' ∈ apply T n, ν' ⊆ ν) ∧ ∀ x ∈ dom ν, (∃ ν' ∈ apply S n, x ∈ dom ν') ∨
      ∃ ν' ∈ apply T n, x ∈ dom ν'
  have hRd : Definable2 V Rq := by
    unfold Rq
    zfdef
  obtain ⟨U, hU, Y, -, hUf, hUR⟩ := exists_selector_in_model hD hRd (fun x hx ↦ by
    obtain ⟨n, hn, rfl⟩ := (hDm x).mp hx
    have m1 := c.mem n hn
    have m2 := d.mem n hn
    have v1 := L.mem_model m1
    have v2 := L.mem_model m2
    obtain ⟨B, hB, h⟩ := (L.sys n).meet {nth S n, nth T n} (insert_mem v1 (singleton_mem v2))
      (fun A hA ↦ by
        rcases ZFSet.mem_insert_iff.mp hA with rfl | hA
        · exact m1
        · rw [ZFSet.mem_singleton.mp hA]
          exact m2) ⟨_, L.big n, isCountableIn_upair v1 v2⟩
    have i1 : nth S n ∈ ({nth S n, nth T n} : Z) := ZFSet.mem_insert _ _
    have i2 : nth T n ∈ ({nth S n, nth T n} : Z) :=
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
    refine ⟨B, L.mem_model hB, hB, fun ν hν ↦ ⟨(h ν hν).1 _ i1, (h ν hν).1 _ i2, fun x hx ↦ ?_⟩⟩
    obtain ⟨A, hA, hx⟩ := (h ν hν).2 x hx
    rcases ZFSet.mem_insert_iff.mp hA with rfl | hA
    · exact .inl hx
    · rw [ZFSet.mem_singleton.mp hA] at hx
      exact .inr hx)
  have hr (n) (hn : l ≤ n) := hUR _ ((hDm _).mpr ⟨n, hn, rfl⟩)
  refine ⟨f ∪ g, U, ⟨union_mem c.fV d.fV, hU, ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim
    (c.fn.1 z) (d.fn.1 z), fun x y y' hy hy' ↦ ?_⟩, fun x y h ↦ (ZFSet.mem_union.mp h).elim
    (c.typ x y) (d.typ x y), ?_, isFunction_of_isFunc hUf, fun x ↦ ?_, fun n hn ↦ (hr n hn).1,
    fun n hn ν hν x hx hx' ↦ ?_⟩, ⟨le_rfl, fun x hx ↦ ZFSet.mem_union.mpr (.inl hx),
    fun n hn ν hν ↦ ((hr n hn).2 ν hν).1, fun n hn hn' ↦ (hn.not_gt hn').elim⟩,
    ⟨le_rfl, fun x hx ↦ ZFSet.mem_union.mpr (.inr hx),
    fun n hn ν hν ↦ ((hr n hn).2 ν hν).2.1, fun n hn hn' ↦ (hn.not_gt hn').elim⟩⟩
  · rcases ZFSet.mem_union.mp hy with hy | hy <;> rcases ZFSet.mem_union.mp hy' with hy' | hy'
    exacts [c.fn.2 _ _ _ hy hy', h x y y' hy hy', (h x y' y hy' hy).symm, d.fn.2 _ _ _ hy hy']
  · have : dom (f ∪ g) = dom f ∪ dom g := by ext x; rw [mem_dom_union, ZFSet.mem_union]
    rw [this]
    exact hasInjectionIn_union_of_card L.mu L.card L.om (dom_mem c.fV) (dom_mem d.fV) c.sz d.sz
  · rw [dom_eq_of_isFunc hUf, hDm]
  · rcases ((hr n hn).2 ν hν).2.2 x hx with ⟨ν', hν', hx1⟩ | ⟨ν', hν', hx1⟩ <;>
      rcases mem_dom_union.mp hx' with hx2 | hx2
    · exact c.free n hn ν' hν' x hx1 hx2
    · exact h2 x hx2 (c.uses_iff.mpr ⟨n, hn, ν', hν', hx1⟩)
    · exact h1 x hx2 (d.uses_iff.mpr ⟨n, hn, ν', hν', hx1⟩)
    · exact d.free n hn ν' hν' x hx1 hx2

/-- Few coordinates are used by the sets of a condition. -/
private theorem Cond.uses_small (L : Levels V μ a k w) (c : Cond V μ k w f S l) :
    ∃ X ∈ V, HasInjectionIn V X μ ∧ (∀ x, x ∈ X ↔ Uses V S x) ∧ X ⊆ ZFSet.sUnion (ran k) := by
  have hS := c.SV
  have hu := uses_def (V := V)
  have hK := sUnion_mem (ran_mem (M := V) L.kV)
  have hsub : ∀ x, Uses V S x → x ∈ ZFSet.sUnion (ran k) := by
    intro x hx
    obtain ⟨n, hn, ν, hν, hx⟩ := c.uses_iff.mp hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact ZFSet.mem_sUnion.mpr ⟨nth k n, mem_ran.mpr ⟨_, pair_apply_mem L.kf
      (L.kd ▸ zfNat_mem_omega n)⟩, ((L.node (c.mem n hn) hν).2.2.1 x y hy).1⟩
  have hX : ZFSet.sep (Uses V S) (ZFSet.sUnion (ran k)) ∈ V :=
    sep_mem_of_definable (by zfdef [hu]) hK
  refine ⟨_, hX, hasInjectionIn_of_cover (I := Om) (R := fun n x ↦ n ∈ dom S ∧
    ∃ ν ∈ apply S n, x ∈ dom ν) L.mu L.card L.om hX omega_mem
    (hasInjectionIn_of_subset omega_mem L.om) (by zfdef) (fun x hx ↦ ?_) (fun n hn ↦ ?_),
    fun x ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hsub x h, h⟩⟩,
    ZFSet.sep_subset⟩
  · obtain ⟨n, hn, ν, hν, hx⟩ := c.uses_iff.mp (ZFSet.mem_sep.mp hx).2
    exact ⟨_, zfNat_mem_omega n, c.nat.mpr hn, ν, hν, hx⟩
  · have hnV := trans (omega_mem (M := V)) hn
    have hY : ZFSet.sep (fun x ↦ n ∈ dom S ∧ ∃ ν ∈ apply S n, x ∈ dom ν)
        (ZFSet.sep (Uses V S) (ZFSet.sUnion (ran k))) ∈ V :=
      sep_mem_of_definable (by zfdef) hX
    by_cases h : n ∈ dom S
    · obtain ⟨m, hm, rfl⟩ := (c.len n).mp h
      obtain ⟨ν, hν⟩ := (L.sys m).nonempty (c.mem m hm)
      obtain ⟨h1, -, -, h2⟩ := L.node (c.mem m hm) hν
      refine hasInjectionIn_trans hY (dom_mem h1) L.mu (hasInjectionIn_of_subset hY ?_) h2
      intro x hx
      obtain ⟨-, -, ν', hν', hx⟩ := ZFSet.mem_sep.mp hx
      rwa [(L.sys m).dom _ (c.mem m hm) ν' hν' ν hν] at hx
    · exact hasInjectionIn_of_subset hY fun x hx ↦ (h (ZFSet.mem_sep.mp hx).2.1).elim

/-- A function which records a condition apart from its length and its sets. -/
private def Trace (V : Set Z) (μ p h : Z) : Prop := ∃ f ∈ V, ∃ S ∈ V, p = ZFSet.pair f S ∧
  ∀ z ∈ V, z ∈ h ↔ z ∈ f ∨ ∃ x ∈ V, z = ZFSet.pair x μ ∧ Uses V S x

private theorem Cond.trace (L : Levels V μ a k w) (c : Cond V μ k w f S l) :
    ∃ h ∈ V, Trace V μ (ZFSet.pair f S) h ∧ IsFunction h ∧ HasInjectionIn V (dom h) μ ∧
      h ⊆ ZFSet.prod (ZFSet.sUnion (ran k)) (insert μ μ) := by
  obtain ⟨X, hX, hXμ, hXm, hXs⟩ := c.uses_small L
  have hs := singleton_mem L.mu
  have hm {z : Z} : z ∈ ZFSet.prod X {μ} ↔ ∃ x ∈ X, z = ZFSet.pair x μ := by
    rw [ZFSet.mem_prod]
    exact exists_congr fun x ↦ and_congr_right fun _ ↦
      ⟨fun ⟨y, hy, e⟩ ↦ ZFSet.mem_singleton.mp hy ▸ e, fun e ↦ ⟨μ, ZFSet.mem_singleton.mpr rfl, e⟩⟩
  have hdX : dom (ZFSet.prod X {μ}) = X := by
    ext x
    rw [mem_dom]
    constructor
    · rintro ⟨y, h⟩
      obtain ⟨x', hx, e⟩ := hm.mp h
      exact (ZFSet.pair_inj.mp e).1 ▸ hx
    · exact fun h ↦ ⟨μ, hm.mpr ⟨x, h, rfl⟩⟩
  have hfr : ∀ x ∈ X, x ∉ dom f := by
    intro x hx
    obtain ⟨n, hn, ν, hν, hx⟩ := c.uses_iff.mp ((hXm x).mp hx)
    exact c.free n hn ν hν x hx
  refine ⟨f ∪ ZFSet.prod X {μ}, union_mem c.fV (prod_mem hX hs), ⟨f, c.fV, S, c.SV, rfl,
    fun z hz ↦ ?_⟩, isFunction_union c.fn ⟨fun z hz ↦ ?_, fun x y y' h h' ↦ ?_⟩
      (fun x hx ↦ hfr x (hdX ▸ hx)),
    ?_, fun z hz ↦ ?_⟩
  · rw [ZFSet.mem_union, hm]
    refine or_congr_right ⟨fun ⟨x, hx, e⟩ ↦ ⟨x, trans hX hx, e, (hXm x).mp hx⟩,
      fun ⟨x, _, e, hx⟩ ↦ ⟨x, (hXm x).mpr hx, e⟩⟩
  · obtain ⟨x, -, rfl⟩ := hm.mp hz
    exact ⟨x, μ, rfl⟩
  · obtain ⟨_, _, e⟩ := hm.mp h
    obtain ⟨_, _, e'⟩ := hm.mp h'
    exact (ZFSet.pair_inj.mp e).2.trans (ZFSet.pair_inj.mp e').2.symm
  · have : dom (f ∪ ZFSet.prod X {μ}) = dom f ∪ X := by
      ext x
      rw [mem_dom_union, ZFSet.mem_union, hdX]
    rw [this]
    exact hasInjectionIn_union_of_card L.mu L.card L.om (dom_mem c.fV) hX c.sz hXμ
  · rcases ZFSet.mem_union.mp hz with hz | hz
    · obtain ⟨x, y, rfl⟩ := c.fn.1 z hz
      obtain ⟨⟨n, hx⟩, hy⟩ := c.typ x y hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨nth k n, mem_ran.mpr
        ⟨_, pair_apply_mem L.kf (L.kd ▸ zfNat_mem_omega n)⟩, hx⟩, ZFSet.mem_insert_of_mem _ hy⟩
    · obtain ⟨x, hx, rfl⟩ := hm.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hXs hx, ZFSet.mem_insert _ _⟩

/-- Two conditions of the same length whose traces agree are compatible. -/
private theorem Levels.compat_of_trace (L : Levels V μ a k w) (c : Cond V μ k w f S l)
    (d : Cond V μ k w g T l) {h h' : Z} (hh : Trace V μ (ZFSet.pair f S) h)
    (hh' : Trace V μ (ZFSet.pair g T) h')
    (H : ∀ x b b', ZFSet.pair x b ∈ h → ZFSet.pair x b' ∈ h' → b = b') :
    L.pos.Compat (ZFSet.pair f S) (ZFSet.pair g T) := by
  obtain ⟨f', -, S', -, e, h1⟩ := hh
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  obtain ⟨g', -, T', -, e, h2⟩ := hh'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  have hμ := L.mu
  have key {f S l g T l'} (c : Cond V μ k w f S l) (_ : Cond V μ k w g T l')
      {h h' : Z} (h1 : ∀ z ∈ V, z ∈ h ↔ z ∈ f ∨ ∃ x ∈ V, z = ZFSet.pair x μ ∧ Uses V S x)
      (h2 : ∀ z ∈ V, z ∈ h' ↔ z ∈ g ∨ ∃ x ∈ V, z = ZFSet.pair x μ ∧ Uses V T x)
      (H : ∀ x b b', ZFSet.pair x b ∈ h → ZFSet.pair x b' ∈ h' → b = b') :
      ∀ x ∈ dom f, ¬ Uses V T x := by
    intro x hx hu
    have hxV := trans (dom_mem c.fV) hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    have e := H x y μ ((h1 _ (trans c.fV hy)).mpr (.inl hy))
      ((h2 _ (pair_mem hxV hμ)).mpr (.inr ⟨x, hxV, rfl, hu⟩))
    exact ZFSet.mem_irrefl _ (e ▸ (c.typ x y hy).2)
  obtain ⟨g', T', r, h3, h4⟩ := c.compat L d (fun x y y' hy hy' ↦
    H x y y' ((h1 _ (trans c.fV hy)).mpr (.inl hy)) ((h2 _ (trans d.fV hy')).mpr (.inl hy')))
    (key c d h1 h2 H) (key d c h2 h1 fun x b b' h h' ↦ (H x b' b h' h).symm)
  exact ⟨_, r.mem_pos L, (L.le_iff c r).mpr h3, (L.le_iff d r).mpr h4⟩

/-- When `2 ^ μ = μ⁺`, antichains have size at most `μ⁺`. -/
private theorem Levels.cc (L : Levels V μ a k w)
    (hp : HasInjectionIn V (powersetIn V μ) (cardSuccIn V μ)) :
    HasKappaCC V L.pos (cardSuccIn V (cardSuccIn V μ)) := by
  have hμ := L.mu
  have hs := cardSuccIn_mem (M := V) hμ
  have hsc := isCardinalIn_cardSuccIn (M := V) hμ
  have hms := mem_cardSuccIn_of_isOrdinal (M := V) hμ L.card.1
  have homs : Om ⊆ cardSuccIn V μ := fun x hx ↦ hsc.1.isTransitive.mem_trans (L.om hx) hms
  refine fun A hA hAa ↦ ⟨_, mem_cardSuccIn_of_isOrdinal hs hsc.1, ?_⟩
  have hl := len_def (V := V)
  refine hasInjectionIn_of_cover (I := Om) (R := Len V) hs hsc homs hA omega_mem
    (hasInjectionIn_of_subset omega_mem homs) hl (fun p hp ↦ ?_) (fun n hn ↦ ?_)
  · obtain ⟨f, S, l, rfl, c⟩ := L.mem_pos.mp (hAa.1 hp)
    exact ⟨_, zfNat_mem_omega l, c.len_iff.mpr rfl⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hnV := zfNat_mem (M := V) n
  have hA' : ZFSet.sep (Len V (zfNat n)) A ∈ V := sep_mem_of_definable (by zfdef [hl]) hA
  have hAc : ∀ p ∈ ZFSet.sep (Len V (zfNat n)) A, p ∈ A ∧ ∃ f S, p = ZFSet.pair f S ∧
      Cond V μ k w f S n := by
    intro p hp
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨f, S, l, rfl, c⟩ := L.mem_pos.mp (hAa.1 h1)
    obtain rfl := c.len_iff.mp h2
    exact ⟨h1, f, S, rfl, c⟩
  generalize ZFSet.sep (Len V (zfNat n)) A = A' at hA' hAc
  have hY : insert μ μ ∈ V := insert_mem hμ hμ
  have hYs : insert μ μ ⊆ cardSuccIn V μ := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hms, hsc.1.isTransitive.mem_trans hx hms]
  have hD := prod_mem (sUnion_mem (ran_mem L.kV)) hY
  have ht : Definable2 V (Trace V μ) := by
    have := uses_def (V := V)
    unfold Trace
    zfdef [this]
  let Q (p h : Z) : Prop := Trace V μ p h ∧ IsFunction h ∧ HasInjectionIn V (dom h) μ
  have hQ : Definable2 V Q := by
    have h1 := definable_hasInjectionIn (V := V)
    unfold Q
    zfdef [ht, h1, isfun_def]
  have hPD := powersetIn_mem hD
  have hB : ZFSet.sep (fun h ↦ ∃ p ∈ A', Q p h) (powersetIn V (ZFSet.prod
      (ZFSet.sUnion (ran k)) (insert μ μ))) ∈ V :=
    sep_mem_of_definable (by zfdef [hQ]) hPD
  have hdis : ∀ p ∈ A', ∀ q ∈ A', p ≠ q → ∀ h h', Q p h → Q q h' →
      ∃ x b b', ZFSet.pair x b ∈ h ∧ ZFSet.pair x b' ∈ h' ∧ b ≠ b' := by
    intro p hp q hq hne h h' hh hh'
    by_contra! hc
    obtain ⟨hpA, f, S, rfl, c⟩ := hAc p hp
    obtain ⟨hqA, g, T, rfl, d⟩ := hAc q hq
    exact hAa.2 _ hpA _ hqA hne (L.compat_of_trace c d hh.1 hh'.1 hc)
  refine hasInjectionIn_trans hA' hB hs (hasInjectionIn_of_selector hA' hB hQ (fun p hp ↦ ?_)
    fun p hp q hq h _ h1 h2 ↦ ?_) (hasInjectionIn_of_disagree hμ L.card L.om hp hB hY
      (hasInjectionIn_of_subset hY hYs) (fun h hh ↦ ?_) (fun h hh ↦ ?_) (fun h hh b hb ↦ ?_)
      fun h hh h' hh' hne ↦ ?_)
  · obtain ⟨hpA, f, S, rfl, c⟩ := hAc p hp
    obtain ⟨h, hV, h1, h2, h3, h4⟩ := c.trace L
    exact ⟨h, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hD).mpr ⟨hV, h4⟩, _, hp, h1, h2, h3⟩, h1, h2, h3⟩
  · by_contra hne
    obtain ⟨x, b, b', hb, hb', hbb⟩ := hdis p hp q hq hne h h h1 h2
    exact hbb (h1.2.1.2 x b b' hb hb')
  · obtain ⟨-, p, -, hq⟩ := ZFSet.mem_sep.mp hh
    exact hq.2.1
  · obtain ⟨-, p, -, hq⟩ := ZFSet.mem_sep.mp hh
    exact hq.2.2
  · obtain ⟨x, hx⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (((mem_powersetIn hD).mp (ZFSet.mem_sep.mp hh).1).2 hx)).2
  · obtain ⟨-, p, hp, h1⟩ := ZFSet.mem_sep.mp hh
    obtain ⟨-, q, hq, h2⟩ := ZFSet.mem_sep.mp hh'
    refine hdis p hp q hq (fun e ↦ hne ?_) h h' h1 h2
    subst e
    obtain ⟨-, f, S, rfl, c⟩ := hAc p hp
    obtain ⟨⟨f1, -, S1, -, e1, h3⟩, -⟩ := h1
    obtain ⟨⟨f2, -, S2, -, e2, h4⟩, -⟩ := h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
    have hV1 := trans hPD (ZFSet.mem_sep.mp hh).1
    have hV2 := trans hPD (ZFSet.mem_sep.mp hh').1
    ext z
    exact ⟨fun hz ↦ (h4 z (trans hV1 hz)).mpr ((h3 z (trans hV1 hz)).mp hz),
      fun hz ↦ (h3 z (trans hV2 hz)).mpr ((h4 z (trans hV2 hz)).mp hz)⟩

/-- A condition whose function is empty and whose first set is a given one. -/
private theorem Levels.single (L : Levels V μ a k w) {A : Z} (hA : A ∈ nth w m) :
    ∃ T, Cond V μ k w ∅ T m ∧ nth T m = A := by
  obtain ⟨S, c, -⟩ := L.exists_top (m + 1)
  obtain ⟨U, d, h, -⟩ := c.cons hA (L.mem_model hA) (empty_mem V) (ZFSet.empty_subset _)
    fun ν _ x _ hx ↦ by
      rw [dom_empty] at hx
      exact ZFSet.notMem_empty x hx
  exact ⟨U, d, h⟩

/-- Extending a condition so that its first set refines a given one. -/
private theorem Cond.meet_one (L : Levels V μ a k w) (c : Cond V μ k w f S l) {A : Z}
    (hA : A ∈ nth w l) (hf : ∀ ν ∈ A, ∀ x ∈ dom ν, x ∉ dom f) :
    ∃ g T, Cond V μ k w g T (l + 1) ∧ Ext g T (l + 1) f S l ∧ ∃ ν ∈ A, ν ⊆ g := by
  obtain ⟨ν, hν⟩ := (L.sys l).nonempty (c.mem l le_rfl)
  obtain ⟨B, hB, h⟩ := (L.sys l).meet {nth S l, A} (insert_mem (L.mem_model (c.mem l le_rfl))
    (singleton_mem (L.mem_model hA))) (fun X hX ↦ by
      rcases ZFSet.mem_insert_iff.mp hX with rfl | hX
      · exact c.mem l le_rfl
      · rwa [ZFSet.mem_singleton.mp hX])
    ⟨_, L.big l, isCountableIn_upair (L.mem_model (c.mem l le_rfl)) (L.mem_model hA)⟩
  have i1 : nth S l ∈ ({nth S l, A} : Z) := ZFSet.mem_insert _ _
  have i2 : A ∈ ({nth S l, A} : Z) := ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨U, d, h1, h2⟩ := (c.add L hν).cons hB (L.mem_model hB) c.fV
    (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) fun ν' hν' x hx ↦ by
      obtain ⟨X, hX, ν1, hν1, hx⟩ := (h ν' hν').2 x hx
      rcases ZFSet.mem_insert_iff.mp hX with rfl | hX
      · exact c.free l le_rfl ν1 hν1 x hx
      · rw [ZFSet.mem_singleton.mp hX] at hν1
        exact hf ν1 hν1 x hx
  have h3 (n) (hn : l < n) : nth U n = nth S n := (h2 n hn).trans (c.tl_nth l.le_succ hn)
  have hx : Ext f U l f S l := ⟨le_rfl, fun _ h ↦ h, fun n hn ↦ by
    rcases hn.eq_or_lt with rfl | hn
    · rw [h1]
      exact fun ν hν ↦ (h ν hν).1 _ i1
    · rw [h3 n hn]
      exact .refl _, fun n hn hm ↦ (hn.not_gt hm).elim⟩
  obtain ⟨ν', hν'⟩ := (L.sys l).nonempty hB
  have hν1 : ν' ∈ nth U l := by rwa [h1]
  obtain ⟨ν2, hν2, h4⟩ := (h ν' hν').1 _ i2
  exact ⟨_, _, d.add L hν1, (d.add_ext hν1).trans hx, ν2, hν2,
    fun x hx ↦ ZFSet.mem_union.mpr (.inr (h4 hx))⟩

private theorem Cond.longer (L : Levels V μ a k w) (c : Cond V μ k w f S l) (n : ℕ) :
    ∃ g T m, n < m ∧ Cond V μ k w g T m ∧ Ext g T m f S l := by
  have key : ∀ j, ∃ g T, Cond V μ k w g T (l + j) ∧ Ext g T (l + j) f S l := by
    intro j
    induction j with
    | zero => exact ⟨f, S, c, .refl⟩
    | succ j ih =>
      obtain ⟨g, T, d, hx⟩ := ih
      obtain ⟨ν, hν⟩ := (L.sys _).nonempty (d.mem _ le_rfl)
      exact ⟨_, _, d.add L hν, (d.add_ext hν).trans hx⟩
  obtain ⟨g, T, d, hx⟩ := key (n + 1)
  exact ⟨g, T, _, by omega, d, hx⟩

/-- Coordinates of the levels which are already passed can be put into the function. -/
private theorem Cond.put (L : Levels V μ a k w) (c : Cond V μ k w f S l) (hn : n < l) {x : Z}
    (hx : x ∈ nth k n) : ∃ g, Cond V μ k w g S l ∧ Ext g S l f S l ∧ x ∈ dom g := by
  by_cases h : x ∈ dom f
  · exact ⟨f, c, .refl, h⟩
  have h0 : (∅ : Z) ∈ μ := L.om ZFSet.omega_zero
  have hxV : x ∈ V := trans (apply_mem L.kV (zfNat_mem n)) hx
  have hd : dom (insert (ZFSet.pair x ∅) f) = insert x (dom f) := dom_insert_pair
  refine ⟨insert (ZFSet.pair x ∅) f, ⟨insert_mem (pair_mem hxV (empty_mem V)) c.fV, c.SV,
    isFunction_insert_pair c.fn h, fun x' y hy ↦ ?_, ?_, c.Sn, c.len, c.mem,
    fun m hm ν hν x' hx' hx1 ↦ ?_⟩, ⟨le_rfl, fun z hz ↦ ZFSet.mem_insert_of_mem _ hz,
    fun _ _ ↦ .refl _, fun n hn hm ↦ (hn.not_gt hm).elim⟩,
    mem_dom.mpr ⟨∅, ZFSet.mem_insert _ _⟩⟩
  · rcases ZFSet.mem_insert_iff.mp hy with e | hy
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact ⟨⟨n, hx⟩, h0⟩
    · exact c.typ x' y hy
  · have : insert x (dom f) = {x} ∪ dom f := by
      ext z
      rw [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
    rw [hd, this]
    exact hasInjectionIn_union_of_card L.mu L.card L.om (singleton_mem hxV) (dom_mem c.fV)
      (hasInjectionIn_singleton hxV L.mu h0) c.sz
  · rw [hd, ZFSet.mem_insert_iff] at hx1
    rcases hx1 with rfl | hx1
    · obtain ⟨y, hy⟩ := mem_dom.mp hx'
      have := L.disj m n x' ((L.node (c.mem m hm) hν).2.2.1 x' y hy).1 hx
      omega
    · exact c.free m hm ν hν x' hx' hx1

/-- Coordinates of the first level can be given different values. -/
private theorem Cond.separate (L : Levels V μ a k w) (c : Cond V μ k w f S l) {ξ η : Z}
    (hξ : ξ ∈ nth k l) (hη : η ∈ nth k l) (hne : ξ ≠ η) (hf : ξ ∉ dom f) :
    ∃ g T m, Cond V μ k w g T m ∧ Ext g T m f S l ∧
      ∃ y y', ZFSet.pair ξ y ∈ g ∧ ZFSet.pair η y' ∈ g ∧ y ≠ y' := by
  by_cases h : η ∈ dom f
  · obtain ⟨y', hy'⟩ := mem_dom.mp h
    have hV := trans L.mu (c.typ _ _ hy').2
    obtain ⟨A, hA, h⟩ := (L.sys l).move ξ hξ y' hV
    obtain ⟨g, T, d, hx, ν, hν, hs⟩ := c.meet_one L hA fun ν hν x hx ↦ by
      rw [(h ν hν).1 x hx]
      exact hf
    obtain ⟨y, hy⟩ := mem_dom.mp (h ν hν).2.1
    exact ⟨g, T, _, d, hx, y, y', hs hy, hx.sub hy', fun e ↦ (h ν hν).2.2 (e ▸ hy)⟩
  · obtain ⟨A, hA, h'⟩ := (L.sys l).split ξ hξ η hη hne
    obtain ⟨g, T, d, hx, ν, hν, hs⟩ := c.meet_one L hA fun ν hν x hx ↦ by
      rcases (h' ν hν).1 x hx with rfl | rfl
      exacts [hf, h]
    obtain ⟨-, y, y', h1, h2, h3⟩ := h' ν hν
    exact ⟨g, T, _, d, hx, y, y', hs h1, hs h2, h3⟩

/-- Unused coordinates, one at every level, can be put into the sets of a condition. -/
private theorem Cond.occupy (L : Levels V μ a k w) (c : Cond V μ k w f S l) {F : Z → Z}
    (hF : Definable2 V fun x y ↦ y = F x) (hk : ∀ n, F (zfNat n) ∈ nth k n)
    (hf : ∀ n, F (zfNat n) ∉ dom f) :
    ∃ g T, Cond V μ k w g T l ∧ Ext g T l f S l ∧
      ∀ n, l ≤ n → ∀ ν ∈ nth T n, F (zfNat n) ∈ dom ν := by
  obtain ⟨D, hD, hDm⟩ := natSet_mem (V := V) l
  have hw := L.wV
  let Rq (n B : Z) : Prop := B ∈ apply w n ∧ ∃ y ∈ V, y = F n ∧
    ∀ ν ∈ B, y ∈ dom ν ∧ ∀ x ∈ dom ν, x = y
  have hRd : Definable2 V Rq := by
    unfold Rq
    zfdef [hF]
  obtain ⟨U, hU, Y, -, hUf, hUR⟩ := exists_selector_in_model hD hRd (fun x hx ↦ by
    obtain ⟨n, hn, rfl⟩ := (hDm x).mp hx
    obtain ⟨A, hA, h⟩ := (L.sys n).move _ (hk n) ∅ (empty_mem V)
    exact ⟨A, L.mem_model hA, hA, _, trans (apply_mem L.kV (zfNat_mem n)) (hk n), rfl,
      fun ν hν ↦ ⟨(h ν hν).2.1, (h ν hν).1⟩⟩)
  have hr (n) (hn : l ≤ n) : nth U n ∈ nth w n ∧ ∀ ν ∈ nth U n, F (zfNat n) ∈ dom ν ∧
      ∀ x ∈ dom ν, x = F (zfNat n) := by
    obtain ⟨h1, y, -, rfl, h2⟩ := hUR _ ((hDm _).mpr ⟨n, hn, rfl⟩)
    exact ⟨h1, h2⟩
  have d : Cond V μ k w ∅ U l := ⟨empty_mem V, hU, isFunction_empty,
    fun x y h ↦ (ZFSet.notMem_empty _ h).elim, hasInjectionIn_of_subset (dom_mem (empty_mem V))
      (by rw [dom_empty]; exact ZFSet.empty_subset _), isFunction_of_isFunc hUf,
    fun x ↦ by rw [dom_eq_of_isFunc hUf, hDm], fun n hn ↦ (hr n hn).1, fun n _ ν _ x _ hx ↦ by
      rw [dom_empty] at hx
      exact ZFSet.notMem_empty x hx⟩
  obtain ⟨g, T, e, h1, h2⟩ := c.compat L d (fun x y y' _ h ↦ (ZFSet.notMem_empty _ h).elim)
    (fun x hx hu ↦ by
      obtain ⟨n, hn, ν, hν, hx'⟩ := d.uses_iff.mp hu
      exact hf n (((hr n hn).2 ν hν).2 x hx' ▸ hx)) fun x hx ↦ by
        rw [dom_empty] at hx
        exact (ZFSet.notMem_empty x hx).elim
  refine ⟨g, T, e, h1, fun n hn ν hν ↦ ?_⟩
  obtain ⟨ν', hν', hs⟩ := h2.fine n hn ν hν
  obtain ⟨y, hy⟩ := mem_dom.mp ((hr n hn).2 ν' hν').1
  exact mem_dom.mpr ⟨y, hs hy⟩

end Poset

section Generic

variable {N : CTM.{0}} {μ a k w : Z} {G : Set Z}

/-- The forcing adds no subsets of `ω`. -/
private theorem Levels.no_reals (L : Levels N.carrier μ a k w) (hG : IsGeneric L.pos G) {X : Z}
    (hX : X ∈ (N.extend L.pos hG).carrier) (hs : X ⊆ Om) : X ∈ N.carrier := by
  have ho : Om ∈ N.carrier := omega_mem
  have hP := L.pos.P_mem
  have hle := L.pos.le_mem
  obtain ⟨E, hE, hm, ht⟩ := exists_decisions N L.pos hG hX ho
  let R (i p : Z) : Prop := ∀ q ∈ L.pos.P, ZFSet.pair q p ∈ L.pos.le →
    ∃ r ∈ L.pos.P, ZFSet.pair r q ∈ L.pos.le ∧ ZFSet.pair r i ∈ E
  have hR : Definable2 N.carrier R := by
    unfold R
    zfdef
  have hl (i) : Local L (R i) := by
    refine ⟨fun p hp q hq h r hr hrq ↦ h r hr (ForcingPoset.Le.trans hrq hq),
      fun p hp h q hq hqp ↦ ?_⟩
    obtain ⟨r, hr, h'⟩ := h q hqp
    obtain ⟨s, hs, hsr, h1⟩ := h' r hr.mem_left (L.pos.le_refl r hr.mem_left)
    exact ⟨s, hs, ForcingPoset.Le.trans hsr hr, h1⟩
  let Q (p : Z) : Prop := ∀ i ∈ Om, R i p ∨ ∀ s ∈ L.pos.P, ZFSet.pair s p ∈ L.pos.le → ¬ R i s
  have hQ : Definable1 N.carrier Q := by
    unfold Q
    zfdef [hR]
  obtain ⟨p, hpG, hp, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
    obtain ⟨f, S, l, rfl, c⟩ := L.mem_pos.mp hq
    obtain ⟨g, T, d, hx, h⟩ := L.decide_all hR (fun i _ ↦ hl i) c
    exact ⟨_, d.mem_pos L, (L.le_iff c d).mpr hx, fun i hi ↦ (h i hi).imp_right
      fun h s _ hs ↦ h s hs⟩
  have hpM := trans hP (hG.subset hpG)
  have : X = ZFSet.sep (fun i ↦ R i p) Om := by
    ext i
    rw [ZFSet.mem_sep]
    constructor
    · intro hi
      have hiO := hs hi
      obtain ⟨q, hq, hqi⟩ := (ht i hiO).mp hi
      refine ⟨hiO, (hp i hiO).resolve_right fun h ↦ ?_⟩
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hpG hq
      refine h r (hG.subset hr) hrp fun s hsP hsr ↦ ⟨s, hsP, L.pos.le_refl s hsP, ?_⟩
      exact hm q s i (ForcingPoset.Le.trans hsr hrq) hqi
    · rintro ⟨hiO, h⟩
      have hiM := trans ho hiO
      obtain ⟨r, hr, hri, -⟩ := hG.meets_definable_denseBelow hpG
        (Q := fun r ↦ ZFSet.pair r i ∈ E) (by zfdef) fun q hq hqp ↦ h q hq hqp
      exact (ht i hiO).mpr ⟨r, hr, hri⟩
  exact this ▸ sep_mem_of_definable (by zfdef [hR]) ho

/-- An indexing of coordinates at all levels by the members of one set. -/
private structure Index (V : Set Z) (k J c : Z) : Prop where
  JV : J ∈ V
  cV : c ∈ V
  mem : ∀ n, ∀ x ∈ J, apply c (ZFSet.pair (zfNat n) x) ∈ nth k n
  inj : ∀ n, ∀ x ∈ J, ∀ y ∈ J, apply c (ZFSet.pair (zfNat n) x) = apply c (ZFSet.pair (zfNat n) y) →
    x = y

/-- The generic function. -/
private def genFn (N : CTM.{0}) {P : ForcingPoset N.carrier} (G : Set Z) : Z :=
  ZFSet.sUnion (dom (genericSet P G))

private theorem pair_mem_genFn {P : ForcingPoset N.carrier} (hG : IsGeneric P G) {z : Z} :
    z ∈ genFn N (P := P) G ↔ ∃ f S, ZFSet.pair f S ∈ G ∧ z ∈ f := by
  rw [genFn, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨f, hf, hz⟩
    obtain ⟨S, hS⟩ := mem_dom.mp hf
    exact ⟨f, S, (mem_genericSet hG.subset).mp hS, hz⟩
  · exact fun ⟨f, S, h, hz⟩ ↦ ⟨f, mem_dom.mpr ⟨S, (mem_genericSet hG.subset).mpr h⟩, hz⟩

private theorem Levels.genFn_fn (L : Levels N.carrier μ a k w) (hG : IsGeneric L.pos G) :
    IsFunction (genFn N (P := L.pos) G) ∧
      ∀ x y, ZFSet.pair x y ∈ genFn N (P := L.pos) G → y ∈ μ := by
  have key {f S} (h : ZFSet.pair f S ∈ G) : ∃ l, Cond N.carrier μ k w f S l := by
    obtain ⟨f', S', l, e, c⟩ := L.mem_pos.mp (hG.subset h)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨l, c⟩
  refine ⟨⟨fun z hz ↦ ?_, fun x y y' h h' ↦ ?_⟩, fun x y h ↦ ?_⟩
  · obtain ⟨f, S, h, hz⟩ := (pair_mem_genFn hG).mp hz
    obtain ⟨l, c⟩ := key h
    exact c.fn.1 z hz
  · obtain ⟨f, S, h, hy⟩ := (pair_mem_genFn hG).mp h
    obtain ⟨g, T, h', hy'⟩ := (pair_mem_genFn hG).mp h'
    obtain ⟨r, hr, h1, h2⟩ := hG.directed h h'
    obtain ⟨l, c⟩ := key h
    obtain ⟨m, d⟩ := key h'
    obtain ⟨g', T', n, rfl, e⟩ := L.mem_pos.mp (hG.subset hr)
    exact e.fn.2 _ _ _ (((L.le_iff c e).mp h1).sub hy) (((L.le_iff d e).mp h2).sub hy')
  · obtain ⟨f, S, h, hy⟩ := (pair_mem_genFn hG).mp h
    obtain ⟨l, c⟩ := key h
    exact (c.typ _ _ hy).2

private theorem Levels.genFn_dom (L : Levels N.carrier μ a k w) (hG : IsGeneric L.pos G) {n : ℕ}
    {x : Z} (hx : x ∈ nth k n) : x ∈ dom (genFn N (P := L.pos) G) := by
  have hxV : x ∈ N.carrier := trans (apply_mem L.kV (zfNat_mem n)) hx
  obtain ⟨p, hp, ⟨f, -, S, -, rfl, h⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ ∃ f ∈ N.carrier, ∃ S ∈ N.carrier, p = ZFSet.pair f S ∧ x ∈ dom f) (by zfdef)
    fun q hq _ ↦ by
      obtain ⟨f, S, l, rfl, c⟩ := L.mem_pos.mp hq
      obtain ⟨g, T, m, hm, d, h1⟩ := c.longer L n
      obtain ⟨g', e, h2, h3⟩ := d.put L hm hx
      exact ⟨_, e.mem_pos L, (L.le_iff c e).mpr (h2.trans h1), g', e.fV, T, e.SV, rfl, h3⟩
  obtain ⟨y, hy⟩ := mem_dom.mp h
  exact mem_dom.mpr ⟨y, (pair_mem_genFn hG).mpr ⟨f, S, hp, hy⟩⟩

/-- The forcing adds as many sequences as there are blocks of `μ⁺` indices. -/
private theorem Levels.many (L : Levels N.carrier μ a k w) (hG : IsGeneric L.pos G) {J c lam e : Z}
    (I : Index N.carrier k J c) (hl : lam ∈ N.carrier) (he : e ∈ N.carrier)
    (hei : IsInjection (ZFSet.prod lam (cardSuccIn N.carrier μ)) J e) :
    HasInjectionIn (N.extend L.pos hG).carrier lam
      (funsIn (N.extend L.pos hG).carrier Om μ) := by
  have hμ := L.mu
  have hν := cardSuccIn_mem (M := N.carrier) hμ
  have hc := I.cV
  have hJ := I.JV
  have hsub : N.carrier ⊆ (N.extend L.pos hG).carrier := subset_genericExtension _ hG.one_mem
  have hee {i ζ : Z} (hi : i ∈ lam) (hζ : ζ ∈ cardSuccIn N.carrier μ) :
      apply e (ZFSet.pair i ζ) ∈ J := apply_mem_codomain hei.1 (ZFSet.pair_mem_prod.mpr ⟨hi, hζ⟩)
  -- a condition which reserves an index
  let Q (i ζ p : Z) : Prop := ∃ f ∈ N.carrier, ∃ S ∈ N.carrier, p = ZFSet.pair f S ∧
    ∀ n ∈ dom S, ∀ ν ∈ apply S n, apply c (ZFSet.pair n (apply e (ZFSet.pair i ζ))) ∈ dom ν
  have h1 : ∀ i ∈ lam, ∃ p ∈ G, ∃ ζ ∈ cardSuccIn N.carrier μ, Q i ζ p := by
    intro i hi
    have hiV := trans hl hi
    obtain ⟨p, hp, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun p ↦ ∃ ζ ∈ cardSuccIn N.carrier μ, Q i ζ p) (by unfold Q; zfdef) fun q hq _ ↦ by
        obtain ⟨f, S, l, rfl, d⟩ := L.mem_pos.mp hq
        have hdf := dom_mem (M := N.carrier) d.fV
        obtain ⟨ζ, hζ, hfree⟩ : ∃ ζ ∈ cardSuccIn N.carrier μ, ∀ n ∈ Om,
            apply c (ZFSet.pair n (apply e (ZFSet.pair i ζ))) ∉ dom f := by
          by_contra! hno
          refine not_hasInjectionIn_cardSuccIn hμ (hasInjectionIn_trans hν hdf hμ
            (hasInjectionIn_of_selector hν hdf (P := fun ζ x ↦ ∃ n ∈ Om,
              x = apply c (ZFSet.pair n (apply e (ZFSet.pair i ζ))))
              (by have ho : Om ∈ N.carrier := omega_mem
                  zfdef) (fun ζ hζ ↦ ?_)
              fun ζ hζ ζ' hζ' x _ h h' ↦ ?_) d.sz)
          · obtain ⟨n, hn, h⟩ := hno ζ hζ
            exact ⟨_, h, n, hn, rfl⟩
          · obtain ⟨n, hn, rfl⟩ := h
            obtain ⟨m, hm, h⟩ := h'
            obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
            have h1 := I.mem n _ (hee hi hζ)
            have h2 := I.mem m _ (hee hi hζ')
            obtain rfl := L.disj n m _ h1 (h ▸ h2)
            have := hei.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hi, hζ⟩)
              (ZFSet.pair_mem_prod.mpr ⟨hi, hζ'⟩) (I.inj n _ (hee hi hζ) _ (hee hi hζ') h)
            exact (ZFSet.pair_inj.mp this).2
        have hζV := trans hν hζ
        obtain ⟨g, T, d', hx, h⟩ := d.occupy L
          (F := fun n ↦ apply c (ZFSet.pair n (apply e (ZFSet.pair i ζ)))) (by zfdef)
          (fun n ↦ I.mem n _ (hee hi hζ)) fun n ↦ hfree _ (zfNat_mem_omega n)
        refine ⟨_, d'.mem_pos L, (L.le_iff d d').mpr hx, ζ, hζ, g, d'.fV, T, d'.SV, rfl, ?_⟩
        intro x hx ν hν
        obtain ⟨n, hn, rfl⟩ := (d'.len x).mp hx
        exact h n hn ν hν
    exact ⟨p, hp, h⟩
  -- the reserved index gives a sequence different from the others
  have h2 : ∀ i ∈ lam, ∀ ζ ∈ cardSuccIn N.carrier μ, ∀ p ∈ G, Q i ζ p → ∀ x ∈ J,
      x ≠ apply e (ZFSet.pair i ζ) → ∃ n ∈ Om, apply (genFn N (P := L.pos) G)
        (apply c (ZFSet.pair n (apply e (ZFSet.pair i ζ)))) ≠
        apply (genFn N (P := L.pos) G) (apply c (ZFSet.pair n x)) := by
    intro i hi ζ hζ p hp hQ x hx hne
    have hy := hee hi hζ
    generalize hyy : apply e (ZFSet.pair i ζ) = y at hy hne hQ
    have hyV := trans hJ hy
    have hxV := trans hJ hx
    obtain ⟨f, -, S, -, rfl, hS⟩ := hQ
    rw [hyy] at hS
    have ho : Om ∈ N.carrier := omega_mem
    obtain ⟨q, hq, ⟨g, -, T, -, rfl, n, hn, u, -, u', -, h3, h4, h5⟩, -⟩ :=
      hG.meets_definable_denseBelow hp
        (Q := fun q ↦ ∃ g ∈ N.carrier, ∃ T ∈ N.carrier, q = ZFSet.pair g T ∧ ∃ n ∈ Om,
          ∃ u ∈ N.carrier, ∃ u' ∈ N.carrier, ZFSet.pair (apply c (ZFSet.pair n y)) u ∈ g ∧
            ZFSet.pair (apply c (ZFSet.pair n x)) u' ∈ g ∧ u ≠ u') (by zfdef) fun q hq hqp ↦ by
        obtain ⟨f', S', l, e', d⟩ := L.mem_pos.mp (hG.subset hp)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
        obtain ⟨g, T, m, rfl, d'⟩ := L.mem_pos.mp hq
        have hxt := (L.le_iff d d').mp hqp
        obtain ⟨ν, hν⟩ := (L.sys m).nonempty (d'.mem m le_rfl)
        obtain ⟨ν', hν', hs⟩ := hxt.fine m le_rfl ν hν
        have h6 := hS _ (d.nat.mpr hxt.le) ν' hν'
        obtain ⟨v, hv⟩ := mem_dom.mp h6
        have h7 := d'.free m le_rfl ν hν _ (mem_dom.mpr ⟨v, hs hv⟩)
        obtain ⟨g', T', m', d1, h8, u, u', h9, h10, h11⟩ := d'.separate L (I.mem m y hy)
          (I.mem m x hx) (fun h ↦ hne (I.inj m _ hy _ hx h).symm) h7
        exact ⟨_, d1.mem_pos L, (L.le_iff d' d1).mpr h8, g', d1.fV, T', d1.SV, rfl, _,
          zfNat_mem_omega m, u, trans hμ (d1.typ _ _ h9).2, u', trans hμ (d1.typ _ _ h10).2,
          h9, h10, h11⟩
    have hgf := (L.genFn_fn hG).1
    refine ⟨n, hn, ?_⟩
    rw [apply_eq_of_mem hgf ((pair_mem_genFn hG).mpr ⟨g, T, hq, h3⟩),
      apply_eq_of_mem hgf ((pair_mem_genFn hG).mpr ⟨g, T, hq, h4⟩)]
    exact h5
  have hgM : genFn N (P := L.pos) G ∈ (N.extend L.pos hG).carrier :=
    sUnion_mem (dom_mem (genericSet_mem_genericExtension L.pos hG.toIsFilter))
  have hcM := hsub hc
  have heM := hsub he
  have hνM := hsub hν
  have hJM := hsub hJ
  have hoM : Om ∈ (N.extend L.pos hG).carrier := omega_mem
  obtain ⟨hgf, hgμ⟩ := L.genFn_fn hG
  generalize hgg : genFn N (P := L.pos) G = γ at *
  refine hasInjectionIn_of_selector (hsub hl) (funsIn_mem hoM (hsub hμ))
    (P := fun i h ↦ ∃ ζ ∈ cardSuccIn N.carrier μ,
      (∀ n ∈ Om, apply h n = apply γ (apply c (ZFSet.pair n (apply e (ZFSet.pair i ζ))))) ∧
      ∀ x ∈ J, x ≠ apply e (ZFSet.pair i ζ) → ∃ n ∈ Om, apply h n ≠ apply γ
        (apply c (ZFSet.pair n x))) ?_ (fun i hi ↦ ?_) fun i hi i' hi' h _ hh hh' ↦ ?_
  · generalize cardSuccIn N.carrier μ = ν' at hνM
    zfdef
  · obtain ⟨p, hp, ζ, hζ, hQ⟩ := h1 i hi
    have hy := hee hi hζ
    have hiM := trans (hsub hl) hi
    have hζM := trans hνM hζ
    have hyM := trans hJM hy
    obtain ⟨h, hh, hhf, hhd, hha⟩ := mkFuncIn_mem (M := (N.extend L.pos hG).carrier) hoM
      (F := fun n ↦ apply γ (apply c (ZFSet.pair n (apply e (ZFSet.pair i ζ)))))
      (fun n hn ↦ apply_mem hgM (apply_mem hcM (pair_mem (trans hoM hn) hyM))) (by zfdef)
    refine ⟨h, (mem_funsIn hoM (hsub hμ)).mpr ⟨hh, isFunc_of_apply_mem hhf hhd fun n hn ↦ ?_⟩,
      ζ, hζ, hha, fun x hx hne ↦ ?_⟩
    · rw [hha n hn]
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact hgμ _ _ (pair_apply_mem hgf (hgg ▸ L.genFn_dom hG (I.mem n _ hy)))
    · obtain ⟨n, hn, h⟩ := h2 i hi ζ hζ p hp hQ x hx hne
      exact ⟨n, hn, by rwa [hha n hn]⟩
  · obtain ⟨ζ, hζ, h3, h4⟩ := hh
    obtain ⟨ζ', hζ', h3', h4'⟩ := hh'
    by_contra hne
    obtain ⟨n, hn, h⟩ := h4 _ (hee hi' hζ') fun h ↦ hne (ZFSet.pair_inj.mp (hei.apply_inj
      (ZFSet.pair_mem_prod.mpr ⟨hi', hζ'⟩) (ZFSet.pair_mem_prod.mpr ⟨hi, hζ⟩) h)).1.symm
    exact h (h3' n hn)


/-- The size of the sequences exceeds the second successor of an infinite cardinal which is at least
the continuum. -/
private def Gap (V : Set Z) [TransitiveModel V] : Prop :=
  ∃ K ∈ V, HasInjectionIn V Om K ∧ HasInjectionIn V (powersetIn V Om) K ∧
    ¬ HasInjectionIn V (funsIn V Om K) (cardSuccIn V (cardSuccIn V K))

/-- The iterated cardinal successor. -/
private def up (V : Set Z) [TransitiveModel V] (μ : Z) : ℕ → Z
  | 0 => μ
  | n + 1 => cardSuccIn V (up V μ n)

private theorem up_mem {V : Set Z} [TransitiveModel V] (h : μ ∈ V) : ∀ n, up V μ n ∈ V
  | 0 => h
  | n + 1 => cardSuccIn_mem (up_mem h n)

private theorem up_card {V : Set Z} [TransitiveModel V] (h : μ ∈ V) (hc : IsCardinalIn V μ) :
    ∀ n, IsCardinalIn V (up V μ n)
  | 0 => hc
  | n + 1 => isCardinalIn_cardSuccIn (up_mem h n)

private theorem up_succ {V : Set Z} [TransitiveModel V] (h : μ ∈ V) (hc : IsCardinalIn V μ)
    (n : ℕ) : up V μ n ∈ up V μ (n + 1) :=
  mem_cardSuccIn_of_isOrdinal (up_mem h n) (up_card h hc n).1

private theorem up_le {V : Set Z} [TransitiveModel V] (h : μ ∈ V) (hc : IsCardinalIn V μ)
    {m n : ℕ} (hmn : m ≤ n) : up V μ m ⊆ up V μ n := by
  induction hmn with
  | refl => exact fun _ h ↦ h
  | step _ ih => exact fun x hx ↦ (up_card h hc _).1.isTransitive.mem_trans (ih hx) (up_succ h hc _)

/-- The extension has the required gap. -/
private theorem Levels.gap (L : Levels N.carrier μ a k w) {J c : Z}
    (hp : HasInjectionIn N.carrier (powersetIn N.carrier μ) (cardSuccIn N.carrier μ))
    (I : Index N.carrier k J c) (hJ : HasInjectionIn N.carrier (up N.carrier μ 5) J) :
    ∃ N' : CTM.{0}, Gap N'.carrier := by
  obtain ⟨G, hG, -⟩ := exists_generic N L.pos L.pos.one_mem_P
  have hμ := L.mu
  have hc := L.card
  have hsub : N.carrier ⊆ (N.extend L.pos hG).carrier := subset_genericExtension _ hG.one_mem
  have hm := up_mem (V := N.carrier) hμ
  have ho (n) : Om ⊆ up N.carrier μ n := fun x hx ↦ up_le hμ hc n.zero_le (L.om hx)
  have hreg := isRegularCardinalIn_cardSuccIn (hm 1) (up_card hμ hc 1) (ho 1)
  have hs (n) (hn : 2 ≤ n) : cardSuccIn (N.extend L.pos hG).carrier (up N.carrier μ n) =
      up N.carrier μ (n + 1) :=
    hasKappaCC_cardSuccIn_eq N L.pos (hm 2) hreg.1 hreg.2 (L.cc hp) hG (hm n)
      (up_card hμ hc n).1 (up_le hμ hc (n := n + 1) (by omega))
  have hprod : HasInjectionIn N.carrier (ZFSet.prod (up N.carrier μ 5)
      (cardSuccIn N.carrier μ)) J :=
    hasInjectionIn_trans (prod_mem (hm 5) (hm 1)) (hm 5) I.JV
      (hasInjectionIn_prod_of_bounds (hm 5) (up_card hμ hc 5) (ho 5) (hm 5) (hm 1)
        (hasInjectionIn_refl (hm 5)) (hasInjectionIn_of_subset (hm 1)
          (up_le (n := 5) hμ hc (Nat.succ_le_succ (Nat.zero_le 4))))) hJ
  obtain ⟨e, he, hei⟩ := hprod
  have hmany := L.many hG I (hm 5) he hei
  refine ⟨N.extend L.pos hG, up N.carrier μ 2, hsub (hm 2),
    hasInjectionIn_of_subset omega_mem (ho 2), ?_, fun h ↦ ?_⟩
  · have hPO : powersetIn (N.extend L.pos hG).carrier Om = powersetIn N.carrier Om := by
      ext X
      rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
      exact ⟨fun ⟨h, h'⟩ ↦ ⟨L.no_reals hG h h', h'⟩, fun ⟨h, h'⟩ ↦ ⟨hsub h, h'⟩⟩
    rw [hPO]
    refine HasInjectionIn.mono ?_ hsub
    have h1 : powersetIn N.carrier Om ⊆ powersetIn N.carrier μ := fun X hX ↦ by
      obtain ⟨h, h'⟩ := (mem_powersetIn omega_mem).mp hX
      exact (mem_powersetIn hμ).mpr ⟨h, fun x hx ↦ L.om (h' hx)⟩
    have h2 := powersetIn_mem (M := N.carrier) omega_mem
    have h3 := powersetIn_mem (M := N.carrier) hμ
    exact hasInjectionIn_trans h2 h3 (hm 2) (hasInjectionIn_of_subset h2 h1)
      (hasInjectionIn_trans h3 (hm 1) (hm 2) hp
        (hasInjectionIn_of_subset (hm 1) (up_le hμ hc (by omega))))
  · rw [hs 2 le_rfl, hs 3 (by omega)] at h
    have h5 := hs 4 (by omega)
    have hO : Om ∈ (N.extend L.pos hG).carrier := omega_mem
    have hf1 := funsIn_mem hO (hsub hμ)
    have hf2 := funsIn_mem hO (hsub (hm 2))
    refine not_hasInjectionIn_cardSuccIn (hsub (hm 4)) (h5 ▸ ?_)
    refine hasInjectionIn_trans (hsub (hm 5)) hf1 (hsub (hm 4)) hmany (hasInjectionIn_trans hf1 hf2
      (hsub (hm 4)) (hasInjectionIn_of_subset hf1 fun g hg ↦ ?_) h)
    obtain ⟨h1, h2⟩ := (mem_funsIn hO (hsub hμ)).mp hg
    exact (mem_funsIn hO (hsub (hm 2))).mpr ⟨h1, isFunc_mono h2 (up_le hμ hc (Nat.zero_le 2))⟩

/-- Systems survive in extensions without new short sequences. -/
private theorem Sys.lift {M N : Set Z} [TransitiveModel M] [TransitiveModel N] {κ b K W : Z}
    (h : ShortSequences M N κ) (ho : κ.IsOrdinal) (hb : b ∈ κ) (hW : W ∈ M)
    (s : Sys M b K W) : Sys N b K W := by
  have hsm {A B d : Z} (hA : A ∈ N) (hB : B ∈ M) (hs : A ⊆ B) (hd : d ∈ κ)
      (hi : HasInjectionIn N A d) := h.small hd hA hB hs hi
  refine ⟨fun A hA ν hν ↦ ?_, s.dom, s.ne, fun A hA B hB hBA ↦ ?_, fun F hF hFW ⟨d, hd, hi⟩ ↦ ?_,
    fun A hA ↦ h.up (s.small A hA), s.split, fun ξ hξ c _ ↦ ?_⟩
  · obtain ⟨h1, h2, h3⟩ := s.func A hA ν hν
    exact ⟨h1, h2, h.up h3⟩
  · have hAM := trans hW hA
    have hbN := h.subset (trans h.bound hb)
    exact s.ultra A hA B (hsm hB hAM hBA hb (hasInjectionIn_trans hB (h.subset hAM) hbN
      (hasInjectionIn_of_subset hB hBA) (h.up (s.small A hA)))).1 hBA
  · obtain ⟨h1, h2⟩ := hsm hF hW hFW (ho.isTransitive.mem_trans hd hb) hi
    exact s.meet F h1 hFW ⟨d, hd, h2⟩
  · by_cases hc : c ∈ M
    · exact s.move ξ hξ c hc
    · obtain ⟨A, hA, h1⟩ := s.move ξ hξ ∅ (empty_mem M)
      refine ⟨A, hA, fun ν hν ↦ ⟨(h1 ν hν).1, (h1 ν hν).2.1, fun hp ↦ hc ?_⟩⟩
      exact (of_pair_mem (trans (trans (trans hW hA) hν) hp)).2

/-- After collapsing `2 ^ μ` to `μ⁺`, the cardinal arithmetic hypothesis of the chain condition
holds. -/
private theorem Levels.collapse (L : Levels N.carrier μ a k w) {J c π : Z}
    (I : Index N.carrier k J c) (hπ : π ∈ N.carrier) (hπc : IsCardinalIn N.carrier π)
    (hπμ : μ ∈ π) (hP : HasInjectionIn N.carrier (powersetIn N.carrier (ZFSet.prod
      (cardSuccIn N.carrier μ) (powersetIn N.carrier μ))) π)
    (hJ : HasInjectionIn N.carrier (up N.carrier π 6) J) :
    ∃ N' : CTM.{0}, Gap N'.carrier := by
  have hμ := L.mu
  have hs := cardSuccIn_mem (M := N.carrier) hμ
  have hB := powersetIn_mem (M := N.carrier) hμ
  have hD := prod_mem hs hB
  have hi := definable_hasInjectionIn (V := N.carrier)
  let A := ZFSet.sep (fun p ↦ IsFunction p ∧ HasInjectionIn N.carrier (dom p) μ)
    (powersetIn N.carrier (ZFSet.prod (cardSuccIn N.carrier μ) (powersetIn N.carrier μ)))
  have hA : A ∈ N.carrier := sep_mem_of_definable (by zfdef [hi, isfun_def]) (powersetIn_mem hD)
  have hAm {p : Z} : p ∈ A ↔ p ∈ N.carrier ∧ p ⊆ ZFSet.prod (cardSuccIn N.carrier μ)
      (powersetIn N.carrier μ) ∧ IsFunction p ∧ HasInjectionIn N.carrier (dom p) μ := by
    rw [ZFSet.mem_sep, mem_powersetIn hD, and_assoc]
  have h0 : ∅ ∈ A := hAm.mpr ⟨empty_mem _, ZFSet.empty_subset _, isFunction_empty,
    hasInjectionIn_of_subset (dom_mem (empty_mem _))
      (by rw [dom_empty]; exact ZFSet.empty_subset _)⟩
  let P := ForcingPoset.ofExtension hA h0
  have hle {p q : Z} : P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p := ForcingPoset.ofExtension_le
  have hcl : ClosedBelow P (cardSuccIn N.carrier μ) := .of_partial_functions hμ L.card L.om hAm hle
  obtain ⟨G, hG, -⟩ := exists_generic N P P.one_mem_P
  have hso := isOrdinal_cardSuccIn (M := N.carrier) hμ
  have hμs := mem_cardSuccIn_of_isOrdinal (M := N.carrier) hμ L.card.1
  have hS := hcl.sequences hs hso hG
  have hsub := hS.subset
  have hpow : powersetIn (N.extend P hG).carrier μ = powersetIn N.carrier μ :=
    hS.powersetIn_eq hμs hμ (hasInjectionIn_refl hμ)
  have hgen : HasInjectionIn (N.extend P hG).carrier (powersetIn N.carrier μ)
      (cardSuccIn N.carrier μ) := by
    refine hasInjectionIn_of_generic_function N hs hB (fun p hp ↦ (hAm.mp hp).2.2.1)
      (fun h ↦ (hle.mp h).2.2) (fun p hp b hb ↦ ?_) hG
    obtain ⟨hpM, hpD, hpf, hpc⟩ := hAm.mp hp
    obtain ⟨i, hi, hip⟩ : ∃ i ∈ cardSuccIn N.carrier μ, i ∉ dom p := by
      by_contra! hno
      exact not_hasInjectionIn_cardSuccIn hμ (hasInjectionIn_trans hs (dom_mem hpM) hμ
        (hasInjectionIn_of_subset hs hno) hpc)
    have hiM := trans hs hi
    have hbM := trans hB hb
    have hq : insert (ZFSet.pair i b) p ∈ P.P := by
      refine hAm.mpr ⟨insert_mem (pair_mem hiM hbM) hpM, fun z hz ↦ ?_,
        isFunction_insert_pair hpf hip, ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        exacts [ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩, hpD hz]
      · have : insert i (dom p) = {i} ∪ dom p := by
          ext z
          rw [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
        rw [dom_insert_pair, this]
        exact hasInjectionIn_union_of_card hμ L.card L.om (singleton_mem hiM) (dom_mem hpM)
          (hasInjectionIn_singleton hiM hμ (L.om ZFSet.omega_zero)) hpc
    exact ⟨_, hle.mpr ⟨hq, hp, fun z hz ↦ ZFSet.mem_insert_of_mem _ hz⟩, i, hi,
      ZFSet.mem_insert _ _⟩
  have hsuc := hS.successor hμs
  have hPπ : HasInjectionIn N.carrier P.P π := hasInjectionIn_trans hA (powersetIn_mem hD) hπ
    (hasInjectionIn_of_subset hA (show A ⊆ _ from ZFSet.sep_subset)) hP
  have hoπ : Om ⊆ π := fun x hx ↦ hπc.1.isTransitive.mem_trans (L.om hx) hπμ
  have hcard (n) : IsCardinalIn (N.extend P hG).carrier (up N.carrier π (n + 1)) := by
    refine small_poset_preserves_cardinals_gt N P hπ hπc hoπ hPπ hG (up_mem hπ _)
      (up_card hπ hπc _) ?_
    exact up_le hπ hπc (Nat.succ_le_succ n.zero_le) (up_succ hπ hπc 0)
  have hupN := up_mem (V := (N.extend P hG).carrier) (hsub hμ)
  have hμc := hS.cardinal hμ (hso.isTransitive _ hμs) L.card
  have hlt (n) : up (N.extend P hG).carrier μ n ∈ up N.carrier π (n + 1) := by
    induction n with
    | zero => exact (up_card hπ hπc 1).1.isTransitive.mem_trans hπμ (up_succ hπ hπc 0)
    | succ n ih =>
      have h1 := (hcard n).cardSuccIn_subset (hsub (up_mem hπ _)) ih
      have h2 := up_succ hπ hπc (n + 1)
      rcases (up_card (hsub hμ) hμc (n + 1)).1.mem_or_subset (up_card hπ hπc (n + 2)).1 with h | h
      · exact h
      · exact (ZFSet.mem_irrefl _ (h1 (h h2))).elim
  have hinS : ∀ n, nth a n ∈ cardSuccIn N.carrier μ := fun n ↦
    hso.isTransitive.mem_trans (L.lt n) hμs
  have L' : Levels (N.extend P hG).carrier μ a k w := ⟨hsub hμ, hμc, L.om, hsub L.aV, hsub L.kV,
    hsub L.wV, L.kf, L.kd, L.wf, L.wd, fun n ↦ (L.sys n).lift hS hso (hinS n)
      (apply_mem L.wV (zfNat_mem n)), L.lt, L.ord, L.big, L.inc, L.disj⟩
  refine L'.gap (hpow ▸ hsuc ▸ hgen) ⟨hsub I.JV, hsub I.cV, I.mem, I.inj⟩ ?_
  exact hasInjectionIn_trans (hupN 5) (hsub (up_mem hπ 6)) (hsub I.JV) (hasInjectionIn_of_subset
    (hupN 5) ((up_card hπ hπc 6).1.isTransitive _ (hlt 5))) (hJ.mono hsub)

end Generic

section Supply

variable {V : Set Z} [TransitiveModel V] {κ : Z}

/-- The axioms of a system with bounded quantifiers. -/
private def SysF (V : Set Z) (a K W : Z) : Prop :=
  (∀ A ∈ W, ∀ ν ∈ A, IsFunction ν ∧ (∀ x ∈ dom ν, x ∈ K ∧ x ∉ a) ∧ (∀ y ∈ ran ν, y ∈ a) ∧
    HasInjectionIn V (dom ν) a) ∧
  (∀ A ∈ W, ∀ ν ∈ A, ∀ ν' ∈ A, dom ν = dom ν') ∧
  (∀ A ∈ W, ∃ ν ∈ A, ν ∈ A) ∧
  (∀ A ∈ W, ∀ B ∈ V, B ⊆ A → B ∈ W ∨ ∃ C ∈ W, C ⊆ A ∧ ∀ x ∈ A, x ∈ C ↔ x ∉ B) ∧
  (∀ F ∈ V, F ⊆ W → (∃ δ ∈ a, HasInjectionIn V F δ) →
    ∃ B ∈ W, ∀ ν ∈ B, (∀ A ∈ F, ∃ ν' ∈ A, ν' ⊆ ν) ∧
      ∀ x ∈ dom ν, ∃ A ∈ F, ∃ ν' ∈ A, x ∈ dom ν') ∧
  (∀ A ∈ W, HasInjectionIn V A a) ∧
  (∀ ξ ∈ K, ξ ∉ a → ∀ η ∈ K, η ∉ a → ξ ≠ η → ∃ A ∈ W, ∀ ν ∈ A, (∀ x ∈ dom ν, x = ξ ∨ x = η) ∧
    ∃ c ∈ ran ν, ∃ d ∈ ran ν, ZFSet.pair ξ c ∈ ν ∧ ZFSet.pair η d ∈ ν ∧ c ≠ d) ∧
  (∀ ξ ∈ K, ξ ∉ a → ∀ c ∈ V, ∃ A ∈ W, ∀ ν ∈ A,
    (∀ x ∈ dom ν, x = ξ) ∧ ξ ∈ dom ν ∧ ZFSet.pair ξ c ∉ ν)

omit [TransitiveModel V] in
private theorem sys_iff {a K W : Z} : Sys V a (K \ a) W ↔ SysF V a K W := by
  constructor
  · intro s
    refine ⟨fun A hA ν hν ↦ ?_, s.dom, fun A hA ↦ ?_, fun A hA B hB hBA ↦ ?_, s.meet, s.small,
      fun ξ hξ hξ' η hη hη' h ↦ ?_, fun ξ hξ hξ' ↦ s.move ξ (ZFSet.mem_sdiff.mpr ⟨hξ, hξ'⟩)⟩
    · obtain ⟨h1, h2, h3⟩ := s.func A hA ν hν
      refine ⟨h1, fun x hx ↦ ?_, fun y hy ↦ ?_, h3⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact ZFSet.mem_sdiff.mp (h2 x y hy).1
      · obtain ⟨x, hx⟩ := mem_ran.mp hy
        exact (h2 x y hx).2
    · obtain ⟨ν, hν⟩ := s.nonempty hA
      exact ⟨ν, hν, hν⟩
    · refine (s.ultra A hA B hB hBA).imp_right fun h ↦ ⟨_, h,
        fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1, fun x hx ↦ ?_⟩
      rw [ZFSet.mem_sdiff, and_iff_right hx]
    · obtain ⟨A, hA, h⟩ := s.split ξ (ZFSet.mem_sdiff.mpr ⟨hξ, hξ'⟩) η
        (ZFSet.mem_sdiff.mpr ⟨hη, hη'⟩) h
      refine ⟨A, hA, fun ν hν ↦ ?_⟩
      obtain ⟨h1, c, d, h2, h3, h4⟩ := h ν hν
      exact ⟨h1, c, mem_ran.mpr ⟨_, h2⟩, d, mem_ran.mpr ⟨_, h3⟩, h2, h3, h4⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩
    refine ⟨fun A hA ν hν ↦ ?_, h2, fun h ↦ ?_, fun A hA B hB hBA ↦ ?_, h5, h6,
      fun ξ hξ η hη h ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨h1, h2, h3, h4⟩ := h1 A hA ν hν
      exact ⟨h1, fun x y h ↦ ⟨ZFSet.mem_sdiff.mpr (h2 x (mem_dom.mpr ⟨y, h⟩)),
        h3 y (mem_ran.mpr ⟨x, h⟩)⟩, h4⟩
    · obtain ⟨ν, hν, -⟩ := h3 ∅ h
      exact ZFSet.notMem_empty ν hν
    · refine (h4 A hA B hB hBA).imp_right fun ⟨C, hC, hCA, h⟩ ↦ ?_
      have : A \ B = C := by
        ext x
        rw [ZFSet.mem_sdiff]
        exact ⟨fun ⟨h1, h2⟩ ↦ (h x h1).mpr h2, fun h1 ↦ ⟨hCA h1, (h x (hCA h1)).mp h1⟩⟩
      exact this ▸ hC
    · obtain ⟨hξ, hξ'⟩ := ZFSet.mem_sdiff.mp hξ
      obtain ⟨hη, hη'⟩ := ZFSet.mem_sdiff.mp hη
      obtain ⟨A, hA, h⟩ := h7 ξ hξ hξ' η hη hη' h
      refine ⟨A, hA, fun ν hν ↦ ?_⟩
      obtain ⟨h1, c, -, d, -, h2⟩ := h ν hν
      exact ⟨h1, c, d, h2⟩
    · obtain ⟨hξ, hξ'⟩ := ZFSet.mem_sdiff.mp hξ
      exact h8 ξ hξ hξ'

omit [TransitiveModel V] in
private theorem Sys.restrict {b K K' W W' : Z} (s : Sys V b K W) (hK : K' ⊆ K)
    (hW : ∀ A, A ∈ W' ↔ A ∈ W ∧ ∀ ν ∈ A, ∀ x ∈ Forcing.dom ν, x ∈ K') : Sys V b K' W' := by
  refine ⟨fun A hA ν hν ↦ ?_, fun A hA ↦ s.dom A ((hW A).mp hA).1, fun h ↦ s.ne ((hW _).mp h).1,
    fun A hA B hB hBA ↦ ?_, fun F hF hFW hs ↦ ?_, fun A hA ↦ s.small A ((hW A).mp hA).1,
    fun ξ hξ η hη hne ↦ ?_, fun ξ hξ c hc ↦ ?_⟩
  · obtain ⟨hA, h⟩ := (hW A).mp hA
    obtain ⟨h1, h2, h3⟩ := s.func A hA ν hν
    exact ⟨h1, fun x y hxy ↦ ⟨h ν hν x (mem_dom.mpr ⟨y, hxy⟩), (h2 x y hxy).2⟩, h3⟩
  · obtain ⟨hA, h⟩ := (hW A).mp hA
    exact (s.ultra A hA B hB hBA).imp (fun h' ↦ (hW _).mpr ⟨h', fun ν hν ↦ h ν (hBA hν)⟩)
      fun h' ↦ (hW _).mpr ⟨h', fun ν hν ↦ h ν (ZFSet.mem_sdiff.mp hν).1⟩
  · obtain ⟨B, hB, h⟩ := s.meet F hF (fun A hA ↦ ((hW A).mp (hFW hA)).1) hs
    refine ⟨B, (hW B).mpr ⟨hB, fun ν hν x hx ↦ ?_⟩, h⟩
    obtain ⟨A, hA, ν', hν', hx⟩ := (h ν hν).2 x hx
    exact ((hW A).mp (hFW hA)).2 ν' hν' x hx
  · obtain ⟨A, hA, h⟩ := s.split ξ (hK hξ) η (hK hη) hne
    refine ⟨A, (hW A).mpr ⟨hA, fun ν hν x hx ↦ ?_⟩, h⟩
    rcases (h ν hν).1 x hx with rfl | rfl
    exacts [hξ, hη]
  · obtain ⟨A, hA, h⟩ := s.move ξ (hK hξ) c hc
    refine ⟨A, (hW A).mpr ⟨hA, fun ν hν x hx ↦ ?_⟩, h⟩
    rwa [(h ν hν).1 x hx]

private theorem mem_of_small (hκ : IsCardinalIn V κ) (hV : κ ∈ V) {ρ γ : Z} (hρ : ρ ∈ V)
    (ho : ρ.IsOrdinal) (hγ : γ ∈ κ) (h : HasInjectionIn V ρ γ) : ρ ∈ κ :=
  (ho.mem_or_subset hκ.1).resolve_right fun hs ↦ hκ.2 γ hγ
    (hasInjectionIn_trans hV hρ (trans hV hγ) (hasInjectionIn_of_subset hV hs) h)

/-- Below a strong limit cardinal which reflects systems there are infinitely many of them, and
room for the index sets. -/
private theorem exists_levels (hV : κ ∈ V) (hoκ : Om ∈ κ) (hreg : IsRegularCardinalIn V κ)
    (hlim : ∀ μ ∈ κ, ∃ γ ∈ κ, HasInjectionIn V (powersetIn V μ) γ)
    (hr : ∀ β ∈ κ, ∃ α ∈ κ, β ∈ α ∧ ∃ W ∈ V, Sys V α (κ \ α) W) :
    ∃ μ a k w J c π, Levels V μ a k w ∧ Index V k J c ∧ π ∈ V ∧ IsCardinalIn V π ∧ μ ∈ π ∧
      HasInjectionIn V (powersetIn V (ZFSet.prod (cardSuccIn V μ) (powersetIn V μ))) π ∧
      HasInjectionIn V (up V π 6) J := by
  have hκ := hreg.1
  have hκo := hκ.1
  have ho : Om ∈ V := omega_mem
  have hi := definable_hasInjectionIn (V := V)
  have hsuc : ∀ β ∈ κ, cardSuccIn V β ∈ κ := by
    intro β hβ
    have hβV := trans hV hβ
    obtain ⟨γ, hγ, h⟩ := hlim β hβ
    have hP := powersetIn_mem (M := V) hβV
    refine mem_of_small hκ hV (cardSuccIn_mem hβV) (isOrdinal_cardSuccIn hβV) hγ
      (hasInjectionIn_trans (cardSuccIn_mem hβV) hP (trans hV hγ)
        (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP hβV fun h ↦ ?_) h)
    exact not_hasSurjectionIn_powersetIn hβV (hasSurjectionIn_of_hasInjectionIn hP hβV
      ((mem_powersetIn hβV).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩) h)
  have hmax : ∀ β ∈ κ, ∀ γ ∈ κ, ∃ δ ∈ κ, β ⊆ δ ∧ γ ⊆ δ := by
    intro β hβ γ hγ
    rcases (hκo.mem hβ).mem_or_subset (hκo.mem hγ) with h | h
    · exact ⟨γ, hγ, (hκo.mem hγ).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨β, hβ, fun _ h ↦ h, h⟩
  -- the chain
  have hSd : Definable3 V fun _ x y : Z ↦ x ∈ y ∧ ∃ W ∈ V, SysF V y κ W := by
    unfold SysF
    zfdef [hi, isfun_def]
  obtain ⟨s, hs, hs0, hsn⟩ := exists_omega_chain_of_step hV hoκ hSd fun n _ x hx ↦ by
    obtain ⟨α, hα, hx, W, hW, h⟩ := hr x hx
    exact ⟨α, hα, hx, W, hW, sys_iff.mp h⟩
  obtain ⟨hsV, hsf⟩ := (mem_funsIn ho hV).mp hs
  have hsκ (n : ℕ) : apply s (zfNat n) ∈ κ := apply_mem_codomain hsf (zfNat_mem_omega n)
  have hso (n : ℕ) : (apply s (zfNat n)).IsOrdinal := hκo.mem (hsκ n)
  have hos (n : ℕ) : Om ∈ apply s (zfNat (n + 1)) := by
    induction n with
    | zero => exact hs0 ▸ (hsn 0).1
    | succ n ih => exact (hso _).isTransitive.mem_trans ih (hsn (n + 1)).1
  -- the cardinal above the chain
  obtain ⟨β, hβ, hβs⟩ := exists_bound_lt_of_regular hV hreg hoκ (ran_mem hsV)
    (fun y hy ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hsf.1 hx)).2)
    ⟨Om, hoκ, hasInjectionIn_ran_of_func ho hsV hsf⟩
  have hβV := trans hV hβ
  have hsβ (n : ℕ) : apply s (zfNat n) ∈ β := hβs _ (mem_ran.mpr
    ⟨_, pair_apply_mem (isFunction_of_isFunc hsf)
      ((dom_eq_of_isFunc hsf).symm ▸ zfNat_mem_omega n)⟩)
  have hμV := cardSuccIn_mem (M := V) hβV
  have hμκ := hsuc β hβ
  have hμc := isCardinalIn_cardSuccIn (M := V) hβV
  have hsμ (n : ℕ) : apply s (zfNat n) ∈ cardSuccIn V β :=
    hμc.1.isTransitive.mem_trans (hsβ n) (mem_cardSuccIn_of_isOrdinal hβV (hκo.mem hβ))
  have hoμ : Om ⊆ cardSuccIn V β := hμc.1.isTransitive _
    (hμc.1.isTransitive.mem_trans (hos 0) (hsμ 1))
  generalize cardSuccIn V β = μ at hμV hμκ hμc hsμ hoμ
  -- the bound for the collapse
  have hμs := cardSuccIn_mem (M := V) hμV
  have hPμ := powersetIn_mem (M := V) hμV
  have hD := prod_mem hμs hPμ
  have hPD := powersetIn_mem (M := V) hD
  obtain ⟨π, hπκ, hπc, hμπ, hπ⟩ : ∃ π ∈ κ, IsCardinalIn V π ∧ μ ∈ π ∧ HasInjectionIn V
      (powersetIn V (ZFSet.prod (cardSuccIn V μ) (powersetIn V μ))) π := by
    obtain ⟨γ₁, hγ₁, h1⟩ := hlim μ hμκ
    obtain ⟨γ₂, hγ₂, h2, h3⟩ := hmax _ (hsuc μ hμκ) γ₁ hγ₁
    have hγ₁V := trans hV hγ₁
    have hγ₂V := trans hV hγ₂
    obtain ⟨γ₃, hγ₃, h4⟩ := hlim _ (hsuc γ₂ hγ₂)
    obtain ⟨γ₄, hγ₄, h5, h6⟩ := hmax _ (hsuc μ hμκ) γ₃ hγ₃
    have hγ₃V := trans hV hγ₃
    have hγ₄V := trans hV hγ₄
    have hsγ := cardSuccIn_mem (M := V) hγ₂V
    have hγ₂s : γ₂ ⊆ cardSuccIn V γ₂ := (isOrdinal_cardSuccIn hγ₂V).isTransitive _
      (mem_cardSuccIn_of_isOrdinal hγ₂V (hκo.mem hγ₂))
    have hμm := mem_cardSuccIn_of_isOrdinal hμV hμc.1
    have hos : Om ⊆ cardSuccIn V γ₂ := fun x hx ↦
      hγ₂s (h2 ((isOrdinal_cardSuccIn hμV).isTransitive.mem_trans (hoμ hx) hμm))
    have h7 : HasInjectionIn V (ZFSet.prod (cardSuccIn V μ) (powersetIn V μ)) (cardSuccIn V γ₂) :=
      hasInjectionIn_prod_of_bounds hsγ (isCardinalIn_cardSuccIn hγ₂V) hos hμs hPμ
        (hasInjectionIn_of_subset hμs fun x hx ↦ hγ₂s (h2 hx))
        (hasInjectionIn_trans hPμ hγ₁V hsγ h1 (hasInjectionIn_of_subset hγ₁V fun x hx ↦
          hγ₂s (h3 hx)))
    refine ⟨cardSuccIn V γ₄, hsuc _ hγ₄, isCardinalIn_cardSuccIn hγ₄V, ?_, ?_⟩
    · exact (isOrdinal_cardSuccIn hγ₄V).isTransitive.mem_trans (h5 hμm)
        (mem_cardSuccIn_of_isOrdinal hγ₄V (hκo.mem hγ₄))
    · refine hasInjectionIn_trans hPD hγ₃V (cardSuccIn_mem hγ₄V) (hasInjectionIn_trans hPD
        (powersetIn_mem hsγ) hγ₃V (hasInjectionIn_powersetIn_of_hasInjectionIn hD hsγ h7) h4)
        (hasInjectionIn_of_subset hγ₃V fun x hx ↦ (isOrdinal_cardSuccIn hγ₄V).isTransitive.mem_trans
          (h6 hx) (mem_cardSuccIn_of_isOrdinal hγ₄V (hκo.mem hγ₄)))
  have hπV := trans hV hπκ
  have hoπ : Om ⊆ π := fun x hx ↦ hπc.1.isTransitive.mem_trans (hoμ hx) hμπ
  have hum := up_mem (V := V) hπV
  have huc := up_card hπV hπc
  have huκ (n) : up V π n ∈ κ := by
    induction n with
    | zero => exact hπκ
    | succ n ih => exact hsuc _ ih
  have hou (n) : Om ⊆ up V π n := fun x hx ↦ up_le hπV hπc n.zero_le (hoπ hx)
  have hμu (n) : μ ⊆ up V π n := fun x hx ↦ up_le hπV hπc n.zero_le
    (hπc.1.isTransitive.mem_trans hx hμπ)
  -- the coordinates
  have hX := sdiff_mem (hum 6) hμV
  obtain ⟨c, hc, hci⟩ : HasInjectionIn V (ZFSet.prod Om (up V π 6)) (up V π 6 \ μ) := by
    refine hasInjectionIn_trans (prod_mem ho (hum 6)) (hum 6) hX
      (hasInjectionIn_prod_of_bounds (hum 6) (huc 6) (hou 6) ho (hum 6)
        (hasInjectionIn_of_subset ho (hou 6)) (hasInjectionIn_refl (hum 6)))
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hX (hum 5) fun h ↦ ?_)
    have h1 := hasInjectionIn_union_of_card (hum 5) (huc 5) (hou 5) hμV hX
      (hasInjectionIn_of_subset hμV (hμu 5)) h
    refine not_hasInjectionIn_cardSuccIn (hum 5) (hasInjectionIn_trans (hum 6)
      (union_mem hμV hX) (hum 5) (hasInjectionIn_of_subset (hum 6) fun x hx ↦ ?_) h1)
    rw [ZFSet.mem_union, ZFSet.mem_sdiff]
    exact or_iff_not_imp_left.mpr fun h ↦ ⟨hx, h⟩
  have hJ := hum 6
  have hJκ := huκ 6
  obtain ⟨J, hJe⟩ : ∃ J, J = up V π 6 := ⟨_, rfl⟩
  rw [← hJe] at hX hci hJ hJκ
  have hcm (n : ℕ) {x : Z} (hx : x ∈ J) : apply c (ZFSet.pair (zfNat n) x) ∈ J \ μ :=
    apply_mem_codomain hci.1 (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hx⟩)
  obtain ⟨k, hk, Y, -, hkf, hkR⟩ := exists_selector_in_model ho
    (R := fun n y ↦ y ⊆ J \ μ ∧ ∀ ξ ∈ J \ μ, ξ ∈ y ↔ ∃ x ∈ J, ξ = apply c (ZFSet.pair n x))
    (by zfdef) fun n hn ↦ ⟨ZFSet.sep (fun ξ ↦ ∃ x ∈ J, ξ = apply c (ZFSet.pair n x)) (J \ μ), by
      have := trans ho hn
      exact sep_mem_of_definable (by zfdef) hX, ZFSet.sep_subset, fun ξ hξ ↦
        ZFSet.mem_sep.trans (and_iff_right hξ)⟩
  have hkm (n : ℕ) (ξ : Z) : ξ ∈ nth k n ↔ ∃ x ∈ J, ξ = apply c (ZFSet.pair (zfNat n) x) := by
    obtain ⟨h1, h2⟩ := hkR _ (zfNat_mem_omega n)
    constructor
    · exact fun h ↦ (h2 ξ (h1 h)).mp h
    · rintro ⟨x, hx, rfl⟩
      exact (h2 _ (hcm n hx)).mpr ⟨x, hx, rfl⟩
  obtain ⟨a, ha, haf, had, hav⟩ := mkFuncIn_mem ho (F := fun n ↦ apply s (n ∪ {n}))
    (fun n hn ↦ apply_mem hsV (union_mem (trans ho hn) (singleton_mem (trans ho hn)))) (by zfdef)
  have han (n : ℕ) : nth a n = apply s (zfNat (n + 1)) := by
    refine (hav _ (zfNat_mem_omega n)).trans (congrArg (apply s) ?_)
    change zfNat n ∪ {zfNat n} = insert (zfNat n) (zfNat n)
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_insert_iff, ZFSet.mem_singleton, or_comm]
  have hRw : Definable2 V fun n y : Z ↦ ∃ W ∈ V, SysF V (apply a n) κ W ∧ y ⊆ W ∧
      ∀ A ∈ W, A ∈ y ↔ ∀ ν ∈ A, ∀ x ∈ dom ν, x ∈ apply k n := by
    unfold SysF
    zfdef [hi, isfun_def]
  obtain ⟨w, hw, Y', -, hwf, hwR⟩ := exists_selector_in_model ho hRw fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨-, W, hW, h⟩ := hsn n
    rw [← han n] at h
    have hkn := apply_mem hk (zfNat_mem (M := V) n)
    refine ⟨ZFSet.sep (fun A ↦ ∀ ν ∈ A, ∀ x ∈ dom ν, x ∈ apply k (zfNat n)) W,
      sep_mem_of_definable ?_ hW, W, hW, h, ZFSet.sep_subset, fun A hA ↦
        ZFSet.mem_sep.trans (and_iff_right hA)⟩
    generalize apply k (zfNat n) = k' at hkn
    zfdef
  refine ⟨μ, a, k, w, J, c, π, ⟨hμV, hμc, hoμ, ha, hk, hw, isFunction_of_isFunc hkf,
    dom_eq_of_isFunc hkf, isFunction_of_isFunc hwf, dom_eq_of_isFunc hwf, fun n ↦ ?_,
    fun n ↦ han n ▸ hsμ _, fun n ↦ han n ▸ hso _, fun n ↦ han n ▸ hos n, fun n ↦ ?_,
    fun m n x hm hn ↦ ?_⟩, ⟨hJ, hc, fun n x hx ↦ (hkm n _).mpr ⟨x, hx, rfl⟩,
    fun n x hx y hy h ↦ ?_⟩, hπV, hπc, hμπ, hπ, hJe ▸ hasInjectionIn_refl hJ⟩
  · obtain ⟨W, hW, h1, h2, h3⟩ := hwR _ (zfNat_mem_omega n)
    refine (sys_iff.mpr h1).restrict (fun ξ hξ ↦ ?_) fun A ↦
      ⟨fun h ↦ ⟨h2 h, (h3 A (h2 h)).mp h⟩, fun ⟨h, h'⟩ ↦ (h3 A h).mpr h'⟩
    obtain ⟨x, hx, rfl⟩ := (hkm n ξ).mp hξ
    obtain ⟨h4, h5⟩ := ZFSet.mem_sdiff.mp (hcm n hx)
    refine ZFSet.mem_sdiff.mpr ⟨hκo.isTransitive.mem_trans h4 hJκ, fun h ↦ h5 ?_⟩
    exact hμc.1.isTransitive.mem_trans h (show nth a n ∈ μ from han n ▸ hsμ _)
  · rw [han, han]
    exact (hsn (n + 1)).1
  · obtain ⟨x, hx, rfl⟩ := (hkm m _).mp hm
    obtain ⟨y, hy, h⟩ := (hkm n _).mp hn
    exact zfNat_injective (ZFSet.pair_inj.mp (hci.apply_inj
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hx⟩)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hy⟩) h)).1
  · exact (ZFSet.pair_inj.mp (hci.apply_inj (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hx⟩)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hy⟩) h)).2

end Supply

section Embedding

open TreePoset

variable {M N : Set Z} [TransitiveModel M] [TransitiveModel N] {κ θ A J : Z} {j : Z → Z}

/-- The properties used of an elementary embedding `j` of `M` into `N` with critical point `κ`:
`θ` is the image of `κ`, `A` is the stage `V_κ`, and the function `J` in `N` is the restriction of
`j` to the subsets of `A`. -/
private structure Emb (M N : Set Z) [TransitiveModel M] [TransitiveModel N] (κ θ A J : Z)
    (j : Z → Z) : Prop where
  sub : N ⊆ M
  el : ∀ {P : ∀ (V : Set Z) [TransitiveModel V], (ℕ → Z) → Prop}, Uniform P →
    ∀ ρ : ℕ → Z, (∀ i, ρ i ∈ M) → (P M ρ ↔ P N (j ∘ ρ))
  jN : ∀ x ∈ M, j x ∈ N
  kN : κ ∈ N
  tN : θ ∈ N
  jk : j κ = θ
  lt : κ ∈ θ
  AN : A ∈ N
  JN : J ∈ N
  fix : ∀ x ∈ A, j x = x
  Jv : ∀ D ∈ N, D ⊆ A → apply J D = j D
  reg : IsRegularCardinalIn N κ
  om : Om ∈ κ
  sA : HasInjectionIn N A κ
  cA : ∀ d ∈ A, ∃ γ ∈ κ, HasInjectionIn N d γ
  kA : κ ⊆ A
  fA : ∀ f ∈ M, IsFunction f → dom f ∈ A → ran f ⊆ A → f ∈ A
  dA : ∀ x ∈ M, ∀ y ∈ A, x ⊆ y → x ∈ A

/-- The function `τ` is the composition of `ν` after `ε`. -/
private def Comp (τ ε ν : Z) : Prop :=
  dom τ = dom ε ∧ ∀ x ∈ dom ε, apply τ x = apply ν (apply ε x)

/-- The function `ν` on the range of `ε` corresponds to a member of `D`. -/
private def Shift (κ ε D ν : Z) : Prop :=
  IsFunction ν ∧ dom ν = ran ε ∧ (∀ y ∈ ran ν, y ∈ κ) ∧ ∃ τ ∈ D, Comp τ ε ν

/-- The set `S` is large, by the witnesses `ε` and `D`. -/
private def Code (N : Set Z) (κ θ A J ε D S : Z) : Prop :=
  IsFunction ε ∧ (∀ x ∈ dom ε, ∀ y ∈ dom ε, apply ε x = apply ε y → x = y) ∧ dom ε ∈ A ∧
    (∀ ξ ∈ ran ε, ξ ∈ θ ∧ ξ ∉ κ) ∧
    (∀ τ ∈ D, τ ∈ A ∧ IsFunction τ ∧ dom τ = dom ε ∧ ∀ y ∈ ran τ, y ∈ κ) ∧
    ε ∈ apply J D ∧ ∀ ν ∈ N, ν ∈ S ↔ Shift κ ε D ν

/-- The family of large sets given by the embedding. -/
private def large (N : Set Z) [TransitiveModel N] (κ θ A J : Z) : Z :=
  ZFSet.sep (fun S ↦ ∃ ε ∈ N, ∃ D ∈ N, Code N κ θ A J ε D S)
    (powersetIn N (powersetIn N (ZFSet.prod θ κ)))

private theorem mem_ran_of_dom {f x : Z} (hf : IsFunction f) (hx : x ∈ dom f) : apply f x ∈ ran f :=
  mem_ran.mpr ⟨x, pair_apply_mem hf hx⟩

private theorem fun_ext {f g : Z} (hf : IsFunction f) (hg : IsFunction g) (hd : dom f = dom g)
    (h : ∀ x ∈ dom f, apply f x = apply g x) : f = g :=
  isFunc_ext hf.isFunc_dom_ran (hd ▸ hg.isFunc_dom_ran) h

private theorem Shift.unique {ε D ν D' ν' τ : Z} (h : Shift κ ε D ν) (h' : Shift κ ε D' ν')
    (hε : IsFunction ε) (hc : Comp τ ε ν) (hc' : Comp τ ε ν') : ν = ν' := by
  refine fun_ext h.1 h'.1 (h.2.1.trans h'.2.1.symm) fun y hy ↦ ?_
  rw [h.2.1, mem_ran_iff hε] at hy
  obtain ⟨x, hx, rfl⟩ := hy
  rw [← hc.2 x hx, hc'.2 x hx]

namespace Emb

variable (E : Emb M N κ θ A J j)
include E

private theorem code_def : Definable3 N (Code N κ θ A J) := by
  have h1 := E.kN
  have h2 := E.tN
  have h3 := E.AN
  have h4 := E.JN
  unfold Code Shift Comp
  zfdef [isfun_def]

private theorem large_mem : large N κ θ A J ∈ N := by
  have := E.code_def
  exact sep_mem_of_definable (by zfdef [this]) (powersetIn_mem (powersetIn_mem
    (prod_mem E.tN E.kN)))

/-- The set of functions which correspond to the members of `D`. -/
private theorem make {ε D : Z} (hε : ε ∈ N) (hD : D ∈ N) (hf : IsFunction ε)
    (hi : ∀ x ∈ dom ε, ∀ y ∈ dom ε, apply ε x = apply ε y → x = y) (hd : dom ε ∈ A)
    (hr : ∀ ξ ∈ ran ε, ξ ∈ θ ∧ ξ ∉ κ)
    (hDf : ∀ τ ∈ D, τ ∈ A ∧ IsFunction τ ∧ dom τ = dom ε ∧ ∀ y ∈ ran τ, y ∈ κ)
    (hj : ε ∈ j D) : ∃ S ∈ large N κ θ A J, ∀ ν, ν ∈ S ↔ ν ∈ N ∧ Shift κ ε D ν := by
  have hk := E.kN
  have hP := prod_mem E.tN hk
  have hPP := powersetIn_mem hP
  have hSm : ∀ ν, ν ∈ ZFSet.sep (Shift κ ε D) (powersetIn N (ZFSet.prod θ κ)) ↔
      ν ∈ N ∧ Shift κ ε D ν := by
    intro ν
    rw [ZFSet.mem_sep, mem_powersetIn hP]
    refine ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, fun z hz ↦ ?_⟩, h.2⟩⟩
    obtain ⟨x, y, rfl⟩ := h.2.1.1 z hz
    have h1 : x ∈ dom ν := mem_dom.mpr ⟨y, hz⟩
    rw [h.2.2.1] at h1
    exact ZFSet.pair_mem_prod.mpr ⟨(hr x h1).1, h.2.2.2.1 y (mem_ran.mpr ⟨x, hz⟩)⟩
  have hS : ZFSet.sep (Shift κ ε D) (powersetIn N (ZFSet.prod θ κ)) ∈ N := by
    refine sep_mem_of_definable ?_ hPP
    unfold Shift Comp
    zfdef [isfun_def]
  refine ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hPP).mpr ⟨hS, ZFSet.sep_subset⟩, ε, hε, D, hD,
    hf, hi, hd, hr, hDf, ?_, fun ν hν ↦ (hSm ν).trans (and_iff_right hν)⟩, hSm⟩
  rw [E.Jv D hD fun τ hτ ↦ (hDf τ hτ).1]
  exact hj

private theorem elim {S : Z} (hS : S ∈ large N κ θ A J) : S ∈ N ∧ ∃ ε ∈ N, ∃ D ∈ N,
    Code N κ θ A J ε D S ∧ ε ∈ j D ∧ ∀ ν, ν ∈ S ↔ ν ∈ N ∧ Shift κ ε D ν := by
  have hSN := trans E.large_mem hS
  obtain ⟨-, ε, hε, D, hD, h⟩ := ZFSet.mem_sep.mp hS
  refine ⟨hSN, ε, hε, D, hD, h, ?_, fun ν ↦ ⟨fun hν ↦ ?_, fun hν ↦ ?_⟩⟩
  · rw [← E.Jv D hD fun τ hτ ↦ (h.2.2.2.2.1 τ hτ).1]
    exact h.2.2.2.2.2.1
  · have := trans hSN hν
    exact ⟨this, (h.2.2.2.2.2.2 ν this).mp hν⟩
  · exact (h.2.2.2.2.2.2 ν hν.1).mpr hν.2

/-- Every member of `D` corresponds to a function on the range of `ε`. -/
private theorem push {ε D τ : Z} (hε : ε ∈ N) (hf : IsFunction ε)
    (hi : ∀ x ∈ dom ε, ∀ y ∈ dom ε, apply ε x = apply ε y → x = y) (hτ : τ ∈ D) (hτN : τ ∈ N)
    (h : IsFunction τ ∧ dom τ = dom ε ∧ ∀ y ∈ ran τ, y ∈ κ) :
    ∃ ν ∈ N, Shift κ ε D ν ∧ Comp τ ε ν := by
  have hk := E.kN
  have hr := ran_mem hε
  obtain ⟨h1, h2, h3⟩ := h
  have hm {y z : Z} : ZFSet.pair y z ∈ ZFSet.pairSep (fun y z ↦ ∃ x ∈ dom ε, y = apply ε x ∧
      z = apply τ x) (ran ε) κ ↔ ∃ x ∈ dom ε, y = apply ε x ∧ z = apply τ x := by
    rw [pair_mem_pairSep]
    refine ⟨fun h ↦ h.2.2, ?_⟩
    rintro ⟨x, hx, rfl, rfl⟩
    exact ⟨mem_ran_of_dom hf hx, h3 _ (mem_ran_of_dom h1 (h2 ▸ hx)), x, hx, rfl, rfl⟩
  have hν : ZFSet.pairSep (fun y z ↦ ∃ x ∈ dom ε, y = apply ε x ∧ z = apply τ x) (ran ε) κ ∈ N :=
    pairSep_mem (by zfdef) hr hk
  have hνf : IsFunction (ZFSet.pairSep (fun y z ↦ ∃ x ∈ dom ε, y = apply ε x ∧ z = apply τ x)
      (ran ε) κ) := by
    refine ⟨fun z hz ↦ ?_, fun x y y' hy hy' ↦ ?_⟩
    · obtain ⟨y, -, z', -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨_, _, rfl⟩
    · obtain ⟨u, hu, rfl, rfl⟩ := hm.mp hy
      obtain ⟨v, hv, e, rfl⟩ := hm.mp hy'
      rw [hi u hu v hv e]
  have hc : Comp τ ε (ZFSet.pairSep (fun y z ↦ ∃ x ∈ dom ε, y = apply ε x ∧ z = apply τ x)
      (ran ε) κ) := ⟨h2, fun x hx ↦ (apply_eq_of_mem hνf (hm.mpr ⟨x, hx, rfl, rfl⟩)).symm⟩
  refine ⟨_, hν, ⟨hνf, ?_, fun y hy ↦ ?_, τ, hτ, hc⟩, hc⟩
  · ext y
    rw [mem_dom, mem_ran_iff hf]
    constructor
    · rintro ⟨z, hz⟩
      obtain ⟨x, hx, h, -⟩ := hm.mp hz
      exact ⟨x, hx, h⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨_, hm.mpr ⟨x, hx, rfl, rfl⟩⟩
  · obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (pair_mem_pairSep.mp hx).2.1

/-- The functions from a small set into `κ` with a definable property form a set. -/
private theorem funs {d : Z} (hd : d ∈ A) {Q : Z → Prop} (hQ : Definable1 N Q) :
    ∃ D ∈ N, ∀ τ, τ ∈ D ↔ τ ∈ M ∧ IsFunction τ ∧ dom τ = d ∧ (∀ y ∈ ran τ, y ∈ κ) ∧ Q τ := by
  have hA := E.AN
  have hk := E.kN
  have hdN := trans hA hd
  refine ⟨ZFSet.sep (fun τ ↦ IsFunction τ ∧ dom τ = d ∧ (∀ y ∈ ran τ, y ∈ κ) ∧ Q τ) A,
    sep_mem_of_definable (by zfdef [isfun_def, hQ]) hA, fun τ ↦ ?_⟩
  rw [ZFSet.mem_sep]
  refine ⟨fun h ↦ ⟨E.sub (trans hA h.1), h.2⟩, fun h ↦ ⟨E.fA τ h.1 h.2.1 ?_ fun y hy ↦
    E.kA (h.2.2.2.1 y hy), h.2⟩⟩
  rw [h.2.2.1]
  exact hd

private theorem ord : κ.IsOrdinal := E.reg.1.1

private theorem j_ne {D : Z} (hD : D ∈ N) (h : ∃ τ, τ ∈ j D) : ∃ τ, τ ∈ D := by
  have hD' := E.sub hD
  have := (E.el (P := fun V _ ρ ↦ ∃ τ ∈ V, τ ∈ ρ 0) (by uform_auto) (envCons D fun _ ↦ D)
    (envCons_mem hD' fun _ ↦ hD')).mpr (by
      obtain ⟨τ, hτ⟩ := h
      exact ⟨τ, trans (E.jN D hD') hτ, hτ⟩)
  obtain ⟨τ, -, h⟩ := this
  exact ⟨τ, h⟩

end Emb





namespace Emb

variable (E : Emb M N κ θ A J j)
include E

private theorem j_apply {f i : Z} (hf : f ∈ M) (hi : i ∈ A) : apply (j f) i = j (apply f i) := by
  have hiM := E.sub (trans E.AN hi)
  have := (E.el (P := fun V _ ρ ↦ ρ 0 = apply (ρ 1) (ρ 2)) (by uform_auto)
    (envCons (apply f i) (envCons f fun _ ↦ i))
    (envCons_mem (apply_mem hf hiM) (envCons_mem hf fun _ ↦ hiM))).mp rfl
  have h : j (apply f i) = apply (j f) (j i) := this
  rw [h, E.fix i hi]

private theorem ultra {S B : Z} (hS : S ∈ large N κ θ A J) (hB : B ∈ N) (hBS : B ⊆ S) :
    B ∈ large N κ θ A J ∨ S \ B ∈ large N κ θ A J := by
  obtain ⟨hSN, ε, hε, D, hD, ⟨hf, hi, hd, hr, hDf, -, -⟩, hj, hSm⟩ := E.elim hS
  have hG : ZFSet.sep (fun τ ↦ ∃ ν ∈ B, Comp τ ε ν) D ∈ N := by
    refine sep_mem_of_definable ?_ hD
    unfold Comp
    zfdef
  obtain ⟨G, hGe⟩ : ∃ G, G = ZFSet.sep (fun τ ↦ ∃ ν ∈ B, Comp τ ε ν) D := ⟨_, rfl⟩
  rw [← hGe] at hG
  have hGm : ∀ τ, τ ∈ G ↔ τ ∈ D ∧ ∃ ν ∈ B, Comp τ ε ν := fun τ ↦ by rw [hGe, ZFSet.mem_sep]
  have hG' := sdiff_mem hD hG
  have hor : ε ∈ j G ∨ ε ∈ j (D \ G) := by
    have := (E.el (P := fun V _ ρ ↦ ∀ τ ∈ ρ 0, τ ∈ ρ 1 ∨ τ ∈ ρ 2) (by uform_auto)
      (envCons D (envCons G fun _ ↦ D \ G))
      (envCons_mem (E.sub hD) (envCons_mem (E.sub hG) fun _ ↦ E.sub hG'))).mp fun τ hτ ↦ by
        change τ ∈ G ∨ τ ∈ D \ G
        rw [ZFSet.mem_sdiff]
        by_cases h : τ ∈ G
        exacts [.inl h, .inr ⟨hτ, h⟩]
    exact this ε hj
  refine hor.imp (fun h ↦ ?_) fun h ↦ ?_
  · obtain ⟨S', hS', h'⟩ := E.make hε hG hf hi hd hr (fun τ hτ ↦ hDf τ ((hGm τ).mp hτ).1) h
    have : S' = B := by
      ext ν
      rw [h']
      constructor
      · rintro ⟨hν, h1, h2, h3, τ, hτ, hc⟩
        obtain ⟨hτD, ν', hν', hc'⟩ := (hGm τ).mp hτ
        have h4 := ((hSm ν').mp (hBS hν')).2
        have h5 : Shift κ ε D ν := ⟨h1, h2, h3, τ, hτD, hc⟩
        exact h5.unique h4 hf hc hc' ▸ hν'
      · intro hν
        obtain ⟨h1, h2, h3, h4, τ, hτ, hc⟩ := (hSm ν).mp (hBS hν)
        exact ⟨h1, h2, h3, h4, τ, (hGm τ).mpr ⟨hτ, ν, hν, hc⟩, hc⟩
    exact this ▸ hS'
  · obtain ⟨S', hS', h'⟩ := E.make hε hG' hf hi hd hr
      (fun τ hτ ↦ hDf τ (ZFSet.mem_sdiff.mp hτ).1) h
    have : S' = S \ B := by
      ext ν
      rw [h', ZFSet.mem_sdiff]
      constructor
      · rintro ⟨hν, h1, h2, h3, τ, hτ, hc⟩
        obtain ⟨hτD, hτG⟩ := ZFSet.mem_sdiff.mp hτ
        exact ⟨(hSm ν).mpr ⟨hν, h1, h2, h3, τ, hτD, hc⟩,
          fun h ↦ hτG ((hGm τ).mpr ⟨hτD, ν, h, hc⟩)⟩
      · rintro ⟨hν, hνB⟩
        obtain ⟨h1, h2, h3, h4, τ, hτ, hc⟩ := (hSm ν).mp hν
        refine ⟨h1, h2, h3, h4, τ, ZFSet.mem_sdiff.mpr ⟨hτ, fun h ↦ hνB ?_⟩, hc⟩
        obtain ⟨-, ν', hν', hc'⟩ := (hGm τ).mp h
        have h5 := ((hSm ν').mp (hBS hν')).2
        exact ((hSm ν).mp hν).2.unique h5 hf hc hc' ▸ hν'
    exact this ▸ hS'

/-- A small set of members of the range of `ε` is enumerated by a set in `A`. -/
private theorem enum {b γ : Z} (hb : b ∈ N) (hγ : γ ∈ κ) (h : HasInjectionIn N b γ) :
    ∃ h ∈ N, ∃ ε ∈ N, IsFunction ε ∧ dom ε ∈ A ∧ ran ε = b ∧
      (∀ x ∈ dom ε, ∀ y ∈ dom ε, apply ε x = apply ε y → x = y) ∧
      ∀ x ∈ b, apply h x ∈ dom ε ∧ apply ε (apply h x) = x ∧ apply h x ∈ κ := by
  obtain ⟨h, hh, hi⟩ := h
  have hf := isFunction_of_isFunc hi.1
  have hdo := dom_eq_of_isFunc hi.1
  have hr := ran_mem hh
  have hm {y x : Z} : ZFSet.pair y x ∈ ZFSet.pairSep (fun y x ↦ ZFSet.pair x y ∈ h) (ran h) b ↔
      ZFSet.pair x y ∈ h := by
    rw [pair_mem_pairSep]
    exact ⟨fun h ↦ h.2.2, fun h' ↦ ⟨mem_ran.mpr ⟨x, h'⟩, hdo ▸ mem_dom.mpr ⟨y, h'⟩, h'⟩⟩
  obtain ⟨ε, hεe⟩ : ∃ ε, ε = ZFSet.pairSep (fun y x ↦ ZFSet.pair x y ∈ h) (ran h) b := ⟨_, rfl⟩
  have hε : ε ∈ N := hεe ▸ pairSep_mem (by zfdef) hr hb
  rw [← hεe] at hm
  have hf' : IsFunction ε := by
    refine ⟨fun z hz ↦ ?_, fun y x x' hx hx' ↦ ?_⟩
    · rw [hεe] at hz
      obtain ⟨y, -, x, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨_, _, rfl⟩
    · have h1 := hm.mp hx
      have h2 := hm.mp hx'
      exact hi.apply_inj (hdo ▸ mem_dom.mpr ⟨y, h1⟩) (hdo ▸ mem_dom.mpr ⟨y, h2⟩)
        ((apply_eq_of_mem hf h1).trans (apply_eq_of_mem hf h2).symm)
  have hd' : dom ε = ran h := by
    ext y
    rw [mem_dom, mem_ran]
    exact exists_congr fun x ↦ hm
  have hκo := E.ord
  refine ⟨h, hh, ε, hε, hf', ?_, ?_, fun x hx y hy e ↦ ?_, fun x hx ↦ ?_⟩
  · rw [hd']
    refine E.dA _ (E.sub hr) γ (E.kA hγ) fun y hy ↦ ?_
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hi.1.1 hx)).2
  · ext x
    rw [mem_ran, ← hdo, mem_dom]
    exact exists_congr fun y ↦ hm
  · have h1 := hm.mp (pair_apply_mem hf' hx)
    have h2 := hm.mp (pair_apply_mem hf' hy)
    rw [e] at h1
    exact hf.2 _ _ _ h1 h2
  · have h1 := pair_apply_mem hf (hdo.symm ▸ hx)
    exact ⟨mem_dom.mpr ⟨x, hm.mpr h1⟩, apply_eq_of_mem hf' (hm.mpr h1),
      hκo.isTransitive.mem_trans (apply_mem_codomain hi.1 hx) hγ⟩

private theorem meet {F δ : Z} (hF : F ∈ N) (hFW : F ⊆ large N κ θ A J) (hδ : δ ∈ κ)
    (hFδ : HasInjectionIn N F δ) : ∃ B ∈ large N κ θ A J, ∀ ν ∈ B,
      (∀ S ∈ F, ∃ ν' ∈ S, ν' ⊆ ν) ∧ ∀ x ∈ dom ν, ∃ S ∈ F, ∃ ν' ∈ S, x ∈ dom ν' := by
  have hk := E.kN
  have hκo := E.ord
  have hδN := trans hk hδ
  have hc := E.code_def
  have hκsub : ∀ γ ∈ κ, γ ⊆ A := fun γ hγ x hx ↦ E.kA (hκo.isTransitive.mem_trans hx hγ)
  -- witnesses for the members of the family
  obtain ⟨e, he, Be, -, hef, h1⟩ := exists_selector_in_model hF
    (R := fun S ε ↦ ∃ D ∈ N, Code N κ θ A J ε D S) (by zfdef [hc]) fun S hS ↦ by
      obtain ⟨-, ε, hε, D, hD, h, -⟩ := E.elim (hFW hS)
      exact ⟨ε, hε, D, hD, h⟩
  obtain ⟨d, hd, Bd, -, hdf, h2⟩ := exists_selector_in_model hF
    (R := fun S D ↦ Code N κ θ A J (apply e S) D S) (by zfdef [hc]) h1
  clear h1
  have hFn {S} (hS : S ∈ F) := trans hF hS
  -- the union of the coordinates
  obtain ⟨B0, hB0, hB0m, hB0i⟩ := image hF (F := fun S ↦ ran (apply e S))
    (fun S hS ↦ ran_mem (apply_mem he (hFn hS))) (by zfdef)
  obtain ⟨γ, hγ, hb⟩ := hasInjectionIn_sUnion_lt_of_regular hk E.reg E.om hB0
    ⟨δ, hδ, hasInjectionIn_trans hB0 hF hδN hB0i hFδ⟩ fun x hx ↦ by
      obtain ⟨S, hS, rfl⟩ := (hB0m x).mp hx
      have heS := apply_mem he (hFn hS)
      obtain ⟨hf, -, hdA, -⟩ := h2 S hS
      obtain ⟨γ, hγ, h⟩ := E.cA _ hdA
      exact ⟨γ, hγ, hasInjectionIn_trans (ran_mem heS) (dom_mem heS) (trans hk hγ)
        (hasInjectionIn_ran_dom heS hf) h⟩
  have hbN := sUnion_mem hB0
  have hbm : ∀ x, x ∈ ZFSet.sUnion B0 ↔ ∃ S ∈ F, x ∈ ran (apply e S) := by
    intro x
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hy, hx⟩
      obtain ⟨S, hS, rfl⟩ := (hB0m y).mp hy
      exact ⟨S, hS, hx⟩
    · rintro ⟨S, hS, hx⟩
      exact ⟨_, (hB0m _).mpr ⟨S, hS, rfl⟩, hx⟩
  obtain ⟨h, hh, ε, hε, hεf, hεd, hεr, hεi, hhε⟩ := E.enum hbN hγ hb
  rw [← hεr] at hbm hhε
  -- the index set
  obtain ⟨g, hg, hgi⟩ := hFδ
  have hgf := isFunction_of_isFunc hgi.1
  have hgd := dom_eq_of_isFunc hgi.1
  have hI := ran_mem hg
  have hIA : ran g ∈ A := E.dA _ (E.sub hI) δ (E.kA hδ) fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hgi.1.1 hx)).2
  have hIm : ∀ i, i ∈ ran g ↔ ∃ S ∈ F, i = apply g S := fun i ↦ by rw [mem_ran_iff hgf, hgd]
  have hgS {S} (hS : S ∈ F) : apply g S ∈ ran g := (hIm _).mpr ⟨S, hS, rfl⟩
  obtain ⟨s, hs, Bs, -, hsf, hs1⟩ := exists_selector_in_model hI
    (R := fun i t ↦ ∀ S ∈ F, apply g S = i → IsFunction t ∧ dom t = dom (apply e S) ∧
      ∀ x ∈ dom (apply e S), apply t x = apply h (apply (apply e S) x))
    (by zfdef [isfun_def]) fun i hi ↦ by
      obtain ⟨S, hS, rfl⟩ := (hIm i).mp hi
      have heS := apply_mem he (hFn hS)
      have hdS := dom_mem heS
      obtain ⟨t, ht, h3, h4, h5⟩ := mkFuncIn_mem hdS
        (F := fun x ↦ apply h (apply (apply e S) x))
        (fun x hx ↦ apply_mem hh (apply_mem heS (trans hdS hx))) (by
          generalize apply e S = u at heS
          zfdef)
      refine ⟨t, ht, fun S' hS' h' ↦ ?_⟩
      obtain rfl := hgi.apply_inj hS' hS h'
      exact ⟨h3, h4, h5⟩
  have hsS {S} (hS : S ∈ F) := hs1 _ (hgS hS) S hS rfl
  obtain ⟨t, ht, Bt, -, htf, ht1⟩ := exists_selector_in_model hI
    (R := fun i D ↦ ∀ S ∈ F, apply g S = i → D = apply d S) (by zfdef) fun i hi ↦ by
      obtain ⟨S, hS, rfl⟩ := (hIm i).mp hi
      refine ⟨apply d S, apply_mem hd (hFn hS), fun S' hS' h' ↦ ?_⟩
      rw [hgi.apply_inj hS' hS h']
  have htS {S} (hS : S ∈ F) := ht1 _ (hgS hS) S hS rfl
  have hsA : s ∈ A := by
    refine E.fA s (E.sub hs) (isFunction_of_isFunc hsf) ?_ fun y hy ↦ ?_
    · rw [dom_eq_of_isFunc hsf]
      exact hIA
    · rw [mem_ran_iff (isFunction_of_isFunc hsf), dom_eq_of_isFunc hsf] at hy
      obtain ⟨i, hi, rfl⟩ := hy
      obtain ⟨S, hS, rfl⟩ := (hIm i).mp hi
      obtain ⟨h3, h4, h5⟩ := hsS hS
      obtain ⟨hf, -, hdA, -⟩ := h2 S hS
      refine E.fA _ (E.sub (apply_mem hs (trans hI hi))) h3 (h4 ▸ hdA) fun y hy ↦ ?_
      rw [mem_ran_iff h3, h4] at hy
      obtain ⟨x, hx, rfl⟩ := hy
      rw [h5 x hx]
      exact E.kA (hhε _ ((hbm _).mpr ⟨S, hS, mem_ran_of_dom hf hx⟩)).2.2
  -- the set of compatible functions
  let Q (τ : Z) : Prop := ∀ i ∈ ran g, ∃ υ ∈ apply t i, dom υ = dom (apply s i) ∧
    ∀ x ∈ dom (apply s i), apply υ x = apply τ (apply (apply s i) x)
  obtain ⟨D, hD, hDm⟩ := E.funs hεd (Q := Q) (by unfold Q; zfdef)
  have hDA : ∀ τ ∈ D, τ ∈ A ∧ IsFunction τ ∧ dom τ = dom ε ∧ ∀ y ∈ ran τ, y ∈ κ := by
    intro τ hτ
    obtain ⟨h3, h4, h5, h6, -⟩ := (hDm τ).mp hτ
    exact ⟨E.fA τ h3 h4 (h5 ▸ hεd) fun y hy ↦ E.kA (h6 y hy), h4, h5, h6⟩
  have hrε : ∀ ξ ∈ ran ε, ξ ∈ θ ∧ ξ ∉ κ := by
    intro ξ hξ
    obtain ⟨S, hS, hξ⟩ := (hbm ξ).mp hξ
    exact (h2 S hS).2.2.2.1 ξ hξ
  have hj : ε ∈ j D := by
    have h3 := (E.el (P := fun V _ ρ ↦ ∀ τ ∈ V, τ ∈ ρ 0 ↔ ZFSet.IsFunc (dom τ) (ran τ) τ ∧
      dom τ = ρ 1 ∧ (∀ y ∈ ran τ, y ∈ ρ 2) ∧ ∀ i ∈ ρ 3, ∃ υ ∈ apply (ρ 5) i,
        dom υ = dom (apply (ρ 4) i) ∧
        ∀ x ∈ dom (apply (ρ 4) i), apply υ x = apply τ (apply (apply (ρ 4) i) x))
      (by uform_auto) (envCons D (envCons (dom ε) (envCons κ (envCons (ran g) (envCons s
        fun _ ↦ t))))) (envCons_mem (E.sub hD) (envCons_mem (E.sub (dom_mem hε))
          (envCons_mem (E.sub hk) (envCons_mem (E.sub hI) (envCons_mem (E.sub hs)
            fun _ ↦ E.sub ht)))))).mp fun τ hτ ↦ (hDm τ).trans
      ((and_iff_right hτ).trans (and_congr_left' ⟨fun h ↦ h.isFunc_dom_ran, isFunction_of_isFunc⟩))
    have h4 : ε ∈ j D ↔ ZFSet.IsFunc (dom ε) (ran ε) ε ∧ dom ε = j (dom ε) ∧
        (∀ y ∈ ran ε, y ∈ j κ) ∧ ∀ i ∈ j (ran g), ∃ υ ∈ apply (j t) i, dom υ = dom (apply (j s) i) ∧
          ∀ x ∈ dom (apply (j s) i), apply υ x = apply ε (apply (apply (j s) i) x) := h3 ε hε
    rw [h4, E.fix _ hεd, E.jk, E.fix _ hIA, E.fix _ hsA]
    refine ⟨hεf.isFunc_dom_ran, rfl, fun y hy ↦ (hrε y hy).1, fun i hi ↦ ?_⟩
    rw [E.j_apply (E.sub ht) (E.kA (by
      obtain ⟨x, hx⟩ := mem_ran.mp hi
      exact hκo.isTransitive.mem_trans (ZFSet.pair_mem_prod.mp (hgi.1.1 hx)).2 hδ))]
    obtain ⟨S, hS, rfl⟩ := (hIm i).mp hi
    obtain ⟨-, h5, h6⟩ := hsS hS
    obtain ⟨hf, -, -, -, hA, hj, -⟩ := h2 S hS
    rw [htS hS, ← E.Jv _ (apply_mem hd (hFn hS)) fun τ hτ ↦ (hA τ hτ).1]
    refine ⟨apply e S, hj, h5.symm, fun x hx ↦ ?_⟩
    rw [h5] at hx
    rw [h6 x hx, (hhε _ ((hbm _).mpr ⟨S, hS, mem_ran_of_dom hf hx⟩)).2.1]
  obtain ⟨B, hB, hBm⟩ := E.make hε hD hεf hεi hεd hrε hDA hj
  -- the restrictions
  have key : ∀ ν ∈ B, ∀ S ∈ F, ∃ ν' ∈ S, ν' ⊆ ν ∧ dom ν' = ran (apply e S) := by
    intro ν hν S hS
    obtain ⟨hνN, hνf, hνd, hνr, τ, hτ, hτc⟩ := (hBm ν).mp hν
    obtain ⟨hf, -, -, -, -, -, hSm⟩ := h2 S hS
    have heS := apply_mem he (hFn hS)
    obtain ⟨-, h5, h6⟩ := hsS hS
    obtain ⟨υ, hυ, h7, h8⟩ := ((hDm τ).mp hτ).2.2.2.2 _ (hgS hS)
    rw [htS hS] at hυ
    rw [h5] at h7 h8
    have hdν : dom (restrict ν (ran (apply e S))) = ran (apply e S) := by
      ext x
      rw [dom_restrict, ZFSet.mem_inter, hνd]
      exact and_iff_right_of_imp fun hx ↦ (hbm x).mpr ⟨S, hS, hx⟩
    have hrs : restrict ν (ran (apply e S)) ⊆ ν := fun z hz ↦ (mem_restrict.mp hz).1
    refine ⟨restrict ν (ran (apply e S)), (hSm _ (restrict_mem hνN (ran_mem heS))).mpr
      ⟨isFunction_restrict hνf, hdν, fun y hy ↦ ?_, υ, hυ, h7, fun x hx ↦ ?_⟩, hrs, hdν⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact hνr y (mem_ran.mpr ⟨x, hrs hx⟩)
    · have h9 := mem_ran_of_dom hf hx
      have h10 := (hbm _).mpr ⟨S, hS, h9⟩
      obtain ⟨h11, h12, -⟩ := hhε _ h10
      rw [h8 x hx, h6 x hx, hτc.2 _ h11, h12, apply_restrict hνf (hνd.symm ▸ h10) h9]
  refine ⟨B, hB, fun ν hν ↦ ⟨fun S hS ↦ ?_, fun x hx ↦ ?_⟩⟩
  · obtain ⟨ν', h3, h4, -⟩ := key ν hν S hS
    exact ⟨ν', h3, h4⟩
  · rw [((hBm ν).mp hν).2.2.1] at hx
    obtain ⟨S, hS, hx⟩ := (hbm x).mp hx
    obtain ⟨ν', h3, -, h4⟩ := key ν hν S hS
    exact ⟨S, hS, ν', h3, h4.symm ▸ hx⟩

end Emb

namespace Emb

variable (E : Emb M N κ θ A J j)
include E

private theorem two {a b ξ η c : Z} (ha : a ∈ Om) (hb : b ∈ Om) (hξ : ξ ∈ θ ∧ ξ ∉ κ)
    (hη : η ∈ θ ∧ η ∉ κ) (hab : a = b ↔ ξ = η) (hc : c ∈ κ) :
    ∃ S ∈ large N κ θ A J, ∀ ν ∈ S, (∀ x ∈ dom ν, x = ξ ∨ x = η) ∧ ξ ∈ dom ν ∧
      IsFunction ν ∧ (∀ y ∈ ran ν, y ∈ κ) ∧ η ∈ dom ν ∧ (ξ ≠ η → apply ν ξ ≠ apply ν η) ∧
      apply ν ξ ≠ c := by
  have hk := E.kN
  have haN : a ∈ N := trans omega_mem ha
  have hbN : b ∈ N := trans omega_mem hb
  have hcN := trans hk hc
  obtain ⟨ε, hεe⟩ : ∃ ε : Z, ε = {ZFSet.pair a ξ, ZFSet.pair b η} := ⟨_, rfl⟩
  have hε : ε ∈ N := hεe ▸ upair_mem (pair_mem haN (trans E.tN hξ.1))
    (pair_mem hbN (trans E.tN hη.1))
  have hm {x y : Z} : ZFSet.pair x y ∈ ε ↔ (x = a ∧ y = ξ) ∨ (x = b ∧ y = η) := by
    rw [hεe, ZFSet.mem_pair, ZFSet.pair_inj, ZFSet.pair_inj]
  have hf : IsFunction ε := by
    refine ⟨fun z hz ↦ ?_, fun x y y' hy hy' ↦ ?_⟩
    · rw [hεe, ZFSet.mem_pair] at hz
      rcases hz with rfl | rfl <;> exact ⟨_, _, rfl⟩
    · rcases hm.mp hy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> rcases hm.mp hy' with ⟨h, rfl⟩ | ⟨h, rfl⟩
      exacts [rfl, hab.mp h, (hab.mp h.symm).symm, rfl]
  have h1 : apply ε a = ξ := apply_eq_of_mem hf (hm.mpr (.inl ⟨rfl, rfl⟩))
  have h2 : apply ε b = η := apply_eq_of_mem hf (hm.mpr (.inr ⟨rfl, rfl⟩))
  have had : a ∈ dom ε := mem_dom.mpr ⟨ξ, hm.mpr (.inl ⟨rfl, rfl⟩)⟩
  have hbd : b ∈ dom ε := mem_dom.mpr ⟨η, hm.mpr (.inr ⟨rfl, rfl⟩)⟩
  have hdm : ∀ x ∈ dom ε, x = a ∨ x = b := fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (hm.mp hy).imp And.left And.left
  have hrm : ∀ y ∈ ran ε, y = ξ ∨ y = η := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (hm.mp hx).imp And.right And.right
  have hr : ∀ y ∈ ran ε, y ∈ θ ∧ y ∉ κ := fun y hy ↦ by
    rcases hrm y hy with rfl | rfl
    exacts [hξ, hη]
  have hi : ∀ x ∈ dom ε, ∀ y ∈ dom ε, apply ε x = apply ε y → x = y := by
    intro x hx y hy h
    rcases hdm x hx with rfl | rfl <;> rcases hdm y hy with rfl | rfl
    · rfl
    · rw [h1, h2] at h
      exact hab.mpr h
    · rw [h1, h2] at h
      exact (hab.mpr h.symm).symm
    · rfl
  have hOA := E.kA E.om
  have hd : dom ε ∈ A := E.dA _ (E.sub (dom_mem hε)) Om hOA fun x hx ↦ by
    rcases hdm x hx with rfl | rfl <;> assumption
  have hκo := E.ord
  have haA := E.kA (hκo.isTransitive.mem_trans ha E.om)
  have hbA := E.kA (hκo.isTransitive.mem_trans hb E.om)
  obtain ⟨D, hD, hDm⟩ := E.funs hd
    (Q := fun τ ↦ (a = b ∨ apply τ a ≠ apply τ b) ∧ apply τ a ≠ c) (by zfdef)
  have hj : ε ∈ j D := by
    have h3 := (E.el (P := fun V _ ρ ↦ ∀ τ ∈ V, τ ∈ ρ 0 ↔ ZFSet.IsFunc (dom τ) (ran τ) τ ∧
      dom τ = ρ 1 ∧ (∀ y ∈ ran τ, y ∈ ρ 2) ∧ (ρ 3 = ρ 4 ∨ apply τ (ρ 3) ≠ apply τ (ρ 4)) ∧
        apply τ (ρ 3) ≠ ρ 5)
      (by uform_auto) (envCons D (envCons (dom ε) (envCons κ (envCons a (envCons b
        fun _ ↦ c))))) (envCons_mem (E.sub hD) (envCons_mem (E.sub (dom_mem hε))
          (envCons_mem (E.sub hk) (envCons_mem (E.sub haN) (envCons_mem (E.sub hbN)
            fun _ ↦ E.sub hcN)))))).mp fun τ hτ ↦ (hDm τ).trans
      ((and_iff_right hτ).trans (and_congr_left' ⟨fun h ↦ h.isFunc_dom_ran, isFunction_of_isFunc⟩))
    have h4 : ε ∈ j D ↔ ZFSet.IsFunc (dom ε) (ran ε) ε ∧ dom ε = j (dom ε) ∧
        (∀ y ∈ ran ε, y ∈ j κ) ∧ (j a = j b ∨ apply ε (j a) ≠ apply ε (j b)) ∧
        apply ε (j a) ≠ j c := h3 ε hε
    rw [h4, E.fix _ hd, E.jk, E.fix _ haA, E.fix _ hbA, E.fix _ (E.kA hc), h1, h2]
    refine ⟨hf.isFunc_dom_ran, rfl, fun y hy ↦ (hr y hy).1, ?_, fun h ↦ hξ.2 (h ▸ hc)⟩
    by_cases h : a = b
    exacts [.inl h, .inr fun h' ↦ h (hab.mpr h')]
  obtain ⟨S, hS, hSm⟩ := E.make hε hD hf hi hd hr (fun τ hτ ↦ by
    obtain ⟨h3, h4, h5, h6, -⟩ := (hDm τ).mp hτ
    exact ⟨E.fA τ h3 h4 (h5 ▸ hd) fun y hy ↦ E.kA (h6 y hy), h4, h5, h6⟩) hj
  refine ⟨S, hS, fun ν hν ↦ ?_⟩
  obtain ⟨-, hνf, hνd, hνr, τ, hτ, hc'⟩ := (hSm ν).mp hν
  obtain ⟨-, -, -, -, h5, h6⟩ := (hDm τ).mp hτ
  rw [hc'.2 a had, hc'.2 b hbd, h1, h2] at h5
  rw [hc'.2 a had, h1] at h6
  rw [hνd]
  exact ⟨hrm, h1 ▸ mem_ran_of_dom hf had, hνf, hνr, h2 ▸ mem_ran_of_dom hf hbd,
    fun h ↦ h5.resolve_left fun e ↦ h (hab.mp e), h6⟩

/-- The large sets form a system. -/
private theorem isSys : Sys N κ (θ \ κ) (large N κ θ A J) := by
  have hk := E.kN
  have hA := E.AN
  have hκo := E.ord
  have h0 : (∅ : Z) ∈ κ := hκo.isTransitive.mem_trans ZFSet.omega_zero E.om
  refine ⟨fun S hS ν hν ↦ ?_, fun S hS ν hν ν' hν' ↦ ?_, fun h ↦ ?_,
    fun S hS B hB hBS ↦ E.ultra hS hB hBS, fun F hF hFW ⟨δ, hδ, h⟩ ↦ E.meet hF hFW hδ h,
    fun S hS ↦ ?_, fun ξ hξ η hη hne ↦ ?_, fun ξ hξ c hc ↦ ?_⟩
  · obtain ⟨-, ε, hε, D, hD, ⟨hf, -, hd, hr, -⟩, -, hSm⟩ := E.elim hS
    obtain ⟨hνN, h1, h2, h3, -⟩ := (hSm ν).mp hν
    refine ⟨h1, fun x y h ↦ ⟨?_, h3 y (mem_ran.mpr ⟨x, h⟩)⟩, ?_⟩
    · have : x ∈ ran ε := h2 ▸ mem_dom.mpr ⟨y, h⟩
      exact ZFSet.mem_sdiff.mpr (hr x this)
    · obtain ⟨γ, hγ, h⟩ := E.cA _ hd
      have hγN := trans hk hγ
      rw [h2]
      exact hasInjectionIn_trans (ran_mem hε) (dom_mem hε) hk (hasInjectionIn_ran_dom hε hf)
        (hasInjectionIn_trans (dom_mem hε) hγN hk h
          (hasInjectionIn_of_subset hγN (hκo.isTransitive _ hγ)))
  · obtain ⟨-, ε, -, D, -, -, -, hSm⟩ := E.elim hS
    exact ((hSm ν).mp hν).2.2.1.trans ((hSm ν').mp hν').2.2.1.symm
  · obtain ⟨-, ε, hε, D, hD, ⟨hf, hi, -, -, hDf, -⟩, hj, hSm⟩ := E.elim h
    obtain ⟨τ, hτ⟩ := E.j_ne hD ⟨ε, hj⟩
    obtain ⟨ν, hν, h1, -⟩ := E.push hε hf hi hτ (trans hD hτ) (hDf τ hτ).2
    exact ZFSet.notMem_empty ν ((hSm ν).mpr ⟨hν, h1⟩)
  · obtain ⟨hSN, ε, hε, D, hD, ⟨hf, -, -, -, hDf, -⟩, -, hSm⟩ := E.elim hS
    refine hasInjectionIn_trans hSN hA hk (hasInjectionIn_of_selector hSN hA
      (P := fun ν τ ↦ τ ∈ D ∧ Comp τ ε ν) (by unfold Comp; zfdef) (fun ν hν ↦ ?_) ?_) E.sA
    · obtain ⟨-, -, -, -, τ, hτ, h⟩ := (hSm ν).mp hν
      exact ⟨τ, (hDf τ hτ).1, hτ, h⟩
    · intro ν hν ν' hν' τ hτ h h'
      exact ((hSm ν).mp hν).2.unique ((hSm ν').mp hν').2 hf h.2 h'.2
  · obtain ⟨S, hS, h⟩ := E.two (zfNat_mem_omega 0) (zfNat_mem_omega 1) (ZFSet.mem_sdiff.mp hξ)
      (ZFSet.mem_sdiff.mp hη) ⟨fun h ↦ (zero_ne_one (zfNat_injective h)).elim,
        fun h ↦ (hne h).elim⟩ h0
    refine ⟨S, hS, fun ν hν ↦ ?_⟩
    obtain ⟨h1, h2, h3, -, h4, h5, -⟩ := h ν hν
    exact ⟨h1, _, _, pair_apply_mem h3 h2, pair_apply_mem h3 h4, h5 hne⟩
  · have hξ' := ZFSet.mem_sdiff.mp hξ
    by_cases hcκ : c ∈ κ
    · obtain ⟨S, hS, h⟩ := E.two (zfNat_mem_omega 0) (zfNat_mem_omega 0) hξ' hξ'
        ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩ hcκ
      refine ⟨S, hS, fun ν hν ↦ ?_⟩
      obtain ⟨h1, h2, h3, -, -, -, h4⟩ := h ν hν
      exact ⟨fun x hx ↦ (h1 x hx).elim id id, h2, fun h ↦ h4 (apply_eq_of_mem h3 h)⟩
    · obtain ⟨S, hS, h⟩ := E.two (zfNat_mem_omega 0) (zfNat_mem_omega 0) hξ' hξ'
        ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩ h0
      refine ⟨S, hS, fun ν hν ↦ ?_⟩
      obtain ⟨h1, h2, h3, h4, -⟩ := h ν hν
      exact ⟨fun x hx ↦ (h1 x hx).elim id id, h2, fun h ↦ hcκ (h4 c (mem_ran.mpr ⟨_, h⟩))⟩

end Emb

end Embedding

section Super

open TreePoset

variable {M : CTM.{0}} {κ : Z}

private theorem hasInjectionIn_graph {V : Set Z} [TransitiveModel V] {f : Z} (hf : f ∈ V)
    (h : IsFunction f) : HasInjectionIn V f (dom f) := by
  have hr := ran_mem hf
  refine hasInjectionIn_of_selector (P := fun z x ↦ ∃ y ∈ ran f, z = ZFSet.pair x y) hf
    (dom_mem hf) (by zfdef) (fun z hz ↦ ?_) ?_
  · obtain ⟨x, y, rfl⟩ := h.1 z hz
    exact ⟨x, mem_dom.mpr ⟨y, hz⟩, y, mem_ran.mpr ⟨x, hz⟩, rfl⟩
  · rintro z hz z' hz' x - ⟨y, -, rfl⟩ ⟨y', -, rfl⟩
    rw [h.2 _ _ _ hz hz']

/-- The embedding given by a supercompact cardinal, for the stage of the cardinal. -/
private theorem exists_emb (h : IsSupercompactIn M.carrier κ) :
    ∃ (N : CTM.{0}) (θ A J : Z) (j : Z → Z), Emb M.carrier N.carrier κ θ A J j := by
  have hk := h.1
  have hreg := h.2.2.1
  have hcard := hreg.1
  have hκo : κ.IsOrdinal := hcard.1
  obtain ⟨A, hAe⟩ : ∃ A, A = vStageIn M.carrier κ := ⟨_, rfl⟩
  have hA : A ∈ M.carrier := hAe ▸ vStageIn_mem hk
  have hκA : κ ⊆ A := fun x hx ↦ hAe ▸ mem_vStageIn_of_mem h hx
  have hAκ : HasInjectionIn M.carrier A κ :=
    hAe ▸ hasInjectionIn_vStageIn_kappa_of_isSupercompactIn h
  have hT := powersetIn_mem hA
  obtain ⟨Λ, hΛ, hΛo, hκΛ, hTΛ⟩ : ∃ Λ ∈ M.carrier, ZFSet.IsOrdinal Λ ∧ κ ⊆ Λ ∧
      HasInjectionIn M.carrier (powersetIn M.carrier A) Λ := by
    obtain ⟨α, hα, hαo, hi⟩ := exists_ordinal_hasInjectionIn hT
    rcases hκo.subset_total hαo with hs | hs
    · exact ⟨α, hα, hαo, hs, hi⟩
    · exact ⟨κ, hk, hκo, subset_rfl, hasInjectionIn_trans hT hα hk hi
        (hasInjectionIn_of_subset hα hs)⟩
  obtain ⟨U, -, hU⟩ := h.2.2.2 Λ hΛ hΛo hκΛ
  let N := ultrapowerCTM M h.1 h.2.1 hΛ hU
  let j := ultrapowerEmb M.carrier h.1 h.2.1 hΛ hU
  have hsub : N.carrier ⊆ M.carrier := ultrapowerCarrier_subset h.1 h.2.1 hΛ hU
  have hjN : ∀ x ∈ M.carrier, j x ∈ N.carrier := fun x hx ↦
    ultrapowerEmb_mem_carrier h.1 h.2.1 hΛ hU hx
  have hfix : ∀ x ∈ A, j x = x := fun x hx ↦ ultrapowerEmb_eq_self h hΛ hU (hAe ▸ hx)
  have hel : ∀ {P : ∀ (V : Set Z) [TransitiveModel V], (ℕ → Z) → Prop}, Uniform P →
      ∀ ρ : ℕ → Z, (∀ i, ρ i ∈ M.carrier) → (P M.carrier ρ ↔ P N.carrier (j ∘ ρ)) := by
    rintro P ⟨φ, hφ⟩ ρ hρ
    exact (hφ M.carrier ρ hρ).symm.trans
      ((ultrapowerEmb_elementary h.1 h.2.1 hΛ hU φ ρ hρ).trans
        (hφ N.carrier _ fun i ↦ hjN _ (hρ i)))
  have hcl {X : Z} (hX : X ∈ M.carrier) (hs : ∀ y ∈ X, y ∈ N.carrier)
      (hi : HasInjectionIn M.carrier X Λ) : X ∈ N.carrier :=
    subset_mem_ultrapower_of_hasInjectionIn h.1 h.2.1 hcard hΛ hΛo hU hX hs hi
  have hiN {X Y : Z} (hX : X ∈ N.carrier) (hY : Y ∈ N.carrier) (hXΛ : HasInjectionIn M.carrier X Λ)
      (hi : HasInjectionIn M.carrier X Y) : HasInjectionIn N.carrier X Y :=
    (hasInjectionIn_ultrapower_iff h.1 h.2.1 hcard hΛ hΛo hU hX hY hXΛ).mpr hi
  have hAN' : ∀ x ∈ A, x ∈ N.carrier := fun x hx ↦ hfix x hx ▸ hjN x (trans hA hx)
  have hκi : HasInjectionIn M.carrier κ Λ := hasInjectionIn_of_subset hk hκΛ
  have hAi := hasInjectionIn_trans hA hk hΛ hAκ hκi
  have hAN : A ∈ N.carrier := hcl hA hAN' hAi
  have hkN : κ ∈ N.carrier := hcl hk (fun x hx ↦ hAN' x (hκA hx)) hκi
  have hΛθ : Λ ∈ j κ := j_U_kappa_gt_lambda h.1 h.2.1 hcard hΛ hΛo hU
  have hθN := hjN κ hk
  -- the restriction of the embedding to the subsets of the stage
  have h0T : (∅ : Z) ∈ powersetIn M.carrier A :=
    (mem_powersetIn hA).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hT hΛ h0T hTΛ
  have hef' := isFunction_of_isFunc hef
  have hed := dom_eq_of_isFunc hef
  have hmem {α : Z} (hα : α ∈ Λ) := (mem_powersetIn hA).mp (apply_mem_codomain hef hα)
  have heN : e ∈ N.carrier := by
    refine ultrapower_lambda_closed h.1 h.2.1 hcard hΛ hΛo hU he hef' hed fun α hα ↦ ?_
    obtain ⟨h1, h2⟩ := hmem hα
    exact hcl h1 (fun y hy ↦ hAN' y (h2 hy))
      (hasInjectionIn_trans h1 hA hΛ (hasInjectionIn_of_subset h1 h2) hAi)
  obtain ⟨l, hl, hlf, hld, hlv⟩ := exists_jLamFun_mem_ultrapower M h hΛ hΛo hU
  have hje (α : Z) (hα : α ∈ Λ) : apply (j e) (apply l α) = j (apply e α) := by
    have hαM := trans hΛ hα
    have := (hel (P := fun V _ ρ ↦ ρ 0 = apply (ρ 1) (ρ 2)) (by uform_auto)
      (envCons (apply e α) (envCons e fun _ ↦ α))
      (envCons_mem (apply_mem he hαM) (envCons_mem he fun _ ↦ hαM))).mp rfl
    have h' : j (apply e α) = apply (j e) (j α) := this
    rw [h', hlv α hα]
  have hΛN : Λ ∈ N.carrier := hed ▸ dom_mem heN
  have hjeN := hjN e he
  obtain ⟨J, hJ, B, -, hJf, hJv⟩ := exists_selector_in_model (ran_mem heN)
    (R := fun D z ↦ ∀ α ∈ Λ, apply e α = D → z = apply (j e) (apply l α)) (by zfdef)
    fun D hD ↦ by
      obtain ⟨α, hα, rfl⟩ := (mem_ran_iff hef').mp hD
      rw [hed] at hα
      refine ⟨j (apply e α), hjN _ (hmem hα).1, fun β hβ hb ↦ ?_⟩
      rw [hje β hβ, hb]
  have hregN : IsRegularCardinalIn N.carrier κ :=
    ⟨⟨hκo, fun α hα hi ↦ hcard.2 α hα (hi.mono hsub)⟩, hreg.2.1,
      fun α hα f hf ↦ hreg.2.2 α hα f (hsub hf)⟩
  have hdA : ∀ x ∈ M.carrier, ∀ y ∈ A, x ⊆ y → x ∈ A := fun x hx y hy hxy ↦
    hAe ▸ subset_mem_vStageIn hk hcard hx hxy (hAe ▸ hy)
  have hsm {d : Z} (hd : d ∈ A) : ∃ γ ∈ κ, HasInjectionIn M.carrier d γ :=
    exists_hasInjectionIn_of_mem_vStageIn h (hAe ▸ hd)
  refine ⟨N, j κ, A, J, j, hsub, hel, hjN, hkN, hθN, rfl, ?_, hAN, hJ, hfix, fun D hD hDA ↦ ?_,
    hregN, h.2.1, hiN hAN hkN hAi hAκ, fun d hd ↦ ?_, hκA, fun f hf hff hfd hfr ↦ ?_, hdA⟩
  · have hθo : (j κ).IsOrdinal := by
      have := (hel (P := fun _ _ ρ ↦ (ρ 0).IsOrdinal) FormulaMeta.u_isOrdinal
        (fun _ ↦ κ) fun _ ↦ hk).mp hκo
      exact this
    exact hκo.mem_of_subset_of_mem hθo hκΛ hΛθ
  · obtain ⟨α, hα, hp⟩ := hes D ((mem_powersetIn hA).mpr ⟨hsub hD, hDA⟩)
    have hv := apply_eq_of_mem hef' hp
    rw [hJv D (mem_ran.mpr ⟨α, hp⟩) α hα hv, hje α hα, hv]
  · obtain ⟨γ, hγ, hi⟩ := hsm hd
    have hdM := trans hA hd
    exact ⟨γ, hγ, hiN (hAN' d hd) (trans hkN hγ) (hasInjectionIn_trans hdM (trans hk hγ) hΛ hi
      (hasInjectionIn_of_subset (trans hk hγ) fun x hx ↦
        hκΛ (hκo.isTransitive.mem_trans hx hγ))) hi⟩
  · obtain ⟨γ, hγ, hi⟩ := hsm hfd
    rw [hAe]
    refine mem_vStageIn_of_subset_and_small hk h.2.1 hreg hf (fun z hz ↦ ?_)
      ⟨γ, hγ, hasInjectionIn_trans hf (dom_mem hf) (trans hk hγ) (hasInjectionIn_graph hf hff) hi⟩
    obtain ⟨x, y, rfl⟩ := hff.1 z hz
    exact pair_mem_vStageIn hk h.2.1 hcard
      (vStageIn_trans hk hκo (hAe ▸ hfd) (mem_dom.mpr ⟨y, hz⟩)) (hAe ▸ hfr (mem_ran.mpr ⟨x, hz⟩))

/-- Below a supercompact cardinal there are unboundedly many systems for the cardinal. -/
private theorem reflect (h : IsSupercompactIn M.carrier κ) {β : Z} (hβ : β ∈ κ) :
    ∃ α ∈ κ, β ∈ α ∧ ∃ W ∈ M.carrier, Sys M.carrier α (κ \ α) W := by
  obtain ⟨N, θ, A, J, j, E⟩ := exists_emb h
  have hβM := trans h.1 hβ
  have := (E.el (P := fun V _ ρ ↦ ∃ α ∈ ρ 0, ρ 1 ∈ α ∧ ∃ W ∈ V, SysF V α (ρ 0) W)
    (by unfold SysF; uform_auto [FormulaMeta.u_isFunction, CaptureFormula.has_injection])
    (envCons κ fun _ ↦ β) (envCons_mem h.1 fun _ ↦ hβM)).mpr (by
      change ∃ α ∈ j κ, j β ∈ α ∧ ∃ W ∈ N.carrier, SysF N.carrier α (j κ) W
      rw [E.jk, E.fix β (E.kA hβ)]
      exact ⟨κ, E.lt, hβ, _, E.large_mem, sys_iff.mp E.isSys⟩)
  obtain ⟨α, hα, hβα, W, hW, hs⟩ := this
  exact ⟨α, hα, hβα, W, hW, sys_iff.mpr hs⟩

/-- A supercompact cardinal gives a model with the gap. -/
private theorem exists_gap (h : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{0}, Gap N.carrier := by
  have hi := isStronglyInaccessibleIn_of_isSupercompactIn h
  obtain ⟨μ, a, k, w, J, c, π, L, I, hπ, hπc, hπμ, hP, hJ⟩ :=
    exists_levels h.1 h.2.1 hi.1 hi.2.1 fun _ hβ ↦ reflect h hβ
  exact L.collapse I hπ hπc hπμ hP hJ

end Super

section Sentence

open TreePoset

private theorem gap_formula : Uniform fun V _ _ ↦ Gap V := by
  unfold Gap Om
  uform_auto [CaptureFormula.has_injection]

end Sentence


/-! ### Universal ultrametric spaces -/

namespace Universal

open Cardinal Order Function Set Topology
open scoped Cardinal Ordinal
open KojmanShelah RecentProgress2

private def r (n : ℕ) : ℝ := 1 + (1/2 : ℝ)^n

private theorem r_gt (n) : 1 < r n := lt_add_of_pos_right _ (by positivity)

private theorem r_mono : StrictAnti r := by
  intro n m h
  apply add_lt_add_right
  exact pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) h

variable {T K : Type}

open Classical in
private def d (x y : ℕ → T) : ℝ :=
  if x = y then 0 else r (PiNat.firstDiff x y)

private theorem d_nonneg (x y : ℕ → T) : 0 ≤ d x y := by
  unfold d
  split
  · exact le_rfl
  exact zero_le_one.trans (r_gt _).le

private theorem ultra (x y z : ℕ → T) : d x z ≤ max (d x y) (d y z) := by
  by_cases h : x = z
  · rw [d, ite_eq_left h]
    exact (d_nonneg x y).trans (le_max_left _ _)
  by_cases h' : x = y
  · subst y
    exact le_max_right _ _
  by_cases h'' : y = z
  · subst z
    exact le_max_left _ _
  simp only [d, ite_eq_right h, ite_eq_right h', ite_eq_right h'']
  rcases min_le_iff.mp (PiNat.min_firstDiff_le x y z h) with hxy | hyz
  · exact (r_mono.antitone hxy).trans (le_max_left _ _)
  exact (r_mono.antitone hyz).trans (le_max_right _ _)

private theorem d_iff (x y : ℕ → T) (n : ℕ) :
    d x y ≤ r (n + 1) ↔ ∀ i ≤ n, x i = y i := by
  unfold d
  split
  · rename_i h
    subst y
    exact iff_of_true (zero_le_one.trans (r_gt _).le) (fun _ _ ↦ rfl)
  rename_i h
  rw [r_mono.le_iff_ge]
  constructor
  · exact fun h i hi ↦ PiNat.apply_eq_of_lt_firstDiff ((Nat.lt_succ_of_le hi).trans_le h)
  intro he
  exact Nat.succ_le_of_lt (lt_of_not_ge fun hl ↦ PiNat.apply_firstDiff_ne h (he _ hl))

private abbrev X [Nonempty T] (x : T → ℕ → T) : Set (ℕ → T) :=
  range x ∪ range (fun l : List T ↦ fun i ↦ l[i]?.getD (Classical.arbitrary T))

@[instance_reducible] private def metric [Nonempty T] (x : T → ℕ → T) : MetricSpace (X x) where
  dist a b := d a.val b.val
  dist_self _ := by simp [d]
  dist_comm a b := by rw [d, d, PiNat.firstDiff_comm, eq_comm (a := a.val)]
  dist_triangle a b c := (ultra a.val b.val c.val).trans
    (max_le (le_add_of_nonneg_right (d_nonneg _ _)) (le_add_of_nonneg_left (d_nonneg _ _)))
  eq_of_dist_eq_zero {a b} he := by
    apply Subtype.ext
    change d a.val b.val = 0 at he
    unfold d at he
    split at he
    · assumption
    exact ((zero_lt_one.trans (r_gt _)).ne' he).elim

private def pad [Nonempty T] (x : T → ℕ → T) {n : ℕ} (u : Fin (n + 1) → T) : X x :=
  ⟨_, Or.inr (mem_range_self (List.ofFn u))⟩

private theorem pad_val [Nonempty T] (x : T → ℕ → T) {n i : ℕ}
    (u : Fin (n + 1) → T) (hi : i ≤ n) : (pad x u).val i = u ⟨i, Nat.lt_succ_of_le hi⟩ := by
  have h : i < (List.ofFn u).length := by simpa using Nat.lt_succ_of_le hi
  simp only [pad, List.getElem?_eq_getElem h, Option.getD_some, List.getElem_ofFn]

private theorem mk_X [Nonempty T] [Infinite T] (x : T → ℕ → T) : #(X x) = #T := by
  apply le_antisymm
  · exact (mk_union_le _ _).trans ((add_le_add mk_range_le mk_range_le).trans
      (by rw [mk_list_eq_mk, add_eq_self (aleph0_le_mk T)]))
  apply mk_le_of_injective (f := fun t : T ↦ pad x (n := 0) (fun _ ↦ t))
  intro a b he
  have he' := congrArg (fun z : X x ↦ z.val 0) he
  simpa only [pad_val _ _ le_rfl] using he'

variable [LinearOrder T] [WellFoundedLT T] [Nonempty T] [NoMaxOrder T]
    [IsRegularCardinalOrder T]

omit [Nonempty T] [NoMaxOrder T] [IsRegularCardinalOrder T] in
private theorem increasing_codes (ht : (#T).ord = typeLT T) (hω : ℵ₀ ≤ #T) :
    #(ℕ → T) ≤ #({a : ℕ → T // StrictMono a}) := by
  have aux (t : T) : Nonempty (T ↪ Ioi t) := by
    change #T ≤ #(Ioi t)
    by_contra! h
    have hsmall := (mk_union_le (Iic t) (Ioi t)).trans_lt
      (Cardinal.add_lt_of_lt hω (mk_Iic_lt t ht hω) h)
    rw [Iic_union_Ioi, mk_univ] at hsmall
    exact hsmall.false
  let E (t) := (aux t).some
  let a (x : ℕ → T) : ℕ → T := Nat.rec (x 0) (fun n t ↦ (E t (x (n + 1))).val)
  have step (x n) : a x (n + 1) = (E (a x n) (x (n + 1))).val := rfl
  have hm (x) : StrictMono (a x) :=
    strictMono_nat_of_lt_succ fun n ↦ (E (a x n) (x (n + 1))).property
  apply mk_le_of_injective (f := fun x ↦ (⟨a x, hm x⟩ : {a : ℕ → T // StrictMono a}))
  intro x y h
  have hh : a x = a y := congrArg Subtype.val h
  funext n
  cases n with
  | zero => exact congrFun hh 0
  | succ n =>
    apply (E (a x n)).injective
    apply Subtype.ext
    rw [← step, hh, step]

private theorem club_cut (hT : ℵ₀ < #T) {x : T → ℕ → T} (g : ℕ → X x → T)
    (hg : ∀ n u v, g n u = g n v ↔ ∀ i ≤ n, u.val i = v.val i) :
    ∃ C : Set T, IsClub C ∧ ∀ z ∈ C, ∀ n, ∀ u : X x, Monotone u.val →
      (g n u < z ↔ u.val n < z) := by
  classical
  have hco : cof T ≠ ℵ₀ := by rw [cof_eq_cardinalMk]; exact hT.ne'
  have bound (t : T) (n : ℕ) :
      ∃ y : T, ∀ l : Fin (n + 1) → Iic t,
        g n (pad x (fun i ↦ (l i).val)) < y := by
    apply KojmanShelah.exists_above
    rw [mk_arrow, lift_id, lift_id, mk_fin, cof_eq_cardinalMk]
    exact power_nat_le_max.trans_lt (max_lt (mk_Iic_lt t ord_cardinalMk hT.le) hT)
  choose b hb using bound
  have below (t : T) (n : ℕ) : ∃ y : T, ∀ u, g n u = t → u.val n ≤ y := by
    by_cases h : ∃ u, g n u = t
    · obtain ⟨u, hu⟩ := h
      exact ⟨u.val n, fun v hv ↦ ((hg n v u).mp (hv.trans hu.symm) n le_rfl).le⟩
    exact ⟨Classical.arbitrary T, fun u hu ↦ (h ⟨u, hu⟩).elim⟩
  choose a ha using below
  let F (t : T) := ⋂ n : ℕ, Ioi (max (a t n) (b t n))
  have hc : IsClub {z | ∀ t < z, z ∈ F t} :=
    IsClub.diag hco (fun _ ↦ IsClub.iInter_of_countable hco (fun _ ↦ isClub_Ioi _))
  refine ⟨_, hc, ?_⟩
  intro z hz n u hu
  have h (t) (ht : t < z) : max (a t n) (b t n) < z := mem_iInter.mp (hz t ht) n
  constructor
  · intro ht
    exact (ha _ n u rfl).trans_lt ((le_max_left _ _).trans_lt (h _ ht))
  intro ht
  let l (i : Fin (n + 1)) : Iic (u.val n) :=
    ⟨u.val i, hu (Nat.le_of_lt_succ i.isLt)⟩
  have he : g n u = g n (pad x fun i ↦ (l i).val) :=
    (hg n _ _).mpr fun _ hi ↦ (pad_val x (fun i ↦ (l i).val) hi).symm
  rw [he]
  exact (hb _ n l).trans ((le_max_right _ _).trans_lt (h _ ht))

omit [Nonempty T] [NoMaxOrder T] [IsRegularCardinalOrder T] in
private theorem ball_codes {U : Type} [m : MetricSpace U] (h : IsUltrametric m)
    (D : Set U) (hd : Dense D) (hc : #D ≤ #T) :
    ∃ π : ℕ → U → T, ∀ n u v, π n u = π n v ↔ dist u v ≤ r (n + 1) := by
  classical
  obtain ⟨e⟩ := hc
  let B (n : ℕ) (u : U) := {t | ∃ a : D, e a = t ∧ dist u a.val ≤ r (n + 1)}
  have hn (n u) : (B n u).Nonempty := by
    obtain ⟨a, ha, h'⟩ := hd.exists_dist_lt u one_pos
    exact ⟨_, ⟨a, ha⟩, rfl, h'.le.trans (r_gt _).le⟩
  let π (n u) := wellFounded_lt.min (B n u) (hn n u)
  have hm (n u) : π n u ∈ B n u := wellFounded_lt.min_mem _ _
  have sub (n : ℕ) (u v : U) (hvu : dist v u ≤ r (n + 1)) : B n u ⊆ B n v := by
    rintro _ ⟨a, rfl, ha⟩
    exact ⟨a, rfl, (h v u a.val).trans (max_le hvu ha)⟩
  refine ⟨π, fun n u v ↦ ?_⟩
  constructor
  · intro he
    obtain ⟨a, ha, hua⟩ := hm n u
    obtain ⟨b, hb, hvb⟩ := hm n v
    obtain rfl := e.injective (ha.trans (he.trans hb.symm))
    rw [dist_comm] at hvb
    exact (h _ _ _).trans (max_le hua hvb)
  intro he
  exact le_antisymm (WellFoundedLT.min_le (sub n v u he (hm n v)))
    (WellFoundedLT.min_le (sub n u v (by rwa [dist_comm]) (hm n u)))

variable [LinearOrder K] [WellFoundedLT K] [NoMaxOrder K]
    [IsRegularCardinalOrder K]

omit [NoMaxOrder K] [IsRegularCardinalOrder K] in
private theorem size_bound (hK : (#K).ord = typeLT K) (hk : ℵ₀ ≤ #K)
    (hT : 𝔠 < #T) (c : T → K → T) (hc : ∀ t, StrictMono (c t))
    (hguess : ∀ C : Set T, IsClub C → ∃ t, ∀ k, c t k ∈ C)
    (huniv : VaughanZfcUniversalUltrametricSpaceMinimalWeight) : #K ^ ℵ₀ ≤ #T := by
  classical
  have hω := aleph0_lt_continuum.trans hT
  obtain ⟨U, m, hu, hw, he⟩ := huniv T hT
  obtain ⟨D, hd, hcard⟩ := UniversalMetric.exists_dense U
  have hdt : #D ≤ #T := hcard.trans_eq hw
  obtain ⟨π, hπ⟩ := ball_codes hu D hd hdt
  let A := {a : ℕ → K // StrictMono a}
  have code (a : A) : ∃ p : T × D, ∀ n k, π n p.2.val < c p.1 k ↔ a.val n < k := by
    let x (t : T) := c t ∘ a.val
    obtain ⟨e, he'⟩ := he (X x) (metric x) (fun u v w ↦ ultra u.val v.val w.val) (mk_X x)
    let g (n : ℕ) (u : X x) := π n (e u)
    have hg (n : ℕ) (u v : X x) :
        g n u = g n v ↔ ∀ i ≤ n, u.val i = v.val i := by
      rw [show g n u = g n v ↔ _ from hπ n (e u) (e v), he']
      exact d_iff _ _ _
    obtain ⟨C, hC, hcut⟩ := club_cut hω g hg
    obtain ⟨t, ht⟩ := hguess C hC
    let u : X x := ⟨x t, Or.inl (mem_range_self _)⟩
    obtain ⟨z, hz, hclose⟩ := hd.exists_dist_lt (e u) one_pos
    refine ⟨(t, ⟨z, hz⟩), fun n k ↦ ?_⟩
    change π n z < c t k ↔ _
    have eq : g n u = π n z := (hπ n _ _).mpr (hclose.le.trans (r_gt _).le)
    rw [← eq, hcut _ (ht k) n u ((hc t).comp a.property).monotone]
    exact (hc t).lt_iff_lt
  choose f h using code
  have hi : Injective f := by
    intro a b hab
    apply Subtype.ext
    funext n
    have cut (k : K) : a.val n < k ↔ b.val n < k := by
      rw [← h a n k, ← h b n k, hab]
    exact le_antisymm (le_of_not_gt fun h ↦ (lt_irrefl _) ((cut _).mpr h))
      (le_of_not_gt fun h ↦ (lt_irrefl _) ((cut _).mp h))
  calc
    #K ^ ℵ₀ = #(ℕ → K) := by rw [mk_arrow, lift_id, lift_id, mk_nat]
    _ ≤ #A := increasing_codes hK hk
    _ ≤ #(T × D) := mk_le_of_injective hi
    _ ≤ #T := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul_of_nonneg_left hdt zero_le).trans_eq (mul_eq_self hω.le)

section Guess

variable {J : Type} [LinearOrder J] [WellFoundedLT J] [NoMaxOrder J] [Nonempty J]
  [IsRegularCardinalOrder J]

omit [Nonempty T] [NoMaxOrder T] [Nonempty J] [NoMaxOrder K] [IsRegularCardinalOrder K] in
/-- Guess increasing sequences even when the requested length is singular.
At step j, use only the first j elements in a fixed enumeration of each
initial segment. On a club of j's, no element in the part of a fixed enumeration
already considered is removed for the first time at step j. -/
private theorem guess_successor (hk : ℵ₀ ≤ #K) (hkj : #K < cof J) (ht : #T = succ #J) :
    ∃ c : T → K → T, (∀ t, StrictMono (c t)) ∧
      ∀ E : Set T, IsClub E → ∃ t, ∀ i, c t i ∈ E := by
  classical
  have hj := hk.trans_lt hkj
  have hjt : #J < cof T := by rw [cof_eq_cardinalMk, ht]; exact lt_succ _
  have hkt := (hkj.trans_le (cof_le_cardinalMk J)).trans hjt
  have hti := hk.trans_lt hkt
  have grow (E : Set T) (hE : IsClub E) : ∃ f : K → T, StrictMono f ∧ ∀ i, f i ∈ E := by
    have hstep (i : K) (f : Iio i → E) : ∃ x : E, ∀ j, f j < x := by
      obtain ⟨x, hx⟩ := exists_above ((mk_set_le (Iio i)).trans_lt hkt) (fun j ↦ (f j).val)
      obtain ⟨y, hy, hxy⟩ := hE.isCofinal x
      exact ⟨⟨y, hy⟩, fun j ↦ (hx j).trans_le hxy⟩
    let f : K → E := wellFounded_lt.fix fun i prev ↦
      (hstep i (fun j ↦ prev j.val j.property)).choose
    refine ⟨fun i ↦ f i, ?_, fun i ↦ (f i).property⟩
    intro i j hij
    change f i < f j
    have he : f j = (hstep j (fun k ↦ f k.val)).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (hstep j (fun k ↦ f k.val)).choose_spec ⟨i, hij⟩
  have he (δ : T) : #(Iio δ) ≤ #J :=
    lt_succ_iff.mp ((mk_Iio_lt δ ord_cardinalMk).trans_eq ht)
  let e (δ : T) : Iio δ ↪ J := (he δ).some
  obtain ⟨base, hbase, -⟩ := grow _ IsClub.univ
  let good (E : Set T) (j : J) (δ : T) (f : K → T) :=
    StrictMono f ∧ ∀ i, f i ∈ E ∧ ∃ h : f i < δ, e δ ⟨f i, h⟩ < j
  have select (E : Set T) (j : J) (δ : T) :
      ∃ f : K → T, StrictMono f ∧ ((∃ g, good E j δ g) → good E j δ f) := by
    by_cases h : ∃ g, good E j δ g
    · exact ⟨h.choose, h.choose_spec.1, fun _ ↦ h.choose_spec⟩
    exact ⟨base, hbase, fun H ↦ (h H).elim⟩
  choose c hc using select
  by_contra! H
  have avoid (E : Set T) (j : J) : ∃ F : {s : Set T // IsClub s},
      ∀ δ, ∃ i, c E j δ i ∉ F.val := by
    obtain ⟨F, hF, h⟩ := H (c E j) (fun δ ↦ (hc E j δ).1)
    exact ⟨⟨F, hF⟩, h⟩
  let F : J → {s : Set T // IsClub s} := wellFounded_lt.fix fun j prev ↦
    (avoid (⋂ i : Iio j, (prev i.val i.property).val) j).choose
  let E (j : J) := ⋂ i : Iio j, (F i.val).val
  have hF (j : J) (δ : T) : ∃ i, c (E j) j δ i ∉ (F j).val := by
    have heq : F j = (avoid (E j) j).choose := by
      dsimp only [F, E]
      rw [WellFounded.fix_eq]
    rw [heq]
    exact (avoid _ _).choose_spec δ
  have hall : IsClub (⋂ j, (F j).val) :=
    IsClub.iInter hti.ne' (by simpa using hjt) (fun j ↦ (F j).property)
  obtain ⟨f, hf, hf'⟩ := grow _ hall
  obtain ⟨δ, hδ⟩ := exists_above hkt f
  obtain ⟨u, hu⟩ := exists_above hkj (fun i ↦ e δ ⟨f i, hδ i⟩)
  have removed (x : Iio δ) : ∃ j, (∃ k, x.val ∉ (F k).val) → x.val ∉ (F j).val := by
    by_cases h : ∃ k, x.val ∉ (F k).val
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨u, fun h' ↦ (h h').elim⟩
  choose remove hr using removed
  have : Nonempty (Iio δ) := by
    obtain ⟨i⟩ := mk_ne_zero_iff.mp (aleph0_pos.trans_le hk).ne'
    exact ⟨⟨_, hδ i⟩⟩
  let b (i : J) := remove (invFun (e δ) i)
  have hclub := IsClub.diag hj.ne' (fun i ↦ isClub_Ioi (b i))
  obtain ⟨j, hj', huj⟩ := hclub.isCofinal u
  have hg : good (E j) j δ (c (E j) j δ) := by
    apply (hc _ _ _).2
    exact ⟨f, hf, fun i ↦ ⟨mem_iInter.mpr fun k ↦ mem_iInter.mp (hf' i) k.val,
      hδ i, (hu i).trans_le huj⟩⟩
  obtain ⟨i, hi⟩ := hF j δ
  obtain ⟨hm, hw, hidx⟩ := hg.2 i
  let x : Iio δ := ⟨c (E j) j δ i, hw⟩
  have hlt : b (e δ x) < j := hj' _ hidx
  rw [show b (e δ x) = remove x from congrArg remove (leftInverse_invFun (e δ).injective x)]
    at hlt
  exact hr x ⟨j, hi⟩ (mem_iInter.mp hm ⟨_, hlt⟩)

end Guess

/-- The second successor already suffices for the countable power bound. -/
private theorem sharper_bound (o : Ordinal.{0}) (h : 𝔠 < ℵ_ (o + 1 + 1))
    (hu : VaughanZfcUniversalUltrametricSpaceMinimalWeight) :
    (ℵ_ o) ^ ℵ₀ ≤ ℵ_ (o + 1 + 1) := by
  let S := (ℵ_ o).ord.ToType
  have hs : #S = ℵ_ o := mk_ord_toType _
  have hk := (aleph0_le_aleph o).trans_eq hs.symm
  have hj : #S < cof (Level o) := by
    rw [hs, cof_level]
    exact aleph.strictMono (lt_add_one _)
  have ht : #(Level (o + 1)) = succ #(Level o) := by
    rw [mk_level, mk_level, succ_aleph]
  obtain ⟨c, hc, hg⟩ := guess_successor hk hj ht
  have hT : 𝔠 < #(Level (o + 1)) := by rwa [mk_level]
  have he : (#S).ord = typeLT S := by rw [hs, show typeLT S = _ from Ordinal.type_toType _]
  simpa only [hs, mk_level] using size_bound he hk hT c hc hg hu

end Universal

section Conclusion

open Cardinal

private theorem inj_iff {a b : Z} : HasInjectionIn Set.univ a b ↔ a.card ≤ b.card :=
  hasInjectionIn_univ_iff

private theorem gap_iff : Gap Set.univ ↔
    ∃ o : Ordinal.{0}, 𝔠 ≤ ℵ_ o ∧ ℵ_ (o + 1 + 1) < ℵ_ o ^ ℵ₀ := by
  have hs (a : Z) : (cardSuccIn Set.univ (cardSuccIn Set.univ a)).card =
      Order.succ (Order.succ a.card) := Singular.card_iter_cardSuccIn_univ 2 a
  have key (K : Z) : (HasInjectionIn Set.univ Om K ∧ HasInjectionIn Set.univ
      (powersetIn Set.univ Om) K ∧ ¬ HasInjectionIn Set.univ (funsIn Set.univ Om K)
        (cardSuccIn Set.univ (cardSuccIn Set.univ K))) ↔
      ℵ₀ ≤ K.card ∧ 𝔠 ≤ K.card ∧ Order.succ (Order.succ K.card) < K.card ^ ℵ₀ := by
    rw [inj_iff, inj_iff, inj_iff, hs, Singular.card_funsIn_univ, powersetIn_univ,
      ZFSet.card_powerset, card_omega, two_power_aleph0, not_le]
  unfold Gap
  simp only [Set.mem_univ, true_and, key]
  constructor
  · rintro ⟨K, h0, h1, h2⟩
    obtain ⟨o, ho⟩ := mem_range_aleph_iff.mpr h0
    rw [← ho] at h1 h2
    exact ⟨o, h1, by rwa [succ_aleph, succ_aleph] at h2⟩
  · rintro ⟨o, h1, h2⟩
    refine ⟨(ℵ_ o).ord.toZFSet, ?_⟩
    rw [Ordinal.card_toZFSet, card_ord]
    exact ⟨aleph0_le_aleph o, h1, by rwa [succ_aleph, succ_aleph]⟩

/-- There is a cardinal, at least the continuum, whose countable power exceeds its second
successor. -/
@[expose] public def Hypothesis : Prop :=
  ∃ o : Ordinal.{0}, 𝔠 ≤ ℵ_ o ∧ ℵ_ (o + 1 + 1) < ℵ_ o ^ ℵ₀

private theorem relative : Nonempty (ConsistentRelativeToSupercompact Hypothesis) := by
  obtain ⟨φ, hs, hφ⟩ := FormulaMeta.uniform_toSentence (P := fun V _ ↦ Gap V) gap_formula
  have eq (V : Set Z) [TransitiveModel V] : Satisfies V φ ↔ Gap V :=
    hφ V _ fun _ ↦ empty_mem V
  refine ⟨⟨φ, hs, (eq Set.univ).trans gap_iff, fun M κ h ↦ ?_⟩⟩
  obtain ⟨N, hN⟩ := exists_gap h
  exact ⟨N, (eq N.carrier).mpr hN⟩

/-- The hypothesis holds in a forcing extension of any countable transitive model with a
supercompact cardinal. -/
public noncomputable def consistent : ConsistentRelativeToSupercompact Hypothesis :=
  Classical.choice relative

/-- Under the hypothesis, some cardinal above the continuum is not the weight of a universal
ultrametric space for its cardinality. -/
public theorem disproved (h : Hypothesis) :
    ¬ RecentProgress2.VaughanZfcUniversalUltrametricSpaceMinimalWeight := by
  obtain ⟨o, h1, h2⟩ := h
  exact fun hu ↦ h2.not_ge (Universal.sharper_bound o (h1.trans_lt (aleph.strictMono
    ((lt_add_one o).trans (lt_add_one _)))) hu)

end Conclusion


end TopologyByExample.OpenProblems.Resolved.TbeOp2587
