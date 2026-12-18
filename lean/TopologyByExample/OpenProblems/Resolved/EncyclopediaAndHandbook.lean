/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Basic.Countable.Small
public import Mathlib.Data.List.Induction
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Real
public import Mathlib.MeasureTheory.Function.ContinuousMapDense
import Mathlib.MeasureTheory.Function.LpSpace.InfiniteSum
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.MeasureTheory.Measure.Decomposition.IntegralRNDeriv
public import Mathlib.MeasureTheory.Measure.Decomposition.RadonNikodym
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.MeasureTheory.Measure.SeparableMeasure
public import Mathlib.NumberTheory.Padics.ProperSpace
public import Mathlib.Order.Ideal
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.Instances.Shrink
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Perfect
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.Consolidated.DoubleMidsetPart03
public import TopologyByExample.Theorems.Consolidated.GeneralLayer036
public import TopologyByExample.Theorems.Consolidated.TbeOp0568
public import TopologyByExample.Theorems.Consolidated.TbeOp2150
public import TopologyByExample.Theorems.FirstCountableNormalCwhSingular
public import TopologyByExample.Theorems.SparseTwin049

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.EncyclopediaAndHandbook`

Consolidated from 29 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HilbertSmith/Residues.lean
section _Consolidated_001

/-!
# Compatible residues of the p-adic integers

The coordinates of a p-adic integer give its compatible residues modulo the powers of `p`.
This identifies the usual p-adic topology with the subspace topology on compatible residues.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Function Set Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.HilbertSmith

variable (p : ℕ) [Fact p.Prime]

private noncomputable def residues (x : ℤ_[p]) : PAdicInt p := by
  letI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  refine ⟨fun n => (PadicInt.toZModPow (n + 1) x).val, fun n => ⟨ZMod.val_lt _, ?_⟩⟩
  have h := congrArg ZMod.val (PadicInt.cast_toZModPow (n + 1) (n + 2) (by omega) x)
  rwa [ZMod.cast_eq_val, ZMod.val_natCast] at h

private theorem continuous_residues : Continuous (residues p) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro n
  apply continuous_iff_continuousAt.mpr
  intro x
  refine (continuousAt_const (y := (PadicInt.toZModPow (n + 1) x).val)).congr_of_eventuallyEq ?_
  have hp : 0 < (p : ℝ) := by
    exact_mod_cast (Fact.out : p.Prime).pos
  have hpos : 0 < (p : ℝ) ^ (-(n + 1 : ℕ) : ℤ) := zpow_pos hp _
  filter_upwards [Metric.ball_mem_nhds x hpos] with y hy
  have hnorm : ‖y - x‖ ≤ (p : ℝ) ^ (-(n + 1 : ℕ) : ℤ) := by
    exact le_of_lt (by simpa only [Metric.mem_ball, dist_eq_norm] using hy)
  rw [PadicInt.norm_le_pow_iff_mem_span_pow, ← PadicInt.ker_toZModPow,
    RingHom.mem_ker, map_sub, sub_eq_zero] at hnorm
  exact congrArg ZMod.val hnorm

private theorem residues_injective : Injective (residues p) := by
  let : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  intro x y xy
  apply PadicInt.ext_of_toZModPow.mp
  intro n
  cases n with
  | zero => exact @Subsingleton.elim (ZMod 1) inferInstance _ _
  | succ n =>
    have h := congrArg (fun a : PAdicInt p => a.val n) xy
    exact ZMod.val_injective _ h

omit [Fact p.Prime] in
private theorem residue_mod_of_le (x : PAdicInt p) {m n : ℕ} (hmn : m ≤ n) :
    x.val n % p ^ (m + 1) = x.val m := by
  induction n, hmn using Nat.le_induction with
  | base => exact Nat.mod_eq_of_lt (x.property m).1
  | succ n hmn ih =>
    rw [← Nat.mod_mod_of_dvd (x.val (n + 1)) (pow_dvd_pow p (Nat.succ_le_succ hmn)),
      (x.property n).2, ih]

private theorem residues_surjective : Surjective (residues p) := by
  intro x
  have hlim : Tendsto (fun n : ℕ => residues p (x.val n : ℤ_[p])) atTop (𝓝 x) := by
    rw [tendsto_subtype_rng, tendsto_pi_nhds]
    intro m
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop m] with n hn
    change x.val m = (PadicInt.toZModPow (m + 1) (x.val n : ℤ_[p])).val
    rw [map_natCast, ZMod.val_natCast, residue_mod_of_le p x hn]
  have hclosed : IsClosed (range (residues p)) :=
    (isCompact_range (continuous_residues p)).isClosed
  exact hclosed.mem_of_tendsto hlim (Eventually.of_forall fun n => mem_range_self _)

/-- A topological p-adic integer group is homeomorphic to the p-adic integers, with addition
corresponding to the group multiplication. -/
theorem exists_equiv (G : Type) [Group G] [TopologicalSpace G] (hg : IsPAdicIntGroup p G) :
    ∃ e : ℤ_[p] ≃ₜ G, ∀ a b, e (a + b) = e a * e b := by
  let : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  obtain ⟨_, _, _, e, he⟩ := hg
  let r : ℤ_[p] ≃ PAdicInt p :=
    Equiv.ofBijective (residues p) ⟨residues_injective p, residues_surjective p⟩
  let h : ℤ_[p] ≃ₜ PAdicInt p :=
    Continuous.homeoOfEquivCompactToT2 (f := r) (continuous_residues p)
  refine ⟨h.trans e.symm, fun a b => e.injective (Subtype.ext (funext fun n => ?_))⟩
  change (e (e.symm (h (a + b)))).val n = (e (e.symm (h a) * e.symm (h b))).val n
  rw [he, e.apply_symm_apply, e.apply_symm_apply, e.apply_symm_apply]
  change (PadicInt.toZModPow (n + 1) (a + b)).val =
    ((PadicInt.toZModPow (n + 1) a).val + (PadicInt.toZModPow (n + 1) b).val) % p ^ (n + 1)
  rw [map_add, ZMod.val_add]

end TopologyByExample.HilbertSmith

end
end _Consolidated_001

-- Source: TallFirstCountableNormalCwh.lean
section _Consolidated_002

/-!
# Under `♢` for stationary systems and GCH, closed discrete sets of normal first-countable spaces
are `G_δ`

Tall's account (Handbook of Set-Theoretic Topology, Chapter 15, Theorem 2.6) of the theorem that
`V = L` makes normal spaces of character at most `𝔠` collectionwise Hausdorff uses only
Fleissner's diamond for stationary systems (regular cardinals) and GCH (singular cardinals of
uncountable cofinality). The main library proves the first-countable case
(`TopologyByExample.FirstCountableCwh.isPointSeparated_of_diamondStat_of_gch`). A separated closed
discrete set in a first-countable `T₁` space is a `G_δ`, so the statement of TBE-OP-2109 holds in
any model of `♢` for stationary systems and GCH (certified by
`TopologyByExample.Forcing.diamondStatGchConsistentWithZFC`).

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TallFirstCountableNormalCwh

/-- TBE-OP-2109: under `♢` for stationary systems and GCH, every closed discrete subset of a
normal first-countable `T₁` space is a `G_δ`-set. -/
theorem op2109 (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    EncyclopediaAndHandbook.MaNotChNormalFirstCountableClosedDiscreteGDelta := by
  intro X _ _ _ _ D hDc hDd
  exact (FirstCountableCwh.isPointSeparated_of_diamondStat_of_gch h.1 h.2 hDc hDd).isGδ

end TopologyByExample.OpenProblems.Solutions.TallFirstCountableNormalCwh

end
end _Consolidated_002

-- Source: TbeOp0284/Core.lean
section _Consolidated_003

/-!
# Ideals from linked compact conditions

We use sequences of refinements meeting countably many cofinal sets. Compactness
gives a common point. A countable coloring by linked families makes decisions dense
for every Borel set and bounds the size of antichains in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

/-- The Cantor group. -/
abbrev X := ℕ → Bool

/-- A system of compact conditions, with stronger conditions higher in the order. -/
structure System (P : Type*) [Preorder P] where
  /-- The represented subset of the Cantor group. -/
  body : P → Set X
  /-- The bodies are nonempty. -/
  ne : ∀ p, (body p).Nonempty
  /-- Each body is closed. -/
  closed : ∀ p, IsClosed (body p)
  /-- Refinement shrinks the represented set. -/
  anti : Antitone body
  /-- The link class of a condition. -/
  color : P → ℕ
  /-- Conditions of the same color have a common refinement. -/
  link : ∀ p q, color p = color q → ∃ r, p ≤ r ∧ q ≤ r
  /-- A point in the intersection with an open set allows refinement into that set. -/
  refine_open : ∀ p U, IsOpen U → (body p ∩ U).Nonempty → ∃ q, p ≤ q ∧ body q ⊆ U
  /-- No single point is unavoidable. -/
  escape : ∀ p x, ∃ q, p ≤ q ∧ x ∉ body q

namespace System

variable {P : Type*} [Preorder P] (S : System P)

/-- A sequence meeting countably many requirements has all its limit points in the set. -/
def Forces (p : P) (A : Set X) : Prop :=
  ∃ D : Set (Order.Cofinal P), D.Countable ∧ ∀ f : ℕ → P, Monotone f →
    (∃ i, p ≤ f i) → (∀ d ∈ D, ∃ q ∈ d, ∃ i, q ≤ f i) →
    ∀ x, (∀ i, x ∈ S.body (f i)) → x ∈ A

variable {S} {p q : P} {A B : Set X}

/-- Membership in the body alone is sufficient. -/
theorem forces_of_subset (h : S.body p ⊆ A) : S.Forces p A := by
  refine ⟨∅, countable_empty, ?_⟩
  rintro f - ⟨i, hi⟩ - x hx
  exact h (S.anti hi (hx i))

/-- Forcing is monotone in both arguments. -/
theorem Forces.mono (h : S.Forces p A) (hpq : p ≤ q) (hab : A ⊆ B) : S.Forces q B := by
  obtain ⟨D, hd, h⟩ := h
  refine ⟨D, hd, ?_⟩
  rintro f hf ⟨i, hi⟩ hm x hx
  exact hab (h f hf ⟨i, hpq.trans hi⟩ hm x hx)

/-- The Rasiowa–Sikorski sequence realizes the requirements. -/
theorem Forces.nonempty (h : S.Forces p A) : A.Nonempty := by
  obtain ⟨D, hd, h⟩ := h
  let := hd.toEncodable
  let f := Order.sequenceOfCofinals p (fun d : D ↦ d.val)
  have hf : Monotone f := Order.sequenceOfCofinals.monotone p _
  have hm : ∀ d ∈ D, ∃ q ∈ d, ∃ i, q ≤ f i :=
    fun d hD ↦ ⟨_, Order.sequenceOfCofinals.encode_mem p (fun d : D ↦ d.val) ⟨d, hD⟩,
      _, le_rfl⟩
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun i ↦ S.body (f i)) (fun i ↦ S.anti (hf (Nat.le_succ i)))
      (fun i ↦ S.ne _) (S.closed _).isCompact (fun i ↦ S.closed _)
  exact ⟨x, h f hf ⟨0, le_rfl⟩ hm x (mem_iInter.1 hx)⟩

/-- Simultaneously meet two lists of requirements. -/
theorem Forces.inter (h : S.Forces p A) (k : S.Forces p B) : S.Forces p (A ∩ B) := by
  obtain ⟨D, hd, h⟩ := h
  obtain ⟨E, he, k⟩ := k
  refine ⟨D ∪ E, hd.union he, ?_⟩
  intro f hf hp hm x hx
  exact ⟨h f hf hp (fun d i ↦ hm d (Or.inl i)) x hx,
    k f hf hp (fun d i ↦ hm d (Or.inr i)) x hx⟩

/-- Countably many lists combine into one. -/
theorem forces_compl_iUnion {b : ℕ → Set X} (h : ∀ n, S.Forces p (b n)ᶜ) :
    S.Forces p (⋃ n, b n)ᶜ := by
  choose D hd hD using h
  refine ⟨⋃ n, D n, countable_iUnion hd, ?_⟩
  intro f hf hp hm x hx hxB
  obtain ⟨n, hn⟩ := mem_iUnion.1 hxB
  exact hD n f hf hp (fun d i ↦ hm d (mem_iUnion.2 ⟨n, i⟩)) x hx hn

/-- One representative per color suffices to turn dense local decisions into
a single countable list of requirements. -/
theorem forces_of_dense (h : ∀ q, p ≤ q → ∃ r, q ≤ r ∧ S.Forces r A) : S.Forces p A := by
  classical
  let I := {n : ℕ // ∃ r, S.color r = n ∧ S.Forces r A}
  choose t ht htA using fun n : I ↦ n.property
  choose D hd hD using htA
  let U := {q | (¬ ∃ r, p ≤ r ∧ q ≤ r) ∨ ∃ n, t n ≤ q}
  have hu : IsCofinal U := by
    intro q
    by_cases hc : ∃ r, p ≤ r ∧ q ≤ r
    · obtain ⟨r, hr, hqr⟩ := hc
      obtain ⟨s, hrs, hs⟩ := h r hr
      let n : I := ⟨S.color s, s, rfl, hs⟩
      obtain ⟨v, htv, hsv⟩ := S.link (t n) s (ht n)
      exact ⟨v, Or.inr ⟨n, htv⟩, hqr.trans (hrs.trans hsv)⟩
    · exact ⟨q, Or.inl hc, le_rfl⟩
  let u : Order.Cofinal P := ⟨U, hu⟩
  refine ⟨insert u (⋃ n, D n), (countable_iUnion hd).insert _, ?_⟩
  rintro f hf ⟨i, hi⟩ hm
  obtain ⟨v, hv, j, hj⟩ := hm u (mem_insert _ _)
  rcases (show v ∈ U from hv) with hbad | ⟨n, hn⟩
  · exact (hbad ⟨f (max i j), hi.trans (hf (le_max_left _ _)),
      hj.trans (hf (le_max_right _ _))⟩).elim
  · exact hD n f hf ⟨j, hn.trans hj⟩ fun d k ↦ hm d (mem_insert_of_mem u (mem_iUnion.2 ⟨n, k⟩))

/-- Dense decisions are preserved under the operations generating the Borel sets. -/
theorem decides (S : System P) (hb : IsBorelSet A) :
    ∀ p, ∃ q, p ≤ q ∧ (S.Forces q A ∨ S.Forces q Aᶜ) := by
  apply hb {B | ∀ p, ∃ q, p ≤ q ∧ (S.Forces q B ∨ S.Forces q Bᶜ)}
  · intro U hu p
    by_cases h : (S.body p ∩ U).Nonempty
    · obtain ⟨q, hpq, hq⟩ := S.refine_open p U hu h
      exact ⟨q, hpq, Or.inl (forces_of_subset hq)⟩
    · exact ⟨p, le_rfl, Or.inr (forces_of_subset fun x hx hU ↦ h ⟨x, hx, hU⟩)⟩
  · intro B h p
    obtain ⟨q, hpq, hq⟩ := h p
    exact ⟨q, hpq, by simpa only [compl_compl] using hq.symm⟩
  · intro b h p
    by_cases hpos : ∃ n q, p ≤ q ∧ S.Forces q (b n)
    · obtain ⟨n, q, hpq, hq⟩ := hpos
      exact ⟨q, hpq, Or.inl (hq.mono le_rfl (subset_iUnion _ n))⟩
    · refine ⟨p, le_rfl, Or.inr (forces_compl_iUnion fun n ↦ forces_of_dense ?_)⟩
      intro q hpq
      obtain ⟨r, hqr, hr | hr⟩ := h n q
      · exact (hpos ⟨n, r, hpq.trans hqr, hr⟩).elim
      · exact ⟨r, hqr, hr⟩

/-- The ideal has Borel witnesses and tests every initial condition. -/
def small (S : System P) : Set (Set X) :=
  {A | ∃ B, IsBorelSet B ∧ A ⊆ B ∧ ∀ p, S.Forces p Bᶜ}

/-- Each condition is positive. -/
theorem body_positive (S : System P) (p : P) : S.body p ∉ S.small := by
  rintro ⟨B, -, hb, hf⟩
  obtain ⟨x, hx, hx'⟩ := ((forces_of_subset hb).inter (hf p)).nonempty
  exact hx' hx

/-- The empty set is small. -/
theorem empty_small (S : System P) : ∅ ∈ S.small :=
  ⟨∅, fun _ h _ _ ↦ h _ isOpen_empty, subset_rfl,
    fun _ ↦ forces_of_subset fun _ _ h ↦ h⟩

/-- The Cantor group is positive. -/
theorem univ_positive [Nonempty P] (S : System P) : univ ∉ S.small := by
  obtain ⟨p⟩ := ‹Nonempty P›
  rintro ⟨B, hb, hs, hf⟩
  exact S.body_positive p ⟨B, hb, (subset_univ _).trans hs, hf⟩

/-- Smallness is hereditary. -/
theorem small_mono (S : System P) (A B : Set X) (hab : A ⊆ B) (h : B ∈ S.small) :
    A ∈ S.small := by
  obtain ⟨C, hc, hbc, hf⟩ := h
  exact ⟨C, hc, hab.trans hbc, hf⟩

/-- A closed set is Borel in the inductive presentation of the problem. -/
theorem borel_closed (h : IsClosed A) : IsBorelSet A := by
  intro D ho hc _
  simpa only [compl_compl] using hc _ (ho _ h.isOpen_compl)

/-- Every singleton is small. -/
theorem singleton_small (S : System P) (x : X) : {x} ∈ S.small := by
  refine ⟨{x}, borel_closed isClosed_singleton, subset_rfl, fun _ ↦ forces_of_dense ?_⟩
  intro q _
  obtain ⟨r, hqr, hr⟩ := S.escape q x
  refine ⟨r, hqr, forces_of_subset ?_⟩
  rintro y hy (rfl : y = x)
  exact hr hy

/-- Countable unions are small. -/
theorem small_iUnion (S : System P) (b : ℕ → Set X) (h : ∀ n, b n ∈ S.small) :
    (⋃ n, b n) ∈ S.small := by
  choose B hb hsub hf using h
  exact ⟨⋃ n, B n, fun D ho hc hu ↦ hu B fun n ↦ hb n D ho hc hu,
    iUnion_mono hsub, fun p ↦ forces_compl_iUnion fun n ↦ hf n p⟩

/-- The Borel basis is built into the definition. -/
theorem small_hull (S : System P) (A : Set X) (h : A ∈ S.small) :
    ∃ B ∈ S.small, IsBorelSet B ∧ A ⊆ B := by
  obtain ⟨B, hb, hs, hf⟩ := h
  exact ⟨B, ⟨B, hb, subset_rfl, hf⟩, hb, hs⟩

/-- Each positive Borel set is forced by a condition. -/
theorem force_positive (hb : IsBorelSet A) (hp : A ∉ S.small) : ∃ p, S.Forces p A := by
  by_contra h
  refine hp ⟨A, hb, subset_rfl, fun _ ↦ forces_of_dense ?_⟩
  intro q _
  obtain ⟨r, hqr, hr | hr⟩ := S.decides hb q
  · exact (h ⟨r, hr⟩).elim
  · exact ⟨r, hqr, hr⟩

/-- The quotient on Borel sets satisfies the countable chain condition. -/
theorem quotient_ccc (S : System P) (F : Set (Set X))
    (h : ∀ A ∈ F, IsBorelSet A ∧ A ∉ S.small)
    (hk : ∀ A ∈ F, ∀ B ∈ F, A ≠ B → A ∩ B ∈ S.small) : F.Countable := by
  choose f hf using fun A : F ↦ force_positive (h _ A.property).1 (h _ A.property).2
  refine Set.countable_iff_exists_injective.2 ⟨fun i ↦ S.color (f i), ?_⟩
  intro i j he
  by_contra hn
  obtain ⟨r, hi, hj⟩ := S.link (f i) (f j) he
  obtain ⟨B, -, hb, hfB⟩ := hk _ i.property _ j.property (mt Subtype.ext hn)
  have hr := (((hf i).mono hi subset_rfl).inter ((hf j).mono hj subset_rfl)).mono le_rfl hb
  obtain ⟨x, hx, hx'⟩ := (hr.inter (hfB r)).nonempty
  exact hx' hx

/-- A symmetry of the conditions induces a symmetry of the ideal. It suffices to
lift refinements, so conditions may admit multiple descriptions. -/
theorem small_preimage (S : System P) {g : X → X} (hg : Continuous g)
    (u : P → P) (hu : Monotone u)
    (lift : ∀ p q, u p ≤ q → ∃ r, p ≤ r ∧ q ≤ u r)
    (map : ∀ p, MapsTo g (S.body p) (S.body (u p)))
    (h : A ∈ S.small) : g ⁻¹' A ∈ S.small := by
  obtain ⟨B, hb, hs, hf⟩ := h
  have hb' : IsBorelSet (g ⁻¹' B) := by
    intro D ho hc hi
    apply hb {T | g ⁻¹' T ∈ D}
    · exact fun T hT ↦ ho _ (hT.preimage hg)
    · exact fun T hT ↦ hc _ hT
    · intro b h
      change g ⁻¹' (⋃ n, b n) ∈ D
      rw [preimage_iUnion]
      exact hi _ h
  refine ⟨_, hb', preimage_mono hs, ?_⟩
  intro p
  obtain ⟨D, hd, hD⟩ := hf (u p)
  -- The direct image need only be cofinal in the given requirement.
  let pull (d : Order.Cofinal P) : Order.Cofinal P :=
    ⟨{r | ∃ q ∈ d, q ≤ u r}, by
      intro a
      obtain ⟨q, hq, ha⟩ := d.isCofinal (u a)
      obtain ⟨r, har, hqr⟩ := lift a q ha
      exact ⟨r, ⟨q, hq, hqr⟩, har⟩⟩
  refine ⟨pull '' D, hd.image _, ?_⟩
  rintro f hm ⟨i, hi⟩ hmeet x hx
  exact hD (u ∘ f) (hu.comp hm) ⟨i, hu hi⟩ (by
    intro d h
    obtain ⟨r, ⟨q, hq, hqr⟩, n, hn⟩ := hmeet _ (mem_image_of_mem pull h)
    exact ⟨q, hq, n, hqr.trans (hu hn)⟩) (g x) fun n ↦ map (f n) (hx n)

end System

end TopologyByExample.OpenProblems.Solutions.TbeOp0284

end
end _Consolidated_003

-- Source: TbeOp0521.lean
section _Consolidated_004

/-!
# TBE-OP-0521

The construction and proof are in `TopologyByExample.Theorems.CompactTightPiWeight`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0521

/-- `TBE-OP-0521` holds: the Arhangel'skiĭ–Šapirovskiĭ bound for Hausdorff spaces. -/
theorem proved : EncyclopediaAndHandbook.ArhangelskiiLindelofTightnessPseudocharBound :=
  fun X _ _ ↦ card_le_two_pow X

end TopologyByExample.OpenProblems.Solutions.TbeOp0521

end
end _Consolidated_004

-- Source: TbeOp0568/Levels.lean
section _Consolidated_005

/-!
# Cylinder weights and variation on Cantor space

We define the variation distance of two codes by finite levels, following the
cylinder estimates for the measure equivalence problems.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-- Recursion for sums over the full binary tree. -/
theorem level_succ (k : ℕ) (f : List Bool → ℝ) :
    (∑ s : Fin (k + 1) → Bool, f (List.ofFn s)) =
      ∑ s : Fin k → Bool, (f (List.ofFn s ++ [false]) + f (List.ofFn s ++ [true])) := by
  let e := Fin.snocEquiv (fun _ : Fin (k + 1) => Bool)
  rw [← e.sum_comp (fun s => f (List.ofFn s)), Fintype.sum_prod_type_right]
  apply Finset.sum_congr rfl
  intro s _
  rw [Fintype.sum_bool, add_comm]
  simp only [e, Fin.snocEquiv_apply, List.ofFn_succ', Fin.snoc_castSucc, Fin.snoc_last,
    List.concat_eq_append]

/-- At each level the cylinder weights sum to one. -/
theorem level_sum (k : ℕ) (μ : CantorProbMeasure) :
    (∑ s : Fin k → Bool, μ.val (List.ofFn s)) = 1 := by
  induction k with
  | zero => simpa only [Finset.univ_unique, List.ofFn_zero, Finset.sum_const,
      Finset.card_singleton, one_smul] using μ.property.2.1
  | succ k ih =>
    rw [level_succ k μ.val]
    simpa only [← μ.property.2.2] using ih

/-- Variation of the difference on a finite level. -/
def tvk (k : ℕ) (μ ν : CantorProbMeasure) : ℝ :=
  ∑ s : Fin k → Bool, |μ.val (List.ofFn s) - ν.val (List.ofFn s)|

/-- Variation distance on probability codes. -/
def tv (μ ν : CantorProbMeasure) : ℝ :=
  ⨆ k, tvk k μ ν

/-- Each finite-level variation is bounded by the sum of the masses. -/
theorem tvk_le_two (k : ℕ) (μ ν : CantorProbMeasure) : tvk k μ ν ≤ 2 := by
  calc
    _ ≤ ∑ s : Fin k → Bool, (μ.val (List.ofFn s) + ν.val (List.ofFn s)) := by
      refine Finset.sum_le_sum fun s _ => ?_
      exact (abs_sub _ _).trans_eq (by rw [abs_of_nonneg (μ.property.1 _),
        abs_of_nonneg (ν.property.1 _)])
    _ = 2 := by rw [Finset.sum_add_distrib, level_sum, level_sum, one_add_one_eq_two]

/-- The variation between probability codes is bounded by two. -/
theorem tv_le_two (μ ν : CantorProbMeasure) : tv μ ν ≤ 2 :=
  ciSup_le fun k => tvk_le_two k μ ν

private theorem tvk_bdd (μ ν : CantorProbMeasure) :
    BddAbove (range fun k => tvk k μ ν) :=
  ⟨2, forall_mem_range.mpr fun k => tvk_le_two k μ ν⟩

/-- Finite levels give lower bounds on the total variation. -/
theorem tvk_le (k : ℕ) (μ ν : CantorProbMeasure) : tvk k μ ν ≤ tv μ ν :=
  le_ciSup (tvk_bdd μ ν) k

/-- Variation can only increase when the cylinder partition is refined. -/
theorem tvk_mono (μ ν : CantorProbMeasure) : Monotone (fun k => tvk k μ ν) := by
  refine monotone_nat_of_le_succ fun k => ?_
  unfold tvk
  rw [level_succ k (fun s => |μ.val s - ν.val s|)]
  apply Finset.sum_le_sum
  intro s _
  rw [μ.property.2.2 (List.ofFn s), ν.property.2.2 (List.ofFn s), add_sub_add_comm]
  exact abs_add_le _ _

/-- The finite cylinder variations converge to total variation. -/
theorem tv_tendsto (μ ν : CantorProbMeasure) :
    Tendsto (fun k => tvk k μ ν) atTop (𝓝 (tv μ ν)) :=
  tendsto_atTop_ciSup (tvk_mono μ ν) (tvk_bdd μ ν)

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_005

-- Source: TbeOp0764.lean
section _Consolidated_006

/-!
# Stone's bounded-class question on second-countable domains

For a Borel map from a second-countable space to a metrizable space we bound the
additive ranks of all open preimages. This implies TBE-OP-0764 for every subspace
of the real line, without using coanalyticity.

The proof specializes the rectangle argument of D. H. Fremlin, R. W. Hansell and
H. J. K. Junnila, *Borel functions of bounded class*, Trans. Amer. Math. Soc. 277
(1983), 835–849, §§8–14. For separable metric domains the result also follows
from their Theorem 16(v) and Corollary 17. See S. M. Srivastava, *A Course on
Borel Sets*, §4.3, p. 144, after Corollary 4.3.9, for the question. The rectangle
argument for the square of ω₁ is due to B. V. Rao (Srivastava, Theorem 3.1.24).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set TopologicalSpace Function
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.StoneBoundedClass

variable {X Y I J K : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-! ## A rank calculus for families -/

/-- Derivations of countable additive rank, indexed by the small type of countable ordinals. -/
private inductive Level (X : Type) [TopologicalSpace X] : OmegaOne → Set X → Prop
  | basic {U : Set X} (h : IsOpen U) : Level X ⊥ U
  | join (a : OmegaOne) (b : ℕ → OmegaOne) (S : ℕ → Set X) (hb : ∀ n, b n < a)
      (hs : ∀ n, Level X (b n) (S n)ᶜ) : Level X a (⋃ n, S n)

private theorem Level.additive {a : OmegaOne} {S : Set X} (h : Level X a S) :
    IsBorelAdditiveOfRank X a.toOrd S := by
  intro H h₀ hstep
  induction h with
  | @basic U h =>
    have hz : (⊥ : OmegaOne).toOrd = 0 :=
      OmegaOne.toOrd_mk ⟨0, Ordinal.omega_pos 1⟩
    rw [hz]
    exact h₀ U h
  | join a b S hb _ ih =>
    exact hstep a.toOrd S fun n ↦ ⟨(b n).toOrd, OmegaOne.toOrd_strictMono (hb n), ih n⟩

private theorem Level.of_compl {a b : OmegaOne} {S : Set X} (h : Level X b Sᶜ) (hb : b < a) :
    Level X a S := by
  simpa only [iUnion_const] using Level.join a (fun _ ↦ b) (fun _ ↦ S) (fun _ ↦ hb) (fun _ ↦ h)

private theorem Level.compl {a : OmegaOne} {S : Set X} (h : Level X a S) :
    Level X (Order.succ a) Sᶜ :=
  Level.of_compl (by simpa only [compl_compl] using h) (Order.lt_succ a)

private theorem level_empty (a : OmegaOne) : Level X a ∅ := by
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · exact .basic isOpen_empty
  · exact Level.of_compl (.basic (by simp only [compl_empty, isOpen_univ])) ha

private theorem level_univ (a : OmegaOne) : Level X a univ := by
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · exact .basic isOpen_univ
  · exact Level.of_compl (.basic (by simp only [compl_univ, isOpen_empty])) ha

/-- A single countable rank works for every member of the indexed family. -/
private def Ranked (F : I → Set X) : Prop :=
  ∃ a : OmegaOne, ∀ i, Level X a (F i)

private theorem Ranked.compl {F : I → Set X} (h : Ranked F) : Ranked (fun i ↦ (F i)ᶜ) := by
  obtain ⟨a, ha⟩ := h
  exact ⟨Order.succ a, fun i ↦ (ha i).compl⟩

private theorem ranked_seq (F : ℕ → I → Set X) (h : ∀ n, Ranked (F n)) :
    Ranked (fun i ↦ ⋃ n, F n i) := by
  choose b hb using fun n ↦ (h n).compl
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  exact ⟨Order.succ a, fun i ↦ Level.join _ b (fun n ↦ F n i)
    (fun n ↦ lt_of_le_of_lt (ha (mem_range_self n)) (Order.lt_succ _)) (fun n ↦ hb n i)⟩

private theorem ranked_iUnion [Countable K] (F : K → I → Set X) (h : ∀ k, Ranked (F k)) :
    Ranked (fun i ↦ ⋃ k, F k i) := by
  cases isEmpty_or_nonempty K with
  | inl hempty =>
    exact ⟨⊥, fun i ↦ by simpa only [iUnion_of_empty] using (level_empty (X := X) ⊥)⟩
  | inr hne =>
    obtain ⟨g, hg⟩ := exists_surjective_nat K
    have eq : (fun i ↦ ⋃ k, F k i) = (fun i ↦ ⋃ n, F (g n) i) :=
      funext fun i ↦ (iUnion_congr_of_surjective g hg (fun _ ↦ rfl)).symm
    rw [eq]
    exact ranked_seq _ fun n ↦ h (g n)

private theorem Ranked.union {F G : I → Set X} (hf : Ranked F) (hg : Ranked G) :
    Ranked (fun i ↦ F i ∪ G i) := by
  let S : Bool → I → Set X := fun b ↦ if b then G else F
  have hs : ∀ b, Ranked (S b) := by
    rintro (_ | _)
    · exact hf
    · exact hg
  have eq : (fun i ↦ F i ∪ G i) = (fun i ↦ ⋃ b, S b i) := by
    ext i x
    simp only [mem_union, mem_iUnion, Bool.exists_bool, Bool.false_eq_true, ↓reduceIte, S]
  exact eq.symm ▸ ranked_iUnion S hs

private theorem Ranked.inter {F G : I → Set X} (hf : Ranked F) (hg : Ranked G) :
    Ranked (fun i ↦ F i ∩ G i) := by
  simpa only [compl_union, compl_compl] using (hf.compl.union hg.compl).compl

private theorem level_of_borel {S : Set X} (h : IsBorelSet S) :
    ∃ a, Level X a S := by
  refine h {A | ∃ a, Level X a A} (fun _ ho ↦ ⟨⊥, .basic ho⟩) ?_ ?_
  · rintro A ⟨a, ha⟩
    exact ⟨_, ha.compl⟩
  · intro f hf
    obtain ⟨a, ha⟩ := ranked_seq (fun n (_ : Unit) ↦ f n) fun n ↦ by
      obtain ⟨b, hb⟩ := hf n
      exact ⟨b, fun _ ↦ hb⟩
    exact ⟨a, ha ()⟩

/-- To bound all the ranks it suffices to bound each family indexed by `ω₁`. -/
private theorem ranked_of_sequences (F : I → Set X)
    (h : ∀ g : OmegaOne → I, Ranked (fun a ↦ F (g a))) : Ranked F := by
  unfold Ranked
  by_contra! hn
  choose g hg using hn
  obtain ⟨a, ha⟩ := h g
  exact hg a (ha a)

/-! ## The σ-algebra generated by arbitrary rectangles -/

/-- Build a relation from rectangles by complements and countable unions. -/
private inductive Rect {I J : Type} : (I → J → Prop) → Prop
  | box (p : I → Prop) (q : J → Prop) : Rect (fun i j ↦ p i ∧ q j)
  | neg {r : I → J → Prop} (h : Rect r) : Rect (fun i j ↦ ¬ r i j)
  | sup {K : Type} [Countable K] (r : K → I → J → Prop) (h : ∀ k, Rect (r k)) :
      Rect (fun i j ↦ ∃ k, r k i j)

namespace Rect

variable {r s : I → J → Prop}

private theorem congr (h : Rect r) (he : ∀ i j, s i j ↔ r i j) : Rect s :=
  (show r = s from funext fun i ↦ funext fun j ↦ propext (he i j).symm) ▸ h

private theorem disj (hr : Rect r) (hs : Rect s) : Rect (fun i j ↦ r i j ∨ s i j) := by
  let t : Bool → I → J → Prop := fun b ↦ if b then s else r
  refine (Rect.sup t ?_).congr fun i j ↦ by simp only [Bool.exists_bool, Bool.false_eq_true,
      ↓reduceIte, t]
  rintro (_ | _)
  · exact hr
  · exact hs

private theorem conj (hr : Rect r) (hs : Rect s) : Rect (fun i j ↦ r i j ∧ s i j) :=
  (hr.neg.disj hs.neg).neg.congr fun _ _ ↦ by simp only [not_or, not_not]

private theorem all [Countable K] (t : K → I → J → Prop) (h : ∀ k, Rect (t k)) :
    Rect (fun i j ↦ ∀ k, t k i j) :=
  (Rect.sup (fun k i j ↦ ¬ t k i j) fun k ↦ (h k).neg).neg.congr fun _ _ ↦ by simp only [
      not_exists, not_not]

private theorem swap (hr : Rect r) : Rect (fun j i ↦ r i j) := by
  induction hr with
  | box p q => exact (Rect.box q p).congr fun _ _ ↦ and_comm
  | neg _ ih => exact ih.neg
  | sup t _ ih => exact Rect.sup (fun k j i ↦ t k i j) ih

private theorem countable_right [Countable J] (r : I → J → Prop) : Rect r :=
  (Rect.sup (fun k i j ↦ r i k ∧ j = k) fun k ↦ Rect.box _ _).congr fun _ _ ↦ by simp only [
      ↓existsAndEq, and_true]

/-- Equality of ordinal codes is a countable intersection of tests on individual bits. -/
private theorem eq_code (f : I → OmegaOne) (g : J → OmegaOne) :
    Rect (fun i j ↦ f i = g j) := by
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ Set ℕ) := by
    rw [← Cardinal.le_def, Cardinal.mk_set_nat]
    change Cardinal.mk (Ordinal.omega 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph_one_le_continuum
  have h (n : ℕ) : Rect (fun i j ↦ (n ∈ e (f i) ↔ n ∈ e (g j))) := by
    have h₁ := Rect.box (fun i ↦ n ∈ e (f i)) (fun j ↦ n ∈ e (g j))
    have h₂ := Rect.box (fun i ↦ n ∉ e (f i)) (fun j ↦ n ∉ e (g j))
    exact (h₁.disj h₂).congr fun i j ↦ by tauto
  refine (Rect.all _ h).congr fun i j ↦ ?_
  exact ⟨fun he _ ↦ by rw [he], fun he ↦ e.injective (Set.ext he)⟩

private theorem of_countable_rows (r : I → OmegaOne → Prop)
    (h : ∀ i, {j | r i j}.Countable) : Rect r := by
  have hen (i : I) : ∃ f : ℕ → OmegaOne, ∀ j, r i j ↔ (∃ k, r i k) ∧ ∃ n, f n = j := by
    by_cases hex : ∃ j, r i j
    · obtain ⟨f, hf⟩ := (h i).exists_eq_range hex
      refine ⟨f, fun j ↦ ?_⟩
      simpa only [hex, true_and, mem_ofPred_eq, mem_range] using Set.ext_iff.mp hf j
    · exact ⟨fun _ ↦ ⊥, fun j ↦ ⟨fun hj ↦ (hex ⟨j, hj⟩).elim, fun hj ↦ (hex hj.1).elim⟩⟩
  choose f hf using hen
  have hd := Rect.box (fun i ↦ ∃ k, r i k) (fun _ : OmegaOne ↦ True)
  have hg := Rect.sup (fun n i j ↦ f i n = j) fun n ↦ eq_code (fun i ↦ f i n) id
  exact (hd.conj hg).congr fun i j ↦ by simpa only [and_true] using hf i j

/-- Cut at the diagonal so that each part has countable sections in one direction. -/
private theorem square (r : OmegaOne → OmegaOne → Prop) : Rect r := by
  have h₁ := of_countable_rows (fun i j ↦ r i j ∧ j ≤ i) fun i ↦
    (OmegaOne.countable_Iic i).mono fun _ h ↦ h.2
  have h₂ := of_countable_rows (fun j i ↦ r i j ∧ i ≤ j) fun j ↦
    (OmegaOne.countable_Iic j).mono fun _ h ↦ h.2
  refine (h₁.disj h₂.swap).congr fun i j ↦ ?_
  rw [← and_or_left]
  exact ⟨fun h ↦ ⟨h, le_total j i⟩, And.left⟩

end Rect

/-! ## Columns of bounded rank -/

private theorem Level.open_of_bot {U : Set X} (h : Level X ⊥ U) : IsOpen U := by
  cases h with
  | basic ho => exact ho
  | join a b S hb _ => exact (not_lt_bot (hb 0)).elim

private theorem Level.decompose {U : Set X} {a : OmegaOne} (h : Level X a U) (ha : a ≠ ⊥) :
    ∃ (b : ℕ → Iio a) (F : ℕ → Set X), U = ⋃ n, F n ∧ ∀ n, Level X (b n) (F n)ᶜ := by
  cases h with
  | basic _ => exact (ha rfl).elim
  | join a b S hb hs => exact ⟨fun n ↦ ⟨b n, hb n⟩, S, rfl, hs⟩

/-- On a second-countable space, a family of sets of a fixed rank gives a relation in
the rectangle σ-algebra. At a positive rank we group the terms by their lower ranks,
padding unused columns by the empty set after complementation. -/
private theorem Rect.columns [SecondCountableTopology X] (x : I → X)
    (F : J → Set X) (h : Ranked F) : Rect (fun i j ↦ x i ∈ F j) := by
  classical
  obtain ⟨a, ha⟩ := h
  induction a using WellFoundedLT.induction generalizing F with
  | ind a ih =>
    by_cases h₀ : a = ⊥
    · subst a
      let := (countable_countableBasis X).to_subtype
      have hr := Rect.sup (fun (B : countableBasis X) i j ↦ x i ∈ B.val ∧ B.val ⊆ F j)
        fun B ↦ Rect.box _ _
      refine hr.congr fun i j ↦ ⟨fun hij ↦ ?_, ?_⟩
      · obtain ⟨B, hB, hx, hs⟩ :=
          (isBasis_countableBasis X).exists_subset_of_mem_open hij (ha j).open_of_bot
        exact ⟨⟨B, hB⟩, hx, hs⟩
      · rintro ⟨B, hx, hs⟩
        exact hs hx
    · choose b S hS hs using fun j ↦ (ha j).decompose h₀
      let G : ℕ → Iio a → J → Set X :=
        fun n c j ↦ if b j n = c then (S j n)ᶜ else univ
      have hG (n : ℕ) (c : Iio a) (j : J) : Level X c (G n c j) := by
        dsimp only [G]
        split
        next he => rw [← he]; exact hs j n
        next => exact level_univ _
      let := (OmegaOne.countable_Iio a).to_subtype
      have hr := Rect.sup (fun n i j ↦ ∃ c : Iio a, x i ∉ G n c j) fun n ↦
        Rect.sup _ fun c ↦ (ih c c.property (G n c) (hG n c)).neg
      refine hr.congr fun i j ↦ ?_
      rw [hS j, mem_iUnion]
      constructor
      · rintro ⟨n, hn⟩
        exact ⟨n, b j n, by simpa [G]⟩
      · rintro ⟨n, c, hc⟩
        refine ⟨n, ?_⟩
        by_cases he : b j n = c
        · simpa [G, he] using hc
        · simp [G, he] at hc

/-! ## Disjoint families with Borel subunions -/

/-- The union of the members of `E` selected by `p`. -/
private def subunion (E : J → Set X) (p : J → Prop) : Set X :=
  {x | ∃ j, p j ∧ x ∈ E j}

/-- A rectangle-generated relation selects subunions of uniformly bounded rank.
Disjointness lets us interpret negation as complementation within the total union. -/
private theorem Rect.ranked {r : I → J → Prop} (h : Rect r) (E : J → Set X)
    (hd : ∀ i j x, x ∈ E i → x ∈ E j → i = j)
    (hb : ∀ p, IsBorelSet (subunion E p)) : Ranked (fun i ↦ subunion E (r i)) := by
  induction h with
  | box p q =>
    obtain ⟨a, ha⟩ := level_of_borel (hb q)
    refine ⟨a, fun i ↦ ?_⟩
    by_cases hi : p i
    · simpa only [hi, true_and] using ha
    · have he : subunion E (fun j ↦ p i ∧ q j) = ∅ := by
        ext x
        simp only [subunion, hi, false_and, exists_false, ofPred_false, mem_empty_iff_false]
      change Level X a (subunion E fun j ↦ p i ∧ q j)
      rw [he]
      exact level_empty _
  | @neg r _ ih =>
    obtain ⟨a, ha⟩ := level_of_borel (hb fun _ ↦ True)
    have ht : Ranked (fun _ : I ↦ subunion E (fun _ ↦ True)) := ⟨a, fun _ ↦ ha⟩
    have he : (fun i ↦ subunion E fun j ↦ ¬ r i j) =
        (fun i ↦ subunion E (fun _ ↦ True) ∩ (subunion E (r i))ᶜ) := by
      ext i x
      constructor
      · rintro ⟨j, hj, hx⟩
        refine ⟨⟨j, trivial, hx⟩, ?_⟩
        rintro ⟨k, hk, hy⟩
        exact hj (hd k j x hy hx ▸ hk)
      · rintro ⟨⟨j, -, hx⟩, hn⟩
        exact ⟨j, fun hj ↦ hn ⟨j, hj, hx⟩, hx⟩
    rw [he]
    exact ht.inter ih.compl
  | sup t _ ih =>
    have he : (fun i ↦ subunion E fun j ↦ ∃ k, t k i j) =
        (fun i ↦ ⋃ k, subunion E (t k i)) := by
      ext i x
      rw [mem_iUnion]
      constructor
      · rintro ⟨j, ⟨k, hk⟩, hx⟩
        exact ⟨k, j, hk, hx⟩
      · rintro ⟨k, j, hk, hx⟩
        exact ⟨j, ⟨k, hk⟩, hx⟩
    rw [he]
    exact ranked_iUnion _ ih

/-- If there are uncountably many nonempty members, choose `ω₁` distinct ones. Every
subset of the selected points is the trace of a subunion of this smaller family.
The square result bounds these subunions, so the columns lemma applies to arbitrary
relations between `ω₁` and the full index set. -/
private theorem rect_of_disjoint [SecondCountableTopology X] (E : J → Set X)
    (hd : ∀ i j x, x ∈ E i → x ∈ E j → i = j)
    (hn : ∀ j, (E j).Nonempty)
    (hb : ∀ p, IsBorelSet (subunion E p)) (r : OmegaOne → J → Prop) : Rect r := by
  by_cases hc : Countable J
  · exact Rect.countable_right r
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ J) := by
    rw [← Cardinal.le_def]
    change Cardinal.mk (Ordinal.omega 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.aleph_one_le_iff,
      Cardinal.aleph0_lt_mk_iff]
    exact ⟨hc⟩
  let D := fun a ↦ E (e a)
  have hd' (a b : OmegaOne) (x : X) (ha : x ∈ D a) (hb' : x ∈ D b) : a = b :=
    e.injective (hd _ _ x ha hb')
  have hb' (p : OmegaOne → Prop) : IsBorelSet (subunion D p) := by
    have he : subunion D p = subunion E (fun j ↦ ∃ a, p a ∧ e a = j) := by
      ext x
      constructor
      · rintro ⟨a, ha, hx⟩
        exact ⟨e a, ⟨a, ha, rfl⟩, hx⟩
      · rintro ⟨j, ⟨a, ha, rfl⟩, hx⟩
        exact ⟨a, ha, hx⟩
    rw [he]
    exact hb _
  obtain ⟨a, ha⟩ : Ranked (subunion D) :=
    ranked_of_sequences _ fun g ↦ (Rect.square g).ranked D hd' hb'
  choose x hx using fun i ↦ hn (e i)
  have hr := Rect.columns x (fun j ↦ subunion D fun i ↦ r i j) ⟨a, fun _ ↦ ha _⟩
  refine hr.congr fun i j ↦ ⟨fun hij ↦ ⟨i, hij, hx i⟩, ?_⟩
  rintro ⟨k, hk, hmem⟩
  exact hd' k i (x i) hmem (hx i) ▸ hk

private theorem ranked_subunions [SecondCountableTopology X] (E : J → Set X)
    (hd : ∀ i j x, x ∈ E i → x ∈ E j → i = j)
    (hn : ∀ j, (E j).Nonempty)
    (hb : ∀ p, IsBorelSet (subunion E p)) : Ranked (subunion E) :=
  ranked_of_sequences _ fun r ↦ (rect_of_disjoint E hd hn hb r).ranked E hd hb

/-! ## Open preimages -/

/-- Take the nonempty preimages within each layer of a σ-discrete basis. The selected
sets in one layer are disjoint and every subunion is the preimage of an open set. -/
public theorem hasBoundedBorelClass [SecondCountableTopology X] [MetrizableSpace Y]
    {f : X → Y} (hf : IsBorelMap f) : HasBoundedBorelClass f := by
  let := sigmaDiscreteBase_of_metrizableSpace (X := Y)
  obtain ⟨B, hB, hd⟩ := SigmaDiscreteBase.exists_basis (X := Y)
  let J := fun n ↦ {U : B n // (f ⁻¹' U.val).Nonempty}
  let E := fun n (U : J n) ↦ f ⁻¹' U.val.val
  let S := fun n (V : {V : Set Y // IsOpen V}) ↦
    subunion (E n) fun U ↦ U.val.val ⊆ V.val
  have hs (n : ℕ) : Ranked (S n) := by
    have he (U W : J n) (x : X) (hu : x ∈ E n U) (hw : x ∈ E n W) : U = W := by
      apply Subtype.ext
      by_contra hne
      exact disjoint_left.mp ((hd n).pairwiseDisjoint hne) hu hw
    have hb (p : J n → Prop) : IsBorelSet (subunion (E n) p) := by
      have eq : subunion (E n) p = f ⁻¹' ⋃ U : J n, ⋃ _ : p U, U.val.val := by
        ext x
        simp only [subunion, mem_preimage, mem_ofPred_eq, preimage_iUnion, mem_iUnion, exists_prop,
            E]
      rw [eq]
      exact hf _ (isOpen_iUnion fun U ↦ isOpen_iUnion fun _ ↦
        hB.isOpen (mem_iUnion.mpr ⟨n, U.val.property⟩))
    obtain ⟨a, ha⟩ := ranked_subunions (E n) he (fun U ↦ U.property) hb
    exact ⟨a, fun V ↦ ha (fun U ↦ U.val.val ⊆ V.val)⟩
  obtain ⟨a, ha⟩ := ranked_seq S hs
  refine ⟨a.toOrd, a.toOrd_lt_omega_one, fun V hv ↦ ?_⟩
  have eq : f ⁻¹' V = ⋃ n, S n ⟨V, hv⟩ := by
    ext x
    rw [mem_iUnion]
    constructor
    · intro hx
      obtain ⟨U, hu, hxu, hsub⟩ := hB.exists_subset_of_mem_open (a := f x) hx hv
      obtain ⟨n, hn⟩ := mem_iUnion.mp hu
      exact ⟨n, ⟨⟨U, hn⟩, x, hxu⟩, hsub, hxu⟩
    · rintro ⟨n, U, hsub, hxu⟩
      exact hsub hxu
  rw [eq]
  exact (ha ⟨V, hv⟩).additive

/-- TBE-OP-0764. The subspace topology of any subset of the real line has a countable base. -/
public theorem stoneBorelMapCoanalyticRealToMetrizableBoundedClass :
    StoneBorelMapCoanalyticRealToMetrizableBoundedClass := by
  intro X _ Y _ _ f hf
  exact hasBoundedBorelClass hf

end TopologyByExample.OpenProblems.StoneBoundedClass

end _Consolidated_006

-- Source: TbeOp3454/BallFamilies.lean
section _Consolidated_007

/-!
# Hereditarily closure-preserving ball families force separability

Let `X` be a connected metric space with at least two points, and suppose that for every
`ε > 0` the unindexed family of open `ε`-balls of `X` is hereditarily closure-preserving. We prove
that `X` is separable. The argument has four steps.

* Point-finiteness: every point lies in only finitely many distinct `ε`-balls. Otherwise choose
  infinitely many distinct `ε`-balls containing `x` and, in the `k`-th of them, a point `x_k ≠ x`
  with `dist x x_k < 1 / (k + 1)`; the singletons `{x_k}` then violate closure-preservation.
* Star-finiteness: every `ε`-ball meets only finitely many `ε`-balls, by the symmetry of the
  metric and point-finiteness (a variant of Lemma 1.1 of Z. Balogh and G. Gruenhage, Topology
  Appl. 124 (2002), 445–450).
* Countability: by connectedness every `ε`-ball is reached from a fixed one by a finite chain of
  meeting `ε`-balls, so there are only countably many `ε`-balls.
* Separability: the centres of the `1 / (k + 1)`-balls, over all `k`, are dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3454

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

variable {X : Type*} [MetricSpace X]

/-- The unindexed family of open `ε`-balls of a metric space, as a type of sets. -/
abbrev Balls (X : Type*) [MetricSpace X] (ε : ℝ) : Type _ :=
  {U : Set X | ∃ x : X, U = ball x ε}

/-- A chosen centre of a member of `Balls X ε`. -/
noncomputable def Balls.centre {ε : ℝ} (U : Balls X ε) : X :=
  U.property.choose

/-- A member of `Balls X ε` is the `ε`-ball about its chosen centre. -/
theorem Balls.eq_ball {ε : ℝ} (U : Balls X ε) : U.val = ball U.centre ε :=
  U.property.choose_spec

/-- The ball `ball x ε` as a member of `Balls X ε`. -/
def Balls.mk (x : X) (ε : ℝ) : Balls X ε :=
  ⟨ball x ε, x, rfl⟩

/-- In a connected metric space with two points, every point is a limit of other points. -/
theorem exists_ne_dist_lt [ConnectedSpace X] [Nontrivial X] (x : X) {r : ℝ} (hr : 0 < r) :
    ∃ y, y ≠ x ∧ dist x y < r := by
  by_contra! h
  have hopen : IsOpen ({x} : Set X) :=
    isOpen_singleton_iff.2 ⟨r, hr, fun y hy => by_contra fun hne => (h y hne).not_gt
      (by rwa [dist_comm])⟩
  rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h' | h'
  · exact (singleton_nonempty x).ne_empty h'
  · obtain ⟨y, hy⟩ := exists_ne x
    exact hy (by rw [← mem_singleton_iff, h']; exact mem_univ y)

variable [ConnectedSpace X] [Nontrivial X] {ε : ℝ}

/-- Point-finiteness of a hereditarily closure-preserving family of `ε`-balls. -/
theorem finite_setOf_mem
    (h : IsHereditarilyClosurePreserving (fun U : Balls X ε => U.val)) (x : X) :
    {U : Balls X ε | x ∈ U.val}.Finite := by
  by_contra hinf
  let e := (Set.Infinite.natEmbedding _ hinf)
  let B : ℕ → Balls X ε := fun k => (e k).val
  have hBinj : Function.Injective B := fun a b hab =>
    e.injective (Subtype.ext hab)
  have hxB : ∀ k, x ∈ (B k).val := fun k => (e k).property
  have hpt : ∀ k, ∃ y, y ≠ x ∧ y ∈ (B k).val ∧ dist x y < 1 / (k + 1) := by
    intro k
    have hxk := hxB k
    rw [Balls.eq_ball] at hxk ⊢
    have hδ : 0 < min (ε - dist x (B k).centre) (1 / (k + 1)) :=
      lt_min (sub_pos.2 hxk) (by positivity)
    obtain ⟨y, hyx, hy⟩ := exists_ne_dist_lt x hδ
    refine ⟨y, hyx, ?_, hy.trans_le (min_le_right _ _)⟩
    rw [mem_ball]
    calc dist y (B k).centre ≤ dist y x + dist x (B k).centre := dist_triangle _ _ _
      _ < ε := by
        rw [dist_comm]
        linarith [hy.trans_le (min_le_left _ _)]
  choose y hyx hyB hyd using hpt
  let L : Balls X ε → Set X := fun U => {z | ∃ k, B k = U ∧ z = y k}
  have hL : ∀ U, L U ⊆ U.val := by
    rintro U z ⟨k, rfl, rfl⟩
    exact hyB k
  have hcp := h L hL univ
  have hx : x ∈ closure (⋃ U ∈ (univ : Set (Balls X ε)), L U) := by
    rw [Metric.mem_closure_iff]
    intro r hr
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
    exact ⟨y k, mem_biUnion (mem_univ (B k)) ⟨k, rfl, rfl⟩, (hyd k).trans hk⟩
  rw [hcp] at hx
  obtain ⟨U, -, hU⟩ := mem_iUnion₂.1 hx
  have hsub : (L U).Subsingleton := by
    rintro _ ⟨k, hk, rfl⟩ _ ⟨l, hl, rfl⟩
    rw [hBinj (hk.trans hl.symm)]
  rw [hsub.finite.isClosed.closure_eq] at hU
  obtain ⟨k, -, hk⟩ := hU
  exact hyx k hk.symm

/-- Star-finiteness: an `ε`-ball meets only finitely many `ε`-balls. -/
theorem finite_setOf_meets
    (h : IsHereditarilyClosurePreserving (fun U : Balls X ε => U.val)) (U : Balls X ε) :
    {V : Balls X ε | (U.val ∩ V.val).Nonempty}.Finite := by
  refine ((finite_setOf_mem h U.centre).biUnion fun D _ => finite_setOf_mem h D.centre).subset ?_
  rintro V ⟨w, hwU, hwV⟩
  rw [Balls.eq_ball] at hwU hwV
  let D : Balls X ε := Balls.mk w ε
  have hD : ∀ z, z ∈ D.val ↔ dist z D.centre < ε := fun z => by rw [Balls.eq_ball, mem_ball]
  have hcU : U.centre ∈ ball w ε := by
    rw [mem_ball, dist_comm]
    exact hwU
  have hcV : V.centre ∈ ball w ε := by
    rw [mem_ball, dist_comm]
    exact hwV
  refine mem_iUnion₂.2 ⟨D, hcU, ?_⟩
  change D.centre ∈ V.val
  rw [Balls.eq_ball, mem_ball, dist_comm]
  exact (hD _).1 hcV

/-- Countability: a connected metric space has only countably many `ε`-balls when they form a
hereditarily closure-preserving family. -/
theorem countable_balls (hε : 0 < ε)
    (h : IsHereditarilyClosurePreserving (fun U : Balls X ε => U.val)) :
    Countable (Balls X ε) := by
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  have hmem : ∀ V : Balls X ε, V.centre ∈ V.val := fun V => by
    rw [Balls.eq_ball]; exact mem_ball_self hε
  let R : ℕ → Set (Balls X ε) := fun n =>
    Nat.rec {Balls.mk x₀ ε} (fun _ S => ⋃ U ∈ S, {V | (U.val ∩ V.val).Nonempty}) n
  have hR : ∀ n, (R n).Finite := by
    intro n
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact ih.biUnion fun U _ => finite_setOf_meets h U
  let Reach : Set (Balls X ε) := ⋃ n, R n
  have key : ∀ U ∈ Reach, ∀ V : Balls X ε, (U.val ∩ V.val).Nonempty → V ∈ Reach := by
    intro U hU V hUV
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    exact mem_iUnion.2 ⟨n + 1, mem_iUnion₂.2 ⟨U, hn, hUV⟩⟩
  let W : Set X := ⋃ U ∈ Reach, U.val
  have hWo : IsOpen W := isOpen_biUnion fun U _ => by rw [Balls.eq_ball]; exact isOpen_ball
  have hWc : IsClosed W := by
    rw [← isOpen_compl_iff, Metric.isOpen_iff]
    intro x hx
    refine ⟨ε, hε, fun z hz hzW => hx ?_⟩
    obtain ⟨U, hU, hzU⟩ := mem_iUnion₂.1 hzW
    exact mem_iUnion₂.2 ⟨Balls.mk x ε, key U hU _ ⟨z, hzU, hz⟩, mem_ball_self hε⟩
  have hWne : W.Nonempty :=
    ⟨x₀, mem_iUnion₂.2 ⟨Balls.mk x₀ ε, mem_iUnion.2 ⟨0, rfl⟩, mem_ball_self hε⟩⟩
  have hW : W = univ := IsClopen.eq_univ ⟨hWc, hWo⟩ hWne
  have hall : ∀ V : Balls X ε, V ∈ Reach := by
    intro V
    have hc : V.centre ∈ W := hW ▸ mem_univ _
    obtain ⟨U, hU, hcU⟩ := mem_iUnion₂.1 hc
    exact key U hU V ⟨_, hcU, hmem V⟩
  rw [← Set.countable_univ_iff]
  exact (countable_iUnion fun n => (hR n).countable).mono fun V _ => hall V

/-- A connected metric space with at least two points is separable if, for every `ε > 0`, its
unindexed family of open `ε`-balls is hereditarily closure-preserving. -/
theorem separableSpace_of_isHereditarilyClosurePreserving
    (h : ∀ ε : ℝ, 0 < ε → IsHereditarilyClosurePreserving (fun U : Balls X ε => U.val)) :
    SeparableSpace X := by
  have hc : ∀ k : ℕ, Countable (Balls X (1 / (k + 1))) := fun k =>
    countable_balls (by positivity) (h _ (by positivity))
  refine ⟨⟨⋃ k : ℕ, range (fun U : Balls X (1 / (k + 1)) => U.centre),
    countable_iUnion fun k => countable_range _, ?_⟩⟩
  rw [Metric.dense_iff]
  intro x r hr
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
  let U : Balls X (1 / (k + 1)) := Balls.mk x _
  have hx : x ∈ U.val := mem_ball_self (by positivity)
  rw [Balls.eq_ball, mem_ball, dist_comm] at hx
  exact ⟨U.centre, mem_ball.2 (hx.trans hk), mem_iUnion.2 ⟨k, mem_range_self U⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3454

end
end _Consolidated_007

-- Source: TbeOp0022/Transfer.lean
section _Consolidated_008

/-!
# Specializing the topological Vaught conjecture to the infinite symmetric group

The permutations of the natural numbers form a Gδ subspace of Baire space. Injectivity
requires one open condition for each pair of inputs, and surjectivity one for each output.
The resulting Polish topology agrees with the group topology of pointwise convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.TierS.Op0022

/-- Bijections between two countable sets form a Gδ subset of the product of discrete spaces. -/
theorem isGδ_bijective (X Y : Type*) [Countable X] [Countable Y] [TopologicalSpace Y]
    [DiscreteTopology Y] : IsGδ {f : X → Y | Bijective f} := by
  change IsGδ ({f : X → Y | ∀ x y, f x = f y → x = y} ∩ {f | ∀ y, ∃ x, f x = y})
  have hc (x : X) : Continuous (fun f : X → Y => f x) := continuous_apply x
  apply IsGδ.inter
  · rw [ofPred_forall]
    refine IsGδ.iInter fun x => ?_
    rw [ofPred_forall]
    exact IsGδ.iInter_of_isOpen fun y =>
      (isOpen_discrete {p : Y × Y | p.1 = p.2 → x = y}).preimage
        ((hc x).prodMk (hc y))
  · rw [ofPred_forall]
    refine IsGδ.iInter_of_isOpen fun y => ?_
    rw [ofPred_exists]
    exact isOpen_iUnion fun x => (isOpen_discrete {y}).preimage (hc x)

attribute [local instance] sInfinityTop

/-- The initial topology specified in the permutation action problem is a group topology. -/
theorem sInfinity_topologicalGroup : IsTopologicalGroup (Equiv.Perm ℕ) := by
  unfold sInfinityTop
  rw [← Equiv.Perm.pointwiseTopology_eq_induced]
  exact Equiv.Perm.isTopologicalGroup_pointwiseTopology

/-- The pointwise convergence topology on the infinite symmetric group is Polish. -/
theorem sInfinity_polish : PolishSpace (Equiv.Perm ℕ) := by
  let e : Equiv.Perm ℕ → ℕ → ℕ := fun g => g
  have he : IsEmbedding e := IsEmbedding.induced Equiv.coe_fn_injective
  have hr : range e = {f | Bijective f} := by
    ext f
    exact ⟨fun ⟨g, hg⟩ => hg ▸ g.bijective, fun hf => ⟨Equiv.ofBijective f hf, rfl⟩⟩
  have hg : IsGδ (range e) := hr ▸ isGδ_bijective ℕ ℕ
  have := hg.polishSpace
  exact he.toHomeomorph.isClosedEmbedding.polishSpace

/-- The general dichotomy implies the dichotomy for actions of the infinite symmetric group. -/
theorem vaught_sInfinity_of_vaught (h : TopologicalVaughtConjecture) :
    TopologicalVaughtConjectureSInfinity := by
  intro X t act
  exact h (Equiv.Perm ℕ) X act sInfinity_topologicalGroup sInfinity_polish

end TopologyByExample.TierS.Op0022

end
end _Consolidated_008

-- Source: TbeOp0023/Transfer.lean
section _Consolidated_009

/-!
# Polish permutation actions from countable relational languages

The truth sets of an infinitary formula, one for each tuple of parameters, can all be made
clopen in a finer Polish topology on the space of structures. The relabelling action remains
jointly continuous. We prove this by giving the atomic cases and closure operations on
families of predicates, independently of a choice of syntax for infinitary formulas.

For a sentence, restrict this action to the clopen space of models. A Cantor family meeting
each orbit at most once would project to an uncountable compact set of pairwise
nonisomorphic structures in the original topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter
open TopologyByExample.LogicRefinement TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.TierS.Op0023

attribute [local instance] sInfinityTop

variable {R : ℕ → Type 1} {n k : ℕ}

/-- Coordinates are relation symbols together with tuples of the appropriate arity. -/
abbrev Query (R : ℕ → Type 1) := Σ r : (Σ k, R k), (Fin r.1 → ℕ)

/-- The space of relation tables with domain the natural numbers. -/
abbrev Tables (R : ℕ → Type 1) := Query R → Bool

/-- Relabel a structure by a permutation of its domain. -/
def relabel (g : Equiv.Perm ℕ) (c : Tables R) : Tables R :=
  fun q => c ⟨q.1, g.symm ∘ q.2⟩

theorem relabel_one (c : Tables R) : relabel 1 c = c := rfl

theorem relabel_mul (g h : Equiv.Perm ℕ) (c : Tables R) :
    relabel (g * h) c = relabel g (relabel h c) := rfl

private theorem tuple_locally_constant (g : Equiv.Perm ℕ) (a : Fin n → ℕ) :
    ∀ᶠ h : Equiv.Perm ℕ in 𝓝 g, h.symm ∘ a = g.symm ∘ a := by
  have hc : Continuous (fun h : Equiv.Perm ℕ => (h : ℕ → ℕ)) := continuous_induced_dom
  refine Eventually.mono ((eventually_all
    (p := fun i (h : Equiv.Perm ℕ) => h (g.symm (a i)) = a i)).mpr ?_) ?_
  swap
  · intro h hh
    exact funext fun i => h.symm_apply_eq.mpr (hh i).symm
  intro i
  have he := (continuous_apply (g.symm (a i))).comp hc
  exact he.continuousAt.preimage_mem_nhds ((isOpen_discrete {a i}).mem_nhds
    (g.apply_symm_apply (a i)))

theorem joint_relabel : Joint (relabel (R := R)) inferInstance := by
  apply continuous_pi
  rintro ⟨r, a⟩
  apply continuous_iff_continuousAt.mpr
  rintro ⟨g, c⟩
  have he : Continuous (fun p : Equiv.Perm ℕ × Tables R => p.2 ⟨r, g.symm ∘ a⟩) :=
    (continuous_apply _).comp continuous_snd
  apply he.continuousAt.congr_of_eventuallyEq
  filter_upwards [continuous_fst.continuousAt.preimage_mem_nhds
    (tuple_locally_constant g a)] with ⟨h, d⟩ hh
  change h.symm ∘ a = g.symm ∘ a at hh
  change d ⟨r, h.symm ∘ a⟩ = d ⟨r, g.symm ∘ a⟩
  rw [hh]

/-- Relabelling exactly captures isomorphism by a permutation preserving relation values. -/
theorem orbit_iff (c d : Tables R) :
    (∃ g : Equiv.Perm ℕ, relabel g c = d) ↔
      ∃ e : ℕ ≃ ℕ, ∀ k (r : R k) (a : Fin k → ℕ),
        c ⟨⟨k, r⟩, a⟩ = d ⟨⟨k, r⟩, e ∘ a⟩ := by
  constructor
  · rintro ⟨e, rfl⟩
    exact ⟨e, fun k r a => by simp only [relabel, comp_def, Equiv.symm_apply_apply]⟩
  · rintro ⟨e, he⟩
    refine ⟨e, ?_⟩
    funext q
    rcases q with ⟨⟨k, r⟩, a⟩
    simpa only [relabel, comp_def, Equiv.apply_symm_apply] using he k r (e.symm ∘ a)

variable [Countable (Σ k, R k)]

private theorem tables_polish : PolishSpace (Tables R) := by
  constructor

/-- A family of truth sets for finite tuples transforms by inverse substitution and admits
a common finer Polish topology making every truth set clopen and relabelling continuous. -/
structure Admissible (P : (Fin n → ℕ) → Tables R → Prop) : Prop where
  /-- Relabelling is equivalent to moving the parameters. -/
  equivariant : ∀ (g : Equiv.Perm ℕ) a c, P a (relabel g c) ↔ P (g.symm ∘ a) c
  /-- The equivariant Polish refinement. -/
  refinement : ∃ u : TopologicalSpace (Tables R),
    u ≤ Pi.topologicalSpace ∧
    @PolishSpace (Tables R) u ∧ Joint relabel u ∧ ∀ a, @IsClopen _ u {c | P a c}

namespace Admissible

variable {P Q : (Fin n → ℕ) → Tables R → Prop}

theorem falsum : Admissible (fun (_ : Fin n → ℕ) (_ : Tables R) => False) := by
  exact ⟨fun _ _ _ => Iff.rfl, _, le_rfl, tables_polish, joint_relabel,
    fun _ => isClopen_empty⟩

theorem equal (i j : Fin n) :
    Admissible (fun (a : Fin n → ℕ) (_ : Tables R) => a i = a j) := by
  refine ⟨fun g a _ => g.symm.injective.eq_iff.symm, _, le_rfl, tables_polish,
    joint_relabel, fun a => ?_⟩
  by_cases h : a i = a j <;> simp [h, isClopen_univ, isClopen_empty]

theorem rel (r : R k) (args : Fin k → Fin n) :
    Admissible (fun (a : Fin n → ℕ) (c : Tables R) => c ⟨⟨k, r⟩, a ∘ args⟩ = true) := by
  exact ⟨fun _ _ _ => Iff.rfl, _, le_rfl, tables_polish, joint_relabel, fun a =>
    (isClopen_discrete {true}).preimage
      (continuous_apply (A := fun _ : Query R => Bool) ⟨⟨k, r⟩, a ∘ args⟩)⟩

omit [Countable (Σ k, R k)] in
theorem neg (h : Admissible P) : Admissible (fun a c => ¬ P a c) := by
  obtain ⟨u, hu, hp, ha, hc⟩ := h.refinement
  exact ⟨fun g a c => not_congr (h.equivariant g a c), u, hu, hp, ha,
    fun a => (hc a).compl⟩

private theorem common {I : Type} [Countable I]
    {F : I → (Fin n → ℕ) → Tables R → Prop} (h : ∀ i, Admissible (F i)) :
    ∃ u : TopologicalSpace (Tables R), u ≤ Pi.topologicalSpace ∧
      @PolishSpace (Tables R) u ∧ Joint relabel u ∧ ∀ i a, @IsClopen _ u {c | F i a c} := by
  have := tables_polish (R := R)
  choose u hu hp ha hc using fun i => (h i).refinement
  obtain ⟨v, hv, hpol, hact, hle⟩ := combine joint_relabel u hu hp ha
  exact ⟨v, hv, hpol, hact, fun i a =>
    ⟨(hc i a).1.mono (hle i), (hc i a).2.mono (hle i)⟩⟩

theorem imp (hp : Admissible P) (hq : Admissible Q) :
    Admissible (fun a c => P a c → Q a c) := by
  let F := fun b : Bool => if b then Q else P
  have hf : ∀ i, Admissible (F i) := Bool.forall_bool.mpr ⟨hp, hq⟩
  obtain ⟨u, hu, hpol, ha, hc⟩ := common hf
  refine ⟨fun g a c => imp_congr (hp.equivariant g a c) (hq.equivariant g a c),
    u, hu, hpol, ha, fun a => ?_⟩
  rw [show {c | P a c → Q a c} = {c | P a c}ᶜ ∪ {c | Q a c} by
    ext c
    simp only [imp_iff_not_or, mem_ofPred_eq, mem_union, mem_compl_iff]]
  exact (hc false a).compl.union (hc true a)

omit [Countable (Σ k, R k)] in
private theorem of_closed
    (he : ∀ (g : Equiv.Perm ℕ) a c, P a (relabel g c) ↔ P (g.symm ∘ a) c)
    {u : TopologicalSpace (Tables R)} (hu : u ≤ Pi.topologicalSpace)
    (hp : @PolishSpace (Tables R) u) (ha : Joint relabel u)
    (hc : ∀ a, @IsClosed _ u {c | P a c}) : Admissible P := by
  obtain ⟨v, hv, hpol, hact, hcl⟩ :=
    refineClosed (t := u) _ hc ha (fun g a => g.symm ∘ a) tuple_locally_constant he
  exact ⟨he, v, hv.trans hu, hpol, hact, hcl⟩

omit [Countable (Σ k, R k)] in
theorem all {F : (Fin (n + 1) → ℕ) → Tables R → Prop} (h : Admissible F) :
    Admissible (fun a c => ∀ m : ℕ, F (Fin.snoc a m) c) := by
  obtain ⟨u, hu, hp, ha, hc⟩ := h.refinement
  refine of_closed ?_ hu hp ha ?_
  · intro g a c
    apply g.symm.forall_congr
    intro m
    rw [h.equivariant, Fin.comp_snoc]
  · intro a
    rw [ofPred_forall]
    exact isClosed_iInter fun m => (hc (Fin.snoc a m)).1

theorem iInf {F : ℕ → (Fin n → ℕ) → Tables R → Prop} (h : ∀ i, Admissible (F i)) :
    Admissible (fun a c => ∀ i, F i a c) := by
  obtain ⟨u, hu, hp, ha, hc⟩ := common h
  refine of_closed (fun g a c => forall_congr' fun i => (h i).equivariant g a c) hu hp ha ?_
  intro a
  rw [ofPred_forall]
  exact isClosed_iInter fun i => (hc i a).1

theorem iSup {F : ℕ → (Fin n → ℕ) → Tables R → Prop} (h : ∀ i, Admissible (F i)) :
    Admissible (fun a c => ∃ i, F i a c) := by
  simpa only [not_forall, not_not] using (iInf (fun i => (h i).neg)).neg

end Admissible

private theorem cantor_uncountable : Uncountable (ℕ → Bool) := by
  rw [uncountable_iff_forall_not_surjective]
  intro f hf
  obtain ⟨n, hn⟩ := hf fun m => !(f m m)
  have h := congrFun hn n
  simp only [Bool.eq_not_self] at h

private theorem no_cantor {P : Tables R → Prop}
    (thin : ¬ ∃ D : Set (Tables R), D.Nonempty ∧ Perfect D ∧ (∀ c ∈ D, P c) ∧
      ∀ c ∈ D, ∀ d ∈ D, c ≠ d → ¬ ∃ g : Equiv.Perm ℕ, relabel g c = d)
    (f : (ℕ → Bool) → Tables R) (hc : Continuous f) (hm : ∀ a, P (f a))
    (ht : ∀ a b, a ≠ b → ¬ ∃ g : Equiv.Perm ℕ, relabel g (f a) = f b) : False := by
  have hi : Injective f := by
    intro a b hab
    by_contra h
    exact ht a b h ⟨1, hab⟩
  have hunc : ¬ (range f).Countable := by
    intro h
    have := cantor_uncountable
    exact not_countable_univ (by simpa only [preimage_range] using h.preimage hi)
  obtain ⟨D, hp, hn, hd⟩ := exists_perfect_nonempty_of_isClosed_of_not_countable
    (isCompact_range hc).isClosed hunc
  refine thin ⟨D, hn, hp, ?_, ?_⟩
  · intro c h
    obtain ⟨a, rfl⟩ := hd h
    exact hm a
  · intro c hc d hd' hcd
    obtain ⟨a, rfl⟩ := hd hc
    obtain ⟨b, rfl⟩ := hd hd'
    exact ht a b (fun h => hcd (congrArg f h))

/-- An uncountable thin class of models of a sentence gives a counterexample to the
topological Vaught conjecture for the infinite symmetric group. -/
theorem not_vaught_of_thin {F : (Fin 0 → ℕ) → Tables R → Prop} (hf : Admissible F)
    (s : Setoid {c : Tables R // F Fin.elim0 c})
    (hs : ∀ c d, (∃ g : Equiv.Perm ℕ, relabel g c.val = d.val) → s.r c d)
    (hu : ¬ Countable (Quotient s))
    (thin : ¬ ∃ D : Set (Tables R), D.Nonempty ∧ Perfect D ∧ (∀ c ∈ D, F Fin.elim0 c) ∧
      ∀ c ∈ D, ∀ d ∈ D, c ≠ d → ¬ ∃ g : Equiv.Perm ℕ, relabel g c = d) :
    ¬ TopologicalVaughtConjectureSInfinity := by
  intro h
  obtain ⟨u, hle, hp, ha, hc⟩ := hf.refinement
  have hweak : Continuous[u, Pi.topologicalSpace] (id : Tables R → Tables R) :=
    continuous_id_iff_le.mpr hle
  let := u
  let Y := {c : Tables R // F Fin.elim0 c}
  have hY : PolishSpace Y := (hc Fin.elim0).1.polishSpace
  let e : Shrink.{0} Y ≃ₜ Y := (Shrink.homeomorph.{0} Y).symm
  have hX : PolishSpace (Shrink.{0} Y) := e.isClosedEmbedding.polishSpace
  have hstable (g : Equiv.Perm ℕ) (y : Y) : F Fin.elim0 (relabel g y.val) := by
    rw [hf.equivariant, Subsingleton.elim (g.symm ∘ Fin.elim0) (Fin.elim0 : Fin 0 → ℕ)]
    exact y.property
  let act := fun (g : Equiv.Perm ℕ) (x : Shrink.{0} Y) =>
    e.symm ⟨relabel g (e x).val, hstable g (e x)⟩
  have hact (g : Equiv.Perm ℕ) (x : Shrink.{0} Y) :
      (e (act g x)).val = relabel g (e x).val := by simp only [Homeomorph.apply_symm_apply, act]
  have action : IsContinuousGroupAction act := by
    refine ⟨?_, ?_, ?_⟩
    · have hr : Continuous (uncurry (relabel (R := R))) := ha
      have hy : Continuous (fun x : Shrink.{0} Y => (e x).val) :=
        continuous_subtypeVal.comp e.continuous
      exact e.symm.continuous.comp ((hr.comp
        (continuous_fst.prodMk (hy.comp continuous_snd))).subtype_mk fun p =>
          hstable p.1 (e p.2))
    · intro x
      exact e.injective (Subtype.ext ((hact 1 x).trans (relabel_one _)))
    · intro g k x
      apply e.injective
      apply Subtype.ext
      rw [hact, hact, hact, relabel_mul]
  rcases h _ act hX action with ⟨C, hC, hmeet⟩ | ⟨f, hcf, ht⟩
  · have := hC.to_subtype
    apply hu
    apply Surjective.countable (f := fun c : C => Quotient.mk s (e c.val))
    intro q
    obtain ⟨y, rfl⟩ := Quotient.mk_surjective q
    obtain ⟨c, hc, g, hg⟩ := hmeet (e.symm y)
    refine ⟨⟨c, hc⟩, Eq.symm (Quotient.sound (hs y (e c) ⟨g, ?_⟩))⟩
    rw [← hg, hact, e.apply_symm_apply]
  · apply no_cantor thin (fun a => (e (f a)).val)
      (@Continuous.comp _ _ _ _ u Pi.topologicalSpace _ _ hweak
        (continuous_subtypeVal.comp (e.continuous.comp hcf)))
      (fun a => (e (f a)).property)
    rintro a b hab ⟨g, hg⟩
    exact ht a b hab ⟨g, e.injective (Subtype.ext ((hact g _).trans hg))⟩

end TopologyByExample.TierS.Op0023

end
end _Consolidated_009

-- Source: TbeOp0284/Conditions.lean
section _Consolidated_010

/-!
# Compact sets avoiding disjoint forbidden words

We use the block idea of Rosłanowski and Shelah, *Norms on possibilities II*,
§§3–4, in a direct construction for permutations and translations. A finite
stem may be enlarged by settling all blocks that meet a prescribed finite set.
Two conditions with the same stem and no singleton blocks can be combined
by retaining disjoint halves of their respective blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

/-- Agreement on a finite stem, and avoidance of one word per disjoint finite block.
The index type allows sum types when merging and subtypes when strengthening. -/
structure Pattern where
  /-- The coordinates decided outright. -/
  stem : Finset ℕ
  /-- Prescribed bits on the stem. -/
  bits : X
  /-- Indices of the blocks. -/
  I : Type
  /-- The coordinates used by a block. -/
  block : I → Finset ℕ
  /-- The forbidden word, read only on its own block. -/
  word : I → X
  /-- Each block has at least one bit. -/
  pos : ∀ i, (block i).Nonempty
  /-- No coordinate is used twice. -/
  sep : Pairwise (fun i j ↦ Disjoint (block i) (block j))
  /-- Decided bits are outside the blocks. -/
  free : ∀ i, Disjoint stem (block i)
  /-- There are only finitely many blocks of any bounded size. -/
  grow : ∀ n, {i | (block i).card ≤ n}.Finite

namespace Pattern

/-- The closed set specified by a pattern. -/
def body (p : Pattern) : Set X :=
  {x | (∀ k ∈ p.stem, x k = p.bits k) ∧ ∀ i, ∃ k ∈ p.block i, x k ≠ p.word i k}

/-- The order only uses the sets represented. -/
instance : Preorder Pattern where
  le p q := q.body ⊆ p.body
  le_refl _ := subset_rfl
  le_trans _ _ _ h k := k.trans h

/-- The condition imposing no requirements. -/
instance : Nonempty Pattern :=
  ⟨⟨∅, fun _ ↦ false, Empty, Empty.elim, Empty.elim, nofun, fun i ↦ i.elim,
    nofun, fun _ ↦ toFinite _⟩⟩

variable (p : Pattern)

/-- A point of the condition simultaneously differing from every word in every bit. -/
private theorem opposite : ∃ x : X, (∀ k ∈ p.stem, x k = p.bits k) ∧
    ∀ i, ∀ k ∈ p.block i, x k ≠ p.word i k := by
  classical
  let x (k : ℕ) := if h : ∃ i, k ∈ p.block i then !(p.word h.choose k) else p.bits k
  refine ⟨x, ?_, ?_⟩
  · intro k hk
    have h : ¬∃ i, k ∈ p.block i :=
      fun ⟨i, hi⟩ ↦ Finset.disjoint_left.1 (p.free i) hk hi
    simp only [h, ↓reduceDIte, x]
  · intro i k hk
    have h : ∃ j, k ∈ p.block j := ⟨i, hk⟩
    have he : h.choose = i := by
      by_contra hne
      exact Finset.disjoint_left.1 (p.sep hne) h.choose_spec hk
    simp only [h, ↓reduceDIte, he, ne_eq, Bool.not_eq_eq_eq_not, Bool.eq_not_self,
        not_false_eq_true, x]

/-- Every pattern represents a nonempty set. -/
theorem ne : p.body.Nonempty := by
  obtain ⟨x, hx, h⟩ := p.opposite
  refine ⟨x, hx, fun i ↦ ?_⟩
  obtain ⟨k, hk⟩ := p.pos i
  exact ⟨k, hk, h i k hk⟩

/-- Each individual requirement is clopen. -/
theorem closed : IsClosed p.body := by
  have he : p.body =
      (⋂ k ∈ p.stem, {x : X | x k = p.bits k}) ∩
        ⋂ i, ⋃ k ∈ p.block i, {x : X | x k ≠ p.word i k} := by
    ext x
    simp only [body, ne_eq, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_iUnion, exists_prop]
  rw [he]
  refine IsClosed.inter (isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ ?_)
    (isClosed_iInter fun i ↦ isClosed_biUnion_finset fun k _ ↦ ?_)
  · exact (isClopen_discrete {p.bits k}).isClosed.preimage
      (continuous_apply (A := fun _ : ℕ ↦ Bool) k)
  · exact (isClopen_discrete {p.word i k}ᶜ).isClosed.preimage
      (continuous_apply (A := fun _ : ℕ ↦ Bool) k)

/-- Only finitely many blocks touch any prescribed finite set. -/
theorem touched (s : Finset ℕ) : {i | ¬Disjoint s (p.block i)}.Finite := by
  classical
  have one (k : ℕ) : {i | k ∈ p.block i}.Subsingleton := by
    intro i hi j hj
    by_contra hn
    exact Finset.disjoint_left.1 (p.sep hn) hi hj
  refine (s.finite_toSet.biUnion fun k _ ↦ (one k).finite).subset ?_
  intro i hi
  by_contra hn
  exact hi (Finset.disjoint_left.2 fun k hk h ↦ hn (mem_iUnion₂.2 ⟨k, hk, h⟩))

/-- A finite restriction can be imposed by deciding entire touched blocks. -/
theorem restrict {x : X} (hx : x ∈ p.body) (s : Finset ℕ) :
    ∃ q, p ≤ q ∧ s ⊆ q.stem ∧ (∀ k ∈ s, q.bits k = x k) ∧
      ∀ j, ∃ i, q.block j = p.block i := by
  classical
  let t := (p.touched s).toFinset
  let stem := p.stem ∪ s ∪ t.biUnion p.block
  let J := {i // Disjoint s (p.block i)}
  have free (j : J) : Disjoint stem (p.block j.val) := by
    apply Finset.disjoint_left.2
    intro k hk hk'
    rcases Finset.mem_union.1 hk with h | h
    · rcases Finset.mem_union.1 h with h | h
      · exact Finset.disjoint_left.1 (p.free _) h hk'
      · exact Finset.disjoint_left.1 j.property h hk'
    · obtain ⟨i, hi, hki⟩ := Finset.mem_biUnion.1 h
      have hn : i ≠ j.val := by
        intro he
        exact ((p.touched s).mem_toFinset.1 hi) (he.symm ▸ j.property)
      exact Finset.disjoint_left.1 (p.sep hn) hki hk'
  let q : Pattern :=
    { stem := stem
      bits := x
      I := J
      block := fun j ↦ p.block j.val
      word := fun j ↦ p.word j.val
      pos := fun j ↦ p.pos j.val
      sep := fun _ _ h ↦ p.sep (mt Subtype.ext h)
      free := free
      grow := fun n ↦ (p.grow n).preimage Subtype.val_injective.injOn }
  refine ⟨q, ?_, fun k hk ↦ Finset.mem_union.2 (Or.inl (Finset.mem_union.2 (Or.inr hk))),
    fun _ _ ↦ rfl, fun j ↦ ⟨j.val, rfl⟩⟩
  intro y hy
  refine ⟨fun k hk ↦ (hy.1 k ?_).trans (hx.1 k hk), ?_⟩
  · exact Finset.mem_union.2 (Or.inl (Finset.mem_union.2 (Or.inl hk)))
  · intro i
    by_cases hi : Disjoint s (p.block i)
    · exact hy.2 ⟨i, hi⟩
    · obtain ⟨k, hk, hn⟩ := hx.2 i
      have h : k ∈ q.stem := Finset.mem_union.2 (Or.inr
        (Finset.mem_biUnion.2 ⟨i, (p.touched s).mem_toFinset.2 hi, hk⟩))
      exact ⟨k, hk, (hy.1 k h).trans_ne hn⟩

/-- Every condition can be strengthened so all its blocks have size at least two. -/
theorem clean : ∃ q, p ≤ q ∧ ∀ i, 1 < (q.block i).card := by
  classical
  let a := (p.grow 1).toFinset
  let s := a.biUnion p.block
  obtain ⟨x, hx⟩ := p.ne
  obtain ⟨q, hpq, hs, -, hq⟩ := p.restrict hx s
  refine ⟨q, hpq, fun i ↦ ?_⟩
  obtain ⟨j, he⟩ := hq i
  rw [he]
  by_contra! hj
  obtain ⟨k, hk⟩ := p.pos j
  have hk' : k ∈ s := Finset.mem_biUnion.2 ⟨j, (p.grow 1).mem_toFinset.2 hj, hk⟩
  exact Finset.disjoint_left.1 (q.free i) (hs hk') (he.symm ▸ hk)

/-- Every point can be excluded by a refinement. -/
theorem escape (x : X) : ∃ q, p ≤ q ∧ x ∉ q.body := by
  classical
  obtain ⟨q, hpq, hq⟩ := p.clean
  obtain ⟨y, hy, h⟩ := q.opposite
  obtain ⟨k, hk⟩ := q.stem.finite_toSet.exists_notMem
  let z : X := fun a ↦ if a = k then !(x k) else y a
  have hz : z ∈ q.body := by
    constructor
    · intro a ha
      have hne : a ≠ k := fun he ↦ hk (he ▸ ha)
      simpa [z, hne] using hy a ha
    · intro i
      obtain ⟨a, ha, hne⟩ := Finset.exists_mem_ne (hq i) k
      exact ⟨a, ha, by simpa only [hne, ↓reduceIte, ne_eq, z] using h i a ha⟩
  obtain ⟨r, hqr, hs, hr, -⟩ := q.restrict hz {k}
  refine ⟨r, hpq.trans hqr, fun hx ↦ ?_⟩
  have he := (hx.1 k (hs (Finset.mem_singleton_self _))).trans (hr k (by simp))
  exact (Bool.not_eq_self (x k)).1 (by simpa [z] using he.symm)

/-- A basic cylinder refining a relatively open set can be imposed. -/
theorem refine_open (U : Set X) (hu : IsOpen U) (h : (p.body ∩ U).Nonempty) :
    ∃ q, p ≤ q ∧ q.body ⊆ U := by
  obtain ⟨x, hx, hxU⟩ := h
  have hh := hu.mem_nhds hxU
  rw [nhds_pi, Filter.mem_pi'] at hh
  obtain ⟨s, t, ht, hsub⟩ := hh
  obtain ⟨q, hpq, hs, hq, -⟩ := p.restrict hx s
  refine ⟨q, hpq, fun y hy ↦ hsub ?_⟩
  intro k hk
  rw [(hy.1 k (hs hk)).trans (hq k hk)]
  exact mem_of_mem_nhds (ht k)

/-- The decided bits, encoded by two finite sets. -/
def label : Finset ℕ × Finset ℕ :=
  (p.stem, p.stem.filter fun i ↦ p.bits i)

/-- Simultaneously restrict all forbidden words on disjoint half-size subblocks. -/
private theorem merge (q : Pattern) (hl : p.label = q.label)
    (hp : ∀ i, 1 < (p.block i).card) (hq : ∀ j, 1 < (q.block j).card) :
    ∃ r, p ≤ r ∧ q ≤ r := by
  have he : p.stem = q.stem := congrArg Prod.fst hl
  have hb (k) (hk : k ∈ p.stem) : p.bits k = q.bits k := by
    have h : k ∈ p.label.2 ↔ k ∈ q.label.2 := by rw [hl]
    simpa only [label, Finset.mem_filter, hk, true_and, show k ∈ q.stem from he ▸ hk,
        Bool.coe_iff_coe] using h
  obtain ⟨B, hd, hs, hc⟩ := disjoint_halves p.block q.block p.sep q.sep
  have pos (i) : (B i).Nonempty := by
    rw [← Finset.card_pos, hc]
    cases i with
    | inl i =>
      change 0 < (p.block i).card / 2
      have := hp i
      omega
    | inr j =>
      change 0 < (q.block j).card / 2
      have := hq j
      omega
  have free (i) : Disjoint p.stem (B i) := by
    apply Disjoint.mono_right (hs i)
    cases i with
    | inl i => exact p.free i
    | inr j => rw [he]; exact q.free j
  have grow (n : ℕ) : {i | (B i).card ≤ n}.Finite := by
    let m := 2 * n + 1
    refine (((p.grow m).image (Sum.inl (β := q.I))).union
      ((q.grow m).image (Sum.inr (α := p.I)))).subset ?_
    intro i hi
    have h : (Sum.elim p.block q.block i).card ≤ m := by
      change (B i).card ≤ n at hi
      rw [hc] at hi
      unfold m
      omega
    cases i with
    | inl i => exact Or.inl ⟨i, h, rfl⟩
    | inr j => exact Or.inr ⟨j, h, rfl⟩
  let r : Pattern := ⟨p.stem, p.bits, _, B, Sum.elim p.word q.word, pos, hd, free, grow⟩
  refine ⟨r, ?_, ?_⟩
  · intro x hx
    refine ⟨hx.1, fun i ↦ ?_⟩
    obtain ⟨k, hk, hn⟩ := hx.2 (Sum.inl i)
    exact ⟨k, hs _ hk, hn⟩
  · intro x hx
    refine ⟨fun k hk ↦ ?_, fun j ↦ ?_⟩
    · have h : k ∈ p.stem := he.symm ▸ hk
      exact (hx.1 k h).trans (hb k h)
    · obtain ⟨k, hk, hn⟩ := hx.2 (Sum.inr j)
      exact ⟨k, hs _ hk, hn⟩

/-- Countably many links suffice after removing singleton blocks. -/
noncomputable def system : System Pattern where
  body := body
  ne := ne
  closed := closed
  anti := fun _ _ h ↦ h
  color p := Encodable.encode p.clean.choose.label
  link p q h := by
    obtain ⟨r, hr, hr'⟩ := merge p.clean.choose q.clean.choose (Encodable.encode_injective h)
      p.clean.choose_spec.2 q.clean.choose_spec.2
    exact ⟨r, p.clean.choose_spec.1.trans hr, q.clean.choose_spec.1.trans hr'⟩
  refine_open := refine_open
  escape := escape

end Pattern

end TopologyByExample.OpenProblems.Solutions.TbeOp0284

end
end _Consolidated_010

-- Source: TbeOp0568/Coding.lean
section _Consolidated_011

/-!
# Coding a product of discrete tori by real sequences

Two coordinates per cyclic factor record its position on the unit circle. Binary
translations have summable p-th powers of their errors for p at least three.
Infinitely many half-turns prevent even convergence of the differences to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open Filter Topology Real
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-- Side length at level `i`. -/
def width (i : ℕ) := 2 ^ (i + 1)

instance (i : ℕ) : NeZero (width i) := ⟨by unfold width; positivity⟩

theorem width_even (i : ℕ) : Even (width i) := by
  rw [width, pow_succ, mul_two]
  exact ⟨_, rfl⟩

/-- Product of the discrete tori. -/
abbrev Torus := (i : ℕ) → Block (width i)

/-- Binary translations of all the blocks. -/
abbrev BitSeq := (i : ℕ) → Bits (width i)

/-- Embed binary choices in the product of tori. -/
def steps (b : BitSeq) : Torus := fun i => basic (b i)

private abbrev Index := Σ i : ℕ, Fin (width i ^ 2) × Bool

private def angle {m : ℕ} (x : ZMod m) : ℝ := x.val * (2 * π / m)

private def trig (b : Bool) (t : ℝ) := if b then sin t else cos t

private def code (x : Torus) (i : Index) : ℝ :=
  trig i.2.2 (angle (x i.1 i.2.1))

private theorem cyclic {m k : ℕ} [NeZero m] (x : ZMod m) (b : Bool) (hk : k < m) :
    trig b (angle (x + (k : ZMod m))) = trig b (angle x + k * (2 * π / m)) := by
  have h := x.val_lt
  have hm : (m : ℝ) ≠ 0 := by exact_mod_cast NeZero.ne m
  unfold angle
  rw [ZMod.val_add, ZMod.val_cast_of_lt hk]
  by_cases hlt : x.val + k < m
  · rw [Nat.mod_eq_of_lt hlt, Nat.cast_add, add_mul]
  · rw [Nat.mod_eq_sub_mod (le_of_not_gt hlt), Nat.mod_eq_of_lt (by omega),
      Nat.cast_sub (le_of_not_gt hlt), Nat.cast_add, sub_mul, add_mul]
    rw [show (m : ℝ) * (2 * π / m) = 2 * π by field_simp]
    cases b <;> simp [trig, sin_sub_two_pi, cos_sub_two_pi]

private theorem step_estimate (x : Torus) (b : BitSeq) (i : Index) :
    |code x i - code (x + steps b) i| ≤ 2 * π / width i.1 := by
  let k := (b i.1 i.2.1).val
  have hk : k < 2 := (b i.1 i.2.1).val_lt
  have hwidth : 2 ≤ width i.1 := by unfold width; exact Nat.le_self_pow (by omega) _
  change |trig i.2.2 (angle (x i.1 i.2.1)) -
    trig i.2.2 (angle (x i.1 i.2.1 + (k : ZMod (width i.1))))| ≤ _
  rw [cyclic _ _ (hk.trans_le hwidth)]
  have ht (c : Bool) (s t : ℝ) : |trig c s - trig c t| ≤ |s - t| := by
    cases c
    · exact Real.abs_cos_sub_cos_le _ _
    · exact Real.abs_sin_sub_sin_le _ _
  apply (ht _ _ _).trans
  rw [sub_add_cancel_left, abs_neg, abs_of_nonneg (by positivity)]
  exact mul_le_of_le_one_left (by positivity) (by exact_mod_cast Nat.le_of_lt_succ hk)

private theorem large_half (x z : Torus) (i : ℕ) (j : Fin (width i ^ 2))
    (h : z i = half j) :
    ∃ b, 1 ≤ |code x ⟨i, j, b⟩ - code (x + z) ⟨i, j, b⟩| := by
  have hm := NeZero.pos (width i)
  have he : 2 * (((width i / 2 : ℕ) : ℝ)) = width i := by
    exact_mod_cast Nat.mul_div_cancel' (width_even i).two_dvd
  have hd : ((width i / 2 : ℕ) : ℝ) * (2 * π / width i) = π := by
    rw [← mul_div_assoc, ← mul_assoc, mul_comm _ 2, he]
    field_simp
  have ht (b : Bool) : code (x + z) ⟨i, j, b⟩ = -code x ⟨i, j, b⟩ := by
    change trig b (angle (x i j + z i j)) = -trig b (angle (x i j))
    rw [h, half, Pi.single_eq_same, cyclic _ _ (by omega), hd]
    cases b <;> simp [trig, sin_add_pi, cos_add_pi]
  by_contra! hsmall
  have hs := hsmall true
  have hc := hsmall false
  rw [ht] at hs hc
  simp only [code, trig, ite_true, Bool.false_eq_true, ite_false, abs_lt] at hs hc
  nlinarith [sin_sq_add_cos_sq (angle (x i j)),
    mul_pos (sub_pos.mpr hs.2) (sub_pos.mpr hs.1),
    mul_pos (sub_pos.mpr hc.2) (sub_pos.mpr hc.1)]

private theorem summable_steps (x : Torus) (b : BitSeq) (p : ℕ) (hp : 3 ≤ p) :
    Summable (fun i : Index => |code x i - code (x + steps b) i| ^ p) := by
  apply (summable_sigma_of_nonneg (fun _ => by positivity)).mpr
  refine ⟨fun i => (hasSum_fintype _).summable, ?_⟩
  let M := (2 * π) ^ p
  apply Summable.of_nonneg_of_le (fun i => by positivity) _ (summable_geometric_two' (2 * M))
  intro i
  let m := width i
  have hm : 0 < (m : ℝ) := Nat.cast_pos.mpr (NeZero.pos m)
  have hm' : 1 ≤ (m : ℝ) := by exact_mod_cast NeZero.one_le
  rw [tsum_fintype]
  calc
    _ ≤ ∑ _ : Fin (m ^ 2) × Bool, (2 * π / m) ^ p :=
      Finset.sum_le_sum fun j _ => pow_le_pow_left₀ (abs_nonneg _) (step_estimate x b ⟨i, j⟩) p
    _ = (m : ℝ) ^ 2 * 2 * M / (m : ℝ) ^ p := by
      simp only [div_pow, Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin,
          Fintype.card_bool, nsmul_eq_mul, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat,
          ← mul_div_assoc, M]
    _ ≤ (m : ℝ) ^ 2 * 2 * M / (m : ℝ) ^ 3 :=
      div_le_div_of_nonneg_left (by unfold M; positivity) (by positivity)
        (pow_le_pow_right₀ hm' hp)
    _ = 2 * M / 2 / 2 ^ i := by
      have he : (m : ℝ) = 2 ^ i * 2 := by simp only [width, pow_succ, Nat.cast_mul, Nat.cast_pow,
          Nat.cast_ofNat, m]
      rw [he]
      field_simp

private theorem rel_of_summable (R : (ℕ → ℝ) → (ℕ → ℝ) → Prop)
    (hR : R = EquivC0 ∨ ∃ p : ℕ, 3 ≤ p ∧ R = EquivEllP p) (x y : ℕ → ℝ)
    (h : ∀ p : ℕ, 3 ≤ p → Summable (fun n => |x n - y n| ^ p)) : R x y := by
  rcases hR with rfl | ⟨p, hp, rfl⟩
  · have ht := (h 3 le_rfl).tendsto_atTop_zero
    apply Metric.tendsto_nhds.mpr
    intro δ hδ
    filter_upwards [ht.eventually (gt_mem_nhds (show 0 < δ ^ 3 by positivity))] with n hn
    rw [Real.dist_eq, sub_zero]
    exact lt_of_not_ge fun he => not_lt_of_ge (pow_le_pow_left₀ hδ.le he 3) hn
  · exact ⟨_, fun N => (h p hp).sum_le_tsum _ fun _ _ => by positivity⟩

private theorem small_tail (R : (ℕ → ℝ) → (ℕ → ℝ) → Prop)
    (hR : R = EquivC0 ∨ ∃ p : ℕ, 3 ≤ p ∧ R = EquivEllP p) {x y : ℕ → ℝ} (h : R x y) :
    ∀ᶠ n in atTop, |x n - y n| < 1 := by
  rcases hR with rfl | ⟨p, _, rfl⟩
  · simpa only [Real.dist_eq, sub_zero] using Metric.tendsto_nhds.mp h 1 zero_lt_one
  · obtain ⟨M, hm⟩ := h
    have ht := (summable_of_sum_range_le (fun n => by positivity) hm).tendsto_atTop_zero
    filter_upwards [ht.eventually (gt_mem_nhds zero_lt_one)] with n hn
    exact lt_of_not_ge fun h' => not_lt_of_ge (one_le_pow₀ h') hn

private theorem finite_fibers {s : Set ℕ} (hs : s.Finite) :
    {z : Index | z.1 ∈ s}.Finite := by
  apply (hs.biUnion fun i _ =>
    finite_range (fun j : Fin (width i ^ 2) × Bool => (⟨i, j⟩ : Index))).subset
  rintro ⟨i, j⟩ hi
  exact mem_iUnion₂.mpr ⟨i, hi, j, rfl⟩

/-- A single real sequence records the circular coordinates of the block product.
A finite perturbation or simultaneous binary step preserves the source relation,
whereas half-turns on infinitely many blocks violate it. -/
theorem coding (R : (ℕ → ℝ) → (ℕ → ℝ) → Prop)
    (hR : R = EquivC0 ∨ ∃ p : ℕ, 3 ≤ p ∧ R = EquivEllP p) :
    ∃ a : Torus → ℕ → ℝ, Continuous a ∧ (∀ x b, R (a x) (a (x + steps b))) ∧
      (∀ x z : Torus, {i | z i ≠ 0}.Finite → R (a x) (a (x + z))) ∧
      (∀ x z : Torus, {i | ∃ j : Fin (width i ^ 2), z i = half j}.Infinite →
        ¬ R (a x) (a (x + z))) := by
  have hex (i : ℕ) : Nonempty (Fin (width i ^ 2)) :=
    ⟨⟨0, pow_pos (NeZero.pos _) _⟩⟩
  have hi : Infinite Index := Infinite.of_injective (fun i =>
    (⟨i, Classical.choice (hex i), true⟩ : Index)) (fun _ _ h => congrArg Sigma.fst h)
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := Index)
  let a := fun x n => code x (e n)
  refine ⟨a, continuous_pi fun n => ?_, fun x b => ?_, fun x z hz => ?_, fun x z hz h => ?_⟩
  · let i := e n
    have hc : Continuous (fun x : Torus => x i.1 i.2.1) :=
      (continuous_apply i.2.1).comp (continuous_apply i.1)
    exact (continuous_of_discreteTopology (f := fun r : ZMod (width i.1) =>
      trig i.2.2 (angle r))).comp hc
  · exact rel_of_summable R hR _ _ fun p hp =>
      e.summable_iff.mpr (summable_steps x b p hp)
  · apply rel_of_summable R hR
    intro p hp
    apply summable_of_hasFiniteSupport
    apply ((finite_fibers hz).preimage e.injective.injOn).subset
    intro n hn
    by_contra hm
    have he : z (e n).1 = 0 := not_not.mp hm
    exact hn (by simp [a, code, he, show p ≠ 0 by omega])
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (small_tail R hR h)
    apply hz
    apply ((finite_Iic N).image (fun n => (e n).1)).subset
    rintro i ⟨j, hj⟩
    obtain ⟨b, hb⟩ := large_half x z i j hj
    obtain ⟨n, hn⟩ := e.surjective ⟨i, j, b⟩
    refine ⟨n, mem_Iic.mpr (le_of_not_gt ?_), congrArg Sigma.fst hn⟩
    intro hlt
    have ht := hN n hlt.le
    unfold a at ht
    rw [hn] at ht
    exact hb.not_gt ht

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_011

-- Source: TbeOp0568/Codes.lean
section _Consolidated_012

/-!
# Realizing binary cylinder codes as Borel probability measures

Split the unit interval recursively in the given proportions. A point chooses
a branch of this subdivision, with right endpoints excluded throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory
open scoped ENNReal

/-- Prefix of a binary branch at level `k`. -/
def word (k : ℕ) (x : ℕ → Bool) : List Bool :=
  List.ofFn fun i : Fin k => x i.val

@[simp] theorem word_length (k : ℕ) (x : ℕ → Bool) : (word k x).length = k :=
  List.length_ofFn

theorem word_succ (k : ℕ) (x : ℕ → Bool) : word (k + 1) x = word k x ++ [x k] := by
  unfold word
  rw [List.ofFn_succ', List.concat_eq_append]
  rfl

/-- The cylinder in the definition of equivalence of measure codes. -/
def cell (s : List Bool) : Set (ℕ → Bool) :=
  {x | ∀ i : Fin s.length, x i.val = s[i]}

theorem mem_cell {s : List Bool} {x : ℕ → Bool} :
    x ∈ cell s ↔ word s.length x = s := by
  unfold word
  conv_rhs => rhs; rw [← List.ofFn_get s]
  rw [List.ofFn_inj, funext_iff]
  rfl

theorem cell_word (k : ℕ) (x : ℕ → Bool) : cell (word k x) = PiNat.cylinder x k := by
  ext y
  rw [mem_cell, word_length, PiNat.mem_cylinder_iff]
  change List.ofFn _ = List.ofFn _ ↔ _
  rw [List.ofFn_inj, funext_iff]
  exact ⟨fun h i hi => h ⟨i, hi⟩, fun h i => h i i.isLt⟩

theorem cell_eq {x : ℕ → Bool} {s : List Bool} (h : x ∈ cell s) :
    cell s = PiNat.cylinder x s.length := by
  conv_lhs => arg 1; rw [← mem_cell.mp h]
  exact cell_word _ _

theorem cell_measurable (s : List Bool) : MeasurableSet (cell s) := by
  unfold cell
  rw [ofPred_forall]
  exact MeasurableSet.iInter fun i =>
    (measurable_pi_apply (i.val : ℕ)) (measurableSet_singleton _)

variable (μ : CantorProbMeasure)

private def leftEnd (s : List Bool) : ℝ :=
  s.reverseRecOn 0 fun r b a => a + if b then μ.val (r ++ [false]) else 0

private def splitAt (s : List Bool) := leftEnd μ s + μ.val (s ++ [false])

private def walk (t : ℝ) : ℕ → List Bool
  | 0 => []
  | k + 1 => let s := walk t k
             s ++ [decide (splitAt μ s ≤ t)]

private def branch (t : ℝ) (k : ℕ) : Bool :=
  decide (splitAt μ (walk μ t k) ≤ t)

private theorem branch_walk (t : ℝ) (k : ℕ) : word k (branch μ t) = walk μ t k := by
  induction k with
  | zero => simp only [word, List.ofFn_zero, walk]
  | succ k ih => rw [word_succ, ih, walk, branch]

private theorem branch_measurable : Measurable (branch μ) := by
  classical
  let : MeasurableSpace (List Bool) := ⊤
  let : DiscreteMeasurableSpace (List Bool) := ⟨fun _ => trivial⟩
  have hw (k : ℕ) : Measurable (fun t => walk μ t k) := by
    induction k with
    | zero => exact measurable_const
    | succ k ih =>
      have hm := measurableSet_le ((Measurable.of_discrete (f := splitAt μ)).comp ih)
        (measurable_id' : Measurable (fun t : ℝ => t))
      convert! ((Measurable.of_discrete (f := fun s : List Bool => s ++ [true])).comp ih).piecewise
        hm ((Measurable.of_discrete (f := fun s : List Bool => s ++ [false])).comp ih) using 1
      · ext t : 1
        simp only [walk, piecewise, comp_apply, mem_ofPred_eq, apply_ite,
            List.append_cancel_left_eq, List.cons.injEq, decide_eq_true_eq, and_true,
            decide_eq_false_iff_not, not_le, ite_self_left, imp_self]
      · exact Classical.decPred _
  apply Measurable.of_eval
  intro k
  have hm := measurableSet_le ((Measurable.of_discrete (f := splitAt μ)).comp (hw k))
    (measurable_id' : Measurable (fun t : ℝ => t))
  convert! (measurable_const (a := true)).piecewise hm (measurable_const (a := false)) using 1
  · ext t : 1
    simp only [branch, piecewise, comp_apply, mem_ofPred_eq, Bool.ite_false_right, Bool.and_true]
  · exact Classical.decPred _

private theorem preimage_branch (s : List Bool) :
    branch μ ⁻¹' cell s ∩ Ico 0 1 = Ico (leftEnd μ s) (leftEnd μ s + μ.val s) := by
  induction s using List.reverseRecOn with
  | nil =>
    simp only [cell, List.length_nil, Fin.getElem_fin, IsEmpty.forall_iff, ofPred_true,
        preimage_univ, subset_univ, inf_of_le_right, leftEnd, List.reverseRec_nil, μ.property.2.1,
        zero_add]
  | append_singleton s b ih =>
    ext t
    have ht := Set.ext_iff.mp ih t
    simp only [mem_inter_iff, mem_preimage, mem_cell, mem_Ico] at ht ⊢
    rw [List.length_append, List.length_singleton, word_succ]
    have he : word s.length (branch μ t) ++ [branch μ t s.length] = s ++ [b] ↔
        word s.length (branch μ t) = s ∧ branch μ t s.length = b := by
      refine ⟨fun h => ?_, ?_⟩
      · simpa only [List.cons.injEq, and_true] using List.append_inj h (word_length _ _)
      · rintro ⟨ha, hb⟩
        rw [ha, hb]
    rw [he, and_right_comm, ht]
    have hd : leftEnd μ (s ++ [b]) = leftEnd μ s +
        if b then μ.val (s ++ [false]) else 0 := by
      simp only [leftEnd, List.reverseRec_concat]
    rw [hd]
    have hs := μ.property.2.2 s
    have hf := μ.property.1 (s ++ [false])
    have hg := μ.property.1 (s ++ [true])
    have hw : (leftEnd μ s ≤ t ∧ t < leftEnd μ s + μ.val s) → walk μ t s.length = s :=
      fun h => (branch_walk μ t s.length).symm.trans (ht.mpr h).1
    have hi (h : leftEnd μ s ≤ t ∧ t < leftEnd μ s + μ.val s) :
        branch μ t s.length = decide (leftEnd μ s + μ.val (s ++ [false]) ≤ t) := by
      simp only [branch, splitAt, hw h]
    cases b <;> simp only [Bool.false_eq_true, ite_false, ite_true, add_zero] <;>
      constructor
    all_goals
      first
      | rintro ⟨h : _ ∧ _, hbit⟩
        rw [hi h] at hbit
        simp only [decide_eq_true_eq, decide_eq_false_iff_not, not_le] at hbit
        constructor <;> linarith [h.1, h.2]
      | intro h
        have h' : leftEnd μ s ≤ t ∧ t < leftEnd μ s + μ.val s := by
          constructor <;> linarith [h.1, h.2]
        refine ⟨h', ?_⟩
        rw [hi h']
        simp only [decide_eq_true_eq, decide_eq_false_iff_not, not_le]
        linarith [h.1, h.2]

/-- The Borel probability measure realized by a binary cylinder code. -/
@[no_expose] def coded : Measure (ℕ → Bool) := (volume.restrict (Ico (0 : ℝ) 1)).map (branch μ)

theorem coded_cell (s : List Bool) : coded μ (cell s) = ENNReal.ofReal (μ.val s) := by
  rw [coded, Measure.map_apply (branch_measurable μ) (cell_measurable s),
    Measure.restrict_apply ((branch_measurable μ) (cell_measurable s)),
    preimage_branch, Real.volume_Ico, add_sub_cancel_left]

instance : IsProbabilityMeasure (coded μ) where
  measure_univ := by
    have h : cell [] = univ := by ext; simp only [cell, List.length_nil, Fin.getElem_fin,
        IsEmpty.forall_iff, ofPred_true, mem_univ]
    rw [← h, coded_cell, μ.property.2.1, ENNReal.ofReal_one]

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_012

-- Source: TbeOp0568/TV.lean
section _Consolidated_013

/-!
# Measurability of variation

Finite cylinder sums and their bounded supremum are measurable on pairs
of measurable families of codes.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory

theorem tvk_nonneg (k : ℕ) (μ ν : CantorProbMeasure) : 0 ≤ tvk k μ ν :=
  Finset.sum_nonneg fun _ _ => abs_nonneg _

theorem tv_nonneg (μ ν : CantorProbMeasure) : 0 ≤ tv μ ν :=
  (tvk_nonneg 0 μ ν).trans (tvk_le 0 μ ν)

variable {Ω : Type} [MeasurableSpace Ω] {f g : Ω → CantorProbMeasure}

theorem measurable_tvk (k : ℕ) (hf : ∀ s, Measurable (fun x => (f x).val s))
    (hg : ∀ s, Measurable (fun x => (g x).val s)) :
    Measurable (fun x => tvk k (f x) (g x)) :=
  Finset.measurable_fun_sum _ fun s _ =>
    continuous_abs.measurable.comp ((hf (List.ofFn s)).sub (hg (List.ofFn s)))

theorem measurable_tv (hf : ∀ s, Measurable (fun x => (f x).val s))
    (hg : ∀ s, Measurable (fun x => (g x).val s)) :
    Measurable (fun x => tv (f x) (g x)) := by
  unfold tv
  exact .iSup fun k => measurable_tvk k hf hg

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_013

-- Source: TbeOp3454.lean
section _Consolidated_014

/-!
# Nagata's question on hereditarily closure-preserving ball families

We prove that not every metrizable space admits a compatible metric whose unindexed family of open
`ε`-balls is hereditarily closure-preserving for every `ε > 0`. The witness is the space
`ℓ^∞ = ℕ →ᵇ ℝ` of bounded real sequences with the supremum metric: it is connected, has at least two
points, and is not separable (the indicator functions of the subsets of `ℕ` are uncountably many
points at pairwise distance `1`). Every compatible metric induces the same topology, so by
`separableSpace_of_isHereditarilyClosurePreserving` no compatible metric has the required property.

Nagata's question, as quoted in Yun Ziqiu and H. J. K. Junnila, 'On a special metric', Houston J.
Math. 26 (2000), 877–882, p. 877, was answered negatively there (Corollary 2.3, p. 880) with the
hedgehog J((2^𝔠)^+), using the Erdős–Rado theorem and a result of Burke, Engelking and Lutzer. Here
we use instead the nonseparable connected space ℓ^∞ and a direct argument: point-finiteness of the
distinct ε-balls, star-finiteness by symmetry of the metric, and countability by connectedness. The
ℓ^∞ witness and this argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. The step from point-finiteness to
star-finiteness is a variant of Lemma 1.1 of Z. Balogh and G. Gruenhage, 'When the collection of
ε-balls is locally finite', Topology Appl. 124 (2002), 445–450, who also note that no metrizable
space with a non-separable component admits a metric whose ε-ball families are all locally finite
(read in an author's preprint copy). Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric TopologicalSpace BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3454

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open scoped Classical in
/-- The indicator function of a set of natural numbers, as a point of `ℓ^∞ = ℕ →ᵇ ℝ`. -/
noncomputable def indicatorPoint (S : Set ℕ) : ℕ →ᵇ ℝ :=
  mkOfDiscrete (fun n => if n ∈ S then (1 : ℝ) else 0) 1 fun x y => by
    split_ifs <;> simp

/-- Indicator functions of distinct sets are at distance at least `1`. -/
theorem one_le_dist_indicatorPoint {S T : Set ℕ} (h : S ≠ T) :
    1 ≤ dist (indicatorPoint S) (indicatorPoint T) := by
  obtain ⟨n, hn⟩ : ∃ n, ¬ (n ∈ S ↔ n ∈ T) := by
    by_contra! H
    exact h (Set.ext H)
  refine le_trans ?_ (dist_coe_le_dist n)
  by_cases hS : n ∈ S
  · have hT : n ∉ T := fun hT => hn ⟨fun _ => hT, fun _ => hS⟩
    simp only [indicatorPoint, mkOfDiscrete_apply, hS, ↓reduceIte, hT, dist_zero_right, norm_one,
        Std.le_refl]
  · have hT : n ∈ T := by tauto
    simp only [indicatorPoint, mkOfDiscrete_apply, hS, ↓reduceIte, hT, dist_zero, norm_one,
        Std.le_refl]

/-- The space `ℓ^∞ = ℕ →ᵇ ℝ` is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace (ℕ →ᵇ ℝ) := by
  intro hsep
  have hc : Countable (Set ℕ) := by
    refine Pairwise.countable_of_isOpen_disjoint (s := fun S => ball (indicatorPoint S) (1 / 2))
      ?_ (fun _ => isOpen_ball) (fun _ => nonempty_ball.2 (by norm_num))
    intro S T hST
    refine Set.disjoint_left.2 fun z hzS hzT => ?_
    have h1 := one_le_dist_indicatorPoint hST
    have h2 := dist_triangle_right (indicatorPoint S) (indicatorPoint T) z
    rw [mem_ball, dist_comm] at hzS hzT
    linarith
  obtain ⟨f, hf⟩ := hc.exists_injective_nat
  exact Function.cantor_injective f hf

/-- The space `ℓ^∞ = ℕ →ᵇ ℝ` is connected. -/
theorem connectedSpace : ConnectedSpace (ℕ →ᵇ ℝ) :=
  haveI := IsTopologicalAddGroup.pathConnectedSpace (E := ℕ →ᵇ ℝ)
  inferInstance

/-- The space `ℓ^∞ = ℕ →ᵇ ℝ` has at least two points. -/
theorem nontrivial : Nontrivial (ℕ →ᵇ ℝ) :=
  nontrivial_of_ne (indicatorPoint ∅) (indicatorPoint univ) fun h => by
    have := one_le_dist_indicatorPoint empty_ne_univ
    rw [h, dist_self] at this
    norm_num at this

/-- Transport of `separableSpace_of_isHereditarilyClosurePreserving` to a metric inducing a
given topology. -/
theorem separableSpace_of_metric {X : Type*} [t : TopologicalSpace X] [ConnectedSpace X]
    [Nontrivial X] (m : MetricSpace X) (hm : m.toUniformSpace.toTopologicalSpace = t)
    (h : ∀ ε : ℝ, 0 < ε → IsHereditarilyClosurePreserving
      (fun U : {U : Set X | ∃ x : X, U = @Metric.ball X m.toPseudoMetricSpace x ε} => U.val)) :
    SeparableSpace X := by
  subst hm
  exact separableSpace_of_isHereditarilyClosurePreserving h

/-- **Nagata's question has a negative answer**: the space `ℓ^∞ = ℕ →ᵇ ℝ` admits no compatible
metric whose unindexed family of open `ε`-balls is hereditarily closure-preserving for every
`ε > 0`. -/
theorem disproved : ¬ NagataMetricHereditarilyClosurePreservingBalls := by
  intro H
  obtain ⟨m, hm, hball⟩ := H (ℕ →ᵇ ℝ) inferInstance
  have := connectedSpace
  have := nontrivial
  exact not_separableSpace (separableSpace_of_metric m hm hball)

end TopologyByExample.OpenProblems.Solutions.TbeOp3454

end
end _Consolidated_014

-- Source: TbeOp0284/Null.lean
section _Consolidated_015

/-!
# A positive set that is both meagre and null

In the spirit of Rosłanowski and Shelah, *Norms on possibilities II*, Claim 3.2.2,
repeat one block length often enough to make the total cost of allowed words
arbitrarily small. Use disjoint coordinates at successive lengths. The finite
covers are padded with a geometric tail to give the precise sum in TBE-OP-0284.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

/-- The cylinder-cover condition used in the question. -/
def Cheap (A : Set X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ (F : ℕ → Finset ℕ) (c : ℕ → X),
    A ⊆ ⋃ n, {x : X | ∀ i ∈ F n, x i = c n i} ∧
    ∃ S : ℝ, HasSum (fun n ↦ (2 : ℝ)⁻¹ ^ (F n).card) S ∧ S < ε

/-- Pad a finite cover of cost less than half the budget by a geometric tail. -/
private theorem padded {A : Set X} {ε : ℝ} (hε : 0 < ε)
    {I : Type} [Fintype I] (s : Finset ℕ) (v : I → X)
    (hcov : ∀ x ∈ A, ∃ i, ∀ k ∈ s, x k = v i k)
    (hcost : (Fintype.card I : ℝ) * (2 : ℝ)⁻¹ ^ s.card < ε / 2) :
    ∃ (F : ℕ → Finset ℕ) (c : ℕ → X),
      A ⊆ ⋃ n, {x : X | ∀ i ∈ F n, x i = c n i} ∧
      ∃ S : ℝ, HasSum (fun n ↦ (2 : ℝ)⁻¹ ^ (F n).card) S ∧ S < ε := by
  classical
  let r := (2 : ℝ)⁻¹
  obtain ⟨L, hL⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 4 by positivity)
    (show r < 1 by norm_num [r])
  let K := Fintype.card I
  let F (n : ℕ) := if n < K then s else Finset.range (L + (n - K))
  let c (n : ℕ) := if hn : n < K then v ((Fintype.equivFin I).symm ⟨n, hn⟩)
    else fun _ ↦ false
  refine ⟨F, c, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi⟩ := hcov x hx
    let m := Fintype.equivFin I i
    refine mem_iUnion.2 ⟨m.val, ?_⟩
    have hm : m.val < K := m.isLt
    change ∀ k ∈ F m.val, x k = c m.val k
    simp only [F, c, ite_eq_left hm, dite_eq_left hm, Fin.eta]
    simpa [m] using hi
  · let f (n : ℕ) := r ^ (F n).card
    have hsum : HasSum (fun n ↦ f (n + K)) (r ^ L * (1 - r)⁻¹) := by
      refine ((hasSum_geometric_of_lt_one (show 0 ≤ r by norm_num [r])
        (show r < 1 by norm_num [r])).mul_left (r ^ L)).congr_fun ?_
      intro n
      simp only [add_lt_iff_neg_right, not_lt_zero, ↓reduceIte, add_tsub_cancel_right,
          Finset.card_range, pow_add, f, F]
    have hhead : ∑ i ∈ Finset.range K, f i = (K : ℝ) * r ^ s.card := by
      calc
        _ = ∑ _ ∈ Finset.range K, r ^ s.card :=
          Finset.sum_congr rfl fun i hi ↦ by simp only [Finset.mem_range.1 hi, ↓reduceIte, f, F]
        _ = _ := by simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    refine ⟨_, (hasSum_nat_add_iff (f := f) K).1 hsum, ?_⟩
    have htail : r ^ L * (1 - r)⁻¹ < ε / 2 := by
      rw [show (1 - r)⁻¹ = 2 by norm_num [r]]
      linarith
    rw [hhead]
    exact (add_lt_add htail hcost).trans_eq (add_halves ε)

/-- The nonzero words on a single block. -/
private abbrev Good (m : ℕ) := {w : Fin m → Bool // w ≠ fun _ ↦ false}

private theorem count_words (m k : ℕ) :
    Fintype.card (Fin k → Good m) = (2 ^ m - 1) ^ k := by
  classical
  have h : Fintype.card (Good m) = 2 ^ m - 1 := by
    rw [show Fintype.card (Good m) = _ from
      Fintype.card_subtype_compl (fun w : Fin m → Bool ↦ w = fun _ ↦ false)]
    rw [Fintype.card_subtype_eq, Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
  rw [Fintype.card_fun, h, Fintype.card_fin]

/-- One row of independent blocks has the product cost. -/
private theorem row {A : Set X} {m k : ℕ} (slot : Fin k × Fin m → ℕ)
    (hi : Function.Injective slot)
    (hrow : ∀ x ∈ A, ∀ i, ∃ j, x (slot (i, j)) ≠ false) :
    ∃ (s : Finset ℕ) (v : (Fin k → Good m) → X),
      (∀ x ∈ A, ∃ i, ∀ a ∈ s, x a = v i a) ∧
      (Fintype.card (Fin k → Good m) : ℝ) * (2 : ℝ)⁻¹ ^ s.card =
        (((2 : ℝ) ^ m - 1) / 2 ^ m) ^ k := by
  classical
  let s := Finset.univ.image slot
  let v (w : Fin k → Good m) :=
    Function.extend slot (fun a ↦ (w a.1).val a.2) (fun _ ↦ false)
  refine ⟨s, v, ?_, ?_⟩
  · intro x hx
    have hn (i : Fin k) : (fun j ↦ x (slot (i, j))) ≠ fun _ ↦ false := by
      obtain ⟨j, h⟩ := hrow x hx i
      exact fun e ↦ h (congrFun e j)
    refine ⟨fun i ↦ ⟨_, hn i⟩, ?_⟩
    intro a ha
    obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 ha
    simp only [ne_eq, hi.extend_apply, Prod.mk.eta, v]
  · have hs : s.card = m * k := by
      simp only [Finset.card_image_of_injective _ hi, Finset.card_univ, Fintype.card_prod,
          Fintype.card_fin, Nat.mul_comm, s]
    rw [count_words, Nat.cast_pow, Nat.cast_sub Nat.one_le_two_pow, Nat.cast_one, Nat.cast_pow,
      Nat.cast_ofNat, hs, pow_mul, inv_pow, div_eq_mul_inv, mul_pow]

/-- An infinite supply of disjoint restrictions makes a pattern nowhere dense. -/
private theorem meagre (p : Pattern) [Infinite p.I] : IsMeagre p.body := by
  apply IsNowhereDense.isMeagre
  apply p.closed.isNowhereDense_iff.2
  apply Set.eq_empty_iff_forall_notMem.2
  intro x hx
  have hh := mem_interior_iff_mem_nhds.1 hx
  rw [nhds_pi, Filter.mem_pi'] at hh
  obtain ⟨s, t, ht, h⟩ := hh
  obtain ⟨i, hi⟩ := (p.touched s).exists_notMem
  have hd : Disjoint s (p.block i) := by
    by_contra hn
    exact hi hn
  let y : X := fun k ↦ if k ∈ p.block i then p.word i k else x k
  have hy : y ∈ p.body := by
    apply h
    intro k hk
    simpa [y, Finset.disjoint_left.1 hd hk] using mem_of_mem_nhds (ht k)
  obtain ⟨k, hk, hn⟩ := hy.2 i
  exact hn (by simp only [hk, ↓reduceIte, y])

/-- Choose a finite multiplicity of each block length so that its row alone
admits a cover of cost less than the corresponding geometric bound. -/
private theorem multiplicities :
    ∃ K : ℕ → ℕ, ∀ n, 0 < K n ∧
      (((2 : ℝ) ^ (n + 1) - 1) / 2 ^ (n + 1)) ^ K n < (2 : ℝ)⁻¹ ^ (n + 1) := by
  have h (n : ℕ) : ∃ k : ℕ, 0 < k ∧
      (((2 : ℝ) ^ (n + 1) - 1) / 2 ^ (n + 1)) ^ k < (2 : ℝ)⁻¹ ^ (n + 1) := by
    have hlt : ((2 : ℝ) ^ (n + 1) - 1) / 2 ^ (n + 1) < 1 :=
      (div_lt_one (by positivity)).2 (sub_lt_self _ zero_lt_one)
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one
      (show 0 < (2 : ℝ)⁻¹ ^ (n + 1) by positivity) hlt
    refine ⟨k, ?_, hk⟩
    by_contra! hzero
    rw [Nat.eq_zero_of_le_zero hzero, pow_zero] at hk
    exact (pow_lt_one₀ (by norm_num) (show (2 : ℝ)⁻¹ < 1 by norm_num)
      (Nat.succ_ne_zero n)).not_ge hk.le
  exact Classical.axiomOfChoice h

/-- A pattern positive in the constructed ideal and small in both classical ideals. -/
theorem witness : ∃ p : Pattern, IsMeagre p.body ∧ Cheap p.body := by
  classical
  obtain ⟨K, hk⟩ := multiplicities
  let I := Σ n, Fin (K n)
  let J := Σ i : I, Fin (i.1 + 1)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat J
  let D (i : I) := Finset.univ.image fun j ↦ e ⟨i, j⟩
  have hcard (i : I) : (D i).card = i.1 + 1 := by
    have hinj : Function.Injective (fun j ↦ e ⟨i, j⟩) :=
      fun _ _ h ↦ eq_of_heq (Sigma.mk.inj_iff.1 (he h)).2
    simp [D, Finset.card_image_of_injective _ hinj]
  have hsep : Pairwise (fun i j ↦ Disjoint (D i) (D j)) := by
    intro i j hne
    apply Finset.disjoint_left.2
    intro a ha hb
    obtain ⟨u, -, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨v, -, hv⟩ := Finset.mem_image.1 hb
    exact hne (Sigma.mk.inj_iff.1 (he hv.symm)).1
  have hgrow (n : ℕ) : {i | (D i).card ≤ n}.Finite := by
    refine ((finite_Iio n).sigma (t := fun m ↦ (Set.univ : Set (Fin (K m))))
      (fun _ _ ↦ finite_univ)).subset ?_
    intro i hi
    change (D i).card ≤ n at hi
    rw [hcard] at hi
    exact ⟨Nat.lt_of_succ_le hi, mem_univ _⟩
  let p : Pattern :=
    { stem := ∅
      bits := fun _ ↦ false
      I := I
      block := D
      word := fun _ _ ↦ false
      pos := fun i ↦ Finset.card_pos.1 (by rw [hcard]; exact Nat.succ_pos _)
      sep := hsep
      free := fun _ ↦ by simp only [Finset.disjoint_empty_left]
      grow := hgrow }
  have : Infinite p.I := Infinite.of_injective
    (fun n : ℕ ↦ (⟨n, ⟨0, (hk n).1⟩⟩ : I)) (fun _ _ h ↦ congrArg Sigma.fst h)
  refine ⟨p, meagre p, ?_⟩
  intro ε hε
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 2 by positivity)
    (show (2 : ℝ)⁻¹ < 1 by norm_num)
  let slot (t : Fin (K n) × Fin (n + 1)) := e ⟨⟨n, t.1⟩, t.2⟩
  have hslot : Function.Injective slot := by
    rintro ⟨i, j⟩ ⟨a, b⟩ h
    have hh := he h
    have hia : i = a := eq_of_heq (Sigma.mk.inj_iff.1 (Sigma.mk.inj_iff.1 hh).1).2
    subst a
    exact Prod.ext rfl (eq_of_heq (Sigma.mk.inj_iff.1 hh).2)
  have hr (x : X) (hx : x ∈ p.body) (i : Fin (K n)) :
      ∃ j, x (slot (i, j)) ≠ false := by
    obtain ⟨k, h, hne⟩ := hx.2 ⟨n, i⟩
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 h
    exact ⟨j, hne⟩
  obtain ⟨s, v, hcov, hcost⟩ := row slot hslot hr
  apply padded hε s v hcov
  rw [hcost]
  exact (hk n).2.trans_le ((pow_le_pow_of_le_one (by norm_num) (by norm_num)
    (Nat.le_succ n)).trans hn.le)

end TopologyByExample.OpenProblems.Solutions.TbeOp0284

end
end _Consolidated_015

-- Source: TbeOp0284/Symmetries.lean
section _Consolidated_016

/-!
# Kunen ideal symmetries

Transport patterns by coordinate permutations and individual bit bijections.
The inverse action lifts refinements even with nonunique pattern descriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

namespace Pattern

variable (σ : Equiv.Perm ℕ) (b : ℕ → Equiv.Perm Bool)

/-- Coordinate permutation followed by bit relabeling. -/
private def act (x : X) : X := fun k ↦ b k (x (σ k))

/-- Inverse action on a binary word. -/
private def back (x : X) : X := fun k ↦ (b (σ.symm k)).symm (x (σ.symm k))

private theorem back_act (x : X) : back σ b (act σ b x) = x := by
  ext k
  simp only [back, act, Equiv.apply_symm_apply, Equiv.symm_apply_apply]

private theorem act_back (x : X) : act σ b (back σ b x) = x := by
  ext k
  simp only [act, back, Equiv.symm_apply_apply, Equiv.apply_symm_apply]

private def pull (p : Pattern) : Pattern where
  stem := p.stem.image σ
  bits := back σ b p.bits
  I := p.I
  block i := (p.block i).image σ
  word i := back σ b (p.word i)
  pos i := (p.pos i).image _
  sep _ _ h := (Finset.disjoint_image σ.injective).2 (p.sep h)
  free i := (Finset.disjoint_image σ.injective).2 (p.free i)
  grow n := by
    simp only [Finset.card_image_of_injective _ σ.injective]
    exact p.grow n

private theorem pull_iff (p : Pattern) (x : X) :
    x ∈ (pull σ b p).body ↔ act σ b x ∈ p.body := by
  have he (y : X) (i : ℕ) : x (σ i) = back σ b y (σ i) ↔ act σ b x i = y i := by
    simp only [back, act, Equiv.symm_apply_apply, Equiv.eq_symm_apply]
  constructor
  · rintro ⟨hs, hb⟩
    refine ⟨fun i hi ↦ (he _ _).1 (hs _ (Finset.mem_image_of_mem _ hi)), ?_⟩
    intro i
    obtain ⟨k, hk, hn⟩ := hb i
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hk
    exact ⟨j, hj, mt (he _ _).2 hn⟩
  · rintro ⟨hs, hb⟩
    constructor
    · intro k hk
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hk
      exact (he _ _).2 (hs _ hj)
    · intro i
      obtain ⟨j, hj, hn⟩ := hb i
      exact ⟨σ j, Finset.mem_image_of_mem _ hj, mt (he _ _).1 hn⟩

/-- Pulling small sets back along the action preserves smallness. -/
private theorem invariant (A : Set X) (ha : A ∈ system.small) :
    act σ b ⁻¹' A ∈ system.small := by
  let u := pull σ.symm (fun k ↦ (b (σ.symm k)).symm)
  have hu (p : Pattern) (x : X) : x ∈ (u p).body ↔ back σ b x ∈ p.body :=
    pull_iff _ _ p x
  refine system.small_preimage (continuous_pi fun k ↦
    (continuous_of_discreteTopology (f := b k)).comp (continuous_apply (σ k))) u ?_ ?_ ?_ ha
  · intro p q h x hx
    exact (hu p x).2 (h ((hu q x).1 hx))
  · intro p q h
    refine ⟨pull σ b q, ?_, ?_⟩
    · intro x hx
      have hy := (hu p _).1 (h ((pull_iff σ b q x).1 hx))
      rwa [back_act] at hy
    · intro x hx
      have hy := (pull_iff σ b q _).1 ((hu _ x).1 hx)
      rwa [act_back] at hy
  · intro p x hx
    apply (hu p _).2
    rwa [back_act]

/-- Coordinate-permutation invariance in preimage form. -/
theorem permute (A : Set X) (ha : A ∈ system.small) :
    {x : X | x ∘ σ ∈ A} ∈ system.small :=
  invariant σ (fun _ ↦ Equiv.refl Bool) A ha

/-- Translation invariance in preimage form. -/
theorem translate (y : X) (A : Set X) (ha : A ∈ system.small) :
    {x : X | (fun i ↦ xor (x i) (y i)) ∈ A} ∈ system.small := by
  let c (i : ℕ) (a : Bool) := xor a (y i)
  have inv (i : ℕ) : Function.Involutive (c i) := by
    intro a
    simp only [Bool.bne_self_right, c]
  exact invariant (Equiv.refl ℕ) (fun i ↦ ⟨c i, c i, inv i, inv i⟩) A ha

end Pattern

end TopologyByExample.OpenProblems.Solutions.TbeOp0284

end
end _Consolidated_016

-- Source: TbeOp0568/Null.lean
section _Consolidated_017

/-!
# Null sets and equivalence of measure codes

Every open set splits into its minimal cylinders. We pad this decomposition
with cylinders of arbitrarily small total cost to obtain covers indexed by ℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory
open scoped ENNReal

/-- A minimal cylinder contained in an open set. -/
def firstInside (U : Set (ℕ → Bool)) (s : List Bool) : Prop :=
  cell s ⊆ U ∧ ∀ x ∈ cell s, ∀ k < s.length, ¬ PiNat.cylinder x k ⊆ U

theorem firstInside_exists {U : Set (ℕ → Bool)} (hU : IsOpen U) {x} (hx : x ∈ U) :
    ∃ s, firstInside U s ∧ x ∈ cell s := by
  classical
  have h : ∃ k, PiNat.cylinder x k ⊆ U := by
    obtain ⟨_, ⟨y, k, rfl⟩, hy, hk⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ => Bool)).exists_subset_of_mem_open hx hU
    exact ⟨k, (PiNat.mem_cylinder_iff_eq.mp hy).symm ▸ hk⟩
  refine ⟨word (Nat.find h) x, ?_, by rw [cell_word]; exact PiNat.self_mem_cylinder _ _⟩
  rw [firstInside, cell_word, word_length]
  refine ⟨Nat.find_spec h, fun y hy k hk => ?_⟩
  rw [PiNat.mem_cylinder_iff_eq.mp (PiNat.cylinder_anti x hk.le hy)]
  exact Nat.find_min h hk

theorem firstInside_disjoint {U : Set (ℕ → Bool)} {s t : List Bool}
    (hs : firstInside U s) (ht : firstInside U t) (hst : s ≠ t) :
    Disjoint (cell s) (cell t) := by
  refine disjoint_left.mpr fun x hx hy => ?_
  rcases lt_trichotomy s.length t.length with h | h | h
  · exact ht.2 x hy _ h ((cell_eq hx) ▸ hs.1)
  · apply hst
    exact (mem_cell.mp hx).symm.trans ((congrArg (fun n => word n x) h).trans (mem_cell.mp hy))
  · exact hs.2 x hx _ h ((cell_eq hy) ▸ ht.1)

variable (μ : CantorProbMeasure)

private theorem cheap (r : ℝ) (hr : 0 < r) : ∃ s, μ.val s ≤ r := by
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hr (show (1 / 2 : ℝ) < 1 by norm_num)
  suffices ∃ s, μ.val s ≤ (1 / 2 : ℝ) ^ k from
    this.imp fun _ h => h.trans hk.le
  clear hk
  induction k with
  | zero => exact ⟨[], by rw [μ.property.2.1, pow_zero]⟩
  | succ k ih =>
    obtain ⟨s, hs⟩ := ih
    rw [pow_succ]
    by_cases h : μ.val (s ++ [false]) ≤ (1 / 2 : ℝ) ^ k * (1 / 2)
    · exact ⟨_, h⟩
    · exact ⟨s ++ [true], by linarith [μ.property.2.2 s]⟩

private theorem cheap_cover {U : Set (ℕ → Bool)} (hU : IsOpen U) {ε : ℝ} (hε : 0 < ε)
    (hμ : coded μ U < ENNReal.ofReal (ε / 2)) :
    ∃ s : ℕ → List Bool, U ⊆ ⋃ n, cell (s n) ∧
      (∑' n, ENNReal.ofReal (μ.val (s n))) < ENNReal.ofReal ε := by
  classical
  let := Denumerable.ofEncodableOfInfinite (List Bool)
  let e := (Denumerable.eqv (List Bool)).symm
  obtain ⟨δ, hd, hb⟩ := ENNReal.exists_pos_sum_of_countable
    (show ENNReal.ofReal (ε / 2) ≠ 0 by positivity) ℕ
  choose a ha using fun i => cheap μ (δ i) (hd i)
  let s := fun i => if firstInside U (e i) then e i else a i
  let V := fun i => if firstInside U (e i) then cell (e i) else ∅
  have hm (i) : MeasurableSet (V i) := by
    unfold V
    split
    · exact cell_measurable _
    · exact MeasurableSet.empty
  have hv : Pairwise (Disjoint on V) := by
    intro i j hij
    change Disjoint (V i) (V j)
    by_cases hi : firstInside U (e i)
    · by_cases hj : firstInside U (e j)
      · simpa [V, hi, hj] using firstInside_disjoint hi hj (e.injective.ne hij)
      · simp [V, hj]
    · simp only [hi, ↓reduceIte, empty_disjoint, V]
  have hu : (⋃ i, V i) ⊆ U := by
    refine iUnion_subset fun i => ?_
    unfold V
    split
    · rename_i h
      exact h.1
    · exact empty_subset U
  refine ⟨s, ?_, ?_⟩
  · intro x hx
    obtain ⟨t, ht, hy⟩ := firstInside_exists hU hx
    obtain ⟨i, rfl⟩ := e.surjective t
    exact mem_iUnion.mpr ⟨i, by simpa only [ht, ↓reduceIte, s] using hy⟩
  · calc
      _ ≤ ∑' n, (coded μ (V n) + (δ n : ℝ≥0∞)) := by
        refine tsum_le_tsum fun n => ?_
        by_cases hn : firstInside U (e n)
        · simp only [hn, ↓reduceIte, coded_cell, self_le_add_right, s, V]
        · simpa only [hn, ↓reduceIte, measure_empty, zero_add, ENNReal.ofReal_le_coe,
            ENNReal.ofReal_coe_nnreal, s, V] using ENNReal.ofReal_le_ofReal (ha n)
      _ = coded μ (⋃ i, V i) + ∑' n, (δ n : ℝ≥0∞) := by
        rw [tsum_add, measure_iUnion hv hm]
      _ < ENNReal.ofReal (ε / 2) + ENNReal.ofReal (ε / 2) :=
        ENNReal.add_lt_add ((measure_mono hu).trans_lt hμ) hb
      _ = ENNReal.ofReal ε := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity), add_halves]

/-- The countable-cover null test in the question. -/
def codeNull (A : Set (ℕ → Bool)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ s : ℕ → List Bool,
    A ⊆ ⋃ n, cell (s n) ∧ ∃ S : ℝ, HasSum (fun n => μ.val (s n)) S ∧ S < ε

/-- The null test is equivalent to outer measure zero, even for arbitrary sets. -/
theorem codeNull_iff (A : Set (ℕ → Bool)) : codeNull μ A ↔ coded μ A = 0 := by
  constructor
  · intro h
    by_contra! hA
    obtain ⟨ε, _, hε, hk⟩ := ENNReal.lt_iff_exists_real_btwn.mp (pos_of_ne_zero hA)
    obtain ⟨s, hs, S, hsum, hlt⟩ := h ε (ENNReal.ofReal_pos.mp hε)
    refine hk.not_ge ((measure_mono hs).trans ((measure_iUnion_le _).trans ?_))
    simp_rw [coded_cell]
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun _ => μ.property.1 _) hsum.summable, hsum.tsum_eq]
    exact ENNReal.ofReal_le_ofReal hlt.le
  · intro h ε hε
    obtain ⟨U, hu, hU, hm⟩ := A.exists_isOpen_lt_of_lt (μ := coded μ)
      (ENNReal.ofReal (ε / 2)) (by rw [h]; positivity)
    obtain ⟨s, hs, hb⟩ := cheap_cover μ hU hε hm
    refine ⟨s, hu.trans hs, _, ?_, ENNReal.toReal_lt_of_lt_ofReal hb⟩
    rw [ENNReal.tsum_toReal_eq (fun _ => ENNReal.ofReal_ne_top)]
    simpa only [ENNReal.toReal_ofReal (μ.property.1 _)] using
      ENNReal.hasSum_toReal (hb.trans_le le_top).ne

/-- Mutual absolute continuity of the realized probabilities is exactly the target relation. -/
theorem equivMeasure_iff (ν : CantorProbMeasure) :
    EquivMeasure μ ν ↔ coded μ ≪ coded ν ∧ coded ν ≪ coded μ := by
  change (∀ A, codeNull μ A ↔ codeNull ν A) ↔ _
  simp_rw [codeNull_iff]
  exact ⟨fun h => ⟨fun {_} => (h _).mpr, fun {_} => (h _).mp⟩,
    fun h _ => ⟨fun hs => h.2 hs, fun hs => h.1 hs⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_017

-- Source: TbeOp0568/HellingerLevel.lean
section _Consolidated_018

/-!
# Block inequality for Hellinger and variation distances

Following the square-root embedding in Wang’s comparison of benchmark
equivalence relations, apply the scalar block estimate to each coordinate of
the square-root densities. Both estimates can be made at finite cylinder levels.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory Finset
open scoped BigOperators

private def hd (k : ℕ) (μ ν : CantorProbMeasure) : ℝ :=
  ∑ s : Fin k → Bool, (√(μ.val (List.ofFn s)) - √(ν.val (List.ofFn s))) ^ 2

private theorem hd_le (k : ℕ) (μ ν : CantorProbMeasure) : hd k μ ν ≤ tv μ ν := by
  refine le_trans (Finset.sum_le_sum fun s _ => ?_) (tvk_le k μ ν)
  let x := μ.val (List.ofFn s)
  let y := ν.val (List.ofFn s)
  change (√x - √y) ^ 2 ≤ |x - y|
  have hx : (√x) ^ 2 = x := Real.sq_sqrt (μ.property.1 _)
  have hy : (√y) ^ 2 = y := Real.sq_sqrt (ν.property.1 _)
  rcases le_total (√x) (√y) with h | h
  · nlinarith [neg_le_abs (x - y), mul_le_mul_of_nonneg_left h (Real.sqrt_nonneg x)]
  · nlinarith [le_abs_self (x - y), mul_le_mul_of_nonneg_left h (Real.sqrt_nonneg y)]

private theorem tvk_sq (k : ℕ) (μ ν : CantorProbMeasure) :
    (tvk k μ ν) ^ 2 ≤ 4 * hd k μ ν := by
  let a := fun s : Fin k → Bool => √(μ.val (List.ofFn s))
  let b := fun s : Fin k → Bool => √(ν.val (List.ofFn s))
  have ha (s) : a s ^ 2 = μ.val (List.ofFn s) := Real.sq_sqrt (μ.property.1 _)
  have hb (s) : b s ^ 2 = ν.val (List.ofFn s) := Real.sq_sqrt (ν.property.1 _)
  have he : tvk k μ ν = ∑ s, (a s + b s) * |a s - b s| := by
    refine sum_congr rfl fun s _ => ?_
    rw [← ha s, ← hb s, sq_sub_sq, abs_mul, abs_of_nonneg (a := a s + b s)]
    exact add_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
  have hs : (∑ s, (a s + b s) ^ 2) ≤ 4 := by
    calc
      _ ≤ ∑ s : Fin k → Bool, 2 * (μ.val (List.ofFn s) + ν.val (List.ofFn s)) := by
        refine sum_le_sum fun s _ => ?_
        nlinarith [sq_nonneg (a s - b s), ha s, hb s]
      _ = 4 := by rw [← mul_sum, sum_add_distrib, level_sum, level_sum]; norm_num
  rw [he]
  have h := sum_mul_sq_le_sq_mul_sq univ (fun s => a s + b s) (fun s => |a s - b s|)
  simp only [sq_abs] at h
  exact h.trans (mul_le_mul_of_nonneg_right hs (sum_nonneg fun _ _ => sq_nonneg _))

/-- Average variation bound on one block at finite cylinder level. -/
theorem tvk_block {m : ℕ} [NeZero m] (hm : Even m) (f : Block m → CantorProbMeasure)
    (k : ℕ) :
    (𝔼 j : Fin (m ^ 2), 𝔼 x, (tvk k (f x) (f (x + half j))) ^ 2) ≤
      10 * (𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x, tv (f (x + basic u)) (f (x + basic v))) := by
  have h : (𝔼 j : Fin (m ^ 2), 𝔼 x, hd k (f x) (f (x + half j))) ≤
      (5 / 2 : ℝ) * (𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x,
        hd k (f (x + basic u)) (f (x + basic v))) := by
    unfold hd
    simp_rw [expect_sum_comm]
    rw [mul_sum]
    exact sum_le_sum fun s _ => block_bound hm (fun x => √((f x).val (List.ofFn s)))
  have h1 : (𝔼 j : Fin (m ^ 2), 𝔼 x, (tvk k (f x) (f (x + half j))) ^ 2) ≤
      𝔼 j : Fin (m ^ 2), 𝔼 x, 4 * hd k (f x) (f (x + half j)) :=
    expect_le_expect fun _ _ => expect_le_expect fun _ _ => tvk_sq _ _ _
  simp_rw [← mul_expect] at h1
  have h2 : (𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x,
      hd k (f (x + basic u)) (f (x + basic v))) ≤
      𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x, tv (f (x + basic u)) (f (x + basic v)) :=
    expect_le_expect fun _ _ =>
      expect_le_expect fun _ _ => expect_le_expect fun _ _ => hd_le _ _ _
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_018

-- Source: TbeOp0284.lean
section _Consolidated_019

/-!
# An invariant ccc Borel-generated ideal answering Kunen's problem

TBE-OP-0284 has a negative answer. See A. Rosłanowski and S. Shelah, *Norms on
possibilities II: More ccc ideals on 2^ω*, J. Appl. Anal. 3 (1997), arXiv:math/9703222,
Problem 0.1, Definition 0.2, Conclusion 3.2 and §§3–4.

We use a direct construction for the permutation and translation version in the
statement. Conditions forbid one word on each of a family of disjoint finite blocks.
Hall's theorem gives a countable union of linked families. Countably many cofinal
requirements on refining sequences define the ideal, and one condition is both
nowhere dense and covered by cylinders of arbitrarily small total cost.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

/-- TBE-OP-0284. The block ideal differs from the meagre ideal, the null ideal
and their intersection. -/
theorem disproved : ¬ KunenInvariantCccBorelIdealClassification := by
  intro h
  let S := Pattern.system
  obtain ⟨p, hm, hn⟩ := witness
  apply S.body_positive p
  rcases h S.small S.empty_small S.univ_positive S.singleton_small S.small_mono
      S.small_iUnion S.small_hull Pattern.permute Pattern.translate S.quotient_ccc with
    he | ⟨N, hN, he | he⟩
  · rw [he]
    exact hm
  · rw [he]
    exact (hN _).2 hn
  · rw [he]
    exact ⟨hm, (hN _).2 hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0284

end
end _Consolidated_019

-- Source: TbeOp0568/Density.lean
section _Consolidated_020

/-!
# Separable families of probabilities dominated by one reference measure

The variation of the cylinder weights is bounded by the L¹ distance
between the Radon–Nikodym derivatives of the corresponding probabilities.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory
open scoped ENNReal

/-- The level-k partition covers Cantor space. -/
theorem level_cover (k : ℕ) : (⋃ s : Fin k → Bool, cell (List.ofFn s)) = univ := by
  apply eq_univ_of_forall
  intro x
  refine mem_iUnion.mpr ⟨fun i => x i.val, ?_⟩
  exact mem_cell.mpr (by rw [List.length_ofFn]; rfl)

/-- Distinct words on a common level have disjoint cylinders. -/
theorem level_disjoint (k : ℕ) :
    Pairwise (Disjoint on fun s : Fin k → Bool => cell (List.ofFn s)) := by
  intro s t hst
  refine disjoint_left.mpr fun x hx hy => hst (List.ofFn_injective ?_)
  have hs := mem_cell.mp hx
  have ht := mem_cell.mp hy
  rw [List.length_ofFn] at hs ht
  exact hs.symm.trans ht

variable (μ : CantorProbMeasure)

private def density (ν : CantorProbMeasure) : Lp ℝ 1 (coded μ) :=
  Integrable.toL1 (fun x => ((coded ν).rnDeriv (coded μ) x).toReal)
    Measure.integrable_toReal_rnDeriv

private theorem integral_density (ν : CantorProbMeasure) (h : coded ν ≪ coded μ)
    (s : List Bool) : ∫ x in cell s, density μ ν x ∂coded μ = ν.val s := by
  have he := Measure.setIntegral_toReal_rnDeriv h (cell s)
  rw [measureReal_def, coded_cell, ENNReal.toReal_ofReal (ν.property.1 _)] at he
  refine Eq.trans (integral_congr_ae (ae_restrict_of_ae ?_)) he
  exact Integrable.coeFn_toL1 _

private theorem tv_le_dist (ν ξ : CantorProbMeasure) (hn : coded ν ≪ coded μ)
    (hx : coded ξ ≪ coded μ) :
    tv ν ξ ≤ dist (density μ ν) (density μ ξ) := by
  refine ciSup_le fun k => ?_
  let f := density μ ν - density μ ξ
  have hf := (L1.integrable_coeFn f).norm
  rw [dist_eq_norm, L1.norm_eq_integral_norm]
  change tvk k ν ξ ≤ ∫ x, ‖f x‖ ∂coded μ
  rw [← setIntegral_univ, ← level_cover k, integral_iUnion_fintype
    (fun _ => cell_measurable _) (level_disjoint k) (fun _ => hf.integrableOn)]
  refine Finset.sum_le_sum fun s _ => ?_
  rw [← integral_density μ ν hn, ← integral_density μ ξ hx, ← integral_sub
    (L1.integrable_coeFn _).integrableOn (L1.integrable_coeFn _).integrableOn]
  have he := Lp.coeFn_sub (density μ ν) (density μ ξ)
  rw [← Real.norm_eq_abs]
  erw [← integral_congr_ae (ae_restrict_of_ae he)]
  exact norm_integral_le_integral_norm _

/-- Each equivalence class of measures is separable for variation. -/
theorem tv_dense :
    ∃ f : ℕ → CantorProbMeasure, ∀ ν, EquivMeasure μ ν →
      ∀ ε : ℝ, 0 < ε → ∃ n, tv ν (f n) < ε := by
  let A := {ν : CantorProbMeasure // coded ν ≪ coded μ}
  have : Nonempty A := ⟨μ, Measure.AbsolutelyContinuous.rfl⟩
  let d : A → Lp ℝ 1 (coded μ) := fun ν => density μ ν.val
  let S := range d
  have : Fact ((1 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.one_ne_top⟩
  choose a ha using fun n => (denseSeq S n).property
  refine ⟨fun n => (a n).val, fun ν h ε hε => ?_⟩
  have hν := ((equivMeasure_iff μ ν).mp h).2
  let b : A := ⟨ν, hν⟩
  obtain ⟨n, hn⟩ := (denseRange_denseSeq S).exists_dist_lt ⟨d b, mem_range_self b⟩ hε
  refine ⟨n, (tv_le_dist μ ν (a n).val hν (a n).property).trans_lt ?_⟩
  change dist (d b) (d (a n)) < ε
  rw [ha n]
  exact hn

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_020

-- Source: TbeOp0568/Hellinger.lean
section _Consolidated_021

/-!
# Variation under cyclic translations

Integrate the finite Hellinger bound and use translation invariance to remove
the average over the block. Dominated convergence passes from finite cylinder
partitions to variation on Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory Finset
open scoped BigOperators

variable {Ω : Type} [AddCommGroup Ω] [MeasurableSpace Ω] [MeasurableAdd Ω]
variable (P : Measure Ω) [IsProbabilityMeasure P] [P.IsAddRightInvariant]

omit [AddCommGroup Ω] [MeasurableAdd Ω] [P.IsAddRightInvariant] [IsProbabilityMeasure P] in
private theorem mean_int {ι : Type} [Fintype ι] {f : ι → Ω → ℝ}
    (hf : ∀ i, Integrable (f i) P) :
    Integrable (fun x => 𝔼 i, f i x) P ∧
      (∫ x, 𝔼 i, f i x ∂P) = 𝔼 i, ∫ x, f i x ∂P := by
  simp only [Fintype.expect_eq_sum_div_card]
  refine ⟨(integrable_finsetSum _ (fun i _ => hf i)).div_const _, ?_⟩
  rw [integral_div, integral_finsetSum univ (fun i _ => hf i)]

omit [AddCommGroup Ω] [MeasurableAdd Ω] [P.IsAddRightInvariant] in
private theorem sq_integral {f : Ω → ℝ} (hf : Integrable f P)
    (hs : Integrable (fun x => (f x) ^ 2) P) :
    (∫ x, f x ∂P) ^ 2 ≤ ∫ x, (f x) ^ 2 ∂P := by
  let c := ∫ x, f x ∂P
  have h := integral_mono
    ((hf.const_mul (2 * c)).sub (integrable_const (c ^ 2))) hs
    (fun x => show 2 * c * f x - c ^ 2 ≤ f x ^ 2 by nlinarith [sq_nonneg (f x - c)])
  simp only [Pi.sub_apply, integral_sub (hf.const_mul (2 * c)) (integrable_const (c ^ 2)),
    integral_const_mul, integral_const, probReal_univ, one_smul, c] at h
  linarith

variable {m : ℕ} [NeZero m] (lift : Block m →+ Ω)

omit [IsProbabilityMeasure P] in
private theorem integrate_avg {ι κ ζ : Type} [Fintype ι] [Fintype κ] [Fintype ζ]
    (L : ι → Ω → ℝ) (R : κ → ζ → Ω → ℝ)
    (hL : ∀ j, Integrable (L j) P) (hR : ∀ u v, Integrable (R u v) P)
    (h : ∀ x, (𝔼 j, 𝔼 z, L j (x + lift z)) ≤
      10 * (𝔼 u, 𝔼 v, 𝔼 z, R u v (x + lift z))) :
    (𝔼 j, ∫ x, L j x ∂P) ≤ 10 * (𝔼 u, 𝔼 v, ∫ x, R u v x ∂P) := by
  let avg := fun (g : Ω → ℝ) (x : Ω) => 𝔼 z, g (x + lift z)
  have hm (g : Ω → ℝ) (hg : Integrable g P) :
      Integrable (avg g) P ∧ (∫ x, avg g x ∂P) = ∫ x, g x ∂P := by
    have hi (z : Block m) : Integrable (fun x => g (x + lift z)) P :=
      (measurePreserving_add_right P (lift z)).integrable_comp_of_integrable hg
    refine ⟨(mean_int P hi).1, (mean_int P hi).2.trans ?_⟩
    simp_rw [integral_add_right_eq_self g, Fintype.expect_const]
  have hl (j) := (hm _ (hL j)).1
  have hr (u v) := (hm _ (hR u v)).1
  have hr' (u) := (mean_int P (hr u)).1
  have hi := integral_mono (mean_int P hl).1 ((mean_int P hr').1.const_mul 10) h
  rw [(mean_int P hl).2, integral_const_mul, (mean_int P hr').2] at hi
  simp_rw [fun u => (mean_int P (hr u)).2, fun j => (hm _ (hL j)).2,
    fun u v => (hm _ (hR u v)).2] at hi
  exact hi

/-- A block contains a half-turn whose mean variation is controlled by the
expected discrepancy between two independent binary translations. -/
theorem tv_block_bound (hm : Even m) (lift : Block m →+ Ω)
    (f : Ω → CantorProbMeasure) (hf : ∀ s, Measurable (fun x => (f x).val s)) :
    ∃ j : Fin (m ^ 2), (∫ x, tv (f x) (f (x + lift (half j))) ∂P) ^ 2 ≤
      (10 : ℝ) * (𝔼 u : Bits m, 𝔼 v : Bits m,
        ∫ x, tv (f (x + lift (basic u))) (f (x + lift (basic v))) ∂P) := by
  let G := fun (j : Fin (m ^ 2)) (k : ℕ) (x : Ω) => tvk k (f x) (f (x + lift (half j)))
  let R := fun (u v : Bits m) (x : Ω) =>
    tv (f (x + lift (basic u))) (f (x + lift (basic v)))
  have hshift (z : Block m) (s) : Measurable (fun x => (f (x + lift z)).val s) :=
    (hf s).comp (measurable_add_const (lift z))
  have hR (u v) : Integrable (R u v) P := by
    apply Integrable.of_bound (measurable_tv (f := fun x => f (x + lift (basic u)))
      (g := fun x => f (x + lift (basic v))) (hshift _) (hshift _)).aestronglyMeasurable 2
    exact ae_of_all _ fun x => by
      rw [Real.norm_eq_abs, abs_of_nonneg (tv_nonneg _ _)]
      exact tv_le_two _ _
  have hG (j k) : Measurable (G j k) :=
    measurable_tvk k (g := fun x => f (x + lift (half j))) hf (hshift _)
  have hG2 (j k) (x : Ω) : ‖G j k x‖ ≤ 2 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (tvk_nonneg _ _ _)]
    exact tvk_le_two _ _ _
  have hb (k : ℕ) : (𝔼 j, (∫ x, G j k x ∂P) ^ 2) ≤
      10 * (𝔼 u, 𝔼 v, ∫ x, R u v x ∂P) := by
    have hi (j) : Integrable (G j k) P :=
      .of_bound (hG j k).aestronglyMeasurable 2 (ae_of_all _ (hG2 j k))
    have hi' (j) : Integrable (fun x => (G j k x) ^ 2) P := by
      apply Integrable.of_bound ((hG j k).pow_const 2).aestronglyMeasurable 4
      refine ae_of_all _ fun x => ?_
      rw [norm_pow]
      nlinarith [hG2 j k x, norm_nonneg (G j k x)]
    refine (expect_le_expect fun j _ => sq_integral P (hi j) (hi' j)).trans ?_
    refine integrate_avg P lift _ R hi' hR fun x => ?_
    simpa only [G, R, map_add, add_assoc] using tvk_block hm (fun z => f (x + lift z)) k
  have ht (j : Fin (m ^ 2)) : Tendsto (fun k => (∫ x, G j k x ∂P) ^ 2) atTop
      (𝓝 ((∫ x, tv (f x) (f (x + lift (half j))) ∂P) ^ 2)) := by
    refine (tendsto_integral_of_dominated_convergence (fun _ => (2 : ℝ))
      (fun k => (hG j k).aestronglyMeasurable) (integrable_const _)
      (fun k => ae_of_all _ (hG2 j k)) ?_).pow 2
    exact ae_of_all _ fun _ => tv_tendsto _ _
  suffices (𝔼 j, (∫ x, tv (f x) (f (x + lift (half j))) ∂P) ^ 2) ≤
      10 * (𝔼 u, 𝔼 v, ∫ x, R u v x ∂P) by
    obtain ⟨j, _, hj⟩ := exists_le_of_expect_le univ_nonempty this
    exact ⟨j, hj⟩
  refine le_of_tendsto ?_ (Eventually.of_forall (f := atTop) hb)
  simp only [Fintype.expect_eq_sum_div_card]
  exact (tendsto_finsetSum univ fun j _ => ht j).div_const _

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_021

-- Source: TbeOp0568/Variation.lean
section _Consolidated_022

/-!
# Variation limits and equivalence of codes

Regularity and the increasing approximation of an open set by finite levels
transfer null sets from a sequence of probabilities to its variation limit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory
open scoped ENNReal

variable (U : Set (ℕ → Bool))

open scoped Classical in
private def inside {k : ℕ} (s : Fin k → Bool) : Set (ℕ → Bool) :=
  if cell (List.ofFn s) ⊆ U then cell (List.ofFn s) else ∅

private def inner (k : ℕ) := {x | PiNat.cylinder x k ⊆ U}

private theorem inner_subset (k : ℕ) : inner U k ⊆ U :=
  fun x hx => hx (PiNat.self_mem_cylinder x k)

private theorem inner_mono : Monotone (inner U) :=
  fun _ _ h x hx => (PiNat.cylinder_anti x h).trans hx

private theorem inner_union (hU : IsOpen U) : (⋃ k, inner U k) = U := by
  refine Subset.antisymm (iUnion_subset (inner_subset U)) fun x hx => ?_
  obtain ⟨s, hs, h⟩ := firstInside_exists hU hx
  exact mem_iUnion.mpr ⟨s.length, show PiNat.cylinder x _ ⊆ U by rw [← cell_eq h]; exact hs.1⟩

private theorem inner_level (k : ℕ) :
    inner U k = ⋃ s : Fin k → Bool, inside U s := by
  classical
  ext x
  constructor
  · intro h
    refine mem_iUnion.mpr ⟨fun i => x i.val, ?_⟩
    change x ∈ (if cell (word k x) ⊆ U then cell (word k x) else ∅)
    change PiNat.cylinder x k ⊆ U at h
    rw [cell_word, ite_eq_left h]
    exact PiNat.self_mem_cylinder _ _
  · intro h
    obtain ⟨s, hs⟩ := mem_iUnion.mp h
    unfold inside at hs
    split at hs
    · rename_i hsub
      rw [cell_eq hs, List.length_ofFn] at hsub
      exact hsub
    · exact hs.elim

private theorem inner_le (k : ℕ) (μ ν : CantorProbMeasure) :
    (coded ν).real (inner U k) ≤ (coded μ).real U + tv μ ν := by
  have hd : Pairwise (Disjoint on fun s : Fin k → Bool => inside U s) := by
    intro s t hst
    change Disjoint (inside U s) (inside U t)
    unfold inside
    split_ifs <;> first | exact level_disjoint k hst | simp
  have hm (s : Fin k → Bool) : MeasurableSet (inside U s) := by
    unfold inside
    split
    · exact cell_measurable _
    · exact MeasurableSet.empty
  refine le_trans ?_ (add_le_add (measureReal_mono (inner_subset U k)) (tvk_le k μ ν))
  rw [inner_level, measureReal_iUnion_fintype hd hm, measureReal_iUnion_fintype hd hm,
    tvk, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun s _ => ?_
  unfold inside
  split
  · rw [measureReal_def, measureReal_def, coded_cell, coded_cell,
      ENNReal.toReal_ofReal (μ.property.1 _), ENNReal.toReal_ofReal (ν.property.1 _)]
    linarith [neg_le_abs (μ.val (List.ofFn s) - ν.val (List.ofFn s))]
  · simp only [measureReal_empty, zero_add, abs_nonneg]

/-- Variation controls discrepancies on open sets. -/
theorem open_le_tv (hU : IsOpen U) (μ ν : CantorProbMeasure) :
    coded ν U ≤ ENNReal.ofReal ((coded μ).real U + tv μ ν) := by
  rw [← congrArg (coded ν) (inner_union U hU), (inner_mono U).measure_iUnion]
  refine iSup_le fun k => ?_
  have h := inner_le U k μ ν
  exact (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top _ _)
    (measureReal_nonneg.trans h)).mpr h

private theorem limit_ac (μ ν : CantorProbMeasure) (f : ℕ → CantorProbMeasure)
    (hf : ∀ n, EquivMeasure μ (f n))
    (hv : Tendsto (fun n => tv (f n) ν) atTop (𝓝 0)) : coded ν ≪ coded μ := by
  intro A hA
  by_contra hn
  let ε := (coded ν).real A
  have hε : 0 < ε := ENNReal.toReal_pos hn (measure_ne_top _ _)
  obtain ⟨n, hn⟩ := (hv.eventually (gt_mem_nhds (half_pos hε))).exists
  have ha : coded (f n) A = 0 := ((equivMeasure_iff μ (f n)).mp (hf n)).2 hA
  obtain ⟨V, hAV, hV, hV'⟩ := A.exists_isOpen_lt_of_lt (μ := coded (f n))
    (ENNReal.ofReal (ε / 2)) (by rw [ha]; positivity)
  have hsmall : (coded (f n)).real V < ε / 2 := ENNReal.toReal_lt_of_lt_ofReal hV'
  have hlt : (coded (f n)).real V + tv (f n) ν < ε := by linarith
  have hbad := (measure_mono hAV).trans_lt
    ((open_le_tv V hV (f n) ν).trans_lt ((ENNReal.ofReal_lt_ofReal_iff hε).mpr hlt))
  exact (lt_irrefl ε) (ENNReal.toReal_lt_of_lt_ofReal hbad)

/-- Limits taken in both directions imply mutual absolute continuity. -/
theorem tv_limit_equiv (μ ν : CantorProbMeasure) (f g : ℕ → CantorProbMeasure)
    (hf : ∀ n, EquivMeasure μ (f n)) (hg : ∀ n, EquivMeasure ν (g n))
    (hfv : Tendsto (fun n => tv (f n) ν) atTop (𝓝 0))
    (hgv : Tendsto (fun n => tv (g n) μ) atTop (𝓝 0)) : EquivMeasure μ ν :=
  (equivMeasure_iff μ ν).mpr ⟨limit_ac ν μ g hg hgv, limit_ac μ ν f hf hfv⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_022

-- Source: TbeOp2150/Section2Main.lean
section _Consolidated_023

/-!
# A separable closed subspace of `ω*` that is not a retract of `βℕ`

Given a Simon system, the closure of its countable set of points is a nonempty, closed,
separable subspace of `βℕ \ ℕ` that is not a retract of `βℕ` (P. Simon, Trans. AMS 299 (1987),
§2). A retraction would give a map `n ↦ r n` from `ℕ` into this closure; the countably many
values that are not points form a nowhere dense family, and so do the values that are points by
property `kill5`, which contradicts continuity of the retraction (an argument of Szymański).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- Closure in the space of ultrafilters: every set of the point lies in a member. -/
theorem mem_closure_iff_ultrafilter {s : Set (Ultrafilter ℕ)} {u : Ultrafilter ℕ} :
    u ∈ closure s ↔ ∀ Q ∈ u, ∃ v ∈ s, Q ∈ v := by
  rw [ultrafilterBasis_is_basis.mem_closure_iff]
  constructor
  · intro h Q hQ
    obtain ⟨v, hv1, hv2⟩ := h _ ⟨Q, rfl⟩ hQ
    exact ⟨v, hv2, hv1⟩
  · rintro h _ ⟨Q, rfl⟩ hQ
    obtain ⟨v, hv1, hv2⟩ := h Q hQ
    exact ⟨v, hv2, hv1⟩

namespace SimonSystem

variable (S : SimonSystem)

/-- The set `Y` is the closure of the points. -/
theorem Y_eq : S.Y = closure (range S.x) := by
  ext u
  rw [mem_closure_iff_ultrafilter]
  simp only [Y, mem_ofPred_eq, exists_range_iff]

/-- The set `Y` is closed. -/
theorem isClosed_Y : IsClosed S.Y := S.Y_eq ▸ isClosed_closure

/-- Each point lies in `Y`. -/
theorem x_mem_Y (φ : List ℕ) : S.x φ ∈ S.Y := fun _ hQ ↦ ⟨φ, hQ⟩

/-- The closure of the points, as a subset of `βℕ \ ℕ`. -/
def F : Set BetaNatRemainder := {u | u.val ∈ S.Y}

/-- The points, as elements of `F`. -/
def xF (φ : List ℕ) : S.F := ⟨⟨S.x φ, S.x_free φ⟩, S.x_mem_Y φ⟩

/-- (Szymański) A map from `ℕ` into the ultrafilters which is continuous at the points in the
sense of `hR` cannot send a set of a point onto a nowhere dense family. -/
theorem szymanski (f : ℕ → Ultrafilter ℕ) (hR : ∀ φ, ∀ Q ∈ S.x φ, {n | Q ∈ f n} ∈ S.x φ)
    {T : Set ℕ} {ψ : List ℕ} (hT : T ∈ S.x ψ) (hND : S.ND (f '' T)) : False := by
  obtain ⟨ψ', Q', hQ'T, hQ', hv⟩ := hND ψ T hT
  obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hR ψ' Q' hQ') hQ')
  exact hv (f n) ⟨n, hQ'T hn2, rfl⟩ hn1

/-- A retraction onto `F` is, at each point, the limit of its values at the principal
ultrafilters. -/
theorem retract_lim (r : Ultrafilter ℕ → S.F) (hr : Continuous r)
    (hfix : ∀ x : S.F, r x.val.val = x) (φ : List ℕ) (Q : Set ℕ) (hQ : Q ∈ S.x φ) :
    {n | Q ∈ (r (pure n)).val.val} ∈ S.x φ := by
  have hO : IsOpen {w : S.F | Q ∈ w.val.val} :=
    (ultrafilter_isOpen_basic Q).preimage (continuous_subtypeVal.comp continuous_subtypeVal)
  have hmem : S.x φ ∈ r ⁻¹' {w : S.F | Q ∈ w.val.val} := by
    simp only [mem_preimage, mem_ofPred_eq]
    rw [show S.x φ = (S.xF φ).val.val from rfl, hfix]
    exact hQ
  obtain ⟨_, ⟨P, rfl⟩, hP, hPsub⟩ :=
    ultrafilterBasis_is_basis.mem_nhds_iff.mp ((hO.preimage hr).mem_nhds hmem)
  refine mem_of_superset hP fun n hn ↦ ?_
  exact hPsub (show P ∈ (pure n : Ultrafilter ℕ) from Ultrafilter.mem_pure.mpr hn)

/-- There is no retraction of `βℕ` onto `F`. -/
theorem no_retraction (r : Ultrafilter ℕ → S.F) (hr : Continuous r)
    (hfix : ∀ x : S.F, r x.val.val = x) : False := by
  classical
  let f : ℕ → Ultrafilter ℕ := fun n ↦ (r (pure n)).val.val
  have hR : ∀ φ, ∀ Q ∈ S.x φ, {n | Q ∈ f n} ∈ S.x φ := S.retract_lim r hr hfix
  let B : Set ℕ := {n | f n ∉ range S.x}
  by_cases hB : ∃ φ, B ∈ S.x φ
  · obtain ⟨φ, hφ⟩ := hB
    refine S.szymanski f hR hφ (S.nd_of_countable _
      ((countable_range f).mono (image_subset_range _ _)) ?_ ?_)
    · rintro _ ⟨n, hn, rfl⟩
      exact hn
    · rintro _ ⟨n, -, rfl⟩
      exact (r (pure n)).val.property
  · push Not at hB
    let g : ℕ → List ℕ := fun n ↦ if h : f n ∈ range S.x then h.choose else []
    have hg : ∀ n, n ∉ B → S.x (g n) = f n := fun n hn ↦ by
      have h : f n ∈ range S.x := not_not.mp hn
      simp only [g, h, ↓reduceDIte]
      exact h.choose_spec
    obtain ⟨T, n1, ⟨ψ, hT⟩, hk⟩ := S.kill5 g
    have hND := S.nd_of_sparse (S.x '' (g '' T)) (image_subset_range _ _) n1
      (fun φ hφ hy ↦ by
        obtain ⟨j, hj1, hj2⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hk φ hφ) hy)
        obtain ⟨χ, hχ, hχeq⟩ := hj2
        exact hj1 (S.x_injective hχeq ▸ hχ))
    refine S.szymanski f hR (T := T ∩ Bᶜ)
      (inter_mem hT (Ultrafilter.compl_mem_iff_notMem.mpr (hB ψ))) (hND.mono ?_)
    rintro _ ⟨n, ⟨hnT, hnB⟩, rfl⟩
    exact ⟨g n, ⟨n, hnT, rfl⟩, hg n hnB⟩

/-- A Simon system yields a nonempty closed separable subspace of `βℕ \ ℕ` which is not a
retract of `βℕ`. -/
theorem not_retract (S : SimonSystem) :
    EncyclopediaAndHandbook.ZfcSeparableClosedSubspaceOmegaStarNotRetract := by
  refine ⟨S.F, ⟨_, (S.xF []).property⟩, S.isClosed_Y.preimage continuous_subtypeVal, ?_,
    fun ⟨r, hr, hfix⟩ ↦ S.no_retraction r hr hfix⟩
  refine ⟨⟨range S.xF, countable_range _, fun p ↦ ?_⟩⟩
  have hind : IsInducing (Subtype.val ∘ Subtype.val : S.F → Ultrafilter ℕ) :=
    (⟨rfl⟩ : IsInducing (Subtype.val : BetaNatRemainder → Ultrafilter ℕ)).comp
      IsInducing.subtypeVal
  rw [hind.closure_eq_preimage_closure_image, mem_preimage, ← range_comp]
  exact S.Y_eq ▸ p.property

end SimonSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_023

-- Source: TbeOp0568/Translate.lean
section _Consolidated_024

/-!
# Translations of measurable families of probabilities

Scalar translation is continuous in mean. For countably many functions at once, a
subsequence converges almost everywhere. Apply this to the distances to a countable dense
set in one class of equivalent measures to obtain translation continuity in variation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open MeasureTheory
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

theorem tv_triangle (a b c : CantorProbMeasure) : tv a c ≤ tv a b + tv b c := by
  refine le_of_tendsto_of_tendsto (tv_tendsto a c)
    ((tv_tendsto a b).add (tv_tendsto b c)) (.of_forall fun k ↦ ?_)
  change tvk k a c ≤ tvk k a b + tvk k b c
  unfold tvk
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun _ _ ↦ abs_sub_le _ _ _

theorem tv_swap (a b : CantorProbMeasure) : tv a b = tv b a := by
  refine tendsto_nhds_unique (tv_tendsto a b) ((tv_tendsto b a).congr' ?_)
  exact .of_forall fun k ↦ Finset.sum_congr rfl fun _ _ ↦ abs_sub_comm _ _

theorem tv_norm_le (a b : CantorProbMeasure) : ‖tv a b‖ ≤ 2 := by
  rw [Real.norm_of_nonneg (tv_nonneg a b)]
  exact tv_le_two _ _

variable {G : Type} [MeasurableSpace G] {P : Measure G}

/-- Summability of expected absolute values gives pointwise summability almost everywhere. -/
theorem ae_sum_norm {f : ℕ → G → ℝ} (hf : ∀ n, Integrable (f n) P)
    (hs : Summable fun n ↦ ∫ x, ‖f n x‖ ∂P) :
    ∀ᵐ x ∂P, Summable fun n ↦ ‖f n x‖ := by
  apply summable_norm_of_tsum_eLpNorm_ne_top (p := 1) le_rfl
  have he (n : ℕ) : eLpNorm (f n) 1 P = ENNReal.ofReal (∫ x, ‖f n x‖ ∂P) := by
    rw [eLpNorm_one_eq_lintegral_eNorm (hf n).1, ofReal_integral_norm_eq_lintegral_eNorm (hf n)]
  simp only [he, ← ENNReal.ofReal_tsum_of_nonneg
    (fun n ↦ integral_nonneg fun x ↦ norm_nonneg (f n x)) hs]
  exact ENNReal.ofReal_ne_top

variable [AddCommGroup G] [TopologicalSpace G] [CompactSpace G] [T2Space G]
  [IsTopologicalAddGroup G] [BorelSpace G] [IsProbabilityMeasure P] [P.IsAddRightInvariant]
  [P.Regular]

omit [CompactSpace G] [T2Space G] [IsProbabilityMeasure P] [P.Regular] in
private lemma int_shift {f : G → ℝ} (hf : Integrable f P) (z : G) :
    Integrable (fun x ↦ f (x + z)) P :=
  ((measurePreserving_add_right P z).integrable_comp hf.1).mpr hf

omit [T2Space G] [P.IsAddRightInvariant] [P.Regular] in
private lemma continuous_shift {g : G → ℝ} (hg : Continuous g)
    {z : ℕ → G} {b : G} (hz : Tendsto z atTop (𝓝 b)) :
    Tendsto (fun n ↦ ∫ x, ‖g (x + z n) - g (x + b)‖ ∂P) atTop (𝓝 0) := by
  obtain ⟨C, hc⟩ := isCompact_univ.bddAbove_image hg.norm.continuousOn
  have hb (x) : ‖g x‖ ≤ C := hc (mem_image_of_mem _ (mem_univ x))
  rw [← integral_zero G ℝ (μ := P)]
  refine tendsto_integral_of_dominated_convergence (fun _ ↦ C + C)
    (fun n ↦ Continuous.aestronglyMeasurable (by fun_prop)) (integrable_const _)
    (fun n ↦ .of_forall fun x ↦ ?_) (.of_forall fun x ↦ ?_)
  · rw [norm_norm]
    exact norm_sub_le_of_le (hb _) (hb _)
  · exact tendsto_iff_norm_sub_tendsto_zero.mp
      ((hg.tendsto _).comp (tendsto_const_nhds.add hz))

private lemma scalar_shift {f : G → ℝ} (hf : Integrable f P)
    {z : ℕ → G} {b : G} (hz : Tendsto z atTop (𝓝 b)) :
    Tendsto (fun n ↦ ∫ x, ‖f (x + z n) - f (x + b)‖ ∂P) atTop (𝓝 0) := by
  refine tendsto_order.mpr ⟨fun _ h ↦ .of_forall fun _ ↦ h.trans_le
    (integral_nonneg fun _ ↦ norm_nonneg _), fun ε hε ↦ ?_⟩
  obtain ⟨g, -, he, hg, hgi⟩ :=
    hf.exists_hasCompactSupport_integral_sub_le (show 0 < ε / 4 by positivity)
  filter_upwards [((continuous_shift (P := P) hg hz).eventually
    (gt_mem_nhds (show (0 : ℝ) < ε / 2 by positivity)))] with n hn
  let F (u : G) := fun x ↦ ‖f (x + u) - g (x + u)‖
  let D := fun x ↦ ‖g (x + z n) - g (x + b)‖
  have hi (u) : Integrable (F u) P := ((int_shift hf u).sub (int_shift hgi u)).norm
  have hd : Integrable D P := ((int_shift hgi _).sub (int_shift hgi _)).norm
  have hb (u) : (∫ x, F u x ∂P) ≤ ε / 4 :=
    (integral_add_right_eq_self (fun x ↦ ‖f x - g x‖) u).trans_le he
  have hn' : (∫ x, D x ∂P) < ε / 2 := hn
  refine lt_of_le_of_lt (integral_mono ((int_shift hf _).sub (int_shift hf _)).norm
    (((hi (z n)).add hd).add (hi b)) ?_) ?_
  · intro x
    change ‖_ - _‖ ≤ F _ x + D x + F _ x
    simpa only [F, D, dist_eq_norm, norm_sub_rev (g (x + b)) (f (x + b))] using
      dist_triangle4 (f (x + z n)) (g (x + z n)) (g (x + b)) (f (x + b))
  · rw [integral_add' ((hi _).add hd) (hi _), integral_add' (hi _) hd]
    linarith [hb (z n), hb b]

/-- One subsequence works simultaneously for countably many scalar coordinates. -/
theorem shift_subsequence {ι : Type} [Countable ι] {f : ι → G → ℝ}
    (hf : ∀ i, Integrable (f i) P) {z : ℕ → G} {b : G} (hz : Tendsto z atTop (𝓝 b)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ x ∂P, ∀ i,
      Tendsto (fun n ↦ f i (x + z (φ n))) atTop (𝓝 (f i (x + b))) := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat ι
  let D (i : ι) (n : ℕ) := fun x ↦ f i (x + z n) - f i (x + b)
  have h (n : ℕ) : ∀ᶠ j in atTop, ∀ i ∈ e ⁻¹' Iic n,
      (∫ x, ‖D i j x‖ ∂P) < (1 / 2 : ℝ) ^ n := by
    apply (eventually_all_finite ((finite_Iic n).preimage he.injOn)).mpr
    intro i _
    exact (scalar_shift (hf i) hz).eventually (gt_mem_nhds (by positivity))
  obtain ⟨φ, hm, hφ⟩ := extraction_forall_of_eventually h
  refine ⟨φ, hm, ae_all_iff.mpr fun i ↦ ?_⟩
  have hs : Summable fun n ↦ ∫ x, ‖D i (φ n) x‖ ∂P := by
    apply (summable_geometric_of_lt_one (r := (1/2 : ℝ)) (by norm_num) (by norm_num)
      ).of_norm_bounded_eventually
    rw [Nat.cofinite_eq_atTop]
    filter_upwards [eventually_ge_atTop (e i)] with n hn
    rw [Real.norm_of_nonneg (integral_nonneg fun x ↦ norm_nonneg _)]
    exact (hφ n i hn).le
  have hi (n) : Integrable (D i (φ n)) P :=
    (int_shift (hf i) _).sub (int_shift (hf i) _)
  filter_upwards [ae_sum_norm hi hs] with x hx
  exact tendsto_iff_norm_sub_tendsto_zero.mpr hx.tendsto_atTop_zero

/-- Variation distances to the original code tend to zero in mean for translations by
a null sequence whenever all values are equivalent to one fixed probability. -/
theorem tv_shift {f : G → CantorProbMeasure}
    (hf : ∀ s, Measurable fun x ↦ (f x).val s)
    (μ : CantorProbMeasure) (he : ∀ x, EquivMeasure μ (f x))
    {z : ℕ → G} (hz : Tendsto z atTop (𝓝 0)) :
    Tendsto (fun n ↦ ∫ x, tv (f x) (f (x + z n)) ∂P) atTop (𝓝 0) := by
  obtain ⟨c, hc⟩ := tv_dense μ
  let g (i : ℕ) (x : G) := tv (f x) (c i)
  have hi (i) : Integrable (g i) P :=
    Integrable.of_bound (measurable_tv (f := f) (g := fun _ ↦ c i) hf
      (fun _ ↦ measurable_const)).aestronglyMeasurable 2 (.of_forall fun _ ↦ tv_norm_le _ _)
  by_contra h
  obtain ⟨U, hu, hbad⟩ := not_tendsto_iff_exists_frequently_notMem.mp h
  obtain ⟨ψ, hm, hψ⟩ := extraction_of_frequently_atTop hbad
  obtain ⟨φ, hl, hφ⟩ := shift_subsequence hi (hz.comp hm.tendsto_atTop)
  let F := fun n x ↦ tv (f x) (f (x + z (ψ (φ n))))
  have hlim : ∀ᵐ x ∂P, Tendsto (fun n ↦ F n x) atTop (𝓝 0) := by
    filter_upwards [hφ] with x hx
    refine tendsto_order.mpr ⟨fun _ ha ↦ .of_forall fun _ ↦ ha.trans_le
      (tv_nonneg _ _), fun ε hε ↦ ?_⟩
    obtain ⟨i, hci⟩ := hc _ (he x) (ε / 2) (by positivity)
    have hlt : g i (x + 0) < ε / 2 := by simpa only [add_zero] using hci
    filter_upwards [(hx i).eventually (gt_mem_nhds hlt)] with n hn
    refine (tv_triangle _ (c i) _).trans_lt ?_
    rw [tv_swap (c i)]
    exact add_halves ε ▸ add_lt_add hci hn
  have ht : Tendsto (fun n ↦ ∫ x, F n x ∂P) atTop (𝓝 0) := by
    rw [← integral_zero G ℝ (μ := P)]
    refine tendsto_integral_of_dominated_convergence (fun _ ↦ 2) (fun n ↦ ?_)
      (integrable_const _) (fun n ↦ .of_forall fun _ ↦ tv_norm_le _ _) hlim
    exact (measurable_tv (f := f) (g := fun x ↦ f (x + z (ψ (φ n)))) hf
      fun s ↦ (hf s).comp (continuous_id.add continuous_const).measurable).aestronglyMeasurable
  obtain ⟨n, hn⟩ := (ht.eventually hu).exists
  exact hψ (φ n) hn

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_024

-- Source: TbeOp2150.lean
section _Consolidated_025

/-!
# A closed separable subspace of `ℕ*` that is not a retract of `βℕ`

P. Simon proved in ZFC that some nonempty closed separable subspace of `βℕ`, namely the closure
of a countable subset of `ℕ* = βℕ \ ℕ`, is not a retract of `βℕ` (P. Simon, *A closed separable
subspace of βN which is not a retract*, Trans. Amer. Math. Soc. 299 (1987), 641–655). This
answers positively Question 12 of Chapter 11 of the *Handbook of Set-Theoretic Topology*,
catalogued as `TBE-OP-2150`,
`OpenProblems.EncyclopediaAndHandbook.ZfcSeparableClosedSubspaceOmegaStarNotRetract`.

The proof follows Simon's paper. The countable set is a tree `x φ` of ultrafilters indexed by
finite sequences, each the limit of its children along a continuum-OK ultrafilter `y φ`, built
by a recursion of length continuum over Kunen's independent linked matrix
(`TbeOp2150.Construction`, `TbeOp2150.Final`); the abstract properties used are collected in
`TbeOp2150.SimonSystem`, and the non-retraction argument of Simon's Section 2 is
`TbeOp2150.SimonSystem.not_retract`. The development departs from the paper in its
organisation: Simon's inductive assumption is replaced by the equivalent conjunction of the
limit condition and the independence of every filter, his Lemma 1.5 is proved through a least
fixed point instead of a recursion of countable length, his property (4) is used with a
hypothesis on the levels below `n₀` in place of the finiteness of `U₀ ∩ X_{n₀}`, each stage
decides all members of its scheduled sequence before applying his Lemma 1.6 (so no cofinal
repetition of the schedule is needed), and Section 2 is carried out directly with ultrafilters.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp2150.proved`: the catalogued statement holds.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

