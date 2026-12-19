/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaFiniteUnion
public import TopologyByExample.Theorems.Reznichenko
public import TopologyByExample.Theorems.CpTightness
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# A free ultrafilter as a subspace of Cantor space

The coordinate cover obstructs grouping, and the corresponding two-valued
functions obstruct the Reznichenko property of pointwise convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ReznichenkoUltrafilter

open SelectionPrinciples

/-- The subspace of Cantor space whose points have support in the ultrafilter. -/
abbrev Space (p : Ultrafilter ℕ) := ↥{a : ℕ → Bool | {i | a i = true} ∈ p}

variable {p : Ultrafilter ℕ}

private theorem point {s : Set ℕ} (hs : s ∈ p) :
    ∃ a : Space p, ∀ i, a.val i = true ↔ i ∈ s := by
  classical
  refine ⟨⟨fun i ↦ decide (i ∈ s), ?_⟩, fun i ↦ decide_eq_true_iff⟩
  simpa using hs

/-- Coordinate cylinders give a clopen basis. -/
theorem zeroDimensional (p : Ultrafilter ℕ) : ZeroDimensionalSpace (Space p) :=
  zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing

/-- Every finite set of points has a common nonzero coordinate. -/
theorem common_coordinate {s : Set (Space p)} (hs : s.Finite) :
    ∃ i, ∀ a ∈ s, a.val i = true := by
  have hm : (⋂ a ∈ s, {i | a.val i = true}) ∈ p.toFilter :=
    (biInter_mem hs).mpr fun a _ ↦ a.property
  obtain ⟨i, hi⟩ := Filter.nonempty_of_mem hm
  exact ⟨i, fun a ha ↦ mem_iInter₂.mp hi a ha⟩

private theorem omits (hp : p.toFilter ≤ cofinite) (n : ℕ) :
    ∃ a : Space p, a.val n ≠ true ∧ ∀ m, m ≠ n → a.val m = true := by
  obtain ⟨a, h⟩ := point (p := p) (s := {n}ᶜ) (hp (finite_singleton n).compl_mem_cofinite)
  exact ⟨a, fun he ↦ (h n).mp he rfl, fun m hm ↦ (h m).mpr hm⟩

/-- A free ultrafilter gives a subspace with at least two points. -/
theorem nontrivial (hp : p.toFilter ≤ cofinite) : Nontrivial (Space p) := by
  obtain ⟨x, hx, -⟩ := omits hp 0
  let y : Space p := ⟨fun _ ↦ true, by
    simp only [mem_ofPred_eq, ofPred_true]
    exact univ_mem (f := p.toFilter)⟩
  exact ⟨x, y, fun he ↦ hx (show x.val 0 = true by rw [he])⟩

/-- Disjoint blocks cannot eventually hit the support of every point. -/
theorem no_blocks {α : Type*} (f : ℕ → α) (B : ℕ → Set α)
    (hd : Pairwise (fun i j ↦ Disjoint (B i) (B j))) :
    ¬∀ a : Space p, ∀ᶠ n in atTop, ∃ i, f i ∈ B n ∧ a.val i = true := by
  intro h
  let D := {i | ∃ n, f i ∈ B (2 * n)}
  rcases p.mem_or_compl_mem D with hm | hm
  · obtain ⟨a, ha⟩ := point hm
    obtain ⟨N, hN⟩ := eventually_atTop.1 (h a)
    obtain ⟨i, hi, hai⟩ := hN (2 * N + 1) (by omega)
    obtain ⟨k, hk⟩ := (ha i).mp hai
    exact Set.disjoint_left.mp (hd (show 2 * N + 1 ≠ 2 * k by omega)) hi hk
  obtain ⟨a, ha⟩ := point hm
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h a)
  obtain ⟨i, hi, hai⟩ := hN (2 * N) (by omega)
  exact (ha i).mp hai ⟨N, hi⟩

/-- Points whose support contains the indicated index. -/
def coordinate (p : Ultrafilter ℕ) (n : ℕ) : Set (Space p) := {a | a.val n = true}

/-- Each coordinate test is clopen. -/
theorem isClopen_coordinate (p : Ultrafilter ℕ) (n : ℕ) : IsClopen (coordinate p n) :=
  (isClopen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply n).comp continuous_subtypeVal)

/-- The coordinate tests form a countable ω-cover. -/
theorem coordinate_cover (hp : p.toFilter ≤ cofinite) :
    range (coordinate p) ∈ omegaCovers (Space p) := by
  refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ ?_
  · rintro _ ⟨i, rfl⟩
    exact (isClopen_coordinate p i).isOpen
  · rintro ⟨i, hi⟩
    obtain ⟨a, ha, -⟩ := omits hp i
    exact ha (show a ∈ coordinate p i by rw [hi]; exact mem_univ _)
  obtain ⟨i, hi⟩ := common_coordinate s.finite_toSet
  exact ⟨_, mem_range_self i, fun a ha ↦ hi a ha⟩

/-- No subfamily of the coordinate cover admits ω-grouping. -/
theorem not_groupable {V : Set (Set (Space p))} (h : V ⊆ range (coordinate p)) :
    ¬OmegaGroupable V := by
  rintro ⟨-, B, -, hd, he, hh⟩
  refine no_blocks (p := p) (coordinate p) B hd fun a ↦ ?_
  filter_upwards [hh {a}] with n hn
  obtain ⟨U, hu, ha⟩ := hn
  obtain ⟨i, rfl⟩ := h (he ▸ mem_iUnion.mpr ⟨n, hu⟩)
  exact ⟨i, hu, ha (Finset.mem_singleton_self _)⟩

