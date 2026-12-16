/-
Copyright (c) 2026 David R. MacIver et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.List.OfFn
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.Compactness.Bundle01`

Consolidated from 35 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CascadeCountablyCompact
section _Consolidated_001

/-!
# Cascade countable compactness in powers of topological groups

We formalise the topological-group power theorems of V. de O. Rodrigues, P. J. Szeptycki, and
A. H. Tomita (*Countable compactness in powers of topological groups and Ramsey-theoretic variations
of compactness*, arXiv:2608.08943):

* `IsCascadeLimit k M p h x`: recursive `[M]^k`-cascade `p`-limit point of `h : Finset ℕ → X`
  along a free ultrafilter `p` on `ℕ`.
* `IsKCascadeCountablyCompact k X`: every map `Finset ℕ → X` has a `[ℕ]^k`-cascade `p`-limit
  for some free ultrafilter `p` on `ℕ`.
* `IsSchreierCascadeCountablyCompact X`: every map `Finset ℕ → X` has a Schreier-barrier cascade
  `p`-limit for some free ultrafilter `p` on `ℕ`.
* `isCascadeLimit_prod_decomposition`: in a Hausdorff topological group `G`, if `y` is a
  `[M]^k`-cascade `p`-limit of `(n₀ < ⋯ < n_{k-1}) ↦ f₀(n₀) ⋯ f_{k-1}(n_{k-1})`, then
  `y = w₀ ⋯ w_{k-1}` where each `w_i` is the `p`-limit of `f_i`.
* `countablyCompactSpace_fin_pow_of_kCascade`: if `G` is a Hausdorff `k`-cascade countably
  compact topological group (`1 ≤ k`), then `Fin k → G` is countably compact.
* `countablyCompactSpace_nat_pow_of_schreierCascade`: if `G` is a Hausdorff Schreier-cascade
  countably compact topological group, then `ℕ → G` is countably compact.

## References

* V. de O. Rodrigues, P. J. Szeptycki, and A. H. Tomita, *Countable compactness in powers of
  topological groups and Ramsey-theoretic variations of compactness*, arXiv:2608.08943 (2026),
  preprint, Theorem 4.1 and Corollary 4.2.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Topology Set Finset

namespace TopologyByExample.CascadeCountablyCompact

/-- An ultrafilter on `ℕ` is free if it is not principal. -/
def IsFreeUltrafilter (p : Ultrafilter ℕ) : Prop :=
  ∀ a : ℕ, p ≠ pure a

/-- A free ultrafilter on `ℕ` does not contain any singleton. -/
theorem compl_singleton_mem_of_isFreeUltrafilter {p : Ultrafilter ℕ} (hp : IsFreeUltrafilter p)
    (a : ℕ) : ({a} : Set ℕ)ᶜ ∈ (p : Filter ℕ) := by
  change ({a} : Set ℕ)ᶜ ∈ p
  rw [Ultrafilter.compl_mem_iff_notMem]
  intro hmem
  apply hp a
  exact Ultrafilter.eq_of_le (Filter.le_pure_iff.mpr hmem)

/-- Every cofinite tail `Set.Ioi n` belongs to a free ultrafilter on `ℕ`. -/
theorem Ioi_mem_of_isFreeUltrafilter {p : Ultrafilter ℕ} (hp : IsFreeUltrafilter p) (n : ℕ) :
    Set.Ioi n ∈ (p : Filter ℕ) := by
  induction n with
  | zero =>
    have h0 := compl_singleton_mem_of_isFreeUltrafilter hp 0
    refine Filter.mem_of_superset h0 fun x hx ↦ ?_
    simp only [Set.mem_compl_iff, Set.mem_singleton_iff] at hx
    exact Nat.pos_of_ne_zero hx
  | succ n ih =>
    have h1 := compl_singleton_mem_of_isFreeUltrafilter hp (n + 1)
    refine Filter.mem_of_superset (Filter.inter_mem ih h1) fun x ⟨hx1, hx2⟩ ↦ ?_
    simp only [Set.mem_Ioi, Set.mem_compl_iff, Set.mem_singleton_iff] at hx1 hx2 ⊢
    omega

/-- If `M ∈ p` for a free ultrafilter `p` on `ℕ`, then `{m ∈ M | n < m} ∈ p`. -/
theorem above_mem_of_isFreeUltrafilter {p : Ultrafilter ℕ} (hp : IsFreeUltrafilter p)
    {M : Set ℕ} (hM : M ∈ (p : Filter ℕ)) (n : ℕ) :
    {m ∈ M | n < m} ∈ (p : Filter ℕ) :=
  Filter.inter_mem hM (Ioi_mem_of_isFreeUltrafilter hp n)

/-- Recursive `[M]^k`-cascade `p`-limit point of `h : Finset ℕ → X` along an ultrafilter `p`. -/
def IsCascadeLimit {X : Type*} [TopologicalSpace X] :
    (k : ℕ) → Set ℕ → Ultrafilter ℕ → (Finset ℕ → X) → X → Prop
  | 0, _, _, h, x => h ∅ = x
  | k + 1, M, p, h, x =>
      ∃ A ∈ (p : Filter ℕ), A ⊆ M ∧ ∃ z : ℕ → X,
        (∀ n ∈ A, IsCascadeLimit k {m ∈ M | n < m} p (fun s ↦ h (insert n s)) (z n)) ∧
        Tendsto z (p : Filter ℕ) (𝓝 x)

/-- A space is `k`-cascade countably compact if every map `Finset ℕ → X` has a `[ℕ]^k`-cascade
`p`-limit for some free ultrafilter `p` on `ℕ`. -/
def IsKCascadeCountablyCompact (k : ℕ) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ h : Finset ℕ → X, ∃ p : Ultrafilter ℕ, IsFreeUltrafilter p ∧
    ∃ x : X, IsCascadeLimit k Set.univ p h x

/-- A Schreier-barrier cascade `p`-limit point of `h : Finset ℕ → X`, using the Schreier barrier
`𝒮 = { {m} ∪ s : m ∈ ℕ, s ⊆ {n | m < n}, |s| = m }` whose slice at `{m}` is `[ℕ \ (m+1)]^m`. -/
def IsSchreierCascadeLimit {X : Type*} [TopologicalSpace X]
    (p : Ultrafilter ℕ) (h : Finset ℕ → X) (x : X) : Prop :=
  ∃ A ∈ (p : Filter ℕ), ∃ z : ℕ → X,
    (∀ m ∈ A, IsCascadeLimit m {n : ℕ | m < n} p (fun s ↦ h (insert m s)) (z m)) ∧
    Tendsto z (p : Filter ℕ) (𝓝 x)

/-- A space is Schreier-cascade countably compact if every map `Finset ℕ → X` has a
Schreier-barrier cascade `p`-limit for some free ultrafilter `p` on `ℕ`. -/
def IsSchreierCascadeCountablyCompact (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ h : Finset ℕ → X, ∃ p : Ultrafilter ℕ, IsFreeUltrafilter p ∧
    ∃ x : X, IsSchreierCascadeLimit p h x

/-- Continuous maps preserve cascade `p`-limit points. -/
theorem IsCascadeLimit.comp_continuous {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {k : ℕ} {M : Set ℕ} {p : Ultrafilter ℕ} {h : Finset ℕ → X} {x : X}
    (hx : IsCascadeLimit k M p h x) {φ : X → Y} (hφ : Continuous φ) :
    IsCascadeLimit k M p (φ ∘ h) (φ x) := by
  induction k generalizing M h x with
  | zero =>
    exact congrArg φ hx
  | succ k ih =>
    obtain ⟨A, hAp, hAM, z, hz, hzx⟩ := hx
    refine ⟨A, hAp, hAM, φ ∘ z, ?_, (hφ.tendsto x).comp hzx⟩
    intro n hn
    exact ih (hz n hn)

/-- Cascade `p`-limits depend only on the values of `h` on `k`-element subsets of `M`. -/
theorem IsCascadeLimit.congr {X : Type*} [TopologicalSpace X]
    {k : ℕ} {M : Set ℕ} {p : Ultrafilter ℕ} {h₁ h₂ : Finset ℕ → X} {x : X}
    (hx : IsCascadeLimit k M p h₁ x)
    (heq : ∀ s : Finset ℕ, (∀ m ∈ s, m ∈ M) → s.card = k → h₁ s = h₂ s) :
    IsCascadeLimit k M p h₂ x := by
  induction k generalizing M h₁ h₂ x with
  | zero =>
    have h0 := heq ∅ (fun _ hm ↦ absurd hm (Finset.notMem_empty _)) Finset.card_empty
    exact h0.symm.trans hx
  | succ k ih =>
    obtain ⟨A, hAp, hAM, z, hz, hzx⟩ := hx
    refine ⟨A, hAp, hAM, z, ?_, hzx⟩
    intro n hn
    refine ih (hz n hn) ?_
    intro s hsM hscard
    have hn_notin : n ∉ s := fun hns ↦ (lt_irrefl n) (hsM n hns).2
    refine heq (insert n s) ?_ (by rw [Finset.card_insert_of_notMem hn_notin, hscard])
    intro m hm
    rcases Finset.mem_insert.mp hm with rfl | hms
    · exact hAM hn
    · exact (hsM m hms).1

/-- Non-commutative ordered product `w 0 * w 1 * ⋯ * w (k - 1)` in a monoid. -/
def finProd {G : Type*} [Monoid G] {k : ℕ} (w : Fin k → G) : G :=
  (List.ofFn w).prod

theorem finProd_succ {G : Type*} [Monoid G] {k : ℕ} (w : Fin (k + 1) → G) :
    finProd w = w 0 * finProd (fun i : Fin k ↦ w i.succ) := by
  simp [finProd, List.ofFn_succ]

/-- Ordered product `f 0 (n₀) * ⋯ * f (k - 1) (n_{k - 1})` along the increasing enumeration of a
`k`-element finset `s` (defaulting to `1` when `s.card ≠ k`). -/
noncomputable def orderedProd {G : Type*} [Monoid G] (k : ℕ) (f : Fin k → ℕ → G) (s : Finset ℕ) :
    G :=
  if hc : s.card = k then
    finProd fun i : Fin k ↦ f i (s.orderEmbOfFin hc i)
  else
    1

/-- Inserting a new minimum element `n` into a `k`-element finset `s` multiplies `orderedProd`
on the left by `f 0 n`. -/
theorem orderedProd_insert_min {G : Type*} [Monoid G] {k : ℕ} (f : Fin (k + 1) → ℕ → G)
    {n : ℕ} {s : Finset ℕ} (hgt : ∀ m ∈ s, n < m) (hc : s.card = k) :
    orderedProd (k + 1) f (insert n s) =
      f 0 n * orderedProd k (fun i ↦ f i.succ) s := by
  have hn_notin : n ∉ s := fun h ↦ lt_irrefl n (hgt n h)
  have hc' : (insert n s).card = k + 1 := by rw [Finset.card_insert_of_notMem hn_notin, hc]
  simp only [orderedProd, hc', hc, ↓reduceDIte]
  rw [finProd_succ]
  have h0eq : (insert n s).orderEmbOfFin hc' 0 = n := by
    have hmem : (insert n s).orderEmbOfFin hc' 0 ∈ insert n s := Finset.orderEmbOfFin_mem _ hc' 0
    have hle : (insert n s).orderEmbOfFin hc' 0 ≤ n := by
      obtain ⟨j, hj⟩ := (Finset.range_orderEmbOfFin (insert n s) hc').symm.subset
        (Finset.mem_insert_self n s)
      exact (((insert n s).orderEmbOfFin hc').monotone (Fin.zero_le j)).trans_eq hj
    rcases Finset.mem_insert.mp hmem with heq | hms
    · exact heq
    · exact absurd hle (not_le_of_gt (hgt _ hms))
  congr 1
  · exact congrArg (f 0) h0eq
  · congr 1
    funext i
    congr 1
    let e₁ : Fin k → ℕ := fun j ↦ (insert n s).orderEmbOfFin hc' j.succ
    have he₁_strict : StrictMono e₁ :=
      ((insert n s).orderEmbOfFin hc').strictMono.comp (Fin.strictMono_succ)
    have hmem_s : ∀ j : Fin k, e₁ j ∈ s := fun j ↦ by
      have hmem : e₁ j ∈ insert n s := Finset.orderEmbOfFin_mem _ hc' j.succ
      have hgt0 : (insert n s).orderEmbOfFin hc' 0 < e₁ j :=
        ((insert n s).orderEmbOfFin hc').strictMono (Fin.succ_pos j)
      rw [h0eq] at hgt0
      rcases Finset.mem_insert.mp hmem with hne | hms
      · exact absurd hne (ne_of_gt hgt0)
      · exact hms
    have huniq := Finset.orderEmbOfFin_unique hc hmem_s he₁_strict
    exact congrFun huniq i

/-- **Theorem 4.1 (decomposition)** of Rodrigues–Szeptycki–Tomita (`arXiv:2608.08943`):
In a Hausdorff topological group `G`, if `y` is a `[M]^k`-cascade `p`-limit of
`(n₀ < ⋯ < n_{k-1}) ↦ f₀(n₀) ⋯ f_{k-1}(n_{k-1})` (with `k ≥ 1`, `p` free, `M ∈ p`), then
`y = w₀ ⋯ w_{k-1}` where each `w_i` is the `p`-limit of `f_i`. -/
theorem isCascadeLimit_prod_decomposition {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] :
    ∀ {k : ℕ} (_hk : 1 ≤ k) {M : Set ℕ} {p : Ultrafilter ℕ} (_hp : IsFreeUltrafilter p)
      (_hM : M ∈ (p : Filter ℕ)) (f : Fin k → ℕ → G) {y : G},
      IsCascadeLimit k M p (orderedProd k f) y →
      ∃ w : Fin k → G, (∀ i : Fin k, Tendsto (f i) (p : Filter ℕ) (𝓝 (w i))) ∧
        y = finProd w
  | 0, hk, _, _, _, _, _, _, _ => absurd hk (by omega)
  | 1, _, M, p, hp, hM, f, y, hy => by
    obtain ⟨A, hAp, hAM, z, hz, hzy⟩ := hy
    refine ⟨fun _ ↦ y, ?_, by simp [finProd]⟩
    intro i
    have hi : i = 0 := Subsingleton.elim i 0
    subst hi
    have hfz : ∀ᶠ n in (p : Filter ℕ), f 0 n = z n := by
      filter_upwards [hAp] with n hn
      have h0 : orderedProd 1 f (insert n ∅) = z n := hz n hn
      have h1 : orderedProd 1 f (insert n ∅) = f 0 n := by
        simp [orderedProd, finProd]
      exact h1.symm.trans h0
    exact hzy.congr' (hfz.mono fun _ h ↦ h.symm)
  | k + 2, _, M, p, hp, hM, f, y, hy => by
    obtain ⟨A, hAp, hAM, z, hz, hzy⟩ := hy
    have hstep : ∀ n ∈ A, ∃ w : Fin (k + 1) → G,
        (∀ i : Fin (k + 1), Tendsto (f i.succ) (p : Filter ℕ) (𝓝 (w i))) ∧
        (f 0 n)⁻¹ * z n = finProd w := by
      intro n hn
      have hleft : IsCascadeLimit (k + 1) {m ∈ M | n < m} p
          ((fun g ↦ (f 0 n)⁻¹ * g) ∘ (fun s ↦ orderedProd (k + 2) f (insert n s)))
          ((f 0 n)⁻¹ * z n) :=
        (hz n hn).comp_continuous (continuous_const.mul continuous_id)
      have hcongr : IsCascadeLimit (k + 1) {m ∈ M | n < m} p
          (orderedProd (k + 1) (fun i ↦ f i.succ)) ((f 0 n)⁻¹ * z n) := by
        refine hleft.congr fun s hsM hscard ↦ ?_
        change (f 0 n)⁻¹ * orderedProd (k + 2) f (insert n s) =
          orderedProd (k + 1) (fun i ↦ f i.succ) s
        rw [orderedProd_insert_min f (fun m hm ↦ (hsM m hm).2) hscard, inv_mul_cancel_left]
      exact isCascadeLimit_prod_decomposition (Nat.succ_le_succ (Nat.zero_le k)) hp
        (above_mem_of_isFreeUltrafilter hp hM n) (fun i ↦ f i.succ) hcongr
    have hAne : A.Nonempty := Filter.nonempty_of_mem hAp
    obtain ⟨n₀, hn₀⟩ := hAne
    obtain ⟨w, hwlim, _⟩ := hstep n₀ hn₀
    let W : G := finProd w
    have hz_eq : ∀ n ∈ A, z n = f 0 n * W := by
      intro n hn
      obtain ⟨wn, hwnlim, hwnprod⟩ := hstep n hn
      have hweq : wn = w := by
        ext i
        exact tendsto_nhds_unique (hwnlim i) (hwlim i)
      rw [hweq] at hwnprod
      exact eq_mul_of_inv_mul_eq hwnprod
    have hf0 : Tendsto (f 0) (p : Filter ℕ) (𝓝 (y * W⁻¹)) := by
      have hright : Tendsto (fun n ↦ z n * W⁻¹) (p : Filter ℕ) (𝓝 (y * W⁻¹)) :=
        ((continuous_id.mul continuous_const).tendsto y).comp hzy
      refine hright.congr' ?_
      filter_upwards [hAp] with n hn
      rw [hz_eq n hn, mul_inv_cancel_right]
    refine ⟨Fin.cons (y * W⁻¹) w, ?_, ?_⟩
    · intro i
      refine Fin.cases ?_ (fun j ↦ ?_) i
      · simpa using hf0
      · simpa using hwlim j
    · rw [finProd_succ]
      simp [W]

/-- If every sequence in `X` converges along some free ultrafilter on `ℕ`, then `X` is countably
compact. -/
theorem countablyCompactSpace_of_forall_ultrafilter_limit {X : Type*} [TopologicalSpace X]
    (h : ∀ f : ℕ → X, ∃ p : Ultrafilter ℕ, IsFreeUltrafilter p ∧
      ∃ x : X, Tendsto f (p : Filter ℕ) (𝓝 x)) :
    CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_seq_clusterPt]
  intro f _
  obtain ⟨p, hp, x, hpx⟩ := h f
  refine ⟨x, mem_univ x, ?_⟩
  have hle : (p : Filter ℕ) ≤ atTop := fun s hs ↦ by
    obtain ⟨N, hN⟩ := Filter.mem_atTop_sets.mp hs
    exact Filter.mem_of_superset (Ioi_mem_of_isFreeUltrafilter hp N) fun m hm ↦ hN m (le_of_lt hm)
  exact (ClusterPt.of_le_nhds hpx).mono (Filter.map_mono hle)

/-- **Theorem 4.1** of Rodrigues–Szeptycki–Tomita (`arXiv:2608.08943`):
If `G` is a Hausdorff `k`-cascade countably compact topological group (`1 ≤ k`), then `G^k`
is countably compact. -/
theorem countablyCompactSpace_fin_pow_of_kCascade {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] {k : ℕ} (hk : 1 ≤ k)
    (hG : IsKCascadeCountablyCompact k G) :
    CountablyCompactSpace (Fin k → G) := by
  refine countablyCompactSpace_of_forall_ultrafilter_limit fun s ↦ ?_
  let f : Fin k → ℕ → G := fun i n ↦ s n i
  obtain ⟨p, hp, y, hy⟩ := hG (orderedProd k f)
  obtain ⟨w, hw, _⟩ := isCascadeLimit_prod_decomposition hk hp Filter.univ_mem f hy
  exact ⟨p, hp, w, tendsto_pi_nhds.mpr hw⟩

/-- **Corollary 4.2** of Rodrigues–Szeptycki–Tomita (`arXiv:2608.08943`):
If `G` is a Hausdorff Schreier-cascade countably compact topological group, then `G^ℕ` is
countably compact. -/
theorem countablyCompactSpace_nat_pow_of_schreierCascade {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G]
    (hG : IsSchreierCascadeCountablyCompact G) :
    CountablyCompactSpace (ℕ → G) := by
  refine countablyCompactSpace_of_forall_ultrafilter_limit fun s ↦ ?_
  let h : Finset ℕ → G := fun t ↦
    if ht : t.Nonempty then
      let m := t.min' ht
      orderedProd m (fun i : Fin m ↦ fun n ↦ s n i.val) (t.erase m)
    else
      1
  obtain ⟨p, hp, z, A, hAp, zm, hzm, _⟩ := hG h
  have hcoord : ∀ m ∈ A, 1 ≤ m →
      ∃ w : Fin m → G, ∀ i : Fin m, Tendsto (fun n ↦ s n i.val) (p : Filter ℕ) (𝓝 (w i)) := by
    intro m hm hm1
    have hcongr : IsCascadeLimit m {n : ℕ | m < n} p
        (orderedProd m (fun i : Fin m ↦ fun n ↦ s n i.val)) (zm m) := by
      refine (hzm m hm).congr fun t ht _ ↦ ?_
      have hne : (insert m t).Nonempty := Finset.insert_nonempty m t
      have hmin : (insert m t).min' hne = m := by
        apply le_antisymm
        · exact Finset.min'_le _ _ (Finset.mem_insert_self m t)
        · refine Finset.le_min' _ _ _ fun x hx ↦ ?_
          rcases Finset.mem_insert.mp hx with rfl | hxt
          · exact le_rfl
          · exact le_of_lt (ht x hxt)
      have hm_notin : m ∉ t := fun hmt ↦ lt_irrefl m (ht m hmt)
      dsimp only [h]
      rw [dite_eq_left hne, hmin, Finset.erase_insert hm_notin]
    obtain ⟨w, hw, _⟩ := isCascadeLimit_prod_decomposition hm1 hp
      (Ioi_mem_of_isFreeUltrafilter hp m) (fun i : Fin m ↦ fun n ↦ s n i.val) hcongr
    exact ⟨w, hw⟩
  have hex : ∀ i : ℕ, ∃ w : G, Tendsto (fun n ↦ s n i) (p : Filter ℕ) (𝓝 w) := by
    intro i
    have hAi : (A ∩ Set.Ioi i).Nonempty :=
      Filter.nonempty_of_mem (Filter.inter_mem hAp (Ioi_mem_of_isFreeUltrafilter hp i))
    obtain ⟨m, hmA, him⟩ := hAi
    have him' : i < m := him
    obtain ⟨w, hw⟩ := hcoord m hmA (by omega)
    exact ⟨w ⟨i, him'⟩, hw ⟨i, him'⟩⟩
  choose w hw using hex
  exact ⟨p, hp, w, tendsto_pi_nhds.mpr hw⟩

end TopologyByExample.CascadeCountablyCompact

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClosedCountablyCompactCover
section _Consolidated_002

/-!
# Countable closed covers by countably compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- A countable closed cover by countably compact sets gives countable metacompactness. -/
theorem countablyMetacompactSpace_of_closed_countablyCompact_cover
    {X : Type*} [TopologicalSpace X] (F : ℕ → Set X)
    (hFc : ∀ n, IsClosed (F n)) (hFk : ∀ n, IsCountablyCompact (F n))
    (hF : ⋃ n, F n = univ) : CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  let : Countable U := hUc.to_subtype
  have hex (n : ℕ) : ∃ t : Finset U, F n ⊆ ⋃ u ∈ t, (u : Set X) := by
    apply (hFk n).elim_finite_subcover (fun u : U ↦ hUo u u.property)
    intro x _
    obtain ⟨u, hu, hx⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ x)
    exact mem_iUnion.2 ⟨⟨u, hu⟩, hx⟩
  choose t ht using hex
  let E (n : ℕ) : Set X := ⋃ k ∈ Iio n, F k
  have hE (n : ℕ) : IsClosed (E n) := (finite_Iio n).isClosed_biUnion fun k _ ↦ hFc k
  let v (i : ℕ × U) : Set X := (i.2 : Set X) \ E i.1
  let J : Set (ℕ × U) := {i | i.2 ∈ t i.1}
  refine ⟨v '' J, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨i, _, rfl⟩
    exact (hUo i.2 i.2.property).sdiff (hE i.1)
  · apply eq_univ_of_forall
    intro x
    have hx : ∃ n, x ∈ F n := mem_iUnion.1 (hF.symm ▸ mem_univ x)
    obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 (ht (Nat.find hx) (Nat.find_spec hx))
    refine mem_sUnion.2 ⟨v (Nat.find hx, u), ⟨(Nat.find hx, u), hu, rfl⟩, hxu, ?_⟩
    intro he
    obtain ⟨k, hklt, hxk⟩ := mem_iUnion₂.1 he
    exact Nat.find_min hx hklt hxk
  · intro x
    obtain ⟨n, hxn⟩ := mem_iUnion.1 (hF.symm ▸ mem_univ x)
    have hfinite : (⋃ k ∈ Iic n, {k} ×ˢ (t k : Set U)).Finite :=
      (finite_Iic n).biUnion fun k _ ↦ (finite_singleton k).prod (t k).finite_toSet
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (hfinite.image v).subset
    rintro _ ⟨⟨w, i, hi, rfl⟩, hxw, rfl⟩
    have hle : i.1 ≤ n := by
      by_contra hn
      exact hxw.2 (mem_iUnion₂.2 ⟨n, lt_of_not_ge hn, hxn⟩)
    exact ⟨i, mem_iUnion₂.2 ⟨i.1, hle, rfl, hi⟩, rfl⟩
  · rintro _ ⟨i, _, rfl⟩
    exact ⟨i.2, i.2.property, sdiff_subset⟩

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactAvoidance
section _Consolidated_003

/-!
# Avoiding zero on compact totally disconnected sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
open scoped BoundedContinuousFunction
namespace TopologyByExample.CompactAvoidance

/-- A bounded continuous real function can be perturbed arbitrarily little to
avoid zero on a compact totally disconnected set. -/
theorem exists_near_nonzero {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    {K : Set X} (hK : IsCompact K) (ht : IsTotallyDisconnected K)
    (f : X →ᵇ ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : X →ᵇ ℝ, dist g f < ε ∧ ∀ x ∈ K, g x ≠ 0 := by
  let d := ε / 2
  have hd : 0 < d := half_pos hε
  obtain ⟨u, huA, huB, huK, hu⟩ := PlaneSeparation.exists_continuous_binary_on_compact
    hK ht (isClosed_le f.continuous continuous_const)
    (isClosed_le continuous_const f.continuous)
    (show Disjoint {x | f x ≤ -d / 2} {x | d / 2 ≤ f x} from
      Set.disjoint_left.mpr (by intro x hx hy; dsimp at hx hy; linarith))
  let v : C(X, ℝ) := ⟨fun x ↦ d * (2 * u x - 1), by fun_prop⟩
  have hv : ∀ x, |v x| ≤ d := by
    intro x
    have := hu x
    change |d * (2 * u x - 1)| ≤ d
    rw [abs_le]
    constructor <;> nlinarith [this.1, this.2]
  let b : X →ᵇ ℝ := BoundedContinuousFunction.mkOfBound v (2 * d) (by
    intro x y
    rw [Real.dist_eq, abs_le]
    have hx := abs_le.mp (hv x)
    have hy := abs_le.mp (hv y)
    constructor <;> linarith)
  refine ⟨f + b, ?_, ?_⟩
  · apply lt_of_le_of_lt ((BoundedContinuousFunction.dist_le hd.le).mpr ?_) (half_lt_self hε)
    intro x
    change dist (f x + v x) (f x) ≤ d
    simpa [Real.dist_eq] using hv x
  · intro x hx he
    change f x + d * (2 * u x - 1) = 0 at he
    rcases huK x hx with hz | ho
    · have hfx : f x < d / 2 := by
        by_contra hn
        have := huB (le_of_not_gt hn)
        simp [hz] at this
      rw [hz] at he
      linarith
    · have hfx : -d / 2 < f x := by
        by_contra hn
        have := huA (le_of_not_gt hn)
        simp [ho] at this
      rw [ho] at he
      linarith

/-- Avoiding zero on a fixed compact set is an open condition in the uniform metric. -/
theorem isOpen_nonzero_on_compact {X : Type*} [TopologicalSpace X]
    {K : Set X} (hK : IsCompact K) :
    IsOpen {f : X →ᵇ ℝ | ∀ x ∈ K, f x ≠ 0} := by
  rw [isOpen_iff_mem_nhds]
  intro f hf
  apply hK.eventually_forall_of_forall_eventually
  intro x hx
  exact (isClosed_eq (by fun_prop : Continuous (fun p : (X →ᵇ ℝ) × X ↦ p.1 p.2))
    continuous_const).isOpen_compl.mem_nhds (hf x hx)

/-- Avoiding zero on a compact totally disconnected set is dense in the uniform metric. -/
theorem dense_nonzero_on_compact {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    {K : Set X} (hK : IsCompact K) (ht : IsTotallyDisconnected K) :
    Dense {f : X →ᵇ ℝ | ∀ x ∈ K, f x ≠ 0} := by
  rw [Metric.dense_iff]
  intro f ε hε
  obtain ⟨g, hg, hn⟩ := exists_near_nonzero hK ht f hε
  exact ⟨g, hg, hn⟩

/-- Functions avoiding zero on a countable union of compact totally disconnected
sets are dense in the uniform metric. -/
theorem dense_nonzero_on_union {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    (K : ℕ → Set X) (hK : ∀ n, IsCompact (K n))
    (ht : ∀ n, IsTotallyDisconnected (K n)) :
    Dense {f : X →ᵇ ℝ | ∀ n, ∀ x ∈ K n, f x ≠ 0} := by
  have h := dense_iInter_of_isOpen_nat
    (fun n ↦ isOpen_nonzero_on_compact (hK n))
    (fun n ↦ dense_nonzero_on_compact (hK n) (ht n))
  simpa only [Set.mem_iInter, Set.ofPred_forall] using h

/-- A preconnected normal Hausdorff space covered by countably many compact
 totally disconnected sets has at most one point. -/
theorem subsingleton_of_preconnected_compact_cover {X : Type*} [TopologicalSpace X]
    [T2Space X] [NormalSpace X] [PreconnectedSpace X]
    (K : ℕ → Set X) (hK : ∀ n, IsCompact (K n))
    (ht : ∀ n, IsTotallyDisconnected (K n)) (hcover : ⋃ n, K n = univ) :
    Subsingleton X := by
  refine ⟨fun a b ↦ ?_⟩
  by_contra hab
  obtain ⟨u, hua, hub, hu⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton : IsClosed {a}) (isClosed_singleton : IsClosed {b})
    (disjoint_singleton.mpr hab)
  let v : C(X, ℝ) := ⟨fun x ↦ u x - 1 / 2, by fun_prop⟩
  let f : X →ᵇ ℝ := BoundedContinuousFunction.mkOfBound v 1 (by
    intro x y
    rw [Real.dist_eq, abs_le]
    have hx := hu x
    have hy := hu y
    change -1 ≤ (u x - 1 / 2) - (u y - 1 / 2) ∧
      (u x - 1 / 2) - (u y - 1 / 2) ≤ 1
    constructor <;> linarith [hx.1, hx.2, hy.1, hy.2])
  obtain ⟨g, hg, hn⟩ := Metric.dense_iff.mp (dense_nonzero_on_union K hK ht)
    f (1 / 4) (by norm_num)
  have hclose (x : X) : |g x - (u x - 1 / 2)| < 1 / 4 := by
    have h := lt_of_le_of_lt (BoundedContinuousFunction.dist_coe_le_dist (f := g) (g := f) x) hg
    change dist (g x) (u x - 1 / 2) < 1 / 4 at h
    rwa [Real.dist_eq] at h
  have ha : g a ≤ 0 := by
    have h := (abs_lt.mp (hclose a)).2
    rw [hua (mem_singleton a)] at h
    dsimp at h
    linarith
  have hb : 0 ≤ g b := by
    have h := (abs_lt.mp (hclose b)).1
    rw [hub (mem_singleton b)] at h
    dsimp at h
    linarith
  obtain ⟨x, hx⟩ := intermediate_value_univ₂ g.continuous continuous_const ha hb
  obtain ⟨n, hnK⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ x)
  exact hn n x hnK hx

end TopologyByExample.CompactAvoidance

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactCharacter
section _Consolidated_004

/-!
# Character of singleton intersections in compact spaces

In a compact Hausdorff space, a singleton expressed as an intersection of
kappa many open sets has character at most kappa, for infinite kappa. Closed
neighbourhood refinements and compactness produce the required local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u

/-- Finite subsets of a type of size at most an infinite cardinal satisfy the same bound. -/
theorem cardinal_finset_le {ι : Type u} {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (hι : #ι ≤ κ) :
    #(Finset ι) ≤ κ := by
  have : Infinite κ.out := infinite_iff.mpr (by simpa only [mk_out] using hκ)
  obtain ⟨e⟩ : Nonempty (ι ↪ κ.out) := by
    apply (Cardinal.le_def ι κ.out).mp
    simpa only [mk_out] using hι
  exact (Finset.mapEmbedding e).toEmbedding.cardinal_le.trans_eq
    (by simp only [mk_finset_of_infinite, mk_out])

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {x : X} {ι : Type u} {κ : Cardinal.{u}}

/-- A small open family isolating a point bounds its character in a compact Hausdorff space. -/
theorem localCharacter_le_of_iInter_eq_singleton (hκ : ℵ₀ ≤ κ) (hι : #ι ≤ κ)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (heq : ⋂ i, U i = {x}) :
    localCharacter x ≤ κ := by
  classical
  have hxU (i : ι) : x ∈ U i := mem_iInter.mp (heq.symm ▸ mem_singleton x) i
  choose V hxV hVc hVU using
    fun i => exists_mem_nhds_isClosed_subset ((hU i).mem_nhds (hxU i))
  let F : Finset ι → Set X := fun a => ⋂ i ∈ a, V i
  have hFn (a : Finset ι) : F a ∈ 𝓝 x :=
    (biInter_mem a.finite_toSet).mpr fun i _ => hxV i
  have hFc (a : Finset ι) : IsClosed (F a) := isClosed_biInter fun i _ => hVc i
  have hdir : Directed (· ⊇ ·) F := by
    intro a b
    refine ⟨a ∪ b, ?_, ?_⟩
    · intro y hy
      exact mem_iInter₂.mpr fun i hi => mem_iInter₂.mp hy i (Finset.mem_union_left b hi)
    · intro y hy
      exact mem_iInter₂.mpr fun i hi => mem_iInter₂.mp hy i (Finset.mem_union_right a hi)
  have hFi : ⋂ a, F a = {x} := by
    apply Subset.antisymm
    · intro y hy
      rw [← heq]
      apply mem_iInter.mpr
      intro i
      exact hVU i (mem_iInter₂.mp (mem_iInter.mp hy {i}) i (Finset.mem_singleton_self i))
    · rintro y (rfl : y = x)
      exact mem_iInter.mpr fun a => mem_of_mem_nhds (hFn a)
  have hB : IsLocalBase x (range F) := by
    refine ⟨?_, ?_⟩
    · rintro W ⟨a, rfl⟩
      exact hFn a
    · intro W hW
      have hW' : W ∈ 𝓝ˢ (⋂ a, F a) := by rwa [hFi, nhdsSet_singleton]
      obtain ⟨a, ha⟩ := exists_subset_nhds_of_isCompact' hdir
        (fun a => (hFc a).isCompact) hFc hW'
      exact ⟨F a, mem_range_self a, ha⟩
  exact hB.localCharacter_le.trans (mk_range_le.trans (cardinal_finset_le hκ hι))

end TopologyByExample.CardinalFunctions

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompactCountablyCompact
section _Consolidated_005

/-!
# Compact factors and countable compactness

Proper maps lift cluster points, so their inverse images preserve countable
compactness. Applying this to the projections gives the compact-factor product
theorem without any separation hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology
namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The inverse image of a countably compact set under a proper map is countably compact. -/
theorem isCountablyCompact_preimage_of_isProperMap {s : Set Y} (hs : IsCountablyCompact s)
    {f : X → Y} (hf : IsProperMap f) : IsCountablyCompact (f ⁻¹' s) := by
  intro l _ _ hl
  have hmap : map f l ≤ 𝓟 s := by
    rwa [map_le_iff_le_comap, comap_principal]
  obtain ⟨y, hy, hyc⟩ := hs hmap
  obtain ⟨x, hxy, hx⟩ := hf.clusterPt_of_mapClusterPt hyc
  exact ⟨x, show f x ∈ s from hxy.symm ▸ hy, hx⟩

/-- The product of a compact space and a countably compact space is countably compact. -/
theorem countablyCompactSpace_prod_of_compact_left
    [CompactSpace X] [CountablyCompactSpace Y] : CountablyCompactSpace (X × Y) := by
  apply isCountablyCompact_univ_iff.mp
  simpa using isCountablyCompact_preimage_of_isProperMap
    (X := X × Y) (Y := Y) CountablyCompactSpace.isCountablyCompact_univ
    isProperMap_snd_of_compactSpace

/-- The product of a countably compact space and a compact space is countably compact. -/
theorem countablyCompactSpace_prod_of_compact_right
    [CountablyCompactSpace X] [CompactSpace Y] : CountablyCompactSpace (X × Y) := by
  apply isCountablyCompact_univ_iff.mp
  simpa using isCountablyCompact_preimage_of_isProperMap
    (X := X × Y) (Y := X) CountablyCompactSpace.isCountablyCompact_univ
    isProperMap_fst_of_compactSpace

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CompactInterior
section _Consolidated_006

/-!
# Compact subsets with nonempty interior

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A single point suffices to witness the existence of a compact neighbourhood. -/
theorem not_nowhere_of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X] [Nonempty X] :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
  intro h
  exact (show (interior K).Nonempty from ⟨x, mem_interior_iff_mem_nhds.mpr hk⟩).ne_empty
    (h.out K hc)

/-- Only the empty space can satisfy both conditions. -/
theorem subsingleton_of_weaklyLocallyCompact_nowhere [WeaklyLocallyCompactSpace X]
    [NowhereLocallyCompactSpace X] : Subsingleton X :=
  ⟨fun x _ ↦ by
    have : Nonempty X := ⟨x⟩
    exact (not_nowhere_of_weaklyLocallyCompact (X := X) inferInstance).elim⟩

/-- A countable compact cover by closed sets must have a member with nonempty
interior if the space is of second category. -/
theorem meagre_of_sigmaCompact_kc_nowhere [SigmaCompactSpace X] [KCSpace X]
    [NowhereLocallyCompactSpace X] : IsMeagre (univ : Set X) := by
  rw [← iUnion_compactCovering]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hc := isCompact_compactCovering X n
  rw [IsNowhereDense, (KCSpace.isClosed_of_isCompact _ hc).closure_eq]
  exact NowhereLocallyCompactSpace.out _ hc

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CompactLimits
section _Consolidated_007

/-!
# Connected intersections of nested compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CompactLimits

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

/-- A decreasing intersection of closed compact preconnected sets is preconnected. -/
theorem isPreconnected_iInter (K : ℕ → Set X) (hmono : Antitone K)
    (hcompact : ∀ n, IsCompact (K n)) (hclosed : ∀ n, IsClosed (K n))
    (hconnected : ∀ n, IsPreconnected (K n)) : IsPreconnected (⋂ n, K n) := by
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed
    (isClosed_iInter hclosed)).mpr
  intro A B hA hB hcover hdisjoint
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hdisjoint
  have hKU : (⋂ n, K n) ⊆ U ∪ V := hcover.trans (union_subset_union hAU hBV)
  obtain ⟨n, hn⟩ := exists_subset_nhds_of_isCompact' hmono.directed_ge hcompact
    hclosed ((hU.union hV).mem_nhdsSet.mpr hKU)
  have hsides : K n ⊆ U ∨ K n ⊆ V :=
    isPreconnected_iff_subset_of_disjoint.mp (hconnected n) U V hU hV hn
      (by rw [hUV.inter_eq, inter_empty])
  rcases hsides with hside | hside
  · left
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact hxA
    · exact (hUV.notMem_of_mem_left (hside (mem_iInter.mp hx n)) (hBV hxB)).elim
  · right
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact (hUV.notMem_of_mem_left (hAU hxA) (hside (mem_iInter.mp hx n))).elim
    · exact hxB

/-- A decreasing sequence of nonempty closed compact connected sets has connected intersection. -/
theorem isConnected_iInter (K : ℕ → Set X) (hmono : Antitone K)
    (hcompact : ∀ n, IsCompact (K n)) (hclosed : ∀ n, IsClosed (K n))
    (hconnected : ∀ n, IsConnected (K n)) : IsConnected (⋂ n, K n) :=
  ⟨IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    hmono.directed_ge (fun n ↦ (hconnected n).nonempty) hcompact hclosed,
   isPreconnected_iInter K hmono hcompact hclosed (fun n ↦ (hconnected n).isPreconnected)⟩

end TopologyByExample.CompactLimits

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CompactMinimalTrace
section _Consolidated_008

/-!
# Minimal points and limiting basic-open traces in a compact subspace

A minimal point has finite witnesses to each basic open containing it. Such
witnesses also ensure that a stabilising pattern of membership in basic opens
is realised by a cluster point of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] {K : Set X} {b : ℕ → Set X}

/-- Each point of a compact T₀ subspace has a minimal point below it. -/
theorem exists_minimal_below [T0Space X] (hK : IsCompact K) {x : X} (hx : x ∈ K) :
    ∃ y ∈ K, SpecLE y x ∧ ∀ z ∈ K, SpecLE z y → z = y := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let a : K := ⟨x, hx⟩
  obtain ⟨y, hy, hc⟩ := (isClosed_closure (s := ({a} : Set K))).exists_closed_singleton
    ⟨a, subset_closure (mem_singleton a)⟩
  refine ⟨y, y.property, specLE_iff_specializes.mpr
    (IsInducing.subtypeVal.specializes_iff.mpr (specializes_iff_mem_closure.mpr hy)), ?_⟩
  intro z hz hzy
  have h : y ⤳ (⟨z, hz⟩ : K) :=
    IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp hzy)
  exact congrArg Subtype.val (show (⟨z, hz⟩ : K) = y from
    closure_minimal Subset.rfl hc (specializes_iff_mem_closure.mp h))

/-- A cluster point realises the stabilised membership pattern if each eventual
membership has a finite cover of its complement by eventually avoided opens. -/
theorem exists_limit_trace (hK : IsCompact K) (hb : IsTopologicalBasis (range b))
    {y : ℕ → X} (hy : ∀ n, y n ∈ K)
    (hst : ∀ i, (∀ᶠ n in atTop, y n ∈ b i) ∨ (∀ᶠ n in atTop, y n ∉ b i))
    (hc : ∀ i, (∀ᶠ n in atTop, y n ∈ b i) →
      ∃ s : Finset ℕ, K \ b i ⊆ ⋃ j ∈ s, b j ∧ ∀ j ∈ s, ∀ᶠ n in atTop, y n ∉ b j) :
    ∃ z ∈ K, ∀ i, z ∈ b i ↔ ∀ᶠ n in atTop, y n ∈ b i := by
  obtain ⟨z, hz, hcl⟩ := hK.exists_mapClusterPt_of_frequently
    (show ∃ᶠ n in atTop, y n ∈ K from (Eventually.of_forall hy).frequently)
  have hf (i : ℕ) (hi : z ∈ b i) : ∃ᶠ n in atTop, y n ∈ b i :=
    mapClusterPt_iff_frequently.mp hcl _ ((hb.isOpen (mem_range_self i)).mem_nhds hi)
  refine ⟨z, hz, fun i ↦ ⟨fun hi ↦ (hst i).resolve_right (hf i hi), fun hi ↦ ?_⟩⟩
  by_contra hzi
  obtain ⟨s, hcov, hav⟩ := hc i hi
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov ⟨hz, hzi⟩)
  exact hf j hzj (hav j hj)

/-- The complement of a basic open containing a minimal point of a compact set
has a finite basic cover relative to the compact set avoiding that point. -/
theorem minimal_finite_cover (hK : IsCompact K) (hb : IsTopologicalBasis (range b))
    {y : X} (hmin : ∀ z ∈ K, SpecLE z y → z = y) {i : ℕ} (hi : y ∈ b i) :
    ∃ s : Finset ℕ, K \ b i ⊆ ⋃ j ∈ s, b j ∧ ∀ j ∈ s, y ∉ b j := by
  have hcov : K \ b i ⊆ ⋃ j ∈ {j | y ∉ b j}, b j := by
    rintro z ⟨hz, hzi⟩
    have hn : ¬SpecLE z y := fun h ↦ hzi ((hmin z hz h).symm ▸ hi)
    rw [specLE_iff_forall_isOpen] at hn
    push Not at hn
    obtain ⟨U, ho, hzu, hyu⟩ := hn
    obtain ⟨_, ⟨j, rfl⟩, hzj, hju⟩ := hb.exists_subset_of_mem_open hzu ho
    exact mem_iUnion₂.mpr ⟨j, fun hyj ↦ hyu (hju hyj), hzj⟩
  obtain ⟨s, hs, hfin, hsub⟩ := (hK.diff (hb.isOpen (mem_range_self i))).elim_finite_subcover_image
    (fun j _ ↦ hb.isOpen (mem_range_self j)) hcov
  exact ⟨hfin.toFinset, by simpa using hsub, fun _ hj ↦ hs (hfin.mem_toFinset.mp hj)⟩

end TopologyByExample.SecondScott

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CompactPrefixes
section _Consolidated_009

/-!
# Uniform finite prefixes around compact sets

Finite products of Cantor spaces have a basis obtained by fixing a common
finite prefix in every coordinate. Compactness makes this depth uniform
around any compact subset of an open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

variable {ι : Type*} [Finite ι]

/-- A common-depth prefix neighbourhood in a finite power of Cantor space. -/
def prefixBox (x : ι → ℕ → Bool) (n : ℕ) : Set (ι → ℕ → Bool) :=
  {y | ∀ i, ∀ k < n, y i k = x i k}

/-- Common-prefix neighbourhoods are open. -/
theorem isOpen_prefixBox (x : ι → ℕ → Bool) (n : ℕ) : IsOpen (prefixBox x n) := by
  have he : prefixBox x n = ⋂ i, (fun y : ι → ℕ → Bool ↦ y i) ⁻¹'
      PiNat.cylinder (x i) n := by
    ext y
    simp only [prefixBox, mem_ofPred_eq, mem_iInter, mem_preimage]
    rfl
  rw [he]
  exact isOpen_iInter_of_finite fun i ↦
    (PiNat.isOpen_cylinder (fun _ ↦ Bool) (x i) n).preimage (continuous_apply i)

/-- Every open neighbourhood in a finite Cantor power contains a common-prefix neighbourhood. -/
theorem exists_prefixBox_subset {x : ι → ℕ → Bool} {U : Set (ι → ℕ → Bool)}
    (hU : IsOpen U) (hx : x ∈ U) : ∃ n, prefixBox x n ⊆ U := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  obtain ⟨V, hV, hVU⟩ := isOpen_pi_iff'.mp hU x hx
  have hi (i : ι) : ∃ n, PiNat.cylinder (x i) n ⊆ V i := by
    obtain ⟨_, ⟨z, n, rfl⟩, hxz, hzV⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open
        (hV i).2 (hV i).1
    refine ⟨n, fun y hy ↦ hzV ?_⟩
    intro k hk
    exact (hy k hk).trans (hxz k hk)
  choose N hN using hi
  refine ⟨Finset.univ.sup N, ?_⟩
  intro y hy
  apply hVU
  intro i _
  apply hN i
  intro k hk
  exact hy i k (hk.trans_le (Finset.le_sup (Finset.mem_univ i)))

/-- A compact set in an open set has one prefix depth which works at every point. -/
theorem IsCompact.exists_uniform_prefix {K U : Set (ι → ℕ → Bool)}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ n, ∀ x ∈ K, prefixBox x n ⊆ U := by
  classical
  choose N hN using fun x : K ↦ exists_prefixBox_subset hU (hKU x.property)
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun x : K ↦ prefixBox x.val (N x))
    (fun x ↦ isOpen_prefixBox x.val _) (by
      intro x hx
      exact mem_iUnion.mpr ⟨⟨x, hx⟩, fun _ _ _ ↦ rfl⟩)
  refine ⟨F.sup N, ?_⟩
  intro x hx y hy
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hF hx)
  apply hN z
  intro i k hk
  exact (hy i k (hk.trans_le (Finset.le_sup hz))).trans (hxz i k hk)

end TopologyByExample.ScaleSets

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CompactRadialSeqCompact
section _Consolidated_010

/-!
# Compact radial spaces are sequentially compact

Let `X` be compact and radial, and let `u` be a sequence in `X`. By compactness `u` has a cluster
point `x`.

* If infinitely many terms `u n` specialise to `x` (every open set containing `x` contains them),
  these terms form a subsequence converging to `x`.
* Otherwise choose `N` beyond all such indices. The point `x` is in the closure of the countable set
  `A = {u n | n ≥ N}`, so by radiality some well-ordered `S ⊆ A` converges to `x`. The set `S` has
  no greatest element: if `s` were greatest, `s` would lie in every neighbourhood of `x`, that is,
  `s = u n` with `n ≥ N` would specialise to `x`. Since `S` is countable, its order has a cofinal
  sequence `e`, which converges to `x`. Writing `e k = u (n k)`, the indices `n k` tend to infinity
  (eventually `e k` exceeds each of the finitely many values `u m` with `m < M`), so a subsequence
  of `n` is strictly increasing, giving a subsequence of `u` converging to `x`.

No separation axiom is used.

The declarations are in the namespace `TopologyByExample.CompactRadialSeqCompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompactRadialSeqCompact

variable {X : Type*} [TopologicalSpace X]

/-- A compact radial space is sequentially compact. -/
theorem seqCompactSpace [CompactSpace X] [RadialSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := isCompact_univ (f := map u atTop) (le_principal_iff.2 univ_mem)
  refine ⟨x, mem_univ x, ?_⟩
  by_cases hinf : {n | u n ⤳ x}.Infinite
  · refine ⟨Nat.nth (fun n ↦ u n ⤳ x), Nat.nth_strictMono hinf, ?_⟩
    refine tendsto_nhds.2 fun U hU hxU ↦ Eventually.of_forall fun k ↦ ?_
    exact (Nat.nth_mem_of_infinite hinf k).mem_open hU hxU
  obtain ⟨M, hM⟩ := (not_infinite.1 hinf).bddAbove
  set N := M + 1
  have hN : ∀ n, N ≤ n → ¬u n ⤳ x := fun n hn h ↦ by
    have := hM h
    omega
  have hxA : x ∈ closure (u '' Ici N) := hx.mem_closure_of_mem _ (image_mem_map (Ici_mem_atTop N))
  obtain ⟨S, hne, lo, wf, hSA, hS⟩ := RadialSpace.out _ x hxA
  have hSc : Countable S := (((to_countable (Ici N)).image u).mono hSA).to_subtype
  have hnomax : NoMaxOrder S := by
    refine ⟨fun s ↦ ?_⟩
    by_contra! htop
    have htop' : IsTop s := fun t ↦ htop t
    obtain ⟨n, hn, hns⟩ := hSA s.property
    refine hN n hn (specializes_iff_forall_open.2 fun U hU hxU ↦ ?_)
    have h := hS (hU.mem_nhds hxU)
    rw [htop'.atTop_eq, mem_map, mem_principal] at h
    rw [hns]
    exact h (mem_Ici.2 le_rfl)
  obtain ⟨e, he⟩ := Filter.exists_seq_tendsto (atTop : Filter S)
  choose n hnN hnu using fun k ↦ hSA (e k).property
  have hn : Tendsto n atTop atTop := by
    refine tendsto_atTop.2 fun M ↦ ?_
    have hall : ∀ᶠ k in atTop, ∀ m ∈ Iio M, ∀ h : u m ∈ S, (⟨u m, h⟩ : S) < e k := by
      refine (eventually_all_finite (finite_Iio M)).2 fun m _ ↦ ?_
      by_cases h : u m ∈ S
      · obtain ⟨t, ht⟩ := exists_gt (⟨u m, h⟩ : S)
        filter_upwards [he.eventually_ge_atTop t] with k hk
        exact fun _ ↦ ht.trans_le hk
      · exact Eventually.of_forall fun _ h' ↦ absurd h' h
    filter_upwards [hall] with k hk
    by_contra hlt
    push Not at hlt
    have h := hk (n k) hlt (by rw [hnu k]; exact (e k).property)
    have heq : (⟨u (n k), by rw [hnu k]; exact (e k).property⟩ : S) = e k := Subtype.ext (hnu k)
    exact lt_irrefl _ (heq ▸ h)
  obtain ⟨φ, hφ, hnφ⟩ := strictMono_subseq_of_tendsto_atTop hn
  refine ⟨n ∘ φ, hnφ, ?_⟩
  have h : u ∘ (n ∘ φ) = Subtype.val ∘ e ∘ φ := funext fun k ↦ hnu (φ k)
  rw [h]
  exact hS.comp (he.comp hφ.tendsto_atTop)

end TopologyByExample.CompactRadialSeqCompact

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CompactSequence
section _Consolidated_011

/-!
# A convergent sequence of compact open pieces

The one-point compactification of a countable topological sum of compact spaces
has a neighbourhood basis at infinity obtained by discarding finitely many initial
summands. These neighbourhoods are compact and clopen.
This is the local extension used at each Nyikos successor block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.CompactSequence

variable (X : ℕ → Type*) [∀ n, TopologicalSpace (X n)]

/-- The union of the first finitely many summands. -/
def head (m : ℕ) : Set (Σ n, X n) := {x | x.1 < m}

/-- Each finite initial union is compact. -/
theorem isCompact_head [∀ n, CompactSpace (X n)] (m : ℕ) : IsCompact (head X m) := by
  have he : head X m = (Iio m).sigma (fun n ↦ (univ : Set (X n))) := by
    ext x
    simp [head]
  rw [he]
  exact Set.isCompact_sigma (Set.toFinite (Iio m)) (fun _ _ ↦ isCompact_univ)

/-- Finite initial unions of summands are clopen. -/
theorem isClopen_head (m : ℕ) : IsClopen (head X m) := by
  constructor
  · apply isClosed_sigma_iff.2
    intro n
    by_cases hn : n < m <;> simp [head, hn]
  · apply isOpen_sigma_iff.2
    intro n
    by_cases hn : n < m <;> simp [head, hn]

/-- A tail neighbourhood including the new point at infinity. -/
def tail (m : ℕ) : Set (OnePoint (Σ n, X n)) :=
  ((↑) '' head X m)ᶜ

omit [∀ n, TopologicalSpace (X n)] in
/-- Every tail contains infinity. -/
theorem infty_mem_tail (m : ℕ) : (∞ : OnePoint (Σ n, X n)) ∈ tail X m :=
  OnePoint.infty_notMem_image_coe

omit [∀ n, TopologicalSpace (X n)] in
/-- A point of an old summand belongs to the tail exactly when its index is large enough. -/
theorem coe_mem_tail (m : ℕ) (x : Σ n, X n) :
    (x : OnePoint (Σ n, X n)) ∈ tail X m ↔ m ≤ x.1 := by
  simp [tail, head]

/-- Every tail is clopen. -/
theorem isClopen_tail [∀ n, CompactSpace (X n)] (m : ℕ) : IsClopen (tail X m) :=
  ⟨(OnePoint.isOpen_image_coe.2 (isClopen_head X m).isOpen).isClosed_compl,
    OnePoint.isOpen_compl_image_coe.2 ⟨(isClopen_head X m).isClosed, isCompact_head X m⟩⟩

/-- Every tail is compact. -/
theorem isCompact_tail [∀ n, CompactSpace (X n)] (m : ℕ) : IsCompact (tail X m) :=
  (isClopen_tail X m).isClosed.isCompact

/-- Compact subsets of the sum lie in a finite initial union of summands. -/
theorem exists_head_superset {K : Set (Σ n, X n)} (hK : IsCompact K) :
    ∃ m, K ⊆ head X m := by
  obtain ⟨s, t, hs, _, he⟩ := hK.sigma_exists_finite_sigma_eq K
  obtain ⟨m, hm⟩ := hs.bddAbove
  refine ⟨m + 1, ?_⟩
  rintro x hx
  rw [← he] at hx
  exact Nat.lt_succ_of_le (hm hx.1)

/-- The compact-open tails form a countable neighbourhood basis at infinity. -/
theorem hasBasis_nhds_infty [∀ n, CompactSpace (X n)] :
    (𝓝 (∞ : OnePoint (Σ n, X n))).HasBasis (fun _ : ℕ ↦ True) (tail X) := by
  apply OnePoint.hasBasis_nhds_infty.to_hasBasis
  · intro K hK
    obtain ⟨m, hm⟩ := exists_head_superset X hK.2
    refine ⟨m, trivial, ?_⟩
    rw [← OnePoint.compl_image_coe]
    exact compl_subset_compl.2 (image_mono hm)
  · intro m _
    refine ⟨head X m, ⟨(isClopen_head X m).isClosed, isCompact_head X m⟩, ?_⟩
    rw [← OnePoint.compl_image_coe]
    exact Subset.rfl

/-- Compact first-countable summands give a first-countable compactified sequence. -/
theorem firstCountableTopology [∀ n, CompactSpace (X n)]
    [∀ n, FirstCountableTopology (X n)] : FirstCountableTopology (OnePoint (Σ n, X n)) := by
  constructor
  intro z
  induction z using OnePoint.rec with
  | infty => exact (hasBasis_nhds_infty X).isCountablyGenerated
  | coe z =>
    rw [OnePoint.nhds_coe_eq, Sigma.nhds_mk]
    infer_instance

end TopologyByExample.CompactSequence

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CompactStrongTransitivity
section _Consolidated_012

/-!
# Strong two-homogeneity in compact connected spaces

Order points by separation from a fixed point. Compactness bounds each chain, and a
maximal point has preconnected complement. In a strongly locally homogeneous Hausdorff
space this lets us move the second point of a pair while keeping the first fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]

/-- In a nontrivial compact preconnected space there is a point other than any prescribed
point whose removal leaves a preconnected space. -/
theorem exists_ne_preconnected_compl [CompactSpace X] [Nontrivial X] (a : X) :
    ∃ x : X, x ≠ a ∧ IsPreconnected ({x}ᶜ : Set X) := by
  let C (x : X) := connectedComponentIn ({x}ᶜ : Set X) a
  let R (x y : X) := y ∉ C x
  have refl (x : X) : R x x := fun h ↦ connectedComponentIn_subset _ _ h rfl
  have bot (x : X) : R a x := by
    simp [R, C, connectedComponentIn_eq_empty (show a ∉ ({a}ᶜ : Set X) by simp)]
  -- Beyond y, even the closure of the upper cone avoids the component of a at x.
  have step {x y : X} (hxy : R x y) (hne : x ≠ y) :
      closure (C y)ᶜ ⊆ (C x)ᶜ ∧ ¬ R y x := by
    let D := connectedComponentIn ({x}ᶜ : Set X) y
    have hy : y ∈ D := mem_connectedComponentIn hne.symm
    have ha : a ∈ Dᶜ := by
      intro h
      have he : D = C x := connectedComponentIn_eq h
      exact hxy (he ▸ hy)
    have hD : Dᶜ ⊆ C y :=
      (isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton
        (show y ∉ ({x} : Set X) from hne.symm)).subset_connectedComponentIn ha
          (fun z hz h ↦ hz ((show z = y from h).symm ▸ hy))
    refine ⟨?_, fun h ↦ h (hD (fun hx ↦ connectedComponentIn_subset _ _ hx rfl))⟩
    have hs : (C y)ᶜ ⊆ D := compl_subset_comm.mp hD
    intro z hz hza
    have hzx := connectedComponentIn_subset _ _ hza
    have hconn : IsPreconnected (insert z D) :=
      isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
        (insert_subset (closure_mono hs hz) subset_closure)
    have hzD : z ∈ D :=
      hconn.subset_connectedComponentIn (mem_insert_of_mem _ hy)
        (insert_subset hzx (connectedComponentIn_subset _ _)) (mem_insert _ _)
    have he : D = C x := (connectedComponentIn_eq hzD).trans (connectedComponentIn_eq hza).symm
    exact hxy (he ▸ hy)
  have trans : ∀ {x y z : X}, R x y → R y z → R x z := by
    intro x y z hxy hyz
    by_cases he : x = y
    · exact he.symm ▸ hyz
    exact (step hxy he).1 (subset_closure hyz)
  have bound (c : Set X) (hc : IsChain R c) (hne : c.Nonempty) :
      ∃ b, ∀ x ∈ c, R x b := by
    by_cases h : ∃ b ∈ c, ∀ x ∈ c, R x b
    · obtain ⟨b, _, hb⟩ := h
      exact ⟨b, hb⟩
    push Not at h
    let F (x : c) := closure (C x.val)ᶜ
    have hd : Directed (· ⊇ ·) F := by
      intro x y
      by_cases he : x.val = y.val
      · exact ⟨x, subset_rfl, (Subtype.ext he : x = y) ▸ subset_rfl⟩
      rcases hc x.property y.property he with hxy | hyx
      · exact ⟨y, (step hxy he).1.trans subset_closure, subset_rfl⟩
      · exact ⟨x, subset_rfl, (step hyx (Ne.symm he)).1.trans subset_closure⟩
    have : Nonempty c := hne.to_subtype
    obtain ⟨b, hb⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F hd
      (fun x ↦ ⟨x.val, subset_closure (refl x.val)⟩)
      (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
    refine ⟨b, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hn⟩ := h x hx
    have hne' : x ≠ y := fun he ↦ hn (he ▸ refl x)
    exact (step ((hc hx hy hne').resolve_right hn) hne').1 (mem_iInter.mp hb ⟨y, hy⟩)
  obtain ⟨m, hm⟩ := exists_maximal_of_nonempty_chains_bounded bound trans
  have hma : m ≠ a := by
    rintro rfl
    obtain ⟨x, hx⟩ := exists_ne m
    exact (step (bot x) hx.symm).2 (hm x (bot x))
  have he : C m = ({m}ᶜ : Set X) := by
    refine (connectedComponentIn_subset _ _).antisymm fun x hx ↦ ?_
    by_contra hn
    exact (step hn (show x ≠ m from hx).symm).2 (hm x hn)
  exact ⟨m, hma, he ▸ (show IsPreconnected (C m) from isPreconnected_connectedComponentIn)⟩

/-- A compact connected Hausdorff strongly locally homogeneous space is strongly
two-homogeneous. -/
theorem stronglyTwoHomogeneous_of_compact [CompactSpace X] [T2Space X]
    [StronglyLocallyHomogeneousSpace X] : StronglyTwoHomogeneousSpace X := by
  cases subsingleton_or_nontrivial X with
  | inl h => exact ⟨fun _ _ _ _ hn _ ↦ (hn (h.elim _ _)).elim⟩
  | inr h =>
    obtain ⟨x, _, hx⟩ := exists_ne_preconnected_compl (Classical.arbitrary X)
    exact stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous hx

end TopologyByExample.HomeoGroups

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.CompactBihomogeneity
section _Consolidated_013

/-!
# Bihomogeneity of compact homogeneous strongly locally homogeneous spaces

Separate distinct components by a clopen set. Within one component, remove the
target point and move the second point by a homeomorphism supported in the
punctured component, which is open and preconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
open TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem maps_component (f : X ≃ₜ X) {x y z : X} (h : f x = y)
    (hz : z ∈ connectedComponent x) : f z ∈ connectedComponent y := by
  rw [← h]
  exact f.continuous.image_connectedComponent_subset x (mem_image_of_mem f hz)

/-- In a locally bumpable T₁ space each punctured component is open. -/
theorem isOpen_punctured_component [T1Space X] (hb : LocalBump X) (y : X) :
    IsOpen (connectedComponent y \ {y}) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, ho, hxV, hV, hm⟩ := hb x {y}ᶜ isOpen_compl_singleton hx.2
  refine ⟨V, fun z hz ↦ ⟨?_, hV hz⟩, ho, hxV⟩
  obtain ⟨f, rfl, hf⟩ := hm z hz
  exact maps_component f (hf y (by simp)) hx.1

/-- Puncturing a nontrivial component of a compact homogeneous space at any point
leaves it preconnected. -/
theorem isPreconnected_punctured_component [CompactSpace X] [HomogeneousSpace X]
    {x y : X} (hx : x ∈ connectedComponent y) (hne : x ≠ y) :
    IsPreconnected (connectedComponent y \ {y}) := by
  let C := connectedComponent y
  let a : C := ⟨y, mem_connectedComponent⟩
  have : Nontrivial C := ⟨⟨⟨x, hx⟩, a, fun h ↦ hne (congrArg Subtype.val h)⟩⟩
  have : PreconnectedSpace C := Subtype.preconnectedSpace isPreconnected_connectedComponent
  have : CompactSpace C := isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  obtain ⟨p, _, hp⟩ := exists_ne_preconnected_compl a
  obtain ⟨g, hg⟩ := HomogeneousSpace.out p.val y
  have him : (g ∘ Subtype.val) '' ({p}ᶜ : Set C) = connectedComponent y \ {y} := by
    ext z
    constructor
    · rintro ⟨v, hv, rfl⟩
      have hvC : v.val ∈ connectedComponent p.val := by
        rw [← connectedComponent_eq p.property]
        exact v.property
      exact ⟨maps_component g hg hvC, fun he ↦ hv (Subtype.ext
        (g.injective ((show g v.val = y from he).trans hg.symm)))⟩
    · rintro ⟨hz, hne'⟩
      have hzC : g.symm z ∈ C := by
        change g.symm z ∈ connectedComponent y
        rw [connectedComponent_eq p.property]
        exact maps_component g.symm (g.symm_apply_eq.mpr hg.symm) hz
      refine ⟨⟨g.symm z, hzC⟩, fun he ↦ hne' ?_, g.apply_symm_apply z⟩
      exact (g.symm_apply_eq.mp (congrArg Subtype.val he)).trans hg
  rw [← him]
  exact hp.image _ (g.continuous.comp continuous_subtypeVal).continuousOn

/-- A compact Hausdorff homogeneous strongly locally homogeneous space is bihomogeneous. -/
theorem bihomogeneous_of_compact_homogeneous_stronglyLocallyHomogeneous
    [CompactSpace X] [T2Space X] [HomogeneousSpace X] [StronglyLocallyHomogeneousSpace X] :
    BihomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases hne : x = y
  · exact ⟨Homeomorph.refl X, hne, hne.symm⟩
  obtain ⟨f, hf⟩ := HomogeneousSpace.out x y
  by_cases hx : x ∈ connectedComponent y
  · have hb : LocalBump X := localBump_of_stronglyLocallyHomogeneous
    have hy : y ∈ connectedComponent x := by
      rw [← connectedComponent_eq hx]
      exact mem_connectedComponent
    have hfy : f y ≠ y := fun h ↦ hne (f.injective (hf.trans h.symm))
    obtain ⟨g, hg, hfix⟩ := exists_supported_of_isPreconnected hb
      (isOpen_punctured_component hb y) (isPreconnected_punctured_component hx hne)
      ⟨maps_component f hf hy, hfy⟩ ⟨hx, hne⟩
    exact ⟨f.trans g, by simpa [hf] using hfix y (by simp), hg⟩
  · rw [connectedComponent_eq_iInter_isClopen, mem_iInter] at hx
    push Not at hx
    obtain ⟨⟨U, hU, hy⟩, hxU⟩ := hx
    let A := Uᶜ ∩ f ⁻¹' U
    have hA : IsClopen A := hU.compl.inter (hU.preimage f.continuous)
    have hxA : x ∈ A := ⟨hxU, by simpa [hf] using hy⟩
    have hd : ∀ z ∈ A, f z ∉ A := fun _ hz he ↦ he.1 hz.2
    let k := clopenSwap f A hA hd
    have hk : k x = y := (clopenSwap_apply_of_mem _ _ _ _ hxA).trans hf
    exact ⟨k, hk, by rw [← hk]; exact k.symm_apply_apply x⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.CompactTightPiWeight
section _Consolidated_014

/-!
# The Arhangel'skiĭ–Šapirovskiĭ bound `|X| ≤ 2^{L(X) t(X) ψ(X)}`

We prove `EncyclopediaAndHandbook.ArhangelskiiLindelofTightnessPseudocharBound`: every Hausdorff
space `X` satisfies `|X| ≤ 2 ^ max L(X) (max t(X) ψ(X))`, where `L`, `t`, `ψ` are the Lindelöf
degree, tightness and pseudocharacter of `X` (with no `+ ℵ₀` in their definitions). This is a
published theorem (Juhász, *Cardinal Functions in Topology — Ten Years Later*, 2.27), due to
Arhangel'skiĭ for regular spaces and Šapirovskiĭ for Hausdorff spaces.

## Proof

Finite Hausdorff spaces are discrete, and a finite set `F` of points of a `T₁` space forces
`L(X) ≥ |F|`; so `|X| ≤ L(X)` for finite `X`, and `κ = max L (max t ψ)` is infinite otherwise.
For infinite `κ` we follow the closed-pseudocharacter route:

1. Every point `x` has a family `P x i` (`i` in a fixed index type of size `κ`) of open
   neighbourhoods whose closures meet in `{x}`: separate `x` from the points outside each member
   of a pseudobase at `x`, and use the Lindelöf degree of the complement.
2. If `|B| ≤ κ`, the map `x ↦ (i ↦ B ∩ P x i)` is injective on `closure B`, so
   `|closure B| ≤ (2^κ)^κ = 2^κ`; by tightness, `|closure A| ≤ 2^κ` whenever `|A| ≤ 2^κ`.
3. Closing off along the well-order of type `κ⁺`: each stage is the closure of the previous
   stages together with a point outside `⋃_{(x, i) ∈ T} P x i` for each family `T` of size at most
   `κ` with centres in the previous stages whose union is not everything. Regularity of `κ⁺`
   makes the union `H` of the stages closed, and `|H| ≤ 2^κ`. If some `q ∉ H`, covering `H` by
   neighbourhoods `P x i` avoiding `q` and taking `κ` of them gives a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0521

universe u

/-! ### Cardinal arithmetic -/

/-- A union of `#ι` sets of size at most `c` has size at most `#ι * c`. -/
theorem mk_iUnion_le_of_le {ι α : Type u} (f : ι → Set α) {c : Cardinal.{u}}
    (hc : ∀ i, #(f i) ≤ c) : #(⋃ i, f i) ≤ #ι * c :=
  mk_iUnion_le_sum_mk.trans <| (sum_le_sum _ _ hc).trans_eq <| by
    rw [sum_const, lift_id, lift_id]

/-- For infinite `κ`, `(2 ^ κ) ^ κ = 2 ^ κ`. -/
theorem two_pow_pow_self {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) : ((2 : Cardinal) ^ κ) ^ κ = 2 ^ κ := by
  rw [← power_mul, mul_eq_self hκ]

/-- For infinite `κ`, `2 ^ κ * 2 ^ κ = 2 ^ κ`. -/
theorem two_pow_mul_self {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    (2 : Cardinal) ^ κ * 2 ^ κ = 2 ^ κ :=
  mul_eq_self (hκ.trans (cantor κ).le)

/-- The subsets of size at most `κ` of a set of size at most `2 ^ κ` number at most `2 ^ κ`. -/
theorem mk_smallSubsets_le {α : Type u} {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) {S : Set α}
    (hS : #S ≤ 2 ^ κ) : #{T : Set α // T ⊆ S ∧ #T ≤ κ} ≤ 2 ^ κ := by
  have hpre : ∀ T : {T : Set α // T ⊆ S ∧ #T ≤ κ}, #(((↑) : S → α) ⁻¹' T.val) ≤ κ := fun T ↦ by
    rw [mk_preimage_of_injective_of_subset_range _ _ Subtype.val_injective
      (by rw [Subtype.range_coe]; exact T.property.1)]
    exact T.property.2
  let g : {T : Set α // T ⊆ S ∧ #T ≤ κ} → {t : Set S // #t ≤ κ} := fun T ↦ ⟨_, hpre T⟩
  have hg : Injective g := by
    rintro ⟨T, hT, _⟩ ⟨T', hT', _⟩ h
    have h' := congrArg (fun t : {t : Set S // #t ≤ κ} ↦ ((↑) : S → α) '' t.val) h
    simp only [g, Subtype.image_preimage_coe, inter_eq_right.2 hT, inter_eq_right.2 hT'] at h'
    exact Subtype.ext h'
  calc #{T : Set α // T ⊆ S ∧ #T ≤ κ} ≤ #{t : Set S // #t ≤ κ} := mk_le_of_injective hg
    _ ≤ max #S ℵ₀ ^ κ := mk_bounded_set_le _ _
    _ ≤ (2 ^ κ) ^ κ := power_le_power_right (max_le hS (hκ.trans (cantor κ).le))
    _ = 2 ^ κ := two_pow_pow_self hκ

/-! ### The core argument -/

section Core

variable {X : Type u} [TopologicalSpace X]

/-- A Lindelöf-degree hypothesis for open covers by sets gives subcovers of indexed open covers
of closed sets. -/
theorem exists_subcover_of_isClosed {κ : Cardinal.{u}}
    (hL : ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ)
    {C : Set X} (hC : IsClosed C) {ι : Type u} (f : ι → Set X) (hf : ∀ i, IsOpen (f i))
    (hcov : C ⊆ ⋃ i, f i) : ∃ s : Set ι, #s ≤ κ ∧ C ⊆ ⋃ i ∈ s, f i := by
  classical
  let g : Option ι → Set X := fun o ↦ o.elim Cᶜ f
  have hg : ∀ o, IsOpen (g o) := by
    rintro (_ | i)
    exacts [hC.isOpen_compl, hf i]
  have hU : ⋃₀ range g = univ := by
    rw [sUnion_range, eq_univ_iff_forall]
    intro z
    by_cases hz : z ∈ C
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hz)
      exact mem_iUnion.2 ⟨some i, hi⟩
    · exact mem_iUnion.2 ⟨none, hz⟩
  obtain ⟨𝒱, h𝒱, h𝒱κ, h𝒱U⟩ := hL (range g) (by rintro _ ⟨o, rfl⟩; exact hg o) hU
  choose idx hidx using fun V : 𝒱 ↦ h𝒱 V.property
  refine ⟨some ⁻¹' range idx, ?_, ?_⟩
  · calc #(some ⁻¹' range idx : Set ι) ≤ #(range idx) :=
          mk_preimage_of_injective _ _ (Option.some_injective ι)
      _ ≤ #𝒱 := mk_range_le
      _ ≤ κ := h𝒱κ
  · intro z hz
    obtain ⟨V, hV, hzV⟩ : z ∈ ⋃₀ 𝒱 := h𝒱U ▸ mem_univ z
    replace hzV : z ∈ g (idx ⟨V, hV⟩) := by rw [hidx]; exact hzV
    cases h : idx ⟨V, hV⟩ with
    | none =>
      rw [h] at hzV
      exact absurd hz hzV
    | some i =>
      rw [h] at hzV
      exact mem_iUnion₂.2 ⟨i, ⟨⟨V, hV⟩, h⟩, hzV⟩

/-- Closed pseudocharacter: in a Hausdorff space, every point `x` has a family of at most `κ`
open neighbourhoods, indexed by a fixed type of size `κ`, whose closures meet in `{x}`. -/
theorem exists_closedPseudobase [T2Space X] {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (hL : ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ)
    (hψ : ∀ x : X, ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 ≤ κ)
    {I : Type u} (hI : #I = κ) (x : X) :
    ∃ P : I → Set X, (∀ i, IsOpen (P i) ∧ x ∈ P i) ∧ ∀ z, z ≠ x → ∃ i, z ∉ closure (P i) := by
  classical
  obtain ⟨𝒰, h𝒰o, h𝒰x, h𝒰κ⟩ := hψ x
  have hxU : ∀ U ∈ 𝒰, x ∈ U := fun U hU ↦
    (show x ∈ ⋂₀ 𝒰 from h𝒰x.symm ▸ mem_singleton x) U hU
  have hsep : ∀ (U : 𝒰) (y : ((U : Set X)ᶜ : Set X)), ∃ P Q : Set X,
      IsOpen P ∧ IsOpen Q ∧ x ∈ P ∧ (y : X) ∈ Q ∧ Disjoint P Q := fun U y ↦
    t2_separation fun h ↦ y.property (h ▸ hxU U U.property)
  choose P Q hPo hQo hxP hyQ hPQ using hsep
  have hsub : ∀ U : 𝒰, ∃ s : Set ((U : Set X)ᶜ : Set X), #s ≤ κ ∧
      (U : Set X)ᶜ ⊆ ⋃ y ∈ s, Q U y := fun U ↦
    exists_subcover_of_isClosed hL (h𝒰o U U.property).isClosed_compl (Q U) (hQo U)
      fun z hz ↦ mem_iUnion.2 ⟨⟨z, hz⟩, hyQ U ⟨z, hz⟩⟩
  choose s hsκ hscov using hsub
  let J := Σ U : 𝒰, s U
  let P' : J → Set X := fun j ↦ P j.1 j.2.val
  have hJ : #J ≤ κ := by
    calc #J = sum fun U : 𝒰 ↦ #(s U) := mk_sigma _
      _ ≤ sum fun _ : 𝒰 ↦ κ := sum_le_sum _ _ hsκ
      _ = #𝒰 * κ := by rw [sum_const, lift_id, lift_id]
      _ ≤ κ * κ := mul_le_mul' h𝒰κ le_rfl
      _ = κ := mul_eq_self hκ
  have hP'sep : ∀ z, z ≠ x → ∃ j, z ∉ closure (P' j) := by
    intro z hz
    have hz' : z ∉ ⋂₀ 𝒰 := by rw [h𝒰x]; exact hz
    obtain ⟨U, hU, hzU⟩ : ∃ U ∈ 𝒰, z ∉ U := by
      by_contra! h
      exact hz' h
    obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 (hscov ⟨U, hU⟩ hzU)
    refine ⟨⟨⟨U, hU⟩, ⟨y, hy⟩⟩, fun hcl ↦ ?_⟩
    exact ((hPQ _ _).closure_left (hQo _ _)).ne_of_mem hcl hzy rfl
  rcases isEmpty_or_nonempty J with hJe | hJne
  · refine ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, mem_univ x⟩, fun z hz ↦ ?_⟩
    obtain ⟨j, -⟩ := hP'sep z hz
    exact (hJe.false j).elim
  · obtain ⟨e⟩ := (le_def J I).1 (hJ.trans hI.ge)
    have hσ : Surjective (invFun e) := invFun_surjective e.injective
    refine ⟨fun i ↦ P' (invFun e i), fun i ↦ ⟨hPo _ _, hxP _ _⟩, fun z hz ↦ ?_⟩
    obtain ⟨j, hj⟩ := hP'sep z hz
    obtain ⟨i, hi⟩ := hσ j
    exact ⟨i, by simpa only [hi] using hj⟩

variable {κ : Cardinal.{u}} {I : Type u} {P : X → I → Set X}

/-- Closures of sets of size at most `κ` have size at most `2 ^ κ`. -/
theorem mk_closure_le_of_le (hκ : ℵ₀ ≤ κ) (hI : #I = κ) (hPo : ∀ x i, IsOpen (P x i))
    (hPx : ∀ x i, x ∈ P x i) (hPs : ∀ x z, z ≠ x → ∃ i, z ∉ closure (P x i))
    {B : Set X} (hB : #B ≤ κ) : #(closure B) ≤ 2 ^ κ := by
  let φ : closure B → I → Set B := fun x i ↦ {b | (b : X) ∈ P x i}
  have hφ : Injective φ := by
    intro x x' h
    by_contra hne
    obtain ⟨i, hi⟩ := hPs x x' fun h' ↦ hne (Subtype.ext h'.symm)
    apply hi
    have h1 : (x' : X) ∈ closure (P x' i ∩ B) := (hPo x' i).inter_closure ⟨hPx x' i, x'.property⟩
    refine closure_mono ?_ h1
    rintro z ⟨hz, hzB⟩
    have hz' : (⟨z, hzB⟩ : B) ∈ φ x' i := hz
    rw [← h] at hz'
    exact hz'
  calc #(closure B) ≤ #(I → Set B) := mk_le_of_injective hφ
    _ = (2 ^ #B) ^ #I := by rw [mk_arrow, mk_set, lift_id, lift_id]
    _ ≤ (2 ^ κ) ^ κ := by
      rw [hI]
      exact power_le_power_right (power_le_power_left two_ne_zero hB)
    _ = 2 ^ κ := two_pow_pow_self hκ

/-- Closures of sets of size at most `2 ^ κ` have size at most `2 ^ κ`. -/
theorem mk_closure_le (hκ : ℵ₀ ≤ κ) (hI : #I = κ) (hPo : ∀ x i, IsOpen (P x i))
    (hPx : ∀ x i, x ∈ P x i) (hPs : ∀ x z, z ≠ x → ∃ i, z ∉ closure (P x i))
    (hT : ∀ (A : Set X) (x : X), x ∈ closure A → ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B)
    {A : Set X} (hA : #A ≤ 2 ^ κ) : #(closure A) ≤ 2 ^ κ := by
  have hsub : closure A ⊆ ⋃ T : {T : Set X // T ⊆ A ∧ #T ≤ κ}, closure T.val := by
    intro x hx
    obtain ⟨B, hBA, hBκ, hxB⟩ := hT A x hx
    exact mem_iUnion.2 ⟨⟨B, hBA, hBκ⟩, hxB⟩
  calc #(closure A) ≤ #(⋃ T : {T : Set X // T ⊆ A ∧ #T ≤ κ}, closure T.val) :=
        mk_le_mk_of_subset hsub
    _ ≤ #{T : Set X // T ⊆ A ∧ #T ≤ κ} * 2 ^ κ :=
        mk_iUnion_le_of_le _ fun T ↦ mk_closure_le_of_le hκ hI hPo hPx hPs T.property.2
    _ ≤ 2 ^ κ * 2 ^ κ := mul_le_mul' (mk_smallSubsets_le hκ hA) le_rfl
    _ = 2 ^ κ := two_pow_mul_self hκ

/-- In the well-order of type `κ⁺`, every subset of size at most `κ` is strictly bounded. -/
theorem exists_strict_bound (hκ : ℵ₀ ≤ κ) (s : Set (Order.succ κ).ord.ToType) (hs : #s ≤ κ) :
    ∃ δ, ∀ b ∈ s, b < δ := by
  by_contra! h
  have hcof : IsCofinal s := fun a ↦ h a
  have h1 := Order.cof_le hcof
  rw [Ordinal.cof_toType, (isRegular_succ hκ).cof_ord] at h1
  exact (Order.lt_succ_iff.2 hs).not_ge h1

/-- Initial segments of the well-order of type `κ⁺` have size at most `κ`. -/
theorem mk_Iio_le (a : (Order.succ κ).ord.ToType) : #(Iio a) ≤ κ := by
  have hW : #(Order.succ κ).ord.ToType = Order.succ κ := by rw [mk_toType, card_ord]
  exact Order.lt_succ_iff.1 ((mk_Iio_lt a (by rw [hW, Ordinal.type_toType])).trans_eq hW)

/-- The core of the Arhangel'skiĭ–Šapirovskiĭ bound, for an infinite cardinal `κ` bounding the
Lindelöf degree, tightness and pseudocharacter of a Hausdorff space. -/
theorem card_le_two_pow_of [T2Space X] (hκ : ℵ₀ ≤ κ)
    (hL : ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ)
    (hT : ∀ (A : Set X) (x : X), x ∈ closure A → ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B)
    (hψ : ∀ x : X, ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 ≤ κ) :
    #X ≤ 2 ^ κ := by
  classical
  obtain ⟨I, hI⟩ : ∃ I : Type u, #I = κ := ⟨κ.out, mk_out κ⟩
  choose P hP hPs using exists_closedPseudobase hκ hL hψ hI
  have hPo : ∀ x i, IsOpen (P x i) := fun x i ↦ (hP x i).1
  have hPx : ∀ x i, x ∈ P x i := fun x i ↦ (hP x i).2
  have hcl : ∀ {A : Set X}, #A ≤ 2 ^ κ → #(closure A) ≤ 2 ^ κ := fun hA ↦
    mk_closure_le hκ hI hPo hPx hPs hT hA
  have hκ2 : κ ≤ 2 ^ κ := (cantor κ).le
  let pick : Set (X × I) → Set X := fun T ↦
    if h : (⋃ p ∈ T, P p.1 p.2) ≠ univ then {Classical.choose (nonempty_compl.2 h)} else ∅
  let step : Set X → Set X := fun S ↦
    closure (S ∪ ⋃ T : {T : Set (X × I) // T ⊆ S ×ˢ univ ∧ #T ≤ κ}, pick T.val)
  let W := (Order.succ κ).ord.ToType
  let F : W → Set X :=
    WellFounded.fix (wellFounded_lt (α := W)) fun α rec ↦ step (⋃ β : Iio α, rec β.val β.property)
  have hF_eq : ∀ α : W, F α = step (⋃ β : Iio α, F β.val) := fun α ↦ by
    dsimp only [F]
    rw [WellFounded.fix_eq]
  have hF_sub : ∀ α : W, (⋃ β : Iio α, F β.val) ⊆ F α := fun α ↦ by
    rw [hF_eq α]
    exact subset_union_left.trans subset_closure
  have hF_card : ∀ α : W, #(F α) ≤ 2 ^ κ := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hF_eq α]
      set S : Set X := ⋃ β : Iio α, F β.val
      have hS : #S ≤ 2 ^ κ :=
        calc #S ≤ #(Iio α) * 2 ^ κ := mk_iUnion_le_of_le _ fun β ↦ ih β.val β.property
          _ ≤ 2 ^ κ * 2 ^ κ := mul_le_mul' ((mk_Iio_le α).trans hκ2) le_rfl
          _ = 2 ^ κ := two_pow_mul_self hκ
      have hSI : #(S ×ˢ (univ : Set I)) ≤ 2 ^ κ := by
        rw [mk_congr (Equiv.Set.prod S univ), mk_prod, lift_id, lift_id, mk_univ, hI]
        calc #S * κ ≤ 2 ^ κ * 2 ^ κ := mul_le_mul' hS hκ2
          _ = 2 ^ κ := two_pow_mul_self hκ
      have hpick : ∀ T, #(pick T) ≤ 1 := fun T ↦ by
        dsimp only [pick]
        split_ifs <;> simp
      have hW : #(⋃ T : {T : Set (X × I) // T ⊆ S ×ˢ univ ∧ #T ≤ κ}, pick T.val) ≤ 2 ^ κ :=
        calc _ ≤ #{T : Set (X × I) // T ⊆ S ×ˢ univ ∧ #T ≤ κ} * 1 :=
              mk_iUnion_le_of_le _ fun T ↦ hpick T.val
          _ ≤ 2 ^ κ := by rw [mul_one]; exact mk_smallSubsets_le hκ hSI
      exact hcl ((mk_union_le _ _).trans ((add_le_add hS hW).trans_eq
        (add_eq_self (hκ.trans hκ2))))
  let H : Set X := ⋃ α, F α
  have hH_mem : ∀ x ∈ H, ∃ α, x ∈ F α := fun x hx ↦ mem_iUnion.1 hx
  have hH_closed : IsClosed H := by
    rw [← closure_subset_iff_isClosed]
    intro x hx
    obtain ⟨B, hBH, hBκ, hxB⟩ := hT H x hx
    choose st hst using fun b : B ↦ hH_mem b.val (hBH b.property)
    obtain ⟨δ, hδ⟩ := exists_strict_bound hκ (range st) (mk_range_le.trans hBκ)
    have hBδ : B ⊆ ⋃ β : Iio δ, F β.val := fun b hb ↦
      mem_iUnion.2 ⟨⟨st ⟨b, hb⟩, hδ _ ⟨⟨b, hb⟩, rfl⟩⟩, hst ⟨b, hb⟩⟩
    refine mem_iUnion.2 ⟨δ, ?_⟩
    rw [hF_eq δ]
    exact closure_mono (hBδ.trans subset_union_left) hxB
  have hH_univ : H = univ := by
    by_contra hne
    obtain ⟨q, hqH⟩ := nonempty_compl.2 hne
    have havoid : ∀ x : H, ∃ i, q ∉ P x i := fun x ↦ by
      obtain ⟨i, hi⟩ := hPs x q fun h ↦ hqH (h ▸ x.property)
      exact ⟨i, fun h ↦ hi (subset_closure h)⟩
    choose idx hidx using havoid
    obtain ⟨s, hsκ, hscov⟩ := exists_subcover_of_isClosed hL hH_closed
      (fun x : H ↦ P x (idx x)) (fun x ↦ hPo _ _)
      fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hPx _ _⟩
    choose st hst using fun x : H ↦ hH_mem x.val x.property
    obtain ⟨δ, hδ⟩ := exists_strict_bound hκ (st '' s) (mk_image_le.trans hsκ)
    set S : Set X := ⋃ β : Iio δ, F β.val
    let T : Set (X × I) := (fun x : H ↦ ((x : X), idx x)) '' s
    have hTS : T ⊆ S ×ˢ univ := by
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨mem_iUnion.2 ⟨⟨st x, hδ _ ⟨x, hx, rfl⟩⟩, hst x⟩, mem_univ _⟩
    have hTκ : #T ≤ κ := mk_image_le.trans hsκ
    have hnot : (⋃ p ∈ T, P p.1 p.2) ≠ univ := by
      intro huniv
      have hq : q ∈ ⋃ p ∈ T, P p.1 p.2 := huniv ▸ mem_univ q
      obtain ⟨_, ⟨x, -, rfl⟩, hqx⟩ := mem_iUnion₂.1 hq
      exact hidx x hqx
    set w : X := Classical.choose (nonempty_compl.2 hnot)
    have hw_not : w ∉ ⋃ p ∈ T, P p.1 p.2 := Classical.choose_spec (nonempty_compl.2 hnot)
    have hw_pick : w ∈ pick T := by
      dsimp only [pick]
      rw [dite_eq_left_of_eq_true (eq_true hnot)]
      rfl
    have hw_F : w ∈ F δ := by
      rw [hF_eq δ]
      exact subset_closure (Or.inr (mem_iUnion.2 ⟨⟨T, hTS, hTκ⟩, hw_pick⟩))
    obtain ⟨x, hxs, hwx⟩ := mem_iUnion₂.1 (hscov (mem_iUnion.2 ⟨δ, hw_F⟩))
    exact hw_not (mem_iUnion₂.2 ⟨_, ⟨x, hxs, rfl⟩, hwx⟩)
  have hWκ : #W ≤ 2 ^ κ := by
    rw [mk_toType, card_ord]
    exact Order.succ_le_of_lt (cantor κ)
  calc #X = #(univ : Set X) := mk_univ.symm
    _ = #H := by rw [hH_univ]
    _ ≤ #W * 2 ^ κ := mk_iUnion_le_of_le F hF_card
    _ ≤ 2 ^ κ * 2 ^ κ := mul_le_mul' hWκ le_rfl
    _ = 2 ^ κ := two_pow_mul_self hκ

end Core

/-! ### The cardinal functions of the catalogue -/

section Invariants

variable {X : Type u} [TopologicalSpace X]

/-- Every open cover has a subcover of size at most the Lindelöf degree. -/
theorem exists_subcover_le_topLindelofDegree (𝒰 : Set (Set X)) (h𝒰 : ∀ U ∈ 𝒰, IsOpen U)
    (hU : ⋃₀ 𝒰 = univ) : ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ topLindelofDegree X ∧ ⋃₀ 𝒱 = univ := by
  have hmem := csInf_mem (s := {κ : Cardinal.{u} | ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) →
      ⋃₀ 𝒰 = univ → ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ})
    ⟨#(Set X), fun 𝒰 _ h ↦ ⟨𝒰, subset_rfl, mk_set_le 𝒰, h⟩⟩
  exact hmem 𝒰 h𝒰 hU

/-- A point in the closure of `A` is in the closure of a subset of `A` of size at most the
tightness. -/
theorem exists_subset_le_topTightness (A : Set X) (x : X) (hx : x ∈ closure A) :
    ∃ B ⊆ A, #B ≤ topTightness X ∧ x ∈ closure B := by
  have hmem := csInf_mem (s := {κ : Cardinal.{u} | ∀ (A : Set X) (x : X), x ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B})
    ⟨#X, fun A x hx ↦ ⟨A, subset_rfl, mk_set_le A, hx⟩⟩
  exact hmem A x hx

/-- In a `T₁` space, each point is the intersection of at most `ψ(X)` open sets. -/
theorem exists_pseudobase_le_topPseudocharacter [T1Space X] (x : X) :
    ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 ≤ topPseudocharacter X := by
  set s := {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 = κ}
  have hne : s.Nonempty := by
    refine ⟨_, (fun y ↦ ({y}ᶜ : Set X)) '' {x}ᶜ, ?_, ?_, rfl⟩
    · rintro _ ⟨y, -, rfl⟩
      exact isClosed_singleton.isOpen_compl
    · ext z
      simp only [sInter_image, mem_iInter, mem_compl_iff, mem_singleton_iff]
      exact ⟨fun h ↦ by_contra fun hz ↦ h z hz rfl, fun hz y hy hzy ↦ hy (hzy ▸ hz)⟩
  obtain ⟨𝒰, h𝒰o, h𝒰x, h𝒰s⟩ := csInf_mem hne
  refine ⟨𝒰, h𝒰o, h𝒰x, h𝒰s ▸ ?_⟩
  exact le_ciSup (f := fun x : X ↦ sInf {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 = κ}) Cardinal.bddAbove_of_small x

/-- In a `T₁` space, the Lindelöf degree is at least the size of any finite set of points. -/
theorem finset_card_le_topLindelofDegree [T1Space X] (F : Finset X) :
    (F.card : Cardinal.{u}) ≤ topLindelofDegree X := by
  classical
  apply le_csInf ⟨#(Set X), fun 𝒰 _ h ↦ ⟨𝒰, subset_rfl, mk_set_le 𝒰, h⟩⟩
  intro κ hκ
  let V : X → Set X := fun x ↦ ((F : Set X) \ {x})ᶜ
  have hVo : ∀ x, IsOpen (V x) := fun x ↦
    ((F.finite_toSet.sdiff (t := {x})).isClosed).isOpen_compl
  let 𝒰 : Set (Set X) := insert (F : Set X)ᶜ (V '' F)
  have h𝒰o : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U (rfl | ⟨x, -, rfl⟩)
    exacts [F.finite_toSet.isClosed.isOpen_compl, hVo x]
  have h𝒰U : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ (F : Set X)
    · exact ⟨V z, Or.inr ⟨z, hz, rfl⟩, fun h ↦ h.2 rfl⟩
    · exact ⟨_, Or.inl rfl, hz⟩
  obtain ⟨𝒱, h𝒱, h𝒱κ, h𝒱U⟩ := hκ 𝒰 h𝒰o h𝒰U
  have hmemV : ∀ x ∈ (F : Set X), V x ∈ 𝒱 := by
    intro x hx
    obtain ⟨U, hU𝒱, hxU⟩ : x ∈ ⋃₀ 𝒱 := h𝒱U ▸ mem_univ x
    rcases h𝒱 hU𝒱 with rfl | ⟨y, -, rfl⟩
    · exact absurd hx hxU
    · have hxy : x = y := by
        by_contra hne
        exact hxU ⟨hx, hne⟩
      exact hxy ▸ hU𝒱
  let g : ↥(F : Set X) → 𝒱 := fun x ↦ ⟨V x, hmemV x x.property⟩
  have hg : Injective g := by
    rintro ⟨x, hx⟩ ⟨y, hy⟩ h
    have hV : V x = V y := congrArg Subtype.val h
    have hxV : x ∈ V y := hV ▸ fun h ↦ h.2 rfl
    by_contra hne
    exact hxV ⟨hx, fun h ↦ hne (Subtype.ext h)⟩
  calc (F.card : Cardinal.{u}) = #(F : Set X) := mk_coe_finset.symm
    _ ≤ #𝒱 := mk_le_of_injective hg
    _ ≤ κ := h𝒱κ

end Invariants

/-- **Arhangel'skiĭ–Šapirovskiĭ**: every Hausdorff space `X` has
`|X| ≤ 2 ^ max L(X) (max t(X) ψ(X))`. -/
theorem card_le_two_pow (X : Type u) [TopologicalSpace X] [T2Space X] :
    #X ≤ 2 ^ max (topLindelofDegree X) (max (topTightness X) (topPseudocharacter X)) := by
  set κ := max (topLindelofDegree X) (max (topTightness X) (topPseudocharacter X))
  have hLκ : topLindelofDegree X ≤ κ := le_max_left _ _
  have htκ : topTightness X ≤ κ := (le_max_left _ _).trans (le_max_right _ _)
  have hψκ : topPseudocharacter X ≤ κ := (le_max_right _ _).trans (le_max_right _ _)
  rcases finite_or_infinite X with hfin | hinf
  · have := Fintype.ofFinite X
    calc #X = (Finset.univ : Finset X).card := by rw [mk_fintype, Finset.card_univ]
      _ ≤ topLindelofDegree X := finset_card_le_topLindelofDegree _
      _ ≤ κ := hLκ
      _ ≤ 2 ^ κ := (cantor κ).le
  · have hκ : ℵ₀ ≤ κ := by
      refine hLκ.trans' (aleph0_le.2 fun n ↦ ?_)
      obtain ⟨F, hF⟩ := Infinite.exists_subset_card_eq X n
      exact hF ▸ finset_card_le_topLindelofDegree F
    refine card_le_two_pow_of hκ (fun 𝒰 h𝒰 hU ↦ ?_) (fun A x hx ↦ ?_) (fun x ↦ ?_)
    · obtain ⟨𝒱, h𝒱, h𝒱L, h𝒱U⟩ := exists_subcover_le_topLindelofDegree 𝒰 h𝒰 hU
      exact ⟨𝒱, h𝒱, h𝒱L.trans hLκ, h𝒱U⟩
    · obtain ⟨B, hBA, hBt, hxB⟩ := exists_subset_le_topTightness A x hx
      exact ⟨B, hBA, hBt.trans htκ, hxB⟩
    · obtain ⟨𝒰, h𝒰o, h𝒰x, h𝒰ψ⟩ := exists_pseudobase_le_topPseudocharacter x
      exact ⟨𝒰, h𝒰o, h𝒰x, h𝒰ψ.trans hψκ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0521

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.CountableCompactBasis
section _Consolidated_015

/-!
# Compact open sets in countable coherent core-compact d-spaces

Interpolate pairs of open sets, deciding membership of one point at each step.
The union of the inner sets equals the intersection of the outer sets. The former
description yields openness, the latter compactness by the directed cluster argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CountableCoherentCore

variable {X : Type*} [TopologicalSpace X] [Countable X] [CoreCompactSpace X]

/-- In a countable core-compact space, an open neighbourhood can be refined to an
open intersection of a sequence of open sets, each way below its predecessor. -/
theorem exists_open_intersection {x : X} {U : Set X} (hx : x ∈ U) (ho : IsOpen U) :
    ∃ A : ℕ → Set X, A 0 = U ∧ (∀ n, IsOpen (A n)) ∧ (∀ n, WayBelowOpen (A (n + 1)) (A n)) ∧
      x ∈ ⋂ n, A n ∧ IsOpen (⋂ n, A n) := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
  let P := {p : Set X × Set X // IsOpen p.1 ∧ IsOpen p.2 ∧ WayBelowOpen p.1 p.2}
  let L (p : P) := p.val.1
  let R (p : P) := p.val.2
  have step (n : ℕ) (p : P) :
      ∃ q : P, L p ⊆ L q ∧ WayBelowOpen (R q) (R p) ∧ (e n ∈ R q → e n ∈ L q) := by
    obtain ⟨B, hb, h₁, h₂⟩ := CoreCompactSpace.interpolate p.property.2.1 p.property.2.2
    by_cases h : e n ∈ B
    · obtain ⟨C, hc, h₃, h₄⟩ := CoreCompactSpace.interpolate p.property.2.1 h₂
      exact ⟨⟨(B, C), hb, hc, h₃⟩, h₁.1, h₄, fun _ ↦ h⟩
    exact ⟨⟨(L p, B), p.property.1, hb, h₁⟩, subset_rfl, h₂, fun he ↦ (h he).elim⟩
  choose nextPair hL hR hdec using step
  let s : ℕ → P := Nat.rec ⟨(V, U), hv, ho, hw⟩ nextPair
  have hm : Monotone (fun i ↦ L (s i)) := monotone_nat_of_le_succ fun i ↦ hL i (s i)
  have ha : Antitone (fun i ↦ R (s i)) := antitone_nat_of_succ_le fun i ↦ (hR i (s i)).1
  have eq : (⋂ n, R (s n)) = ⋃ n, L (s n) := by
    ext y
    constructor
    · intro hy
      obtain ⟨i, rfl⟩ := he y
      exact mem_iUnion.mpr ⟨i + 1, hdec i (s i) (mem_iInter.mp hy (i + 1))⟩
    · intro hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact mem_iInter.mpr fun j ↦ ha (le_max_right i j)
        ((s (max i j)).property.2.2.1 (hm (le_max_left i j) hi))
  refine ⟨fun n ↦ R (s n), rfl, fun n ↦ (s n).property.2.1, fun n ↦ hR n (s n), ?_, ?_⟩
  · rw [eq]
    exact mem_iUnion.mpr ⟨0, hxv⟩
  · rw [eq]
    exact isOpen_iUnion fun n ↦ (s n).property.1

/-- Countable coherent core-compact d-spaces have a basis of compact open sets. -/
theorem prespectralSpace_of_dSpace [CoherentSpace X] [DSpace X] : PrespectralSpace X where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx ho ↦ ?_
    obtain ⟨A, h0, ha, hw, hmem, hopen⟩ := exists_open_intersection hx ho
    refine ⟨⋂ n, A n, ⟨hopen, ?_⟩, hmem, (iInter_subset A 0).trans_eq h0⟩
    rw [← sInter_range]
    apply isCompact_sInter_of_wayBelow (range_nonempty A)
    · rintro _ ⟨n, rfl⟩
      exact ha n
    · rintro _ ⟨n, rfl⟩
      exact WayBelowOpen.mono (sInter_subset_of_mem (mem_range_self (n + 1))) (hw n) subset_rfl

end TopologyByExample.CountableCoherentCore

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.CountableShrinkingRefinement
section _Consolidated_016

/-!
# A countable refinement on a clopen piece

A countable open cover whose closures refine prescribed open sets gives a
locally finite refinement on a clopen subset. Removing the preceding closures
provides local finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample

/-- A countable shrinking cover gives a locally finite refinement on a clopen set. -/
theorem clopen_countable_shrinking_refinement {X : Type*} [TopologicalSpace X]
    {C : Set X} (hC : IsClopen C) (A B : ℕ → Set X)
    (hA : ∀ n, IsOpen (A n)) (hB : ∀ n, IsOpen (B n))
    (hAB : ∀ n, closure (A n) ⊆ B n) (hcover : C ⊆ ⋃ n, A n) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (⋃ n, V n = C) ∧
      LocallyFinite V ∧ ∀ n, V n ⊆ C ∩ B n := by
  classical
  let V : ℕ → Set X := fun n ↦ C ∩ (B n \ ⋃ k : Fin n, closure (A k))
  have hV : ∀ n, IsOpen (V n) := fun n ↦ hC.isOpen.inter
    ((hB n).sdiff (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure))
  have hVC : ∀ n, V n ⊆ C ∩ B n := fun _ _ hx ↦ ⟨hx.1, hx.2.1⟩
  have hcov : ⋃ n, V n = C := by
    apply Subset.antisymm
    · exact iUnion_subset fun n ↦ (hVC n).trans inter_subset_left
    · intro x hx
      obtain ⟨m, hm⟩ := mem_iUnion.mp (hcover hx)
      have hex : ∃ n, x ∈ closure (A n) := ⟨m, subset_closure hm⟩
      let n := Nat.find hex
      refine mem_iUnion.mpr ⟨n, hx, hAB n (Nat.find_spec hex), ?_⟩
      rintro hprev
      obtain ⟨k, hk⟩ := mem_iUnion.mp hprev
      exact Nat.find_min hex k.isLt hk
  refine ⟨V, hV, hcov, ?_, hVC⟩
  intro x
  by_cases hx : x ∈ C
  · obtain ⟨m, hm⟩ := mem_iUnion.mp (hcover hx)
    refine ⟨A m, (hA m).mem_nhds hm, (finite_Iic m).subset ?_⟩
    rintro n ⟨y, hyV, hyA⟩
    change n ≤ m
    by_contra hn
    exact hyV.2.2 (mem_iUnion.mpr ⟨⟨m, Nat.lt_of_not_ge hn⟩, subset_closure hyA⟩)
  · refine ⟨Cᶜ, hC.isClosed.isOpen_compl.mem_nhds hx, (finite_empty).subset ?_⟩
    rintro n ⟨y, hyV, hyC⟩
    exact (hyC hyV.1).elim

/-- Refinements on pairwise disjoint clopen pieces combine into a locally finite family. -/
theorem locallyFinite_of_disjoint_pieces {X ι : Type*} [TopologicalSpace X]
    (C : ι → Set X) (hC : ∀ a, IsOpen (C a)) (hcover : ⋃ a, C a = univ)
    (hd : Pairwise fun a b ↦ Disjoint (C a) (C b)) (V : ι → ℕ → Set X)
    (hV : ∀ a, LocallyFinite (V a)) (hVC : ∀ a n, V a n ⊆ C a) :
    LocallyFinite (fun p : ι × ℕ ↦ V p.1 p.2) := by
  intro x
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ x)
  obtain ⟨T, hT, hf⟩ := hV a x
  refine ⟨C a ∩ T, Filter.inter_mem ((hC a).mem_nhds ha) hT,
    (hf.image (fun n ↦ (a, n))).subset ?_⟩
  rintro ⟨b, n⟩ ⟨y, hyV, hyC, hyT⟩
  have hba : b = a := by
    by_contra hne
    exact disjoint_left.mp (hd hne) (hVC b n hyV) hyC
  subst b
  exact ⟨n, ⟨y, hyV, hyT⟩, rfl⟩

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.CountableT1Metacompact
section _Consolidated_017

/-!
# Metacompactness of countable T₁ spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Every countable T₁ space is metacompact. -/
theorem metacompactSpace_of_countable_of_t1Space {X : Type*} [TopologicalSpace X]
    [Countable X] [T1Space X] : MetacompactSpace X := by
  classical
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat X
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hcover (x : X) : ∃ u ∈ U, x ∈ u := mem_sUnion.1 (hU ▸ mem_univ x)
  choose u hu hxu using hcover
  let v (x : X) : Set X := u x \ f ⁻¹' Iio (f x)
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (hUo _ (hu x)).sdiff (((finite_Iio (f x)).preimage hf.injOn).isClosed)
  · refine eq_univ_of_forall fun x ↦ ?_
    exact mem_sUnion.2 ⟨v x, mem_range_self x, hxu x, lt_irrefl (f x)⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (((finite_Iic (f x)).preimage hf.injOn).image v).subset
    rintro _ ⟨⟨w, ⟨y, rfl⟩⟩, hx, rfl⟩
    exact ⟨y, (show f y ≤ f x from le_of_not_gt hx.2), rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨u x, hu x, sdiff_subset⟩

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.CountablyCompactGDelta
section _Consolidated_018

/-!
# Countably compact spaces whose closed sets are Gδ

In a countably compact space in which every closed set is a Gδ, a family of open sets
with a system of distinguished points, each lying in exactly one member, is countable.
Hence every family of pairwise disjoint nonempty open sets is countable, and so is every
discrete subspace. Neither normality nor any separation axiom is used.

The proof writes the union of the family as a countable union of closed sets. A closed
set is countably compact, and a countable open cover built from countably many members
together with the union of all the others has a finite subcover, so the closed set
contains only finitely many distinguished points.

The same argument works relative to a countably compact subset of a space whose closed
sets are Gδ: the subset meets only countably many members of a pairwise disjoint open
family. In particular an open set with countably compact closure has the countable chain
condition as a subspace.

## Main statements

* `IsCountablyCompact.finite_setOf_mem_of_isOpen`: a countably compact set covered by an
  open family contains the distinguished points of only finitely many members.
* `IsCountablyCompact.countable_of_isOpen_of_isClosed_isGδ`: the indexed form of the
  countability statement, relative to a countably compact set.
* `IsCountablyCompact.countable_of_pairwiseDisjoint_isOpen`: a countably compact set meets
  only countably many members of a pairwise disjoint open family.
* `countable_of_pairwiseDisjoint_isOpen`: a countably compact space with closed Gδ sets
  has the countable chain condition.
* `countable_of_pairwiseDisjoint_isOpen_subtype`: the countable chain condition for an open
  subspace with countably compact closure.
* `countable_of_discreteTopology`: every discrete subspace of such a space is countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- Let an open family cover a countably compact set, and let each index have a point
lying in no other member. Then only finitely many of these points lie in the set. -/
theorem _root_.IsCountablyCompact.finite_setOf_mem_of_isOpen {F : Set X}
    (hF : IsCountablyCompact F) {U : ι → Set X} (hU : ∀ i, IsOpen (U i)) (hFU : F ⊆ ⋃ i, U i)
    {x : ι → X} (hx : ∀ i j, x i ∈ U j → i = j) : {i | x i ∈ F}.Finite := by
  by_contra hinf
  let f : ℕ ↪ {i | x i ∈ F} := Set.Infinite.natEmbedding _ hinf
  let g : ℕ → ι := fun k ↦ (f k : ι)
  have hg : Function.Injective g := Subtype.val_injective.comp f.injective
  let V : ℕ → Set X := fun m ↦ (⋃ i ∈ (range g)ᶜ, U i) ∪ ⋃ k ∈ Iic m, U (g k)
  have hVo (m : ℕ) : IsOpen (V m) :=
    (isOpen_biUnion fun i _ ↦ hU i).union (isOpen_biUnion fun k _ ↦ hU (g k))
  have hVm : Monotone V := fun a b hab ↦
    union_subset_union_right _ (biUnion_subset_biUnion_left (Iic_subset_Iic.mpr hab))
  have hFV : F ⊆ ⋃ m, V m := fun y hy ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hFU hy)
    by_cases hr : i ∈ range g
    · obtain ⟨k, rfl⟩ := hr
      exact mem_iUnion.mpr ⟨k, Or.inr (mem_biUnion (mem_Iic.mpr le_rfl) hi)⟩
    · exact mem_iUnion.mpr ⟨0, Or.inl (mem_biUnion hr hi)⟩
  obtain ⟨m, hm⟩ := hF.elim_directed_cover V hVo hFV hVm.directed_le
  rcases hm (f (m + 1)).property with h | h
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
    exact hi ⟨m + 1, hx _ _ hxi⟩
  · obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp h
    have := hg (hx _ _ hxk)
    have hk' : k ≤ m := hk
    omega

/-- The intersection of a countably compact set with a closed set is countably compact. -/
theorem _root_.IsCountablyCompact.inter_right {K C : Set X} (hK : IsCountablyCompact K)
    (hC : IsClosed C) : IsCountablyCompact (K ∩ C) := fun _ _ _ hle ↦
  let ⟨a, haK, hac⟩ := hK (hle.trans (principal_mono.mpr inter_subset_left))
  ⟨a, ⟨haK, isClosed_iff_clusterPt.mp hC a
    (hac.mono (hle.trans (principal_mono.mpr inter_subset_right)))⟩, hac⟩

/-- In a space whose closed sets are Gδ, let an open family have a system of points, each
lying in its own member and in no other, and all lying in one countably compact set. Then
the family is countable. -/
theorem _root_.IsCountablyCompact.countable_of_isOpen_of_isClosed_isGδ {K : Set X}
    (hK : IsCountablyCompact K) (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {U : ι → Set X}
    (hU : ∀ i, IsOpen (U i)) {x : ι → X} (hxK : ∀ i, x i ∈ K) (hxU : ∀ i, x i ∈ U i)
    (hx : ∀ i j, x i ∈ U j → i = j) : Countable ι := by
  obtain ⟨G, hGo, hGe⟩ := isGδ_iff_eq_iInter_nat.mp (hG (isOpen_iUnion hU).isClosed_compl)
  have hsub (n : ℕ) : K ∩ (G n)ᶜ ⊆ ⋃ i, U i := by
    refine inter_subset_right.trans ?_
    rw [compl_subset_comm, hGe]
    exact iInter_subset _ n
  have hfin (n : ℕ) : {i | x i ∈ K ∩ (G n)ᶜ}.Finite :=
    (hK.inter_right (hGo n).isClosed_compl).finite_setOf_mem_of_isOpen hU (hsub n) hx
  have hcov : (univ : Set ι) ⊆ ⋃ n, {i | x i ∈ K ∩ (G n)ᶜ} := fun i _ ↦ by
    have hi : x i ∉ ⋂ n, G n := by
      rw [← hGe]
      exact fun h ↦ h (mem_iUnion.mpr ⟨i, hxU i⟩)
    obtain ⟨n, hn⟩ := not_forall.mp (fun h ↦ hi (mem_iInter.mpr h))
    exact mem_iUnion.mpr ⟨n, hxK i, hn⟩
  exact countable_univ_iff.mp ((countable_iUnion fun n ↦ (hfin n).countable).mono hcov)

/-- In a space whose closed sets are Gδ, a countably compact set meets only countably many
members of a family of pairwise disjoint open sets. -/
theorem _root_.IsCountablyCompact.countable_of_pairwiseDisjoint_isOpen {K : Set X}
    (hK : IsCountablyCompact K) (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {S : Set (Set X)}
    (hS : ∀ s ∈ S, IsOpen s ∧ (s ∩ K).Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable := by
  choose x hx using fun s : S ↦ (hS s s.property).2
  refine countable_coe_iff.mp (hK.countable_of_isOpen_of_isClosed_isGδ hG
    (U := fun s : S ↦ (s : Set X)) (fun s ↦ (hS s s.property).1) (fun s ↦ (hx s).2)
    (fun s ↦ (hx s).1) fun s t hst ↦ ?_)
  by_contra hne
  exact disjoint_left.mp (hd s.property t.property fun h ↦ hne (Subtype.ext h)) (hx s).1 hst

/-- In a space whose closed sets are Gδ, an open set with countably compact closure has the
countable chain condition as a subspace. -/
theorem countable_of_pairwiseDisjoint_isOpen_subtype {V : Set X} (hV : IsOpen V)
    (hK : IsCountablyCompact (closure V)) (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h)
    {S : Set (Set V)} (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable := by
  have hinj : Function.Injective (image Subtype.val : Set V → Set X) :=
    image_injective.mpr Subtype.val_injective
  refine countable_of_injective_of_countable_image hinj.injOn
    (hK.countable_of_pairwiseDisjoint_isOpen hG ?_ ?_)
  · rintro _ ⟨s, hs, rfl⟩
    obtain ⟨y, hy⟩ := (hS s hs).2
    exact ⟨hV.isOpenMap_subtypeVal s (hS s hs).1,
      y, mem_image_of_mem _ hy, subset_closure y.property⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
    exact (disjoint_image_iff Subtype.val_injective).mpr
      (hd hs ht fun h ↦ hne (congrArg _ h))

/-- In a countably compact space whose closed sets are Gδ, an open family with a system of
points, each lying in its own member and in no other, is countable. -/
theorem countable_of_isOpen_of_isClosed_isGδ [CountablyCompactSpace X]
    (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {U : ι → Set X} (hU : ∀ i, IsOpen (U i))
    {x : ι → X} (hxU : ∀ i, x i ∈ U i) (hx : ∀ i j, x i ∈ U j → i = j) : Countable ι :=
  CountablyCompactSpace.isCountablyCompact_univ.countable_of_isOpen_of_isClosed_isGδ hG hU
    (fun _ ↦ mem_univ _) hxU hx

/-- A countably compact space whose closed sets are Gδ has the countable chain condition:
every family of pairwise disjoint nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint_isOpen [CountablyCompactSpace X]
    (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {S : Set (Set X)}
    (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  choose x hx using fun s : S ↦ (hS s s.property).2
  refine countable_coe_iff.mp (countable_of_isOpen_of_isClosed_isGδ hG
    (U := fun s : S ↦ (s : Set X)) (fun s ↦ (hS s s.property).1) hx fun s t hst ↦ ?_)
  by_contra hne
  exact disjoint_left.mp (hd s.property t.property fun h ↦ hne (Subtype.ext h)) (hx s) hst

/-- A countably compact perfectly normal space has the countable chain condition. -/
theorem countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace [CountablyCompactSpace X]
    [PerfectlyNormalSpace X] {S : Set (Set X)} (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable :=
  countable_of_pairwiseDisjoint_isOpen (fun _ h ↦ h.isGδ) hS hd

/-- Every discrete subspace of a countably compact space whose closed sets are Gδ is
countable. -/
theorem countable_of_discreteTopology [CountablyCompactSpace X]
    (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {D : Set X} [DiscreteTopology D] :
    D.Countable := by
  choose U hUo hUD using discreteTopology_subtype_iff'.mp ‹DiscreteTopology D›
  refine countable_coe_iff.mp (countable_of_isOpen_of_isClosed_isGδ hG
    (U := fun d : D ↦ U d d.property) (x := fun d : D ↦ (d : X)) (fun d ↦ hUo d d.property)
    (fun d ↦ ?_) fun d e hde ↦ ?_)
  · have : (d : X) ∈ U d d.property ∩ D := by
      rw [hUD d d.property]
      rfl
    exact this.1
  · have : (d : X) ∈ U e e.property ∩ D := ⟨hde, d.property⟩
    rw [hUD e e.property] at this
    exact Subtype.ext this

end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.CountablyCompactPSpace
section _Consolidated_019

/-!
# Countably compact P-spaces are sequentially compact

Let `u` be a sequence in a countably compact P-space and let `y` be a cluster point of `u`. For
each index `n` such that some neighbourhood of `y` omits `u n`, choose an open such
neighbourhood. These countably many open sets intersect in an open neighbourhood of `y`, which
contains `u n` for infinitely many `n`; every such `u n` lies in every neighbourhood of `y`, so
the corresponding subsequence converges to `y`. No separation axiom is used.

Main result: `TopologyByExample.seqCompactSpace_of_countablyCompact_pSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countably compact P-space is sequentially compact. -/
theorem seqCompactSpace_of_countablyCompact_pSpace [CountablyCompactSpace X] [PSpace X] :
    SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨y, -, hy⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt u
    (Eventually.of_forall fun _ ↦ mem_univ _)
  classical
  let S : Set ℕ := {n | ∀ U ∈ 𝓝 y, u n ∈ U}
  have hW : ∀ n, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ (n ∉ S → u n ∉ W) := by
    intro n
    by_cases hn : n ∈ S
    · exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ (h hn).elim⟩
    · simp only [S, mem_ofPred_eq, not_forall] at hn
      obtain ⟨U, hU, hnU⟩ := hn
      obtain ⟨W, hWU, hWo, hyW⟩ := mem_nhds_iff.1 hU
      exact ⟨W, hWo, hyW, fun _ h ↦ hnU (hWU h)⟩
  choose W hWo hyW hWn using hW
  have hV : IsOpen (⋂ n, W n) := PSpace.isOpen_iInter W hWo
  have hfreq : ∃ᶠ n in atTop, u n ∈ ⋂ n, W n :=
    hy.frequently (hV.mem_nhds (mem_iInter.2 hyW))
  have hS : ∃ᶠ n in atTop, n ∈ S := by
    refine hfreq.mono fun n hn ↦ ?_
    by_contra h
    exact hWn n h (mem_iInter.1 hn n)
  obtain ⟨φ, hφ, hφS⟩ := extraction_of_frequently_atTop hS
  exact ⟨y, mem_univ _, φ, hφ, tendsto_nhds.2 fun U hU hyU ↦
    Eventually.of_forall fun k ↦ hφS k U (hU.mem_nhds hyU)⟩

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.CountablyCompactSeqCompact
section _Consolidated_020

/-!
# Sequential compactness of countably compact P-spaces and radial spaces

This module proves two separation-free sequential compactness theorems:

* `TopologyByExample.seqCompactSpace_of_countablyCompactSpace_of_pSpace`:
  every countably compact P-space is sequentially compact.
* `TopologyByExample.seqCompactSpace_of_countablyCompactSpace_of_radialSpace`:
  every countably compact radial space is sequentially compact.

No separation axioms are assumed.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countably compact space, every sequence `x : ℕ → X` has a point `y` lying in the closure
of every tail `x '' Set.Ici n`. -/
private theorem exists_mem_closure_tail_of_countablyCompactSpace
    [CountablyCompactSpace X] (x : ℕ → X) :
    ∃ y : X, ∀ n : ℕ, y ∈ closure (x '' Set.Ici n) := by
  by_contra h
  push Not at h
  have hcov : (Set.univ : Set X) ⊆ ⋃ n : ℕ, (closure (x '' Set.Ici n))ᶜ := by
    intro y _
    obtain ⟨n, hn⟩ := h y
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨s, hsfin, hs⟩ := isCountablyCompact_iff_countable_open_cover'.mp
    (CountablyCompactSpace.isCountablyCompact_univ (E := X))
    (fun n ↦ (closure (x '' Set.Ici n))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  let M : ℕ := hsfin.toFinset.sup id
  have hmem := hs (mem_univ (x M))
  obtain ⟨n, hns, hxn⟩ := mem_iUnion₂.mp hmem
  have hnM : n ≤ M := Finset.le_sup (f := id) (hsfin.mem_toFinset.mpr hns)
  exact hxn (subset_closure ⟨M, hnM, rfl⟩)

/-- Every countably compact P-space is sequentially compact (with no separation assumptions). -/
theorem seqCompactSpace_of_countablyCompactSpace_of_pSpace
    [CountablyCompactSpace X] [PSpace X] : SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨y, hy⟩ := exists_mem_closure_tail_of_countablyCompactSpace x
  let S : Set ℕ := {n : ℕ | ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ x n ∉ U}
  have hpick : ∀ n : S, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ x n.val ∉ U := fun n ↦ n.property
  choose U hUo hyU hxU using hpick
  let W : Set X := ⋂ n : S, U n
  have hWGδ : IsGδ W := by
    refine ⟨Set.range U, ?_, countable_range U, ?_⟩
    · rintro _ ⟨n, rfl⟩; exact hUo n
    · ext z; simp [W]
  have hWo : IsOpen W := PSpace.isOpen_of_isGδ W hWGδ
  have hyW : y ∈ W := mem_iInter.mpr hyU
  have hstep : ∀ k : ℕ, ∃ m : ℕ, k ≤ m ∧ x m ∈ W := fun k ↦ by
    obtain ⟨_, hmW, m, hkm, rfl⟩ := mem_closure_iff.mp (hy k) W hWo hyW
    exact ⟨m, hkm, hmW⟩
  let φ : ℕ → ℕ := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (prev + 1)).choose
  have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ by
    have hge : φ k + 1 ≤ (hstep (φ k + 1)).choose := (hstep (φ k + 1)).choose_spec.1
    exact Nat.lt_of_succ_le hge
  have hφ_mem : ∀ k : ℕ, x (φ k) ∈ W := fun k ↦ by
    cases k with
    | zero => exact (hstep 0).choose_spec.2
    | succ k => exact (hstep (φ k + 1)).choose_spec.2
  refine ⟨y, trivial, φ, hφ_mono, ?_⟩
  rw [tendsto_nhds]
  intro V hVo hyV
  refine Filter.Eventually.of_forall fun k ↦ ?_
  by_contra hnotV
  have hkS : φ k ∈ S := ⟨V, hVo, hyV, hnotV⟩
  have hmemU : x (φ k) ∈ U ⟨φ k, hkS⟩ := mem_iInter.mp (hφ_mem k) ⟨φ k, hkS⟩
  exact hxU ⟨φ k, hkS⟩ hmemU

/-- Every countably compact radial space is sequentially compact (no separation assumptions). -/
theorem seqCompactSpace_of_countablyCompactSpace_of_radialSpace
    [CountablyCompactSpace X] [hRad : RadialSpace X] : SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨y, hy⟩ := exists_mem_closure_tail_of_countablyCompactSpace x
  by_cases hall : ∀ k : ℕ, ∃ m ≥ k, ∀ U : Set X, IsOpen U → y ∈ U → x m ∈ U
  · let φ : ℕ → ℕ := Nat.rec (hall 0).choose fun _ prev ↦ (hall (prev + 1)).choose
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ by
      exact Nat.lt_of_succ_le (hall (φ k + 1)).choose_spec.1
    have hφ_all : ∀ k : ℕ, ∀ U : Set X, IsOpen U → y ∈ U → x (φ k) ∈ U := fun k ↦ by
      cases k with
      | zero => exact (hall 0).choose_spec.2
      | succ k => exact (hall (φ k + 1)).choose_spec.2
    refine ⟨y, trivial, φ, hφ_mono, ?_⟩
    rw [tendsto_nhds]
    intro V hVo hyV
    exact Filter.Eventually.of_forall fun k ↦ hφ_all k V hVo hyV
  · push Not at hall
    obtain ⟨k₀, hk₀⟩ := hall
    obtain ⟨S, hSne, hLin, hWF, hSsub, hStend⟩ := hRad.out (x '' Set.Ici k₀) y (hy k₀)
    let : Nonempty S := hSne
    let : LinearOrder S := hLin
    let : WellFoundedLT S := hWF
    -- `S` cannot have a top element, because a top element would belong to every open
    -- neighborhood of `y`, contradicting `hk₀`.
    have hno_top : ∀ s : S, ∃ t : S, s < t := by
      intro s
      by_contra hmax
      push Not at hmax
      obtain ⟨m, hmk, hxm⟩ := hSsub s.property
      obtain ⟨U, hUo, hyU, hxmU⟩ := hk₀ m hmk
      have hev : ∀ᶠ t : S in atTop, (t : X) ∈ U := hStend (hUo.mem_nhds hyU)
      obtain ⟨s₀, hs₀⟩ := Filter.eventually_atTop.mp hev
      have hsU : (s : X) ∈ U := hs₀ s (hmax s₀)
      exact hxmU (hxm ▸ hsU)
    -- `S` is countable since `S ⊆ x '' Set.Ici k₀`.
    have hScount : Countable S := ((Set.countable_range x).mono
      (hSsub.trans (image_subset_range x (Set.Ici k₀)))).to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat S
    -- Build a strictly increasing cofinal sequence `s : ℕ → S`.
    have hstep : ∀ (a b : S), ∃ t : S, max a b < t := fun a b ↦ hno_top (max a b)
    let s : ℕ → S := Nat.rec (e 0) fun n prev ↦ (hstep prev (e (n + 1))).choose
    have hs_mono : StrictMono s := strictMono_nat_of_lt_succ fun n ↦
      lt_of_le_of_lt (le_max_left _ _) (hstep (s n) (e (n + 1))).choose_spec
    have hs_cof : ∀ a : S, ∃ n : ℕ, a ≤ s n := fun a ↦ by
      obtain ⟨n, rfl⟩ := he a
      cases n with
      | zero => exact ⟨0, le_rfl⟩
      | succ n =>
        exact ⟨n + 1, (le_max_right (s n) (e (n + 1))).trans
          (hstep (s n) (e (n + 1))).choose_spec.le⟩
    have hs_tend : Tendsto (fun n ↦ (s n).val) atTop (𝓝 y) := by
      refine hStend.comp ?_
      rw [tendsto_atTop_atTop]
      intro a
      obtain ⟨n, hn⟩ := hs_cof a
      exact ⟨n, fun m hm ↦ hn.trans (hs_mono.monotone hm)⟩
    -- Pick indices `idx n ≥ k₀` with `x (idx n) = (s n).val`.
    have hidx_ex : ∀ n : ℕ, ∃ m : ℕ, k₀ ≤ m ∧ x m = (s n).val :=
      fun n ↦ hSsub (s n).property
    choose idx _ hidx_eq using hidx_ex
    have hidx_inj : Function.Injective idx := fun n₁ n₂ heq ↦ by
      have : (s n₁).val = (s n₂).val := by rw [← hidx_eq n₁, ← hidx_eq n₂, heq]
      exact hs_mono.injective (Subtype.ext this)
    -- Extract a strictly increasing `ψ : ℕ → ℕ` such that `idx ∘ ψ` is strictly increasing.
    have hnext : ∀ n : ℕ, ∃ m : ℕ, n < m ∧ idx n < idx m := fun n ↦ by
      have hfin : ({m : ℕ | m ≤ n ∨ idx m ≤ idx n}).Finite :=
        (Set.finite_le_nat n).union ((Set.finite_le_nat (idx n)).preimage hidx_inj.injOn)
      obtain ⟨m, hm⟩ := (Set.infinite_univ.sdiff hfin).nonempty
      have hm' : ¬(m ≤ n ∨ idx m ≤ idx n) := hm.2
      push Not at hm'
      exact ⟨m, hm'.1, hm'.2⟩
    let ψ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ (hnext prev).choose
    have hψ_mono : StrictMono ψ := strictMono_nat_of_lt_succ fun n ↦ (hnext (ψ n)).choose_spec.1
    have hidxψ_mono : StrictMono (idx ∘ ψ) :=
      strictMono_nat_of_lt_succ fun n ↦ (hnext (ψ n)).choose_spec.2
    refine ⟨y, trivial, idx ∘ ψ, hidxψ_mono, ?_⟩
    have hcomp : x ∘ (idx ∘ ψ) = fun n ↦ (s (ψ n)).val := funext fun n ↦ hidx_eq (ψ n)
    rw [hcomp]
    exact hs_tend.comp hψ_mono.tendsto_atTop

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.CountablyInfinite
section _Consolidated_021

/-!
# Countably infinite spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

variable {X Y : Type*}

/-- A set has cardinality aleph-null precisely when it is countable and not finite. -/
theorem cardinalityAleph0_iff_countable_not_finite :
    #X = ℵ₀ ↔ Countable X ∧ ¬ Finite X := by
  rw [le_antisymm_iff, mk_le_aleph0_iff, ← mk_lt_aleph0_iff, not_lt]

/-- A countably infinite set is countable. -/
theorem countable_of_cardinalityAleph0 (h : #X = ℵ₀) : Countable X :=
  (cardinalityAleph0_iff_countable_not_finite.mp h).1

/-- A countably infinite set cannot be finite. -/
theorem not_finite_of_cardinalityAleph0 (h : #X = ℵ₀) : ¬ Finite X :=
  (cardinalityAleph0_iff_countable_not_finite.mp h).2

/-- An infinite countable set has cardinality aleph-null. -/
theorem cardinalityAleph0_of_countable_not_finite [Countable X] (h : ¬ Finite X) : #X = ℵ₀ :=
  cardinalityAleph0_iff_countable_not_finite.mpr ⟨inferInstance, h⟩

/-- Countable infinity is invariant under homeomorphism. -/
theorem Homeomorph.cardinalityAleph0_iff [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X = ℵ₀ ↔ #Y = ℵ₀ := by
  rw [cardinalityAleph0_iff_countable_not_finite, cardinalityAleph0_iff_countable_not_finite,
    Homeomorph.countable_iff e, Homeomorph.finite_iff e]

end TopologyByExample

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.CountablyMetacompactDecreasing
section _Consolidated_022

/-!
# Decreasing closed sets and countable metacompactness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- Decreasing closed sets with empty intersection admit open supersets with
empty intersection in a countably metacompact space. -/
theorem exists_open_supersets_of_countablyMetacompactSpace
    {X : Type*} [TopologicalSpace X] [CountablyMetacompactSpace X]
    (F : ℕ → Set X) (hFc : ∀ n, IsClosed (F n)) (hFm : Antitone F)
    (hF : ⋂ n, F n = ∅) :
    ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ ⋂ n, G n = ∅ := by
  classical
  let U : ℕ → Set X := fun n ↦ (F n)ᶜ
  have hU : ⋃₀ range U = univ := by
    rw [sUnion_range]
    simp only [U, ← compl_iInter, hF, compl_empty]
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range U) (countable_range U) (forall_mem_range.mpr fun n ↦ (hFc n).isOpen_compl) hU
  have hex (v : V) : ∃ n, (v : Set X) ⊆ (F n)ᶜ := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hVU v v.property
    exact ⟨n, hn⟩
  choose idx hidx using hex
  let G (n : ℕ) : Set X := ⋃ v : V, ⋃ (_ : n < idx v), (v : Set X)
  refine ⟨G, fun n ↦ isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ hVo v v.property, ?_, ?_⟩
  · intro n x hx
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ x)
    have hi : n < idx ⟨v, hv⟩ := by
      by_contra hi
      exact hidx ⟨v, hv⟩ hxv (hFm (le_of_not_gt hi) hx)
    exact mem_iUnion₂.mpr ⟨⟨v, hv⟩, hi, hxv⟩
  · apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨N, hN⟩ := ((hVf x).image idx).bddAbove
    obtain ⟨v, hvN, hxv⟩ := mem_iUnion₂.mp (mem_iInter.mp hx N)
    exact (not_lt_of_ge (hN (mem_image_of_mem idx hxv))) hvN

/-- Dense ordinary interiors of traces give a Baire obstruction to countable
metacompactness, without requiring continuity of the trace map. -/
theorem not_countablyMetacompactSpace_of_dense_interiors
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [BaireSpace Y] [Nonempty Y]
    (e : Y → X) (F : ℕ → Set X) (hFc : ∀ n, IsClosed (F n)) (hFm : Antitone F)
    (hF : ⋂ n, F n = ∅)
    (hd : ∀ n U, IsOpen U → F n ⊆ U → Dense (interior (e ⁻¹' U))) :
    ¬ CountablyMetacompactSpace X := by
  intro h
  let := h
  obtain ⟨G, hGo, hFG, hG⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hF
  have hden := dense_iInter_of_isOpen (fun _ ↦ isOpen_interior)
    (fun n ↦ hd n (G n) (hGo n) (hFG n))
  obtain ⟨y, hy⟩ := hden.nonempty
  have hey : e y ∈ ⋂ n, G n :=
    mem_iInter.mpr fun n ↦ (show y ∈ e ⁻¹' G n from interior_subset (mem_iInter.mp hy n))
  simp only [hG, notMem_empty] at hey

/-- A Baire subspace obstructs countable metacompactness when every open
superset of each closed set in a decreasing null sequence meets it densely. -/
theorem not_countablyMetacompactSpace_of_dense_traces
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [BaireSpace Y] [Nonempty Y]
    (e : Y → X) (he : Continuous e) (F : ℕ → Set X)
    (hFc : ∀ n, IsClosed (F n)) (hFm : Antitone F) (hF : ⋂ n, F n = ∅)
    (hd : ∀ n U, IsOpen U → F n ⊆ U → Dense (e ⁻¹' U)) :
    ¬ CountablyMetacompactSpace X := by
  apply not_countablyMetacompactSpace_of_dense_interiors e F hFc hFm hF
  intro n U hU hFU
  simpa only [(hU.preimage he).interior_eq] using hd n U hU hFU

end TopologyByExample

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.CountableClosedMetacompactCover
section _Consolidated_023

/-!
# Countable closed covers by countably metacompact subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- Countable metacompactness is preserved under countable closed covers. -/
theorem countablyMetacompactSpace_of_countable_closed_cover (C : ℕ → Set X)
    (hc : ∀ k, IsClosed (C k)) (hcover : ⋃ k, C k = univ)
    (hmeta : ∀ k, CountablyMetacompactSpace (C k)) : CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hn
  · exact ⟨∅, by simp, hU, fun _ ↦ Set.toFinite _, by simp⟩
  obtain ⟨u, rfl⟩ := hUc.exists_eq_range hn
  have hu i := hUo (u i) (mem_range_self i)
  have hex (x : X) : ∃ i, x ∈ u i := by
    simpa only [sUnion_range, mem_iUnion] using (hU ▸ mem_univ x : x ∈ ⋃₀ range u)
  let v (n : ℕ) := ⋃ i ≤ n, u i
  have hv n : IsOpen (v n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i
  have hm : Monotone v := fun _ _ h _ hx ↦ by
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, hi.trans h, hxi⟩
  have hpieces (k : ℕ) : ∃ K : ℕ → Set X, (∀ n, IsClosed (K n)) ∧
      (∀ n, K n ⊆ v n) ∧ C k ⊆ ⋃ n, K n := by
    let F (n : ℕ) := ((↑) : C k → X) ⁻¹' (v n)ᶜ
    have hempty : ⋂ n, F n = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x hx
      obtain ⟨i, hi⟩ := hex x
      exact (mem_iInter.mp hx i) (mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩)
    let _ := hmeta k
    obtain ⟨G, ho, hFG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace F
      (fun n ↦ (hv n).isClosed_compl.preimage continuous_subtypeVal)
      (fun _ _ h ↦ preimage_mono (compl_subset_compl.mpr (hm h))) hempty
    refine ⟨fun n ↦ (↑) '' (G n)ᶜ, fun n ↦ (hc k).isClosedEmbedding_subtypeVal.isClosedMap
      _ (ho n).isClosed_compl, ?_, ?_⟩
    · rintro n _ ⟨y, hy, rfl⟩
      exact by_contra fun hh ↦ hy (hFG n hh)
    · intro x hx
      have h : ¬ ∀ n, (⟨x, hx⟩ : C k) ∈ G n := fun hh ↦
        (eq_empty_iff_forall_notMem.mp hG _) (mem_iInter.mpr hh)
      obtain ⟨i, hi⟩ := not_forall.mp h
      exact mem_iUnion.mpr ⟨i, ⟨⟨x,hx⟩, hi, rfl⟩⟩
  choose K hKc hKv hKC using hpieces
  let L (n : ℕ) := ⋃ k ∈ Finset.Iic n, ⋃ j ∈ Finset.Iic n, K k j
  have hLc n : IsClosed (L n) := isClosed_biUnion_finset fun k _ ↦
    isClosed_biUnion_finset fun j _ ↦ hKc k j
  have hLv n : L n ⊆ v n := by
    intro x hx
    obtain ⟨k, _, j, hj, hxj⟩ := by simpa [L] using hx
    exact hm hj (hKv k j hxj)
  have hL (x : X) : ∃ n, x ∈ L n := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hcover ▸ mem_univ x : x ∈ ⋃ k, C k)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hKC k hk)
    exact ⟨max k j, by simpa [L] using
      (show ∃ a ≤ max k j, ∃ b ≤ max k j, x ∈ K a b from
        ⟨k, le_max_left .., j, le_max_right .., hj⟩)⟩
  let W (i : ℕ) := u i \ ⋃ j ∈ Finset.range i, L j
  refine ⟨range W, forall_mem_range.mpr (fun i ↦ (hu i).sdiff
    (isClosed_biUnion_finset fun j _ ↦ hLc j)), ?_, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    let i := Nat.find (hex x)
    refine mem_sUnion_of_mem (show x ∈ W i from ⟨Nat.find_spec (hex x), ?_⟩) (mem_range_self i)
    intro hx
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
    obtain ⟨k, hkj, hxk⟩ := mem_iUnion₂.mp (hLv _ hxj)
    exact (Nat.find_min' (hex x) hxk).not_gt (hkj.trans_lt (Finset.mem_range.mp hj))
  · intro x
    obtain ⟨n, hn⟩ := hL x
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iic n).image W).subset
    rintro _ ⟨⟨_, i, rfl⟩, hxi, rfl⟩
    refine ⟨i, mem_Iic.mpr (le_of_not_gt (fun hi ↦ ?_)), rfl⟩
    exact hxi.2 (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hi, hn⟩)
  · rintro _ ⟨i, rfl⟩
    exact ⟨u i, mem_range_self _, sdiff_subset⟩

end TopologyByExample

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.CountableComplementMetacompact
section _Consolidated_024

/-!
# Countable metacompactness fails for the countable complement extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.CountableComplementExtension

/-- A rational tail after removing finitely many encoded rationals. -/
def rationalTail (n : ℕ) : Set CountableComplementExtension :=
  (fun q : ℚ ↦ toReal.symm (q : ℝ)) '' {q | n ≤ Encodable.encode q}

/-- Every tail is closed in the countable complement extension. -/
theorem isClosed_rationalTail (n : ℕ) : IsClosed (rationalTail n) := by
  have he : rationalTail n = toReal ⁻¹' (((↑) : ℚ → ℝ) ''
      {q | n ≤ Encodable.encode q}) := by
    ext x
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact ⟨q, hq, by simp⟩
    · rintro ⟨q, hq, hx⟩
      exact ⟨q, hq, toReal.injective (by simpa using hx)⟩
  rw [he]
  exact isClosed_preimage_of_countable ((Set.to_countable _).image _)

/-- The rational tails decrease. -/
theorem antitone_rationalTail : Antitone rationalTail := by
  intro m n hmn
  exact image_mono fun q hq ↦ hmn.trans hq

/-- The rational tails have empty intersection. -/
theorem iInter_rationalTail : ⋂ n, rationalTail n = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨q, _, hqx⟩ := mem_iInter.mp hx 0
  obtain ⟨r, hr, hrx⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have he : r = q := Rat.cast_injective (toReal.symm.injective (hrx.trans hqx.symm))
  subst r
  change Encodable.encode q + 1 ≤ Encodable.encode q at hr
  omega

/-- Each rational tail is dense in the ordinary real line. -/
theorem dense_image_rationalTail (n : ℕ) : Dense (toReal '' rationalTail n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨toReal.symm (q : ℝ), ⟨q, ?_, rfl⟩, by simp⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The countable complement extension is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace CountableComplementExtension := by
  let : BaireSpace CountableComplementExtension := baireSpace
  apply not_countablyMetacompactSpace_of_dense_traces id continuous_id rationalTail
    isClosed_rationalTail antitone_rationalTail iInter_rationalTail
  intro n W hW hFW
  change Dense W
  obtain ⟨U, hU, C, hC, rfl⟩ := isOpen_iff.mp hW
  have hUd : Dense U := (dense_image_rationalTail n).mono (by
    rintro y ⟨x, hx, rfl⟩
    exact (hFW hx).1)
  refine dense_iff_inter_open.mpr fun V hV ⟨x, hx⟩ ↦ ?_
  obtain ⟨Z, hZ, D, hD, rfl⟩ := isOpen_iff.mp hV
  obtain ⟨y, hyZ, hyU⟩ := hUd.inter_open_nonempty Z hZ ⟨toReal x, hx.1⟩
  obtain ⟨z, ⟨hzU, hzZ⟩, hzCD⟩ := ((hC.union hD).dense_compl ℝ).inter_open_nonempty
    (U ∩ Z) (hU.inter hZ) ⟨y, hyU, hyZ⟩
  refine ⟨toReal.symm z, ?_, ?_⟩ <;> simp only [mem_preimage, Equiv.apply_symm_apply]
  · exact ⟨hzZ, fun h ↦ hzCD (.inr h)⟩
  · exact ⟨hzU, fun h ↦ hzCD (.inl h)⟩

end TopologyByExample.CountableComplementExtension

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.CountablyMetacompactProducts
section _Consolidated_025

/-!
# Compact factors and countable metacompactness

The decreasing-closed-set criterion has a converse obtained by finite
intersections of open envelopes. Projection over a compact factor preserves
closedness and decreasing null intersections, so countable metacompactness
passes to products with compact spaces. No separation axiom is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Open envelopes of decreasing closed null sequences imply countable metacompactness. -/
theorem countablyMetacompactSpace_of_open_envelopes
    {X : Type*} [TopologicalSpace X]
    (henv : ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F → (⋂ n, F n) = ∅ →
      ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ (⋂ n, G n) = ∅) :
    CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hn
  · exact ⟨∅, by simp, hU, fun _ ↦ Set.toFinite _, by simp⟩
  obtain ⟨u, rfl⟩ := hUc.exists_eq_range hn
  have hu i := hUo (u i) (mem_range_self i)
  have hex (x : X) : ∃ i, x ∈ u i := by
    simpa only [sUnion_range, mem_iUnion] using (hU ▸ mem_univ x : x ∈ ⋃₀ range u)
  let F (n : ℕ) := (⋃ i ≤ n, u i)ᶜ
  have hFc n : IsClosed (F n) :=
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i).isClosed_compl
  have hFm : Antitone F := by
    intro n m hnm
    apply compl_subset_compl.mpr
    intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, hi.trans hnm, hxi⟩
  have hF : (⋂ n, F n) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨i, hi⟩ := hex x
    exact (mem_iInter.mp hx i) (mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩)
  obtain ⟨G, hGo, hFG, hG⟩ := henv F hFc hFm hF
  let W (n : ℕ) := u n ∩ ⋂ i ∈ Finset.range n, G i
  refine ⟨range W, forall_mem_range.mpr (fun n ↦
    (hu n).inter (isOpen_biInter_finset fun i _ ↦ hGo i)), ?_, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    let n := Nat.find (hex x)
    apply mem_sUnion_of_mem (t := W n) ?_ (mem_range_self n)
    refine ⟨Nat.find_spec (hex x), mem_iInter₂.mpr fun i hi ↦ hFG i ?_⟩
    intro hxi
    obtain ⟨j, hji, hxj⟩ := mem_iUnion₂.mp hxi
    exact (Nat.find_min' (hex x) hxj).not_gt (hji.trans_lt (Finset.mem_range.mp hi))
  · intro x
    have hnot : ¬∀ i, x ∈ G i := fun h ↦ by
      have hx : x ∈ ⋂ i, G i := mem_iInter.mpr h
      simp only [hG, notMem_empty] at hx
    obtain ⟨i, hi⟩ := not_forall.mp hnot
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iic i).image W).subset
    rintro _ ⟨⟨_, n, rfl⟩, hxn, rfl⟩
    refine ⟨n, mem_Iic.mpr (le_of_not_gt fun hin ↦ ?_), rfl⟩
    exact hi (mem_iInter₂.mp hxn.2 i (Finset.mem_range.mpr hin))
  · rintro _ ⟨n, rfl⟩
    exact ⟨u n, mem_range_self _, inter_subset_left⟩

/-- Products with compact spaces preserve countable metacompactness. -/
theorem countablyMetacompactSpace_prod_compact
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyMetacompactSpace X] [CompactSpace Y] : CountablyMetacompactSpace (X × Y) := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hFc hFm hF
  let P (n : ℕ) : Set X := Prod.fst '' F n
  have hPc n : IsClosed (P n) := isClosedMap_fst_of_compactSpace _ (hFc n)
  have hPm : Antitone P := fun _ _ h ↦ image_mono (hFm h)
  have hP : (⋂ n, P n) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    let K (n : ℕ) : Set Y := (fun y ↦ (x, y)) ⁻¹' F n
    have hKc n : IsClosed (K n) := (hFc n).preimage (continuous_const.prodMk continuous_id)
    have hKn n : (K n).Nonempty := by
      obtain ⟨p, hp, hpx⟩ := mem_iInter.mp hx n
      refine ⟨p.2, ?_⟩
      change (x, p.2) ∈ F n
      simpa only [← hpx, Prod.eta] using hp
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
      (fun n ↦ preimage_mono (hFm (Nat.le_succ n))) hKn (hKc 0).isCompact hKc
    have hxy : (x,y) ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦ mem_iInter.mp hy n
    simp only [hF, notMem_empty] at hxy
  obtain ⟨G, hGo, hPG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace P hPc hPm hP
  refine ⟨fun n ↦ Prod.fst ⁻¹' G n, fun n ↦ (hGo n).preimage continuous_fst,
    fun n p hp ↦ hPG n (mem_image_of_mem Prod.fst hp), ?_⟩
  rw [← preimage_iInter, hG, preimage_empty]

/-- A compact first factor also preserves countable metacompactness. -/
theorem countablyMetacompactSpace_compact_prod
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CountablyMetacompactSpace Y] : CountablyMetacompactSpace (X × Y) :=
  (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff
    (Homeomorph.prodComm Y X)).mp countablyMetacompactSpace_prod_compact

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.CountablyParacompactSubmetrizable
section _Consolidated_026

/-!
# Countably paracompact submetrizable spaces are regular

Let `X` be countably paracompact and submetrizable, `F` closed and `x ∉ F`. A continuous function
`f` vanishing exactly at `x` (the distance to `x` for a coarser metric) gives the countable open
cover of `X` by `Fᶜ` and the sets `{f > 1 / (n + 1)}`. The members of a locally finite open
refinement that meet `F` lie in sets `{f > 1 / (n + 1)}`, so their closures miss `x`; by local
finiteness the closure of their union is the union of their closures, so their union is an open
set containing `F` whose closure misses `x`. Hence `X` is regular.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a submetrizable space every point is the zero set of a continuous real function. -/
theorem SubmetrizableSpace.exists_continuous_eq_zero_iff [h : SubmetrizableSpace X] (x : X) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ y, f y = 0 ↔ y = x := by
  obtain ⟨t, hle, hm⟩ := h.exists_metrizable_le
  let m : MetricSpace X := @TopologicalSpace.metrizableSpaceMetric X t hm
  refine ⟨fun y => @dist X m.toDist y x, continuous_le_dom hle ?_, fun y => @dist_eq_zero X m _ _⟩
  let _ := m
  exact continuous_id.dist continuous_const

/-- Countably paracompact submetrizable spaces are regular. -/
theorem regularSpace_of_countablyParacompactSpace_of_submetrizableSpace
    [CountablyParacompactSpace X] [SubmetrizableSpace X] : RegularSpace X := by
  classical
  refine ⟨fun {F x} hF hx => ?_⟩
  obtain ⟨f, hf, hf0⟩ := SubmetrizableSpace.exists_continuous_eq_zero_iff x
  let U : Set (Set X) := insert Fᶜ (range fun n : ℕ => {y | 1 / ((n : ℝ) + 1) < |f y|})
  have hUc : U.Countable := (countable_range _).insert _
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro u (rfl | ⟨n, rfl⟩)
    · exact hF.isOpen_compl
    · exact isOpen_lt continuous_const hf.abs
  have hUcov : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun y => ?_
    by_cases hy : y ∈ F
    · have hne : f y ≠ 0 := fun h0 => hx (((hf0 y).1 h0) ▸ hy)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hne)
      exact ⟨_, mem_insert_of_mem _ ⟨n, rfl⟩, hn⟩
    · exact ⟨Fᶜ, mem_insert _ _, hy⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement U hUc hUo hUcov
  let g : V → Set X := fun v => if (v.val ∩ F).Nonempty then v.val else ∅
  have hglf : LocallyFinite g := hVlf.subset fun v => by
    simp only [g]; split_ifs <;> simp
  have hgo : IsOpen (⋃ v, g v) := isOpen_iUnion fun v => by
    simp only [g]; split_ifs
    · exact hVo v v.property
    · exact isOpen_empty
  have hFsub : F ⊆ ⋃ v, g v := by
    intro y hy
    obtain ⟨v, hv, hyv⟩ := (hVcov ▸ mem_univ y : y ∈ ⋃₀ V)
    refine mem_iUnion.2 ⟨⟨v, hv⟩, ?_⟩
    have hne : (v ∩ F).Nonempty := ⟨y, hyv, hy⟩
    simp only [g, hne, ite_true]
    exact hyv
  have hxcl : x ∉ closure (⋃ v, g v) := by
    rw [hglf.closure_iUnion]
    simp only [mem_iUnion, not_exists]
    intro v hxv
    simp only [g] at hxv
    split_ifs at hxv with hvF
    · obtain ⟨u, hu, hvu⟩ := hVref v v.property
      rcases hu with rfl | ⟨n, rfl⟩
      · obtain ⟨y, hyv, hyF⟩ := hvF
        exact hvu hyv hyF
      · have hcl : closure (v : Set X) ⊆ {y | 1 / ((n : ℝ) + 1) ≤ |f y|} :=
          closure_minimal (fun y hy => show 1 / ((n : ℝ) + 1) ≤ |f y| from le_of_lt (hvu hy))
            (isClosed_le continuous_const hf.abs)
        have := hcl hxv
        simp only [mem_ofPred_eq, (hf0 x).2 rfl, abs_zero] at this
        exact absurd this (not_le.2 Nat.one_div_pos_of_nat)
    · simp at hxv
  exact Filter.disjoint_iff.2 ⟨_, hgo.mem_nhdsSet.2 hFsub, _,
    isClosed_closure.isOpen_compl.mem_nhds hxcl,
    disjoint_compl_right.mono_right (compl_subset_compl.2 subset_closure)⟩

end TopologyByExample

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.CoveringDegree
section _Consolidated_027

/-!
# Cardinal bounds for open subcovers

The Lindelöf degree is the least infinite cardinal bounding the size of an
open subcover. Relative covering bounds keep ambient open sets, which makes
closed-subspace inheritance available without changing carriers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] {S : Set X} {κ μ : Cardinal.{u}}

/-- Every ambient open cover of a set has a subcover with at most `κ` members. -/
def HasCoverBound (S : Set X) (κ : Cardinal.{u}) : Prop :=
  ∀ B : Set (Set X), (∀ U ∈ B, IsOpen U) → S ⊆ ⋃₀ B →
    ∃ C ⊆ B, #C ≤ κ ∧ S ⊆ ⋃₀ C

/-- A larger cardinal is also a covering bound. -/
theorem HasCoverBound.mono (h : HasCoverBound S κ) (hκμ : κ ≤ μ) :
    HasCoverBound S μ := by
  intro B hB hSB
  obtain ⟨C, hCB, hC, hSC⟩ := h B hB hSB
  exact ⟨C, hCB, hC.trans hκμ, hSC⟩

/-- The set-family covering bound also selects a small subset of an indexing type. -/
theorem HasCoverBound.indexed {ι : Type u} (h : HasCoverBound S κ)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hcov : S ⊆ ⋃ i, U i) :
    ∃ I : Set ι, #I ≤ κ ∧ S ⊆ ⋃ i ∈ I, U i := by
  classical
  obtain ⟨C, hCU, hC, hcovC⟩ := h (range U)
    (fun V ⟨i, hi⟩ => hi ▸ hU i) (by simpa only [sUnion_range] using hcov)
  choose f hf using fun V : C => hCU V.property
  refine ⟨range f, mk_range_le.trans hC, ?_⟩
  intro x hx
  obtain ⟨V, hVC, hxV⟩ := hcovC hx
  apply mem_iUnion₂.mpr
  refine ⟨f ⟨V, hVC⟩, mem_range_self _, ?_⟩
  simpa only [hf ⟨V, hVC⟩] using hxV

/-- A cover of a nonempty set has a subcover enumerated by a representative of its bound. -/
theorem HasCoverBound.enumerated {ι : Type u} (h : HasCoverBound S κ) (hS : S.Nonempty)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hcov : S ⊆ ⋃ i, U i) :
    ∃ f : κ.out → ι, S ⊆ ⋃ i, U (f i) := by
  classical
  obtain ⟨I, hI, hcovI⟩ := h.indexed U hU hcov
  have : Nonempty I := by
    obtain ⟨x, hx⟩ := hS
    obtain ⟨i, hi, _⟩ := mem_iUnion₂.mp (hcovI hx)
    exact ⟨⟨i, hi⟩⟩
  obtain ⟨e⟩ : Nonempty (I ↪ κ.out) := by
    apply (Cardinal.le_def I κ.out).mp
    simpa only [mk_out] using hI
  let g : κ.out → I := Function.invFun e
  have hg : Function.Surjective g := Function.invFun_surjective e.injective
  refine ⟨fun i => (g i).val, ?_⟩
  intro x hx
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hcovI hx)
  obtain ⟨i, hi⟩ := hg ⟨j, hj⟩
  exact mem_iUnion.mpr ⟨i, by simpa only [hi] using hxj⟩

/-- Every set has a covering bound given by the number of all ambient subsets. -/
theorem hasCoverBound_cardinal_sets (S : Set X) : HasCoverBound S #(Set X) := by
  intro B _ hSB
  exact ⟨B, Subset.rfl, mk_set_le B, hSB⟩

/-- A Lindelöf set has the countable covering bound. -/
theorem IsLindelof.hasCoverBound (hS : IsLindelof S) : HasCoverBound S ℵ₀ := by
  intro B hB hSB
  have hcov : S ⊆ ⋃ U ∈ B, U := by simpa only [sUnion_eq_biUnion] using hSB
  obtain ⟨C, hCB, hCc, hSC⟩ := hS.elim_countable_subcover_image hB hcov
  have : Countable C := hCc.to_subtype
  exact ⟨C, hCB, mk_le_aleph0, by simpa only [sUnion_eq_biUnion] using hSC⟩

/-- Closed sets inherit a covering bound from the whole space. -/
theorem HasCoverBound.closed_subset (h : HasCoverBound (univ : Set X) κ)
    (hS : IsClosed S) : HasCoverBound S κ := by
  classical
  intro B hB hSB
  have hopen : ∀ U ∈ insert Sᶜ B, IsOpen U := by
    intro U hU
    rcases mem_insert_iff.mp hU with rfl | hU
    · exact hS.isOpen_compl
    · exact hB U hU
  have hcov : (univ : Set X) ⊆ ⋃₀ insert Sᶜ B := by
    intro x _
    by_cases hx : x ∈ S
    · obtain ⟨U, hUB, hxU⟩ := hSB hx
      exact mem_sUnion.mpr ⟨U, mem_insert_of_mem _ hUB, hxU⟩
    · exact mem_sUnion.mpr ⟨Sᶜ, mem_insert _ _, hx⟩
  obtain ⟨C, hCB, hC, hcovC⟩ := h _ hopen hcov
  refine ⟨C ∩ B, inter_subset_right, ?_, ?_⟩
  · exact (mk_subtype_le_of_subset inter_subset_left).trans hC
  · intro x hx
    obtain ⟨U, hUC, hxU⟩ := hcovC (mem_univ x)
    have hUB : U ∈ B := by
      rcases mem_insert_iff.mp (hCB hUC) with rfl | hUB
      · exact False.elim (hxU hx)
      · exact hUB
    exact mem_sUnion.mpr ⟨U, ⟨hUC, hUB⟩, hxU⟩

/-- The least infinite bound on sizes of open subcovers. -/
noncomputable def lindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ | ℵ₀ ≤ κ ∧ HasCoverBound (univ : Set X) κ}

private theorem covering_cardinals_nonempty (X : Type u) [TopologicalSpace X] :
    {κ : Cardinal.{u} | ℵ₀ ≤ κ ∧ HasCoverBound (univ : Set X) κ}.Nonempty :=
  ⟨max ℵ₀ #(Set X), le_max_left _ _,
    (hasCoverBound_cardinal_sets univ).mono (le_max_right _ _)⟩

/-- Lindelöf degree uses the convention of being at least countably infinite. -/
theorem aleph0_le_lindelofDegree : ℵ₀ ≤ lindelofDegree X :=
  (csInf_mem (covering_cardinals_nonempty X)).1

/-- The minimum defining Lindelöf degree is itself a covering bound. -/
theorem hasCoverBound_lindelofDegree :
    HasCoverBound (univ : Set X) (lindelofDegree X) :=
  (csInf_mem (covering_cardinals_nonempty X)).2

/-- An infinite covering bound bounds Lindelöf degree. -/
theorem HasCoverBound.lindelofDegree_le (h : HasCoverBound (univ : Set X) κ)
    (hκ : ℵ₀ ≤ κ) : lindelofDegree X ≤ κ :=
  csInf_le' ⟨hκ, h⟩

/-- Above aleph-zero, the degree inequality is equivalent to the subcover property. -/
theorem lindelofDegree_le_iff (hκ : ℵ₀ ≤ κ) :
    lindelofDegree X ≤ κ ↔ HasCoverBound (univ : Set X) κ :=
  ⟨fun h => hasCoverBound_lindelofDegree.mono h,
    fun h => h.lindelofDegree_le hκ⟩

/-- Every Lindelöf space, including a finite or empty one, has degree aleph-zero. -/
theorem lindelofDegree_eq_aleph0 [LindelofSpace X] : lindelofDegree X = ℵ₀ :=
  le_antisymm ((IsLindelof.hasCoverBound
    (isLindelof_univ : IsLindelof (univ : Set X))).lindelofDegree_le le_rfl)
    aleph0_le_lindelofDegree

/-- A closed set has the covering bound of the whole space. -/
theorem IsClosed.hasCoverBound_lindelofDegree (hS : IsClosed S) :
    HasCoverBound S (lindelofDegree X) :=
  (CardinalFunctions.hasCoverBound_lindelofDegree (X := X)).closed_subset hS

end TopologyByExample.CardinalFunctions

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.CrookedPlaneRefinement
section _Consolidated_028

/-!
# Quantitative crooked plane chains

A finite crooked walk is drawn by a thin plane chart. The estimates separate
the horizontal integer-level error from the vertical chart thickness, allowing
both closure refinement and arbitrarily small metric crookedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set NNReal

namespace TopologyByExample.PseudoArcChains

/-- Draw a crooked integer walk as an open chain in a thin plane strip. -/
def CrookedWalk.planeChain {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    (ε η : ℝ) (hε : 0 < ε) (hη : 0 < η) : OpenChain (ℝ × ℝ) :=
  (rectangleChain w.length (1 / (w.length : ℝ)) η
    (by have := w.length_pos hn; positivity) hη).map
    (traversalChart w.normalized w.continuous_normalized ε hε.ne')

/-- Every closed link lies in a small rectangle about its normalized integer height. -/
theorem CrookedWalk.planeChain_closure_bounds {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η)
    (i : Fin (w.length + 1)) {z : ℝ × ℝ}
    (hz : z ∈ closure ((w.planeChain hn ε η hε hη).link i)) :
    |z.1 - (w.value i.val : ℝ) / n| ≤ 1 / (n : ℝ) + η ∧
      |z.2| ≤ ε * (2 + η) := by
  have hL : (0 : ℝ) < w.length := by exact_mod_cast w.length_pos hn
  have hL₁ : (1 : ℝ) ≤ w.length := by exact_mod_cast w.length_pos hn
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  let δ := 1 / (w.length : ℝ)
  have hδ : 0 < δ := by dsimp [δ]; positivity
  have hδL : δ * w.length = 1 := by dsimp [δ]; field_simp
  have hLδ : (w.length : ℝ) * δ = 1 := by nlinarith
  have hδ₁ : δ ≤ 1 := by dsimp [δ]; exact (div_le_one hL).mpr hL₁
  have hi : i.val ≤ w.length := by omega
  have hi' : (i.val : ℝ) ≤ w.length := by exact_mod_cast hi
  change z ∈ closure ((traversalChart w.normalized w.continuous_normalized ε hε.ne') ''
    rectangleLink δ η i.val) at hz
  rw [← Homeomorph.image_closure, closure_rectangleLink hδ hη] at hz
  obtain ⟨⟨t, s⟩, ⟨ht, hs⟩, rfl⟩ := hz
  have hcenter : 0 ≤ δ * i.val ∧ δ * i.val ≤ 1 :=
    ⟨by positivity, (mul_le_mul_of_nonneg_left hi' hδ.le).trans_eq hδL⟩
  have ht₁ := mul_le_mul_of_nonneg_left ht.1 hL.le
  have ht₂ := mul_le_mul_of_nonneg_left ht.2 hL.le
  have hLi : (w.length : ℝ) * (δ * i.val) = i.val := by
    rw [← mul_assoc, hLδ, one_mul]
  have hparameter : |(w.length : ℝ) * t - i.val| ≤ 1 := by
    apply abs_le.mpr
    constructor <;> dsimp at ht₁ ht₂ ⊢ <;> nlinarith
  have hhorizontal := (w.normalized_vertex_bound hn i.val hi t).trans
    (div_le_div_of_nonneg_right hparameter hn'.le)
  have hhorizontal' := abs_le.mp hhorizontal
  have hp := w.normalized_mem hn t
  have htbound : -1 ≤ t ∧ t ≤ 2 := by
    dsimp at ht
    constructor <;> nlinarith [ht.1, ht.2, hcenter.1, hcenter.2]
  dsimp only [traversalChart]
  constructor
  · apply abs_le.mpr
    constructor <;> dsimp at hs ⊢ <;> linarith [hhorizontal'.1, hhorizontal'.2, hs.1, hs.2]
  · change |ε * (t - w.normalized t - s)| ≤ ε * (2 + η)
    rw [abs_mul, abs_of_pos hε]
    apply mul_le_mul_of_nonneg_left _ hε.le
    apply abs_le.mpr
    constructor <;> dsimp at hs ⊢ <;> linarith [htbound.1, htbound.2, hp.1, hp.2, hs.1, hs.2]

/-- Links at nearly equal integer levels are uniformly close in the plane. -/
theorem CrookedWalk.planeChain_dist_bound {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) (i j : Fin (w.length + 1))
    (hij : |w.value i.val - w.value j.val| ≤ 2) {x y : ℝ × ℝ}
    (hx : x ∈ (w.planeChain hn ε η hε hη).link i)
    (hy : y ∈ (w.planeChain hn ε η hε hη).link j) :
    dist x y ≤ max (4 / (n : ℝ) + 2 * η) (2 * ε * (2 + η)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hxi := w.planeChain_closure_bounds hn hε hη i (subset_closure hx)
  have hyj := w.planeChain_closure_bounds hn hε hη j (subset_closure hy)
  have hlevels : |(w.value i.val : ℝ) / n - (w.value j.val : ℝ) / n| ≤ 2 / (n : ℝ) := by
    rw [div_sub_div_same, abs_div, abs_of_pos hn']
    apply div_le_div_of_nonneg_right _ hn'.le
    exact_mod_cast hij
  have hx₁ := abs_le.mp hxi.1
  have hy₁ := abs_le.mp hyj.1
  have hlev := abs_le.mp hlevels
  have hx₂ := abs_le.mp hxi.2
  have hy₂ := abs_le.mp hyj.2
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  apply max_le_max
  · apply abs_le.mpr
    simp only [div_eq_mul_inv, one_mul] at hx₁ hy₁ hlev ⊢
    constructor <;> linarith [hx₁.1, hx₁.2, hy₁.1, hy₁.2, hlev.1, hlev.2]
  · apply abs_le.mpr
    constructor <;> nlinarith [hx₂.1, hx₂.2, hy₂.1, hy₂.2]

/-- A sufficiently fine and thin drawn walk is metrically crooked. -/
theorem CrookedWalk.metricCrooked_planeChain {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η ρ : ℝ} (hε : 0 < ε) (hη : 0 < η)
    (hsmall : max (4 / (n : ℝ) + 2 * η) (2 * ε * (2 + η)) < ρ) :
    (w.planeChain hn ε η hε hη).MetricCrooked ρ := by
  intro i j hij
  have hjL : j.val < w.length + 1 := j.isLt
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := w.return_levels
    (show i.val ≤ j.val from hij) (show j.val ≤ w.length by omega)
  have hkL : k < w.length + 1 := by omega
  have hlL : l < w.length + 1 := by omega
  refine ⟨⟨k, hkL⟩, ⟨l, hlL⟩, hik, hkl, hlj, ?_, ?_⟩
  · intro x hx y hy
    exact (w.planeChain_dist_bound hn hε hη ⟨k, hkL⟩ j hk hx hy).trans_lt hsmall
  · intro x hx y hy
    exact (w.planeChain_dist_bound hn hε hη ⟨l, hlL⟩ i hl hx hy).trans_lt hsmall

/-- A fine drawn walk closure-refines any sufficiently wide straight chain. -/
theorem CrookedWalk.planeChain_closureRefines {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    (N : ℕ) (hN : 0 < N) {ε η H : ℝ} (hε : 0 < ε) (hη : 0 < η) (hH : 0 < H)
    (hwide : 1 / (n : ℝ) + η < (1 / (N : ℝ)) / 4)
    (hthin : ε * (2 + η) < H) :
    (w.planeChain hn ε η hε hη).ClosureRefines
      (rectangleChain N (1 / (N : ℝ)) H (by positivity) hH) := by
  intro i
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hi : i.val ≤ w.length := by have hil : i.val < w.length + 1 := i.isLt; omega
  have hb := w.bounds i.val hi
  have hheight : (w.value i.val : ℝ) / n ∈ Icc (0 : ℝ) ((1 / (N : ℝ)) * N) := by
    rw [one_div_mul_cancel hN'.ne']
    exact ⟨div_nonneg (by exact_mod_cast hb.1) hn'.le,
      (div_le_one hn').mpr (by exact_mod_cast hb.2)⟩
  obtain ⟨j, hj⟩ := exists_nearby_rectangle_center N (one_div_pos.mpr hN') hheight
  refine ⟨j, ?_⟩
  intro z hz
  obtain ⟨hx, hy⟩ := w.planeChain_closure_bounds hn hε hη i hz
  have hx' := abs_le.mp hx
  have hj' := abs_le.mp hj
  have hy' := abs_le.mp hy
  change z ∈ rectangleLink (1 / (N : ℝ)) H j.val
  constructor
  · constructor <;> linarith [hx'.1, hx'.2, hj'.1, hj'.2]
  · constructor <;> linarith [hy'.1, hy'.2]

/-- The drawn walk retains the origin. -/
theorem CrookedWalk.zero_mem_planeChain {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    (0, 0) ∈ (w.planeChain hn ε η hε hη).support := by
  rw [planeChain, OpenChain.support_map]
  refine ⟨(0, 0), zero_mem_rectangleChain w.length _ hη, ?_⟩
  exact traversalChart_zero w.normalized w.continuous_normalized hε.ne' w.normalized_zero

/-- The drawn walk retains the other endpoint of the unit interval. -/
theorem CrookedWalk.one_mem_planeChain {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    (1, 0) ∈ (w.planeChain hn ε η hε hη).support := by
  have hL : (w.length : ℝ) ≠ 0 := by exact_mod_cast (w.length_pos hn).ne'
  rw [planeChain, OpenChain.support_map]
  refine ⟨(1, 0), ?_, ?_⟩
  · simpa only [one_div_mul_cancel hL] using end_mem_rectangleChain w.length
      (show 0 < 1 / (w.length : ℝ) by have := w.length_pos hn; positivity) hη
  · exact traversalChart_one w.normalized w.continuous_normalized hε.ne' (w.normalized_one hn)

/-- Every straight chain has arbitrarily crooked closure refinements obtained from actual walks. -/
theorem exists_crooked_plane_refinement (N : ℕ) (hN : 0 < N) {H ρ : ℝ}
    (hH : 0 < H) (hρ : 0 < ρ) :
    ∃ (n : ℕ) (hn : 0 < n) (ε η : ℝ) (hε : 0 < ε) (hη : 0 < η),
      let D := (crookedWalk n).planeChain hn ε η hε hη
      D.ClosureRefines (rectangleChain N (1 / (N : ℝ)) H (by positivity) hH) ∧
        D.MetricCrooked ρ := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  let q := min ((1 / (N : ℝ)) / 16) (ρ / 16)
  have hq : 0 < q := by dsimp [q]; positivity
  have hqN : q ≤ (1 / (N : ℝ)) / 16 := min_le_left _ _
  have hqρ : q ≤ ρ / 16 := min_le_right _ _
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hq
  let n := m + 1
  have hn : 0 < n := Nat.succ_pos m
  have hnsmall : 1 / (n : ℝ) < q := by simpa [n] using hm
  let ε := min H ρ / (4 * (2 + q))
  have hε : 0 < ε := by dsimp [ε]; positivity
  have heq : ε * (2 + q) = min H ρ / 4 := by
    dsimp [ε]
    field_simp
  have hthin : ε * (2 + q) < H := by
    rw [heq]
    have h := min_le_left H ρ
    linarith
  refine ⟨n, hn, ε, q, hε, hq, ?_, ?_⟩
  · exact (crookedWalk n).planeChain_closureRefines hn N hN hε hq hH
      (by linarith) hthin
  · apply (crookedWalk n).metricCrooked_planeChain hn hε hq
    apply max_lt
    · have he : 4 / (n : ℝ) = 4 * (1 / (n : ℝ)) := by ring
      rw [he]
      linarith
    · rw [mul_assoc, heq]
      have h := min_le_right H ρ
      linarith

end TopologyByExample.PseudoArcChains

end
end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.DiscreteCompactExtension
section _Consolidated_029

/-!
# Adjoining limits to a discrete family of compact open sets

Partition a discrete family of compact open subsets into countable sequences.
Replacing each sequence by its one-point compactification adjoins one limit point
per sequence. The original space embeds as an open subspace. The new points have
compact clopen tail neighbourhoods. The construction leaves the complement of the
original pieces unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.DiscreteCompactExtension

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- A discrete collection of compact clopen pieces, grouped into sequences. -/
structure Data where
  /-- Compact clopen pieces, indexed by sequence and position. -/
  piece : ι × ℕ → Set X
  /-- The pieces form a discrete family throughout the old space. -/
  discrete : IsDiscreteFamily piece
  /-- Every piece is clopen. -/
  clopen : ∀ i, IsClopen (piece i)
  /-- Every piece is compact. -/
  compact : ∀ i, IsCompact (piece i)

namespace Data

variable (D : Data (X := X) (ι := ι))

/-- The untouched part of the old space. -/
def remainder : Set X := (⋃ i, D.piece i)ᶜ

/-- The untouched part is clopen. -/
theorem isClopen_remainder : IsClopen D.remainder :=
  ⟨(isOpen_iUnion fun i ↦ (D.clopen i).isOpen).isClosed_compl,
    D.discrete.isOpen_compl_iUnion D.clopen⟩

/-- The old space expressed as the sum of its open pieces. -/
abbrev Pieces := D.remainder ⊕ Σ j, Σ n, D.piece (j, n)

/-- The projection from the decomposition to the original space. -/
def projection : D.Pieces → X := Sum.elim Subtype.val (fun x ↦ x.2.2.val)

/-- The open-piece projection is bijective. -/
theorem bijective_projection : Function.Bijective D.projection := by
  classical
  constructor
  · rintro (x | ⟨j, n, x⟩) (y | ⟨k, m, y⟩) h
    · exact congrArg Sum.inl (Subtype.ext h)
    · change x.val = y.val at h
      exact False.elim (x.property (mem_iUnion.2 ⟨(k, m), h ▸ y.property⟩))
    · change x.val = y.val at h
      exact False.elim (y.property (mem_iUnion.2 ⟨(j, n), h ▸ x.property⟩))
    · change x.val = y.val at h
      have hi : (j, n) = (k, m) := by
        by_contra hi
        exact disjoint_left.1 (D.discrete.pairwiseDisjoint hi) x.property (h ▸ y.property)
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hi
      have hxy : x = y := Subtype.ext h
      subst y
      rfl
  · intro x
    by_cases hx : ∃ i, x ∈ D.piece i
    · obtain ⟨⟨j, n⟩, hx⟩ := hx
      exact ⟨.inr ⟨j, n, x, hx⟩, rfl⟩
    · exact ⟨.inl ⟨x, fun h ↦ hx (mem_iUnion.1 h)⟩, rfl⟩

/-- The old topology is exactly the sum of the indicated pieces. -/
def oldHomeomorph : D.Pieces ≃ₜ X :=
  (Equiv.ofBijective D.projection D.bijective_projection).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim
      (continuous_sigma fun _ ↦ continuous_sigma fun _ ↦ continuous_subtypeVal))
    (D.isClopen_remainder.isOpen.isOpenMap_subtypeVal.sumElim
      (isOpenMap_sigma.2 fun j ↦ isOpenMap_sigma.2 fun n ↦
        (D.clopen (j, n)).isOpen.isOpenMap_subtypeVal))

/-- The extension in its sum-space representation. -/
abbrev Model := D.remainder ⊕ Σ j, OnePoint (Σ n, D.piece (j, n))

/-- Inclusion of the old pieces in the sum-space extension. -/
def includePieces : D.Pieces → D.Model :=
  Sum.map id (Sigma.map id (fun _ x ↦ OnePoint.some x))

/-- The old pieces form an open subspace of the extension. -/
theorem isOpenEmbedding_includePieces : IsOpenEmbedding D.includePieces := by
  have hσ : IsOpenEmbedding (Sigma.map id (fun _ x ↦ OnePoint.some x) :
      (Σ j, Σ n, D.piece (j, n)) → Σ j, OnePoint (Σ n, D.piece (j, n))) := by
    rw [Topology.isOpenEmbedding_sigmaMap Function.injective_id]
    intro j
    exact OnePoint.isOpenEmbedding_coe
  exact .of_continuous_injective_isOpenMap
    (continuous_id.sumMap hσ.continuous)
    (Function.injective_id.sumMap hσ.injective) (IsOpenMap.id.sumMap hσ.isOpenMap)

/-- The old point corresponding to a point of the original space. -/
def old (x : X) : D.Model := D.includePieces (D.oldHomeomorph.symm x)

/-- The original space is an open subspace of the extension. -/
theorem isOpenEmbedding_old : IsOpenEmbedding D.old :=
  D.isOpenEmbedding_includePieces.comp D.oldHomeomorph.symm.isOpenEmbedding

/-- The old-point map agrees with the inclusion on each piece. -/
@[simp]
theorem old_projection (x : D.Pieces) : D.old (D.projection x) = D.includePieces x := by
  change D.includePieces (D.oldHomeomorph.symm (D.oldHomeomorph x)) = _
  rw [D.oldHomeomorph.symm_apply_apply]

/-- On the untouched complement, the old-point map is the left inclusion. -/
@[simp]
theorem old_of_remainder (x : D.remainder) : D.old x.val = Sum.inl x :=
  D.old_projection (.inl x)

/-- On a compact piece, the old-point map is the corresponding summand inclusion. -/
@[simp]
theorem old_of_piece (j : ι) (n : ℕ) (x : D.piece (j, n)) :
    D.old x.val = Sum.inr ⟨j, OnePoint.some ⟨n, x⟩⟩ :=
  D.old_projection (.inr ⟨j, n, x⟩)

/-- The new point at the end of a sequence of pieces. -/
def added (j : ι) : D.Model := .inr ⟨j, ∞⟩

/-- No old point is one of the added points. -/
theorem old_ne_added (x : X) (j : ι) : D.old x ≠ D.added j := by
  obtain ⟨z, rfl⟩ := D.bijective_projection.surjective x
  rw [D.old_projection]
  rcases z with x | ⟨k, n, x⟩
  · simp [includePieces, added]
  · change Sum.inr ⟨k, OnePoint.some ⟨n, x⟩⟩ ≠
      (Sum.inr ⟨j, ∞⟩ : D.Model)
    intro h
    have hkj := congrArg Sigma.fst (Sum.inr.inj h)
    change k = j at hkj
    subst j
    simp at h

/-- The extension has precisely the original points and one point per sequence. -/
theorem bijective_pointMap : Function.Bijective (Sum.elim D.old D.added) := by
  constructor
  · rintro (x | j) (y | k) h
    · exact congrArg Sum.inl (D.isOpenEmbedding_old.injective h)
    · exact False.elim (D.old_ne_added x k h)
    · exact False.elim (D.old_ne_added y j h.symm)
    · exact congrArg Sum.inr (congrArg Sigma.fst (Sum.inr.inj h))
  · rintro (x | ⟨j, x⟩)
    · exact ⟨Sum.inl x.val, D.old_of_remainder x⟩
    · induction x using OnePoint.rec with
      | infty => exact ⟨Sum.inr j, rfl⟩
      | coe x => exact ⟨Sum.inl x.2.val, D.old_of_piece j x.1 x.2⟩

/-- The exact underlying-set identification, before transporting the topology. -/
def pointEquiv : X ⊕ ι ≃ D.Model :=
  Equiv.ofBijective (Sum.elim D.old D.added) D.bijective_pointMap

/-- Inclusion of one compactified sequence into the extension. -/
def component (j : ι) : OnePoint (Σ n, D.piece (j, n)) → D.Model :=
  fun x ↦ .inr ⟨j, x⟩

/-- Every compactified sequence is an open subspace. -/
theorem isOpenEmbedding_component (j : ι) : IsOpenEmbedding (D.component j) :=
  IsOpenEmbedding.inr.comp IsOpenEmbedding.sigmaMk

/-- Compactness of each of the old compact pieces as a subtype. -/
instance compactSpace_piece (j : ι) (n : ℕ) : CompactSpace (D.piece (j, n)) :=
  isCompact_iff_compactSpace.1 (D.compact (j, n))

/-- A tail of a compactified sequence, viewed in the whole extension. -/
def tail (j : ι) (m : ℕ) : Set D.Model :=
  D.component j '' CompactSequence.tail (fun n ↦ D.piece (j, n)) m

/-- Every such tail contains its new point. -/
theorem added_mem_tail (j : ι) (m : ℕ) : D.added j ∈ D.tail j m :=
  mem_image_of_mem _ (CompactSequence.infty_mem_tail _ _)

/-- The new point has the expected countable tail neighbourhood basis. -/
theorem hasBasis_nhds_added (j : ι) :
    (𝓝 (D.added j)).HasBasis (fun _ : ℕ ↦ True) (D.tail j) := by
  rw [show D.added j = D.component j ∞ from rfl,
    ← (D.isOpenEmbedding_component j).map_nhds_eq]
  exact (CompactSequence.hasBasis_nhds_infty _).map _

/-- Every tail is open in the extension. -/
theorem isOpen_tail (j : ι) (m : ℕ) : IsOpen (D.tail j m) :=
  (D.isOpenEmbedding_component j).isOpenMap _ (CompactSequence.isClopen_tail _ m).isOpen

/-- Every tail is compact in the extension. -/
theorem isCompact_tail (j : ι) (m : ℕ) : IsCompact (D.tail j m) :=
  (CompactSequence.isCompact_tail _ m).image (D.isOpenEmbedding_component j).continuous

/-- Every tail is closed in the extension. -/
theorem isClosed_tail (j : ι) (m : ℕ) : IsClosed (D.tail j m) :=
  (IsClosedEmbedding.inr.comp IsClosedEmbedding.sigmaMk).isClosedMap _
    (CompactSequence.isClopen_tail (fun n ↦ D.piece (j, n)) m).isClosed

/-- Every tail is clopen in the extension. -/
theorem isClopen_tail (j : ι) (m : ℕ) : IsClopen (D.tail j m) :=
  ⟨D.isClosed_tail j m, D.isOpen_tail j m⟩

end Data

end TopologyByExample.DiscreteCompactExtension

end

end _Consolidated_029

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionPreservation
section _Consolidated_030

/-!
# Closed-set preservation in a compact-open extension

A closed subset of the old space remains closed after adjoining the new limit
points if, in every sequence of pieces, it misses a tail. This is the finite
avoidance condition used to preserve earlier separations in the Nyikos recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι))

/-- Old-point membership is unchanged by the embedding. -/
theorem old_mem_image (F : Set X) (x : X) : D.old x ∈ D.old '' F ↔ x ∈ F :=
  D.isOpenEmbedding_old.injective.mem_set_image

/-- An image of old points contains no new point. -/
theorem added_notMem_image (F : Set X) (j : ι) : D.added j ∉ D.old '' F := by
  rintro ⟨x, _, h⟩
  exact D.old_ne_added x j h

/-- The trace of an old subset on a compactified sequence. -/
theorem component_preimage_old_image (F : Set X) (j : ι) :
    D.component j ⁻¹' (D.old '' F) =
      OnePoint.some '' {x : Σ n, D.piece (j, n) | x.2.val ∈ F} := by
  ext z
  induction z using OnePoint.rec with
  | infty =>
    change D.added j ∈ D.old '' F ↔ _
    exact iff_of_false (D.added_notMem_image F j) OnePoint.infty_notMem_image_coe
  | coe z =>
    change D.component j (OnePoint.some z) ∈ D.old '' F ↔ _
    rw [show D.component j (OnePoint.some z) = D.old z.2.val from
      (D.old_of_piece j z.1 z.2).symm]
    rw [D.old_mem_image]
    exact (OnePoint.coe_injective.mem_set_image
      (s := {x : Σ n, D.piece (j, n) | x.2.val ∈ F}) (a := z)).symm

/-- The trace of an old subset on the untouched complement. -/
theorem inl_preimage_old_image (F : Set X) :
    Sum.inl ⁻¹' (D.old '' F) = {x : D.remainder | x.val ∈ F} := by
  ext x
  change Sum.inl x ∈ D.old '' F ↔ x.val ∈ F
  rw [← D.old_of_remainder x, D.old_mem_image]

/-- A closed set missing a tail of every new sequence remains closed. -/
theorem isClosed_image_old_of_eventually_disjoint {F : Set X} (hF : IsClosed F)
    (havoid : ∀ j, ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsClosed (D.old '' F) := by
  rw [isClosed_sum_iff]
  constructor
  · rw [D.inl_preimage_old_image]
    exact hF.preimage continuous_subtypeVal
  · rw [isClosed_sigma_iff]
    intro j
    change IsClosed (D.component j ⁻¹' (D.old '' F))
    rw [D.component_preimage_old_image, OnePoint.isClosed_image_coe]
    have hc : IsClosed {x : Σ n, D.piece (j, n) | x.2.val ∈ F} :=
      hF.preimage (continuous_sigma fun _ ↦ continuous_subtypeVal)
    refine ⟨hc, ?_⟩
    obtain ⟨m, hm⟩ := havoid j
    apply (CompactSequence.isCompact_head (fun n ↦ D.piece (j, n)) m).of_isClosed_subset hc
    intro x hx
    change x.1 < m
    by_contra hn
    exact disjoint_left.1 (hm x.1 (Nat.le_of_not_gt hn)) hx x.2.property

/-- A clopen old set missing every new sequence eventually remains clopen. -/
theorem isClopen_image_old_of_eventually_disjoint {F : Set X} (hF : IsClopen F)
    (havoid : ∀ j, ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsClopen (D.old '' F) :=
  ⟨D.isClosed_image_old_of_eventually_disjoint hF.isClosed havoid,
    D.isOpenEmbedding_old.isOpenMap _ hF.isOpen⟩

end TopologyByExample.DiscreteCompactExtension.Data

end

end _Consolidated_030

-- Source: TopologyByExample.Theorems.DiscreteOpenRefinements
section _Consolidated_031

/-!
# Discrete open expansions inside prescribed neighbourhoods

Collectionwise normality first gives disjoint expansions. Normality then shrinks
a neighbourhood of their closed union, making the open expansions a discrete
family in the entire ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Discrete closed families have discrete open expansions subordinate to any
prescribed open neighbourhoods of their members. -/
theorem CollectionwiseNormalSpace.discrete_open_expansion [CollectionwiseNormalSpace X]
    {ι : Type*} (H O : ι → Set X) (hHc : ∀ i, IsClosed (H i))
    (hH : IsDiscreteFamily H) (hOo : ∀ i, IsOpen (O i)) (hHO : ∀ i, H i ⊆ O i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, H i ⊆ W i) ∧
      (∀ i, W i ⊆ O i) ∧ IsDiscreteFamily W := by
  obtain ⟨U, hUo, hHU, hUU⟩ := CollectionwiseNormalSpace.disjoint_open_expansion H hHc hH
  let V (i : ι) := U i ∩ O i
  have hVo i : IsOpen (V i) := (hUo i).inter (hOo i)
  have hHV i : H i ⊆ V i := fun _ hx ↦ ⟨hHU i hx, hHO i hx⟩
  have hVV : Pairwise (fun i j ↦ Disjoint (V i) (V j)) :=
    fun _ _ hij ↦ (hUU hij).mono inter_subset_left inter_subset_left
  have hclosed : IsClosed (⋃ i, H i) := by
    simpa using hH.isClosed_biUnion hHc univ
  obtain ⟨A, hAo, hHA, hAV⟩ := normal_exists_closure_subset hclosed
    (isOpen_iUnion hVo) (iUnion_mono hHV)
  let W (i : ι) := V i ∩ A
  refine ⟨W, fun i ↦ (hVo i).inter hAo, ?_, ?_, ?_⟩
  · intro i x hx
    exact ⟨hHV i hx, hHA (mem_iUnion.2 ⟨i, hx⟩)⟩
  · exact fun _ _ hx ↦ hx.1.2
  · intro x
    by_cases hx : x ∈ closure A
    · obtain ⟨i, hxi⟩ := mem_iUnion.1 (hAV hx)
      refine ⟨V i, hVo i, hxi, ?_⟩
      intro j k hj hk
      have he : ∀ j, (V i ∩ W j).Nonempty → j = i := by
        rintro j ⟨y, hyi, hyj⟩
        by_contra hji
        exact disjoint_left.1 (hVV hji) hyj.1 hyi
      exact (he j hj).trans (he k hk).symm
    · refine ⟨(closure A)ᶜ, isClosed_closure.isOpen_compl, hx, ?_⟩
      rintro i j ⟨y, hyA, hyi⟩ _
      exact False.elim (hyA (subset_closure hyi.2))

end TopologyByExample

end

end _Consolidated_031

-- Source: TopologyByExample.Theorems.DoubleJonesMetacompact
section _Consolidated_032

/-!
# Point-finite neighbourhoods in the double Jones construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A closed surjective image of a space with a point-finite assignment of open
neighbourhoods is metacompact. -/
theorem metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (q : X → Y)
    (hq : IsClosedMap q) (hs : Function.Surjective q) (A : X → Set X)
    (ho : ∀ x, IsOpen (A x)) (hm : ∀ x, x ∈ A x) (hf : ∀ x, {z | x ∈ A z}.Finite) :
    MetacompactSpace Y := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hex (y : Y) := mem_sUnion.mp (hU ▸ mem_univ y : y ∈ ⋃₀ U)
  choose u hu hyu using hex
  let B (y : Y) := kernImage q (⋃ x ∈ q ⁻¹' {y}, A x) ∩ u y
  have hB y : IsOpen (B y) := (isClosedMap_iff_kernImage.mp hq
    (isOpen_biUnion fun x _ ↦ ho x)).inter (hUo _ (hu y))
  have hBy y : y ∈ B y := ⟨fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hm x⟩, hyu y⟩
  refine ⟨range B, forall_mem_range.mpr hB, eq_univ_of_forall (fun y ↦
    mem_sUnion_of_mem (hBy y) (mem_range_self y)), ?_, ?_⟩
  · intro y
    obtain ⟨x, rfl⟩ := hs y
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (((hf x).image q).image B).subset
    rintro _ ⟨⟨_, z, rfl⟩, hz, rfl⟩
    obtain ⟨w, hw, hxw⟩ := mem_iUnion₂.mp (hz.1 (show q x = q x from rfl))
    exact ⟨z, ⟨w, hxw, hw⟩, rfl⟩
  · rintro _ ⟨y, rfl⟩
    exact ⟨u y, hu y, inter_subset_right⟩

namespace DoubleJones.Data
variable {Y : Type*} [TopologicalSpace Y]

/-- Point-finite open neighbourhoods on the level space give metacompactness
of the double Jones space for any two closed disjoint gluing sets. -/
theorem metacompactSpace_of_pointFinite_neighbourhoods (d : Data Y)
    (A : Y → Set Y) (ho : ∀ y, IsOpen (A y)) (hm : ∀ y, y ∈ A y)
    (hf : ∀ y, {z | y ∈ A z}.Finite) : MetacompactSpace (Space d) := by
  let V : Raw Y → Set (Raw Y)
    | .layer n y => Raw.layer n '' A y
    | _ => univ
  apply metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods
    d.quotient d.isClosedMap d.surjective_quotient V
  · rintro (_ | _ | ⟨n, y⟩)
    exacts [isOpen_univ, isOpen_univ, Raw.isOpenMap_layer n _ (ho y)]
  · rintro (_ | _ | ⟨n, y⟩)
    exacts [mem_univ _, mem_univ _, mem_image_of_mem _ (hm y)]
  · rintro (_ | _ | ⟨n, y⟩)
    · apply (show ({Raw.neg, Raw.pos} : Set (Raw Y)).Finite by simp).subset
      rintro (_ | _ | ⟨m, z⟩) h <;> simp_all [V]
    · apply (show ({Raw.neg, Raw.pos} : Set (Raw Y)).Finite by simp).subset
      rintro (_ | _ | ⟨m, z⟩) h <;> simp_all [V]
    · apply (((hf y).image (Raw.layer n)).insert Raw.neg |>.insert Raw.pos).subset
      rintro (_ | _ | ⟨m,z⟩) h
      · simp
      · simp
      · obtain ⟨w, hw, hh⟩ := h
        obtain ⟨rfl, rfl⟩ := Raw.layer.inj hh
        exact Or.inr (Or.inr ⟨z, hw, rfl⟩)

end DoubleJones.Data
end TopologyByExample

end

end _Consolidated_032

-- Source: TopologyByExample.Theorems.EllentuckCountableMetacompactness
section _Consolidated_033

/-!
# The Ellentuck space is not countably metacompact

The Ellentuck space, and hence van Douwen's space `Ω`, is not countably metacompact.

Identify the natural numbers with pairs. Label graphs by natural numbers so
that every colour is nonmeagre in Baire space and changing finitely many
values cannot change the label. Partial graphs containing a tail of a graph
of label at least n form a closed set F n. Their intersection is empty.

Given open supersets U n of F n, we grow a finite stem inside a shrinking
reservoir. For each stage, stem and cutoff we fix a finite block witnessing
openness for a nonmeagre set of graphs. We keep infinitely many blocks
available for every stage and stem. This is possible because a generic graph
matches infinitely many of any one of these sequences of available blocks.
The union of the stems then belongs to every U n.

## Main results

* `TopologyByExample.EllentuckCountableMetacompactness.eventually_infinite_matches`: along any
  infinite set of indices, a residual set of functions `ℕ → ℕ` matches infinitely many
  prescribed finite blocks.
* `TopologyByExample.EllentuckCountableMetacompactness.exists_nonmeagre_colours`: Baire space has
  countably many nonmeagre colours separated by eventual equality.
* `TopologyByExample.EllentuckCountableMetacompactness.exists_closed_partial_graphs`: the
  corresponding decreasing closed sets of partial graphs in the Ellentuck space.
* `TopologyByExample.Ellentuck.not_countablyMetacompactSpace`
* `TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace`

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample

namespace EllentuckCountableMetacompactness

/-! ### Matching infinitely many finite blocks in Baire space -/

/-- Along any fixed infinite set of indices, a residual set of functions matches
infinitely many prescribed blocks. The blocks may overlap. -/
public theorem eventually_infinite_matches (T : ℕ → Finset ℕ) (low : ∀ i j, j ∈ T i → i ≤ j)
    (b : ℕ → ℕ → ℕ) (s : Set ℕ) (hs : s.Infinite) :
    ∀ᶠ f : ℕ → ℕ in residual (ℕ → ℕ), {i | i ∈ s ∧ ∀ j ∈ T i, f j = b i j}.Infinite := by
  simp only [Set.infinite_iff_exists_gt, mem_ofPred_eq, eventually_countable_forall]
  intro n
  apply residual_of_dense_open
  · rw [isOpen_pi_iff]
    rintro f ⟨i, ⟨hi, hf⟩, hn⟩
    refine ⟨T i, fun j ↦ {b i j}, fun j hj ↦ ⟨isOpen_discrete _, hf j hj⟩, ?_⟩
    exact fun g hg ↦ ⟨i, ⟨hi, fun j hj ↦ hg j hj⟩, hn⟩
  · rw [dense_iff_inter_open]
    rintro U hU ⟨f, hf⟩
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hU f hf
    obtain ⟨i, hi, hlarge⟩ := hs.exists_gt (max n (I.sup id))
    refine ⟨fun j ↦ if i ≤ j then b i j else f j, hsub ?_,
      i, ⟨hi, fun j hj ↦ ite_eq_left (low i j hj)⟩, (le_max_left _ _).trans_lt hlarge⟩
    intro j hj
    have hj' : j < i := (Finset.le_sup (f := id) hj).trans_lt
      ((le_max_right _ _).trans_lt hlarge)
    simpa only [ite_eq_right hj'.not_ge] using (hu j hj).2

/-! ### Closed families of partial graphs in the Ellentuck space -/

private def singleValued (A : Ellentuck) : Prop :=
  ∀ i j k, Nat.pair i j ∈ Ellentuck.val A → Nat.pair i k ∈ Ellentuck.val A → j = k

/-- A partial graph can contain tails of graphs with at most one label. Taking only
labels at least n therefore gives decreasing closed sets with empty intersection. -/
public theorem exists_closed_partial_graphs (C : ℕ → Set (ℕ → ℕ))
    (hC : ∀ n m f g, f ∈ C n → g ∈ C m → (∀ᶠ i in atTop, f i = g i) → n = m) :
    ∃ F : ℕ → Set Ellentuck, (∀ n, IsClosed (F n)) ∧ Antitone F ∧ (⋂ n, F n) = ∅ ∧
      ∀ n f, f ∈ C n → ∀ A : Ellentuck,
        (∀ᶠ i in atTop, Nat.pair i (f i) ∈ Ellentuck.val A) →
        (∀ i j k, Nat.pair i j ∈ Ellentuck.val A → Nat.pair i k ∈ Ellentuck.val A → j = k) →
        A ∈ F n := by
  let F (n : ℕ) : Set Ellentuck := {A | singleValued A ∧
    ∃ m ≥ n, ∃ f ∈ C m, ∀ᶠ i in atTop, Nat.pair i (f i) ∈ Ellentuck.val A}
  refine ⟨F, ?_, ?_, ?_, fun n f hf A hA h ↦ ⟨h, n, le_rfl, f, hf, hA⟩⟩
  · intro n
    apply isOpen_compl_iff.mp
    intro A hA
    by_cases ha : singleValued A
    · refine ⟨∅, by simp, ?_⟩
      rintro B hB ⟨_, m, hm, f, hf, htail⟩
      exact hA ⟨ha, m, hm, f, hf, htail.mono (fun _ hi ↦ hB.2 hi)⟩
    · unfold singleValued at ha
      push Not at ha
      obtain ⟨i, j, k, hj, hk, hne⟩ := ha
      refine ⟨{Nat.pair i j, Nat.pair i k}, by simp [insert_subset_iff, hj, hk], ?_⟩
      intro B hB hmem
      exact hne (hmem.1 i j k (hB.1 (by simp)) (hB.1 (by simp)))
  · rintro n m hnm A ⟨hA, l, hl, hf⟩
    exact ⟨hA, l, hnm.trans hl, hf⟩
  · apply eq_empty_iff_forall_notMem.mpr
    intro A hA
    obtain ⟨ha, m, _, f, hf, ht⟩ := mem_iInter.mp hA 0
    obtain ⟨_, l, hl, g, hg, hu⟩ := mem_iInter.mp hA (m + 1)
    have he : m = l := hC m l f g hf hg (by
      filter_upwards [ht, hu] with i hi hj
      exact ha i _ _ hi hj)
    exact (Nat.lt_irrefl m) (he.symm ▸ hl)

/-! ### Nonmeagre colours invariant under finite changes -/

private def code : ℕ ≃ ℤ := Equiv.intEquivNat.symm

private def offsets : Setoid (ℕ → ℕ) where
  r f g := ∃ k : ℤ, ∀ᶠ i in atTop, code (f i) = code (g i) + k
  iseqv := by
    constructor
    · exact fun _ ↦ ⟨0, Eventually.of_forall fun _ ↦ (add_zero _).symm⟩
    · rintro f g ⟨k, hk⟩
      refine ⟨-k, ?_⟩
      filter_upwards [hk] with i hi
      omega
    · rintro f g h ⟨k, hk⟩ ⟨l, hl⟩
      refine ⟨l + k, ?_⟩
      filter_upwards [hk, hl] with i hi hj
      omega

private noncomputable def rep (f : ℕ → ℕ) := (Quotient.mk offsets f).out

private theorem rep_eq {f g : ℕ → ℕ} (k : ℤ)
    (h : ∀ᶠ i in atTop, code (f i) = code (g i) + k) : rep f = rep g :=
  congrArg Quotient.out (Quotient.sound (s := offsets) ⟨k, h⟩)

private def colour (k : ℤ) : Set (ℕ → ℕ) :=
  {f | ∀ᶠ i in atTop, code (f i) = code (rep f i) + k}

private noncomputable def shift (k : ℤ) : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) :=
  Homeomorph.piCongrRight fun _ ↦
    Homeomorph.ofDiscrete ((code.trans (Equiv.addRight k)).trans code.symm)

private theorem nonmeagre (k : ℤ) : ¬ IsMeagre (colour k) := by
  intro hk
  have hall (j : ℤ) : IsMeagre (colour j) := by
    let e := shift (k - j)
    refine (hk.preimage_of_isOpenMap e.continuous e.isOpenMap).mono ?_
    intro f hf
    have he : ∀ᶠ i in atTop, code (e f i) = code (f i) + (k - j) :=
      Eventually.of_forall fun i ↦ code.apply_symm_apply (code (f i) + (k - j))
    change ∀ᶠ i in atTop, code (e f i) = code (rep (e f) i) + k
    rw [rep_eq _ he]
    change ∀ᶠ i in atTop, code (f i) = code (rep f i) + j at hf
    filter_upwards [he, hf] with i hi hj
    omega
  apply not_isMeagre_of_isOpen (isOpen_univ (X := ℕ → ℕ)) univ_nonempty
  refine (isMeagre_iUnion hall).mono fun f _ ↦ mem_iUnion.mpr ?_
  exact Quotient.exact (Quotient.out_eq (Quotient.mk offsets f)).symm

/-- Baire space has countably many nonmeagre colours separated by eventual equality. -/
public theorem exists_nonmeagre_colours :
    ∃ C : ℕ → Set (ℕ → ℕ), (∀ n, ¬ IsMeagre (C n)) ∧
      (∀ n m f g, f ∈ C n → g ∈ C m → (∀ᶠ i in atTop, f i = g i) → n = m) := by
  refine ⟨fun n ↦ colour (code n), fun n ↦ nonmeagre _, ?_⟩
  intro n m f g hf hg h
  have hr : rep f = rep g := rep_eq 0 (h.mono fun _ hi ↦ by simp [hi])
  change ∀ᶠ i in atTop, code (f i) = code (rep f i) + code n at hf
  change ∀ᶠ i in atTop, code (g i) = code (rep g i) + code m at hg
  obtain ⟨i, hi, hj, he⟩ := (hf.and (hg.and h)).exists
  rw [he, hr, hj] at hi
  exact code.injective (add_left_cancel hi.symm)

/-! ### Growing a stem inside every enlargement -/

private def tail (i : ℕ) (f : ℕ → ℕ) : Set ℕ :=
  {k | ∃ j ≥ i, Nat.pair j (f j) = k}

private def functional (s : Set ℕ) : Prop :=
  ∀ i j k, Nat.pair i j ∈ s → Nat.pair i k ∈ s → j = k

private def legal (p : Finset ℕ) (i : ℕ) : Prop :=
  functional ↑p ∧ ∀ k ∈ p, k < i

/-- The old stem and the new graph use disjoint sets of arguments. -/
private theorem extend {p : Finset ℕ} {i : ℕ} (hp : legal p i) (f : ℕ → ℕ) :
    functional (↑p ∪ tail i f) := by
  have ht (a b : ℕ) (h : Nat.pair a b ∈ tail i f) : i ≤ a ∧ f a = b := by
    obtain ⟨j, hj, he⟩ := h
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
    exact ⟨hj, rfl⟩
  have hs (a b : ℕ) (h : Nat.pair a b ∈ p) : a < i :=
    lt_of_le_of_lt (Nat.left_le_pair a b) (hp.2 _ h)
  rintro a b c (hb | hb) (hc | hc)
  · exact hp.1 _ _ _ hb hc
  · exact ((hs _ _ hb).not_ge (ht _ _ hc).1).elim
  · exact ((hs _ _ hc).not_ge (ht _ _ hb).1).elim
  · exact (ht _ _ hb).2.symm.trans (ht _ _ hc).2

private def good (U : Set Ellentuck) (p : Finset ℕ) (i : ℕ) (b : Finset ℕ)
    (f : ℕ → ℕ) : Prop :=
  b.Nonempty ∧ ↑b ⊆ tail i f ∧
    (legal p i → Ellentuck.basic (p ∪ b) (↑p ∪ tail i f) ⊆ U)

/-- Countably many choices of the witnessing block suffice to cover a colour. -/
private theorem findBlock (U : Set Ellentuck) (ho : IsOpen U)
    (C : Set (ℕ → ℕ)) (hc : ¬ IsMeagre C)
    (hu : ∀ f ∈ C, ∀ A : Ellentuck,
      (∀ᶠ j in atTop, Nat.pair j (f j) ∈ Ellentuck.val A) → functional (Ellentuck.val A) →
      A ∈ U) (p : Finset ℕ) (i : ℕ) :
    ∃ b, ¬ IsMeagre {f | good U p i b f} := by
  by_contra! h
  apply hc
  refine (isMeagre_iUnion h).mono fun f hf ↦ mem_iUnion.mpr ?_
  let a := Nat.pair i (f i)
  have ha : a ∈ tail i f := ⟨i, le_rfl, rfl⟩
  by_cases hp : legal p i
  · have hinf : (↑p ∪ tail i f : Set ℕ).Infinite := by
      rw [Set.infinite_iff_exists_gt]
      intro n
      let j := max i (n + 1)
      exact ⟨Nat.pair j (f j), .inr ⟨j, le_max_left _ _, rfl⟩,
        (le_max_right i (n + 1)).trans (Nat.left_le_pair j _)⟩
    let A : Ellentuck := ⟨_, hinf⟩
    have hA : A ∈ U := hu f hf A (by
      filter_upwards [eventually_ge_atTop i] with j hj
      exact .inr ⟨j, hj, rfl⟩) (extend hp f)
    obtain ⟨s, hs, hsu⟩ := ho A hA
    refine ⟨insert a (s \ p), Finset.insert_nonempty _ _, ?_, ?_⟩
    · intro k hk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact ha
      obtain ⟨hks, hkp⟩ := Finset.mem_sdiff.mp hk
      exact (show k ∈ (↑p ∪ tail i f : Set ℕ) from hs hks).resolve_left hkp
    · intro _ y hy
      refine hsu ⟨fun k hk ↦ hy.1 ?_, hy.2⟩
      by_cases hkp : k ∈ p
      · exact Finset.mem_union_left _ hkp
      exact Finset.mem_union_right _ (Finset.mem_insert_of_mem
        (Finset.mem_sdiff.mpr ⟨hk, hkp⟩))
  · exact ⟨{a}, Finset.singleton_nonempty _, by simpa using ha, fun he ↦ (hp he).elim⟩

private abbrev Blocks := ℕ → Finset ℕ → ℕ → Finset ℕ

private def rich (B : Blocks) (S : Set ℕ) : Prop :=
  ∀ n p, {i | (B n p i : Set ℕ) ⊆ S}.Infinite

/-- A nonmeagre set meets each residual set. -/
private theorem pick {P Q : (ℕ → ℕ) → Prop} (h : ¬ IsMeagre {f | P f})
    (hq : ∀ᶠ f in residual (ℕ → ℕ), Q f) : ∃ f, P f ∧ Q f := by
  by_contra! h'
  apply h
  filter_upwards [hq] with f hf
  exact fun hp ↦ h' f hp hf

variable {B : Blocks} {U : ℕ → Set Ellentuck}

/-- Intersecting the reservoir with a generic graph preserves all the supplies of blocks. -/
private theorem preserve (hB : ∀ n p i, ¬ IsMeagre {f | good (U n) p i (B n p i) f})
    {S : Set ℕ} (hs : rich B S) (k : ℕ) :
    ∀ᶠ f in residual (ℕ → ℕ), rich B (S ∩ tail k f) := by
  unfold rich
  apply eventually_countable_forall.mpr
  intro n
  apply eventually_countable_forall.mpr
  intro p
  have hex (i : ℕ) : ∃ f, (B n p i : Set ℕ) ⊆ tail i f := by
    obtain ⟨f, hf, _⟩ := pick (hB n p i) (eventually_true _)
    exact ⟨f, hf.2.1⟩
  choose b hb using hex
  let T (i : ℕ) := (B n p i).image (fun a ↦ (Nat.unpair a).1)
  have low (i j : ℕ) (hj : j ∈ T i) : i ≤ j := by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hj
    obtain ⟨l, hl, rfl⟩ := hb i ha
    simpa using hl
  filter_upwards [eventually_infinite_matches T low b _ (hs n p)] with f hf
  rw [Set.infinite_iff_exists_gt]
  intro m
  obtain ⟨i, ⟨hi, he⟩, him⟩ := hf.exists_gt (max k m)
  refine ⟨i, ?_, lt_of_le_of_lt (le_max_right _ _) him⟩
  intro a ha
  refine ⟨hi ha, ?_⟩
  obtain ⟨j, hj, rfl⟩ := hb i ha
  have hjT : j ∈ T i := Finset.mem_image.mpr ⟨_, ha, by simp⟩
  exact ⟨j, (le_max_left _ _).trans (him.le.trans hj), by rw [he j hjT]⟩

private structure State (B : Blocks) where
  p : Finset ℕ
  S : Set ℕ
  graph : functional ↑p
  sub : ↑p ⊆ S
  supply : rich B S

/-- Extend the stem past n, keeping its whole basic neighbourhood inside U n. -/
private theorem step (hB : ∀ n p i, ¬ IsMeagre {f | good (U n) p i (B n p i) f})
    (n : ℕ) (a : State B) :
    ∃ b : State B, a.p ⊆ b.p ∧ b.S ⊆ a.S ∧ (∃ m ∈ b.p, n < m) ∧
      Ellentuck.basic b.p b.S ⊆ U n := by
  obtain ⟨k, hk⟩ := a.p.finite_toSet.bddAbove
  obtain ⟨i, hi, hin⟩ := (a.supply n a.p).exists_gt (max k n)
  have hp : legal a.p i :=
    ⟨a.graph, fun m hm ↦ lt_of_le_of_lt ((hk hm).trans (le_max_left _ _)) hin⟩
  obtain ⟨f, ⟨hne, htail, hu⟩, hf⟩ := pick (hB n a.p i) (preserve hB a.supply i)
  let q := a.p ∪ B n a.p i
  let D : Set ℕ := ↑a.p ∪ tail i f
  have hq : ↑q ⊆ D := by
    simp only [q, Finset.coe_union]
    exact union_subset_union_right _ htail
  have hs : ↑q ⊆ a.S ∩ D := by
    apply subset_inter _ hq
    simp only [q, Finset.coe_union]
    exact union_subset a.sub hi
  have hr : rich B (a.S ∩ D) := fun l p ↦
    Set.Infinite.mono (fun _ ht m hm ↦ ⟨(ht hm).1, .inr (ht hm).2⟩) (hf l p)
  have hg : functional ↑q := fun l j m hj hm ↦ extend hp f l j m (hq hj) (hq hm)
  refine ⟨⟨q, a.S ∩ D, hg, hs, hr⟩, Finset.subset_union_left, inter_subset_left, ?_, ?_⟩
  · obtain ⟨m, hm⟩ := hne
    refine ⟨m, Finset.mem_union_right _ hm, ?_⟩
    obtain ⟨j, hj, rfl⟩ := htail hm
    exact lt_of_lt_of_le (lt_of_le_of_lt (le_max_right _ _) hin)
      (hj.trans (Nat.left_le_pair _ _))
  · intro y hy
    exact hu hp ⟨hy.1, hy.2.trans inter_subset_right⟩

/-- The increasing union is infinite and lies inside every chosen neighbourhood. -/
private theorem meet (hB : ∀ n p i, ¬ IsMeagre {f | good (U n) p i (B n p i) f}) :
    (⋂ n, U n).Nonempty := by
  choose next hnext using step hB
  let start : State B :=
    ⟨∅, univ, by simp [functional], subset_univ _, by simp [rich, Set.infinite_univ]⟩
  let u : ℕ → State B := Nat.rec start next
  have hm : Monotone (fun n ↦ (u n).p) :=
    monotone_nat_of_le_succ fun n ↦ (hnext n (u n)).1
  have ha : Antitone (fun n ↦ (u n).S) :=
    antitone_nat_of_succ_le fun n ↦ (hnext n (u n)).2.1
  let Y : Set ℕ := ⋃ n, ((u n).p : Set ℕ)
  have hi : Y.Infinite := by
    rw [Set.infinite_iff_exists_gt]
    intro n
    obtain ⟨m, hm', hmn⟩ := (hnext n (u n)).2.2.1
    exact ⟨m, mem_iUnion.mpr ⟨n + 1, hm'⟩, hmn⟩
  have hs (i : ℕ) : Y ⊆ (u i).S := by
    apply iUnion_subset
    intro j
    rcases le_total i j with h | h
    · exact (u j).sub.trans (ha h)
    · exact (Finset.coe_subset.mpr (hm h)).trans (u i).sub
  refine ⟨⟨Y, hi⟩, mem_iInter.mpr fun n ↦ (hnext n (u n)).2.2.2 ?_⟩
  exact ⟨subset_iUnion (fun j ↦ ((u j).p : Set ℕ)) (n + 1), hs (n + 1)⟩

end EllentuckCountableMetacompactness

open EllentuckCountableMetacompactness in
/-- The Ellentuck space is not countably metacompact. -/
public theorem Ellentuck.not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace Ellentuck := by
  intro _
  obtain ⟨C, hc, he⟩ := exists_nonmeagre_colours
  obtain ⟨F, hf, hm, hz, hg⟩ := exists_closed_partial_graphs C he
  obtain ⟨U, ho, hu, hem⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hf hm hz
  choose B hb using fun n ↦ findBlock (U n) (ho n) (C n) (hc n)
    (fun f hcf A ht ha ↦ hu n (hg n f hcf A ht ha))
  exact (meet hb).ne_empty hem

/-- Van Douwen's space `Ω` is not countably metacompact. -/
public theorem VanDouwenOmega.not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace VanDouwenOmega :=
  fun h ↦ Ellentuck.not_countablyMetacompactSpace
    (VanDouwenOmega.countablyMetacompactSpace_iff.mpr h)

end TopologyByExample

end _Consolidated_033

-- Source: TopologyByExample.Theorems.EllentuckMetacompact
section _Consolidated_034

/-!
# Failure of metacompactness in the Ellentuck space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.Ellentuck

/-- The closed separable supersets subspace excludes metacompactness. -/
theorem not_metacompactSpace : ¬ MetacompactSpace Ellentuck := by
  intro h
  let := h
  let : MetacompactSpace oddSupersets :=
    isClosed_oddSupersets.isClosedEmbedding_subtypeVal.metacompactSpace
  let : LindelofSpace oddSupersets := lindelofSpace_of_separableSpace_of_metacompactSpace
  have hc : Countable relativeChoices :=
    (isClosed_relativeChoices.isLindelof.countable inferInstance).to_subtype
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
    (continuum_le_relativeChoices.trans (@Cardinal.mk_le_aleph0 relativeChoices hc))

end TopologyByExample.Ellentuck

end

end _Consolidated_034

-- Source: TopologyByExample.Theorems.EverywhereDoubledMetacompact
section _Consolidated_035

/-!
# Countable metacompactness fails for the everywhere doubled line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.EverywhereDoubledLine

/-- Rational tails in the upper line. -/
def upperRationalTail (n : ℕ) : Set EverywhereDoubledLine :=
  (fun q : ℚ ↦ pt (q : ℝ) true) '' {q | n ≤ Encodable.encode q}

/-- The upper rational tails are closed. -/
theorem isClosed_upperRationalTail (n : ℕ) : IsClosed (upperRationalTail n) :=
  isClosed_of_subset_discrete_closed
    (by rintro _ ⟨q, _, rfl⟩; exact ⟨q, rfl⟩) isDiscrete_upper isClosed_upper

/-- The upper rational tails decrease. -/
theorem antitone_upperRationalTail : Antitone upperRationalTail := by
  intro m n hmn
  exact image_mono fun q hq ↦ hmn.trans hq

/-- The upper rational tails have empty intersection. -/
theorem iInter_upperRationalTail : ⋂ n, upperRationalTail n = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨q, _, hqx⟩ := mem_iInter.mp hx 0
  obtain ⟨r, hr, hrx⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have he : r = q := Rat.cast_injective (pt_injective.mp (hrx.trans hqx.symm)).1
  subst r
  change Encodable.encode q + 1 ≤ Encodable.encode q at hr
  omega

/-- The coordinates of an upper rational tail are dense in the real line. -/
theorem dense_coord_upperRationalTail (n : ℕ) : Dense (coord '' upperRationalTail n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨pt (q : ℝ) true, ⟨q, ?_, rfl⟩, rfl⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The everywhere doubled line is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace EverywhereDoubledLine := by
  apply not_countablyMetacompactSpace_of_dense_traces lower continuous_lower upperRationalTail
    isClosed_upperRationalTail antitone_upperRationalTail iInter_upperRationalTail
  intro n U hU hFU
  apply dense_iff_closure_eq.mpr
  have hsub : coord '' upperRationalTail n ⊆ closure (lower ⁻¹' U) := by
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨u, hpu, hu⟩ := exists_Ioo_subset_of_mem_nhds (hU.mem_nhds (hFU hp))
    apply closure_mono (show Ioo (coord p) u ⊆ lower ⁻¹' U from fun t ht ↦ hu t ht)
    rw [closure_Ioo hpu.ne]
    exact ⟨le_rfl, hpu.le⟩
  simpa only [closure_closure] using ((dense_coord_upperRationalTail n).mono hsub).closure_eq

end TopologyByExample.EverywhereDoubledLine

end

end _Consolidated_035