/-- In ZFC there is a nonempty closed separable subspace of `ℕ*` that is not a retract of
`βℕ` (Simon). -/
theorem proved : EncyclopediaAndHandbook.ZfcSeparableClosedSubspaceOmegaStarNotRetract :=
  simonSystem.not_retract

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_025

-- Source: TbeOp0568/Resample.lean
section _Consolidated_026

/-!
# Small changes on a single block

All binary translates of a fixed torus point give equivalent measures. A change of one
late block of bits is a small translation on the group of bit sequences. Averaging over
that group and over the torus converts this into the hypothesis needed for the finite
torus estimate. This argument uses the finite obstruction in R. Wang, *Comparisons of
benchmark equivalence relations*, §4, with a direct resampling argument in variation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open MeasureTheory
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

/-- The probability Haar measure on the product of finite tori. -/
abbrev torusProb : Measure Torus := Measure.addHaarMeasure ⊤

instance : IsProbabilityMeasure torusProb :=
  ⟨Measure.addHaarMeasure_self (K₀ := (⊤ : PositiveCompacts Torus))⟩

private abbrev bitsProb : Measure BitSeq := Measure.addHaarMeasure ⊤

private instance : IsProbabilityMeasure bitsProb :=
  ⟨Measure.addHaarMeasure_self (K₀ := (⊤ : PositiveCompacts BitSeq))⟩

