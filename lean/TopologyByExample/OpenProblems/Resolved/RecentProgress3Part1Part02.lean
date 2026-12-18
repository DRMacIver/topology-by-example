/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, Heather Macbeth, Alexander Bentkamp, Evgenii Pavlov
-/
module

import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Analysis.CStarAlgebra.Matrix
import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
public import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Algebra.Star.Unitary
import Mathlib.Topology.Semicontinuity.Basic
import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Theorems.Consolidated.AffineRotations
public import TopologyByExample.Theorems.Consolidated.GeneralLayer020
public import TopologyByExample.Theorems.Sapirovskii.Basic
import TopologyByExample.Theorems.Consolidated.GeneralLayer011
import TopologyByExample.Theorems.Sapirovskii.Mapping
public import TopologyByExample.OpenProblems.Resolved.Helpers.AffineRotations
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer011
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part02`

Consolidated from 27 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3584.lean
section _Consolidated_001

/-!
# TBE-OP-3584: no non-discrete locally minimal topology on `⨁_{n : ℕ} ℤ/pℤ`

Problem TBE-OP-3584 (Question 7.35(b) of Dikranjan and Megrelishvili, *Minimality conditions in
topological groups*, in *Recent Progress in General Topology III*, Ch. 6, p. 301) asks whether,
for every prime `p`, the countable direct sum `⨁_{n : ℕ} ℤ/pℤ` admits a non-discrete Hausdorff
locally minimal group topology. The answer is no, for every prime `p`:

* D. Peng, *Countably infinite bounded abelian groups admit no non-discrete locally minimal
  group topologies*, arXiv:1912.12764 (2019), preprint, Theorem 1 (read in full), which covers
  every countably infinite abelian group `G` with `nG = 0` for some `n`.

The catalogue statement is "for every prime `p` there is such a topology", so its negation
`disproved` needs only one prime; the stronger answer, for every prime, is
`LocallyMinimal.forall_prime_not_exists_nondiscrete`. The Lean proof is not Peng's: it is the
agents' own elementary argument for countable groups of prime exponent,
`LocallyMinimal.discreteTopology_of_isLocallyMinimalGroup` (see the module docstring of
`TopologyByExample.OpenProblems.Solutions.LocallyMinimal.Bounded`). Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3584

open TopologyByExample.OpenProblems

/-- Not every prime `p` makes `⨁_{n : ℕ} ℤ/pℤ` admit a non-discrete locally minimal group
topology; indeed none does (`LocallyMinimal.forall_prime_not_exists_nondiscrete`). -/
theorem disproved :
    ¬ RecentProgress3Part1.CountablePrimeExponentGroupAdmitsNondiscreteLocallyMinimalTopology :=
  fun h => LocallyMinimal.not_exists_nondiscrete Nat.prime_two
    (h 2 le_rfl fun _ hd => (Nat.dvd_prime Nat.prime_two).1 hd)

end TopologyByExample.OpenProblems.Solutions.TbeOp3584

end
end _Consolidated_001

-- Source: TbeOp0322/LengthPrice.lean
section _Consolidated_002

/-!
# Escape time from a compact neighborhood

For a symmetric compact neighborhood containing no nontrivial subgroup, the first
finitely many powers test membership in any prescribed identity neighborhood.
We price a letter by the reciprocal of its escape time, taking infima to allow
an infinite escape time at the identity. See Tao, *Hilbert's Fifth Problem and
Related Topics*, §1.5, for the escape argument.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace NssLength

variable {G : Type} [Group G] {U : Set G}

/-- The possible reciprocal bounds for a letter. -/
def offers (U : Set G) (x : G) : Set ℝ :=
  {r | ∃ n : ℕ, (∀ j ≤ n, x ^ j ∈ U) ∧ 1 / ((n : ℝ) + 1) = r}

/-- Infimum of the prices offered for powers remaining in the neighborhood. -/
noncomputable def price (U : Set G) (x : G) :=
  sInf (offers U x)

private theorem offers_nonempty (hU : 1 ∈ U) (x : G) : (offers U x).Nonempty :=
  ⟨_, 0, by simpa only [nonpos_iff_eq_zero, forall_eq, pow_zero], rfl⟩

private theorem offers_nonneg (U : Set G) (x : G) : 0 ∈ lowerBounds (offers U x) := by
  rintro _ ⟨n, _, rfl⟩
  positivity

/-- All prices are nonnegative. -/
theorem nonneg (hU : 1 ∈ U) (x : G) : 0 ≤ price U x :=
  le_csInf (offers_nonempty hU x) (fun _ ha ↦ offers_nonneg U x ha)

/-- Symmetric neighborhoods give symmetric prices. -/
theorem inv (hs : U⁻¹ = U) (x : G) : price U x⁻¹ = price U x := by
  have he (y : G) : y⁻¹ ∈ U ↔ y ∈ U := by rw [← Set.mem_inv, hs]
  simp only [price, offers, inv_pow, he]

/-- Any initial segment of powers inside the neighborhood bounds the price. -/
theorem le (x : G) (n : ℕ) (h : ∀ j ≤ n, x ^ j ∈ U) :
    price U x ≤ 1 / ((n : ℝ) + 1) :=
  csInf_le (show BddBelow (offers U x) from ⟨0, offers_nonneg U x⟩) ⟨n, h, rfl⟩

/-- A power of total cost strictly below one has not escaped. -/
theorem pow_mem (hU : 1 ∈ U) (x : G) (j : ℕ) (h : j * price U x < 1) :
    x ^ j ∈ U := by
  by_cases hj : j = 0
  · simpa only [hj, pow_zero]
  have hp : 0 < (j : ℝ) := by positivity
  obtain ⟨_, ⟨n, hn, rfl⟩, ht⟩ := exists_lt_of_csInf_lt (offers_nonempty hU x)
    ((lt_div_iff₀' hp).mpr h)
  have he := (one_div_lt_one_div (show 0 < (n : ℝ) + 1 by positivity) hp).mp ht
  have : j < n + 1 := by exact_mod_cast he
  exact hn j (Nat.le_of_lt_succ this)

variable [TopologicalSpace G] [IsTopologicalGroup G]

/-- Symmetric compact neighborhoods with any prescribed power small. -/
theorem exists_compact_power_subset [T2Space G] [LocallyCompactSpace G] (n : ℕ) (hU : U ∈ 𝓝 1) :
    ∃ V ∈ 𝓝 (1 : G), IsCompact V ∧ V⁻¹ = V ∧ V ^ n ⊆ U := by
  have hs (n : ℕ) {A : Set G} (ha : A ∈ 𝓝 1) : ∃ B ∈ 𝓝 (1 : G), B ^ n ⊆ A := by
    induction n generalizing A with
    | zero =>
      refine ⟨univ, univ_mem, ?_⟩
      simpa only [pow_zero, one_subset,
          singleton_subset_iff] using (singleton_subset_iff.mpr (mem_of_mem_nhds ha))
    | succ n ih =>
      obtain ⟨D, ho, hd, hl⟩ := exists_open_nhds_one_mul_subset ha
      obtain ⟨B, hb, he⟩ := ih (ho.mem_nhds hd)
      refine ⟨B ∩ D, inter_mem hb (ho.mem_nhds hd), ?_⟩
      rw [pow_succ]
      exact (Set.mul_subset_mul ((Set.pow_subset_pow_left inter_subset_left).trans he)
        inter_subset_right).trans hl
  obtain ⟨B, hb, he⟩ := hs n hU
  obtain ⟨K, hk, hi, hkb⟩ :=
    exists_compact_subset isOpen_interior (mem_interior_iff_mem_nhds.mpr hb)
  have hn := mem_interior_iff_mem_nhds.mp hi
  refine ⟨K ∩ K⁻¹, inter_mem hn (inv_mem_nhds_one G hn), hk.inter_right hk.inv.isClosed,
    ?_, (Set.pow_subset_pow_left (inter_subset_left.trans
      (hkb.trans interior_subset))).trans he⟩
  ext x
  simp only [inter_inv, inv_inv, mem_inter_iff, Set.mem_inv, and_comm]

/-- A finite power test for each neighborhood of the identity. -/
def Detect (U : Set G) : Prop :=
  ∀ V ∈ 𝓝 (1 : G), ∃ n : ℕ, 0 < n ∧ ∀ x : G, (∀ j ≤ n, x ^ j ∈ U) → x ∈ V

/-- In an NSS group one symmetric compact neighborhood suffices for all tests. -/
theorem exists_detect [T2Space G] [LocallyCompactSpace G]
    (h : RecentProgress3Part1.IsNssGroup G) : ∃ U ∈ 𝓝 (1 : G), U⁻¹ = U ∧ Detect U := by
  obtain ⟨W, ho, hw, hW⟩ := h
  obtain ⟨U, hu, hc, hs, huW⟩ := exists_compact_power_subset 1 (ho.mem_nhds hw)
  rw [pow_one] at huW
  refine ⟨U, hu, hs, fun V hv ↦ ?_⟩
  by_contra! he
  let A (n : ℕ) := {x : G | x ^ n ∈ U}
  have hA (n) : IsClosed (A n) := hc.isClosed.preimage (continuous_id.pow n)
  obtain ⟨x, ⟨_, hx⟩, ha⟩ := (hc.diff isOpen_interior).inter_iInter_nonempty
      (s := U \ interior V) A hA (by
        intro t
        obtain ⟨x, hp, hx⟩ := he (t.sup id + 1) (Nat.succ_pos _)
        refine ⟨x, ⟨by simpa using hp 1 (by omega), fun h ↦ hx (interior_subset h)⟩, ?_⟩
        exact mem_iInter₂.mpr fun i hi ↦ hp i ((Finset.le_sup (f := id) hi).trans
          (Nat.le_succ _)))
  have hpow (j : ℕ) : x ^ j ∈ U := mem_iInter.mp ha j
  have hsub : (Subgroup.zpowers x : Set G) ⊆ W := by
    intro y hy
    obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    apply huW
    cases j with
    | ofNat n =>
      change x ^ (n : ℤ) ∈ U
      rw [zpow_natCast]
      exact hpow n
    | negSucc n =>
      rw [zpow_negSucc, ← Set.mem_inv, hs]
      exact hpow _
  have heq : x = 1 := by
    have hm : x ∈ (Subgroup.zpowers x : Set G) := Subgroup.mem_zpowers x
    rwa [hW _ hsub, Set.mem_singleton_iff] at hm
  exact hx (heq.symm ▸ mem_interior_iff_mem_nhds.mpr hv)

end NssLength

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_002

-- Source: TbeOp0322/Tangent/Action.lean
section _Consolidated_003

/-!
# Conjugation on the dual of the space of paths

The commutator estimate makes the action continuous in operator norm. Control of each
functional evaluation only needs a bound valid eventually on the path in question.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent

open Filter Set Topology

noncomputable section

variable {G : Type} [Group G] [TopologicalSpace G] {L : EscapeLength G} {u : Filter G}

theorem conj_bound (L : EscapeLength G) (g : G) :
    ∃ C : ℝ, 0 < C ∧ ∀ x, L (g⁻¹ * x * g) ≤ C * L x := by
  obtain ⟨C, hc, h⟩ := L.conj {g⁻¹} isCompact_singleton
  exact ⟨C, hc, fun x => by simpa only [inv_inv] using h g⁻¹ rfl x⟩

/-- Change variables by conjugation on paths. -/
def twist (g : G) (p : Path L u) : Path L u where
  val i := g⁻¹ * p.val i * g
  radius := (conj_bound L g).choose * p.radius
  pos := mul_pos (conj_bound L g).choose_spec.1 p.pos
  bound := by
    filter_upwards [p.bound] with i hi
    rw [mul_assoc (conj_bound L g).choose]
    exact ((conj_bound L g).choose_spec.2 _).trans
      (mul_le_mul_of_nonneg_left hi (conj_bound L g).choose_spec.1.le)

theorem twist_dual (g : G) (F : dual L u) :
    ∃ H : dual L u, ∀ p, value H p = value F (twist g p) := by
  apply exists_value _ ((conj_bound L g).choose * ‖F‖)
  · intro p
    refine (value_bound F _).trans_eq ?_
    change (conj_bound L g).choose * p.radius * ‖F‖ = _
    ring
  · intro p q r h
    apply value_mul
    filter_upwards [h] with i hi
    simp only [twist, hi, mul_assoc, mul_inv_cancel_left]

/-- Conjugation as a linear operator on functionals. -/
def linearAction (L : EscapeLength G) (u : Filter G) (g : G) :
    dual L u →ₗ[ℂ] dual L u where
  toFun F := (twist_dual g F).choose
  map_add' F F' := by
    apply dual_ext
    intro p
    rw [value_add, (twist_dual g _).choose_spec, (twist_dual g _).choose_spec,
      (twist_dual g _).choose_spec, value_add]
  map_smul' c F := by
    apply dual_ext
    intro p
    rw [RingHom.id_apply, value_smul, (twist_dual g _).choose_spec,
      (twist_dual g _).choose_spec, value_smul]

/-- The bounded operator associated to conjugation by a fixed element. -/
def act (L : EscapeLength G) (u : Filter G) (g : G) :
    dual L u →L[ℂ] dual L u :=
  (linearAction L u g).mkContinuous (conj_bound L g).choose <| by
    intro F
    apply dual_norm_le (mul_nonneg (conj_bound L g).choose_spec.1.le (norm_nonneg _))
    intro p
    change ‖value (twist_dual g F).choose p‖ ≤ _
    rw [(twist_dual g F).choose_spec]
    refine (value_bound F _).trans_eq ?_
    change (conj_bound L g).choose * p.radius * ‖F‖ = _
    ring

private theorem value_act (g : G) (F : dual L u) (p : Path L u) :
    value (act L u g F) p = value F (twist g p) := (twist_dual g F).choose_spec p

/-- The action induced on the dual by conjugation. -/
def representation (L : EscapeLength G) (u : Filter G) :
    G →* (dual L u →L[ℂ] dual L u) where
  toFun := act L u
  map_one' := by
    apply ContinuousLinearMap.ext
    intro F
    apply dual_ext
    intro p
    change value (act L u 1 F) p = value F p
    rw [value_act]
    exact value_congr F (Eventually.of_forall fun i => by simp [twist])
  map_mul' g h := by
    apply ContinuousLinearMap.ext
    intro F
    apply dual_ext
    intro p
    change value (act L u (g * h) F) p = value (act L u g (act L u h F)) p
    rw [value_act, value_act, value_act]
    exact value_congr F (Eventually.of_forall fun i => by simp only [twist, mul_inv_rev, mul_assoc])

theorem value_representation (g : G) (F : dual L u) (p : Path L u) :
    value (representation L u g F) p = value F (twist g p) := value_act g F p

theorem path_small (hu : u ≤ 𝓝 (1 : G)) (p : Path L u) :
    Tendsto (fun i => L (p.val i)) u (𝓝 0) := by
  have h : Tendsto L.val u (𝓝 0) := L.one ▸ (L.continuous.tendsto 1).mono_left hu
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le'
    tendsto_const_nhds (by simpa only [mul_zero] using h.const_mul p.radius)
    (Eventually.of_forall fun i => L.nonneg _) p.bound

private theorem norm_change (hu : u ≤ 𝓝 (1 : G)) {C r : ℝ} (hc : 0 < C) (hr : 0 < r)
    (h : ∀ x y : G, L x < r → L y < r → L (x * y * x⁻¹ * y⁻¹) ≤ C * L x * L y)
    (g : G) (hg : L g < r) :
    ‖representation L u g - 1‖ ≤ C * L g := by
  have hp := mul_nonneg hc.le (L.nonneg g)
  apply ContinuousLinearMap.opNorm_le_bound _ hp
  intro F
  apply dual_norm_le (mul_nonneg hp (norm_nonneg _))
  intro p
  change ‖value (representation L u g F - F) p‖ ≤ _
  rw [value_sub, value_representation]
  by_cases he : g = 1
  · subst g
    have ht : value F (twist (1 : G) p) = value F p :=
      value_congr F (Eventually.of_forall fun i => by simp only [twist, inv_one, one_mul, mul_one])
    rw [ht, sub_self, norm_zero]
    exact mul_nonneg p.pos.le (mul_nonneg hp (norm_nonneg _))
  let q : Path L u :=
    { val := fun i => g⁻¹ * p.val i * g * (p.val i)⁻¹
      radius := C * L g * p.radius
      pos := mul_pos (mul_pos hc (L.pos g he)) p.pos
      bound := by
        filter_upwards [p.bound, (path_small hu p).eventually (gt_mem_nhds hr)] with i hi hi'
        have e := h g⁻¹ (p.val i) (by rwa [L.inv]) hi'
        rw [inv_inv, L.inv] at e
        rw [mul_assoc (C * L g)]
        exact e.trans (mul_le_mul_of_nonneg_left hi hp) }
  have eq := value_mul F q p (twist g p) (Eventually.of_forall fun i => by
    simp only [twist, inv_mul_cancel_right, q])
  rw [eq, add_sub_cancel_right]
  refine (value_bound F q).trans_eq ?_
  change C * L g * p.radius * ‖F‖ = _
  ring

private theorem continuous_of_bound [IsTopologicalGroup G] {D : Type} [NormedRing D]
    (f : G →* D) (C : ℝ) (h : ∀ᶠ g in 𝓝 (1 : G), ‖f g - 1‖ ≤ C * L g) :
    Continuous f := by
  have hL := L.continuous.tendsto 1
  rw [L.one] at hL
  have atOne : Tendsto f (𝓝 1) (𝓝 1) := by
    apply tendsto_iff_norm_sub_tendsto_zero.mpr
    exact squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) h
      (by simpa only [mul_zero] using hL.const_mul C)
  rw [continuous_iff_continuousAt]
  intro g
  have t : Tendsto (fun x => g⁻¹ * x) (𝓝 g) (𝓝 1) := by
    simpa only [Pi.mul_def, id_eq, Pi.mul_apply,
        inv_mul_cancel] using ((continuous_const (y := g⁻¹)).mul continuous_id).tendsto g
  have ht := (tendsto_const_nhds (x := f g)).mul (atOne.comp t)
  simp only [Function.comp_def, ← map_mul, mul_inv_cancel_left] at ht
  simpa only [ContinuousAt, mul_one] using ht

/-- A local quadratic commutator estimate gives continuity in operator norm. -/
theorem continuous_representation [IsTopologicalGroup G] (hu : u ≤ 𝓝 (1 : G))
    (h : CommBound L) : Continuous (representation L u) := by
  obtain ⟨C, r, hc, hr, h⟩ := h
  have hL := L.continuous.tendsto 1
  rw [L.one] at hL
  refine continuous_of_bound (L := L) (D := dual L u →L[ℂ] dual L u)
    (representation L u) C ?_
  exact (hL.eventually (gt_mem_nhds hr)).mono fun g hg => norm_change hu hc hr h g hg

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent

end
end _Consolidated_003

-- Source: TbeOp0322/Trapping/Limit.lean
section _Consolidated_004

/-!
# Subgroup trapping via a compact limit group

If arbitrarily small subgroups jointly generate escaping words, use an
ultrafilter of shrinking neighbourhoods. The limits of words whose lengths
are bounded by a fixed multiple of the first exit length form a relatively
compact subgroup. This is the compactness step of the proof of Proposition
1.5.13 in Tao, *Hilbert's Fifth Problem and Related Topics*, §1.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace Trapping

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Limits of words of bounded relative length. -/
def limitGroup (f : Ultrafilter (Set G)) (U : Set G) : Subgroup G where
  carrier := {x | ∃ (u : Set G → G) (m : ℕ), Tendsto u f (𝓝 x) ∧
    ∀ᶠ V in f, u V ∈ pieces V ^ (m * firstExit U V)}
  one_mem' := ⟨fun _ => 1, 0, tendsto_const_nhds, Eventually.of_forall fun _ => by simp⟩
  mul_mem' := by
    rintro x y ⟨u, m, hu, hu'⟩ ⟨v, n, hv, hv'⟩
    refine ⟨fun V => u V * v V, m + n, hu.mul hv, ?_⟩
    filter_upwards [hu', hv'] with V h₁ h₂
    rw [Nat.add_mul, pow_add]
    exact mul_mem_mul h₁ h₂
  inv_mem' := by
    rintro x ⟨u, m, hu, hu'⟩
    exact ⟨fun V => (u V)⁻¹, m, hu.inv, hu'.mono fun _ hv => inv_mem_words hv⟩

variable [T2Space G]

omit [T2Space G] [IsTopologicalGroup G] in
private theorem bound (hw : Weighted G) {f : Ultrafilter (Set G)}
    (hf : ∀ᶠ V in f, V ∈ 𝓝 (1 : G)) (hf' : ∀ W ∈ 𝓝 (1 : G), ∀ᶠ V in f, V ⊆ W)
    {U : Set G} (hc : IsCompact U) (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U)
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ U) (m : ℕ) :
    ∀ᶠ V in f, pieces V ^ (m * firstExit U V) ⊆ U ^ 5 := by
  by_cases hm : m = 0
  · apply Eventually.of_forall
    intro V
    rw [hm, zero_mul, pow_zero]
    exact fun x hx => (Set.mem_one.mp hx).symm ▸ one_mem_pow (mem_of_mem_nhds hu)
  obtain ⟨W, hw', h⟩ := finite_trapping hw hc hu hs (Nat.pos_of_ne_zero hm)
  filter_upwards [hf, hf' W hw'] with V hV hVW
  exact h V hVW _ (exit_pos (mem_of_mem_nhds hu) (hex V hV)) (before_exit _ _)

private theorem bounded_limit (hw : Weighted G) {f : Ultrafilter (Set G)}
    (hf : ∀ᶠ V in f, V ∈ 𝓝 (1 : G)) (hf' : ∀ W ∈ 𝓝 (1 : G), ∀ᶠ V in f, V ⊆ W)
    {U : Set G} (hc : IsCompact U) (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U)
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ U) :
    (limitGroup f U : Set G) ⊆ U ^ 5 := by
  rintro x ⟨u, m, hu', hu''⟩
  apply (compact_set_pow hc 5).isClosed.mem_of_tendsto hu'
  filter_upwards [hu'', bound hw hf hf' hc hu hs hex m] with V h₁ h₂
  exact h₂ h₁

omit [T2Space G] [IsTopologicalGroup G] in
private theorem exists_escape {U : Set G}
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ U) :
    ∃ u : Set G → G, ∀ V ∈ 𝓝 (1 : G), u V ∈ pieces V ^ firstExit U V ∧ u V ∉ U := by
  have h (V : Set G) : ∃ x : G, V ∈ 𝓝 (1 : G) → x ∈ pieces V ^ firstExit U V ∧ x ∉ U := by
    by_cases hv : V ∈ 𝓝 (1 : G)
    · obtain ⟨x, hx⟩ := not_subset.mp (exit_spec (hex V hv))
      exact ⟨x, fun _ => hx⟩
    · exact ⟨1, fun h => (hv h).elim⟩
  exact Classical.axiomOfChoice h

private theorem powers_of_escape (hw : Weighted G) {f : Ultrafilter (Set G)}
    (hf : ∀ᶠ V in f, V ∈ 𝓝 (1 : G)) (hf' : ∀ W ∈ 𝓝 (1 : G), ∀ᶠ V in f, V ⊆ W)
    {L : Set G} (hc : IsCompact L) (hl : L ∈ 𝓝 (1 : G)) (hs : L⁻¹ = L)
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ L)
    {u : Set G → G} {x : G} (hu : Tendsto u f (𝓝 x))
    (hu' : ∀ᶠ V in f, u V ∈ pieces V ^ firstExit L V) (j : ℕ) : x ^ j ∈ L ^ 5 := by
  apply (compact_set_pow hc 5).isClosed.mem_of_tendsto (hu.pow j)
  filter_upwards [hu', bound hw hf hf' hc hl hs hex j] with V hv hv'
  apply hv'
  rw [Nat.mul_comm, pow_mul]
  exact pow_mem_pow hv

/-- Failure of trapping gives a compact subgroup in which every smaller compact
symmetric neighbourhood has a point escaping its interior, all of whose powers
are still in the fifth power of that neighbourhood. -/
theorem compact_obstruction (hw : Weighted G) {U : Set G}
    (hc : IsCompact U) (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U)
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ U) :
    ∃ H : Subgroup G, IsCompact (H : Set G) ∧
      ∀ L : Set G, IsCompact L → L ∈ 𝓝 (1 : G) → L⁻¹ = L → L ⊆ U →
        ∃ x : H, (x : G) ∉ interior L ∧ ∀ j : ℤ, (x : G) ^ j ∈ L ^ 5 := by
  obtain ⟨f, hf, hf'⟩ := exists_shrinking_ultrafilter G
  let H := (limitGroup f U).topologicalClosure
  have hH : (H : Set G) ⊆ U ^ 5 := closure_minimal (bounded_limit hw hf hf' hc hu hs hex)
    (compact_set_pow hc 5).isClosed
  refine ⟨H, (compact_set_pow hc 5).of_isClosed_subset
    (limitGroup f U).isClosed_topologicalClosure hH, ?_⟩
  intro L hcL hl hsL hle
  have hex' (V : Set G) (hV : V ∈ 𝓝 (1 : G)) : ¬ (words V : Set G) ⊆ L :=
    fun h => hex V hV (h.trans hle)
  obtain ⟨u, hu'⟩ := exists_escape hex'
  have ha : ∀ᶠ V in f, u V ∈ pieces V ^ firstExit L V :=
    hf.mono fun V hv => (hu' V hv).1
  have hb : (f.map u : Filter G) ≤ 𝓟 (L ^ 5) := by
    rw [Ultrafilter.coe_map, le_principal_iff, mem_map]
    filter_upwards [ha, bound hw hf hf' hcL hl hsL hex' 1] with V hv hv'
    rw [one_mul] at hv'
    exact hv' hv
  obtain ⟨x, _, hx⟩ := (compact_set_pow hcL 5).ultrafilter_le_nhds (f.map u) hb
  rw [Ultrafilter.coe_map] at hx
  have ht : Tendsto u f (𝓝 x) := hx
  have hxH : x ∈ limitGroup f U := by
    refine ⟨u, 1, ht, ?_⟩
    filter_upwards [hf, ha] with V hv hv'
    rw [one_mul]
    exact pow_subset_pow_right (one_mem_pieces (mem_of_mem_nhds hv))
      (exit_mono hle (hex V hv)) hv'
  refine ⟨⟨x, (limitGroup f U).le_topologicalClosure hxH⟩, ?_, ?_⟩
  · exact isOpen_interior.isClosed_compl.mem_of_tendsto ht (hf.mono fun V hv h =>
      (hu' V hv).2 (interior_subset h))
  · intro j
    cases j with
    | ofNat n =>
      rw [Int.ofNat_eq_natCast, zpow_natCast]
      exact powers_of_escape hw hf hf' hcL hl hsL hex' ht ha n
    | negSucc n =>
      rw [zpow_negSucc, ← inv_pow]
      exact powers_of_escape hw hf hf' hcL hl hsL hex' ht.inv
        (ha.mono fun _ hv => inv_mem_words hv) _

end Trapping

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_004

-- Source: TbeOp0322/Cover.lean
section _Consolidated_005

/-!
# No small subgroups in the lifted matrix group

Close to the identity, squaring increases the norm of the difference from
the identity by a factor of at least three halves. A subgroup staying in
this neighborhood projects trivially to the matrix group. The remaining
real coordinate is then additive and bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Matrix Set Cover
open scoped MatrixGroups Matrix.Norms.Operator

private abbrev Mat := Matrix (Fin 2) (Fin 2) ℝ

private theorem square_growth (a : Mat) (ha : ‖a - 1‖ < (1 / 2 : ℝ)) :
    3 / 2 * ‖a - 1‖ ≤ ‖a * a - 1‖ := by
  have he : (2 : ℝ) • (a - 1) = a * a - 1 - (a - 1) * (a - 1) := by
    rw [two_smul]
    noncomm_ring
  have h := norm_sub_le (a * a - 1) ((a-1)*(a-1))
  rw [← he, norm_smul, Real.norm_of_nonneg (by norm_num : (0:ℝ) ≤ 2)] at h
  nlinarith [norm_mul_le (a-1) (a-1), norm_nonneg (a-1)]

private theorem trivial_of_growth {H : Type} [One H] [Mul H] (f : H → ℝ)
    (h₀ : ∀ x, 0 ≤ f x) (hb : ∀ x, f x < 1)
    (hd : ∀ x, 3 / 2 * f x ≤ f (x * x)) (x : H) : f x = 0 := by
  have ne : (range f).Nonempty := ⟨_, mem_range_self (1 : H)⟩
  have b : BddAbove (range f) := ⟨1, by rintro _ ⟨z, rfl⟩; exact (hb z).le⟩
  have h : sSup (range f) ≤ (2 / 3) * sSup (range f) := by
    refine csSup_le ne ?_
    rintro _ ⟨z, rfl⟩
    linarith [(hd z).trans (le_csSup b (mem_range_self (z * z)))]
  linarith [h₀ x, le_csSup b (mem_range_self x)]

/-- The group with the lifted angle has no small subgroups. -/
public theorem cover_nss : RecentProgress3Part1.IsNssGroup Cover := by
  let A (x : Cover) : Mat := x.base.val
  let U := {x : Cover | ‖A x - 1‖ < (1 / 2 : ℝ)} ∩ {x | |x.angle| < 1}
  have ha : Continuous A := continuous_induced_dom.comp continuous_base
  refine ⟨U, (isOpen_lt (ha.sub continuous_const).norm continuous_const).inter
    (isOpen_lt continuous_angle.abs continuous_const), ?_, ?_⟩
  · have he : A 1 = 1 := rfl
    norm_num [U, he]
  intro H hh
  have hb (x : H) : x.val.base = 1 := by
    have ht := trivial_of_growth (H := H) (fun y ↦ ‖A y.val - 1‖) (fun _ ↦ norm_nonneg _)
      (fun y ↦ (hh y.property).1.trans (by norm_num))
      (fun y ↦ square_growth _ (hh y.property).1) x
    exact Subtype.ext (sub_eq_zero.mp (norm_eq_zero.mp ht))
  have hg (x : H) : x.val.angle = 0 := by
    apply abs_eq_zero.mp
    refine trivial_of_growth (H := H) (fun y ↦ |y.val.angle|) (fun _ ↦ abs_nonneg _)
      (fun y ↦ (hh y.property).2) ?_ x
    intro y
    rw [Subgroup.coe_mul, angle_mul, hb y, one_smul, lift_I, ← two_mul, abs_mul,
      abs_of_pos (by norm_num : (0:ℝ) < 2)]
    linarith [abs_nonneg y.val.angle]
  exact Subset.antisymm (fun x hx ↦ show x = 1 from
    Cover.ext (hb ⟨x, hx⟩) (hg ⟨x, hx⟩)) (singleton_subset_iff.mpr H.one_mem)

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end _Consolidated_005

-- Source: ClosedEmbedding.lean
section _Consolidated_006

/-!
# A compact ambient group for the closed embedding theorem

We answer both closed subgroup questions in Dikranjan and Megrelishvili,
*Minimality Conditions in Topological Groups*, Question 8.22(3), p. 311.
The two retract questions are separate.

For every point of a compact group K other than the identity, take a continuous
finite-dimensional unitary representation detecting it. Add two trivial
coordinates to each representation. The resulting homomorphism embeds K in
a product W of compact unitary groups.

In each factor take the subgroup of diagonal matrices with a common entry
outside the last coordinate. Their product H is closed, centralizes K, and
meets K trivially because of the first added trivial coordinate.

The second added coordinate lets us show that H meets every central coset
modulo any closed normal subgroup of W. It suffices to check one factor.
If x is central modulo N, all its conjugates agree modulo N. Diagonalize x.
Swapping entries i and t, then dividing by the original diagonal matrix,
produces an element of N supported on i and t. Conjugating by a second swap
moves the correction at t to the last coordinate. Multiplying the original
matrix by this element replaces entry i with entry t and leaves every other
entry except the last undisturbed. Thus one can make all entries but the last
agree without changing the coset. Apply the extension theorem.

The orthogonal eigenspace argument adapts Mathlib's proofs for self-adjoint
operators in Analysis.InnerProductSpace.Spectrum and Analysis.Matrix.Spectrum.
The permutation matrices and norm bound adapt Lucas Wiman's proofs in
TbeOp0163.Detect and TbeOp0461.Unitary, developed with Claude.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Function Matrix Module.End
open scoped InnerProductSpace ComplexConjugate Matrix.Norms.L2Operator
namespace TopologyByExample.OpenProblems.Solutions.ClosedEmbedding
noncomputable section

section Spectral

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

private theorem eigenbasis {T : E →ₗ[ℂ] E}
    (ht : ∀ v w, ⟪T v, T w⟫_ℂ = ⟪v, w⟫_ℂ) {ι : Type} [Fintype ι]
    (hn : Module.finrank ℂ E = Fintype.card ι) :
    ∃ (b : OrthonormalBasis ι ℂ E) (d : ι → ℂ), ∀ i, T (b i) = d i • b i := by
  classical
  have scalar (v : E) (hv : v ≠ 0) {μ : ℂ} (he : T v = μ • v) : conj μ * μ = 1 := by
    have h := ht v v
    rw [he, inner_smul_left, inner_smul_right, ← mul_assoc] at h
    exact mul_right_cancel₀ (mt inner_self_eq_zero.mp hv) (h.trans (one_mul _).symm)
  have horth : OrthogonalFamily ℂ (fun μ => eigenspace T μ) fun μ =>
      (eigenspace T μ).subtypeₗᵢ := by
    rintro μ ν hμν ⟨v, hv⟩ ⟨w, hw⟩
    change ⟪v, w⟫_ℂ = 0
    by_contra h
    rw [mem_eigenspace_iff] at hv hw
    have he := scalar v (by rintro rfl; simp only [inner_zero_left, not_true_eq_false] at h) hv
    have h' := ht v w
    rw [hv, hw, inner_smul_left, inner_smul_right, ← mul_assoc] at h'
    have h'' : conj μ * ν = 1 := mul_right_cancel₀ h (h'.trans (one_mul _).symm)
    exact hμν (mul_left_cancel₀ (left_ne_zero_of_mul_eq_one he) (he.trans h''.symm))
  have hinv : ∀ v ∈ (⨆ μ, eigenspace T μ)ᗮ, T v ∈ (⨆ μ, eigenspace T μ)ᗮ := by
    intro v hv
    rw [← Submodule.iInf_orthogonal, Submodule.mem_iInf] at hv ⊢
    intro μ
    apply (Submodule.mem_orthogonal _ _).mpr
    intro w hw
    by_cases hw' : w = 0
    · simp only [hw', inner_zero_left]
    have he := mem_eigenspace_iff.mp hw
    have h := ht w v
    rw [he, inner_smul_left, (Submodule.mem_orthogonal _ _).mp (hv μ) w hw] at h
    exact (mul_eq_zero.mp h).resolve_left (left_ne_zero_of_mul_eq_one (scalar w hw' he))
  have hb : (⨆ μ, eigenspace T μ)ᗮ = ⊥ := by
    by_contra h
    have : Nontrivial (⨆ μ, eigenspace T μ)ᗮ := Submodule.nontrivial_iff_ne_bot.mpr h
    obtain ⟨μ, hμ⟩ := Module.End.exists_eigenvalue (T.restrict hinv)
    exact hasEigenvalue_iff.mp hμ (eigenspace_restrict_eq_bot hinv
      ((Submodule.isOrtho_orthogonal_right _).mono_left (le_iSup _ μ)).disjoint)
  have ho : OrthogonalFamily ℂ (fun μ : Eigenvalues T => eigenspace T μ)
      fun μ => (eigenspace T μ).subtypeₗᵢ := horth.comp Subtype.coe_injective
  have hs : DirectSum.IsInternal fun μ : Eigenvalues T => eigenspace T μ := by
    apply ho.isInternal_iff.mpr
    change (⨆ μ : { μ // eigenspace T μ ≠ ⊥ }, eigenspace T μ)ᗮ = ⊥
    rw [iSup_ne_bot_subtype, hb]
  let b := hs.subordinateOrthonormalBasis hn ho
  let e := (Fintype.equivFin ι).symm
  refine ⟨b.reindex e, fun i => (hs.subordinateOrthonormalBasisIndex hn (e.symm i) ho).val, ?_⟩
  intro i
  rw [OrthonormalBasis.reindex_apply]
  exact mem_eigenspace_iff.mp (hs.subordinateOrthonormalBasis_subordinate hn (e.symm i) ho)

end Spectral

variable {ι : Type} [Fintype ι] [DecidableEq ι]

private theorem spectral (u : unitaryGroup ι ℂ) :
    ∃ (v : unitaryGroup ι ℂ) (d : ι → ℂ),
      ((v * u * v⁻¹ : unitaryGroup ι ℂ) : Matrix ι ι ℂ) = Matrix.diagonal d := by
  let T := toEuclideanLin u.val
  have ht (v w : EuclideanSpace ℂ ι) : ⟪T v, T w⟫_ℂ = ⟪v, w⟫_ℂ := by
    rw [← LinearMap.adjoint_inner_right]
    suffices he : LinearMap.adjoint T (T w) = w by rw [he]
    unfold T
    rw [← toEuclideanLin_conjTranspose_eq_adjoint]
    simp only [toLpLin_apply, mulVec_mulVec, ← star_eq_conjTranspose,
      Unitary.coe_star_mul_self, one_mulVec, WithLp.toLp_ofLp]
  obtain ⟨b, d, hb⟩ := eigenbasis (ι := ι) ht finrank_euclideanSpace
  let v : unitaryGroup ι ℂ :=
    ⟨(EuclideanSpace.basisFun ι ℂ).toBasis.toMatrix b.toBasis,
      (EuclideanSpace.basisFun ι ℂ).toMatrix_orthonormalBasis_mem_unitary b⟩
  have huv : u.val * v.val = v.val * Matrix.diagonal d := by
    ext i j
    rw [mul_diagonal, mul_comm]
    exact congrArg (fun z : EuclideanSpace ℂ ι => z i) (hb j)
  refine ⟨v⁻¹, d, ?_⟩
  rw [inv_inv, mul_assoc, Submonoid.coe_mul, Submonoid.coe_mul, huv,
    ← mul_assoc, ← Submonoid.coe_mul, inv_mul_cancel, Submonoid.coe_one, one_mul]


private def perm (σ : Equiv.Perm ι) : unitaryGroup ι ℂ :=
  ⟨σ.permMatrix ℂ, by
    rw [Matrix.mem_unitaryGroup_iff, Matrix.star_eq_conjTranspose,
      Matrix.conjTranspose_permMatrix, ← Matrix.permMatrix_mul, inv_mul_cancel,
      Matrix.permMatrix_one]⟩

private theorem perm_conj (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) (σ : Equiv.Perm ι) :
    (perm σ * x * (perm σ)⁻¹).val = Matrix.diagonal (fun i => d (σ i)) := by
  change σ.permMatrix ℂ * x.val * (σ.permMatrix ℂ)ᴴ = _
  rw [hd, Matrix.conjTranspose_permMatrix]
  unfold Equiv.Perm.permMatrix
  rw [PEquiv.toMatrix_toPEquiv_mul, PEquiv.mul_toMatrix_toPEquiv]
  ext i j
  simp only [submatrix_apply, id_eq, show (Equiv.symm σ⁻¹) j = σ j from rfl, diagonal_apply,
      EmbeddingLike.apply_eq_iff_eq]

private theorem inverse_diagonal (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) :
    (x⁻¹).val = Matrix.diagonal (fun i => conj (d i)) := by
  change x.valᴴ = _
  rw [hd]
  ext i j
  by_cases hij : i = j
  · subst i; simp only [conjTranspose_apply, diagonal_apply_eq, RCLike.star_def]
  · simp only [conjTranspose_apply, ne_eq, Ne.symm hij, not_false_eq_true, diagonal_apply_ne,
      star_zero, hij]

private theorem norm_one_diagonal (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) (i : ι) : conj (d i) * d i = 1 := by
  have h : (x⁻¹).val * x.val = 1 := by rw [← Submonoid.coe_mul, inv_mul_cancel, Submonoid.coe_one]
  rw [inverse_diagonal x hd, hd, Matrix.diagonal_mul_diagonal] at h
  simpa only [diagonal_apply_eq, one_apply_eq] using congrArg (fun A : Matrix ι ι ℂ => A i i) h

private theorem shift (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) (N : Subgroup (unitaryGroup ι ℂ)) (hn : N.Normal)
    (hx : ∀ y, y * x * y⁻¹ * x⁻¹ ∈ N) {i t l : ι} (hit : i ≠ t) (hil : i ≠ l) :
    ∃ c ∈ N, ∃ a : ι → ℂ, c.val = Matrix.diagonal a ∧ a i * d i = d t ∧
      ∀ j, j ≠ i → j ≠ l → a j = 1 := by
  let p := perm (Equiv.swap i t)
  let q := perm (Equiv.swap t l)
  let b := p * x * p⁻¹ * x⁻¹
  have hb : b.val = Matrix.diagonal (fun j => d (Equiv.swap i t j) * conj (d j)) := by
    unfold b p
    rw [Submonoid.coe_mul, perm_conj x hd, inverse_diagonal x hd, Matrix.diagonal_mul_diagonal]
  refine ⟨_, hn.conj_mem b (hx p) q, _, perm_conj b hb (Equiv.swap t l), ?_, ?_⟩
  · rw [Equiv.swap_apply_of_ne_of_ne hit hil, Equiv.swap_apply_left, mul_assoc,
      norm_one_diagonal x hd, mul_one]
  intro j hji hjl
  have hk : Equiv.swap t l j ≠ i := by
    rw [← Equiv.swap_apply_of_ne_of_ne hit hil, ne_eq, Equiv.apply_eq_iff_eq]
    exact hji
  have hu : Equiv.swap t l j ≠ t := by
    exact fun e => hjl ((Equiv.swap t l).injective (e.trans (Equiv.swap_apply_right t l).symm))
  rw [Equiv.swap_apply_of_ne_of_ne hk hu, mul_comm, norm_one_diagonal x hd]

private theorem compress (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) (N : Subgroup (unitaryGroup ι ℂ)) (hn : N.Normal)
    (hx : ∀ y, y * x * y⁻¹ * x⁻¹ ∈ N) (t l : ι) (S : Finset ι) :
    ∃ z : unitaryGroup ι ℂ, z * x⁻¹ ∈ N ∧ ∃ a : ι → ℂ, z.val = Matrix.diagonal a ∧
      ∀ j, j ≠ l → a j = if j ∈ S then d t else d j := by
  induction S using Finset.induction_on with
  | empty => exact ⟨x, by simp, d, hd, by simp⟩
  | @insert i F hi ih =>
    obtain ⟨z, hz, a, ha, he⟩ := ih
    by_cases h : i = t ∨ i = l
    · refine ⟨z, hz, a, ha, fun j hj => ?_⟩
      rw [he j hj]
      rcases h with rfl | rfl
      · by_cases hj' : j = i <;> simp [hj']
      · simp only [Finset.mem_insert, hj, false_or]
    obtain ⟨hit, hil⟩ := not_or.mp h
    obtain ⟨c, hc, b, hb, hbi, hbj⟩ := shift x hd N hn hx hit hil
    refine ⟨c * z, by rw [mul_assoc]; exact N.mul_mem hc hz, fun j => b j * a j,
      by rw [Submonoid.coe_mul, hb, ha, Matrix.diagonal_mul_diagonal], fun j hj => ?_⟩
    change b j * a j = _
    rw [he j hj]
    by_cases hji : j = i
    · subst j
      simpa only [hi, ↓reduceIte, Finset.mem_insert, or_false] using hbi
    · simp only [hbj j hji hj, mul_ite, one_mul, Finset.mem_insert, hji, false_or]

private def torus (l : ι) : Subgroup (unitaryGroup ι ℂ) where
  carrier := {u | ∃ d : ι → ℂ, u.val = Matrix.diagonal d ∧ ∀ i j, i ≠ l → j ≠ l → d i = d j}
  one_mem' := ⟨fun _ => 1, by simp, by simp⟩
  mul_mem' := by
    rintro x y ⟨d, hd, hd'⟩ ⟨e, he, he'⟩
    refine ⟨fun i => d i * e i, ?_, fun i j hi hj => ?_⟩
    · rw [Submonoid.coe_mul, hd, he, Matrix.diagonal_mul_diagonal]
    · simp only [hd' i j hi hj, he' i j hi hj]
  inv_mem' := by
    rintro x ⟨d, hd, hd'⟩
    exact ⟨_, inverse_diagonal x hd, fun i j hi hj => congrArg _ (hd' i j hi hj)⟩

private theorem torus_lifts (l : ι) : Lifts (torus l) := by
  intro N hn _ x hx
  obtain ⟨v, d, hd⟩ := spectral x
  let u := v * x * v⁻¹
  have hu (y) : y * u * y⁻¹ * u⁻¹ ∈ N := by
    convert N.mul_mem (hx (y * v)) (N.inv_mem (hx v)) using 1
    unfold u
    group
  obtain ⟨z, hz, a, ha, he⟩ := compress u hd N hn hu l l Finset.univ
  refine ⟨z, ⟨a, ha, fun i j hi hj => ?_⟩, ?_⟩
  · simp only [he i hi, Finset.mem_univ, ↓reduceIte, he j hj]
  · convert N.mul_mem hz (hx v) using 1
    unfold u
    group

private theorem torus_closed (l : ι) : IsClosed (torus l : Set (unitaryGroup ι ℂ)) := by
  have he : (torus l : Set (unitaryGroup ι ℂ)) =
      {u | u.val = Matrix.diagonal u.val.diag} ∩
      {u | ∀ i j, i ≠ l → j ≠ l → u.val i i = u.val j j} := by
    ext u
    constructor
    · rintro ⟨d, hd, he⟩
      simpa only [ne_eq, mem_inter_iff, mem_ofPred_eq, hd, diag_diagonal, diagonal_apply_eq,
          true_and] using he
    · rintro ⟨hu, he⟩
      exact ⟨_, hu, he⟩
  rw [he]
  have cv : Continuous (fun u : unitaryGroup ι ℂ => u.val) := continuous_subtypeVal
  refine (isClosed_eq cv (continuous_matrix_diag.comp cv).matrix_diagonal).inter ?_
  simp only [Set.ofPred_forall]
  exact isClosed_iInter fun i => isClosed_iInter fun j =>
    isClosed_iInter fun _ => isClosed_iInter fun _ =>
      isClosed_eq (cv.matrix_elem i i) (cv.matrix_elem j j)

private theorem compact_unitary : CompactSpace (unitaryGroup ι ℂ) := by
  apply isCompact_iff_compactSpace.mp
  refine (isCompact_closedBall (0 : Matrix ι ι ℂ) 1).of_isClosed_subset isClosed_unitary ?_
  intro x hx
  rw [Metric.mem_closedBall, dist_zero_right]
  rcases subsingleton_or_nontrivial (Matrix ι ι ℂ) with h | h
  · simp only [Subsingleton.elim x 0, norm_zero, zero_le_one]
  · exact (CStarRing.norm_coe_unitary (⟨x,hx⟩ : unitaryGroup ι ℂ)).le

private abbrev Extra (ι : Type) := ι ⊕ Bool

private def pad : unitaryGroup ι ℂ →* unitaryGroup (Extra ι) ℂ where
  toFun u := ⟨Matrix.fromBlocks u.val 0 0 1, by
    rw [Matrix.mem_unitaryGroup_iff, star_eq_conjTranspose, Matrix.fromBlocks_conjTranspose,
      Matrix.fromBlocks_multiply]
    simp [← star_eq_conjTranspose]⟩
  map_one' := Subtype.ext Matrix.fromBlocks_one
  map_mul' := by
    intro u v
    apply Subtype.ext
    change Matrix.fromBlocks (u.val * v.val) 0 0 1 =
      Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) * Matrix.fromBlocks v.val 0 0 1
    simp only [fromBlocks_multiply, Matrix.mul_zero, add_zero, Matrix.mul_one, Matrix.zero_mul,
        mul_one, zero_add]

private theorem pad_continuous : Continuous (pad (ι := ι)) := by
  exact continuous_subtypeVal.matrix_fromBlocks continuous_const continuous_const
    continuous_const |>.subtype_mk _

private theorem pad_commutes (u : unitaryGroup ι ℂ) (z : unitaryGroup (Extra ι) ℂ)
    (hz : z ∈ torus (.inr true)) : Commute (pad u) z := by
  obtain ⟨d, hd, he⟩ := hz
  apply Subtype.ext
  rw [Submonoid.coe_mul, Submonoid.coe_mul, hd]
  change Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) * Matrix.diagonal d = _
  ext i j
  rw [Matrix.mul_diagonal, Matrix.diagonal_mul]
  change Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) i j * d j =
    d i * Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) i j
  rcases i with i | i <;> rcases j with j | j
  · rw [he (.inl i) (.inl j) (by simp) (by simp), mul_comm]
  · simp only [fromBlocks_apply₁₂, Matrix.zero_apply, zero_mul, mul_zero]
  · simp only [fromBlocks_apply₂₁, Matrix.zero_apply, zero_mul, mul_zero]
  · by_cases h : i = j <;> simp [h]

private theorem pad_separates (u : unitaryGroup ι ℂ)
    (hu : pad u ∈ torus (.inr true)) : u = 1 := by
  obtain ⟨d, hd, he⟩ := hu
  change Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) = Matrix.diagonal d at hd
  have h1 : d (.inr false) = 1 := by
    simpa only [diagonal_apply_eq, fromBlocks_apply₂₂,
        one_apply_eq] using congrArg (fun M => M (.inr false) (.inr false)) hd.symm
  apply Subtype.ext
  ext i j
  have h := congrArg (fun M => M (.inl i) (.inl j)) hd
  have hi := (he (.inl i) (.inr false) (by simp) (by simp)).trans h1
  simpa only [OneMemClass.coe_one, Matrix.one_apply, fromBlocks_apply₁₁, diagonal_apply,
      Sum.inl.injEq, hi] using h

/-- Every countably compact Hausdorff group is a closed subgroup of
a countably compact totally minimal group. -/
public theorem op3297 :
    RecentProgress3Part1.CountablyCompactGroupClosedSubgroupOfCountablyCompactTotallyMinimal := by
  apply closed_embedding_of_lifts
  intro K _ _ _ _ _
  let I := {x : K // x ≠ 1}
  have h (x : I) := unitary_detector x.val x.property
  choose n ρ hc hs using h
  let A (x : I) := unitaryGroup (Extra (Fin (n x))) ℂ
  have : ∀ x : I, CompactSpace (A x) := fun _ => compact_unitary
  let H (x : I) : Subgroup (A x) := torus (.inr true)
  let j := MonoidHom.pi (fun x : I => pad.comp (ρ x))
  refine ⟨(x : I) → A x, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, j, Subgroup.pi univ H, ?_, ?_, lifts_pi H (fun _ => torus_lifts _), ?_, ?_⟩
  · exact continuous_pi fun x => pad_continuous.comp (hc x)
  · have he : (Subgroup.pi univ H : Set ((x : I) → A x)) =
        ⋂ x : I, (fun z : (x : I) → A x => z x) ⁻¹' (H x : Set (A x)) := by
      ext z
      simp only [SetLike.mem_coe, Subgroup.mem_pi, mem_univ, forall_const, mem_iInter, mem_preimage]
    rw [he]
    exact isClosed_iInter fun x => (torus_closed _).preimage (continuous_apply x)
  · intro k z hz
    exact funext fun x => (pad_commutes (ρ x k) (z x) ((Subgroup.mem_pi univ).mp hz x
      (mem_univ _))).eq
  · intro k hk
    by_contra hne
    let x : I := ⟨k, hne⟩
    exact hs x (pad_separates (ρ x k) ((Subgroup.mem_pi univ).mp hk x (mem_univ _)))

/-- Every countably compact Hausdorff group is a closed subgroup of
a countably compact minimal group. -/
public theorem op2433 :
    RecentProgress3Part1.CountablyCompactGroupClosedSubgroupOfCountablyCompactMinimal :=
  minimal_version op3297

end
end TopologyByExample.OpenProblems.Solutions.ClosedEmbedding

end _Consolidated_006

-- Source: TbeOp1090/NoFreeSequence.lean
section _Consolidated_007

/-!
# Compact spaces with a `ℙ`-diagonal are metrizable

This file proves the theorem of Dow and Hart: a compact Hausdorff space whose off-diagonal is
covered by a monotone family of compact sets indexed by `ℕ → ℕ` (a `ℙ`-diagonal) is metrizable.
This answers the catalogue question
`RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable`.

The argument avoids case distinctions. By the theorem of Cascales, Orihuela and Tkachuk
(`metrizableSpace_of_hasPDiagonal_of_countablyTight`) it suffices to show that the space is
countably tight, and by Arhangel'skiĭ's theorem it suffices to show that it contains no free
sequence of length `ω₁`. The proof that there is no such sequence does not follow Dow and Hart;
it is a cofinal-slice argument suggested by the abstract of Guerrero Sánchez's paper on
`M`-diagonals and by his talk slides on it (the paper's proof was not read); the argument was
sketched from that idea with the help of OpenAI Codex and then checked and formalized. It is not
claimed as new, and we have not checked whether it coincides with a published argument. Given a free
sequence `x`, call a subset `S` of the union of the closures of the proper initial segments of `x`
*large* if it contains the closure of each of its countable subsets and meets the closure of every
tail of `x`. With `K t` the union of the sets `A f`, `f` extending a finite sequence `t`, and `C h`
the intersection of the sets `K (h ↾ n)`, we show:

* every point `y` and large set `B` admit `h` and a large `B' ⊆ B` with `{y} × B' ⊆ C h`;
* thinning along an enumeration of the finite sequences, there is a large set `Z` and `h₀` such
  that the previous step can be carried out inside any large subset of `Z` with `h` extending any
  prescribed initial segment of `h₀`;
* a recursion then produces points `y m` and functions `h m ≥ h₀ ↾ m` with `(y i, y j) ∈ C (h i)`
  for `i < j`; all these pairs lie in a single `C h*`, which is closed under closures of countable
  subsets, so it contains `(p, p)` for a cluster point `p` of `y`. This is impossible since `C h*`
  misses the diagonal.

## Main results

* `NoFree.false_of_freeSequence`: a compact Hausdorff space with a `ℙ`-diagonal has no free
  sequence of length `ω₁`.
* `countablyTightSpace_of_hasPDiagonal`: such a space is countably tight.
* `metrizableSpace_of_hasPDiagonal`: such a space is metrizable.
* `compactOffDiagonalDominatedByIrrationalsMetrizable`: the catalogue statement.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726.
* D. Guerrero Sánchez, *Spaces with an M-diagonal*, Rev. R. Acad. Cienc. Exactas Fís. Nat. Ser.
  A Mat. RACSAM 114 (2020), Theorem 2.3 (only the abstract was consulted), and his talk slides
  *Spaces with an M-diagonal*, Summer Conference on Topology, Coimbra, 2024.
* B. Cascales, J. Orihuela and V. V. Tkachuk, *Domination by second countable spaces and
  Lindelöf Σ-property*, Topology Appl. 158 (2011) 204–214.
* A. V. Arhangel'skiĭ, *On bicompacta hereditarily satisfying Suslin's condition. Tightness and
  free sequences*, Soviet Math. Dokl. 12 (1971) 1253–1257.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace NoFree

/-! ## Sets attached to a free sequence -/

section Free

variable {X : Type*} [TopologicalSpace X] (x : OmegaOne → X)

/-- The union of the closures of the proper initial segments of `x`. -/
def initClosure : Set X := ⋃ α, closure (x '' Iio α)

/-- The part of `initClosure x` in the closure of the tail of `x` from `α` on. -/
def tailSet (α : OmegaOne) : Set X := initClosure x ∩ closure (x '' Ici α)

/-- A subset of `initClosure x` containing the closure of each of its countable subsets. -/
def IsBdd (S : Set X) : Prop := S ⊆ initClosure x ∧ ∀ C ⊆ S, C.Countable → closure C ⊆ S

/-- A set satisfying `IsBdd x` that meets every `tailSet x α`. -/
def IsLarge (S : Set X) : Prop := IsBdd x S ∧ ∀ α, (S ∩ tailSet x α).Nonempty

variable {x}

theorem closure_image_Iio_subset (α : OmegaOne) : closure (x '' Iio α) ⊆ initClosure x :=
  subset_iUnion (fun α ↦ closure (x '' Iio α)) α

/-- A countable subset of `initClosure x` has closure inside `initClosure x`. -/
theorem closure_subset_initClosure {C : Set X} (hC : C ⊆ initClosure x) (hc : C.Countable) :
    closure C ⊆ initClosure x := by
  have h : ∀ c : C, ∃ α, (c : X) ∈ closure (x '' Iio α) := fun c ↦ mem_iUnion.1 (hC c.property)
  choose a ha using h
  have := hc.to_subtype
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  have hsub : C ⊆ closure (x '' Iio β) := fun c hc ↦
    closure_mono (image_mono (Iio_subset_Iio (hβ (mem_range_self ⟨c, hc⟩)))) (ha ⟨c, hc⟩)
  exact (closure_minimal hsub isClosed_closure).trans (closure_image_Iio_subset β)

theorem isBdd_tailSet (α : OmegaOne) : IsBdd x (tailSet x α) :=
  ⟨inter_subset_left, fun _ hC hc ↦ subset_inter
    (closure_subset_initClosure (hC.trans inter_subset_left) hc)
    (closure_minimal (hC.trans inter_subset_right) isClosed_closure)⟩

theorem mem_tailSet_self (α : OmegaOne) : x α ∈ tailSet x α := by
  obtain ⟨β, hβ⟩ := exists_gt α
  exact ⟨closure_image_Iio_subset β (subset_closure (mem_image_of_mem x hβ)),
    subset_closure (mem_image_of_mem x (mem_Ici.2 le_rfl))⟩

theorem tailSet_anti {α β : OmegaOne} (h : α ≤ β) : tailSet x β ⊆ tailSet x α :=
  inter_subset_inter_right _ (closure_mono (image_mono (Ici_subset_Ici.2 h)))

theorem tailSet_inter (α β : OmegaOne) : tailSet x α ∩ tailSet x β = tailSet x (max α β) := by
  refine Subset.antisymm ?_ (subset_inter (tailSet_anti (le_max_left _ _))
    (tailSet_anti (le_max_right _ _)))
  rcases le_total α β with h | h
  · rw [max_eq_right h]; exact inter_subset_right
  · rw [max_eq_left h]; exact inter_subset_left

/-- For a free sequence, each point of `initClosure x` lies outside some `tailSet x α`. -/
theorem exists_not_mem_tailSet
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {y : X} (hy : y ∈ initClosure x) : ∃ α, y ∉ tailSet x α := by
  obtain ⟨α, hα⟩ := mem_iUnion.1 hy
  exact ⟨α, fun h ↦ disjoint_left.1 (hfree α) hα h.2⟩

theorem IsBdd.inter {S T : Set X} (hS : IsBdd x S) (hT : IsBdd x T) : IsBdd x (S ∩ T) :=
  ⟨inter_subset_left.trans hS.1, fun C hC hc ↦ subset_inter
    (hS.2 C (hC.trans inter_subset_left) hc) (hT.2 C (hC.trans inter_subset_right) hc)⟩

theorem IsBdd.iInter {S : ℕ → Set X} (hS : ∀ n, IsBdd x (S n)) : IsBdd x (⋂ n, S n) :=
  ⟨(iInter_subset S 0).trans (hS 0).1, fun C hC hc ↦ subset_iInter fun n ↦
    (hS n).2 C (hC.trans (iInter_subset S n)) hc⟩

/-- In a compact space, a decreasing sequence of nonempty sets satisfying `IsBdd x` has nonempty
intersection. -/
theorem nonempty_iInter_of_isBdd [CompactSpace X] {G : ℕ → Set X} (hG : Antitone G)
    (hne : ∀ n, (G n).Nonempty) (hB : ∀ n, IsBdd x (G n)) : (⋂ n, G n).Nonempty := by
  choose g hg using hne
  let K : ℕ → Set X := fun n ↦ closure (g '' Ici n)
  have hK : ∀ n, K n ⊆ G n := fun n ↦ (hB n).2 _
    (by rintro _ ⟨m, hm, rfl⟩; exact hG hm (hg m)) ((Ici n).to_countable.image g)
  have hKne : (⋂ n, K n).Nonempty :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
      (fun n ↦ closure_mono (image_mono (Ici_subset_Ici.2 n.le_succ)))
      (fun n ↦ ⟨g n, subset_closure (mem_image_of_mem g (mem_Ici.2 le_rfl))⟩)
      isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
  exact hKne.mono (iInter_mono hK)

theorem isLarge_initClosure : IsLarge x (initClosure x) :=
  ⟨⟨subset_rfl, fun _ hC hc ↦ closure_subset_initClosure hC hc⟩,
    fun α ↦ ⟨x α, (isBdd_tailSet α).1 (mem_tailSet_self α), mem_tailSet_self α⟩⟩

theorem IsLarge.nonempty {S : Set X} (hS : IsLarge x S) : S.Nonempty :=
  (hS.2 ⊥).mono inter_subset_left

theorem IsLarge.inter_tailSet {S : Set X} (hS : IsLarge x S) (α : OmegaOne) :
    IsLarge x (S ∩ tailSet x α) :=
  ⟨hS.1.inter (isBdd_tailSet α), fun β ↦ by rw [inter_assoc, tailSet_inter]; exact hS.2 _⟩

/-- In a compact space, a decreasing sequence of large sets has large intersection. -/
theorem isLarge_iInter [CompactSpace X] {S : ℕ → Set X} (hanti : Antitone S)
    (hS : ∀ n, IsLarge x (S n)) : IsLarge x (⋂ n, S n) := by
  refine ⟨IsBdd.iInter fun n ↦ (hS n).1, fun α ↦ ?_⟩
  have hne := nonempty_iInter_of_isBdd (G := fun n ↦ S n ∩ tailSet x α)
    (fun _ _ hmn ↦ inter_subset_inter_left _ (hanti hmn)) (fun n ↦ (hS n).2 α)
    (fun n ↦ (hS n).1.inter (isBdd_tailSet α))
  refine hne.mono fun y hy ↦ ?_
  rw [mem_iInter] at hy
  exact ⟨mem_iInter.2 fun n ↦ (hy n).1, (hy 0).2⟩

end Free

/-! ## The sets `bigC A h` -/

section Enlarge

variable {X : Type*} [TopologicalSpace X] {A : (ℕ → ℕ) → Set (X × X)}

theorem ne_of_mem_bigK (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2) {t : List ℕ}
    {p : X × X} (hp : p ∈ bigK A t) : p.1 ≠ p.2 := by
  obtain ⟨f, -, hpf⟩ := mem_iUnion₂.1 hp
  exact (hA f).2 p hpf

omit [TopologicalSpace X] in
theorem bigC_mono (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) {h g : ℕ → ℕ}
    (hhg : h ≤ g) : bigC A h ⊆ bigC A g :=
  iInter_mono fun n ↦ bigK_pre_mono hmono hhg n

omit [TopologicalSpace X] in
/-- If `z n ∈ bigK A (h ↾ n)` for every `n`, then for each `m` the points `z n`, `n ≥ m`, lie in a
single `A g` with `g` extending `h ↾ m`. -/
theorem exists_extends_forall_mem (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
    {h : ℕ → ℕ} (z : ℕ → X × X) (hz : ∀ n, z n ∈ bigK A (pre h n)) (m : ℕ) :
    ∃ g, Extends g (pre h m) ∧ ∀ n, m ≤ n → z n ∈ A g := by
  classical
  have hex : ∀ n, ∃ f : ℕ → ℕ, (∀ i < n, f i = h i) ∧ z n ∈ A f := by
    intro n
    obtain ⟨f, hf, hzf⟩ := mem_iUnion₂.1 (hz n)
    exact ⟨f, extends_pre_iff.1 hf, hzf⟩
  choose f hf hzf using hex
  let g : ℕ → ℕ := fun i ↦
    if i < m then h i else max (h i) ((Finset.range (i + 1)).sup fun k ↦ f k i)
  refine ⟨g, extends_pre_iff.2 fun i hi ↦ by simp only [hi, ↓reduceIte, g],
    fun n hmn ↦ hmono _ _ (fun i ↦ ?_) (hzf n)⟩
  simp only [g]
  split_ifs with hi
  · exact (hf n i (lt_of_lt_of_le hi hmn)).le
  · rcases le_or_gt n i with hni | hni
    · exact le_max_of_le_right (Finset.le_sup (f := fun k ↦ f k i)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hni)))
    · rw [hf n i hni]; exact le_max_left _ _

/-- A cluster point of a sequence with `z n ∈ bigK A (h ↾ n)` lies in `bigC A h`. -/
theorem mem_bigC_of_mapClusterPt (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) [T2Space X] {h : ℕ → ℕ}
    {z : ℕ → X × X} (hz : ∀ n, z n ∈ bigK A (pre h n)) {p : X × X}
    (hp : MapClusterPt p atTop z) : p ∈ bigC A h := by
  refine mem_iInter.2 fun m ↦ ?_
  obtain ⟨g, hg, hzg⟩ := exists_extends_forall_mem hmono z hz m
  have hmem : A g ∈ map z atTop := mem_map.2 (mem_atTop_sets.2 ⟨m, hzg⟩)
  exact subset_bigK hg ((hA g).1.isClosed.closure_subset (ClusterPt.mem_closure_of_mem hp _ hmem))

/-- `bigC A h` contains the closure of each of its countable subsets. -/
theorem closure_subset_bigC (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) [T2Space X] {h : ℕ → ℕ}
    {S : Set (X × X)} (hS : S ⊆ bigC A h) (hc : S.Countable) : closure S ⊆ bigC A h := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · simp only [finite_empty, Finite.isClosed, IsClosed.closure_eq, empty_subset]
  obtain ⟨s, rfl⟩ := hc.exists_eq_range hne
  refine subset_iInter fun m ↦ ?_
  have hz : ∀ n, s (n - m) ∈ bigK A (pre h n) := fun n ↦ mem_iInter.1 (hS (mem_range_self _)) n
  obtain ⟨g, hg, hsg⟩ := exists_extends_forall_mem hmono (fun n ↦ s (n - m)) hz m
  have hsub : range s ⊆ A g := by
    rintro _ ⟨j, rfl⟩
    simpa only [add_tsub_cancel_right] using hsg (j + m) (Nat.le_add_left m j)
  exact ((hA g).1.isClosed.closure_subset_iff.2 hsub).trans (subset_bigK hg)

end Enlarge

/-! ## The slice lemma -/

section Slice

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {A : (ℕ → ℕ) → Set (X × X)} {x : OmegaOne → X}

/-- **Slice lemma.** For a point `y` of `initClosure x` and a large set `B` there are `h` and a
large `B' ⊆ B` with `(y, z) ∈ bigC A h` for every `z ∈ B'`. -/
theorem exists_slice (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
    (hcov : ⋃ α, A α = {p : X × X | p.1 ≠ p.2})
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {y : X} (hy : y ∈ initClosure x) {B : Set X} (hB : IsLarge x B) :
    ∃ h, ∃ B' ⊆ B, IsLarge x B' ∧ ∀ z ∈ B', (y, z) ∈ bigC A h := by
  classical
  obtain ⟨α, hα⟩ := exists_not_mem_tailSet hfree hy
  have hB₁ : IsLarge x (B ∩ tailSet x α) := hB.inter_tailSet α
  have hoff : ∀ z ∈ B ∩ tailSet x α, ∃ f, (y, z) ∈ A f := fun z hz ↦
    mem_iUnion.1 (by rw [hcov]; exact fun hyz ↦ hα (by rw [show y = z from hyz]; exact hz.2))
  have hclaim : ∃ h : ℕ → ℕ, ∀ n γ, ∃ z ∈ B ∩ tailSet x α,
      (y, z) ∈ bigK A (pre h n) ∧ z ∈ tailSet x γ := by
    by_contra hcon
    push Not at hcon
    choose n γ hγ using hcon
    let N : (ℕ → ℕ) → List ℕ := fun h ↦ pre h (n h)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range (γ ∘ Function.invFun N))
    obtain ⟨z, hzB, hzb⟩ := hB₁.2 b
    obtain ⟨f, hf⟩ := hoff z hzB
    have hh' : N (Function.invFun N (N f)) = N f := Function.invFun_eq ⟨f, rfl⟩
    have hK : (y, z) ∈ bigK A (N (Function.invFun N (N f))) := by
      rw [hh']; exact subset_bigK (extends_pre_self f _) hf
    exact hγ _ z hzB hK (tailSet_anti (hb (mem_range_self (N f))) hzb)
  obtain ⟨h, hh⟩ := hclaim
  have hcont : Continuous fun z : X ↦ (y, z) := Continuous.prodMk_right y
  refine ⟨h, {z | z ∈ B ∩ tailSet x α ∧ (y, z) ∈ bigC A h}, fun z hz ↦ hz.1.1,
    ⟨⟨fun z hz ↦ hB₁.1.1 hz.1, fun C hC hc ↦ ?_⟩, fun γ ↦ ?_⟩, fun z hz ↦ hz.2⟩
  · intro w hw
    refine ⟨hB₁.1.2 C (fun z hz ↦ (hC hz).1) hc hw, ?_⟩
    have h1 : (y, w) ∈ closure ((fun z ↦ (y, z)) '' C) :=
      image_closure_subset_closure_image hcont (mem_image_of_mem _ hw)
    exact closure_subset_bigC hA hmono (by rintro _ ⟨z, hz, rfl⟩; exact (hC hz).2)
      (hc.image _) h1
  · choose z hzB hzK hzγ using hh
    have hD : IsBdd x (B ∩ tailSet x α ∩ tailSet x γ) := hB₁.1.inter (isBdd_tailSet γ)
    have hrange : range (fun n ↦ z n γ) ⊆ B ∩ tailSet x α ∩ tailSet x γ := by
      rintro _ ⟨n, rfl⟩; exact ⟨hzB n γ, hzγ n γ⟩
    obtain ⟨p, hp⟩ : ∃ p, MapClusterPt p atTop (fun n ↦ z n γ) :=
      exists_clusterPt_of_compactSpace _
    have hpcl : p ∈ closure (range fun n ↦ z n γ) :=
      ClusterPt.mem_closure_of_mem hp _ (mem_map.2 (univ_mem' fun n ↦ mem_range_self n))
    have hpD := hD.2 _ hrange (countable_range _) hpcl
    exact ⟨p, ⟨hpD.1, mem_bigC_of_mapClusterPt hA hmono (z := fun n ↦ (y, z n γ))
      (fun n ↦ hzK n γ) (hp.tendsto_comp (hcont.tendsto p))⟩, hpD.2⟩

end Slice

/-! ## The main argument -/

/-- `Good A x t B`: some point `y ∈ B`, some `h` extending `t` and some large `B' ⊆ B` satisfy
`(y, z) ∈ bigC A h` for every `z ∈ B'`. -/
def Good {X : Type*} [TopologicalSpace X] (A : (ℕ → ℕ) → Set (X × X)) (x : OmegaOne → X)
    (t : List ℕ) (B : Set X) : Prop :=
  ∃ y ∈ B, ∃ h, Extends h t ∧ ∃ B' ⊆ B, IsLarge x B' ∧ ∀ z ∈ B', (y, z) ∈ bigC A h