/-- A free ultrafilter fails the groupable ω-subcover principle. -/
theorem not_omegaChooseGroupable (hp : p.toFilter ≤ cofinite) :
    ¬OmegaChooseGroupable (Space p) := by
  intro h
  obtain ⟨_, hv, hg⟩ := h _ (coordinate_cover hp)
  exact not_groupable hv hg

variable {Y : Type*} [TopologicalSpace Y]

open PointwiseFunctionSpace

/-- Two-valued continuous functions testing membership of one index. -/
def indicator (p : Ultrafilter ℕ) (a b : Y) (i : ℕ) : PointwiseFunctionSpace (Space p) Y :=
  ⟨⟨fun x ↦ if x.val i = true then a else b,
    (show Continuous (fun t : Bool ↦ if t = true then a else b) from
      continuous_of_discreteTopology).comp ((continuous_apply i).comp continuous_subtypeVal)⟩⟩

/-- Distinct coordinates give distinct functions. -/
theorem indicator_injective (hp : p.toFilter ≤ cofinite) {a b : Y} (hab : a ≠ b) :
    Function.Injective (indicator p a b) := by
  intro i j he
  by_contra hne
  obtain ⟨x, hx, h⟩ := omits hp i
  have hh := congrArg (fun g : PointwiseFunctionSpace (Space p) Y ↦ g.toFun x) he
  change (if x.val i = true then a else b) = (if x.val j = true then a else b) at hh
  rw [ite_eq_right hx, ite_eq_left (h j (Ne.symm hne))] at hh
  exact hab hh.symm

/-- A finite list of pointwise tests can be met by a single coordinate function. -/
theorem const_mem_closure (p : Ultrafilter ℕ) (a b : Y) :
    (⟨ContinuousMap.const (Space p) a⟩ : PointwiseFunctionSpace (Space p) Y) ∈
      closure (range (indicator p a b)) := by
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨s, V, hv, hs⟩ := exists_finset_nhds hu
  obtain ⟨i, hi⟩ := common_coordinate s.finite_toSet
  refine ⟨_, hs (indicator p a b i) (fun x hx ↦ ?_), mem_range_self i⟩
  change (if x.val i = true then a else b) ∈ V x
  rw [ite_eq_left (hi x hx)]
  exact mem_of_mem_nhds (hv x)

/-- For a free ultrafilter, the limit constant is outside the test family. -/
theorem const_notMem_range (hp : p.toFilter ≤ cofinite) {a b : Y} (hab : a ≠ b) :
    (⟨ContinuousMap.const (Space p) a⟩ : PointwiseFunctionSpace (Space p) Y) ∉
      range (indicator p a b) := by
  rintro ⟨i, he⟩
  obtain ⟨x, hx, -⟩ := omits hp i
  have hh := congrArg (fun g : PointwiseFunctionSpace (Space p) Y ↦ g.toFun x) he
  change (if x.val i = true then a else b) = a at hh
  rw [ite_eq_right hx] at hh
  exact hab hh.symm

/-- Pointwise convergence on the ultrafilter subspace fails the Reznichenko
property for every nontrivial T₁ target. -/
theorem not_reznichenko (hp : p.toFilter ≤ cofinite) (Y : Type*) [TopologicalSpace Y]
    [T1Space Y] [Nontrivial Y] :
    ¬ReznichenkoSpace (PointwiseFunctionSpace (Space p) Y) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  obtain ⟨F, hf, hd, he⟩ := h _ _ (const_mem_closure p a b) (const_notMem_range hp hab)
  let B (n : ℕ) := (F n : Set (PointwiseFunctionSpace (Space p) Y))
  have hd' : Pairwise (fun i j ↦ Disjoint (B i) (B j)) :=
    fun _ _ hij ↦ Finset.disjoint_coe.mpr (hd hij)
  apply no_blocks (p := p) (indicator p a b) B hd'
  intro x
  let U : Set (PointwiseFunctionSpace (Space p) Y) := {g | g.toFun x ≠ b}
  have ho : IsOpen U := isClosed_singleton.isOpen_compl.preimage (continuous_eval x)
  have hm := he U ho hab
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [hm.compl_mem_cofinite] with n hn
  obtain ⟨g, hg, hg'⟩ := Set.ne_empty_iff_nonempty.mp (show B n ∩ U ≠ ∅ from hn)
  obtain ⟨i, rfl⟩ := hf n hg
  refine ⟨i, hg, by_contra fun hi ↦ hg' ?_⟩
  exact ite_eq_right hi

/-- The finite-union test can hold in a second countable metrizable space
whose real-valued function space fails the Reznichenko property and whose
coordinate cover has no groupable ω-subcover. -/
theorem regression :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ SecondCountableTopology X ∧
      MetrizableSpace X ∧ OmegaFiniteUnionTest X ∧ ¬OmegaChooseGroupable X ∧
      ¬ReznichenkoSpace (PointwiseFunctionSpace X ℝ) :=
  ⟨Space (hyperfilter ℕ), inferInstance, inferInstance, inferInstance, inferInstance,
    omegaFiniteUnionTest_of_secondCountable, not_omegaChooseGroupable hyperfilter_le_cofinite,
    not_reznichenko hyperfilter_le_cofinite ℝ⟩

end TopologyByExample.ReznichenkoUltrafilter