/-- A translation supported on one torus block. -/
def liftBlock (i : ℕ) : Block (width i) →+ Torus where
  toFun := Pi.single (M := fun j ↦ Block (width j)) i
  map_zero' := Pi.single_zero (M := fun j ↦ Block (width j)) i
  map_add' := Pi.single_add (f := fun j ↦ Block (width j)) i

private def bitDelta (i : ℕ) (u : Bits (width i)) : BitSeq := Pi.single i u

private theorem expect_eval (i : ℕ) (g : Bits (width i) → ℝ) :
    (∫ b : BitSeq, g (b i) ∂bitsProb) = 𝔼 u, g u := by
  have hc (u : Bits (width i)) : Continuous (fun b : BitSeq ↦ g (b i + u)) :=
    (continuous_of_discreteTopology (f := fun z ↦ g (z + u))).comp (continuous_apply i)
  have hi (u : Bits (width i)) : Integrable (fun b : BitSeq ↦ g (b i + u)) bitsProb :=
    (hc u).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have he (u : Bits (width i)) :
      (∫ b : BitSeq, g (b i + u) ∂bitsProb) = ∫ b : BitSeq, g (b i) ∂bitsProb := by
    simpa only [Pi.add_apply, bitDelta, Pi.single_eq_same] using
      integral_add_right_eq_self (μ := bitsProb) (fun b : BitSeq ↦ g (b i)) (bitDelta i u)
  have hv (b : BitSeq) : (𝔼 u, g (b i + u)) = 𝔼 u, g u :=
    Fintype.expect_equiv (Equiv.addLeft (b i)) _ _ fun _ ↦ rfl
  calc
    _ = 𝔼 u : Bits (width i), ∫ b : BitSeq, g (b i + u) ∂bitsProb := by
      simp only [he, Finset.expect_const Finset.univ_nonempty]
    _ = ∫ b : BitSeq, (𝔼 u, g (b i + u)) ∂bitsProb := by
      simp only [Finset.expect_eq_sum_div_card, integral_div]
      rw [integral_finsetSum _ fun u _ ↦ hi u]
    _ = _ := by simp only [hv, integral_const, probReal_univ, smul_eq_mul, one_mul]