/-- A compact Hausdorff space with a `ℙ`-diagonal has no free sequence of length `ω₁`. -/
theorem false_of_freeSequence {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hP : HasPDiagonal X) (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α))) : False := by
  classical
  obtain ⟨A, hA, hmono, hcov⟩ := hP
  obtain ⟨e, he⟩ := exists_surjective_nat (List ℕ)
  -- Thinning along the enumeration `e` of the finite sequences.
  obtain ⟨next, hnext⟩ : ∃ next : ℕ → Set X → Set X, ∀ n W, next n W ⊆ W ∧
      (IsLarge x W → IsLarge x (next n W)) ∧
      ((∃ B ⊆ W, IsLarge x B ∧ ¬ Good A x (e n) B) → ¬ Good A x (e n) (next n W)) := by
    refine ⟨fun n W ↦ if hex : ∃ B ⊆ W, IsLarge x B ∧ ¬ Good A x (e n) B then hex.choose else W,
      fun n W ↦ ?_⟩
    dsimp only
    split_ifs with hex
    · exact ⟨hex.choose_spec.1, fun _ ↦ hex.choose_spec.2.1, fun _ ↦ hex.choose_spec.2.2⟩
    · exact ⟨subset_rfl, id, fun h ↦ absurd h hex⟩
  obtain ⟨Z, hZ0, hZsucc⟩ : ∃ Z : ℕ → Set X, Z 0 = initClosure x ∧ ∀ n, Z (n + 1) = next n (Z n) :=
    ⟨fun n ↦ Nat.rec (motive := fun _ ↦ Set X) (initClosure x) next n, rfl, fun _ ↦ rfl⟩
  have hZlarge : ∀ n, IsLarge x (Z n) := by
    intro n
    induction n with
    | zero => rw [hZ0]; exact isLarge_initClosure
    | succ n ih => rw [hZsucc]; exact (hnext n _).2.1 ih
  have hZanti : Antitone Z :=
    antitone_nat_of_succ_le fun n ↦ by rw [hZsucc]; exact (hnext n _).1
  have hZω : IsLarge x (⋂ n, Z n) := isLarge_iInter hZanti hZlarge
  obtain ⟨y, hy⟩ := hZω.nonempty
  obtain ⟨h₀, Ast, hAstZ, hAst, hyAst⟩ := exists_slice hA hmono hcov hfree (hZω.1.1 hy) hZω
  have hclaim : ∀ m B, B ⊆ ⋂ n, Z n → IsLarge x B → Good A x (pre h₀ m) B := by
    intro m B hBZ hB
    obtain ⟨n, hn⟩ := he (pre h₀ m)
    by_contra hPB
    rw [← hn] at hPB
    have hnot := (hnext n (Z n)).2.2 ⟨B, hBZ.trans (iInter_subset Z n), hB, hPB⟩
    rw [← hZsucc] at hnot
    exact hnot ⟨y, iInter_subset Z (n + 1) hy, h₀, hn ▸ extends_pre_self h₀ m, Ast,
      hAstZ.trans (iInter_subset Z (n + 1)), hAst, hyAst⟩
  -- The final recursion.
  have hstep : ∀ (m : ℕ) (B : Set X), ∃ (y : X) (h : ℕ → ℕ) (B' : Set X),
      (B ⊆ ⋂ n, Z n ∧ IsLarge x B) → (B' ⊆ B ∧ IsLarge x B' ∧ y ∈ B ∧
        Extends h (pre h₀ m) ∧ ∀ z ∈ B', (y, z) ∈ bigC A h) := by
    intro m B
    by_cases hB : B ⊆ ⋂ n, Z n ∧ IsLarge x B
    · obtain ⟨y, hyB, h, hh, B', hB'B, hB', hyB'⟩ := hclaim m B hB.1 hB.2
      exact ⟨y, h, B', fun _ ↦ ⟨hB'B, hB', hyB, hh, hyB'⟩⟩
    · exact ⟨x ⊥, h₀, ∅, fun hB' ↦ absurd hB' hB⟩
  choose ys hs Bn hBn using hstep
  obtain ⟨Bs, hBs0, hBsucc⟩ : ∃ Bs : ℕ → Set X, Bs 0 = ⋂ n, Z n ∧
      ∀ m, Bs (m + 1) = Bn m (Bs m) :=
    ⟨fun m ↦ Nat.rec (motive := fun _ ↦ Set X) (⋂ n, Z n) Bn m, rfl, fun _ ↦ rfl⟩
  have hQ : ∀ m, Bs m ⊆ ⋂ n, Z n ∧ IsLarge x (Bs m) := by
    intro m
    induction m with
    | zero => rw [hBs0]; exact ⟨subset_rfl, hZω⟩
    | succ m ih =>
      rw [hBsucc]
      have h' := hBn m _ ih
      exact ⟨h'.1.trans ih.1, h'.2.1⟩
  have hspec := fun m ↦ hBn m (Bs m) (hQ m)
  set y' : ℕ → X := fun m ↦ ys m (Bs m)
  set h' : ℕ → ℕ → ℕ := fun m ↦ hs m (Bs m)
  have hanti : Antitone Bs :=
    antitone_nat_of_succ_le fun m ↦ by rw [hBsucc]; exact (hspec m).1
  have hpair : ∀ i j, i < j → (y' i, y' j) ∈ bigC A (h' i) := by
    intro i j hij
    have hj : y' j ∈ Bs (i + 1) := hanti hij (hspec j).2.2.1
    rw [hBsucc] at hj
    exact (hspec i).2.2.2.2 _ hj
  let hs' : ℕ → ℕ := fun i ↦ max (h₀ i) ((Finset.range (i + 1)).sup fun m ↦ h' m i)
  have hle : ∀ m, h' m ≤ hs' := by
    intro m i
    rcases le_or_gt m i with hmi | hmi
    · exact le_max_of_le_right (Finset.le_sup (f := fun m ↦ h' m i)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hmi)))
    · change hs m (Bs m) i ≤ hs' i
      rw [extends_pre_iff.1 (hspec m).2.2.2.1 i hmi]; exact le_max_left _ _
  let S : Set (X × X) := (fun q : ℕ × ℕ ↦ (y' q.1, y' q.2)) '' {q | q.1 < q.2}
  have hS : S ⊆ bigC A hs' := by
    rintro _ ⟨q, hq, rfl⟩
    exact bigC_mono hmono (hle q.1) (hpair q.1 q.2 hq)
  obtain ⟨p, hp⟩ : ∃ p, MapClusterPt p atTop y' := exists_clusterPt_of_compactSpace _
  have hpp : (p, p) ∈ closure S := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hU
    have hfr := frequently_atTop.1 (hp.frequently (inter_mem hu hv))
    obtain ⟨i, -, hi⟩ := hfr 0
    obtain ⟨j, hj, hj'⟩ := hfr (i + 1)
    exact ⟨(y' i, y' j), huv ⟨hi.1, hj'.2⟩, ⟨(i, j), show i < j by omega, rfl⟩⟩
  have hpC := closure_subset_bigC hA hmono hS ({q : ℕ × ℕ | q.1 < q.2}.to_countable.image _) hpp
  exact ne_of_mem_bigK hA (mem_iInter.1 hpC 0) rfl

end NoFree

/-- A compact Hausdorff space with a `ℙ`-diagonal is countably tight. -/
theorem countablyTightSpace_of_hasPDiagonal {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hP : HasPDiagonal X) : CountablyTightSpace X := by
  by_contra hnt
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hnt
  exact NoFree.false_of_freeSequence hP x hx

/-- **Dow and Hart.** A compact Hausdorff space with a `ℙ`-diagonal is metrizable. -/
theorem metrizableSpace_of_hasPDiagonal {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hP : HasPDiagonal X) : TopologicalSpace.MetrizableSpace X :=
  have := countablyTightSpace_of_hasPDiagonal hP
  metrizableSpace_of_hasPDiagonal_of_countablyTight hP

/-- The catalogue statement: a compact Hausdorff space whose off-diagonal is dominated by `ℕ^ℕ` is
metrizable. -/
theorem compactOffDiagonalDominatedByIrrationalsMetrizable :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable := by
  intro K _ _ _ hP
  exact metrizableSpace_of_hasPDiagonal hP

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_007

-- Source: TbeOp1090/Cases.lean
section _Consolidated_008

/-!
# Monotone covers of a cylinder in `2^{ω₁}` have a big member

Let `K f`, `f : ℕ → ℕ`, be closed subsets of the Cantor cube `ω₁ → Bool`, monotone for the
pointwise order, covering a cylinder `cyl D₀ r₀` over a countable set. Dow and Hart showed that
some `K f ∩ cyl D₀ r₀` is big. Their proof splits into three cases according to the bounding and
dominating numbers; we phrase the cases without naming these cardinals:

* case A: some family `F : ω₁ → (ℕ → ℕ)` dominates every function pointwise (`𝔡 = ℵ₁`);
* case C: every family `F : ω₁ → (ℕ → ℕ)` is bounded modulo finite sets (`𝔟 > ℵ₁`);
* case B: neither (`𝔡 > 𝔟 = ℵ₁`). This case uses a statement that Dow and Hart attribute to
  Todorčević; it is stated here as the proposition `TodorcevicLemma` and taken as a hypothesis
  (it is proved in `TodDensity.lean` and `TodJump.lean`).

## Main results

* `exists_bigAbove_caseA`, `exists_bigAbove_caseC`, `exists_bigAbove_caseB`;
* `exists_bigAbove_of_todorcevic`: the covering lemma, given `TodorcevicLemma`;
* `bigCoverProperty_of_todorcevic`: `BigCoverProperty OmegaOne`, given `TodorcevicLemma`.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  lemma on order-preserving covers of `2^{ω₁}` and the remarks following it.
* S. Todorčević, *Partition Problems in Topology*, Contemp. Math. 84, AMS, 1989, Theorem 1.3,
  as cited by Dow and Hart (the book was not consulted).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-! ## Generalities -/

/-- Building a sequence by choosing each term from the previous one. -/
theorem exists_seq_of_step {α : Type*} (P : ℕ → α → Prop) (R : ℕ → α → α → Prop) (a₀ : α)
    (h₀ : P 0 a₀) (hstep : ∀ n a, P n a → ∃ b, P (n + 1) b ∧ R n a b) :
    ∃ s : ℕ → α, s 0 = a₀ ∧ ∀ n, P n (s n) ∧ R n (s n) (s (n + 1)) := by
  classical
  let next : ℕ → α → α := fun n a ↦ if h : P n a then (hstep n a h).choose else a
  let s : ℕ → α := fun n ↦ Nat.rec a₀ (fun n a ↦ next n a) n
  have hsucc : ∀ n, s (n + 1) = next n (s n) := fun _ ↦ rfl
  have hP : ∀ n, P n (s n) := by
    intro n
    induction n with
    | zero => exact h₀
    | succ n ih =>
      rw [hsucc]; simp only [next, dite_eq_left_of_eq_true (eq_true ih)]
      exact (hstep n _ ih).choose_spec.1
  refine ⟨s, rfl, fun n ↦ ⟨hP n, ?_⟩⟩
  rw [hsucc]; simp only [next, dite_eq_left_of_eq_true (eq_true (hP n))]
  exact (hstep n _ (hP n)).choose_spec.2

/-- If each function of a sequence agrees with the previous one below its index, the sequence
stabilizes pointwise to a limit agreeing with the `n`-th function below `n`. -/
theorem exists_limit_of_stable (g : ℕ → ℕ → ℕ) (hg : ∀ n, ∀ i < n, g (n + 1) i = g n i) :
    ∃ h : ℕ → ℕ, ∀ n, ∀ i < n, g n i = h i := by
  have hstab : ∀ i n m, i < n → n ≤ m → g m i = g n i := by
    intro i n m hin hnm
    induction m, hnm using Nat.le_induction with
    | base => rfl
    | succ m hm ih => exact (hg m i (lt_of_lt_of_le hin hm)).trans ih
  exact ⟨fun i ↦ g (i + 1) i, fun n i hi ↦ hstab i (i + 1) n (Nat.lt_succ_self i) hi⟩

/-- An equivalence between finite subsets of `ω₁ × Bool` and `ω₁`. -/
theorem nonempty_equiv_finset : Nonempty (Finset (OmegaOne × Bool) ≃ OmegaOne) := by
  rw [← Cardinal.eq, Cardinal.mk_finset_of_infinite, Cardinal.mk_prod, Cardinal.lift_id,
    Cardinal.lift_id, Cardinal.mk_bool]
  exact Cardinal.mul_eq_left (Cardinal.aleph0_le_mk _)
    (le_trans (by norm_num) (Cardinal.aleph0_le_mk _)) two_ne_zero

/-- An equivalence between `ω₁ × ℕ` and `ω₁`. -/
theorem nonempty_equiv_prod_nat : Nonempty (OmegaOne × ℕ ≃ OmegaOne) := by
  rw [← Cardinal.eq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
  exact Cardinal.mul_eq_left (Cardinal.aleph0_le_mk _) (Cardinal.aleph0_le_mk _)
    Cardinal.aleph0_ne_zero

/-! ## Extensions of countable conditions -/

/-- `(D', r')` extends `(D, r)`: `D ⊆ D'` and `r'` agrees with `r` on `D`. -/
def Ext (D : Set OmegaOne) (r : OmegaOne → Bool) (D' : Set OmegaOne) (r' : OmegaOne → Bool) :
    Prop :=
  D ⊆ D' ∧ ∀ γ ∈ D, r' γ = r γ

theorem Ext.refl (D : Set OmegaOne) (r : OmegaOne → Bool) : Ext D r D r :=
  ⟨subset_rfl, fun _ _ ↦ rfl⟩

theorem Ext.trans {D D' D'' : Set OmegaOne} {r r' r'' : OmegaOne → Bool} (h : Ext D r D' r')
    (h' : Ext D' r' D'' r'') : Ext D r D'' r'' :=
  ⟨h.1.trans h'.1, fun γ hγ ↦ (h'.2 γ (h.1 hγ)).trans (h.2 γ hγ)⟩

theorem Ext.cyl_subset {D D' : Set OmegaOne} {r r' : OmegaOne → Bool} (h : Ext D r D' r') :
    cyl D' r' ⊆ cyl D r :=
  cyl_subset_cyl h.1 h.2

/-- A sequence of countable conditions, each extending the previous one, has a countable
common extension. -/
theorem exists_ext_of_chain (D : ℕ → Set OmegaOne) (r : ℕ → OmegaOne → Bool)
    (hD : ∀ n, (D n).Countable) (hc : ∀ n, Ext (D n) (r n) (D (n + 1)) (r (n + 1))) :
    ∃ D' r', D'.Countable ∧ ∀ n, Ext (D n) (r n) D' r' := by
  classical
  have hmono : ∀ n m, n ≤ m → Ext (D n) (r n) (D m) (r m) := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact Ext.refl _ _
    | succ m _ ih => exact ih.trans (hc m)
  refine ⟨⋃ n, D n, fun γ ↦ if h : ∃ n, γ ∈ D n then r (Nat.find h) γ else false,
    countable_iUnion hD, fun n ↦ ⟨subset_iUnion D n, fun γ hγ ↦ ?_⟩⟩
  have hex : ∃ n, γ ∈ D n := ⟨n, hγ⟩
  simp only [hex, ↓reduceDIte]
  exact ((hmono _ n (Nat.find_min' hex hγ)).2 γ (Nat.find_spec hex)).symm

/-- A transfinite version: if every countable extension of `(D₀, r₀)` can be extended so as to
satisfy `Q α`, then a single point lies in cylinders satisfying every `Q α`. -/
theorem exists_point_of_step {D₀ : Set OmegaOne} (hD₀ : D₀.Countable) (r₀ : OmegaOne → Bool)
    (Q : OmegaOne → Set OmegaOne → (OmegaOne → Bool) → Prop)
    (hQ : ∀ α D r, D.Countable → Ext D₀ r₀ D r →
      ∃ D' r', D'.Countable ∧ Ext D r D' r' ∧ Q α D' r') :
    ∃ x ∈ cyl D₀ r₀, ∀ α, ∃ D r, Q α D r ∧ x ∈ cyl D r := by
  classical
  let C := Set OmegaOne × (OmegaOne → Bool)
  let Good : C → Prop := fun c ↦ c.1.Countable ∧ Ext D₀ r₀ c.1 c.2
  let step : OmegaOne → C → C := fun α c ↦
    if h : Good c then ((hQ α c.1 c.2 h.1 h.2).choose, (hQ α c.1 c.2 h.1 h.2).choose_spec.choose)
    else c
  have hstep : ∀ α c, Good c → Good (step α c) ∧ Ext c.1 c.2 (step α c).1 (step α c).2 ∧
      Q α (step α c).1 (step α c).2 := by
    intro α c hc
    simp only [step, hc, ↓reduceDIte]
    obtain ⟨h1, h2, h3⟩ := (hQ α c.1 c.2 hc.1 hc.2).choose_spec.choose_spec
    exact ⟨⟨h1, hc.2.trans h2⟩, h2, h3⟩
  let U : (α : OmegaOne) → ((β : OmegaOne) → β < α → C) → C := fun α G ↦
    (D₀ ∪ ⋃ β, ⋃ (hβ : β < α), (G β hβ).1, fun γ ↦
      if h : ∃ β, ∃ hβ : β < α, γ ∈ (G β hβ).1 then (G h.choose h.choose_spec.choose).2 γ
      else r₀ γ)
  let c : OmegaOne → C := wellFounded_lt.fix fun α G ↦ step α (U α G)
  have hc : ∀ α, c α = step α (U α fun β _ ↦ c β) := fun α ↦
    wellFounded_lt.fix_eq _ α
  -- The invariant.
  have hinv : ∀ α, Good (c α) ∧ Q α (c α).1 (c α).2 ∧
      ∀ β < α, Ext (c β).1 (c β).2 (c α).1 (c α).2 := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
    -- Properties of the union of the earlier conditions.
    have hcomp : ∀ β β', β < α → β' < α → ∀ γ ∈ (c β).1, γ ∈ (c β').1 →
        (c β).2 γ = (c β').2 γ := by
      intro β β' hβ hβ' γ hγ hγ'
      rcases lt_trichotomy β β' with h | rfl | h
      · exact ((ih β' hβ').2.2 β h).2 γ hγ |>.symm
      · rfl
      · exact ((ih β hβ).2.2 β' h).2 γ hγ'
    set u := U α fun β _ ↦ c β with hu
    have hgood : Good u := by
      refine ⟨hD₀.union ?_, subset_union_left, fun γ hγ ↦ ?_⟩
      · exact (OmegaOne.countable_Iio α).biUnion fun β hβ ↦ (ih β hβ).1.1
      · simp only [hu, U]
        split_ifs with h
        · exact (ih _ h.choose_spec.choose).1.2.2 γ hγ
        · rfl
    have hext : ∀ β < α, Ext (c β).1 (c β).2 u.1 u.2 := by
      intro β hβ
      refine ⟨fun γ hγ ↦ Or.inr (mem_iUnion₂.2 ⟨β, hβ, hγ⟩), fun γ hγ ↦ ?_⟩
      have h : ∃ β, ∃ hβ : β < α, γ ∈ (c β).1 := ⟨β, hβ, hγ⟩
      simp only [hu, U, h, ↓reduceDIte]
      exact hcomp _ _ h.choose_spec.choose hβ γ h.choose_spec.choose_spec hγ
    obtain ⟨h1, h2, h3⟩ := hstep α u hgood
    rw [hc α]
    exact ⟨h1, h3, fun β hβ ↦ (hext β hβ).trans h2⟩
  -- The point.
  let x : OmegaOne → Bool := fun γ ↦ if h : ∃ α, γ ∈ (c α).1 then (c h.choose).2 γ else r₀ γ
  have hx : ∀ α, x ∈ cyl (c α).1 (c α).2 := by
    intro α γ hγ
    have h : ∃ α, γ ∈ (c α).1 := ⟨α, hγ⟩
    simp only [x, h, ↓reduceDIte]
    rcases lt_trichotomy h.choose α with hl | he | hl
    · exact ((hinv α).2.2 _ hl).2 γ h.choose_spec |>.symm
    · rw [he]
    · exact ((hinv _).2.2 α hl).2 γ hγ
  refine ⟨x, fun γ hγ ↦ ?_, fun α ↦ ⟨_, _, (hinv α).2.1, hx α⟩⟩
  have hα := (hinv ⊥).1.2
  exact (hx ⊥ γ (hα.1 hγ)).trans (hα.2 γ hγ)

/-! ## The sets `cubeK K t` -/

section CubeK

variable {K : (ℕ → ℕ) → Set (OmegaOne → Bool)}

/-- The union of the sets `K f` over the functions `f` extending `t`. -/
def cubeK (K : (ℕ → ℕ) → Set (OmegaOne → Bool)) (t : List ℕ) : Set (OmegaOne → Bool) :=
  ⋃ f, ⋃ (_ : Extends f t), K f

theorem subset_cubeK {f : ℕ → ℕ} {t : List ℕ} (hf : Extends f t) : K f ⊆ cubeK K t :=
  fun _ hp ↦ mem_iUnion₂.2 ⟨f, hf, hp⟩

theorem cubeK_pre_congr {g h : ℕ → ℕ} {n : ℕ} (hgh : ∀ i < n, g i = h i) :
    cubeK K (pre g n) = cubeK K (pre h n) := by
  ext x
  simp only [cubeK, mem_iUnion, extends_pre_iff, exists_prop]
  constructor
  · rintro ⟨f, hf, hx⟩; exact ⟨f, fun i hi ↦ (hf i hi).trans (hgh i hi), hx⟩
  · rintro ⟨f, hf, hx⟩; exact ⟨f, fun i hi ↦ (hf i hi).trans (hgh i hi).symm, hx⟩

theorem cubeK_pre_zero (g : ℕ → ℕ) : cubeK K (pre g 0) = ⋃ f, K f := by
  ext x
  simp only [cubeK, extends_pre_iff, not_lt_zero, IsEmpty.forall_iff, implies_true, iUnion_true,
      mem_iUnion]

theorem cubeK_pre_eq_iUnion (g : ℕ → ℕ) (n : ℕ) :
    cubeK K (pre g n) = ⋃ k, cubeK K (pre (Function.update g n k) (n + 1)) := by
  ext x
  simp only [cubeK, mem_iUnion, extends_pre_iff, exists_prop]
  constructor
  · rintro ⟨f, hf, hx⟩
    refine ⟨f n, f, fun i hi ↦ ?_, hx⟩
    rcases (Nat.lt_succ_iff.1 hi).eq_or_lt with rfl | hi'
    · simp only [Function.update_self]
    · rw [Function.update_of_ne hi'.ne, hf i hi']
  · rintro ⟨k, f, hf, hx⟩
    refine ⟨f, fun i hi ↦ ?_, hx⟩
    rw [hf i (Nat.lt_succ_of_lt hi), Function.update_of_ne hi.ne]

end CubeK

/-! ## The three cases -/

/-- The finite set of coordinates of a finite subset of `ω₁ × Bool`. -/
def fstSet (p : Finset (OmegaOne × Bool)) : Finset OmegaOne := p.image Prod.fst

/-- The values read off a finite subset of `ω₁ × Bool`. -/
def sndFun (p : Finset (OmegaOne × Bool)) : OmegaOne → Bool := fun α ↦ decide ((α, true) ∈ p)

/-- The graph of `v` on `s`. -/
def graphOn (s : Finset OmegaOne) (v : OmegaOne → Bool) : Finset (OmegaOne × Bool) :=
  s.image fun α ↦ (α, v α)

theorem fstSet_graphOn (s : Finset OmegaOne) (v : OmegaOne → Bool) :
    fstSet (graphOn s v) = s := by
  ext α
  simp only [fstSet, graphOn, Finset.mem_image, exists_exists_and_eq_and, exists_eq_right]

theorem box_graphOn (s : Finset OmegaOne) (v : OmegaOne → Bool) :
    box (fstSet (graphOn s v)) (sndFun (graphOn s v)) = box s v := by
  rw [fstSet_graphOn]
  ext x
  simp only [box, mem_ofPred_eq]
  refine forall₂_congr fun α hα ↦ ?_
  have : sndFun (graphOn s v) α = v α := by
    simp only [sndFun, graphOn, Finset.mem_image, Prod.mk.injEq]
    cases hv : v α
    · simp only [decide_eq_false_iff_not, not_exists, not_and]
      intro β _ h1 h2
      subst h1
      rw [hv] at h2
      exact Bool.false_ne_true h2
    · simp only [decide_eq_true_eq]
      exact ⟨α, hα, rfl, hv⟩
  rw [this]

variable {K : (ℕ → ℕ) → Set (OmegaOne → Bool)} (hKc : ∀ f, IsClosed (K f))
  (hKm : ∀ f g : ℕ → ℕ, (∀ n, f n ≤ g n) → K f ⊆ K g) {D₀ : Set OmegaOne} (hD₀ : D₀.Countable)
  {r₀ : OmegaOne → Bool} (hcov : cyl D₀ r₀ ⊆ ⋃ f, K f)

include hKc hKm hD₀ hcov in
/-- **Case A** (`𝔡 = ℵ₁`): a family indexed by `ω₁` dominates every function pointwise. -/
theorem exists_bigAbove_caseA (hA : ∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, g ≤ F α) :
    ∃ f, BigAbove (K f ∩ cyl D₀ r₀) := by
  by_contra hno
  obtain ⟨F, hF⟩ := hA
  obtain ⟨x, hx₀, hx⟩ := exists_point_of_step hD₀ r₀
    (fun α D r ↦ Disjoint (cyl D r) (K (F α))) (by
      intro α D r hD hext
      by_cases hsub : cyl D r ⊆ K (F α)
      · exact absurd ⟨F α, (bigAbove_cyl hD r).mono
          (subset_inter hsub hext.cyl_subset)⟩ hno
      obtain ⟨y, hy, I, hI⟩ := exists_cyl_disjoint (hKc (F α)) hsub
      exact ⟨D ∪ I, y, hD.union I.countable_toSet, ⟨subset_union_left, hy⟩, hI⟩)
  obtain ⟨f, hxf⟩ := mem_iUnion.1 (hcov hx₀)
  obtain ⟨α, hα⟩ := hF f
  obtain ⟨D, r, hdisj, hxD⟩ := hx α
  exact Set.disjoint_left.1 hdisj hxD (hKm f (F α) hα hxf)

/-- `S` meets every cylinder over a countable set refining `cyl D r`, that is, `S` is dense in
`cyl D r` for the `G_δ`-topology. -/
def GDense (S : Set (OmegaOne → Bool)) (D : Set OmegaOne) (r : OmegaOne → Bool) : Prop :=
  ∀ D' r', D'.Countable → Ext D r D' r' → (S ∩ cyl D' r').Nonempty

theorem GDense.ext {S : Set (OmegaOne → Bool)} {D D' : Set OmegaOne} {r r' : OmegaOne → Bool}
    (h : GDense S D r) (he : Ext D r D' r') : GDense S D' r' :=
  fun D'' r'' hc he' ↦ h D'' r'' hc (he.trans he')

omit hKc hKm hD₀ hcov in
/-- If `cubeK K (g ↾ n)` is `G_δ`-dense in a cylinder, some one-step extension is `G_δ`-dense in a
smaller cylinder. -/
theorem exists_gDense_succ {D : Set OmegaOne} {r : OmegaOne → Bool} (hD : D.Countable)
    (g : ℕ → ℕ) (n : ℕ) (h : GDense (cubeK K (pre g n)) D r) :
    ∃ k D' r', D'.Countable ∧ Ext D r D' r' ∧
      GDense (cubeK K (pre (Function.update g n k) (n + 1))) D' r' := by
  by_contra hno
  have hno' : ∀ k D' r', D'.Countable → Ext D r D' r' → ∃ D'' r'', D''.Countable ∧
      Ext D' r' D'' r'' ∧ cubeK K (pre (Function.update g n k) (n + 1)) ∩ cyl D'' r'' = ∅ := by
    intro k D' r' hc he
    by_contra hcon
    refine hno ⟨k, D', r', hc, he, fun D'' r'' hc'' he'' ↦ ?_⟩
    by_contra hne
    exact hcon ⟨D'', r'', hc'', he'', not_nonempty_iff_eq_empty.1 hne⟩
  -- A countable sequence of cylinders killing every extension.
  have hstep : ∀ (k : ℕ) (st : Set OmegaOne × (OmegaOne → Bool)),
      st.1.Countable ∧ Ext D r st.1 st.2 → ∃ st' : Set OmegaOne × (OmegaOne → Bool),
        (st'.1.Countable ∧ Ext D r st'.1 st'.2) ∧ (Ext st.1 st.2 st'.1 st'.2 ∧
          cubeK K (pre (Function.update g n k) (n + 1)) ∩ cyl st'.1 st'.2 = ∅) := by
    intro k st ⟨hc, he⟩
    obtain ⟨D'', r'', hc'', he'', hemp⟩ := hno' k st.1 st.2 hc he
    exact ⟨(D'', r''), ⟨hc'', he.trans he''⟩, he'', hemp⟩
  obtain ⟨s, hs0, hs⟩ := exists_seq_of_step _ _ (D, r) ⟨hD, Ext.refl D r⟩ hstep
  obtain ⟨Dω, rω, hDω, hext⟩ := exists_ext_of_chain (fun k ↦ (s k).1) (fun k ↦ (s k).2)
    (fun k ↦ (hs k).1.1) (fun k ↦ (hs k).2.1)
  obtain ⟨x, hxK, hxc⟩ := h Dω rω hDω (by simpa only [hs0] using hext 0)
  rw [cubeK_pre_eq_iUnion] at hxK
  obtain ⟨k, hk⟩ := mem_iUnion.1 hxK
  have hx : x ∈ cubeK K (pre (Function.update g n k) (n + 1)) ∩
      cyl (s (k + 1)).1 (s (k + 1)).2 := ⟨hk, (hext (k + 1)).cyl_subset hxc⟩
  rw [(hs k).2.2] at hx
  exact hx

include hKm hD₀ hcov in
/-- **Case C** (`𝔟 > ℵ₁`): every family indexed by `ω₁` is bounded modulo finite sets. -/
theorem exists_bigAbove_caseC
    (hC : ∀ F : OmegaOne → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ α, F α ≤ᶠ[atTop] g) :
    ∃ f, BigAbove (K f ∩ cyl D₀ r₀) := by
  classical
  obtain ⟨e⟩ := nonempty_equiv_finset
  have hC' : ∀ H : Finset (OmegaOne × Bool) → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ p, H p ≤ᶠ[atTop] g := by
    intro H
    obtain ⟨g, hg⟩ := hC (H ∘ e.symm)
    exact ⟨g, fun p ↦ by simpa only [Function.comp_apply, Equiv.symm_apply_apply] using hg (e p)⟩
  -- The tree argument.
  let St := (ℕ → ℕ) × Set OmegaOne × (OmegaOne → Bool)
  have h0 : GDense (cubeK K (pre 0 0)) D₀ r₀ := by
    intro D' r' _ he
    refine ⟨r', ?_, mem_cyl_self _ _⟩
    rw [cubeK_pre_zero]
    exact hcov (he.cyl_subset (mem_cyl_self _ _))
  have hstep : ∀ (n : ℕ) (st : St), (st.2.1.Countable ∧ Ext D₀ r₀ st.2.1 st.2.2 ∧
      GDense (cubeK K (pre st.1 n)) st.2.1 st.2.2) → ∃ st' : St,
        (st'.2.1.Countable ∧ Ext D₀ r₀ st'.2.1 st'.2.2 ∧
          GDense (cubeK K (pre st'.1 (n + 1))) st'.2.1 st'.2.2) ∧
        ((∀ i < n, st'.1 i = st.1 i) ∧ Ext st.2.1 st.2.2 st'.2.1 st'.2.2) := by
    rintro n ⟨g, D, r⟩ ⟨hD, he, hG⟩
    obtain ⟨k, D', r', hD', he', hG'⟩ := exists_gDense_succ hD g n hG
    exact ⟨(Function.update g n k, D', r'), ⟨hD', he.trans he', hG'⟩,
      fun i hi ↦ Function.update_of_ne hi.ne _ _, he'⟩
  obtain ⟨s, hs0, hs⟩ := exists_seq_of_step _ _ ((0 : ℕ → ℕ), D₀, r₀)
    ⟨hD₀, Ext.refl D₀ r₀, h0⟩ hstep
  obtain ⟨h, hh⟩ := exists_limit_of_stable (fun n ↦ (s n).1) fun n ↦ (hs n).2.1
  obtain ⟨D, r, hD, hext⟩ := exists_ext_of_chain (fun n ↦ (s n).2.1) (fun n ↦ (s n).2.2)
    (fun n ↦ (hs n).1.1) (fun n ↦ (hs n).2.2)
  have hG : ∀ n, GDense (cubeK K (pre h n)) D r := fun n ↦ by
    rw [← cubeK_pre_congr (hh n)]
    exact (hs n).1.2.2.ext (hext n)
  have he₀ : Ext D₀ r₀ D r := (hs 0).1.2.1.trans (hext 0)
  obtain ⟨δ, hδ⟩ := exists_forall_lt_of_countable hD
  -- Witnesses for each basic set above `δ`.
  have hwit : ∀ p : Finset (OmegaOne × Bool), (∀ α ∈ fstSet p, δ ≤ α) → ∀ n, ∃ f,
      Extends f (pre h n) ∧ (K f ∩ cyl D r ∩ box (fstSet p) (sndFun p)).Nonempty := by
    intro p hp n
    have he : Ext D r (D ∪ fstSet p) fun γ ↦ if γ ∈ D then r γ else sndFun p γ :=
      ⟨subset_union_left, fun γ hγ ↦ by simp only [hγ, ↓reduceIte]⟩
    obtain ⟨x, hxK, hxc⟩ := hG n _ _ (hD.union (fstSet p).countable_toSet) he
    obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.1 hxK
    refine ⟨f, hf, x, ⟨hxf, he.cyl_subset hxc⟩, fun α hα ↦ ?_⟩
    have hαD : α ∉ D := fun h' ↦ absurd (hp α hα) (not_le.2 (hδ α h'))
    simpa only [hαD, ↓reduceIte] using hxc α (Or.inr hα)
  choose F hFext hFne using hwit
  let H : Finset (OmegaOne × Bool) → ℕ → ℕ := fun p ↦
    if hp : ∀ α ∈ fstSet p, δ ≤ α then
      fun m ↦ max (h m) ((Finset.range (m + 1)).sup fun n ↦ F p hp n m)
    else 0
  obtain ⟨g, hg⟩ := hC' H
  refine ⟨g ⊔ h, δ, fun t v ht ↦ ?_⟩
  have hp : ∀ α ∈ fstSet (graphOn t v), δ ≤ α := by rw [fstSet_graphOn]; exact ht
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hg (graphOn t v))
  have hle : ∀ m, F _ hp N m ≤ (g ⊔ h) m := by
    intro m
    rcases lt_or_ge m N with hm | hm
    · rw [extends_pre_iff.1 (hFext _ hp N) m hm]
      exact le_sup_right
    · refine le_trans ?_ (le_sup_of_le_left (hN m hm))
      simp only [H, dite_eq_left_of_eq_true (eq_true hp)]
      exact le_max_of_le_right (Finset.le_sup (f := fun n ↦ F _ hp n m)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hm)))
  obtain ⟨x, ⟨hxK, hxc⟩, hxb⟩ := hFne _ hp N
  exact ⟨x, ⟨hKm _ _ hle hxK, he₀.cyl_subset hxc⟩, by rwa [box_graphOn] at hxb⟩

/-- **A theorem of Todorčević**, in a two-valued form of the statement for `𝔟 = ℵ₁` that Dow and
Hart cite from *Partition Problems in Topology*, Theorem 1.3 (the book was not consulted): if
some family indexed by `ω₁` is unbounded modulo finite sets, there is a family `T` of points of
`2^{ω₁}`, indexed by `ω₁`, such that every uncountable subfamily has a countable subfamily meeting
every basic open set supported above some `δ`. -/
def TodorcevicLemma : Prop :=
  (∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, ¬ F α ≤ᶠ[atTop] g) →
    ∃ T : OmegaOne → OmegaOne → Bool, ∀ A : Set OmegaOne, ¬ A.Countable →
      ∃ D ⊆ A, D.Countable ∧ ∃ δ : OmegaOne, ∀ (s : Finset OmegaOne) (v : OmegaOne → Bool),
        (∀ α ∈ s, δ ≤ α) → ∃ α ∈ D, T α ∈ box s v

/-- If no family indexed by `ω₁` dominates pointwise, then every such family (here indexed by the
finite subsets of `ω₁ × Bool`) is exceeded infinitely often by a single function. -/
theorem exists_frequently_lt (hA : ¬ ∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, g ≤ F α)
    (H : Finset (OmegaOne × Bool) → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ p, ∃ᶠ n in atTop, H p n < g n := by
  by_contra hno
  apply hA
  obtain ⟨e⟩ := nonempty_equiv_finset
  obtain ⟨e2⟩ := nonempty_equiv_prod_nat
  refine ⟨fun α n ↦ max (H (e.symm (e2.symm α).1) n) (e2.symm α).2, fun g ↦ ?_⟩
  have : ∃ p, ∀ᶠ n in atTop, g n ≤ H p n := by
    by_contra h'
    exact hno ⟨g, fun p ↦ (Filter.not_eventually.1 fun hev ↦ h' ⟨p, hev⟩).mono
      fun n hn ↦ not_le.1 hn⟩
  obtain ⟨p, hp⟩ := this
  obtain ⟨N, hN⟩ := eventually_atTop.1 hp
  refine ⟨e2 (e p, (Finset.range N).sup g), fun n ↦ ?_⟩
  simp only [Equiv.symm_apply_apply]
  rcases lt_or_ge n N with hn | hn
  · exact le_max_of_le_right (Finset.le_sup (f := g) (Finset.mem_range.2 hn))
  · exact le_max_of_le_left (hN n hn)

include hKm hD₀ hcov in
/-- **Case B** (`𝔡 > 𝔟 = ℵ₁`), using `TodorcevicLemma`. -/
theorem exists_bigAbove_caseB (hA : ¬ ∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, g ≤ F α)
    (hC : ¬ ∀ F : OmegaOne → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ α, F α ≤ᶠ[atTop] g)
    (hT : TodorcevicLemma) : ∃ f, BigAbove (K f ∩ cyl D₀ r₀) := by
  classical
  obtain ⟨T, hT⟩ := hT (by
    by_contra h
    refine hC fun F ↦ ?_
    by_contra h'
    exact h ⟨F, fun g ↦ by
      by_contra h''
      exact h' ⟨g, fun α ↦ by by_contra h3; exact h'' ⟨α, h3⟩⟩⟩)
  -- Move the points of `T` into the cylinder.
  let T' : OmegaOne → OmegaOne → Bool := fun α γ ↦ if γ ∈ D₀ then r₀ γ else T α γ
  have hT'c : ∀ α, T' α ∈ cyl D₀ r₀ := fun α γ hγ ↦ by simp only [hγ, ↓reduceIte, T']
  -- A branch of the tree along which uncountably many points stay.
  let St := (ℕ → ℕ) × Set OmegaOne
  have hstep : ∀ (n : ℕ) (st : St), (¬ st.2.Countable ∧
      ∀ α ∈ st.2, T' α ∈ cubeK K (pre st.1 n)) → ∃ st' : St, (¬ st'.2.Countable ∧
        ∀ α ∈ st'.2, T' α ∈ cubeK K (pre st'.1 (n + 1))) ∧ ∀ i < n, st'.1 i = st.1 i := by
    rintro n ⟨g, A⟩ ⟨hA, hAK⟩
    have hsub : A ⊆ ⋃ k, {α ∈ A | T' α ∈ cubeK K (pre (Function.update g n k) (n + 1))} := by
      intro α hα
      have := hAK α hα
      rw [cubeK_pre_eq_iUnion] at this
      obtain ⟨k, hk⟩ := mem_iUnion.1 this
      exact mem_iUnion.2 ⟨k, hα, hk⟩
    obtain ⟨k, hk⟩ : ∃ k, ¬ {α ∈ A | T' α ∈
        cubeK K (pre (Function.update g n k) (n + 1))}.Countable := by
      by_contra h
      push Not at h
      exact hA ((countable_iUnion h).mono hsub)
    exact ⟨(Function.update g n k, _), ⟨hk, fun α hα ↦ hα.2⟩,
      fun i hi ↦ Function.update_of_ne hi.ne _ _⟩
  obtain ⟨s, -, hs⟩ := exists_seq_of_step _ _ ((0 : ℕ → ℕ), (univ : Set OmegaOne))
    ⟨not_countable_univ, fun α _ ↦ by rw [cubeK_pre_zero]; exact hcov (hT'c α)⟩ hstep
  obtain ⟨h, hh⟩ := exists_limit_of_stable (fun n ↦ (s n).1) fun n ↦ (hs n).2
  have hAK : ∀ n, ∀ α ∈ (s n).2, T' α ∈ cubeK K (pre h n) := fun n α hα ↦ by
    rw [← cubeK_pre_congr (hh n)]
    exact (hs n).1.2 α hα
  -- Countable dense pieces of each level.
  choose E hEA hEc δ' hδ' using fun n ↦ hT (s n).2 (hs n).1.1
  have hEne : ∀ n, (E n).Nonempty := fun n ↦ by
    obtain ⟨α, hα, -⟩ := hδ' n ∅ (fun _ ↦ false) (by simp)
    exact ⟨α, hα⟩
  choose d hd using fun n ↦ (hEc n).exists_eq_range (hEne n)
  obtain ⟨δ, hδ⟩ := exists_forall_lt_of_countable ((countable_range δ').union hD₀)
  have hfind : ∀ p : Finset (OmegaOne × Bool), (∀ α ∈ fstSet p, δ ≤ α) → ∀ n, ∃ m,
      T (d n m) ∈ box (fstSet p) (sndFun p) := by
    intro p hp n
    obtain ⟨α, hα, hαb⟩ := hδ' n (fstSet p) (sndFun p) fun β hβ ↦
      (hδ _ (Or.inl (mem_range_self n))).le.trans (hp β hβ)
    rw [hd n] at hα
    obtain ⟨m, rfl⟩ := hα
    exact ⟨m, hαb⟩
  let H : Finset (OmegaOne × Bool) → ℕ → ℕ := fun p n ↦
    if hp : ∀ α ∈ fstSet p, δ ≤ α then Nat.find (hfind p hp n) else 0
  obtain ⟨g, hg⟩ := exists_frequently_lt hA H
  -- One function covering the chosen finite pieces.
  have hmem : ∀ n m, ∃ f, Extends f (pre h n) ∧ T' (d n m) ∈ K f := by
    intro n m
    have : d n m ∈ (s n).2 := hEA n (by rw [hd n]; exact mem_range_self m)
    obtain ⟨f, hf, hfK⟩ := mem_iUnion₂.1 (hAK n _ this)
    exact ⟨f, hf, hfK⟩
  choose Fnm hFext hFK using hmem
  let G : ℕ → ℕ → ℕ := fun n i ↦
    if i < n then h i else (Finset.range (g n)).sup fun m ↦ Fnm n m i
  have hFG : ∀ n m, m < g n → ∀ i, Fnm n m i ≤ G n i := by
    intro n m hm i
    simp only [G]
    split_ifs with hi
    · exact (extends_pre_iff.1 (hFext n m) i hi).le
    · exact Finset.le_sup (f := fun m ↦ Fnm n m i) (Finset.mem_range.2 hm)
  let f : ℕ → ℕ := fun i ↦ max (h i) ((Finset.range (i + 1)).sup fun n ↦ G n i)
  have hGf : ∀ n i, G n i ≤ f i := by
    intro n i
    rcases lt_or_ge i n with hi | hi
    · simp only [G, hi, ite_true]
      exact le_max_left _ _
    · exact le_max_of_le_right (Finset.le_sup (f := fun n ↦ G n i)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hi)))
  refine ⟨f, δ, fun t v ht ↦ ?_⟩
  have hp : ∀ α ∈ fstSet (graphOn t v), δ ≤ α := by rw [fstSet_graphOn]; exact ht
  obtain ⟨n, hn⟩ := (hg (graphOn t v)).exists
  have hHn : H (graphOn t v) n = Nat.find (hfind _ hp n) := by
    simp only [H, dite_eq_left_of_eq_true (eq_true hp)]
  set m := H (graphOn t v) n with hm
  have hTb : T (d n m) ∈ box t v := by
    rw [← box_graphOn, hHn]
    exact Nat.find_spec (hfind _ hp n)
  refine ⟨T' (d n m), ⟨hKm _ _ (fun i ↦ (hFG n m hn i).trans (hGf n i)) (hFK n m), hT'c _⟩,
    fun α hα ↦ ?_⟩
  have hαD : α ∉ D₀ := fun h' ↦ absurd (ht α hα) (not_le.2 (hδ α (Or.inr h')))
  simp only [T', hαD, ite_false]
  exact hTb α hα

include hKc hKm hD₀ hcov in
/-- **The covering lemma of Dow and Hart**, given `TodorcevicLemma`: a monotone family of closed
sets covering a cylinder over a countable set has a member whose trace on the cylinder is big. -/
theorem exists_bigAbove_of_todorcevic (hT : TodorcevicLemma) :
    ∃ f, BigAbove (K f ∩ cyl D₀ r₀) := by
  by_cases hA : ∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, g ≤ F α
  · exact exists_bigAbove_caseA hKc hKm hD₀ hcov hA
  by_cases hC : ∀ F : OmegaOne → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ α, F α ≤ᶠ[atTop] g
  · exact exists_bigAbove_caseC hKm hD₀ hcov hC
  · exact exists_bigAbove_caseB hKm hD₀ hcov hA hC hT

/-- Given `TodorcevicLemma`, `ω₁` has the covering property used in Dow and Hart's
recursion. -/
theorem bigCoverProperty_of_todorcevic (hT : TodorcevicLemma) : BigCoverProperty OmegaOne := by
  intro X _ _ _ φ hφ Y hY C hCc hCm hYC
  obtain ⟨D, hD, r, hDr⟩ := exists_cyl_subset_image hφ hY
  have hKc : ∀ f, IsClosed (φ '' (Y ∩ C f)) := fun f ↦
    ((hY.1.inter (hCc f)).isCompact.image hφ).isClosed
  have hKm : ∀ f g : ℕ → ℕ, (∀ n, f n ≤ g n) → φ '' (Y ∩ C f) ⊆ φ '' (Y ∩ C g) :=
    fun f g h ↦ image_mono (inter_subset_inter_right _ (hCm f g h))
  have hcov : cyl D r ⊆ ⋃ f, φ '' (Y ∩ C f) := by
    intro x hx
    obtain ⟨y, hy, rfl⟩ := hDr hx
    obtain ⟨f, hf⟩ := mem_iUnion.1 (hYC hy)
    exact mem_iUnion.2 ⟨f, y, ⟨hy, hf⟩, rfl⟩
  obtain ⟨f, δ, hδ⟩ := exists_bigAbove_of_todorcevic hKc hKm hD hcov hT
  refine ⟨f, hY.1.inter (hCc f), δ, fun s v hs ↦ ?_⟩
  obtain ⟨x, ⟨⟨y, hy, rfl⟩, -⟩, hxb⟩ := hδ s v hs
  exact ⟨y, hy, hxb⟩

/-- **Dow and Hart's theorem, from its ingredients**: the catalogue statement follows from the
reduction of Dow and Guerrero Sánchez and `TodorcevicLemma`. -/
theorem proved_of_reduction_of_todorcevic (hR : ReductionToCantorCube) (hT : TodorcevicLemma) :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable :=
  proved_of_reduction_of_bigCover hR (bigCoverProperty_of_todorcevic hT)

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_008

-- Source: TbeOp1173/Properties.lean
section _Consolidated_009

/-!
# The plane motion group: totally minimal, metabelian, not precompact

We record, in the vocabulary of the open-problem statements, the three properties of
`PlaneMotion = ℂ ⋊ 𝕋` that make it a counterexample to Question 3.10(b) of Dikranjan and
Megrelishvili (as observed by W. Xi and M. Shlossberg, *C-minimal topological groups*,
arXiv:2010.03208, Remark 3.12 and Example 3.13):

* it is totally minimal (`isTotallyMinimalGroup`, from
  `PlaneMotion.isOpenMap_of_continuous_surjective`);
* it is metabelian (`isMetabelianGroup`): every commutator is a translation, and translations
  commute;
* it is not precompact (`not_isPrecompactGroup`): finitely many translates of the neighbourhood
  `{ g | ‖g.z‖ < 1 }` of `1` have bounded translation parts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set Function TopologyByExample.OpenProblems

/-- The plane motion group `ℂ ⋊ 𝕋` is totally minimal. -/
theorem isTotallyMinimalGroup : IsTotallyMinimalGroup PlaneMotion :=
  ⟨inferInstance, inferInstance, fun _ _ _ φ hH _ hc hs ↦
    haveI := hH; isOpenMap_of_continuous_surjective φ hc hs⟩

/-- The translations form a subgroup of `PlaneMotion`. -/
def translations : Subgroup PlaneMotion where
  carrier := {g | g.r = 1}
  mul_mem' {a b} ha hb := by simp_all only [mem_ofPred_eq, mul_r, mul_one]
  one_mem' := rfl
  inv_mem' {a} ha := by simp_all only [mem_ofPred_eq, inv_r, inv_one]

/-- The plane motion group `ℂ ⋊ 𝕋` is metabelian. -/
theorem isMetabelianGroup : RecentProgress3Part1.IsMetabelianGroup PlaneMotion := by
  have h1 : RecentProgress3Part1.derivedSeriesSet 1 PlaneMotion ⊆ {g | g.r = 1} := by
    change ((Subgroup.closure _ : Subgroup PlaneMotion) : Set PlaneMotion) ⊆ translations
    refine SetLike.coe_subset_coe.2 ((Subgroup.closure_le _).2 ?_)
    rintro _ ⟨a, -, b, -, rfl⟩
    change (a * b * a⁻¹ * b⁻¹).r = 1
    simp only [mul_r, inv_r]
    rw [mul_right_comm a.r, mul_inv_cancel, one_mul, mul_inv_cancel]
  change ((Subgroup.closure _ : Subgroup PlaneMotion) : Set PlaneMotion) = {1}
  refine Subset.antisymm ?_ (singleton_subset_iff.2 (Subgroup.one_mem _))
  have : Subgroup.closure {g : PlaneMotion | ∃ a ∈ RecentProgress3Part1.derivedSeriesSet 1
      PlaneMotion, ∃ b ∈ RecentProgress3Part1.derivedSeriesSet 1 PlaneMotion,
        g = a * b * a⁻¹ * b⁻¹} ≤ ⊥ := by
    refine (Subgroup.closure_le _).2 ?_
    rintro _ ⟨a, ha, b, hb, rfl⟩
    have ha' : a.r = 1 := h1 ha
    have hb' : b.r = 1 := h1 hb
    change a * b * a⁻¹ * b⁻¹ = 1
    ext <;> simp [ha', hb']
  intro x hx
  simpa only [mem_singleton_iff, Subgroup.mem_bot] using this hx

/-- The plane motion group `ℂ ⋊ 𝕋` is solvable. -/
theorem isSolvableGroup : RecentProgress3Part1.IsSolvableGroup PlaneMotion :=
  ⟨2, isMetabelianGroup⟩

/-- The plane motion group `ℂ ⋊ 𝕋` is not precompact. -/
theorem not_isPrecompactGroup : ¬ IsPrecompactGroup PlaneMotion := by
  rintro ⟨-, h⟩
  obtain ⟨F, hF⟩ := h {g | ‖g.z‖ < 1} (isOpen_lt (by fun_prop) continuous_const) (by simp)
  set R : ℝ := ∑ f ∈ F, ‖f.z‖ + 1 with hR
  have hmem : trans (R : ℂ) ∈ ⋃ g ∈ F, (fun x ↦ g * x) '' {g : PlaneMotion | ‖g.z‖ < 1} := by
    rw [hF]
    exact mem_univ _
  simp only [mem_iUnion, mem_image, mem_ofPred_eq] at hmem
  obtain ⟨f, hf, u, hu, hfu⟩ := hmem
  have hz : f.z + (f.r : ℂ) * u.z = R := by
    rw [← trans_z (R : ℂ), ← hfu, mul_z]
  have hRnn : 0 ≤ R := by positivity
  have hle : ‖f.z‖ ≤ ∑ f ∈ F, ‖f.z‖ :=
    Finset.single_le_sum (f := fun f : PlaneMotion ↦ ‖f.z‖) (fun _ _ ↦ norm_nonneg _) hf
  have : R < R := by
    calc R = ‖(R : ℂ)‖ := by rw [Complex.norm_real, Real.norm_of_nonneg hRnn]
      _ = ‖f.z + (f.r : ℂ) * u.z‖ := by rw [hz]
      _ ≤ ‖f.z‖ + ‖(f.r : ℂ) * u.z‖ := norm_add_le _ _
      _ = ‖f.z‖ + ‖u.z‖ := by rw [norm_mul, Circle.norm_coe, one_mul]
      _ < ‖f.z‖ + 1 := by linarith
      _ ≤ R := by linarith
  exact lt_irrefl _ this

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

end
end _Consolidated_009

-- Source: TbeOp2203.lean
section _Consolidated_010

/-!
# Nonhomogeneity of a product with the Stone–Čech remainder

For a nonempty compact Hausdorff space Y of countable cellularity, the product
ℕ* × Y is not homogeneous. This answers the question after Theorem 4.6 in
Arhangel’skii and van Mill, *Topological homogeneity* (TBE-OP-2203), in ZFC.

The conclusion follows from I. Farah, *Nonhomogeneity in products with βℕ-spaces*,
Theorem 2, by taking the exponent zero. We prove it directly using the two-factor
case of his Theorem 4. On a neighbourhood of a given pair, the first projection
after a homeomorphism depends on only one factor. Countable cellularity rules out
the second factor. Thus a weak P-point in the first coordinate must map to a pair
with the same property, but ℕ* has points of both kinds.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2203

open TbeOp2653

/-- The countable-cellularity case of the homogeneous factor problem for ℕ*. -/
theorem proved : RecentProgress3Part1.BetaNatRemainderTimesCccCompactNonHomogeneousZfc := by
  intro Y _ hne _ _ hc hh
  obtain ⟨p, hp⟩ := exists_weak
  obtain ⟨q, hq⟩ := exists_not_weak
  obtain ⟨y⟩ := hne
  let e := remainderHomeomorph.prodCongr (Homeomorph.refl Y)
  obtain ⟨g, hg⟩ := hh (e.symm (p, y)) (e.symm (q, y))
  let h := e.symm.trans (g.trans e)
  have he : h (p, y) = (q, y) := by
    change e (g (e.symm (p, y))) = _
    rw [hg, e.apply_symm_apply]
  have hw := weak_image hc h (y := y) hp (local_factor h.continuous.fst p y)
  rw [he] at hw
  exact hq hw

end TopologyByExample.OpenProblems.Solutions.TbeOp2203

end
end _Consolidated_010

-- Source: TbeOp3296.lean
section _Consolidated_011

/-!
# TBE-OP-3296: the affine group of a Banach space need not be minimal

Dikranjan and Megrelishvili (*Minimality conditions in topological groups*, in *Recent Progress in
General Topology III*, Question 6.6) ask for which infinite-dimensional normed spaces `V` the
affine group `V ⋊ GL(V)`, with the uniform (operator norm) topology on `GL(V)`, is minimal. The
catalogue statement `AffineGroupBanachSpaceIsMinimal` asks whether it is minimal for every real
Banach space. It is not: it fails for the nonseparable Hilbert space `ℓ²(ℝ)`.

Let `K` be the subgroup of linear isometries. Identity neighbourhoods `U · K(F)`, where `U` is an
original identity neighbourhood and `K(F)` is the centralizer in `K` of a finite set `F`, define a
coarser group topology, because `K` normalizes the isometry-invariant basic balls
(`TopologyByExample.OpenProblems.Solutions.TbeOp3296.Centralizers`,
`TopologyByExample.OpenProblems.Solutions.TbeOp3296.Affine`). It is Hausdorff because the affine
group has trivial centre. In a nonseparable Hilbert space every finite `F` has a separable closed
reducing subspace containing its translation vectors; the reflection in that subspace lies in
`K(F)` at operator norm distance `2` from the identity, so the new topology is strictly coarser.
This settles only the universal question as formalized; the separable case (for instance `ℓ²`,
catalogued separately) is not addressed.

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Submodule
open scoped InnerProductSpace ENNReal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3296

private abbrev Hilbert := lp (fun _ : ℝ => ℝ) 2

private lemma support_countable (v : Hilbert) : (Function.support fun i => v i).Countable := by
  have h := (lp.memℓp v).summable (by norm_num)
  simpa only [Function.support, ne_eq, Real.norm_eq_abs, ENNReal.toReal_ofNat, Real.rpow_ofNat,
      sq_abs, OfNat.ofNat_ne_zero, not_false_eq_true, pow_eq_zero_iff] using h.countable_support

private lemma reducing_reflection (S : Finset Hilbert) (T : Finset (Hilbert →L[ℝ] Hilbert)) :
    ∃ e : Hilbert ≃ₗᵢ[ℝ] Hilbert, (∀ v ∈ S, e v = v) ∧
      (∀ t ∈ T, ∀ v, e (t v) = t (e v)) ∧ ∃ z, ‖z‖ = 1 ∧ e z = -z := by
  classical
  let action (t : T × Bool) : Hilbert →L[ℝ] Hilbert :=
    if t.2 then t.1.val else t.1.val.adjoint
  let eval (p : List (T × Bool) × S) : Hilbert :=
    p.1.foldr (fun t v => action t v) p.2.val
  let R := range eval
  let M := span ℝ R
  let W := M.topologicalClosure
  have hclosed : IsClosed (W : Set Hilbert) := M.isClosed_topologicalClosure
  have : CompleteSpace W := hclosed.completeSpace_coe
  have hRW : R ⊆ W := fun _ hv => M.le_topologicalClosure (subset_span hv)
  have hW (t : T × Bool) : W ≤ W.comap (action t).toLinearMap := by
    apply M.topologicalClosure_minimal
    · apply span_le.mpr
      rintro _ ⟨⟨l, v⟩, rfl⟩
      exact hRW ⟨(t :: l, v), rfl⟩
    · exact hclosed.preimage (action t).continuous
  have hfix (x) (hx : x ∈ W) := reflection_mem_subspace_eq_self hx
  have hneg (x) (hx : x ∈ Wᗮ) := reflection_mem_subspace_orthogonalComplement_eq_neg hx
  refine ⟨W.reflection, ?_, ?_, ?_⟩
  · intro v hv
    exact hfix v (hRW ⟨([], ⟨v, hv⟩), rfl⟩)
  · intro t ht v
    have hpos {x : Hilbert} (hx : x ∈ W) : t x ∈ W := hW (⟨t, ht⟩, true) hx
    have hadj {x : Hilbert} (hx : x ∈ W) : t.adjoint x ∈ W := hW (⟨t, ht⟩, false) hx
    have horth {x : Hilbert} (hx : x ∈ Wᗮ) : t x ∈ Wᗮ := by
      intro y hy
      rw [← t.adjoint_inner_left]
      exact hx _ (hadj hy)
    obtain ⟨p, hp, q, hq, rfl⟩ := exists_add_mem_mem_orthogonal (K := W) v
    rw [map_add, map_add, hfix _ (hpos hp), hneg _ (horth hq), map_add, hfix _ hp, hneg _ hq,
      map_add, map_neg]
  · let C := ⋃ p, Function.support (fun i => eval p i)
    have hC : C.Countable := countable_iUnion fun p => support_countable (eval p)
    obtain ⟨i, hi⟩ : Cᶜ.Nonempty := by
      by_contra hn
      have hu : C = univ := by simpa only [not_nonempty_iff_eq_empty, compl_empty_iff] using hn
      exact not_countable_univ (α := ℝ) (hu ▸ hC)
    let z : Hilbert := lp.single 2 i 1
    have hz (x) (hx : x ∈ R) : x i = 0 := by
      obtain ⟨p, rfl⟩ := hx
      by_contra h
      exact hi (mem_iUnion.mpr ⟨p, h⟩)
    have hin : M ≤ (ℝ ∙ z)ᗮ := by
      apply span_le.mpr
      intro x hx
      apply mem_orthogonal_singleton_iff_inner_right.mpr
      simp only [lp.inner_single_left, hz x hx, RCLike.inner_apply, Real.ringHom_apply, mul_one, z]
    have ho : z ∈ Wᗮ := by
      change z ∈ M.topologicalClosureᗮ
      rw [orthogonal_closure]
      intro x hx
      exact (mem_orthogonal_singleton_iff_inner_left.mp (hin hx))
    exact ⟨z, by simp only [lp.norm_single (by norm_num : (0 : ℝ≥0∞) < 2), norm_one, z],
      hneg z ho⟩

/-- The operator-norm affine group of the real Hilbert space indexed by the reals admits a
strictly coarser Hausdorff group topology. -/
theorem disproved : ¬ RecentProgress3Part1.AffineGroupBanachSpaceIsMinimal :=
  disprove_of_reflections reducing_reflection

end TopologyByExample.OpenProblems.Solutions.TbeOp3296

end
end _Consolidated_011

-- Source: TbeOp3974.lean
section _Consolidated_012

/-!
# TBE-OP-3974: the derived subgroup of a countably compact totally minimal group

We prove `disproved :
¬ RecentProgress3Part1.CountablyCompactTotallyMinimalDerivedSubgroupTotallyMinimal`, a negative
answer to the commutator half of Question 8.17(i) of Dikranjan and Megrelishvili's survey
*Minimality conditions in topological groups* (Recent Progress in General Topology III, 2014).

Let `D` be the dihedral group of order six (discrete), `t` a reflection, and `G` the group of
functions `ℝ → D` taking values outside `{1, t}` at only countably many points, with the product
topology. Every sequence of `G` lies in a compact box of `G`, so `G` is countably compact.
`G` is totally minimal: for a continuous surjective homomorphism `f` onto a Hausdorff group and
a finite set `F ⊆ ℝ`, the image of the subgroup `T_F` of functions equal to `1` on `F` is the
preimage of the compact set `f (T_F ∩ {1, t}^ℝ)` under the continuous map
`y ↦ [f k, y]⁻¹ y`, where `k` is `1` on `F` and `t` elsewhere; so it is a closed subgroup of
finite index, hence open. The derived subgroup is the group of countably supported
rotation-valued functions (it is closed in `G`, so the answer is the same for the closed derived
subgroup). It is not totally minimal: `a ↦ (a i · (a 0)⁻¹)ᵢ` is a continuous injective
homomorphism onto a subgroup of `D^ℝ` that does not map the open subgroup `{a | a 0 = 1}` onto a
neighbourhood of the identity. No published source recording this answer was found; the
argument may well be known or folklore.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology DihedralGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3974

private abbrev derived := Subgroup.closure
  {g : group | ∃ a b : group, g = a * b * a⁻¹ * b⁻¹}

private def evalAt (i : ℝ) : group →* D := (Pi.evalMonoidHom _ i).comp group.subtype

private theorem derived_rot (x : derived) (i : ℝ) : x.val.val i ∈ rotations := by
  have le : derived ≤ rotations.comap (evalAt i) := (Subgroup.closure_le _).mpr (by
    rintro _ ⟨a, b, rfl⟩
    exact (by decide : ∀ u v : D, ∃ j, u * v * u⁻¹ * v⁻¹ = r j) (a.val i) (b.val i))
  exact le x.property

private theorem small_support (x : derived) : {i | x.val.val i ≠ 1}.Countable := by
  apply x.val.property.mono
  intro i hi h
  obtain ⟨j, hj⟩ := derived_rot x i
  rcases (show x.val.val i = 1 ∨ x.val.val i = t from h) with h | h
  · exact hi h
  · rw [hj] at h
    contradiction

private def difference : derived →* (ℝ → D) where
  toFun x i := x.val.val i * (x.val.val 0)⁻¹
  map_one' := funext fun _ ↦ by change (1 : D) * 1⁻¹ = 1; simp only [inv_one, mul_one]
  map_mul' x y := by
    funext i
    change (x.val.val i * y.val.val i) * (x.val.val 0 * y.val.val 0)⁻¹ =
      (x.val.val i * (x.val.val 0)⁻¹) * (y.val.val i * (y.val.val 0)⁻¹)
    obtain ⟨a, ha⟩ := derived_rot x i
    obtain ⟨b, hb⟩ := derived_rot y i
    obtain ⟨c, hc⟩ := derived_rot x 0
    obtain ⟨d, hd⟩ := derived_rot y 0
    simp only [ha, hb, r_mul_r, hc, hd, inv_r, neg_add_rev, add_comm, add_assoc, add_left_comm]

private theorem difference_injective : Injective difference := by
  intro x y h
  have hex : ∃ i, i ∉ {i | x.val.val i ≠ 1} ∪ {i | y.val.val i ≠ 1} := by
    by_contra! h
    apply not_countable_univ (α := ℝ)
    exact ((small_support x).union (small_support y)).mono (fun i _ ↦ h i)
  obtain ⟨i, hi⟩ := hex
  have hxi : x.val.val i = 1 := by_contra fun hh ↦ hi (Or.inl hh)
  have hyi : y.val.val i = 1 := by_contra fun hh ↦ hi (Or.inr hh)
  have he : x.val.val 0 = y.val.val 0 := by
    have eqi := congrFun h i
    change x.val.val i * (x.val.val 0)⁻¹ = y.val.val i * (y.val.val 0)⁻¹ at eqi
    simpa only [hxi, one_mul, hyi, inv_inj] using eqi
  apply Subtype.ext
  apply Subtype.ext
  funext j
  have eqj := congrFun h j
  change x.val.val j * (x.val.val 0)⁻¹ = y.val.val j * (y.val.val 0)⁻¹ at eqj
  exact mul_right_cancel (he ▸ eqj)

private def mask (F : Finset ℝ) : group := by
  classical
  refine ⟨fun i ↦ if i ∈ F then r 1 else 1, ?_⟩
  apply F.finite_toSet.countable.mono
  intro i hi
  by_contra h
  change i ∉ F at h
  exact hi (by simpa only [ite_eq_right h] using vertex.one_mem)

private def reflect : group :=
  ⟨fun _ ↦ t, by
    change {i : ℝ | t ∉ vertex}.Countable
    simp only [show t ∈ vertex from Or.inr rfl, not_true_eq_false, ofPred_false, countable_empty]⟩

private def test (F : Finset ℝ) : derived :=
  ⟨reflect * mask F * reflect⁻¹ * (mask F)⁻¹,
    Subgroup.subset_closure ⟨reflect, mask F, rfl⟩⟩

private theorem test_at (F : Finset ℝ) {i : ℝ} (hi : i ∈ F) :
    (test F).val.val i = r 1 := by
  classical
  change t * (if i ∈ F then r 1 else 1) * t⁻¹ * (if i ∈ F then r 1 else 1)⁻¹ = r 1
  simp only [ite_eq_left hi]
  decide

private theorem derived_not_minimal : ¬ IsTotallyMinimalGroup derived := by
  intro hm
  let f := difference.rangeRestrict
  have ev (i : ℝ) : Continuous (fun x : derived ↦ x.val.val i) :=
    (continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hf : Continuous difference := continuous_pi fun i ↦ (ev i).mul (ev 0).inv
  have ho := hm.2.2 _ f inferInstance inferInstance (hf.subtype_mk _)
    difference.rangeRestrict_surjective
  let U := {x : derived | x.val.val 0 = 1}
  have ou : IsOpen U := (isOpen_discrete ({1} : Set D)).preimage (ev 0)
  have hmem : f '' U ∈ 𝓝 (1 : difference.range) :=
    (ho U ou).mem_nhds ⟨1, rfl, map_one f⟩
  obtain ⟨O, hO, hoU⟩ := (mem_nhds_subtype _ _ _).mp hmem
  simp only [nhds_pi, Filter.mem_pi'] at hO
  obtain ⟨F, V, hV, hsub⟩ := hO
  let z := test (insert 0 F)
  have hzero : z.val.val 0 = r 1 := test_at _ (Finset.mem_insert_self ..)
  have hfz : f z ∈ f '' U := hoU (hsub (by
    intro i hi
    change difference z i ∈ V i
    change z.val.val i * (z.val.val 0)⁻¹ ∈ V i
    rw [test_at _ (Finset.mem_insert_of_mem hi), hzero, mul_inv_cancel]
    exact mem_of_mem_nhds (hV i)))
  obtain ⟨w, hw, he⟩ := hfz
  have heq : w = z := difference_injective (congrArg Subtype.val he)
  have hbad : (r 1 : D) = 1 := hzero.symm.trans (heq ▸ hw)
  exact (by decide : (r 1 : D) ≠ 1) hbad

/-- The group of dihedral-valued functions with countably many exceptions is countably
compact and totally minimal, but its commutator subgroup is not totally minimal. -/
theorem disproved :
    ¬ RecentProgress3Part1.CountablyCompactTotallyMinimalDerivedSubgroupTotallyMinimal :=
  fun h ↦ derived_not_minimal (h group group_countablyCompact group_totallyMinimal)

end TopologyByExample.OpenProblems.Solutions.TbeOp3974

end
end _Consolidated_012

-- Source: TbeOp1580.lean
section _Consolidated_013

/-!
# TBE-OP-1580: a solvable countably compact totally minimal group need not be compact

We prove `disproved : ¬ RecentProgress3Part1.SolvableCountablyCompactTotallyMinimalIsCompact`,
a negative answer to the solvable case of Question 8.17(ii) of Dikranjan and Megrelishvili's
survey *Minimality conditions in topological groups* (Recent Progress in General Topology III,
2014).

The witness is the group of `TBE-OP-3974`: the functions `ℝ → D`, with `D` the discrete
dihedral group of order six, that take values outside `{1, t}` (for a fixed reflection `t`) at
only countably many points, with the product topology. It is countably compact and totally
minimal (`TbeOp3974.group_countablyCompact`, `TbeOp3974.group_totallyMinimal`); it is
metabelian, hence solvable, and it is not compact, being a proper dense subgroup of the compact
product (`TbeOp3974.Properties`). The survey records that sequentially complete (in particular
countably compact) totally minimal abelian groups are compact, and that totally minimal
nilpotent groups of finite exponent are compact; the witness is not nilpotent.

The group and the proofs of countable compactness and total minimality were written by OpenAI's
Codex (GPT-6.2 Astra) for `TBE-OP-3974`; the metabelian and non-compactness lemmas and this
deduction were written by Claude. All were checked by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1580

open TopologyByExample.OpenProblems Solutions.TbeOp3974

/-- **TBE-OP-1580** fails: the dihedral-valued function group of `TBE-OP-3974` is solvable,
countably compact and totally minimal, but not compact. -/
theorem disproved :
    ¬ RecentProgress3Part1.SolvableCountablyCompactTotallyMinimalIsCompact := fun h ↦
  group_not_compactSpace
    (h group group_countablyCompact group_totallyMinimal group_isSolvableGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp1580

end
end _Consolidated_013

-- Source: TbeOp2437.lean
section _Consolidated_014

/-!
# TBE-OP-2437: a metabelian countably compact totally minimal group need not be compact

We prove `disproved : ¬ RecentProgress3Part1.MetabelianCountablyCompactTotallyMinimalIsCompact`,
a negative answer to the metabelian case of Question 8.17(ii) of Dikranjan and Megrelishvili's
survey *Minimality conditions in topological groups* (Recent Progress in General Topology III,
2014).

The witness is the group of `TBE-OP-3974`: the functions `ℝ → D`, with `D` the discrete
dihedral group of order six, that take values outside `{1, t}` (for a fixed reflection `t`) at
only countably many points, with the product topology. It is countably compact and totally
minimal (`TbeOp3974.group_countablyCompact`, `TbeOp3974.group_totallyMinimal`); it is
metabelian, hence solvable, and it is not compact, being a proper dense subgroup of the compact
product (`TbeOp3974.Properties`). The survey records that sequentially complete (in particular
countably compact) totally minimal abelian groups are compact, and that totally minimal
nilpotent groups of finite exponent are compact; the witness is not nilpotent.

The group and the proofs of countable compactness and total minimality were written by OpenAI's
Codex (GPT-6.2 Astra) for `TBE-OP-3974`; the metabelian and non-compactness lemmas and this
deduction were written by Claude. All were checked by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2437

open TopologyByExample.OpenProblems Solutions.TbeOp3974

/-- **TBE-OP-2437** fails: the dihedral-valued function group of `TBE-OP-3974` is metabelian,
countably compact and totally minimal, but not compact. -/
theorem disproved :
    ¬ RecentProgress3Part1.MetabelianCountablyCompactTotallyMinimalIsCompact := fun h ↦
  group_not_compactSpace
    (h group group_countablyCompact group_totallyMinimal group_isMetabelianGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp2437

end
end _Consolidated_014

-- Source: WeakDimension/Fiber.lean
section _Consolidated_015

/-!
# Disjoint selections over a C-space

Divide the given covers into infinitely many infinite blocks. On each fiber, solve
each block separately and extend the selections over an open neighborhood of the
fiber. Closedness gives a corresponding neighborhood downstairs. Apply property C
to the resulting covers of the base, then paste the selections in each block over
the disjoint pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u v w

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  {ι : ℕ → Type w} {U : ∀ n, ι n → Set X}

/-- A selection on a subspace yields ambient selections covering that subspace. -/
theorem ambient_selections [MetrizableSpace X] (hu : Rows U) {S : Set X}
    (hs : Screens fun n i ↦ (Subtype.val : S → X) ⁻¹' U n i) :
    ∃ V : ∀ n, ι n → Set X, (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧ ∀ x ∈ S, ∃ n i, x ∈ V n i := by
  obtain ⟨W, hw, hd, hc⟩ := hs
  choose V hv hdis using fun n ↦ extend_row (hu n).1 (W n) (hw n) (hd n)
  refine ⟨V, fun n i ↦ ⟨(hv n i).1, (hv n i).2.1⟩, hdis, fun x hx ↦ ?_⟩
  obtain ⟨n, i, hi⟩ := hc ⟨x, hx⟩
  exact ⟨n, i, (hv n i).2.2 hi⟩

/-- Localize selections near each fiber of a closed map. -/
theorem local_selections [MetrizableSpace X] {f : X → Y} (hf : IsClosedMap f)
    (hu : Rows U) (y : Y)
    (hs : Screens fun n i ↦ (Subtype.val : ↥(f ⁻¹' {y}) → X) ⁻¹' U n i) :
    ∃ (O : Set Y) (V : ∀ n, ι n → Set X), IsOpen O ∧ y ∈ O ∧
      (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧
      ∀ x, f x ∈ O → ∃ n i, x ∈ V n i := by
  obtain ⟨V, hv, hd, hc⟩ := ambient_selections hu hs
  let D := ⋃ n, ⋃ i, V n i
  have hD : IsOpen D := isOpen_iUnion fun n ↦ isOpen_iUnion fun i ↦ (hv n i).1
  refine ⟨(f '' Dᶜ)ᶜ, V, (hf _ hD.isClosed_compl).isOpen_compl, ?_, hv, hd, fun x hx ↦ ?_⟩
  · rintro ⟨x, hx, rfl⟩
    exact hx (mem_iUnion₂.mpr (hc x rfl))
  · exact mem_iUnion₂.mp (show x ∈ D from by_contra fun h ↦ hx ⟨x, h, rfl⟩)

/-- Pasting selections over disjoint open sets preserves disjointness in each row. -/
theorem paste_row {I : Type w} {A : Type v} {P : I → Set X} (O : A → Set X)
    (ho : ∀ a, IsOpen (O a)) (hd : Pairwise fun a b ↦ Disjoint (O a) (O b))
    (V : A → I → Set X) (hv : ∀ a i, IsOpen (V a i) ∧ V a i ⊆ P i)
    (hs : ∀ a, Pairwise fun i j ↦ Disjoint (V a i) (V a j)) :
    (∀ i, IsOpen (⋃ a, O a ∩ V a i) ∧ (⋃ a, O a ∩ V a i) ⊆ P i) ∧
      Pairwise fun i j ↦ Disjoint (⋃ a, O a ∩ V a i) (⋃ a, O a ∩ V a j) := by
  refine ⟨fun i ↦ ⟨isOpen_iUnion fun a ↦ (ho a).inter (hv a i).1,
    iUnion_subset fun a ↦ inter_subset_right.trans (hv a i).2⟩, ?_⟩
  intro i j hij
  refine disjoint_left.mpr fun x hi hj ↦ ?_
  obtain ⟨a, ha, hxa⟩ := mem_iUnion.mp hi
  obtain ⟨b, hb, hxb⟩ := mem_iUnion.mp hj
  by_cases h : a = b
  · subst b
    exact disjoint_left.mp (hs a hij) hxa hxb
  · exact disjoint_left.mp (hd h) ha hb

/-- Assemble one selection from the countably many blocks above a C-space. -/
theorem screens_of_closed_map [MetrizableSpace X] {f : X → Y} (hf : Continuous f)
    (hcl : IsClosedMap f) (hy : IsCSpace Y) (hu : Rows U)
    (hs : ∀ r (y : Y), Screens fun n i ↦
      (Subtype.val : ↥(f ⁻¹' {y}) → X) ⁻¹' U (Nat.pair r n) i) : Screens U := by
  let e := Nat.pairEquiv
  choose O V ho hmem hv hd hc using fun r y ↦
    local_selections hcl (U := fun n ↦ U (Nat.pair r n)) (fun n ↦ hu _) y (hs r y)
  obtain ⟨T, ht, ht', hcov⟩ := screens_of_propertyC hy (U := O)
    (fun r ↦ ⟨ho r, fun y ↦ ⟨y, hmem r y⟩⟩)
  let W (p : ℕ × ℕ) (i : ι (e p)) := ⋃ y, (f ⁻¹' T p.1 y) ∩ V p.1 y p.2 i
  have hW (p : ℕ × ℕ) : (∀ i, IsOpen (W p i) ∧ W p i ⊆ U (e p) i) ∧
      Pairwise fun i j ↦ Disjoint (W p i) (W p j) :=
    paste_row _ (fun y ↦ (ht p.1 y).1.preimage hf)
      (fun _ _ h ↦ Disjoint.preimage f (ht' p.1 h))
      (fun y ↦ V p.1 y p.2) (fun y ↦ hv p.1 y p.2) (fun y ↦ hd p.1 y p.2)
  refine ⟨Equiv.piCongrLeft (fun n ↦ ι n → Set X) e W, ?_, ?_, fun x ↦ ?_⟩
  · intro n
    obtain ⟨p, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    exact (hW p).1
  · intro n
    obtain ⟨p, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    exact (hW p).2
  · obtain ⟨r, y, hy⟩ := hcov (f x)
    obtain ⟨n, i, hi⟩ := hc r y x ((ht r y).2 hy)
    refine ⟨e (r, n), i, ?_⟩
    rw [Equiv.piCongrLeft_apply_apply]
    exact mem_iUnion.mpr ⟨y, hy, hi⟩

/-- A closed continuous map of metrizable domain with a C-space as base and C-spaces
as fibers has a C-space as domain. -/
theorem propertyC_of_closed_map [MetrizableSpace X] {f : X → Y} (hf : Continuous f)
    (hcl : IsClosedMap f) (hy : IsCSpace Y) (hs : ∀ y, IsCSpace ↥(f ⁻¹' {y})) :
    IsCSpace X := by
  refine propertyC_of_screens fun U hu ↦ screens_of_closed_map hf hcl hy hu fun r y ↦
    screens_of_propertyC (hs y) fun n ↦ ?_
  exact ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_015

-- Source: TbeOp2431.lean
section _Consolidated_016

/-!
# Nonminimality of the affine group of a separable infinite-dimensional Hilbert space

Dikranjan and Megrelishvili, *Minimality conditions in topological groups* (2014),
Question 6.6, ask which infinite-dimensional normed spaces have minimal affine group.
They single out the separable Hilbert space. With the stated uniform topology on the linear
group, every infinite-dimensional real Hilbert space has a nonminimal affine group.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
private abbrev L2 := lp (fun _ : ℕ => ℝ) 2
private theorem separable_l2 : SeparableSpace L2 := by
  let b : HilbertBasis ℕ ℝ L2 := ⟨LinearIsometryEquiv.refl ℝ _⟩
  apply isSeparable_univ_iff.mp
  have hs : IsSeparable (Submodule.span ℝ (range b) : Set L2) :=
    (countable_range b).isSeparable.span
  simpa only [← Submodule.topologicalClosure_coe, b.dense_span, Submodule.top_coe] using hs.closure
private theorem not_finite_l2 : ¬ FiniteDimensional ℝ L2 := by
  intro h
  let b : HilbertBasis ℕ ℝ L2 := ⟨LinearIsometryEquiv.refl ℝ _⟩
  exact Module.Finite.not_linearIndependent_of_infinite (⇑b) b.orthonormal.linearIndependent
private theorem not_locallyCompact_l2 : ¬ LocallyCompactSpace L2 := by
  intro h
  exact not_finite_l2 (FiniteDimensional.of_locallyCompactSpace ℝ)

open AffineMinimality
/-- The affine group of every infinite-dimensional real Hilbert space with its norm topology
admits a strictly coarser Hausdorff group topology. -/
theorem hilbert_not_minimal {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [Nontrivial H] (hi : ¬ FiniteDimensional ℝ H) :
    ¬ IsMinimalGroup (Motion H) :=
  not_minimal_of_rotations (fun F V _ hε ↦ rotation hi F V hε)

/-- In particular, the affine group of the separable Hilbert space ℓ² is not minimal. -/
theorem disproved : ¬ RecentProgress3Part1.AffineGroupSeparableHilbertSpaceIsMinimal := by
  intro h
  have : Nontrivial L2 := not_subsingleton_iff_nontrivial.mp (fun _ => not_finite_l2 inferInstance)
  exact hilbert_not_minimal not_finite_l2
    (h L2 inferInstance separable_l2 not_locallyCompact_l2 (Motion L2) Motion.coordinates
      inferInstance fun _ _ => ⟨rfl, fun _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.AffineRotations

end
end _Consolidated_016

-- Source: TbeOp0322/LengthBarrier.lean
section _Consolidated_017

/-!
# A positive lower bound for words leaving a neighborhood

Following the escape estimates in Tao, *Hilbert's Fifth Problem and Related Topics*,
§1.5, add a small constant to the prices of all letters and normalize by the
infimal cost of escape. The weighted trapping estimate would then keep a near
minimizer inside the original neighborhood for too many powers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace NssLength

variable {G : Type} [Group G] {U W : Set G}

omit [Group G] in
private theorem raise_cost (f : G → ℝ) (l : List G) {r : ℝ} (hl : (l.map f).sum < r) :
    ∃ ε : ℝ, 0 < ε ∧ (l.map (fun x ↦ f x + ε)).sum < r := by
  let a := (l.map f).sum
  have hz : 0 < r - a := sub_pos.mpr hl
  refine ⟨(r - a) / (l.length + 1), by positivity, ?_⟩
  rw [List.sum_map_add, List.map_const', List.sum_replicate, nsmul_eq_mul]
  have h : 0 < (r - a) / (l.length + 1) := by positivity
  have he := (div_mul_cancel₀ (r - a) (show (l.length : ℝ) + 1 ≠ 0 by positivity))
  change a + _ < r
  linarith

private theorem normalize (hW : 1 ∈ W) {f : G → ℝ} (hf : ∀ x, 0 ≤ f x)
    {r : ℝ} (l : List G) (hl : (l.map f).sum < r) (hw : l.prod ∉ W) :
    ∃ ε d : ℝ, 0 < ε ∧ 0 < d ∧ d < r ∧
      (∀ p : List G, (p.map (fun x ↦ (f x + ε) / d)).sum < 1 → p.prod ∈ W) ∧
      (∃ p : List G, (p.map (fun x ↦ (f x + ε) / d)).sum < 2 ∧ p.prod ∉ W) := by
  obtain ⟨ε, hε, he⟩ := raise_cost f l hl
  let c := fun x ↦ f x + ε
  let S : Set ℝ := {s | ∃ p : List G, p.prod ∉ W ∧ (p.map c).sum = s}
  have hs : (l.map c).sum ∈ S := ⟨l, hw, rfl⟩
  have hn : S.Nonempty := ⟨_, hs⟩
  have hb : ε ∈ lowerBounds S := by
    rintro _ ⟨_ | ⟨x, p⟩, hp, rfl⟩
    · exact (hp hW).elim
    rw [List.map_cons, List.sum_cons]
    refine le_add_of_le_of_nonneg (le_add_of_nonneg_left (hf x)) (List.sum_nonneg ?_)
    intro a ha
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp ha
    exact add_nonneg (hf y) hε.le
  let d := sInf S
  have hd : 0 < d := hε.trans_le (le_csInf hn fun _ ha ↦ hb ha)
  have hb' : BddBelow S := ⟨ε, hb⟩
  have eq (p : List G) : (p.map (fun x ↦ (f x + ε) / d)).sum = (p.map c).sum / d :=
    by simp only [c, div_eq_mul_inv, List.sum_map_mul_right]
  refine ⟨ε, d, hε, hd, (csInf_le hb' hs).trans_lt he, ?_, ?_⟩
  · intro p hp
    rw [eq, div_lt_iff₀ hd, one_mul] at hp
    exact by_contra fun h ↦ hp.not_ge (csInf_le hb' ⟨p, h, rfl⟩)
  · obtain ⟨_, ⟨p, hp, rfl⟩, ha⟩ := exists_lt_of_csInf_lt hn
      (show d < 2 * d by linarith)
    exact ⟨p, by rwa [eq, div_lt_iff₀ hd], hp⟩

variable [TopologicalSpace G]

/-- The word norm of the prices detects a fixed identity neighborhood. -/
theorem barrier (hw : Weighted G) (hU : 1 ∈ U) (hs : U⁻¹ = U)
    (hd : Detect U) (hn : W ∈ 𝓝 1) (hc : IsCompact W) (hi : W⁻¹ = W) (ht : W ^ 5 ⊆ U) :
    ∃ r : ℝ, 0 < r ∧ ∀ x, wordNorm (price U) x < r → x ∈ W := by
  obtain ⟨n, hn', hnW⟩ := hd W hn
  obtain ⟨k, V, hk, hv, trap⟩ := hw W hc hn hi (2 * n) (by omega)
  obtain ⟨b, hb, hbV⟩ := hd V hv
  refine ⟨1 / ((b : ℝ) * k), by positivity, fun x hx ↦ ?_⟩
  by_contra he
  obtain ⟨l, rfl, hl⟩ := exists_list_of_wordNorm_lt hx
  obtain ⟨ε, d, hε, hp, hd', hfirst, p, hcost, hesc⟩ :=
    normalize (mem_of_mem_nhds hn) (nonneg hU) l hl he
  let c := fun x ↦ (price U x + ε) / d
  have hpos (x) : 0 < c x := div_pos (add_pos_of_nonneg_of_pos (nonneg hU x) hε) hp
  have hinv (x) : c x⁻¹ = c x := by simp only [c, inv hs]
  have hpowers (x : G) (j : ℕ) (hj : j * c x ≤ k) : x ^ j ∈ V := by
    apply hbV
    intro i hi
    rw [← pow_mul]
    apply pow_mem hU
    have hle : (j : ℝ) * price U x ≤ k * d := by
      apply le_trans (mul_le_mul_of_nonneg_left
        (le_add_of_nonneg_right hε.le) (Nat.cast_nonneg j))
      rw [← div_le_iff₀ hp, mul_div_assoc]
      exact hj
    calc
      ((↑(j * i) : ℝ) * price U x) = i * ((j : ℝ) * price U x) := by push_cast; ring
      _ ≤ b * ((k : ℝ) * d) := mul_le_mul (by exact_mod_cast hi) hle
        (mul_nonneg (Nat.cast_nonneg _) (nonneg hU _)) (by positivity)
      _ < 1 := by
        rw [← mul_assoc]
        exact (lt_div_iff₀' (by positivity : 0 < (b : ℝ) * k)).mp hd'
  apply hesc
  apply hnW
  intro j hj
  have hdub : ((List.replicate j p).flatten.map c).sum ≤ (↑(2 * n) : ℝ) := by
    rw [List.map_flatten, List.map_replicate, List.sum_flatten, List.map_replicate,
      List.sum_replicate, nsmul_eq_mul]
    calc
      _ ≤ j * (2 : ℝ) := mul_le_mul_of_nonneg_left hcost.le (Nat.cast_nonneg _)
      _ ≤ (↑(2 * n) : ℝ) := by push_cast; linarith [(Nat.cast_le (α := ℝ)).mpr hj]
  have hh := ht (trap c hpos hinv hfirst hpowers _ hdub)
  rwa [List.prod_flatten, List.map_replicate, List.prod_replicate] at hh

end NssLength

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_017

-- Source: TbeOp0322/Tangent.lean
section _Consolidated_018

/-!
# Invisible elements act trivially to first order

Suppose conjugation moves some arbitrarily small elements a distance comparable to their
length. Take an ultrafilter of such elements. Choose a test function detecting each
displacement and take the ultralimit of the rescaled functions on paths. The quadratic
error disappears in the limit, yielding a functional on which conjugation acts
nontrivially. This gives a continuous representation distinguishing the given element.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Filter Set Topology

variable {G : Type} [Group G] [TopologicalSpace G] {L : EscapeLength G}

namespace Tangent

omit [Group G] [TopologicalSpace G] in
private theorem bounded_limit (u : Ultrafilter G) (f : G → ℂ) (r : ℝ)
    (hf : ∀ᶠ i in (u : Filter G), ‖f i‖ ≤ r) :
    ∃ a : ℂ, Tendsto f (u : Filter G) (𝓝 a) ∧ ‖a‖ ≤ r := by
  obtain ⟨a, ha, h⟩ := (isCompact_closedBall (0 : ℂ) r).ultrafilter_le_nhds' (u.map f)
    (show ∀ᶠ z in ((u.map f : Ultrafilter ℂ) : Filter ℂ), z ∈ Metric.closedBall 0 r by
      simpa only [Ultrafilter.coe_map, eventually_map, Metric.mem_closedBall, dist_zero_right]
        using hf)
  rw [Ultrafilter.coe_map] at h
  exact ⟨a, h, by simpa only [Metric.mem_closedBall, dist_zero_right] using ha⟩

private theorem separation (u : Ultrafilter G) (hu : (u : Filter G) ≤ 𝓝 (1 : G))
    (hp : ∀ᶠ i in (u : Filter G), 0 < L i)
    (ht : HasTests L) (p q : Path L (u : Filter G)) (ε : ℝ) (hε : 0 < ε)
    (h : ∀ᶠ i in (u : Filter G), ε * L i < L (p.val i * (q.val i)⁻¹)) :
    ∃ F : dual L (u : Filter G), value F p ≠ value F q := by
  obtain ⟨C, c, hC, hc, tests⟩ := ht
  let d : Path L (u : Filter G) :=
    { val := fun i => p.val i * (q.val i)⁻¹
      radius := p.radius + q.radius
      pos := add_pos p.pos q.pos
      bound := by
        filter_upwards [p.bound, q.bound] with i a b
        rw [add_mul]
        exact (L.mul _ _).trans (add_le_add a (by rwa [L.inv])) }
  choose f hf hb he using fun i => tests (d.val i)
  let B (r : Path L (u : Filter G)) (i : G) := f i (r.val i) / (L i : ℂ)
  have bd (r : Path L (u : Filter G)) :
      ∀ᶠ i in (u : Filter G), ‖B r i‖ ≤ r.radius * C := by
    filter_upwards [hp, r.bound] with i hi hri
    unfold B
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hi, div_le_iff₀ hi, mul_comm r.radius, mul_assoc]
    exact (hb _ _).trans (mul_le_mul_of_nonneg_left hri hC.le)
  choose b lim bound using fun r => bounded_limit u (B r) (r.radius * C) (bd r)
  have ha (x y w : Path L (u : Filter G))
      (hw : ∀ᶠ i in (u : Filter G), w.val i = x.val i * y.val i) :
      b w = b x + b y := by
    have zero : Tendsto (fun i => ‖B w i - B x i - B y i‖) (u : Filter G) (𝓝 0) := by
      have hz : Tendsto (fun i => C * x.radius * L (y.val i)) (u : Filter G) (𝓝 0) :=
        by simpa only [mul_zero] using (path_small hu y).const_mul (C * x.radius)
      refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hz
      filter_upwards [hw, hp, x.bound] with i hwi hi hxi
      simp only [B, ← sub_div, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hi,
        div_le_iff₀ hi, hwi]
      refine (he i _ _).trans ?_
      calc
        _ ≤ C * (x.radius * L i) * L (y.val i) :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hxi hC.le) (L.nonneg _)
        _ = _ := by ring
    have ht' := tendsto_nhds_unique (((lim w).sub (lim x)).sub (lim y)).norm zero
    exact sub_eq_iff_eq_add'.mp (sub_eq_zero.mp (norm_eq_zero.mp ht'))
  obtain ⟨F, hF⟩ := exists_value b C bound ha
  have hb' : c * ε ≤ ‖b d‖ := by
    apply ge_of_tendsto (lim d).norm
    filter_upwards [h, hp] with i hi hip
    simp only [B, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hip,
      le_div_iff₀ hip, mul_assoc]
    exact (mul_le_mul_of_nonneg_left hi.le hc.le).trans (hf i)
  refine ⟨F, fun eq => ?_⟩
  have e := value_mul F d q p (Eventually.of_forall fun i => by simp only [inv_mul_cancel_right, d])
  rw [eq, hF d] at e
  have eb : b d = 0 := by simpa only [add_eq_right] using e.symm
  rw [eb, norm_zero] at hb'
  exact (mul_pos hc hε).not_ge hb'

end Tangent

open Tangent

/-- An element invisible in complex Banach algebras has first-order trivial conjugation. -/
theorem flat_of_invisible [IsTopologicalGroup G] (L : EscapeLength G) (h : CommBound L)
    (ht : HasTests L) (z : G) (hz : Invisible z) : FlatAt L z := by
  intro ε hε
  by_contra he
  have freq : ∃ᶠ x in 𝓝 (1 : G), ε * L x < L (z * x * z⁻¹ * x⁻¹) := by
    exact fun hne => he (hne.mono fun _ hx => le_of_not_gt hx)
  have := frequently_iff_neBot.mp freq
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le
    (𝓝 (1 : G) ⊓ 𝓟 {x | ε * L x < L (z * x * z⁻¹ * x⁻¹)})
  obtain ⟨h₁, h₂⟩ := le_inf_iff.mp hu
  have he' : ∀ᶠ x in (u : Filter G), ε * L x < L (z * x * z⁻¹ * x⁻¹) :=
    le_principal_iff.mp h₂
  have hp : ∀ᶠ x in (u : Filter G), 0 < L x := by
    filter_upwards [he'] with x hx
    exact L.pos x (fun e => by simp [e, L.one] at hx)
  let q : Tangent.Path L (u : Filter G) := ⟨id, 1, one_pos, Eventually.of_forall fun _ => by simp⟩
  obtain ⟨F, hF⟩ := separation u h₁ hp ht (twist z⁻¹ q) q ε hε
    (by simpa only [twist, inv_inv, q, id_eq] using he')
  have hid := hz (dual L (u : Filter G) →L[ℂ] dual L (u : Filter G))
    (representation L (u : Filter G)) (continuous_representation h₁ h)
  have hinv : representation L (u : Filter G) z⁻¹ = 1 := by
    rw [← one_mul (representation L (u : Filter G) z⁻¹), ← hid, ← map_mul,
      mul_inv_cancel, map_one, hid]
  apply hF
  rw [← value_representation, hinv]
  rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_018

-- Source: TbeOp0322/Trapping/Compact.lean
section _Consolidated_019

/-!
# Uniform control of subgroups near a compact subgroup

We use the compact group separation property from Peter–Weyl in the form
of a closed subgroup and an open neighbourhood that contains no larger
subgroup. A finite intersection and the tube lemma give the ambient
neighbourhood needed in both steps of subgroup trapping.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace Trapping

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The pointwise separation property supplied by Peter–Weyl. -/
def Detectors : Prop :=
  ∀ {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] (x : H), x ≠ 1 →
      ∃ W : Set H, IsOpen W ∧ 1 ∈ W ∧ ∃ N : Subgroup H, N.Normal ∧ IsClosed (N : Set H) ∧
        x ∉ N ∧ (N : Set H) ⊆ W ∧ ∀ K : Subgroup H, (K : Set H) ⊆ W → K ≤ N

private theorem compact_separate [CompactSpace G] [T2Space G] (hd : Detectors)
    {V : Set G} (ho : IsOpen V) (hv : 1 ∈ V) :
    ∃ N : Subgroup G, IsClosed (N : Set G) ∧ (N : Set G) ⊆ V ∧
      ∃ W : Set G, IsOpen W ∧ (N : Set G) ⊆ W ∧
        ∀ K : Subgroup G, (K : Set G) ⊆ W → K ≤ N := by
  let p (S : Set G) := ∃ N : Subgroup G, IsClosed (N : Set G) ∧ (N : Set G) ⊆ Sᶜ ∧
    ∃ W : Set G, IsOpen W ∧ (N : Set G) ⊆ W ∧
      ∀ K : Subgroup G, (K : Set G) ⊆ W → K ≤ N
  suffices h : p Vᶜ by simpa only [p, compl_compl] using h
  refine ho.isClosed_compl.isCompact.induction_on (p := p) ?_ ?_ ?_ ?_
  · exact ⟨⊤, by simp, by simp, univ, isOpen_univ, subset_univ _, fun _ _ => le_top⟩
  · rintro S T hst ⟨N, hc, hn, hw⟩
    exact ⟨N, hc, hn.trans (compl_subset_compl.mpr hst), hw⟩
  · rintro S T ⟨N, hc, hn, W, hw, hN, h⟩ ⟨M, hc', hm, Z, hz, hM, h'⟩
    refine ⟨N ⊓ M, hc.inter hc', ?_, W ∩ Z, hw.inter hz, inter_subset_inter hN hM, ?_⟩
    · exact fun x hx hx' => hx'.elim (hn hx.1) (hm hx.2)
    · exact fun K hK => le_inf (h K (hK.trans inter_subset_left))
        (h' K (hK.trans inter_subset_right))
  · intro x hx
    obtain ⟨W, hw, _, N, _, hc, hN, hn, h⟩ := hd x (fun e => hx (e.symm ▸ hv))
    exact ⟨(N : Set G)ᶜ, mem_nhdsWithin_of_mem_nhds (hc.isOpen_compl.mem_nhds hN),
      N, hc, by simp only [compl_compl, Std.le_refl], W, hw, hn, h⟩

private theorem compact_mul {N : Subgroup G} (hc : IsCompact (N : Set G))
    {U : Set G} (ho : IsOpen U) (hn : (N : Set G) ⊆ U) :
    ∃ W : Set G, IsOpen W ∧ (N : Set G) ⊆ W ∧ W ^ 2 ⊆ U := by
  have h : (N : Set G) ×ˢ (N : Set G) ⊆ (fun z : G × G => z.1 * z.2) ⁻¹' U :=
    fun _ hz => hn (N.mul_mem hz.1 hz.2)
  obtain ⟨A, B, ha, hb, hA, hB, hs⟩ := generalized_tube_lemma hc hc
    (ho.preimage continuous_mul) h
  refine ⟨A ∩ B, ha.inter hb, subset_inter hA hB, ?_⟩
  rw [sq, mul_subset_iff]
  exact fun x hx y hy => hs (show (x, y) ∈ A ×ˢ B from ⟨hx.1, hy.2⟩)

variable [T2Space G] [LocallyCompactSpace G]

/-- A compact subgroup has arbitrarily small compact symmetric neighbourhoods
whose fifth powers remain in the prescribed ambient open set. -/
theorem compact_neighbourhood {N : Subgroup G} (hc : IsCompact (N : Set G))
    {U : Set G} (ho : IsOpen U) (hn : (N : Set G) ⊆ U) :
    ∃ L : Set G, IsCompact L ∧ (N : Set G) ⊆ interior L ∧ L⁻¹ = L ∧ L ^ 5 ⊆ U := by
  obtain ⟨W, hw, hw', hW⟩ := compact_mul hc ho hn
  obtain ⟨Z, hz, hz', hZ⟩ := compact_mul hc hw hw'
  obtain ⟨Y, hy, hy', hY⟩ := compact_mul hc hz hz'
  obtain ⟨K, hK, hk, hky⟩ := exists_compact_between hc hy hy'
  let L := K ∩ K⁻¹
  have hl : (N : Set G) ⊆ interior L := by
    rw [show L = K ∩ K⁻¹ from rfl, interior_inter]
    intro x hx
    exact ⟨hk hx, interior_maximal (inv_subset_inv.mpr interior_subset)
      isOpen_interior.inv (mem_inv.mpr (hk (N.inv_mem hx)))⟩
  refine ⟨L, hK.inter hK.inv, hl, ?_, ?_⟩
  · ext x
    simp only [inter_inv, inv_inv, mem_inter_iff, Set.mem_inv, and_comm, L]
  · have h₈ : Y ^ 8 ⊆ U := by
      rw [show (8 : ℕ) = 2 * 2 * 2 from rfl, pow_mul, pow_mul]
      exact (pow_subset_pow_left ((pow_subset_pow_left hY).trans hZ)).trans hW
    exact (pow_subset_pow (inter_subset_left.trans hky) (hy' N.one_mem)
      (show 5 ≤ 8 by decide)).trans h₈

/-- Inside a compact subgroup H one can impose a uniform neighbourhood condition
forcing all smaller subgroups into a single compact subgroup N near the identity. -/
theorem compact_trap (hd : Detectors) {H : Subgroup G} (hH : IsCompact (H : Set G))
    {V : Set G} (hv : V ∈ 𝓝 (1 : G)) :
    ∃ N : Subgroup G, N ≤ H ∧ IsCompact (N : Set G) ∧
      ∃ L : Set G, IsCompact L ∧ (N : Set G) ⊆ interior L ∧ L⁻¹ = L ∧ L ^ 5 ⊆ V ∧
        ∀ K : Subgroup G, K ≤ H → (K : Set G) ⊆ L ^ 5 → K ≤ N := by
  have : CompactSpace H := isCompact_iff_compactSpace.mp hH
  obtain ⟨U, hU, ho, h₁⟩ := mem_nhds_iff.mp hv
  let f : H → G := Subtype.val
  obtain ⟨M, hc, hm, W, hw, hmw, hsub⟩ := compact_separate hd
    (ho.preimage (show Continuous f from continuous_subtypeVal))
    (show (1 : H) ∈ f ⁻¹' U from h₁)
  obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp hw
  let N := M.map H.subtype
  have hN : IsCompact (N : Set G) := hc.isCompact.image continuous_subtypeVal
  have hn : (N : Set G) ⊆ U ∩ O := by
    rintro x ⟨y, hy, rfl⟩
    have hy' : y ∈ f ⁻¹' O := by rw [show f ⁻¹' O = W from he]; exact hmw hy
    exact ⟨hm hy, hy'⟩
  obtain ⟨L, hL, hl, hs, h₅⟩ := compact_neighbourhood hN (ho.inter hO) hn
  refine ⟨N, Subgroup.map_subtype_le M, hN, L, hL, hl, hs,
    h₅.trans (inter_subset_left.trans hU), ?_⟩
  intro K hK hk x hx
  have hkw : (K.subgroupOf H : Set H) ⊆ W := by
    rw [← he]
    exact fun _ h => (h₅ (hk (Subgroup.mem_subgroupOf.mp h))).2
  exact ⟨⟨x, hK hx⟩, hsub (K.subgroupOf H) hkw (Subgroup.mem_subgroupOf.mpr hx), rfl⟩

/-- For every compact symmetric identity neighbourhood U one can shrink the
neighbourhood so that the small subgroups jointly generate a subgroup in U. -/
theorem trapping_symmetric (hd : Detectors) (hw : Weighted G)
    {U : Set G} (hc : IsCompact U) (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U) :
    ∃ V ∈ 𝓝 (1 : G), (words V : Set G) ⊆ U := by
  by_contra! h
  obtain ⟨H, hH, hb⟩ := compact_obstruction hw hc hu hs h
  obtain ⟨N, _, _, L, hL, hn, hsym, h₅, hsub⟩ := compact_trap hd hH hu
  have h₁ := hn N.one_mem
  have hle : L ⊆ U := (subset_pow (interior_subset h₁) (by decide : 5 ≠ 0)).trans h₅
  obtain ⟨x, hx, hpow⟩ := hb L hL (mem_interior_iff_mem_nhds.mp h₁) hsym hle
  have hzp : (Subgroup.zpowers (x : G) : Set G) ⊆ L ^ 5 := by
    intro y hy
    obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    exact hpow j
  exact hx (hn (hsub _ (Subgroup.zpowers_le.mpr x.property) hzp
    (Subgroup.mem_zpowers (x : G))))

end Trapping

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_019

-- Source: TbeOp0322/Bump.lean
section _Consolidated_020

/-!
# Test vectors for the escape estimates

Given a subadditive symmetric length `d`, possibly discontinuous, enlarge the cone
`(1 - d)₊` on an open set by taking a supremum of right translates. This gives a
measurable test function. As in the escape arguments in Tao, *Hilbert's Fifth Problem
and Related Topics*, section 1.5, its left translations are Lipschitz for `d`.
We use the resulting vectors in Haar `L²` for both weighted trapping and the
commutator estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped Pointwise ComplexInnerProductSpace

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A symmetric length with small unit ball. -/
structure CutLength (U : Set G) (d : G → ℝ) : Prop where
  /-- Nonnegativity. -/
  nonneg : ∀ x, 0 ≤ d x
  /-- Value at the identity. -/
  one : d 1 = 0
  /-- Symmetry. -/
  inv : ∀ x, d x⁻¹ = d x
  /-- Subadditivity. -/
  mul : ∀ x y, d (x * y) ≤ d x + d y
  /-- The open unit ball stays in the prescribed set. -/
  small : ∀ x, d x < 1 → x ∈ U

private theorem exists_bump {U : Set G} (hn : U ∈ 𝓝 (1 : G)) (d : G → ℝ)
    (hd : CutLength U d) :
    ∃ f : G → ℝ, LowerSemicontinuous f ∧
      (∀ x, 0 ≤ f x ∧ f x ≤ 1) ∧ (∀ x ∈ interior U, f x = 1) ∧
      (∀ x, f x ≠ 0 → x ∈ U ^ 2) ∧ ∀ g x, |f (g * x) - f x| ≤ d g := by
  have h1 : (1 : G) ∈ interior U := mem_interior_iff_mem_nhds.mpr hn
  have : Nonempty (interior U) := ⟨⟨1, h1⟩⟩
  let u := fun x => max 0 (1 - d x)
  let F := fun (x : G) (y : interior U) => u (x * (y : G)⁻¹)
  let f := fun x => ⨆ y, F x y
  have hu (x : G) : u x ≤ 1 := max_le zero_le_one (sub_le_self _ (hd.nonneg x))
  have hb (x : G) : BddAbove (range (F x)) :=
    ⟨1, by rintro _ ⟨y, rfl⟩; exact hu _⟩
  have hle (x : G) (y : interior U) : F x y ≤ f x := le_ciSup (hb x) y
  have hnon (x : G) : 0 ≤ f x := (le_max_left _ _).trans (hle x ⟨1, h1⟩)
  have hone (x : G) : f x ≤ 1 := ciSup_le fun y => hu _
  have hstep (g x : G) : f x ≤ f (g * x) + d g := by
    refine ciSup_le fun y => ?_
    apply le_trans _ (add_le_add_left (hle (g * x) y) (d g))
    have h := hd.mul g (x * (y : G)⁻¹)
    rw [← mul_assoc g x] at h
    simp only [F, u]
    exact max_le (add_nonneg (le_max_left _ _) (hd.nonneg g))
      (by linarith only [h, le_max_right (0 : ℝ) (1 - d (g * x * (y : G)⁻¹))])
  refine ⟨f, ?_, fun x => ⟨hnon x, hone x⟩, ?_, ?_, ?_⟩
  · refine lowerSemicontinuous_iff_isOpen_preimage.mpr fun r => ?_
    have he : f ⁻¹' Ioi r = {z | r < u z} * interior U := by
      ext x
      change r < ⨆ y, F x y ↔ _
      rw [lt_ciSup_iff (hb x)]
      constructor
      · rintro ⟨y, hy⟩
        exact ⟨_, hy, y, y.property, inv_mul_cancel_right _ _⟩
      · rintro ⟨z, hz, y, hy, rfl⟩
        exact ⟨⟨y, hy⟩, by simpa only [mul_inv_cancel_right, F] using (show r < u z from hz)⟩
    rw [he]
    exact isOpen_interior.mul_left
  · intro x hx
    exact le_antisymm (hone x) (by simpa [F, u, hd.one] using hle x ⟨x, hx⟩)
  · intro x hx
    obtain ⟨y, hy⟩ := (lt_ciSup_iff (hb x)).mp ((hnon x).lt_of_ne hx.symm)
    have hy' : d (x * (y : G)⁻¹) < 1 :=
      sub_pos.mp ((lt_max_iff.mp hy).resolve_left (lt_irrefl _))
    rw [sq]
    exact ⟨_, hd.small _ hy', y, interior_subset y.property, inv_mul_cancel_right _ _⟩
  · intro g x
    have hi := hstep g⁻¹ (g * x)
    rw [hd.inv, inv_mul_cancel_left] at hi
    exact abs_sub_le_iff.mpr ⟨by linarith, by linarith [hstep g x]⟩

variable [T2Space G] [MeasurableSpace G] [BorelSpace G]
    (μ : Measure G) [μ.IsHaarMeasure] {U : Set G}

omit [T2Space G] in
private theorem inner_eq_zero_of_far (hs : U⁻¹ = U) {u v : Lp ℂ 2 μ}
    {f g : G → ℂ} (hu : ⇑u =ᵐ[μ] f) (hv : ⇑v =ᵐ[μ] g)
    (hf : ∀ x, f x ≠ 0 → x ∈ U ^ 2) (hg : ∀ x, g x ≠ 0 → x ∈ U ^ 2)
    {a : G} (ha : a ∉ U ^ 4) : ⟪translation μ a u, v⟫ = 0 := by
  rw [L2.inner_def]
  apply integral_eq_zero_of_ae
  filter_upwards [translation_ae μ a hu, hv] with x hx hy
  rw [hx, hy, comp_apply]
  by_cases h : f (a⁻¹ * x) = 0
  · simp only [h, RCLike.inner_apply, map_zero, mul_zero, Pi.zero_apply]
  by_cases h' : g x = 0
  · simp only [h', RCLike.inner_apply, zero_mul, Pi.zero_apply]
  have hi : (a⁻¹ * x)⁻¹ ∈ U ^ 2 := by
    have hh : (a⁻¹ * x)⁻¹ ∈ (U ^ 2)⁻¹ := by simpa using hf _ h
    rwa [← inv_pow, hs] at hh
  have hp := mul_mem_mul (hg x h') hi
  rw [← pow_add, mul_inv_rev, inv_inv, mul_inv_cancel_left] at hp
  exact (ha hp).elim

/-- The test vector `η` and bound `C` are independent of the length. The vector `v` depends
on it, and its translates vary in norm at the prescribed rate. Outside a fixed compact set,
these translates are orthogonal both to `v` and to `η`. -/
theorem exists_test_vectors (hU : IsCompact U) (hn : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U) :
    ∃ (η : Lp ℂ 2 μ) (C : ℝ), η ≠ 0 ∧ 0 < C ∧
      ∀ d : G → ℝ, CutLength U d → ∃ v : Lp ℂ 2 μ, ‖v‖ ≤ C ∧
        ⟪v, η⟫ = ⟪η, η⟫ ∧ (∀ x, ‖translation μ x v - v‖ ≤ C * d x) ∧
        ∀ x ∉ U ^ 4, ⟪translation μ x v, η⟫ = 0 ∧ ⟪translation μ x v, v⟫ = 0 := by
  have h1 := mem_of_mem_nhds hn
  have hfin : μ (interior U) ≠ ⊤ :=
    (lt_of_le_of_lt (measure_mono interior_subset) hU.measure_lt_top).ne
  let η : Lp ℂ 2 μ := indicatorConstLp 2 isOpen_interior.measurableSet hfin (1 : ℂ)
  have hη : ⇑η =ᵐ[μ] (interior U).indicator (fun _ => (1 : ℂ)) := indicatorConstLp_coeFn
  have hnη : η ≠ 0 := by
    have hp : 0 < μ.real (interior U) :=
      ENNReal.toReal_pos (μ.measure_pos_of_mem_nhds (interior_mem_nhds.mpr hn)).ne' hfin
    apply norm_pos_iff.mp
    rw [show η = _ from rfl, norm_indicatorConstLp (by norm_num) ENNReal.ofNat_ne_top]
    exact mul_pos (by simp only [norm_one, zero_lt_one]) (Real.rpow_pos_of_pos hp _)
  let I : Lp ℂ 2 μ := indicatorConstLp 2 (compact_set_pow hU 3).measurableSet
    (compact_set_pow hU 3).measure_lt_top.ne (1 : ℂ)
  have hI : ⇑I =ᵐ[μ] (U ^ 3).indicator (fun _ => (1 : ℂ)) := indicatorConstLp_coeFn
  refine ⟨η, 2 * ‖I‖ + 1, hnη, by positivity, fun d hd => ?_⟩
  obtain ⟨f, hf, hb, he, hsupport, hstep⟩ := exists_bump hn d hd
  let F : G → ℂ := Complex.ofReal ∘ f
  have hF (x : G) : F x ≠ 0 → x ∈ U ^ 2 := fun hx =>
    hsupport x (Complex.ofReal_ne_zero.mp hx)
  have h₃ (x : G) : F x ≠ 0 → x ∈ U ^ 3 := fun hx =>
    pow_subset_pow_right h1 (by decide : 2 ≤ 3) (hF _ hx)
  have hb' : ∀ᵐ x ∂μ, ‖F x‖ ≤ ‖I x‖ := by
    filter_upwards [hI] with x hx
    rw [hx]
    by_cases h : F x = 0
    · simp only [h, norm_zero, norm_nonneg]
    rw [indicator_of_mem (h₃ x h), norm_one]
    simpa [F, Real.norm_eq_abs, abs_of_nonneg (hb x).1] using (hb x).2
  have hl : MemLp F 2 μ := (Lp.memLp I).mono
    (Complex.measurable_ofReal.comp hf.measurable).aestronglyMeasurable hb'
  let v := hl.toLp F
  have hv : ⇑v =ᵐ[μ] F := hl.coeFn_toLp
  have hle : ‖v‖ ≤ ‖I‖ := by
    apply Lp.norm_le_norm_of_ae_le
    filter_upwards [hv, hb'] with x hx h
    rwa [hx]
  refine ⟨v, by linarith [norm_nonneg I], ?_, ?_, ?_⟩
  · rw [L2.inner_def, L2.inner_def]
    apply integral_congr_ae
    filter_upwards [hv, hη] with x hx hy
    rw [hx, hy]
    by_cases h : x ∈ interior U
    · simp [h, F, he x h]
    · simp [h]
  · intro g
    by_cases hg : g ∈ U
    · have hh : ‖translation μ g v - v‖ ≤ d g * ‖I‖ := by
        apply Lp.norm_le_mul_norm_of_ae_le_mul
        filter_upwards [Lp.coeFn_sub (translation μ g v) v, translation_ae μ g hv, hv, hI]
          with x hx hx₁ hx₂ hx₃
        rw [hx, Pi.sub_apply, hx₁, hx₂, hx₃, comp_apply]
        by_cases h : x ∈ U ^ 3
        · rw [indicator_of_mem h, norm_one, mul_one]
          simpa [F, ← Complex.ofReal_sub, Real.norm_eq_abs, hd.inv] using hstep g⁻¹ x
        have hzero : F x = 0 := by_contra fun e => h (h₃ _ e)
        have hzero' : F (g⁻¹ * x) = 0 := by
          by_contra e
          apply h
          simpa only [← pow_succ', Nat.reduceAdd, mul_inv_cancel_left] using mul_mem_mul hg (hF _ e)
        simp only [hzero', hzero, sub_self, norm_zero, h, not_false_eq_true, indicator_of_notMem,
            mul_zero, Std.le_refl]
      rw [mul_comm (d g)] at hh
      exact hh.trans (mul_le_mul_of_nonneg_right (by linarith [norm_nonneg I]) (hd.nonneg g))
    · have h := norm_sub_le (translation μ g v) v
      rw [translation_norm] at h
      have h' : 1 ≤ d g := le_of_not_gt (mt (hd.small g) hg)
      exact h.trans (le_trans (by linarith : ‖v‖ + ‖v‖ ≤ 2 * ‖I‖ + 1)
        (le_mul_of_one_le_right (by positivity) h'))
  · intro x hx
    refine ⟨inner_eq_zero_of_far μ hs hv hη hF ?_ hx,
      inner_eq_zero_of_far μ hs hv hv hF hF hx⟩
    intro y hy
    apply subset_pow h1 (by decide : 2 ≠ 0)
    exact interior_subset (by_contra fun h => hy (indicator_of_notMem h _))

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_020

-- Source: TbeOp1090/FreeSequenceCube.lean
section _Consolidated_021

/-!
# The reduction of Dow and Guerrero Sánchez

A space `X` has a `ℙ`-diagonal if the complement of its diagonal is covered by compact sets
`A f`, `f : ℕ → ℕ`, monotone for the pointwise order (`HasPDiagonal`). Dow and Guerrero Sánchez
showed that a compact Hausdorff space with a `ℙ`-diagonal that contains a free sequence of length
`ω₁` has a closed subset mapping continuously onto the Cantor cube `2^{ω₁}`. With the theorem of
Cascales, Orihuela and Tkachuk for countably tight spaces and Arhangel'skiĭ's free-sequence theorem,
this gives the reduction `ReductionToCantorCube` used in Dow and Hart's solution of the metrization
problem for compact spaces with a `ℙ`-diagonal.

The proof argues by contradiction with Šapirovskiĭ's theorem: if no closed subset maps onto
`2^{ω₁}`, every nonempty closed set has a point with a countable local `π`-base inside that set.
Let `x` be the free sequence and `Y` the union of the closures of its proper initial segments.
A maximal family `𝓕` of nonempty subsets of `Y` containing the closures of their countable
subsets, containing the tails of `x` and closed under binary intersections, is closed under
countable intersections and contains `sig H` (the union of the closures of the countable subsets
of `H`) whenever `H ⊆ Y` meets every member. The original argument then takes a countable
elementary submodel; here it is replaced by an explicit countable closure (`ClosureData`): a
countable set `D` of points and a countable subfamily `𝒜 ⊆ 𝓕` closed under the finitely many
operations the proof uses. The closed set `Z = ⋂_{S ∈ 𝒜} closure (S ∩ D)` is nonempty and misses
`D`. Choosing `y ∈ D` and `z ∈ Z` with `(y, z) ∈ A h₀`, every open set meeting `Z` contains pairs
from members of `𝒜` lying in `bigK A t` for every finite sequence `t` above `h₀` (`exists_pair`).
A recursion along a countable local `π`-base of `Z` at a point `p` then produces pairs in a single
`A h` accumulating at `(p, p)`, contradicting that `A h` is closed and misses the diagonal.

The convergence of the free sequence, obtained in the original from a theorem of Juhász and
Szentmiklóssy, is not needed by this argument.

## Main results

* `false_of_hasPDiagonal_of_freeSequence`: the main lemma, with the conclusion of Šapirovskiĭ's
  theorem as a hypothesis;
* `exists_isClosed_surjective_cantorCube_of_hasPDiagonal_of_freeSequence`: Theorem 2.4 of Dow and
  Guerrero Sánchez, in free-sequence form;
* `reductionToCantorCube`: the proposition `ReductionToCantorCube`.

## References

* A. Dow and D. Guerrero Sánchez, *Domination conditions under which a compact space is
  metrisable*, Bull. Aust. Math. Soc. 91 (2015) 502–507, Theorem 2.4.
* B. E. Šapirovskiĭ, *Maps onto Tikhonov cubes*, Russian Math. Surveys 35:3 (1980) 145–156.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace DGS

/-! ## Sets attached to a free sequence -/

section Free

variable {X : Type*} [TopologicalSpace X] (x : OmegaOne → X)

/-- The union of the closures of the proper initial segments of `x`. -/
def initClosure : Set X := ⋃ α, closure (x '' Iio α)

/-- The part of `initClosure x` in the closure of the tail of `x` from `α` on. -/
def tailSet (α : OmegaOne) : Set X := initClosure x ∩ closure (x '' Ici α)

/-- A subset of `initClosure x` containing the closure of each of its countable subsets. -/
def IsBdd (S : Set X) : Prop := S ⊆ initClosure x ∧ ∀ C ⊆ S, C.Countable → closure C ⊆ S

/-- The union of the closures of the countable subsets of `H`. -/
def sig (H : Set X) : Set X := {u | ∃ C ⊆ H, C.Countable ∧ u ∈ closure C}

variable {x}

theorem closure_image_Iio_mono {α β : OmegaOne} (h : α ≤ β) :
    closure (x '' Iio α) ⊆ closure (x '' Iio β) :=
  closure_mono (image_mono (Iio_subset_Iio h))

theorem closure_image_Iio_subset (α : OmegaOne) : closure (x '' Iio α) ⊆ initClosure x :=
  subset_iUnion (fun α ↦ closure (x '' Iio α)) α

/-- A countable subset of `initClosure x` lies in the closure of an initial segment. -/
theorem exists_subset_closure_Iio {C : Set X} (hC : C ⊆ initClosure x) (hc : C.Countable) :
    ∃ β, C ⊆ closure (x '' Iio β) := by
  have h : ∀ c : C, ∃ α, (c : X) ∈ closure (x '' Iio α) := fun c ↦ mem_iUnion.1 (hC c.property)
  choose a ha using h
  have := hc.to_subtype
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  exact ⟨β, fun c hc ↦ closure_image_Iio_mono (hβ (mem_range_self ⟨c, hc⟩)) (ha ⟨c, hc⟩)⟩

theorem closure_subset_initClosure {C : Set X} (hC : C ⊆ initClosure x) (hc : C.Countable) :
    closure C ⊆ initClosure x := by
  obtain ⟨β, hβ⟩ := exists_subset_closure_Iio hC hc
  exact (closure_minimal hβ isClosed_closure).trans (closure_image_Iio_subset β)

theorem isBdd_tailSet (α : OmegaOne) : IsBdd x (tailSet x α) :=
  ⟨inter_subset_left, fun _ hC hc ↦ subset_inter
    (closure_subset_initClosure (hC.trans inter_subset_left) hc)
    (closure_minimal (hC.trans inter_subset_right) isClosed_closure)⟩

theorem mem_tailSet_self (α : OmegaOne) : x α ∈ tailSet x α := by
  obtain ⟨β, hβ⟩ := exists_gt α
  exact ⟨closure_image_Iio_subset β (subset_closure (mem_image_of_mem x hβ)),
    subset_closure (mem_image_of_mem x (mem_Ici.2 le_rfl))⟩

theorem tailSet_anti {α β : OmegaOne} (h : α ≤ β) : tailSet x β ⊆ tailSet x α :=
  inter_subset_inter_right _ (closure_mono (image_mono (Ici_subset_Ici.2 h)))

theorem tailSet_inter (α β : OmegaOne) : tailSet x α ∩ tailSet x β = tailSet x (max α β) := by
  refine Subset.antisymm ?_ (subset_inter (tailSet_anti (le_max_left _ _))
    (tailSet_anti (le_max_right _ _)))
  rcases le_total α β with h | h
  · rw [max_eq_right h]; exact inter_subset_right
  · rw [max_eq_left h]; exact inter_subset_left

theorem exists_not_mem_tailSet
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {y : X} (hy : y ∈ initClosure x) : ∃ α, y ∉ tailSet x α := by
  obtain ⟨α, hα⟩ := mem_iUnion.1 hy
  exact ⟨α, fun h ↦ disjoint_left.1 (hfree α) hα h.2⟩

theorem IsBdd.inter {S T : Set X} (hS : IsBdd x S) (hT : IsBdd x T) : IsBdd x (S ∩ T) :=
  ⟨inter_subset_left.trans hS.1, fun C hC hc ↦ subset_inter
    (hS.2 C (hC.trans inter_subset_left) hc) (hT.2 C (hC.trans inter_subset_right) hc)⟩

theorem IsBdd.iInter {S : ℕ → Set X} (hS : ∀ n, IsBdd x (S n)) : IsBdd x (⋂ n, S n) :=
  ⟨(iInter_subset S 0).trans (hS 0).1, fun C hC hc ↦ subset_iInter fun n ↦
    (hS n).2 C (hC.trans (iInter_subset S n)) hc⟩

theorem subset_sig (H : Set X) : H ⊆ sig H :=
  fun u hu ↦ ⟨{u}, singleton_subset_iff.2 hu, countable_singleton u, subset_closure rfl⟩

theorem sig_mono {H H' : Set X} (h : H ⊆ H') : sig H ⊆ sig H' :=
  fun _ ⟨C, hC, hc, hu⟩ ↦ ⟨C, hC.trans h, hc, hu⟩

theorem isBdd_sig {H : Set X} (hH : H ⊆ initClosure x) : IsBdd x (sig H) := by
  have hsub : sig H ⊆ initClosure x := fun u ⟨C, hC, hc, hu⟩ ↦
    closure_subset_initClosure (hC.trans hH) hc hu
  refine ⟨hsub, fun C' hC' hc' ↦ ?_⟩
  have h : ∀ c : C', ∃ C ⊆ H, C.Countable ∧ (c : X) ∈ closure C := fun c ↦ hC' c.property
  choose E hEH hEc hcE using h
  have := hc'.to_subtype
  refine fun u hu ↦ ⟨⋃ c, E c, iUnion_subset hEH, countable_iUnion hEc, ?_⟩
  refine closure_minimal (fun c hc ↦ ?_) isClosed_closure hu
  exact closure_mono (subset_iUnion E ⟨c, hc⟩) (hcE ⟨c, hc⟩)

/-- If a decreasing sequence of nonempty sets each contains the closure of each of its countable
subsets, then in a compact space the sequence has nonempty intersection. -/
theorem nonempty_iInter_of_isBdd [CompactSpace X] {G : ℕ → Set X} (hG : Antitone G)
    (hne : ∀ n, (G n).Nonempty) (hB : ∀ n, IsBdd x (G n)) : (⋂ n, G n).Nonempty := by
  choose g hg using hne
  let K : ℕ → Set X := fun n ↦ closure (g '' Ici n)
  have hK : ∀ n, K n ⊆ G n := fun n ↦ (hB n).2 _
    (by rintro _ ⟨m, hm, rfl⟩; exact hG hm (hg m)) ((Ici n).to_countable.image g)
  have hKne : (⋂ n, K n).Nonempty :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
      (fun n ↦ closure_mono (image_mono (Ici_subset_Ici.2 n.le_succ)))
      (fun n ↦ ⟨g n, subset_closure (mem_image_of_mem g (mem_Ici.2 le_rfl))⟩)
      isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
  exact hKne.mono (iInter_mono hK)

end Free

/-! ## A maximal family of bounded sets -/

section Family

variable {X : Type*} [TopologicalSpace X] (x : OmegaOne → X)

/-- A family of nonempty sets satisfying `IsBdd x`, containing every `tailSet x α` and closed
under binary intersections. -/
def IsGood (𝓕 : Set (Set X)) : Prop :=
  (∀ S ∈ 𝓕, IsBdd x S ∧ S.Nonempty) ∧ (∀ α, tailSet x α ∈ 𝓕) ∧ ∀ S ∈ 𝓕, ∀ T ∈ 𝓕, S ∩ T ∈ 𝓕

/-- `H` meets every member of `𝓕`. -/
def Pos (𝓕 : Set (Set X)) (H : Set X) : Prop := ∀ S ∈ 𝓕, (S ∩ H).Nonempty

variable {x}

omit [TopologicalSpace X] in
theorem Pos.mono {𝓕 : Set (Set X)} {H H' : Set X} (h : Pos 𝓕 H) (hH : H ⊆ H') : Pos 𝓕 H' :=
  fun S hS ↦ (h S hS).mono (inter_subset_inter_right S hH)

omit [TopologicalSpace X] in
theorem exists_inter_eq_empty_of_not_pos {𝓕 : Set (Set X)} {H : Set X} (h : ¬ Pos 𝓕 H) :
    ∃ G ∈ 𝓕, G ∩ H = ∅ := by
  simp only [Pos, not_forall, exists_prop, not_nonempty_iff_eq_empty] at h
  exact h

theorem isGood_range_tailSet : IsGood x (range (tailSet x)) := by
  refine ⟨?_, fun α ↦ mem_range_self α, ?_⟩
  · rintro _ ⟨α, rfl⟩
    exact ⟨isBdd_tailSet α, ⟨x α, mem_tailSet_self α⟩⟩
  · rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩
    exact ⟨max α β, (tailSet_inter α β).symm⟩

theorem exists_maximal_isGood : ∃ 𝓕, Maximal (IsGood x) 𝓕 := by
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {𝓕 | IsGood x 𝓕} (fun c hc hch hne ↦ by
    refine ⟨⋃₀ c, ⟨?_, fun α ↦ ?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro S ⟨𝓖, h𝓖, hS⟩
      exact (hc h𝓖).1 S hS
    · obtain ⟨𝓖, h𝓖⟩ := hne
      exact ⟨𝓖, h𝓖, (hc h𝓖).2.1 α⟩
    · rintro S ⟨𝓖₁, h₁, hS⟩ T ⟨𝓖₂, h₂, hT⟩
      rcases hch.total h₁ h₂ with h | h
      · exact ⟨𝓖₂, h₂, (hc h₂).2.2 S (h hS) T hT⟩
      · exact ⟨𝓖₁, h₁, (hc h₁).2.2 S hS T (h hT)⟩) _ isGood_range_tailSet
  exact ⟨m, hm⟩

variable {𝓕 : Set (Set X)} [CompactSpace X]

omit [CompactSpace X] in
/-- A bounded set meeting every member of a maximal good family belongs to it. -/
theorem mem_of_maximal (h𝓕 : Maximal (IsGood x) 𝓕) {E : Set X} (hE : IsBdd x E)
    (hpos : Pos 𝓕 E) : E ∈ 𝓕 := by
  obtain ⟨hmem, htail, hinter⟩ := h𝓕.1
  let 𝓕' : Set (Set X) := {S | S ∈ 𝓕 ∨ S = E ∨ ∃ T ∈ 𝓕, S = E ∩ T}
  have hEne : E.Nonempty := (hpos _ (htail ⊥)).mono inter_subset_right
  have hgood : IsGood x 𝓕' := by
    refine ⟨?_, fun α ↦ Or.inl (htail α), ?_⟩
    · rintro S (hS | rfl | ⟨T, hT, rfl⟩)
      · exact hmem S hS
      · exact ⟨hE, hEne⟩
      · exact ⟨hE.inter (hmem T hT).1, by rw [inter_comm]; exact hpos T hT⟩
    · have key : ∀ T ∈ 𝓕, E ∩ T ∈ 𝓕' := fun T hT ↦ Or.inr (Or.inr ⟨T, hT, rfl⟩)
      rintro S (hS | rfl | ⟨T, hT, rfl⟩) S' (hS' | rfl | ⟨T', hT', rfl⟩)
      · exact Or.inl (hinter S hS S' hS')
      · rw [inter_comm]; exact key S hS
      · rw [inter_left_comm]; exact key _ (hinter S hS T' hT')
      · exact key S' hS'
      · rw [inter_self]; exact Or.inr (Or.inl rfl)
      · rw [← inter_assoc, inter_self]; exact key T' hT'
      · rw [inter_assoc]; exact key _ (hinter T hT S' hS')
      · rw [inter_right_comm, inter_self]; exact key T hT
      · rw [← inter_inter_distrib_left]; exact key _ (hinter T hT T' hT')
  exact h𝓕.2 hgood (fun S hS ↦ Or.inl hS) (Or.inr (Or.inl rfl))

/-- A maximal good family is closed under countable intersections. -/
theorem iInter_mem_of_maximal (h𝓕 : Maximal (IsGood x) 𝓕) {S : ℕ → Set X} (hS : ∀ n, S n ∈ 𝓕) :
    ⋂ n, S n ∈ 𝓕 := by
  obtain ⟨hmem, -, hinter⟩ := h𝓕.1
  refine mem_of_maximal h𝓕 (IsBdd.iInter fun n ↦ (hmem _ (hS n)).1) fun T hT ↦ ?_
  let G : ℕ → Set X := fun n ↦ Nat.rec (motive := fun _ ↦ Set X) (T ∩ S 0)
    (fun n G ↦ G ∩ S (n + 1)) n
  have hGmem : ∀ n, G n ∈ 𝓕 := by
    intro n
    induction n with
    | zero => exact hinter T hT _ (hS 0)
    | succ n ih => exact hinter _ ih _ (hS (n + 1))
  have hGanti : Antitone G := antitone_nat_of_succ_le fun n ↦ inter_subset_left
  have hGS : ∀ n, G n ⊆ S n := by
    intro n
    cases n with
    | zero => exact inter_subset_right
    | succ n => exact inter_subset_right
  have hGT : G 0 ⊆ T := inter_subset_left
  refine (nonempty_iInter_of_isBdd hGanti (fun n ↦ (hmem _ (hGmem n)).2)
    (fun n ↦ (hmem _ (hGmem n)).1)).mono fun y hy ↦ ?_
  rw [mem_iInter] at hy
  exact ⟨hGT (hy 0), mem_iInter.2 fun n ↦ hGS n (hy n)⟩

omit [CompactSpace X] in
/-- If `H ⊆ initClosure x` meets every member of a maximal good family, so does `sig H`, which
then belongs to the family. -/
theorem sig_mem_of_maximal (h𝓕 : Maximal (IsGood x) 𝓕) {H : Set X} (hH : H ⊆ initClosure x)
    (hpos : Pos 𝓕 H) : sig H ∈ 𝓕 :=
  mem_of_maximal h𝓕 (isBdd_sig hH) (hpos.mono (subset_sig H))

end Family

/-! ## A countable closure -/

/-- Closing a countable set under countably-valued ternary operations, keeping only elements
satisfying a predicate `p`. -/
theorem exists_countable_closed {T : Type*} (p : T → Prop) (G : T → T → T → Set T)
    (hG : ∀ a b c, (G a b c).Countable) {S₀ : Set T} (hS₀ : S₀.Countable) (hp₀ : ∀ e ∈ S₀, p e) :
    ∃ S : Set T, S.Countable ∧ S₀ ⊆ S ∧ (∀ e ∈ S, p e) ∧
      ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ e ∈ G a b c, p e → e ∈ S := by
  let step : Set T → Set T := fun s ↦
    s ∪ ⋃ a ∈ s, ⋃ b ∈ s, ⋃ c ∈ s, {e | e ∈ G a b c ∧ p e}
  let s : ℕ → Set T := fun n ↦ Nat.rec (motive := fun _ ↦ Set T) S₀ (fun _ s ↦ step s) n
  have hs : ∀ n, (s n).Countable ∧ ∀ e ∈ s n, p e := by
    intro n
    induction n with
    | zero => exact ⟨hS₀, hp₀⟩
    | succ n ih =>
      refine ⟨ih.1.union (ih.1.biUnion fun a _ ↦ ih.1.biUnion fun b _ ↦ ih.1.biUnion
        fun c _ ↦ (hG a b c).mono fun _ he ↦ he.1), fun e he ↦ ?_⟩
      rcases he with he | he
      · exact ih.2 e he
      · simp only [mem_iUnion, mem_ofPred_eq] at he
        obtain ⟨_, _, _, _, _, _, -, he⟩ := he
        exact he
  have hmono : Monotone s := monotone_nat_of_le_succ fun n ↦ subset_union_left
  refine ⟨⋃ n, s n, countable_iUnion fun n ↦ (hs n).1, subset_iUnion s 0,
    fun e he ↦ ?_, fun a ha b hb c hc e he hpe ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 he
    exact (hs n).2 e hn
  · obtain ⟨i, hi⟩ := mem_iUnion.1 ha
    obtain ⟨j, hj⟩ := mem_iUnion.1 hb
    obtain ⟨k, hk⟩ := mem_iUnion.1 hc
    let N := max i (max j k)
    refine mem_iUnion.2 ⟨N + 1, Or.inr ?_⟩
    simp only [mem_iUnion, mem_ofPred_eq]
    exact ⟨a, hmono (le_max_left _ _) hi, b, hmono ((le_max_left _ _).trans (le_max_right _ _)) hj,
      c, hmono ((le_max_right _ _).trans (le_max_right _ _)) hk, he, hpe⟩

section Closure

variable {X : Type*} [TopologicalSpace X]

/-- The points `z` of `F` with `(y, z) ∈ bigK A t`. -/
def Hs (A : (ℕ → ℕ) → Set (X × X)) (F : Set X) (y : X) (t : List ℕ) : Set X :=
  {z | z ∈ F ∧ (y, z) ∈ bigK A t}

/-- The points `y` of `F` such that `Hs A F y t` meets every member of `𝓕`. -/
def Fdot (A : (ℕ → ℕ) → Set (X × X)) (𝓕 : Set (Set X)) (F : Set X) (t : List ℕ) : Set X :=
  {y | y ∈ F ∧ Pos 𝓕 (Hs A F y t)}

/-- The countable data replacing the countable elementary submodel of Dow and Guerrero Sánchez:
a countable set `D` of points and a countable subfamily `𝒜` of `𝓕`, closed under the operations
used in the proof. -/
structure ClosureData (x : OmegaOne → X) (A : (ℕ → ℕ) → Set (X × X)) (𝓕 : Set (Set X))
    (Ft : List ℕ → Set X) (F₀ : Set X) (D : Set X) (𝒜 : Set (Set X)) : Prop where
  /-- `D` is countable. -/
  countable_D : D.Countable
  /-- `𝒜` is countable. -/
  countable_𝒜 : 𝒜.Countable
  /-- `𝒜` is a subfamily of `𝓕`. -/
  subset_𝓕 : 𝒜 ⊆ 𝓕
  /-- The points of `D` lie in the closure of an initial segment. -/
  D_subset : D ⊆ initClosure x
  /-- `𝒜` is closed under binary intersections. -/
  inter_mem : ∀ S ∈ 𝒜, ∀ T ∈ 𝒜, S ∩ T ∈ 𝒜
  /-- Every member of `𝒜` meets `D`. -/
  nonempty : ∀ S ∈ 𝒜, (S ∩ D).Nonempty
  /-- Every point of `D` lies outside some member of `𝒜`. -/
  avoid : ∀ d ∈ D, ∃ S ∈ 𝒜, d ∉ S
  /-- The sets `Ft t` are in `𝒜`. -/
  Ft_mem : ∀ t, Ft t ∈ 𝒜
  /-- `F₀` is in `𝒜`. -/
  F₀_mem : F₀ ∈ 𝒜
  /-- A witness in `𝒜` that `Hs A (Ft t) y t` does not meet every member of `𝓕`. -/
  witness : ∀ y ∈ D, ∀ t, ¬ Pos 𝓕 (Hs A (Ft t) y t) → ∃ G ∈ 𝒜, G ∩ Hs A (Ft t) y t = ∅
  /-- `sig (Fdot A 𝓕 F t)` is in `𝒜` when it can be. -/
  sig_Fdot : ∀ F ∈ 𝒜, ∀ t, Pos 𝓕 (Fdot A 𝓕 F t) → sig (Fdot A 𝓕 F t) ∈ 𝒜
  /-- `sig (Hs A F y t)` is in `𝒜` when it can be. -/
  sig_Hs : ∀ y ∈ D, ∀ F ∈ 𝒜, ∀ t, Pos 𝓕 (Hs A F y t) → sig (Hs A F y t) ∈ 𝒜
  /-- Points of `D ∩ sig (Fdot A 𝓕 F t)` are in the closure of `D ∩ Fdot A 𝓕 F t`. -/
  closure_Fdot : ∀ F ∈ 𝒜, ∀ t, ∀ u ∈ D, u ∈ sig (Fdot A 𝓕 F t) →
    u ∈ closure (D ∩ Fdot A 𝓕 F t)
  /-- Points of `D ∩ sig (Hs A F y t)` are in the closure of `D ∩ Hs A F y t`. -/
  closure_Hs : ∀ y ∈ D, ∀ F ∈ 𝒜, ∀ t, ∀ u ∈ D, u ∈ sig (Hs A F y t) →
    u ∈ closure (D ∩ Hs A F y t)

theorem exists_closureData {x : OmegaOne → X}
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    (A : (ℕ → ℕ) → Set (X × X)) {𝓕 : Set (Set X)} (h𝓕 : Maximal (IsGood x) 𝓕)
    {Ft : List ℕ → Set X} (hFt : ∀ t, Ft t ∈ 𝓕) {F₀ : Set X} (hF₀ : F₀ ∈ 𝓕) :
    ∃ D 𝒜, ClosureData x A 𝓕 Ft F₀ D 𝒜 := by
  classical
  have : Nonempty X := ⟨x ⊥⟩
  obtain ⟨hmem, htail, hinter⟩ := h𝓕.1
  let ok : X ⊕ Set X → Prop := Sum.elim (· ∈ initClosure x) (· ∈ 𝓕)
  let pc : Set X → X → Set (X ⊕ Set X) := fun N u ↦
    if h : ∃ C ⊆ N, C.Countable ∧ u ∈ closure C then Sum.inl '' h.choose else ∅
  have hpc : ∀ N u, (pc N u).Countable := by
    intro N u
    simp only [pc]
    split_ifs with h
    · exact h.choose_spec.2.1.image _
    · exact countable_empty
  have hpc_ok : ∀ N u, N ⊆ initClosure x → ∀ e ∈ pc N u, ok e := by
    intro N u hN e he
    simp only [pc] at he
    split_ifs at he with h
    · obtain ⟨c, hc, rfl⟩ := he
      exact hN (h.choose_spec.1 hc)
    · exact absurd he (notMem_empty e)
  have hpc_spec : ∀ N u, u ∈ sig N → ∃ C ⊆ N, u ∈ closure C ∧ Sum.inl '' C ⊆ pc N u := by
    intro N u hu
    have hu' : ∃ C ⊆ N, C.Countable ∧ u ∈ closure C := hu
    refine ⟨_, hu'.choose_spec.1, hu'.choose_spec.2.2, ?_⟩
    simp only [pc, dite_eq_left hu', subset_rfl]
  let G1 : X ⊕ Set X → Set (X ⊕ Set X) := fun a ↦ match a with
    | .inl y => {.inr (tailSet x (Classical.epsilon fun α ↦ y ∉ tailSet x α))} ∪
        ⋃ t, {.inr (Classical.epsilon fun G ↦ G ∈ 𝓕 ∧ G ∩ Hs A (Ft t) y t = ∅)}
    | .inr S => {.inl (Classical.epsilon (· ∈ S))} ∪ ⋃ t, {.inr (sig (Fdot A 𝓕 S t))}
  let G2 : X ⊕ Set X → X ⊕ Set X → Set (X ⊕ Set X) := fun a b ↦ match a, b with
    | .inr S, .inr T => {.inr (S ∩ T)}
    | .inl y, .inr F => ⋃ t, {.inr (sig (Hs A F y t))}
    | .inr F, .inl u => ⋃ t, pc (Fdot A 𝓕 F t) u
    | .inl _, .inl _ => ∅
  let G3 : X ⊕ Set X → X ⊕ Set X → X ⊕ Set X → Set (X ⊕ Set X) := fun a b c ↦
    match a, b, c with
    | .inl y, .inr F, .inl u => ⋃ t, pc (Hs A F y t) u
    | _, _, _ => ∅
  let G : X ⊕ Set X → X ⊕ Set X → X ⊕ Set X → Set (X ⊕ Set X) := fun a b c ↦
    G1 a ∪ G2 a b ∪ G3 a b c
  have hG : ∀ a b c, (G a b c).Countable := by
    intro a b c
    rcases a with y | S <;> rcases b with u | T <;> rcases c with v | U <;>
      simp only [G, G1, G2, G3] <;>
      repeat' first | intro _ | apply Set.Countable.union | apply countable_iUnion |
        exact countable_singleton _ | exact countable_empty | exact hpc _ _
  let S₀ : Set (X ⊕ Set X) := insert (.inr F₀) (range fun t ↦ .inr (Ft t))
  have hS₀ : S₀.Countable := (countable_range _).insert _
  have hok₀ : ∀ e ∈ S₀, ok e := by
    rintro e (rfl | ⟨t, rfl⟩)
    · exact hF₀
    · exact hFt t
  obtain ⟨S, hSc, hS₀S, hSok, hcl⟩ := exists_countable_closed ok G hG hS₀ hok₀
  have h𝒜 : ∀ F, .inr F ∈ S → F ∈ 𝓕 := fun F hF ↦ hSok _ hF
  have hD : ∀ y, .inl y ∈ S → y ∈ initClosure x := fun y hy ↦ hSok _ hy
  have hsub : ∀ F, .inr F ∈ S → F ⊆ initClosure x := fun F hF ↦ (hmem F (h𝒜 F hF)).1.1
  -- points of a named subset `N` of a member are reached
  have hnamed : ∀ N u, N ⊆ initClosure x → u ∈ sig N → pc N u ⊆ S →
      u ∈ closure (Sum.inl ⁻¹' S ∩ N) := by
    intro N u hN hu hpcS
    obtain ⟨C, hCN, huC, hCpc⟩ := hpc_spec N u hu
    exact closure_mono (show C ⊆ Sum.inl ⁻¹' S ∩ N from
      fun c hc ↦ ⟨hpcS (hCpc (mem_image_of_mem _ hc)), hCN hc⟩) huC
  refine ⟨Sum.inl ⁻¹' S, Sum.inr ⁻¹' S, ⟨hSc.preimage Sum.inl_injective,
    hSc.preimage Sum.inr_injective, h𝒜, hD, ?_, ?_, ?_, fun t ↦ hS₀S (Or.inr ⟨t, rfl⟩),
    hS₀S (Or.inl rfl), ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro F hF T hT
    exact hcl _ hF _ hT _ hT _ (Or.inl (Or.inr rfl)) (hinter F (h𝒜 F hF) T (h𝒜 T hT))
  · intro F hF
    have hne := (hmem F (h𝒜 F hF)).2
    have hε : Classical.epsilon (· ∈ F) ∈ F := Classical.epsilon_spec hne
    exact ⟨_, hε, hcl _ hF _ hF _ hF _ (Or.inl (Or.inl (Or.inl rfl))) (hsub F hF hε)⟩
  · intro d hd
    obtain ⟨α, hα⟩ := exists_not_mem_tailSet hfree (hD d hd)
    have hε := Classical.epsilon_spec (p := fun α ↦ d ∉ tailSet x α) ⟨α, hα⟩
    exact ⟨_, hcl _ hd _ hd _ hd _ (Or.inl (Or.inl (Or.inl rfl))) (htail _), hε⟩
  · intro y hy t hpos
    obtain ⟨G', hG'⟩ := exists_inter_eq_empty_of_not_pos hpos
    have hε := Classical.epsilon_spec
      (p := fun G ↦ G ∈ 𝓕 ∧ G ∩ Hs A (Ft t) y t = ∅) ⟨G', hG'⟩
    exact ⟨_, hcl _ hy _ hy _ hy _ (Or.inl (Or.inl (Or.inr (mem_iUnion.2 ⟨t, rfl⟩)))) hε.1, hε.2⟩
  · intro F hF t hpos
    exact hcl _ hF _ hF _ hF _ (Or.inl (Or.inl (Or.inr (mem_iUnion.2 ⟨t, rfl⟩))))
      (sig_mem_of_maximal h𝓕 (fun z hz ↦ hsub F hF hz.1) hpos)
  · intro y hy F hF t hpos
    exact hcl _ hy _ hF _ hF _ (Or.inl (Or.inr (mem_iUnion.2 ⟨t, rfl⟩)))
      (sig_mem_of_maximal h𝓕 (fun z hz ↦ hsub F hF hz.1) hpos)
  · intro F hF t u hu hsig
    have hN : Fdot A 𝓕 F t ⊆ initClosure x := fun z hz ↦ hsub F hF hz.1
    exact hnamed _ u hN hsig fun e he ↦ hcl _ hF _ hu _ hu _
      (Or.inl (Or.inr (mem_iUnion.2 ⟨t, he⟩))) (hpc_ok _ u hN e he)
  · intro y hy F hF t u hu hsig
    have hN : Hs A F y t ⊆ initClosure x := fun z hz ↦ hsub F hF hz.1
    exact hnamed _ u hN hsig fun e he ↦ hcl _ hy _ hF _ hu _
      (Or.inr (mem_iUnion.2 ⟨t, he⟩)) (hpc_ok _ u hN e he)

end Closure

/-! ## The closed set `Z` and the key claim -/

section Key

variable {X : Type*} [TopologicalSpace X] {x : OmegaOne → X} {A : (ℕ → ℕ) → Set (X × X)}
  {𝓕 : Set (Set X)} {Ft : List ℕ → Set X} {F₀ : Set X} {D : Set X} {𝒜 : Set (Set X)}

/-- The intersection of the closures of the sets `S ∩ D`, `S ∈ 𝒜`. -/
def Zset (D : Set X) (𝒜 : Set (Set X)) : Set X := ⋂ S ∈ 𝒜, closure (S ∩ D)

theorem isClosed_Zset : IsClosed (Zset D 𝒜) :=
  isClosed_biInter fun _ _ ↦ isClosed_closure

theorem Zset_subset_closure {S : Set X} (hS : S ∈ 𝒜) : Zset D 𝒜 ⊆ closure (S ∩ D) :=
  biInter_subset_of_mem hS

theorem Zset_subset (h𝓕 : IsGood x 𝓕) (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜) {S : Set X}
    (hS : S ∈ 𝒜) : Zset D 𝒜 ⊆ S :=
  (Zset_subset_closure hS).trans ((h𝓕.1 S (hd.subset_𝓕 hS)).1.2 _ inter_subset_left
    (hd.countable_D.mono inter_subset_right))

theorem not_mem_Zset (h𝓕 : IsGood x 𝓕) (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜) {d : X}
    (hdD : d ∈ D) : d ∉ Zset D 𝒜 := fun hz ↦ by
  obtain ⟨S, hS, hdS⟩ := hd.avoid d hdD
  exact hdS (Zset_subset h𝓕 hd hS hz)

theorem Zset_nonempty [CompactSpace X] (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜) :
    (Zset D 𝒜).Nonempty := by
  have : Nonempty 𝒜 := ⟨⟨F₀, hd.F₀_mem⟩⟩
  have h := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun S : 𝒜 ↦ closure ((S : Set X) ∩ D))
    (fun S T ↦ ⟨⟨_, hd.inter_mem S S.property T T.property⟩,
      closure_mono (inter_subset_inter_left D inter_subset_left),
      closure_mono (inter_subset_inter_left D inter_subset_right)⟩)
    (fun S ↦ (hd.nonempty S S.property).mono subset_closure)
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  refine h.mono fun z hz ↦ mem_iInter₂.2 fun S hS ↦ ?_
  exact mem_iInter.1 hz ⟨S, hS⟩

/-- An open set meeting `Zset D 𝒜` meets `D ∩ N` whenever `sig N ∈ 𝒜` and every point of
`D ∩ sig N` is in the closure of `D ∩ N`. -/
theorem exists_mem_of_sig_mem {W : Set X} (hW : IsOpen W) (hWZ : (W ∩ Zset D 𝒜).Nonempty)
    {N : Set X} (hN : sig N ∈ 𝒜) (hcl : ∀ u ∈ D, u ∈ sig N → u ∈ closure (D ∩ N)) :
    ∃ w ∈ W, w ∈ D ∩ N := by
  obtain ⟨w, hwW, hwZ⟩ := hWZ
  obtain ⟨u, huW, husig, huD⟩ := mem_closure_iff.1 (Zset_subset_closure hN hwZ) W hW hwW
  obtain ⟨v, hvW, hv⟩ := mem_closure_iff.1 (hcl u huD husig) W hW huW
  exact ⟨v, hvW, hv⟩

/-- **The key claim.** Let `y ∈ D ∩ F₀` and `z ∈ Zset D 𝒜` with `(y, z) ∈ A h₀`. For every finite
sequence `t` dominating `h₀`, every `F ∈ 𝒜` and every open `W` meeting `Zset D 𝒜`, there are
`y₁, y₂ ∈ W ∩ F ∩ D` with `(y₁, y₂) ∈ bigK A t`. -/
theorem exists_pair (h𝓕 : IsGood x 𝓕) (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
    (hFt : ∀ t, (∃ F ∈ 𝓕, ¬ Pos 𝓕 (Fdot A 𝓕 F t)) → Fdot A 𝓕 (Ft t) t = ∅)
    (hF₀ : ∀ t, F₀ ⊆ Ft t) {y z : X} (hyD : y ∈ D) (hyF₀ : y ∈ F₀) (hz : z ∈ Zset D 𝒜)
    {h₀ : ℕ → ℕ} (hyz : (y, z) ∈ A h₀) {t : List ℕ} (ht : ∀ i (h : i < t.length), h₀ i ≤ t[i])
    {F : Set X} (hF : F ∈ 𝒜) {W : Set X} (hW : IsOpen W) (hWZ : (W ∩ Zset D 𝒜).Nonempty) :
    ∃ y₁ y₂, (y₁ ∈ W ∧ y₁ ∈ F ∧ y₁ ∈ D) ∧ (y₂ ∈ W ∧ y₂ ∈ F ∧ y₂ ∈ D) ∧
      (y₁, y₂) ∈ bigK A t := by
  have hgood : ∀ F ∈ 𝓕, Pos 𝓕 (Fdot A 𝓕 F t) := by
    by_contra hbad
    push Not at hbad
    have hempty := hFt t hbad
    have hyFt : y ∈ Ft t := hF₀ t hyF₀
    have hpos : Pos 𝓕 (Hs A (Ft t) y t) := by
      by_contra hn
      obtain ⟨G, hG, hGe⟩ := hd.witness y hyD t hn
      have hzH : z ∈ Hs A (Ft t) y t :=
        ⟨Zset_subset h𝓕 hd (hd.Ft_mem t) hz,
          subset_bigK (extends_splice t h₀) (hmono h₀ (splice t h₀) (le_splice ht) hyz)⟩
      have : z ∈ G ∩ Hs A (Ft t) y t := ⟨Zset_subset h𝓕 hd hG hz, hzH⟩
      rw [hGe] at this
      exact this
    have : y ∈ Fdot A 𝓕 (Ft t) t := ⟨hyFt, hpos⟩
    rw [hempty] at this
    exact this
  have hF𝓕 := hd.subset_𝓕 hF
  obtain ⟨y₁, hy₁W, hy₁D, hy₁F, hy₁pos⟩ := exists_mem_of_sig_mem hW hWZ
    (hd.sig_Fdot F hF t (hgood F hF𝓕)) (hd.closure_Fdot F hF t)
  obtain ⟨y₂, hy₂W, hy₂D, hy₂F, hy₂K⟩ := exists_mem_of_sig_mem hW hWZ
    (hd.sig_Hs y₁ hy₁D F hF t hy₁pos) (hd.closure_Hs y₁ hy₁D F hF t)
  exact ⟨y₁, y₂, ⟨hy₁W, hy₁F, hy₁D⟩, ⟨hy₂W, hy₂F, hy₂D⟩, hy₂K⟩

/-- A cluster point of a sequence that is eventually in a closed set lies in that set. -/
theorem mem_of_mapClusterPt {Y : Type*} [TopologicalSpace Y] {u : ℕ → Y} {q : Y}
    (hq : MapClusterPt q atTop u) {C : Set Y} (hC : IsClosed C) (hev : ∀ᶠ m in atTop, u m ∈ C) :
    q ∈ C := by
  by_contra hqC
  obtain ⟨m, hm, hm'⟩ :=
    ((mapClusterPt_iff_frequently.1 hq Cᶜ (hC.isOpen_compl.mem_nhds hqC)).and_eventually hev).exists
  exact hm hm'

/-- **The final contradiction.** If `Zset D 𝒜` has a point with a countable local `π`-base,
then a recursion along the key claim produces pairs in a single `A h` accumulating at a point of
the diagonal. -/
theorem false_of_closureData [CompactSpace X] [T2Space X] (h𝓕 : IsGood x 𝓕)
    (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜)
    (hA : ∀ f, IsCompact (A f) ∧ ∀ p ∈ A f, p.1 ≠ p.2)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
    (hcov : ⋃ f, A f = {p : X × X | p.1 ≠ p.2})
    (hFt : ∀ t, (∃ F ∈ 𝓕, ¬ Pos 𝓕 (Fdot A 𝓕 F t)) → Fdot A 𝓕 (Ft t) t = ∅)
    (hF₀ : ∀ t, F₀ ⊆ Ft t)
    (hπ : ∃ z : Zset D 𝒜, ∃ 𝒱 : Set (Set (Zset D 𝒜)),
      Sapirovskii.IsLocalPiBase z 𝒱 ∧ 𝒱.Countable) : False := by
  obtain ⟨p, 𝒱, ⟨h𝒱open, h𝒱base⟩, h𝒱c⟩ := hπ
  -- the points `y` and `z` and the function `h₀`
  obtain ⟨y, hyF₀, hyD⟩ := hd.nonempty F₀ hd.F₀_mem
  obtain ⟨z, hz⟩ := Zset_nonempty hd
  have hyz : (y, z) ∈ ⋃ f, A f := by
    rw [hcov]
    exact fun h ↦ not_mem_Zset h𝓕 hd hyD (by rw [show y = z from h]; exact hz)
  obtain ⟨h₀, hh₀⟩ := mem_iUnion.1 hyz
  -- an open set `W V` for each member `V` of the `π`-base
  have hV : ∀ V ∈ 𝒱, ∃ W : Set X, IsOpen W ∧ (W ∩ Zset D 𝒜).Nonempty ∧
      ∀ w ∈ closure W, ∀ hw : w ∈ Zset D 𝒜, (⟨w, hw⟩ : Zset D 𝒜) ∈ V := by
    intro V hV
    obtain ⟨hVo, q, hq⟩ := h𝒱open V hV
    obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hVo
    obtain ⟨c, hc, hcc, hcU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hq)
    exact ⟨interior c, isOpen_interior, ⟨q, mem_interior_iff_mem_nhds.2 hc, q.property⟩,
      fun w hw _ ↦ hcU (closure_minimal interior_subset hcc hw)⟩
  choose! Wf hWo hWZ hWcl using hV
  obtain ⟨V₀, hV₀, -⟩ := h𝒱base univ isOpen_univ (mem_univ p)
  obtain ⟨e, he⟩ := h𝒱c.exists_eq_range ⟨V₀, hV₀⟩
  obtain ⟨a, ha⟩ := hd.countable_𝒜.exists_eq_range ⟨F₀, hd.F₀_mem⟩
  have ha𝒜 : ∀ j, a j ∈ 𝒜 := fun j ↦ ha ▸ mem_range_self j
  let Fn : ℕ → Set X := fun n ↦ Nat.rec (motive := fun _ ↦ Set X) (a 0)
    (fun n F ↦ F ∩ a (n + 1)) n
  have hFn𝒜 : ∀ n, Fn n ∈ 𝒜 := by
    intro n
    induction n with
    | zero => exact ha𝒜 0
    | succ n ih => exact hd.inter_mem _ ih _ (ha𝒜 (n + 1))
  have hFnanti : Antitone Fn := antitone_nat_of_succ_le fun n ↦ inter_subset_left
  have hFna : ∀ j, Fn j ⊆ a j := by
    intro j
    cases j with
    | zero => exact le_rfl
    | succ j => exact inter_subset_right
  let k : ℕ → Set (Zset D 𝒜) := fun n ↦ e (Nat.unpair n).1
  have hk : ∀ n, k n ∈ 𝒱 := fun n ↦ he ▸ mem_range_self _
  -- the recursion
  obtain ⟨s, -, hs⟩ := exists_seq_of_step (α := (ℕ → ℕ) × (X × X))
    (fun _ q ↦ ∀ i, h₀ i ≤ q.1 i)
    (fun n q q' ↦ (∀ i < n, q'.1 i = q.1 i) ∧ (∀ i, q.1 i ≤ q'.1 i) ∧ q'.2 ∈ A q'.1 ∧
      (q'.2.1 ∈ Wf (k n) ∧ q'.2.1 ∈ Fn n ∧ q'.2.1 ∈ D) ∧
      (q'.2.2 ∈ Wf (k n) ∧ q'.2.2 ∈ Fn n ∧ q'.2.2 ∈ D))
    (h₀, (y, y)) (fun _ ↦ le_rfl) (by
      intro n q hq
      obtain ⟨y₁, y₂, h₁, h₂, hK⟩ := exists_pair h𝓕 hd hmono hFt hF₀ hyD hyF₀ hz hh₀
        (t := pre q.1 n) (by simpa [pre] using fun i _ ↦ hq i) (hFn𝒜 n) (hWo _ (hk n))
        (hWZ _ (hk n))
      obtain ⟨f, hf, hpf⟩ := mem_iUnion₂.1 hK
      rw [extends_pre_iff] at hf
      refine ⟨(fun i ↦ max (f i) (q.1 i), (y₁, y₂)), fun i ↦ (hq i).trans (le_max_right _ _),
        fun i hi ↦ by simp only [hf i hi, max_self], fun i ↦ le_max_right _ _,
        hmono _ _ (fun i ↦ le_max_left _ _) hpf, ⟨h₁.1, h₁.2.1, h₁.2.2⟩,
        ⟨h₂.1, h₂.2.1, h₂.2.2⟩⟩)
  let g : ℕ → ℕ → ℕ := fun n ↦ (s n).1
  obtain ⟨hω, hhω⟩ := exists_limit_of_stable g fun n ↦ (hs n).2.1
  have hgmono : ∀ m m', m ≤ m' → ∀ i, g m i ≤ g m' i := by
    intro m m' hmm' i
    induction m', hmm' using Nat.le_induction with
    | base => exact le_rfl
    | succ m' _ ih => exact ih.trans ((hs m').2.2.1 i)
  have hgω : ∀ n i, g n i ≤ hω i := by
    intro n i
    rcases le_total n (i + 1) with h | h
    · rw [← hhω (i + 1) i (Nat.lt_succ_self i)]
      exact hgmono _ _ h i
    · exact (hhω n i (by omega)).le
  let pr : ℕ → X × X := fun n ↦ (s (n + 1)).2
  have hpr : ∀ n, pr n ∈ A hω := fun n ↦ hmono _ _ (hgω (n + 1)) (hs n).2.2.2.1
  -- the diagonal point `(p, p)` is in the closure of the pairs
  have hcl : ((p : X), (p : X)) ∈ A hω := by
    by_contra hnot
    obtain ⟨O₁, O₂, hO₁, hO₂, hp₁, hp₂, hO⟩ :=
      isOpen_prod_iff.1 (hA hω).1.isClosed.isOpen_compl _ _ hnot
    obtain ⟨V, hV𝒱, hVO⟩ := h𝒱base ((↑) ⁻¹' (O₁ ∩ O₂))
      ((hO₁.inter hO₂).preimage continuous_subtypeVal) ⟨hp₁, hp₂⟩
    obtain ⟨i, rfl⟩ : V ∈ range e := he ▸ hV𝒱
    let u : ℕ → X × X := fun m ↦ pr (Nat.pair i m)
    obtain ⟨q, hq⟩ := exists_clusterPt_of_compactSpace (map u atTop)
    have hku : ∀ m, k (Nat.pair i m) = e i := fun m ↦ by simp only [Nat.unpair_pair, k]
    have hmemZ : ∀ r ∈ closure (Wf (e i)) ∩ Zset D 𝒜, r ∈ O₁ ∩ O₂ := fun r ⟨hr, hrZ⟩ ↦
      hVO (hWcl _ hV𝒱 r hr hrZ)
    have hcoord : ∀ C : Set X, IsClosed C → (∀ m, (u m).1 ∈ C ∧ (u m).2 ∈ C) →
        q.1 ∈ C ∧ q.2 ∈ C := fun C hC hu ↦
      mem_of_mapClusterPt hq (hC.prod hC) (Eventually.of_forall fun m ↦ hu m)
    have hW : q.1 ∈ closure (Wf (e i)) ∧ q.2 ∈ closure (Wf (e i)) := by
      refine hcoord _ isClosed_closure fun m ↦ ?_
      have h := (hs (Nat.pair i m)).2.2.2.2
      rw [hku] at h
      exact ⟨subset_closure h.1.1, subset_closure h.2.1⟩
    have hZ : q.1 ∈ Zset D 𝒜 ∧ q.2 ∈ Zset D 𝒜 := by
      have hj : ∀ j, q.1 ∈ closure (a j ∩ D) ∧ q.2 ∈ closure (a j ∩ D) := by
        intro j
        refine mem_of_mapClusterPt hq (isClosed_closure.prod isClosed_closure)
          ((eventually_ge_atTop j).mono fun m hm ↦ ?_)
        have h := (hs (Nat.pair i m)).2.2.2.2
        have hle : Fn (Nat.pair i m) ⊆ a j :=
          (hFnanti (hm.trans (Nat.right_le_pair i m))).trans (hFna j)
        exact ⟨subset_closure ⟨hle h.1.2.1, h.1.2.2⟩, subset_closure ⟨hle h.2.2.1, h.2.2.2⟩⟩
      have hall : ∀ r : X, (∀ j, r ∈ closure (a j ∩ D)) → r ∈ Zset D 𝒜 := by
        intro r hr
        refine mem_iInter₂.2 fun S hS ↦ ?_
        obtain ⟨j, rfl⟩ : S ∈ range a := ha ▸ hS
        exact hr j
      exact ⟨hall _ fun j ↦ (hj j).1, hall _ fun j ↦ (hj j).2⟩
    have hq₁ := hmemZ q.1 ⟨hW.1, hZ.1⟩
    have hq₂ := hmemZ q.2 ⟨hW.2, hZ.2⟩
    obtain ⟨m, hm⟩ := (mapClusterPt_iff_frequently.1 hq _
      (prod_mem_nhds ((hO₁.inter hO₂).mem_nhds hq₁) ((hO₁.inter hO₂).mem_nhds hq₂))).exists
    exact hO ⟨hm.1.1, hm.2.2⟩ (hpr _)
  exact (hA hω).2 _ hcl rfl

end Key

end DGS

/-! ## The main results -/

open DGS in
/-- **Main lemma** (Dow and Guerrero Sánchez). In a compact Hausdorff space with a `ℙ`-diagonal
and a free sequence of length `ω₁`, some nonempty closed set has no point with a countable local
`π`-base. No convergence of the free sequence is needed. -/
theorem false_of_hasPDiagonal_of_freeSequence {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hP : HasPDiagonal X) (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    (hπ : ∀ F : Set X, IsClosed F → F.Nonempty →
      ∃ z : F, ∃ 𝒱 : Set (Set F), Sapirovskii.IsLocalPiBase z 𝒱 ∧ 𝒱.Countable) : False := by
  classical
  obtain ⟨A, hA, hmono, hcov⟩ := hP
  obtain ⟨𝓕, h𝓕⟩ := exists_maximal_isGood (x := x)
  obtain ⟨-, htail, hinter⟩ := h𝓕.1
  have hFt : ∀ t, ∃ F ∈ 𝓕, (∃ F ∈ 𝓕, ¬ Pos 𝓕 (Fdot A 𝓕 F t)) → Fdot A 𝓕 F t = ∅ := by
    intro t
    by_cases hbad : ∃ F ∈ 𝓕, ¬ Pos 𝓕 (Fdot A 𝓕 F t)
    · obtain ⟨F, hF, hn⟩ := hbad
      obtain ⟨G, hG, hGe⟩ := exists_inter_eq_empty_of_not_pos hn
      refine ⟨F ∩ G, hinter F hF G hG, fun _ ↦ eq_empty_of_subset_empty fun y hy ↦ ?_⟩
      rw [← hGe]
      exact ⟨hy.1.2, hy.1.1, hy.2.mono fun z hz ↦ ⟨hz.1.1, hz.2⟩⟩
    · exact ⟨tailSet x ⊥, htail ⊥, fun h ↦ absurd h hbad⟩
  choose Ft hFt𝓕 hFtbad using hFt
  let F₀ := ⋂ n, Ft (Denumerable.ofNat (List ℕ) n)
  have hF₀ : F₀ ∈ 𝓕 := iInter_mem_of_maximal h𝓕 fun n ↦ hFt𝓕 _
  have hF₀t : ∀ t, F₀ ⊆ Ft t := fun t ↦ by
    simpa using iInter_subset (fun n ↦ Ft (Denumerable.ofNat (List ℕ) n)) (Encodable.encode t)
  obtain ⟨D, 𝒜, hd⟩ := exists_closureData hfree A h𝓕 hFt𝓕 hF₀
  exact false_of_closureData h𝓕.1 hd hA hmono hcov hFtbad hF₀t
    (hπ _ isClosed_Zset (Zset_nonempty hd))

/-- **Dow and Guerrero Sánchez, Theorem 2.4**, free-sequence form: a compact Hausdorff space with
a `ℙ`-diagonal and a free sequence of length `ω₁` has a closed subset mapping continuously onto
the Cantor cube `2^{ω₁}`. -/
theorem exists_isClosed_surjective_cantorCube_of_hasPDiagonal_of_freeSequence {X : Type}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] (hP : HasPDiagonal X) (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α))) :
    ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Function.Surjective φ := by
  by_contra hno
  exact false_of_hasPDiagonal_of_freeSequence hP x hfree fun F hF hne ↦
    Sapirovskii.exists_countable_isLocalPiBase_of_not_surjective_cube_omegaOne
      (Sapirovskii.not_surjective_cube_of_not_isClosed_surjective_cantorCube hno) hF hne

/-- **The reduction of Dow and Guerrero Sánchez**: every non-metrizable compact Hausdorff space
with a `ℙ`-diagonal has a closed subset mapping continuously onto `2^{ω₁}`. -/
theorem reductionToCantorCube : ReductionToCantorCube := by
  intro K _ hK hT hP hM
  by_cases hct : CountablyTightSpace K
  · exact absurd (metrizableSpace_of_hasPDiagonal_of_countablyTight hP) hM
  · obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hct
    exact exists_isClosed_surjective_cantorCube_of_hasPDiagonal_of_freeSequence hP x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_021

-- Source: TbeOp1090/TodBasic.lean
section _Consolidated_022

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`: basic definitions

Definitions shared by the files proving `TodorcevicLemma`: the statement, for `𝔟 = ℵ₁`, that
Dow and Hart use in their proof and attribute to Todorčević (*Partition Problems in Topology*,
Theorem 1.3; that book was not consulted). The proof is by the oscillation method as presented
by Fontanella and Veličković (arXiv:1110.0614, §4), with the step from nodes to oscillations
proved by a different argument (the jump lemma below) from the one given there.

* `IsTodChain F`: `F` is a `≤*`-increasing sequence of strictly increasing functions, indexed by
  `ω₁`, every uncountable subfamily of which is unbounded modulo finite sets;
* `Follows G σ ξ`: the `n`-tuple of functions `G ξ` extends the tuple of finite sequences `σ`;
* `Jumpable G Ξ σ`: within `Ξ`, uncountably many tuples extending `σ` take arbitrarily large values,
  simultaneously in every coordinate, at the first places not fixed by `σ`;
* `JumpProp`: every node with uncountably many followers has a jumpable extension, for tuples drawn
  from a chain with the first coordinate eventually smallest.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-- An `ω₁`-sequence of strictly increasing functions, increasing modulo finite sets, pairwise
distinct, such that every uncountable subfamily is unbounded modulo finite sets. -/
structure IsTodChain (F : OmegaOne → ℕ → ℕ) : Prop where
  strictMono : ∀ α, StrictMono (F α)
  le : ∀ α β, α < β → F α ≤ᶠ[atTop] F β
  injective : Function.Injective F
  unbounded : ∀ U : Set OmegaOne, ¬ U.Countable → ∀ g : ℕ → ℕ, ∃ α ∈ U, ¬ F α ≤ᶠ[atTop] g

/-- The `n`-tuple `G ξ` follows the tuple of finite sequences `σ`. -/
def Follows {n : ℕ} (G : OmegaOne → Fin n → ℕ → ℕ) (σ : Fin n → List ℕ) (ξ : OmegaOne) : Prop :=
  ∀ j, Extends (G ξ j) (σ j)

/-- Within `Ξ`, for every bound `L` uncountably many tuples follow `σ` and exceed `L` in every
coordinate at the first place not fixed by `σ`. -/
def Jumpable {n : ℕ} (G : OmegaOne → Fin n → ℕ → ℕ) (Ξ : Set OmegaOne) (σ : Fin n → List ℕ) :
    Prop :=
  ∀ L : ℕ, ¬ {ξ ∈ Ξ | Follows G σ ξ ∧ ∀ j, L < G ξ j (σ j).length}.Countable

/-- **The jump lemma.** For an uncountable family of `n`-tuples (`n ≥ 1`) whose first coordinates
form a family that is unbounded on every uncountable subfamily, and whose first coordinate is
eventually the smallest, every node with uncountably many followers has a jumpable extension. -/
def JumpProp : Prop :=
  ∀ (n : ℕ) [NeZero n] (G : OmegaOne → Fin n → ℕ → ℕ) (Ξ : Set OmegaOne),
    (∀ ξ ∈ Ξ, ∀ j, G ξ 0 ≤ᶠ[atTop] G ξ j) →
    (∀ U ⊆ Ξ, ¬ U.Countable → ∀ g : ℕ → ℕ, ∃ ξ ∈ U, ¬ G ξ 0 ≤ᶠ[atTop] g) →
    ∀ σ : Fin n → List ℕ, ¬ {ξ ∈ Ξ | Follows G σ ξ}.Countable →
      ∃ σ' : Fin n → List ℕ, (∀ j, σ j <+: σ' j) ∧ Jumpable G Ξ σ'

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_022

-- Source: TbeOp1173.lean
section _Consolidated_023

/-!
# TBE-OP-1173: a solvable totally minimal group need not be precompact

We disprove `RecentProgress3Part1.SolvableTotallyMinimalGroupIsPrecompact`,
the solvable case of Question 3.10(b) of Dikranjan and Megrelishvili (*Recent Progress in
General Topology III*, Chapter 6): is every
solvable totally minimal topological group precompact?

The answer is no. W. Xi and M. Shlossberg (*C-minimal topological groups*, Forum Math. 33
(2021); arXiv:2010.03208, Remark 3.12 and Example 3.13; read directly) answer the question with
the group `Iso⁺(ℂ) ≅ ℂ ⋊ 𝕋` of orientation-preserving isometries of the plane, with the circle
acting on `ℂ` by multiplication: a metabelian totally minimal Lie group that is not compact. They
cite M. Mayer (1997, Examples 2.6(i)) and T. Banakh (*Categorically closed topological groups*,
2017, Theorem 13) for its total minimality; neither paper was read. The proof of total minimality
here (`TbeOp1173.PlaneMotion.isOpenMap_of_continuous_surjective`) is the agents' own elementary
argument and may differ from those references. The group is not precompact because it is locally
compact and not compact; this is checked directly, from the unbounded translation parts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173

open TopologyByExample.OpenProblems

/-- **TBE-OP-1173** fails: the plane motion group `ℂ ⋊ 𝕋` is a solvable totally minimal
topological group that is not precompact. -/
theorem disproved : ¬ RecentProgress3Part1.SolvableTotallyMinimalGroupIsPrecompact := fun h ↦
  PlaneMotion.not_isPrecompactGroup
    (h PlaneMotion PlaneMotion.isTotallyMinimalGroup PlaneMotion.isSolvableGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp1173

end
end _Consolidated_023

-- Source: TbeOp1173/SequentiallyComplete.lean
section _Consolidated_024

/-!
# The plane motion group is sequentially complete and not compact

We add two properties of the plane motion group `PlaneMotion = ℂ ⋊ 𝕋` to those already
recorded for it:

* it is sequentially complete in the sense of
  `RecentProgress3Part1.IsSequentiallyCompleteGroup` (`isSequentiallyCompleteGroup`): every
  two-sided Cauchy sequence converges. Already the left Cauchy condition suffices: the left
  quotient `(s m)⁻¹ * s n` has translation part `(s m).r⁻¹ * ((s n).z - (s m).z)` and rotation
  part `(s m).r⁻¹ * (s n).r`, so both coordinate sequences are Cauchy, and `ℂ` and the circle
  are complete;
* it is not compact (`not_compactSpace`): the translation part is continuous and unbounded.

Both facts are standard (the group is a Lie group, hence complete, and it is not compact); the
short proofs here are ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set TopologyByExample.OpenProblems

/-- The translation part of a left quotient `g⁻¹ * h`. -/
lemma inv_mul_z (g h : PlaneMotion) : (g⁻¹ * h).z = ((g.r : ℂ))⁻¹ * (h.z - g.z) := by
  simp only [mul_z, inv_z, inv_r, Circle.coe_inv]
  ring

/-- The rotation part of a left quotient `g⁻¹ * h`. -/
lemma inv_mul_r (g h : PlaneMotion) : (g⁻¹ * h).r = g.r⁻¹ * h.r := rfl

/-- The plane motion group `ℂ ⋊ 𝕋` is sequentially complete: every two-sided Cauchy sequence
converges. -/
theorem isSequentiallyCompleteGroup :
    RecentProgress3Part1.IsSequentiallyCompleteGroup PlaneMotion := by
  refine ⟨inferInstance, inferInstance, fun s hs ↦ ?_⟩
  have hz : CauchySeq fun n ↦ (s n).z := by
    refine Metric.cauchySeq_iff.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := hs {g | ‖g.z‖ < ε} (isOpen_lt (by fun_prop) continuous_const)
      (by simpa only [mem_ofPred_eq, one_z, norm_zero, gt_iff_lt] using hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have h := (hN n hn m hm).1
    simp only [mem_ofPred_eq, inv_mul_z, norm_mul, norm_inv, Circle.norm_coe, inv_one,
      one_mul] at h
    rwa [dist_eq_norm]
  have hr : CauchySeq fun n ↦ (s n).r := by
    refine Metric.cauchySeq_iff.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := hs {g | ‖(g.r : ℂ) - 1‖ < ε}
      (isOpen_lt (by fun_prop) continuous_const) (by simpa using hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have h := (hN n hn m hm).1
    simp only [mem_ofPred_eq, inv_mul_r, Circle.coe_mul, Circle.coe_inv] at h
    have hne := coe_r_ne_zero (s n)
    have : ((s n).r : ℂ)⁻¹ * (s m).r - 1 = ((s n).r : ℂ)⁻¹ * ((s m).r - (s n).r) := by
      field_simp
    rw [this, norm_mul, norm_inv, Circle.norm_coe, inv_one, one_mul] at h
    change dist ((s m).r : ℂ) ((s n).r : ℂ) < ε
    rwa [dist_eq_norm]
  obtain ⟨z₀, hz₀⟩ := cauchySeq_tendsto_of_complete hz
  obtain ⟨r₀, hr₀⟩ := cauchySeq_tendsto_of_complete hr
  exact ⟨⟨z₀, r₀⟩, (homeomorphProd.symm.continuous.tendsto (z₀, r₀)).comp (hz₀.prodMk_nhds hr₀)⟩

/-- The plane motion group `ℂ ⋊ 𝕋` is not compact. -/
theorem not_compactSpace : ¬ CompactSpace PlaneMotion := by
  intro h
  obtain ⟨C, hC⟩ := isBounded_iff_forall_norm_le.1
    (isCompact_range continuous_z).isBounded
  have := hC _ (mem_range_self (trans ((|C| + 1 : ℝ) : ℂ)))
  rw [trans_z, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)] at this
  linarith [le_abs_self C]

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

end
end _Consolidated_024

-- Source: TbeOp1579.lean
section _Consolidated_025

/-!
# TBE-OP-1579: a metabelian totally minimal group need not be precompact

We disprove `RecentProgress3Part1.MetabelianTotallyMinimalGroupIsPrecompact`,
the metabelian case of Question 3.10(b) of Dikranjan and Megrelishvili (*Recent Progress in
General Topology III*, Chapter 6): is every
metabelian totally minimal topological group precompact?

The answer is no. W. Xi and M. Shlossberg (*C-minimal topological groups*, Forum Math. 33
(2021); arXiv:2010.03208, Remark 3.12 and Example 3.13; read directly) answer the question with
the group `Iso⁺(ℂ) ≅ ℂ ⋊ 𝕋` of orientation-preserving isometries of the plane, with the circle
acting on `ℂ` by multiplication: a metabelian totally minimal Lie group that is not compact. They
cite M. Mayer (1997, Examples 2.6(i)) and T. Banakh (*Categorically closed topological groups*,
2017, Theorem 13) for its total minimality; neither paper was read. The proof of total minimality
here (`TbeOp1173.PlaneMotion.isOpenMap_of_continuous_surjective`) is the agents' own elementary
argument and may differ from those references. The group is not precompact because it is locally
compact and not compact; this is checked directly, from the unbounded translation parts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1579

open TopologyByExample.OpenProblems

/-- **TBE-OP-1579** fails: the plane motion group `ℂ ⋊ 𝕋` is a metabelian totally minimal
topological group that is not precompact. -/
theorem disproved : ¬ RecentProgress3Part1.MetabelianTotallyMinimalGroupIsPrecompact := fun h ↦
  TbeOp1173.PlaneMotion.not_isPrecompactGroup
    (h TbeOp1173.PlaneMotion TbeOp1173.PlaneMotion.isTotallyMinimalGroup
      TbeOp1173.PlaneMotion.isMetabelianGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp1579

end
end _Consolidated_025

-- Source: WeakDimension/Levels.lean
section _Consolidated_026

/-!
# Using real levels to thin a compactum

For one continuous real function, choose disjoint open intervals in `(0, 1)`.
Each interval is assigned to a local solution of the selection problem. It
suffices to arrange countably many local solutions, because the compact subspaces
covered by such a solution already fit inside a finite union of basic open sets.

Repeating this construction for a separating sequence of functions leaves a closed
remainder whose compact C-subspaces are totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
  {ι : ℕ → Type} {U : ∀ n, ι n → Set X}

private theorem intervals (A : Type) [Countable A] :
    ∃ O : A → Set ℝ, (∀ a, IsOpen (O a)) ∧
      (Pairwise fun a b ↦ Disjoint (O a) (O b)) ∧ ∀ a, ∃ c ∈ Icc (0 : ℝ) 1, c ∈ O a := by
  obtain ⟨e⟩ := nonempty_encodable A
  let t (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have ht : StrictAnti t := by
    intro i j h
    exact one_div_lt_one_div_of_lt (by positivity)
      (add_lt_add_left (Nat.cast_lt.mpr h) _)
  let I (n : ℕ) := Ioo (t (n+1)) (t n)
  have hdis {n m : ℕ} (h : n < m) : Disjoint (I n) (I m) :=
    disjoint_left.mpr fun _ hn hm ↦ (not_lt_of_ge (ht.antitone h)) (hn.1.trans hm.2)
  refine ⟨fun a ↦ I (Encodable.encode a), fun _ ↦ isOpen_Ioo, ?_, fun a ↦ ?_⟩
  · intro a b hab
    rcases lt_or_gt_of_ne (Encodable.encode_injective.ne hab) with h | h
    · exact hdis h
    · exact (hdis h).symm
  · let n := Encodable.encode a
    obtain ⟨c, h₁, h₂⟩ := exists_between (ht (Nat.lt_succ_self n))
    have hpos : 0 < t (n+1) := by unfold t; positivity
    have hb : t n ≤ 1 := (ht.antitone (Nat.zero_le n)).trans_eq (by simp [t])
    exact ⟨c, ⟨(hpos.trans h₁).le, h₂.le.trans hb⟩, h₁, h₂⟩

omit [CompactSpace X] [MetrizableSpace X] in
private theorem compact_network [SecondCountableTopology X] :
    ∃ B : Set (Set X), B.Countable ∧ ∀ K O : Set X, IsCompact K → IsOpen O → K ⊆ O →
      ∃ W ∈ B, K ⊆ W ∧ W ⊆ O := by
  obtain ⟨b, hb, _, hbase⟩ := exists_countable_basis X
  have := hb.to_subtype
  let D (s : Finset b) : Set X := ⋃ i ∈ s, i.val
  refine ⟨range D, countable_range _, fun K O hk ho hsub ↦ ?_⟩
  have h (x : K) : ∃ i : b, x.val ∈ i.val ∧ i.val ⊆ O := by
    obtain ⟨U, hu, hx, hs⟩ := hbase.exists_subset_of_mem_open (hsub x.property) ho
    exact ⟨⟨U, hu⟩, hx, hs⟩
  choose p hp hp' using h
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover (fun x ↦ (p x).val)
    (fun x ↦ hbase.isOpen (p x).property)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hp _⟩)
  classical
  refine ⟨_, mem_range_self (s.image p), fun x hx ↦ ?_, iUnion₂_subset ?_⟩
  · obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hs hx)
    exact mem_iUnion₂.mpr ⟨p y, Finset.mem_image_of_mem p hy, hm⟩
  · intro i hi
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hi
    exact hp' y

/-- For each compact subspace on which the covers admit a disjoint selection,
cover all its points at some level of the given function. The level may depend on
the subspace and need not be attained there. -/
theorem select_compact_levels (hu : Rows U) {t : X → ℝ} (ht : Continuous t) :
    ∃ V : ∀ n, ι n → Set X, (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧
      ∀ K : Set X, IsCompact K →
        Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U n i) →
        ∃ c ∈ Icc (0 : ℝ) 1, ∀ x ∈ K, t x = c → ∃ n i, x ∈ V n i := by
  obtain ⟨B, hb, hnet⟩ := compact_network (X := X)
  let good (D : Set X) := ∃ V : ∀ n, ι n → Set X, (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
    (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧ D ⊆ ⋃ n, ⋃ i, V n i
  let A := {D ∈ B | good D}
  have : Countable A := (hb.mono (show A ⊆ B from fun _ h ↦ h.1)).to_subtype
  choose W hw hd hc using fun a : A ↦ a.property.2
  obtain ⟨O, ho, hdis, hlev⟩ := intervals A
  let Z (n : ℕ) (i : ι n) := ⋃ a : A, (t ⁻¹' O a) ∩ W a n i
  have hz (n : ℕ) : (∀ i, IsOpen (Z n i) ∧ Z n i ⊆ U n i) ∧
      Pairwise fun i j ↦ Disjoint (Z n i) (Z n j) :=
    paste_row _ (fun a ↦ (ho a).preimage ht) (fun _ _ h ↦ Disjoint.preimage t (hdis h))
      (fun a ↦ W a n) (fun a ↦ hw a n) (fun a ↦ hd a n)
  refine ⟨Z, fun n ↦ (hz n).1, fun n ↦ (hz n).2, fun K hk hK ↦ ?_⟩
  obtain ⟨V, hv, hV, hcov⟩ := ambient_selections hu hK
  obtain ⟨D, hD, hKD, hDs⟩ := hnet K (⋃ n, ⋃ i, V n i) hk
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun i ↦ (hv n i).1)
    (fun x hx ↦ mem_iUnion₂.mpr (hcov x hx))
  let a : A := ⟨D, hD, V, hv, hV, hDs⟩
  obtain ⟨c, hcc, hco⟩ := hlev a
  refine ⟨c, hcc, fun x hx he ↦ ?_⟩
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hc a (hKD hx))
  exact ⟨n, i, mem_iUnion.mpr ⟨a, show t x ∈ O a by rwa [he], hi⟩⟩

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_026

-- Source: TbeOp2435.lean
section _Consolidated_027

/-!
# An infinite totally minimal group without nontrivial convergent sequences

Problem TBE-OP-2435 (Dikranjan and Megrelishvili, Question 9.1(iii) in *Recent Progress in
General Topology III*) asks whether every infinite totally minimal Hausdorff topological group
contains a nontrivial convergent sequence. The answer is no, by Theorem 1.4 of D. Shakhmatov,
*Convergent sequences in minimal groups* (arXiv:0901.0175, 2009): for every uncountable regular
cardinal `κ` there is a totally minimal group topology on the free group of rank `κ` in which
every subset of size less than `κ` is discrete.

We formalize the case `κ = ω₁`. Shakhmatov's group is the subgroup `Γ` (`gamma`) of
`Equiv.Perm X` built in `TbeOp2435.Construction`, with the topology of pointwise convergence.

* `Γ` is dense, so it is totally minimal (`isTotallyMinimalGroup_of_dense`). Shakhmatov cites
  Dierolf and Schwanengel (1977) for the minimality of dense subgroups of symmetric groups and
  for their lack of closed normal subgroups; we did not read that paper and prove both facts by
  our own argument in `TbeOp2435.Dense` and `TbeOp2435.Normal`, from the library's version of
  Gaughan's theorem (`PermTopology.Symmetric`).
* Every countable subset of `Γ` lies in a subgroup `Γ γ` on which `g ↦ g (γ, 1)` is injective,
  so an injective sequence cannot converge (`not_hasNontrivialConvergentSequence_gamma`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/
@[expose] public section

open Set Filter Topology Equiv Equiv.Perm

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

attribute [local instance] pointwiseTopology isTopologicalGroup_pointwiseTopology
  t2Space_pointwiseTopology

/-- Shakhmatov's group `Γ` has no injective convergent sequence. -/
theorem not_hasNontrivialConvergentSequence_gamma : ¬ HasNontrivialConvergentSequence gamma := by
  rintro ⟨u, x, hinj, hlim⟩
  obtain ⟨γ, hγ⟩ := exists_le_rangeLe
    (D := insert (x : Perm X) (range fun n => (u n : Perm X))) ((countable_range _).insert _)
    (by
      rintro _ (rfl | ⟨n, rfl⟩)
      · exact x.property
      · exact (u n).property)
  have hU : {g : gamma | (g : Perm X) ⟨γ, 1⟩ = (x : Perm X) ⟨γ, 1⟩} ∈ 𝓝 x :=
    IsOpen.mem_nhds ((isOpen_pointwiseTopology_setOf_apply_eq _ _).preimage
      continuous_subtypeVal) rfl
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hlim hU)
  have h1 : ∀ n ≥ N, u n = x := fun n hn => Subtype.ext
    (eq_of_apply_base_eq (hγ (mem_insert_of_mem _ ⟨n, rfl⟩)) (hγ (mem_insert _ _)) (hN n hn))
  have := hinj ((h1 N le_rfl).trans (h1 (N + 1) (Nat.le_succ N)).symm)
  omega

/-- Shakhmatov's group `Γ` is totally minimal. -/
theorem isTotallyMinimalGroup_gamma : IsTotallyMinimalGroup gamma :=
  isTotallyMinimalGroup_of_dense isPointwiseDense_gamma

/-- **TBE-OP-2435** fails: Shakhmatov's group `Γ` is an infinite totally minimal Hausdorff
topological group with no nontrivial convergent sequence. -/
theorem disproved : ¬ RecentProgress3Part1.InfiniteTotallyMinimalGroupHasConvSeq := fun h =>
  not_hasNontrivialConvergentSequence_gamma
    (h gamma infinite_gamma isTotallyMinimalGroup_gamma)

end TopologyByExample.OpenProblems.Solutions.TbeOp2435

end
end _Consolidated_027