private theorem cont_steps : Continuous steps := by
  refine continuous_pi fun i ↦ ?_
  exact (continuous_of_discreteTopology (f := basic (m := width i))).comp (continuous_apply i)

private theorem steps_delta (b : BitSeq) (i : ℕ) (u : Bits (width i)) :
    steps (b + bitDelta i u) =
      steps b - liftBlock i (basic (b i)) + liftBlock i (basic (b i + u)) := by
  funext j
  by_cases h : j = i
  · subst j
    simp only [steps, bitDelta, Pi.add_apply, Pi.single_eq_same, liftBlock, AddMonoidHom.coe_mk,
        ZeroHom.coe_mk, Pi.sub_apply, sub_self, zero_add]
  · simp only [steps, bitDelta, Pi.add_apply, Pi.single_eq_of_ne h, add_zero, liftBlock,
      AddMonoidHom.coe_mk, ZeroHom.coe_mk, Pi.sub_apply, sub_zero]

variable (f : Torus → CantorProbMeasure)

private def gap (i : ℕ) (u v : Bits (width i)) : ℝ :=
  ∫ x, tv (f (x + liftBlock i (basic u))) (f (x + liftBlock i (basic v))) ∂torusProb

private def shiftGap (i : ℕ) (u : Bits (width i)) (x : Torus) (b : BitSeq) : ℝ :=
  tv (f (x + steps b)) (f (x + steps (b + bitDelta i u)))

private theorem reduce_gap (i : ℕ) (u : Bits (width i)) (b : BitSeq) :
    (∫ x, shiftGap f i u x b ∂torusProb) = gap f i (b i) (b i + u) := by
  unfold gap
  conv_rhs => rw [← integral_add_right_eq_self _ (steps b - liftBlock i (basic (b i)))]
  apply integral_congr_ae
  refine .of_forall fun x ↦ ?_
  dsimp only [shiftGap]
  rw [steps_delta b i u, add_assoc x, sub_add_cancel, add_assoc x]

variable (hf : ∀ s, Measurable fun x ↦ (f x).val s)
  (he : ∀ x b, EquivMeasure (f x) (f (x + steps b)))

include hf he in
private theorem delta_limit (u : ∀ i, Bits (width i)) :
    Tendsto (fun i ↦ 𝔼 v, gap f i v (v + u i)) atTop (𝓝 0) := by
  have hz : Tendsto (fun i ↦ bitDelta i (u i)) atTop (𝓝 0) := by
    refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop j] with i hi
    exact (Pi.single_eq_of_ne (M := fun j ↦ Bits (width j)) hi.ne (u i)).symm
  have hi (i) : Integrable (uncurry (shiftGap f i (u i))) (torusProb.prod bitsProb) := by
    let a : Torus × BitSeq → Torus := fun z ↦ z.1 + steps z.2
    let c : Torus × BitSeq → Torus := fun z ↦ z.1 + steps (z.2 + bitDelta i (u i))
    have ha : Continuous a := continuous_fst.add (cont_steps.comp continuous_snd)
    have hc : Continuous c :=
      continuous_fst.add (cont_steps.comp (continuous_snd.add continuous_const))
    exact Integrable.of_bound (measurable_tv (f := f ∘ a) (g := f ∘ c)
      (fun s ↦ (hf s).comp ha.measurable)
      (fun s ↦ (hf s).comp hc.measurable)).aestronglyMeasurable 2
      (.of_forall fun _ ↦ tv_norm_le _ _)
  have hlim (x) : Tendsto (fun i ↦ ∫ b, shiftGap f i (u i) x b ∂bitsProb) atTop (𝓝 0) := by
    refine tv_shift (P := bitsProb) (f := fun b ↦ f (x + steps b)) ?_ (f x) (he x) hz
    exact fun s ↦ (hf s).comp (continuous_const.add cont_steps).measurable
  have h : Tendsto (fun i ↦ ∫ x, ∫ b, shiftGap f i (u i) x b ∂bitsProb ∂torusProb)
      atTop (𝓝 0) := by
    rw [← integral_zero Torus ℝ (μ := torusProb)]
    refine tendsto_integral_of_dominated_convergence (fun _ ↦ 2)
      (fun i ↦ (hi i).integral_prod_left.1) (integrable_const _)
      (fun i ↦ .of_forall fun x ↦ ?_) (.of_forall hlim)
    refine (norm_integral_le_integral_norm _).trans ?_
    exact (integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ norm_nonneg _)
      (integrable_const (2 : ℝ)) (Eventually.of_forall fun _ ↦ tv_norm_le _ _)).trans
      (by simp only [integral_const, probReal_univ, smul_eq_mul, one_mul, Std.le_refl])
  refine h.congr' (.of_forall fun i ↦ ?_)
  dsimp only
  rw [integral_integral_swap (hi i), ← expect_eval i (fun v ↦ gap f i v (v + u i))]
  exact integral_congr_ae (.of_forall (reduce_gap f i (u i)))

include hf he in
private theorem gap_limit : Tendsto (fun i ↦ 𝔼 u, 𝔼 v, gap f i u v) atTop (𝓝 0) := by
  let g (i : ℕ) (u : Bits (width i)) := 𝔼 v, gap f i v (v + u)
  choose u _ hu using fun i ↦ Finset.exists_max_image Finset.univ (g i) Finset.univ_nonempty
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (delta_limit f hf he u) ?_ ?_
  · intro i
    exact Finset.expect_nonneg fun _ _ ↦ Finset.expect_nonneg fun _ _ ↦
      integral_nonneg fun _ ↦ tv_nonneg _ _
  · intro i
    have heq (v : Bits (width i)) : (𝔼 w, gap f i v (v + w)) = 𝔼 w, gap f i v w :=
      Fintype.expect_equiv (Equiv.addLeft v) _ _ fun _ ↦ rfl
    change (𝔼 v, 𝔼 w, gap f i v w) ≤ g i (u i)
    simp_rw [← heq]
    rw [Finset.expect_comm]
    exact Finset.expect_le Finset.univ_nonempty (hu i)

include hf he in
/-- In each block choose a half-turn whose expected variation tends to zero. -/
theorem small_half_turns :
    ∃ j : ∀ i, Fin (width i ^ 2), Tendsto
      (fun i ↦ ∫ x, tv (f x) (f (x + liftBlock i (half (j i)))) ∂torusProb)
      atTop (𝓝 0) := by
  choose j hj using fun i ↦ tv_block_bound torusProb (width_even i) (liftBlock i) f hf
  refine ⟨j, ?_⟩
  have ht := (gap_limit f hf he).const_mul (10 : ℝ)
  rw [mul_zero] at ht
  have hs := (Real.continuous_sqrt.tendsto _).comp ht
  simp only [Real.sqrt_zero] at hs
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hs ?_ ?_
  · exact fun i ↦ integral_nonneg fun _ ↦ tv_nonneg _ _
  · intro i
    refine (Real.le_sqrt_of_sq_le (hj i))

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_026

-- Source: TbeOp0568/InfiniteShift.lean
section _Consolidated_027

/-!
# Summing a subsequence of half-turns

Following the obstruction in R. Wang, *Comparisons of benchmark equivalence relations*, §4,
we build a translation with infinitely many half-turns. We pass to the limit one cylinder
level at a time and use translation invariance once more for the reverse null-set inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open MeasureTheory
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

private lemma half_twice (i : ℕ) (j : Fin (width i ^ 2)) :
    half (m := width i) j + half j = 0 := by
  have he : width i / 2 + width i / 2 = width i := by
    rw [← two_mul, Nat.two_mul_div_two_of_even (width_even i)]
  unfold half
  rw [← Pi.single_add, ← Nat.cast_add, he, ZMod.natCast_self, Pi.single_zero]

private lemma half_series (j : ∀ i, Fin (width i ^ 2)) {φ : ℕ → ℕ} (hm : StrictMono φ) :
    let b := fun n ↦ liftBlock (φ n) (half (j (φ n)))
    let z := fun n ↦ ∑ k ∈ Finset.range n, b k
    (∀ n, {i | z n i ≠ 0}.Finite) ∧
    ∃ a : Torus, Tendsto z atTop (𝓝 a) ∧ a + a = 0 ∧
      {i | ∃ k : Fin (width i ^ 2), a i = half k}.Infinite := by
  classical
  intro b z
  let a : Torus := fun i ↦ if i ∈ range φ then half (j i) else 0
  have hz (n i : ℕ) (hi : i ∉ φ '' (Finset.range n : Set ℕ)) : z n i = 0 := by
    unfold z
    rw [Finset.sum_apply]
    refine Finset.sum_eq_zero fun k hk ↦ ?_
    exact Pi.single_eq_of_ne (M := fun i ↦ Block (width i))
      (show i ≠ φ k from fun h ↦ hi ⟨k, hk, h.symm⟩) _
  refine ⟨fun n ↦ ((Finset.range n).finite_toSet.image φ).subset fun i hi ↦
    by_contra fun h ↦ hi (hz n i h), a, tendsto_pi_nhds.mpr ?_, ?_, ?_⟩
  · intro i
    apply tendsto_const_nhds.congr'
    by_cases hi : i ∈ range φ
    · obtain ⟨k, rfl⟩ := hi
      filter_upwards [eventually_gt_atTop k] with n hn
      dsimp only [z]
      rw [Finset.sum_apply, Finset.sum_eq_single_of_mem k (Finset.mem_range.mpr hn)]
      · simp only [mem_range, exists_apply_eq_apply, ↓reduceIte, liftBlock, AddMonoidHom.coe_mk,
          ZeroHom.coe_mk, Pi.single_eq_same, a, b]
      · intro l _ hl
        exact Pi.single_eq_of_ne (M := fun i ↦ Block (width i))
          (hm.injective.ne hl.symm) _
    · exact .of_forall fun n ↦ by
        change a i = z n i
        rw [hz n i (fun h ↦ hi (image_subset_range _ _ h))]
        exact ite_eq_right hi
  · funext i
    simp only [Pi.add_apply, a, Pi.zero_apply]
    split
    · exact half_twice i _
    · exact add_zero _
  · exact (infinite_range_of_injective hm.injective).mono fun i hi ↦
      ⟨j i, ite_eq_left hi⟩

private lemma cylinder_bound (μ : CantorProbMeasure) (s : List Bool) : ‖μ.val s‖ ≤ 1 := by
  rw [Real.norm_of_nonneg (μ.property.1 _)]
  have h := Finset.single_le_sum (f := fun t : Fin s.length → Bool ↦ μ.val (List.ofFn t))
    (fun t _ ↦ μ.property.1 _) (Finset.mem_univ s.get)
  rw [level_sum, List.ofFn_get] at h
  exact h

private lemma tv_self_zero (μ : CantorProbMeasure) : tv μ μ = 0 := by
  have h : Tendsto (fun k ↦ tvk k μ μ) atTop (𝓝 0) := by
    simp only [tvk, sub_self, abs_zero, Finset.sum_const_zero, tendsto_const_nhds_iff]
  exact tendsto_nhds_unique (tv_tendsto _ _) h

private lemma tv_of_coordinate_limit (f : ℕ → CantorProbMeasure) (μ : CantorProbMeasure)
    {φ : ℕ → ℕ} (hm : StrictMono φ)
    (hc : ∀ s, Tendsto (fun n ↦ (f (φ n)).val s) atTop (𝓝 (μ.val s)))
    (hf : Summable fun n ↦ tv (f n) (f (n + 1))) :
    Tendsto (fun n ↦ tv (f n) μ) atTop (𝓝 0) := by
  let d := fun n ↦ tv (f n) (f (n + 1))
  let S := fun n ↦ ∑ k ∈ Finset.range n, d k
  let T := ∑' k, d k
  have hsum (n m : ℕ) (hn : n ≤ m) : tv (f n) (f m) + S n ≤ S m := by
    induction m, hn using Nat.le_induction with
    | base => simp only [tv_self_zero, zero_add, Std.le_refl]
    | succ m _ ih =>
      have he : S (m + 1) = S m + tv (f m) (f (m + 1)) := Finset.sum_range_succ d m
      linarith [tv_triangle (f n) (f m) (f (m + 1))]
  have hb (n : ℕ) : tv (f n) μ ≤ T - S n := by
    apply le_of_tendsto (tv_tendsto (f n) μ)
    refine .of_forall fun k ↦ ?_
    have hk : Tendsto (fun m ↦ tvk k (f n) (f (φ m))) atTop (𝓝 (tvk k (f n) μ)) := by
      unfold tvk
      exact tendsto_finsetSum _ fun s _ ↦ (tendsto_const_nhds.sub (hc (List.ofFn s))).abs
    apply le_of_tendsto hk
    filter_upwards [hm.tendsto_atTop.eventually (eventually_ge_atTop n)] with m hm'
    apply le_sub_iff_add_le.mpr
    exact (add_le_add_left (tvk_le k (f n) (f (φ m))) _).trans
      ((hsum n (φ m) hm').trans (hf.sum_le_tsum _ fun _ _ ↦ tv_nonneg _ _))
  have ht : Tendsto S atTop (𝓝 T) := hf.hasSum.tendsto_sum_nat
  have hsub := (tendsto_const_nhds (x := T)).sub ht
  rw [sub_self] at hsub
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hsub
    (fun _ ↦ tv_nonneg _ _) hb

variable (f : Torus → CantorProbMeasure) (hf : ∀ s, Measurable fun x ↦ (f x).val s)

include hf in
private lemma variation_limit (b : ℕ → Torus)
    (hb : Summable fun n ↦ ∫ x, tv (f x) (f (x + b n)) ∂torusProb)
    {a : Torus} (ha : Tendsto (fun n ↦ ∑ k ∈ Finset.range n, b k) atTop (𝓝 a)) :
    ∀ᵐ x ∂torusProb, Tendsto
      (fun n ↦ tv (f (x + ∑ k ∈ Finset.range n, b k)) (f (x + a))) atTop (𝓝 0) := by
  let z (n) := ∑ k ∈ Finset.range n, b k
  let D (n : ℕ) (x : Torus) := tv (f (x + z n)) (f (x + z (n + 1)))
  have hD (n : ℕ) : Integrable (D n) torusProb := by
    apply Integrable.of_bound _ 2 (.of_forall fun _ ↦ tv_norm_le _ _)
    exact (measurable_tv (f := fun x ↦ f (x + z n)) (g := fun x ↦ f (x + z (n + 1)))
      (fun s ↦ (hf s).comp (measurable_id.add measurable_const))
      (fun s ↦ (hf s).comp (measurable_id.add measurable_const))).aestronglyMeasurable
  have hs : Summable fun n ↦ ∫ x, ‖D n x‖ ∂torusProb := by
    apply hb.congr
    intro n
    rw [← integral_add_right_eq_self _ (z n)]
    apply integral_congr_ae
    exact .of_forall fun x ↦ by
      simp only [D, z, Finset.sum_range_succ, Real.norm_of_nonneg (tv_nonneg _ _), add_assoc]
  have hi (s) : Integrable (fun x ↦ (f x).val s) torusProb :=
    .of_bound (hf s).aestronglyMeasurable 1 (.of_forall fun _ ↦ cylinder_bound _ _)
  obtain ⟨φ, hφ, hlim⟩ := shift_subsequence hi ha
  filter_upwards [ae_sum_norm hD hs, hlim] with x hx hcx
  refine tv_of_coordinate_limit (fun n ↦ f (x + z n)) _ hφ hcx ?_
  exact hx.of_norm

include hf in
/-- An equivalence class is hit twice along a translation made of infinitely many half-turns. -/
theorem infinite_half_turns (he : ∀ x b, EquivMeasure (f x) (f (x + steps b)))
    (hfin : ∀ x z : Torus, {i | z i ≠ 0}.Finite → EquivMeasure (f x) (f (x + z))) :
    ∃ x z : Torus, {i | ∃ k : Fin (width i ^ 2), z i = half k}.Infinite ∧
      EquivMeasure (f x) (f (x + z)) := by
  obtain ⟨j, hj⟩ := small_half_turns f hf he
  obtain ⟨φ, hm, hφ⟩ := extraction_forall_of_eventually fun n ↦
    hj.eventually (gt_mem_nhds (show 0 < (1/2 : ℝ)^n by positivity))
  let b (n) := liftBlock (φ n) (half (j (φ n)))
  let z (n) := ∑ k ∈ Finset.range n, b k
  obtain ⟨hz, a, ha, htwo, hinf⟩ := half_series j hm
  have hs : Summable fun n ↦ ∫ x, tv (f x) (f (x + b n)) ∂torusProb :=
    Summable.of_nonneg_of_le (fun _ ↦ integral_nonneg fun _ ↦ tv_nonneg _ _)
      (fun n ↦ (hφ n).le) (summable_geometric_of_lt_one (by norm_num) (by norm_num))
  have h := variation_limit f hf b hs ha
  obtain ⟨x, hx, hxa⟩ := (h.and
    ((measurePreserving_add_right torusProb a).quasiMeasurePreserving.ae h)).exists
  refine ⟨x, a, hinf, tv_limit_equiv _ _ (fun n ↦ f (x + z n))
    (fun n ↦ f (x + a + z n)) (fun n ↦ hfin _ _ (hz n)) (fun n ↦ hfin _ _ (hz n)) hx ?_⟩
  have heq : x + a + a = x := by rw [add_assoc, htwo, add_zero]
  simpa only [heq] using hxa

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_027

-- Source: TbeOp0568.lean
section _Consolidated_028

/-!
# Nonreducibility to equivalence of measures

R. Wang, *Comparisons of benchmark equivalence relations*, arXiv:2610.35025v2,
Theorems 4.7 and 4.9, gives the real-exponent threshold and the null-sequence result.
Here we adapt the finite-torus obstruction in §4 to Cantor cylinder codes.

The proof uses short binary translations. On each orbit of such translations the codes
are all equivalent and thus lie in a separable space for the variation distance. A late
change of bits gives a small mean variation. Averaging a finite quadratic inequality
for square roots of cylinder probabilities then finds an axis half-turn of small mean
variation in each large block. A summable subsequence produces two equivalent codes
whose real sequences differ by infinitely many half-turns.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open MeasureTheory
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

private theorem measurable_cylinder {F : (ℕ → ℝ) → CantorProbMeasure}
    (hF : IsBorelMap F) (s : List Bool) :
    Measurable (fun x ↦ (F x).val s) := by
  apply measurable_of_isOpen
  intro U hU
  have hc : Continuous (fun μ : CantorProbMeasure ↦ μ.val s) :=
    (continuous_apply s).comp continuous_subtypeVal
  exact hF _ (hU.preimage hc) {A | MeasurableSet A} (fun _ ho ↦ ho.measurableSet)
    (fun A hm ↦ show MeasurableSet Aᶜ from MeasurableSet.compl hm)
    (fun g hm ↦ show MeasurableSet (⋃ n, g n) from
      MeasurableSet.iUnion (fun n ↦ hm n))

private theorem nonreduction (R : (ℕ → ℝ) → (ℕ → ℝ) → Prop)
    (hR : R = EquivC0 ∨ ∃ p : ℕ, 3 ≤ p ∧ R = EquivEllP p) :
    ¬ IsBorelReducible R EquivMeasure := by
  rintro ⟨F, hF, hred⟩
  obtain ⟨a, ca, hs, hf, hi⟩ := coding R hR
  have hm (s) : Measurable fun x ↦ (F (a x)).val s :=
    (measurable_cylinder hF s).comp ca.measurable
  obtain ⟨x, z, hinf, heq⟩ := infinite_half_turns (F ∘ a) hm
    (fun x b ↦ (hred _ _).mp (hs x b)) (fun x z hz ↦ (hred _ _).mp (hf x z hz))
  exact hi x z hinf ((hred _ _).mpr heq)

/-- TBE-OP-0568 holds for every integer exponent at least three. -/
theorem proved : EllPNotBorelReducibleToMeasureEquivForPGtTwo :=
  fun p hp ↦ nonreduction _ (.inr ⟨p, hp, rfl⟩)

/-- TBE-OP-0763 has a negative answer for the null-sequence relation. -/
theorem cZero_disproved : ¬ CZeroBorelReducibleToMeasureEquiv :=
  nonreduction _ (.inl rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_028

-- Source: TbeOp1185.lean
section _Consolidated_029

/-!
# Loveland's Double Midset Conjecture (TBE-OP-1185)

Problem `TBE-OP-1185` (Loveland–Wayment 1974; *Encyclopedia of General Topology*, Section e-5,
p. 239) asks whether every nondegenerate metric continuum in which every pair of distinct points
has a two-point midset is homeomorphic to the circle `S¹`.

Lucas Alves de Almeida (*The Double Midset Conjecture for Metric Continua*, unrefereed preprint,
Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1) answers this
affirmatively in ZFC and provides a complete Apache-2.0 Lean 4 formalization, ported in the
modules `TopologyByExample.OpenProblems.Solutions.DoubleMidset.*`.

This file bridges `TopologyByExample.DoubleMidset.theorem_A` to the catalogue statement
`OpenProblems.EncyclopediaAndHandbook.LovelandDoubleMidsetConjecture` by matching the
midset-cardinality hypotheses (`#` vs `Set.encard`, and `dist x z` vs `dist z x`) and constructing
the explicit homeomorphism `Circle ≃ₜ UnitSphere 1`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, following Lucas Wiman's (`lucaswiman`) identification of the upstream
formalization.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1185

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open scoped Cardinal

/-- Explicit homeomorphism between Mathlib's complex unit circle `Circle` and the catalogue's
`UnitSphere 1` in `Fin 2 → ℝ`. -/
noncomputable def circleHomeomorphUnitSphereOne : Circle ≃ₜ UnitSphere 1 where
  toFun z :=
    ⟨![(z : ℂ).re, (z : ℂ).im], by
      rw [Fin.sum_univ_two]
      simpa using TopologyByExample.DoubleMidset.circle_unit z⟩
  invFun x :=
    ⟨⟨x.val 0, x.val 1⟩, mem_sphere_zero_iff_norm.2 <| by
      have hsq : ‖(⟨x.val 0, x.val 1⟩ : ℂ)‖ ^ 2 = 1 ^ 2 := by
        rw [TopologyByExample.DoubleMidset.norm_sq_eq_re_im, one_pow]
        have hx := x.property
        rw [Fin.sum_univ_two] at hx
        exact hx
      exact (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).1 hsq⟩
  left_inv z := by
    apply Circle.ext
    apply Complex.ext <;> rfl
  right_inv x := by
    apply Subtype.ext
    funext i
    fin_cases i <;> rfl
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
  continuous_invFun := by
    refine continuous_induced_rng.2 ?_
    exact Complex.equivRealProdCLM.symm.continuous.comp
      (Continuous.prodMk ((continuous_apply 0).comp continuous_subtypeVal)
        ((continuous_apply 1).comp continuous_subtypeVal))

/-- Loveland's Double Midset Conjecture holds in ZFC (Alves de Almeida). -/
theorem proved : LovelandDoubleMidsetConjecture := by
  intro X _ hcont hmid
  obtain ⟨⟨hnt, hcomp, hconn, _⟩, _⟩ := hcont
  have hdmp : TopologyByExample.DoubleMidset.HasDMP X := by
    intro a b hab
    have hset : TopologyByExample.DoubleMidset.midset a b = midset a b := by
      ext z
      simp only [TopologyByExample.DoubleMidset.midset, midset, Set.mem_ofPred_eq, dist_comm]
    rw [hset]
    change Cardinal.toENat (#(midset a b)) = 2
    rw [hmid a b hab]
    simp only [Cardinal.toENat_ofNat]
  obtain ⟨e⟩ := TopologyByExample.DoubleMidset.theorem_A hdmp
  exact ⟨e.trans circleHomeomorphUnitSphereOne⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1185

end
end _Consolidated_029
