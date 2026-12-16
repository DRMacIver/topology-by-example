/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.List.OfFn
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SparseTwin027
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Spaces.StrongParallelLine
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.ContinuousSelections
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.FinitePowerSelection
public import TopologyByExample.Theorems.GammaImplications
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SelectionImages
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallSelection
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin020
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.SparseTwin066
public import TopologyByExample.Theorems.SparseTwin082
public import TopologyByExample.Theorems.SplittingNumber

/-!
# `TopologyByExample.Theorems.LeafBundle006`

Sparse DAG bundle of 25 module(s) preserving tree sparsity for parallel builds.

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

-- Source: TopologyByExample.Theorems.ClosedDiscreteMetacompactExamples
section _Consolidated_002

/-!
# Countable metacompactness from a closed discrete remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The rational sequence space is countably metacompact. -/
theorem RationalSequence.countablyMetacompactSpace : CountablyMetacompactSpace RationalSequence :=
  countablyMetacompactSpace_of_closed_discrete_countable_compl
    isClosed_irrationals isDiscrete_irrationals countable_compl_irrationals

/-- The strong ultrafilter space is countably metacompact. -/
theorem StrongUltrafilter.countablyMetacompactSpace :
    CountablyMetacompactSpace StrongUltrafilter := by
  let : TotallySeparatedSpace StrongUltrafilter := StrongUltrafilter.totallySeparatedSpace
  have hc : IsClosed (range StrongUltrafilter.free) :=
    isOpen_compl_iff.mp fun F hF ↦ absurd ⟨F, rfl⟩ hF
  have hd : IsDiscrete (range StrongUltrafilter.free) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨F, rfl⟩
    refine ⟨_, StrongUltrafilter.isOpen_insert_free_range_nat F, ?_⟩
    ext y
    constructor
    · rintro ⟨hy, G, rfl⟩
      rcases hy with hy | ⟨n, hn⟩
      · exact hy
      · exact absurd hn (StrongUltrafilter.nat_ne_free n G)
    · rintro rfl
      exact ⟨mem_insert _ _, F, rfl⟩
  apply countablyMetacompactSpace_of_closed_discrete_countable_compl hc hd
  apply (countable_range StrongUltrafilter.nat).mono
  intro x hx
  cases x with
  | inl n => exact ⟨n, rfl⟩
  | inr F => exact (hx ⟨F, rfl⟩).elim

/-- Pointed extensions over a countable set are countably metacompact. -/
theorem PointedExtension.countablyMetacompactSpace {D : Set ℝ} (hD : D.Countable) :
    CountablyMetacompactSpace (PointedExtension D) := by
  let : T2Space (PointedExtension D) :=
    T2Space.of_injective_continuous toReal.injective continuous_toReal
  have hc : IsClosed (toReal ⁻¹' Dᶜ : Set (PointedExtension D)) :=
    isOpen_preimage.isClosed_compl
  have hd : IsDiscrete (toReal ⁻¹' Dᶜ : Set (PointedExtension D)) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨_, isOpen_preimage_insert (x := toReal y) isOpen_univ (mem_univ _), ?_⟩
    refine Subset.antisymm (fun z ⟨hz, hzc⟩ ↦ ?_) (singleton_subset_iff.mpr ⟨by simp, hy⟩)
    rcases hz with hz | hz
    · exact toReal.injective hz
    · exact absurd hz.1 hzc
  apply countablyMetacompactSpace_of_closed_discrete_countable_compl hc hd
  simpa only [← preimage_compl, compl_compl] using hD.preimage toReal.injective

/-- The pointed rational extension is countably metacompact. -/
theorem PointedRationalExtension.countablyMetacompactSpace :
    CountablyMetacompactSpace PointedRationalExtension :=
  PointedExtension.countablyMetacompactSpace (countable_range _)

/-- The rational extension of the plane is countably metacompact. -/
theorem RationalExtensionPlane.countablyMetacompactSpace :
    CountablyMetacompactSpace RationalExtensionPlane := by
  let : T2Space RationalExtensionPlane :=
    T2Space.of_injective_continuous toPlane.injective continuous_toPlane
  have hc : IsClosed (toPlane ⁻¹' rationalPointsᶜ : Set RationalExtensionPlane) :=
    isOpen_preimage_rationalPoints.isClosed_compl
  have hd : IsDiscrete (toPlane ⁻¹' rationalPointsᶜ : Set RationalExtensionPlane) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨_, isOpen_preimage_insert (x := toPlane y) isOpen_univ (mem_univ _), ?_⟩
    refine Subset.antisymm (fun z ⟨hz, hzc⟩ ↦ ?_) (singleton_subset_iff.mpr ⟨by simp, hy⟩)
    rcases hz with hz | hz
    · exact toPlane.injective hz
    · exact absurd hz.1 hzc
  apply countablyMetacompactSpace_of_closed_discrete_countable_compl hc hd
  simpa only [← preimage_compl, compl_compl] using
    countable_rationalPoints.preimage toPlane.injective

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ClosedExtensionSelectionGames
section _Consolidated_003

/-!
# Selection games and operators

* Continuous surjections carry a winning strategy of a pointwise selection game from the domain
  to the codomain.
* The closed extension `X⁺` wins a pointwise game exactly when `X` does (every memory and size).
* If `X` wins the Menger game and `Y` is compact, then `X × Y` wins it (tube lemma).
* The uniform-height cone of a Menger space is Menger (a continuous image of `X × [0, 1]`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace TopologyByExample.CoverGames

namespace TopologyByExample.SatX3

section Games

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {r : Size} {m : Memory}

/-- The current move is always visible. -/
theorem sees_self (m : Memory) (n : ℕ) : m.sees n n := by
  cases m <;> simp [Memory.sees]

/-- A cover of the pointwise game covers every point. -/
theorem covers_point_iff {U : Set (Set X)} : Covers .point U ↔ ∀ x, ∃ u ∈ U, x ∈ u :=
  ⟨fun h x ↦ by
    obtain ⟨u, hu, hs⟩ := h {x} ⟨x, rfl⟩
    exact ⟨u, hu, hs rfl⟩,
   fun h s ⟨x, hx⟩ ↦ by
    obtain ⟨u, hu, hxu⟩ := h x
    exact ⟨u, hu, hx ▸ singleton_subset_iff.mpr hxu⟩⟩

/-- A legal move of the pointwise game. -/
theorem legal_point_iff {U : Set (Set X)} :
    Legal .point U ↔ U.Nonempty ∧ (∀ u ∈ U, IsOpen u) ∧ ∀ x, ∃ u ∈ U, x ∈ u :=
  ⟨fun h ↦ ⟨h.1, h.2.1, covers_point_iff.mp h.2.2.2⟩,
   fun h ↦ ⟨h.1, h.2.1, fun hk ↦ absurd rfl hk, covers_point_iff.mpr h.2.2⟩⟩

/-- Images preserve the size constraint. -/
theorem allows_image {α β : Type*} (g : α → β) {s : Set α} (hs : r.allows s) :
    r.allows (g '' s) := by
  cases r with
  | one =>
    obtain ⟨a, rfl⟩ := hs
    exact ⟨g a, image_singleton⟩
  | fin => exact Set.Finite.image _ hs

/-- Pulling a response back along an injection preserves the size constraint. -/
theorem allows_pullback {α β : Type*} (g : α → β) (hg : Function.Injective g) {S : Set α}
    {T : Set β} (hT : r.allows T) (hTS : T ⊆ g '' S) : r.allows {a ∈ S | g a ∈ T} := by
  cases r with
  | one =>
    obtain ⟨b, rfl⟩ := hT
    obtain ⟨a0, ha0, hga0⟩ := hTS (mem_singleton b)
    refine ⟨a0, ?_⟩
    ext a
    constructor
    · rintro ⟨-, ha⟩
      exact hg (ha.trans hga0.symm)
    · rintro rfl
      exact ⟨ha0, hga0⟩
  | fin =>
    exact (hT.preimage hg.injOn).subset fun a ha ↦ ha.2

/-- A countable space wins every pointwise game. -/
theorem wins_of_countable [Countable X] : Wins .point r m X := by
  have h1 : Wins .point .one .current X := markov_of_countable
  have h2 : Wins .point .one m X :=
    h1.more fun n i hi ↦ (show i = n from hi) ▸ sees_self m n
  cases r with
  | one => exact h2
  | fin => exact h2.finite

/-- A continuous surjection carries a winning strategy of a pointwise game to the codomain. -/
theorem wins_of_surjective {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (h : Wins .point r m X) : Wins .point r m Y := by
  classical
  obtain ⟨F, hg, hw⟩ := h.out
  have hinj : Function.Injective (fun u : Set Y ↦ f ⁻¹' u) := Set.preimage_injective.mpr hs
  let pull : (ℕ → Set (Set Y)) → ℕ → Set (Set X) := fun U n ↦ (fun u ↦ f ⁻¹' u) '' U n
  refine ⟨fun U n ↦ {u ∈ U n | f ⁻¹' u ∈ F (pull U) n}, ?_, ?_⟩
  · intro U V n he
    have h1 := hg (pull U) (pull V) n fun i hi ↦ by simp only [pull]; rw [he i hi]
    have h2 := he n (sees_self m n)
    simp only [h1, h2]
  · intro U hU
    have hL : ∀ n, Legal .point (pull U n) := fun n ↦ by
      obtain ⟨hne, hop, hcov⟩ := legal_point_iff.mp (hU n)
      refine legal_point_iff.mpr ⟨hne.image _, ?_, fun x ↦ ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact (hop u hu).preimage hf
      · obtain ⟨u, hu, hxu⟩ := hcov (f x)
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩
    obtain ⟨hsel, hcov⟩ := hw (pull U) hL
    refine ⟨fun n ↦ ⟨fun u hu ↦ hu.1, allows_pullback _ hinj (hsel n).2 (hsel n).1⟩, ?_⟩
    refine covers_point_iff.mpr fun y ↦ ?_
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨w, hw', hxw⟩ := covers_point_iff.mp hcov x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
    obtain ⟨u, hu, rfl⟩ := (hsel n).1 hn
    exact ⟨u, mem_iUnion.mpr ⟨n, hu, hn⟩, hxw⟩

end Games

section ClosedExtension

open TopologyByExample.ClosedExtension

local notation "σ" => TopologyByExample.ClosedExtension.some

variable {X : Type*} [TopologicalSpace X] {r : Size} {m : Memory}

/-- The lift used to move a response from `X` to its closed extension: a member of the cover with
the given trace, if there is one. -/
noncomputable def lift (U : Set (Set (ClosedExtension X))) (w : Set X) :
    Set (ClosedExtension X) :=
  Classical.epsilon fun u ↦ u ∈ U ∧ σ ⁻¹' u = w

omit [TopologicalSpace X] in
theorem lift_spec {U : Set (Set (ClosedExtension X))} {w : Set X}
    (h : ∃ u ∈ U, σ ⁻¹' u = w) : lift U w ∈ U ∧ σ ⁻¹' lift U w = w :=
  Classical.epsilon_spec (p := fun u ↦ u ∈ U ∧ σ ⁻¹' u = w) (by
    obtain ⟨u, hu, e⟩ := h
    exact ⟨u, hu, e⟩)

/-- If `X` wins a pointwise game, so does its closed extension. -/
theorem wins_closedExtension (h : Wins .point r m X) : Wins .point r m (ClosedExtension X) := by
  classical
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x0⟩⟩
  · have : Countable X := inferInstance
    have : Countable (ClosedExtension X) := inferInstanceAs (Countable (Option X))
    exact wins_of_countable
  obtain ⟨F, hg, hw⟩ := h.out
  let pull : (ℕ → Set (Set (ClosedExtension X))) → ℕ → Set (Set X) :=
    fun U n ↦ (fun u ↦ σ ⁻¹' u) '' U n
  refine ⟨fun U n ↦ lift (U n) '' F (pull U) n, ?_, ?_⟩
  · intro U V n he
    have h1 := hg (pull U) (pull V) n fun i hi ↦ by simp only [pull]; rw [he i hi]
    have h2 := he n (sees_self m n)
    simp only [h1, h2]
  · intro U hU
    have hL : ∀ n, Legal .point (pull U n) := fun n ↦ by
      obtain ⟨hne, hop, hcov⟩ := legal_point_iff.mp (hU n)
      refine legal_point_iff.mpr ⟨hne.image _, ?_, fun x ↦ ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact (hop u hu).preimage continuous_some
      · obtain ⟨u, hu, hxu⟩ := hcov (σ x)
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩
    obtain ⟨hsel, hcov⟩ := hw (pull U) hL
    have hlift : ∀ n, ∀ w ∈ F (pull U) n, lift (U n) w ∈ U n ∧ σ ⁻¹' lift (U n) w = w :=
      fun n w hwn ↦ lift_spec (by obtain ⟨u, hu, e⟩ := (hsel n).1 hwn; exact ⟨u, hu, e⟩)
    refine ⟨fun n ↦ ⟨?_, allows_image _ (hsel n).2⟩, ?_⟩
    · rintro _ ⟨w, hwn, rfl⟩
      exact (hlift n w hwn).1
    refine covers_point_iff.mpr fun z ↦ ?_
    have key : ∀ x : X, ∃ u ∈ ⋃ n, lift (U n) '' F (pull U) n, σ x ∈ u := fun x ↦ by
      obtain ⟨w, hw', hxw⟩ := covers_point_iff.mp hcov x
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
      refine ⟨lift (U n) w, mem_iUnion.mpr ⟨n, w, hn, rfl⟩, ?_⟩
      have hmem : x ∈ σ ⁻¹' lift (U n) w := by rw [(hlift n w hn).2]; exact hxw
      exact hmem
    cases z with
    | coe x => exact key x
    | point =>
      obtain ⟨u, hu, hxu⟩ := key x0
      obtain ⟨n, w, hwn, rfl⟩ := mem_iUnion.mp hu
      refine ⟨_, hu, point_mem_of_isOpen ?_ ⟨_, hxu⟩⟩
      exact (legal_point_iff.mp (hU n)).2.1 _ (hlift n w hwn).1

/-- The new point is added to a set of `X`. -/
def push (u : Set X) : Set (ClosedExtension X) := insert point (σ '' u)

omit [TopologicalSpace X] in
theorem push_injective : Function.Injective (push : Set X → Set (ClosedExtension X)) := by
  intro u v h
  have := congrArg (fun s ↦ σ ⁻¹' s) h
  simpa [push] using this

omit [TopologicalSpace X] in
theorem mem_push {x : X} {u : Set X} : (σ x : ClosedExtension X) ∈ push u ↔ x ∈ u := by
  simp [push]

/-- If the closed extension of `X` wins a pointwise game, so does `X`. -/
theorem wins_of_closedExtension (h : Wins .point r m (ClosedExtension X)) :
    Wins .point r m X := by
  classical
  obtain ⟨F, hg, hw⟩ := h.out
  let pushU : (ℕ → Set (Set X)) → ℕ → Set (Set (ClosedExtension X)) :=
    fun U n ↦ push '' U n
  refine ⟨fun U n ↦ {u ∈ U n | push u ∈ F (pushU U) n}, ?_, ?_⟩
  · intro U V n he
    have h1 := hg (pushU U) (pushU V) n fun i hi ↦ by simp only [pushU]; rw [he i hi]
    have h2 := he n (sees_self m n)
    simp only [h1, h2]
  · intro U hU
    have hL : ∀ n, Legal .point (pushU U n) := fun n ↦ by
      obtain ⟨hne, hop, hcov⟩ := legal_point_iff.mp (hU n)
      refine legal_point_iff.mpr ⟨hne.image _, ?_, fun z ↦ ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact isOpen_insert_point_image (hop u hu)
      · cases z with
        | point =>
          obtain ⟨u, hu⟩ := hne
          exact ⟨_, ⟨u, hu, rfl⟩, mem_insert _ _⟩
        | coe x =>
          obtain ⟨u, hu, hxu⟩ := hcov x
          exact ⟨_, ⟨u, hu, rfl⟩, mem_push.mpr hxu⟩
    obtain ⟨hsel, hcov⟩ := hw (pushU U) hL
    refine ⟨fun n ↦ ⟨fun u hu ↦ hu.1, allows_pullback _ push_injective (hsel n).2 (hsel n).1⟩, ?_⟩
    refine covers_point_iff.mpr fun x ↦ ?_
    obtain ⟨w, hw', hxw⟩ := covers_point_iff.mp hcov (σ x)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
    obtain ⟨u, hu, rfl⟩ := (hsel n).1 hn
    exact ⟨u, mem_iUnion.mpr ⟨n, hu, hn⟩, mem_push.mp hxw⟩

/-- A closed extension wins a pointwise game exactly when the space does. -/
theorem wins_closedExtension_iff :
    Wins .point r m (ClosedExtension X) ↔ Wins .point r m X :=
  ⟨wins_of_closedExtension, wins_closedExtension⟩

/-- A closed extension is σ-relatively compact exactly when the space is. -/
theorem sigmaRelative_closedExtension_iff :
    SigmaRelative (ClosedExtension X) ↔ SigmaRelative X :=
  ⟨fun _ ↦ sigmaRelative_of_markov (wins_closedExtension_iff.mp markov_of_sigmaRelative),
   fun _ ↦ sigmaRelative_of_markov (wins_closedExtension_iff.mpr markov_of_sigmaRelative)⟩

end ClosedExtension

section Product

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a Menger space and a compact space is Menger. -/
theorem wins_prod_compact [CompactSpace Y] (h : Wins .point .fin .sequence X) :
    Wins .point .fin .sequence (X × Y) := by
  classical
  obtain ⟨F, -, hw⟩ := h.out
  -- the tubes: open sets of `X` whose cylinder over `Y` lies in finitely many members
  let T : Set (Set (X × Y)) → Set (Set X) := fun U ↦
    {W | IsOpen W ∧ ∃ A ⊆ U, A.Finite ∧ W ×ˢ (univ : Set Y) ⊆ ⋃₀ A}
  have hT : ∀ U : Set (Set (X × Y)), Legal .point U → Legal .point (T U) := by
    intro U hU
    obtain ⟨-, hop, hcov⟩ := legal_point_iff.mp hU
    refine legal_point_iff.mpr ⟨⟨∅, isOpen_empty, ∅, empty_subset _, finite_empty, by simp⟩, ?_, ?_⟩
    · exact fun W hW ↦ hW.1
    · intro x
      have hc : IsCompact (({x} : Set X) ×ˢ (univ : Set Y)) :=
        isCompact_singleton.prod isCompact_univ
      have hsub : ({x} : Set X) ×ˢ (univ : Set Y) ⊆ ⋃ u ∈ U, id u := by
        rintro ⟨a, b⟩ ⟨ha, -⟩
        obtain ⟨u, hu, hmem⟩ := hcov (a, b)
        exact mem_iUnion₂.mpr ⟨u, hu, hmem⟩
      obtain ⟨A, hAU, hAfin, hAsub⟩ := hc.elim_finite_subcover_image (c := id) hop hsub
      have hAsub' : ({x} : Set X) ×ˢ (univ : Set Y) ⊆ ⋃₀ A := by
        simpa only [id_eq, sUnion_eq_biUnion] using hAsub
      have hAopen : IsOpen (⋃₀ A) := isOpen_sUnion fun u hu ↦ hop u (hAU hu)
      obtain ⟨W, V, hW, -, hxW, hV, hWV⟩ := generalized_tube_lemma isCompact_singleton
        isCompact_univ hAopen hAsub'
      refine ⟨W, ⟨hW, A, hAU, hAfin, (prod_mono_right hV).trans hWV⟩, hxW rfl⟩
  let pick : Set (Set (X × Y)) → Set X → Set (Set (X × Y)) := fun U W ↦
    Classical.epsilon fun A ↦ A ⊆ U ∧ A.Finite ∧ W ×ˢ (univ : Set Y) ⊆ ⋃₀ A
  have hpick : ∀ U W, W ∈ T U → pick U W ⊆ U ∧ (pick U W).Finite ∧
      W ×ˢ (univ : Set Y) ⊆ ⋃₀ pick U W := by
    intro U W hW
    obtain ⟨A, hAU, hAfin, hA⟩ := hW.2
    exact Classical.epsilon_spec (p := fun A ↦ A ⊆ U ∧ A.Finite ∧ W ×ˢ (univ : Set Y) ⊆ ⋃₀ A)
      ⟨A, hAU, hAfin, hA⟩
  refine ⟨fun U n ↦ ⋃ W ∈ F (fun i ↦ T (U i)) n, pick (U n) W, ?_, ?_⟩
  · intro U V n he
    have : U = V := funext fun i ↦ he i trivial
    subst this
    rfl
  · intro U hU
    obtain ⟨hsel, hcov⟩ := hw (fun i ↦ T (U i)) fun i ↦ hT _ (hU i)
    refine ⟨fun n ↦ ⟨?_, ?_⟩, ?_⟩
    · exact iUnion₂_subset fun W hW ↦ (hpick _ W ((hsel n).1 hW)).1
    · exact (hsel n).2.biUnion fun W hW ↦ (hpick _ W ((hsel n).1 hW)).2.1
    · refine covers_point_iff.mpr fun p ↦ ?_
      obtain ⟨W, hw', hpW⟩ := covers_point_iff.mp hcov p.1
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
      have hp := (hpick _ W ((hsel n).1 hn)).2.2 ⟨hpW, mem_univ p.2⟩
      obtain ⟨u, hu, hpu⟩ := mem_sUnion.mp hp
      exact ⟨u, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨W, hn, hu⟩⟩, hpu⟩

end Product

section Cone

variable {X : Type*} [TopologicalSpace X]

open TopologyByExample.UniformCone

/-- The collapse of `X × [0, 1]` onto the cone: height zero goes to the apex. -/
noncomputable def coneMap (p : X × unitInterval) : UniformCone X :=
  open scoped Classical in
  if h : 0 < (p.2 : ℝ) then of (p.1, ⟨(p.2 : ℝ), h, p.2.property.2⟩) else apex

omit [TopologicalSpace X] in
theorem height_coneMap (p : X × unitInterval) : height (coneMap p) = (p.2 : ℝ) := by
  unfold coneMap
  split_ifs with h
  · simp
  · have : (p.2 : ℝ) = 0 := le_antisymm (not_lt.mp h) p.2.property.1
    simp [this]

theorem continuous_coneMap : Continuous (coneMap : X × unitInterval → UniformCone X) := by
  rw [continuous_iff_continuousAt]
  intro q
  by_cases hq : 0 < (q.2 : ℝ)
  · let V : Set (X × unitInterval) := {p | 0 < (p.2 : ℝ)}
    have hV : IsOpen V := isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)
    have hco : ContinuousOn coneMap V := by
      rw [continuousOn_iff_continuous_domRestrict]
      let ρ : V → X × ConeHeight := fun p ↦
        (p.val.1, ⟨(p.val.2 : ℝ), p.property, p.val.2.property.2⟩)
      have hρ : Continuous ρ :=
        (continuous_fst.comp continuous_subtypeVal).prodMk
          (Continuous.subtype_mk (continuous_subtypeVal.comp
            (continuous_snd.comp continuous_subtypeVal)) _)
      have : V.domRestrict coneMap = of ∘ ρ := by
        funext p
        have hp : 0 < ((p.val.2 : unitInterval) : ℝ) := p.property
        simp [Set.domRestrict, coneMap, hp, ρ]
      rw [this]
      exact continuous_of.comp hρ
    exact hco.continuousAt (hV.mem_nhds hq)
  · have hq0 : (q.2 : ℝ) = 0 := le_antisymm (not_lt.mp hq) q.2.property.1
    have hqa : coneMap q = apex := by simp [coneMap, hq]
    rw [ContinuousAt, hqa, Filter.tendsto_def]
    intro s hs
    obtain ⟨ε, hε, hsub⟩ := exists_strip_subset hs
    have hopen : IsOpen {p : X × unitInterval | (p.2 : ℝ) < ε} :=
      isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const
    refine Filter.mem_of_superset (hopen.mem_nhds (by simpa [hq0] using hε)) fun p hp ↦ ?_
    exact hsub (by simpa [height_coneMap] using hp)

omit [TopologicalSpace X] in
theorem surjective_coneMap [Nonempty X] :
    Function.Surjective (coneMap : X × unitInterval → UniformCone X) := by
  intro z
  cases z with
  | none =>
    obtain ⟨x⟩ := ‹Nonempty X›
    exact ⟨(x, 0), by simp [coneMap, apex]; rfl⟩
  | some p =>
    refine ⟨(p.1, ⟨(p.2 : ℝ), p.2.property.1.le, p.2.property.2⟩), ?_⟩
    have h : 0 < ((⟨(p.2 : ℝ), p.2.property.1.le, p.2.property.2⟩ : unitInterval) : ℝ) :=
      p.2.property.1
    simp only [coneMap, h, ↓reduceDIte]
    rfl

/-- The uniform-height cone over a Menger space is Menger. -/
theorem wins_uniformCone (h : Wins .point .fin .sequence X) :
    Wins .point .fin .sequence (UniformCone X) := by
  rcases isEmpty_or_nonempty X with hX | hX
  · have : IsEmpty (X × ConeHeight) := ⟨fun p ↦ hX.false p.1⟩
    have : Countable (UniformCone X) :=
      inferInstanceAs (Countable (Option (X × ConeHeight)))
    exact wins_of_countable
  · exact wins_of_surjective continuous_coneMap surjective_coneMap (wins_prod_compact h)

end Cone

end TopologyByExample.SatX3

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.OpenPartCompactMetacompact
section _Consolidated_004

/-!
# Metacompactness from an open part and compact remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- An open metacompact part with compact complement makes
its ambient space metacompact. -/
theorem metacompactSpace_of_open_of_compact_compl
    {X : Type*} [TopologicalSpace X] {O : Set X} (hO : IsOpen O)
    [MetacompactSpace O] (hK : IsCompact Oᶜ) : MetacompactSpace X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨C, hCU, hCf, hKC⟩ := hK.elim_finite_subcover_image (c := id) hUo
    (by simpa only [id, ← sUnion_eq_biUnion, hU] using (subset_univ Oᶜ))
  have hc : Oᶜ ⊆ ⋃₀ C := by simpa only [id, ← sUnion_eq_biUnion] using hKC
  let e : O → X := Subtype.val
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement
    (preimage e '' U) (by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage continuous_subtypeVal) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, mem_image_of_mem _ hu, hxu⟩)
  let W : Set (Set X) := C ∪ (image e '' V)
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · intro w hw
    rcases hw with hw | ⟨v, hv, rfl⟩
    · exact hUo w (hCU hw)
    · exact hO.isOpenEmbedding_subtypeVal.isOpenMap v (hVo v hv)
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ O
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ (⟨x, hx⟩ : O))
      exact mem_sUnion.mpr ⟨e '' v, Or.inr ⟨v, hv, rfl⟩, ⟨⟨x, hx⟩, hxv, rfl⟩⟩
    · obtain ⟨c, hcC, hxc⟩ := mem_sUnion.mp (hc hx)
      exact mem_sUnion.mpr ⟨c, Or.inl hcC, hxc⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ O
    · apply (hCf.union (((hVf ⟨x, hx⟩).image Subtype.val).image (image e))).subset
      rintro _ ⟨⟨w, hw⟩, hxw, rfl⟩
      rcases hw with hw | ⟨v, hv, rfl⟩
      · exact Or.inl hw
      · obtain ⟨y, hyv, hyx⟩ := hxw
        have hy : y = (⟨x, hx⟩ : O) := Subtype.ext hyx
        exact Or.inr ⟨v, ⟨⟨v, hv⟩, by simpa [hy] using hyv, rfl⟩, rfl⟩
    · apply hCf.subset
      rintro _ ⟨⟨w, hw⟩, hxw, rfl⟩
      rcases hw with hw | ⟨v, hv, rfl⟩
      · exact hw
      · obtain ⟨y, _, rfl⟩ := hxw
        exact (hx y.property).elim
  · intro w hw
    rcases hw with hw | ⟨v, hv, rfl⟩
    · exact ⟨w, hCU hw, subset_rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      exact ⟨u, hu, image_subset_iff.mpr hvu⟩

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CocountablePointMetacompact
section _Consolidated_005

/-!
# Metacompactness of the real line with a cocountable point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.RealsCocountablePoint

/-- Adding the cocountable point preserves metacompactness of the real line. -/
theorem metacompactSpace : MetacompactSpace RealsCocountablePoint := by
  let O := range ofReal
  let e : ℝ ≃ₜ O := isOpenEmbedding_ofReal.isEmbedding.toHomeomorph
  let : MetacompactSpace O :=
    (TopologyByExample.Homeomorph.metacompactSpace_iff e).mp inferInstance
  apply metacompactSpace_of_open_of_compact_compl isOpen_range_ofReal
  have he : (range ofReal)ᶜ = {infty} := by
    ext x
    rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
    · simp [ofReal_ne_infty]
    · simp [ofReal_ne_infty]
  rw [he]
  exact isCompact_singleton

end TopologyByExample.RealsCocountablePoint

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.EllentuckMetacompact
section _Consolidated_006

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
end _Consolidated_006

-- Source: TopologyByExample.Theorems.ExtensionAndConeMengerTransfers
section _Consolidated_007

/-!
# Cofinite-point extensions: `k₂`-Hausdorff and weak Hausdorff

If `X` is `T₁` and every compact subset of `X` is finite, then every point of `X` is `k`-isolated
in the cofinite-point extension `E(X)`: the preimage of `{a}` under a map from a compact Hausdorff
space is open. Hence `E(X)` is `k₂`-Hausdorff. Conversely a weak Hausdorff `E(X)` forces `X`
to be discrete: the image of the one-point compactification of the discrete set `A` is `A ∪ {p}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatX3

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A map from a compact Hausdorff space into `E(X)` has open preimages of original points when
`X` is `T₁` and anticompact. -/
theorem isOpen_preimage_base [T1Space X] [AnticompactSpace X] {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f : K → CofinitePoint X} (hf : Continuous f) (a : X) :
    IsOpen (f ⁻¹' {CofinitePoint.base a}) := by
  have : T1Space (CofinitePoint X) := CofinitePoint.t1Space_iff.mpr ‹_›
  rw [isOpen_iff_mem_nhds]
  intro z hz
  have hZ : IsOpen (f ⁻¹' ({CofinitePoint.point} : Set (CofinitePoint X))ᶜ) :=
    isClosed_singleton.isOpen_compl.preimage hf
  have hzZ : z ∈ f ⁻¹' ({CofinitePoint.point} : Set (CofinitePoint X))ᶜ := by
    have : f z = CofinitePoint.base a := hz
    simp [this]
  obtain ⟨C, hC, hCsub, hCcomp⟩ := LocallyCompactSpace.local_compact_nhds z _ (hZ.mem_nhds hzZ)
  have hsub : f '' C ⊆ range (CofinitePoint.base : X → CofinitePoint X) := by
    rintro _ ⟨w, hw, rfl⟩
    have := hCsub hw
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff] at this
    cases h : f w with
    | point => exact absurd h this
    | base x => exact ⟨x, rfl⟩
  have hfin : (f '' C).Finite := by
    have hc : IsCompact (f '' C) := hCcomp.image hf
    have hc' : IsCompact (CofinitePoint.base ⁻¹' (f '' C)) := by
      rw [CofinitePoint.openEmbedding.isEmbedding.isCompact_iff,
        image_preimage_eq_of_subset hsub]
      exact hc
    have hf' := AnticompactSpace.finite_of_isCompact _ hc'
    have := hf'.image (CofinitePoint.base : X → CofinitePoint X)
    rwa [image_preimage_eq_of_subset hsub] at this
  have hD : IsClosed (C ∩ f ⁻¹' (f '' C \ {CofinitePoint.base a})) :=
    hCcomp.isClosed.inter ((hfin.sdiff).isClosed.preimage hf)
  have hzD : z ∉ C ∩ f ⁻¹' (f '' C \ {CofinitePoint.base a}) := by
    rintro ⟨-, h⟩
    exact h.2 hz
  refine Filter.mem_of_superset (Filter.inter_mem hC (hD.isOpen_compl.mem_nhds hzD)) ?_
  rintro w ⟨hw, hw'⟩
  by_contra hne
  exact hw' ⟨hw, ⟨mem_image_of_mem f hw, hne⟩⟩

private theorem eventually_ne [T1Space X] [AnticompactSpace X] {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f g : K → CofinitePoint X} (hf : Continuous f)
    (hg : Continuous g) {z : K} {a : X} (hfz : f z = CofinitePoint.base a) (hne : f z ≠ g z) :
    {w | f w ≠ g w} ∈ 𝓝 z := by
  have : T1Space (CofinitePoint X) := CofinitePoint.t1Space_iff.mpr ‹_›
  have hA := (isOpen_preimage_base hf a).mem_nhds (show z ∈ _ from hfz)
  have hB : g ⁻¹' ({CofinitePoint.base a} : Set (CofinitePoint X))ᶜ ∈ 𝓝 z :=
    (isClosed_singleton.isOpen_compl.preimage hg).mem_nhds (by
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
      rw [hfz] at hne
      exact fun h ↦ hne h.symm)
  refine Filter.mem_of_superset (Filter.inter_mem hA hB) ?_
  rintro w ⟨hw, hw'⟩ h
  simp only [mem_preimage, mem_singleton_iff] at hw
  simp only [mem_preimage, mem_compl_iff, mem_singleton_iff] at hw'
  exact hw' (h ▸ hw)

/-- The cofinite-point extension of a `T₁` anticompact space is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_cofinitePoint [T1Space X] [AnticompactSpace X] :
    CompactTests.KTwoHausdorff (CofinitePoint X) := by
  constructor
  intro K _ _ _ f g hf hg
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  have hne : f z ≠ g z := hz
  cases hfz : f z with
  | base a => exact eventually_ne hf hg hfz hne
  | point =>
    cases hgz : g z with
    | point => exact absurd (hfz.trans hgz.symm) hne
    | base b =>
      have := eventually_ne hg hf hgz (fun h ↦ hne h.symm)
      exact Filter.mem_of_superset this fun w hw h ↦ hw h.symm

/-- If the cofinite-point extension of `X` is weak Hausdorff, then `X` is discrete. -/
theorem discrete_of_weakHausdorff [h : WeakHausdorffSpace (CofinitePoint X)] :
    DiscreteTopology X := by
  rw [discreteTopology_iff_forall_isClosed]
  intro A
  let : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  let g : OnePoint A → CofinitePoint X :=
    OnePoint.rec CofinitePoint.point (fun a ↦ CofinitePoint.base a.val)
  have hg : Continuous g := by
    rw [continuous_def]
    intro U hU
    rw [OnePoint.isOpen_def]
    refine ⟨fun hinf ↦ ?_, isOpen_discrete _⟩
    have hp : (CofinitePoint.point : CofinitePoint X) ∈ U := hinf
    have hfin := hU.2 hp
    refine Set.Finite.isCompact ?_
    refine (hfin.preimage (f := fun a : A ↦ (CofinitePoint.base a.val : CofinitePoint X))
      (fun a _ b _ hab ↦ Subtype.ext (CofinitePoint.base.inj hab))).subset ?_
    intro a ha
    exact ha
  have hc := h.out (OnePoint A) g hg
  have hrange : range g = insert CofinitePoint.point (CofinitePoint.base '' A) := by
    ext p
    constructor
    · rintro ⟨q, rfl⟩
      induction q using OnePoint.rec with
      | infty => exact Or.inl rfl
      | coe a => exact Or.inr ⟨a.val, a.property, rfl⟩
    · rintro (rfl | ⟨x, hx, rfl⟩)
      · exact ⟨OnePoint.infty, rfl⟩
      · exact ⟨((⟨x, hx⟩ : A) : OnePoint A), rfl⟩
  have ho := hc.isOpen_compl.1
  have : CofinitePoint.base ⁻¹' (range g)ᶜ = Aᶜ := by
    ext x
    simp [hrange, CofinitePoint.base.injEq]
  rw [this] at ho
  exact isOpen_compl_iff.mp ho

end TopologyByExample.SatX3

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.InterlockingMetacompact
section _Consolidated_008

/-!
# Metacompactness of the interlocking interval topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.InterlockingInterval

/-- The generating cover is a point-finite refinement of every open cover. -/
theorem metacompactSpace : MetacompactSpace InterlockingInterval := by
  classical
  refine ⟨fun U hUo hU ↦ ⟨subbasis, ?_, ?_, ?_, ?_⟩⟩
  · rintro _ ⟨n, hn, rfl⟩
    exact isOpen_S hn
  · apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn, hx⟩ := exists_mem_S x
    exact mem_sUnion.mpr ⟨S n, ⟨n, hn, rfl⟩, hx⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iio (⌈toReal x + (toReal x)⁻¹⌉₊ + 1)).image S).subset
    rintro _ ⟨⟨_, n, hn, rfl⟩, hx, rfl⟩
    refine ⟨n, ?_, rfl⟩
    have hxpos := toReal_pos x
    have hxinv := inv_pos.mpr hxpos
    have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
    have hlt : (n : ℝ) < toReal x + (toReal x)⁻¹ := by
      rcases hx with h | ⟨h, _⟩
      · have := (lt_inv_comm₀ hxpos hnpos).mp h
        linarith
      · linarith
    have hB := Nat.le_ceil (toReal x + (toReal x)⁻¹)
    have : (n : ℝ) < ⌈toReal x + (toReal x)⁻¹⌉₊ + 1 := by linarith
    exact mem_Iio.mpr (by exact_mod_cast this)
  · rintro _ ⟨n, hn, rfl⟩
    let x := mk ((n : ℝ) + 1 / 2) n (by linarith) (by linarith)
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
    refine ⟨u, hu, ?_⟩
    have hxU := (hUo u hu).mem_nhds hxu
    rw [nhds_eq_principal_S hn (by dsimp [x]; linarith) (by dsimp [x]; linarith)] at hxU
    exact hxU

end TopologyByExample.InterlockingInterval

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.KatetovMetacompact
section _Consolidated_009

/-!
# Countable metacompactness of Katětov's subspace

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.KatetovSubspace

/-- Katětov's subspace is countably metacompact for every free ultrafilter parameter. -/
theorem countablyMetacompactSpace {v : Ultrafilter ℕ} (hv : (v : Filter ℕ) ≤ cofinite) :
    CountablyMetacompactSpace (KatetovSubspace v) := by
  apply countablyMetacompactSpace_of_closed_discrete_countable_compl
    (D := {x : KatetovSubspace v | x.val ∉ range pure})
    isOpen_setOf_mem_range_pure.isClosed_compl
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun x hx ↦ ?_
    obtain ⟨r, hr, hrx⟩ : ∃ r, Irrational r ∧ point v r = x.val :=
      (mem_katetovSet.1 x.property).resolve_left fun ⟨k, hk⟩ ↦ hx ⟨k, hk.symm⟩
    refine ⟨Subtype.val ⁻¹' {u | range (code r) ∈ u},
      (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, ?_⟩
    ext y
    refine ⟨fun ⟨hy, hyp⟩ ↦ Subtype.ext ((eq_of_mem_of_notMem_range_pure hv hy hyp).trans hrx),
      ?_⟩
    rintro rfl
    exact ⟨by simp [← hrx, range_code_mem], hx⟩
  · apply (countable_range (nat v)).mono
    intro x hx
    have hx' : x.val ∈ range pure := not_not.mp hx
    obtain ⟨k, hk⟩ := hx'
    exact ⟨k, Subtype.ext hk⟩

/-- The canonical Katětov subspace is countably metacompact. -/
theorem countablyMetacompactSpace_hyperfilter :
    CountablyMetacompactSpace (KatetovSubspace (hyperfilter ℕ)) :=
  countablyMetacompactSpace hyperfilter_le_cofinite

end TopologyByExample.KatetovSubspace

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.MengerSquare
section _Consolidated_010

/-!
# Lindelöf squares and the deleted radius plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MengerMore

open CoverGames TopologicalSpace

variable {X : Type} [TopologicalSpace X]

/-- Apply the countable subcover condition to finite unions covering small squares. -/
theorem lindelof_square (h : CountableSubcover .omega X) : LindelofSpace (X × X) := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hc ↦ ?_⟩
  let V (F : Finset ι) := ⋃ i ∈ F, U i
  let A := {s : Set X | IsOpen s ∧ ∃ F : Finset ι, s ×ˢ s ⊆ V F}
  have ha (s : Set X) (hs : s.Finite) : ∃ t ∈ A, s ⊆ t := by
    obtain ⟨F, hf⟩ := (hs.prod hs).isCompact.elim_finite_subcover U ho
      (fun _ _ ↦ hc (mem_univ _))
    let p (f : Bool → X) := (f false, f true)
    have hp : Continuous p := (continuous_apply _).prodMk (continuous_apply _)
    have hw : IsOpen (V F) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i
    obtain ⟨t, ht, hst, ht'⟩ := SelectionPrinciples.exists_open_uniform_power hs.toFinset
      (hw.preimage hp) (fun f h ↦ hf ⟨hs.mem_toFinset.mp (h false trivial),
        hs.mem_toFinset.mp (h true trivial)⟩)
    refine ⟨t, ⟨ht, F, ?_⟩, by simpa using hst⟩
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    exact ht' (a := fun b ↦ if b then y else x) (fun b _ ↦ by cases b <;> assumption)
  by_cases hu : univ ∈ A
  · obtain ⟨-, F, hF⟩ := hu
    exact ⟨F, F.countable_toSet, fun _ _ ↦ hF ⟨trivial, trivial⟩⟩
  obtain ⟨t, ht, -⟩ := ha ∅ finite_empty
  obtain ⟨B, hb, hct, hcov⟩ := h.out A
    ⟨⟨t, ht⟩, fun _ h ↦ h.1, fun _ ↦ hu, ha⟩
  choose! F hF using fun s (hs : s ∈ B) ↦ (hb hs).2
  refine ⟨⋃ s ∈ B, (F s : Set ι), hct.biUnion fun s _ ↦ (F s).countable_toSet, ?_⟩
  rintro ⟨x, y⟩ _
  obtain ⟨s, hs, hxy⟩ := hcov {x, y} (finite_singleton y |>.insert x)
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp
    (hF s hs (show (x, y) ∈ s ×ˢ s from ⟨hxy (by simp), hxy (by simp)⟩))
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨s, hs, hi⟩, hm⟩

theorem sorgenfrey_omega : ¬CountableSubcover .omega SorgenfreyLine :=
  fun h ↦ SorgenfreyLine.not_lindelofSpace_prod (lindelof_square h)



open DeletedRadius DeletedDiscPlane in
theorem deleted_omega : ¬CountableSubcover .omega DeletedRadius := by
  intro h
  have := lindelof_square h
  let D := {x : DeletedRadius | (DeletedRadius.toPlane x).2 = 0}
  have hd : IsClosed D := isClosed_eq (continuous_snd.comp DeletedRadius.continuous_toPlane)
    continuous_const
  let g (x : D) : SorgenfreyLine := SorgenfreyLine.toReal.symm (-(DeletedRadius.toPlane x).1)
  have hg : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply (SorgenfreyLine.nhds_basis_Ico (g x)).tendsto_right_iff.mpr
    intro y hy
    have hc : Continuous (fun z : D ↦ SorgenfreyLine.toReal (g z)) :=
      (continuous_fst.comp (DeletedRadius.continuous_toPlane.comp continuous_subtypeVal)).neg
    have hlt : ∀ᶠ z : D in 𝓝 x, g z < y :=
      hc.continuousAt.eventually (gt_mem_nhds
        (show SorgenfreyLine.toReal (g x) < SorgenfreyLine.toReal y from hy))
    let p := DeletedRadius.toPlane x
    have ho : IsOpen (DeletedDiscPlane.ofPlane '' nbhd (Ioi (0 : ℝ)) p 1 : Set DeletedRadius) :=
      isOpen_nbhd add_notMem p 1
    filter_upwards [hlt, (ho.preimage continuous_subtypeVal).mem_nhds
      (show x ∈ _ from ⟨p, mem_nbhd_self zero_notMem _ one_pos, rfl⟩)] with z hz hm
    obtain ⟨w, hw, he⟩ := hm
    have he' : w = DeletedRadius.toPlane z := he
    subst w
    have hl : (DeletedRadius.toPlane z).1 ≤ p.1 := le_of_not_gt fun hh ↦
      hw.2 ⟨(show (DeletedRadius.toPlane z).2 = 0 from z.property).trans
        (show p.2 = 0 from x.property).symm, sub_pos.mpr hh⟩
    exact ⟨neg_le_neg hl, hz⟩
  have hs : Function.Surjective g := fun r ↦
    ⟨⟨DeletedRadius.ofPlane (-SorgenfreyLine.toReal r, 0), rfl⟩,
      SorgenfreyLine.toReal.injective (neg_neg _)⟩
  have hl : LindelofSpace (D × D) := isLindelof_univ_iff.mp (IsClosedEmbedding.isLindelof_preimage
    (hd.isClosedEmbedding_subtypeVal.prodMap hd.isClosedEmbedding_subtypeVal)
    isLindelof_univ)
  apply SorgenfreyLine.not_lindelofSpace_prod
  apply isLindelof_univ_iff.mp
  rw [← (hs.prodMap hs).range_eq]
  exact isLindelof_range (hg.prodMap hg)

end TopologyByExample.MengerMore

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.MetricOpenExtensionMetacompact
section _Consolidated_011

/-!
# Metacompactness after making a subset open

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample

/-- Outside a newly opened subset the neighbourhood filter is unchanged. -/
theorem nhds_inf_generateFrom_singleton_of_notMem
    {X : Type*} (t : TopologicalSpace X) (D : Set X) {x : X} (hx : x ∉ D) :
    @nhds X (t ⊓ generateFrom {D}) x = @nhds X t x := by
  rw [nhds_inf, nhds_generateFrom]
  simp [hx]

/-- Inclusion of the newly opened subset is continuous from its original topology. -/
theorem continuous_subtypeVal_inf_generateFrom_singleton
    {X : Type*} [t : TopologicalSpace X] (D : Set X) :
    Continuous[inferInstance, t ⊓ generateFrom {D}] (Subtype.val : D → X) := by
  rw [continuous_inf_rng]
  refine ⟨continuous_subtypeVal, continuous_generateFrom_iff.mpr ?_⟩
  intro s hs
  have heq : s = D := hs
  subst s
  have he : (Subtype.val : D → X) ⁻¹' D = univ := by ext x; simp
  rw [he]
  exact isOpen_univ

/-- Inclusion of the newly opened subset is an open map. -/
theorem isOpenMap_subtypeVal_inf_generateFrom_singleton
    {X : Type*} [t : TopologicalSpace X] (D : Set X) :
    @IsOpenMap D X inferInstance (t ⊓ generateFrom {D}) Subtype.val := by
  intro s hs
  obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp hs
  rw [image_preimage_eq_inter_range, Subtype.range_coe_subtype]
  exact @IsOpen.inter X (t ⊓ generateFrom {D}) _ _
    (TopologicalSpace.le_def.mp inf_le_left v hv)
    (TopologicalSpace.le_def.mp inf_le_right D (isOpen_generateFrom_of_mem rfl))

/-- Declaring a subset open preserves metacompactness when every original subspace
is metacompact. -/
theorem metacompactSpace_inf_generateFrom_singleton_of_hereditary
    {X : Type*} [t : TopologicalSpace X] (h : ∀ S : Set X, MetacompactSpace S) (D : Set X) :
    @MetacompactSpace X (t ⊓ generateFrom {D}) := by
  classical
  refine @MetacompactSpace.mk X (t ⊓ generateFrom {D}) ?_
  intro U hUo hU
  let A := interior '' U
  have hAo : ∀ a ∈ A, IsOpen a := by
    rintro _ ⟨u, hu, rfl⟩
    exact isOpen_interior
  let : MetacompactSpace (⋃₀ A) := h _
  let : MetacompactSpace D := h _
  obtain ⟨B, hBo, hB, hBf, hBA⟩ :=
    exists_pointFinite_refinement_of_metacompact_union A hAo
  let e : D → X := Subtype.val
  obtain ⟨C, hCo, hC, hCf, hCU⟩ := MetacompactSpace.pointFinite_refinement
    (preimage e '' U) (by
      rintro _ ⟨u, hu, rfl⟩
      exact @IsOpen.preimage D X _ (t ⊓ generateFrom {D}) e
        (continuous_subtypeVal_inf_generateFrom_singleton D) u (hUo u hu)) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩)
  refine ⟨B ∪ (image e '' C), ?_, ?_, ?_, ?_⟩
  · intro v hv
    rcases hv with hv | ⟨c, hc, rfl⟩
    · exact TopologicalSpace.le_def.mp inf_le_left v (hBo v hv)
    · exact isOpenMap_subtypeVal_inf_generateFrom_singleton D c (hCo c hc)
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ D
    · obtain ⟨c, hc, hxc⟩ := mem_sUnion.mp (hC ▸ mem_univ (⟨x, hx⟩ : D))
      exact mem_sUnion.mpr ⟨e '' c, Or.inr ⟨c, hc, rfl⟩, ⟨⟨x, hx⟩, hxc, rfl⟩⟩
    · obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
      have hn : u ∈ @nhds X t x := by
        rw [← nhds_inf_generateFrom_singleton_of_notMem t D hx]
        exact @IsOpen.mem_nhds X (t ⊓ generateFrom {D}) x u (hUo u hu) hxu
      have hxA : x ∈ ⋃₀ A := mem_sUnion.mpr
        ⟨interior u, ⟨u, hu, rfl⟩, mem_interior_iff_mem_nhds.mpr hn⟩
      obtain ⟨b, hb, hxb⟩ := mem_sUnion.mp (hB ▸ hxA)
      exact mem_sUnion.mpr ⟨b, Or.inl hb, hxb⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ D
    · apply (((hBf x).image Subtype.val).union
        (((hCf ⟨x, hx⟩).image Subtype.val).image (image e))).subset
      rintro _ ⟨⟨v, hv⟩, hxv, rfl⟩
      rcases hv with hv | ⟨c, hc, rfl⟩
      · exact Or.inl ⟨⟨v, hv⟩, hxv, rfl⟩
      · obtain ⟨y, hyc, hyx⟩ := hxv
        have hy : y = (⟨x, hx⟩ : D) := Subtype.ext hyx
        exact Or.inr ⟨c, ⟨⟨c, hc⟩, by simpa [hy] using hyc, rfl⟩, rfl⟩
    · apply ((hBf x).image Subtype.val).subset
      rintro _ ⟨⟨v, hv⟩, hxv, rfl⟩
      rcases hv with hv | ⟨c, hc, rfl⟩
      · exact ⟨⟨v, hv⟩, hxv, rfl⟩
      · obtain ⟨y, _, hyx⟩ := hxv
        exact (hx (hyx ▸ y.property)).elim
  · intro v hv
    rcases hv with hv | ⟨c, hc, rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hBA v hv
      exact ⟨u, hu, hvu.trans interior_subset⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hcu⟩ := hCU c hc
      exact ⟨u, hu, image_subset_iff.mpr hcu⟩

/-- Declaring one subset of a metrizable space open preserves metacompactness. -/
theorem metacompactSpace_inf_generateFrom_singleton
    {X : Type*} [t : TopologicalSpace X] [MetrizableSpace X] (D : Set X) :
    @MetacompactSpace X (t ⊓ generateFrom {D}) := by
  apply metacompactSpace_inf_generateFrom_singleton_of_hereditary
  intro S
  let : ParacompactSpace S := paracompactSpace_of_pseudoMetrizableSpace
  infer_instance

/-- Declaring one subset of a regular hereditarily Lindelöf space open preserves
metacompactness. -/
theorem metacompactSpace_inf_generateFrom_singleton_of_regular_hereditarilyLindelof
    {X : Type*} [t : TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X]
    (D : Set X) : @MetacompactSpace X (t ⊓ generateFrom {D}) := by
  apply metacompactSpace_inf_generateFrom_singleton_of_hereditary
  intro S
  let : ParacompactSpace S := paracompactSpace_of_regularSpace_of_lindelofSpace
  infer_instance

namespace IndiscreteExtension

/-- Each indiscrete extension of the real line is metacompact. -/
theorem metacompactSpace (D : Set ℝ) : MetacompactSpace (IndiscreteExtension D) := by
  let : TopologicalSpace (IndiscreteExtension D) := induced toReal inferInstance
  let : MetrizableSpace (IndiscreteExtension D) :=
    (IsEmbedding.mk ⟨rfl⟩ toReal.injective).metrizableSpace
  exact metacompactSpace_inf_generateFrom_singleton (toReal ⁻¹' D)

end IndiscreteExtension

namespace IndiscreteRationalExtension

/-- The indiscrete rational extension is metacompact. -/
theorem metacompactSpace : MetacompactSpace IndiscreteRationalExtension :=
  IndiscreteExtension.metacompactSpace _

end IndiscreteRationalExtension

namespace IndiscreteIrrationalExtension

/-- The indiscrete irrational extension is metacompact. -/
theorem metacompactSpace : MetacompactSpace IndiscreteIrrationalExtension :=
  IndiscreteExtension.metacompactSpace _

end IndiscreteIrrationalExtension
namespace StrongParallelLine

/-- The strong parallel line is metacompact. -/
theorem metacompactSpace : MetacompactSpace StrongParallelLine :=
  @metacompactSpace_inf_generateFrom_singleton_of_regular_hereditarilyLindelof
    DoubleArrow _ inferInstance inferInstance DoubleArrow.upperArrow

end StrongParallelLine
end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.MysiorMetacompact
section _Consolidated_012

/-!
# Metacompactness of Mysior's space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.Mysior

/-- Mysior's space is metacompact. -/
theorem metacompactSpace : MetacompactSpace Mysior := by
  classical
  let K : Mysior → Set Mysior
    | infty => univ
    | mk x y => if y = 0 then wedge x else {mk x y}
  have hK (z : Mysior) : IsOpen (K z) ∧ z ∈ K z := by
    cases z with
    | infty => exact ⟨isOpen_univ, mem_univ _⟩
    | mk x y =>
      by_cases hy : y = 0
      · subst y
        simpa only [K, ite_true] using ⟨isOpen_wedge x, mk_mem_wedge_self x⟩
      · simp only [K, hy, ite_false]
        exact ⟨isOpen_singleton_mk hy, rfl⟩
  have hindex (p : Mysior) : {z : Mysior | p ∈ K z}.Finite := by
    cases p with
    | infty =>
      apply (finite_singleton infty).subset
      intro z hz
      change infty ∈ K z at hz
      cases z with
      | infty => exact rfl
      | mk x y =>
        by_cases hy : y = 0
        · exact (infty_notMem_wedge x (by simpa only [K, hy, ite_true] using hz)).elim
        · have h : infty = mk x y := by simpa only [K, hy, ite_false, mem_singleton_iff] using hz
          cases h
    | mk a b =>
      apply (Set.toFinite ({infty, mk a 0, mk (a - b) 0, mk a b} : Set Mysior)).subset
      intro z hz
      change mk a b ∈ K z at hz
      cases z with
      | infty => simp
      | mk x y =>
        by_cases hy : y = 0
        · subst y
          have hw : mk a b ∈ wedge x := by simpa only [K, ite_true] using hz
          rcases (mk_mem_wedge.mp hw).2 with h | h
          · simp [h]
          · have hx : x = a - b := by linarith
            simp [hx]
        · have he : mk a b = mk x y := by
            simpa only [K, hy, ite_false, mem_singleton_iff] using hz
          rw [← he]
          simp
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hex (z : Mysior) : ∃ u ∈ U, z ∈ u := mem_sUnion.mp (hU ▸ mem_univ z)
  choose u hu hzu using hex
  let v (z : Mysior) := u z ∩ K z
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact (hUo _ (hu z)).inter (hK z).1
  · apply eq_univ_of_forall
    intro z
    exact mem_sUnion.mpr ⟨v z, mem_range_self z, hzu z, (hK z).2⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hindex x).image v).subset
    rintro _ ⟨⟨_, z, rfl⟩, hx, rfl⟩
    exact ⟨z, hx.2, rfl⟩
  · rintro _ ⟨z, rfl⟩
    exact ⟨u z, hu z, inter_subset_left⟩

end TopologyByExample.Mysior

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.NiemytzkiNonMetaLindelof
section _Consolidated_013

/-!
# The Niemytzki plane is not meta-Lindelöf

Cover the Niemytzki plane by the open upper half-plane and, for each point `p` of the axis, the
tangent disc of radius `1` at `p` together with `p`.  A point-countable open refinement picks a
member `V p` for each `p`, and these are pairwise distinct; each contains a tangent disc of some
radius.  Uncountably many axis points have radius at least `1 / m` for one `m`, and uncountably
many of those lie within `1 / m` of one point `k / m`.  The point `(k / m, 1 / m)` lies in all the
corresponding discs, hence in uncountably many members, a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatV2

open Niemytzki

/-- A point of the axis in a tangent disc together with its point of tangency lies at its centre. -/
theorem eq_of_axisPt_mem {x y : ℝ} {r : ℝ} (h : axisPt x ∈ insert (axisPt y) (disc y r)) :
    x = y := by
  rcases h with h | h
  · have := congrArg (fun p : Niemytzki ↦ p.toPlane.1) h
    simpa [toPlane_axisPt] using this
  · exact absurd h (notMem_disc_of_mem_axis (by simp [axis, toPlane_axisPt]))

/-- The point `(c, t)` lies in the tangent disc of radius `r` at `x` when
`(c - x)² + t² < 2 r t`. -/
theorem ofPlane_mem_disc' {x r c t : ℝ} (ht : 0 < t) (h : (c - x) ^ 2 + t ^ 2 < 2 * r * t) :
    ofPlane (c, t) ∈ disc x r := by
  simp only [disc, mem_ofPred_eq, toPlane_ofPlane (show 0 ≤ (c, t).2 from ht.le)]
  exact h

/-- **The Niemytzki plane is not meta-Lindelöf.** -/
theorem not_metaLindelofSpace : ¬ MetaLindelofSpace Niemytzki := by
  intro h
  let 𝒰 : Set (Set Niemytzki) := insert axisᶜ (range fun x : ℝ ↦ insert (axisPt x) (disc x 1))
  have hopen : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨x, rfl⟩)
    · exact isOpen_compl_axis
    · exact isOpen_insert_disc x one_pos
  have hcov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases hp : p ∈ axis
    · refine mem_sUnion.mpr ⟨insert (axisPt p.toPlane.1) (disc p.toPlane.1 1),
        Or.inr ⟨_, rfl⟩, Or.inl ?_⟩
      exact eq_axisPt hp
    · exact mem_sUnion.mpr ⟨axisᶜ, Or.inl rfl, hp⟩
  obtain ⟨V, hV, hcount⟩ := h.refineCover 𝒰 hopen hcov
  have hmem : ∀ x : ℝ, ∃ v ∈ V 0, axisPt x ∈ v := fun x ↦
    mem_sUnion.mp (show axisPt x ∈ ⋃₀ V 0 by rw [(hV 0).cover]; trivial)
  choose v hvV hxv using hmem
  have hsub : ∀ x, v x ⊆ insert (axisPt x) (disc x 1) := by
    intro x
    obtain ⟨u, hu, hvu⟩ := (hV 0).refines (v x) (hvV x)
    rcases hu with rfl | ⟨y, rfl⟩
    · exact absurd (hvu (hxv x)) (by simp [axis, toPlane_axisPt])
    · have hxy := eq_of_axisPt_mem (hvu (hxv x))
      subst hxy
      exact hvu
  have hinj : Function.Injective v := by
    intro x x' hxx'
    have := hsub x' (hxx' ▸ hxv x)
    exact eq_of_axisPt_mem this
  have hrad : ∀ x : ℝ, ∃ r : ℝ, 0 < r ∧ insert (axisPt x) (disc x r) ⊆ v x := fun x ↦
    (hasBasis_nhds_axisPt x).mem_iff.mp (((hV 0).isOpen _ (hvV x)).mem_nhds (hxv x))
  choose r hr hrsub using hrad
  -- every real lies in one of the countable pieces
  have hpiece : ∀ (m : ℕ) (k : ℤ), {x : ℝ | 1 / ((m : ℝ) + 1) ≤ r x ∧
      |x - k / ((m : ℝ) + 1)| < 1 / ((m : ℝ) + 1)}.Countable := by
    intro m k
    have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    set z : Niemytzki := ofPlane (k / ((m : ℝ) + 1), 1 / ((m : ℝ) + 1)) with hz
    refine Set.MapsTo.countable_of_injOn (f := v) (t := {w ∈ V 0 | z ∈ w}) ?_ hinj.injOn
      ((hcount z))
    rintro x ⟨hrx, hxk⟩
    refine ⟨hvV x, hrsub x (Or.inr ?_)⟩
    refine disc_mono hrx ?_
    refine ofPlane_mem_disc' (by positivity) ?_
    have hsq : (k / ((m : ℝ) + 1) - x) ^ 2 < (1 / ((m : ℝ) + 1)) ^ 2 := by
      refine sq_lt_sq.mpr ?_
      rw [abs_sub_comm, abs_of_pos (by positivity : (0 : ℝ) < 1 / ((m : ℝ) + 1))]
      exact hxk
    nlinarith
  have hcover : (univ : Set ℝ) ⊆ ⋃ (m : ℕ) (k : ℤ), {x : ℝ | 1 / ((m : ℝ) + 1) ≤ r x ∧
      |x - k / ((m : ℝ) + 1)| < 1 / ((m : ℝ) + 1)} := by
    intro x _
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (hr x)
    refine mem_iUnion₂.mpr ⟨m, ⌊x * ((m : ℝ) + 1)⌋, hm.le, ?_⟩
    have hm0 : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    have h1 := Int.floor_le (x * ((m : ℝ) + 1))
    have h2 := Int.lt_floor_add_one (x * ((m : ℝ) + 1))
    have h3 : (⌊x * ((m : ℝ) + 1)⌋ : ℝ) / ((m : ℝ) + 1) ≤ x := by
      rw [div_le_iff₀ hm0]; exact h1
    have h4 : x < ((⌊x * ((m : ℝ) + 1)⌋ : ℝ) + 1) / ((m : ℝ) + 1) := by
      rw [lt_div_iff₀ hm0]; exact h2
    rw [abs_lt]
    constructor
    · have : (0 : ℝ) ≤ x - (⌊x * ((m : ℝ) + 1)⌋ : ℝ) / ((m : ℝ) + 1) := by linarith
      have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    · have : ((⌊x * ((m : ℝ) + 1)⌋ : ℝ) + 1) / ((m : ℝ) + 1) =
          (⌊x * ((m : ℝ) + 1)⌋ : ℝ) / ((m : ℝ) + 1) + 1 / ((m : ℝ) + 1) := by ring
      linarith
  have hcnt : (univ : Set ℝ).Countable :=
    (Set.countable_iUnion fun m ↦ Set.countable_iUnion fun k ↦ hpiece m k).mono hcover
  exact Cardinal.not_countable_real hcnt

end TopologyByExample.SatV2

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.OpenLongRayMetacompact
section _Consolidated_014

/-!
# The open long ray is not metacompact

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.OpenLongRay

/-- A closed tail obstructs metacompactness of the open long ray. -/
theorem not_metacompactSpace : ¬ MetacompactSpace OpenLongRay := by
  intro h
  let := h
  let a : OpenLongRay := Classical.choice inferInstance
  let : MetacompactSpace (Ici a) :=
    isClosed_Ici.isClosedEmbedding_subtypeVal.metacompactSpace
  let : CountablyCompactSpace (Ici a) :=
    isCountablyCompact_iff_countablyCompactSpace.mp (isCountablyCompact_Ici a)
  exact not_compactSpace_of_noMaxOrder (X := Ici a)
    compactSpace_of_metacompactSpace_of_countablyCompactSpace

end TopologyByExample.OpenLongRay

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.OriginsMetacompact
section _Consolidated_015

/-!
# Countable metacompactness of lines with several origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- Splitting one point preserves the property that every closed set is a G-delta. -/
theorem WithOrigins.closed_gdelta {X I : Type*} [TopologicalSpace X] [T1Space X]
    [PerfectlyNormalSpace X] [Nonempty I] {p : X} {A : Set (WithOrigins X p I)}
    (hA : IsClosed A) : IsGδ A := by
  classical
  let i : I := Classical.choice inferInstance
  let D : Set (WithOrigins X p I) := proj ⁻¹' {p}
  have hD : IsGδ D := isClosed_singleton.isGδ.preimage continuous_proj
  have hB : IsGδ (proj ⁻¹' (chart i ⁻¹' A) : Set (WithOrigins X p I)) :=
    (hA.preimage (continuous_chart i)).isGδ.preimage continuous_proj
  have hDc : IsClosed D := isClosed_singleton.preimage continuous_proj
  let T : Set I := {j | origin j ∉ A}
  have hT : IsOpen ((origin '' T : Set (WithOrigins X p I))ᶜ) :=
    (isClosed_origin_image T).isOpen_compl
  have he : A = ((proj ⁻¹' (chart i ⁻¹' A)) ∩ Dᶜ) ∪
      (D ∩ (origin '' T)ᶜ) := by
    ext q
    obtain ⟨x, j, rfl⟩ := exists_mk q
    by_cases hx : x = p
    · subst x
      simp only [mem_union, mem_inter_iff, mem_preimage, proj_mk, mem_compl_iff,
        D, mem_singleton_iff, not_true_eq_false, and_false, false_or, true_and]
      constructor
      · intro ha ⟨k, hk, hkj⟩
        exact hk (hkj ▸ ha)
      · intro ha
        by_contra h
        exact ha ⟨j, h, rfl⟩
    · have hm : mk x i = (mk x j : WithOrigins X p I) := mk_eq_mk_of_ne hx i j
      simp [D, hx, chart, hm]
  rw [he]
  exact (hB.inter hDc.isOpen_compl.isGδ).union (hD.inter hT.isGδ)

/-- Every line with an arbitrary set of origins is countably metacompact. -/
theorem LineWithOrigins.countablyMetacompactSpace {I : Type*} :
    CountablyMetacompactSpace (LineWithOrigins I) := by
  cases isEmpty_or_nonempty I
  · infer_instance
  · exact countablyMetacompactSpace_of_closed_gdelta fun _ h ↦ WithOrigins.closed_gdelta h

end TopologyByExample

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.PointedIrrationalMetacompact
section _Consolidated_016

/-!
# Countable metacompactness fails for the pointed irrational extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.PointedIrrationalExtension
open PointedExtension

/-- A rational tail after removing finitely many encoded rationals. -/
def rationalTail (n : ℕ) : Set PointedIrrationalExtension :=
  (fun q : ℚ ↦ toReal.symm (q : ℝ)) '' {q | n ≤ Encodable.encode q}

/-- Every tail is closed in the pointed irrational extension. -/
theorem isClosed_rationalTail (n : ℕ) : IsClosed (rationalTail n) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  apply Filter.mem_of_superset
    ((PointedExtension.isOpen_preimage_insert (x := toReal x) isOpen_univ (mem_univ _)).mem_nhds
      (show x ∈ toReal ⁻¹' insert (toReal x) ({y | Irrational y} ∩ univ) by simp))
  intro y hy hyt
  rcases hy with hy | hy
  · exact hx (toReal.injective hy ▸ hyt)
  · obtain ⟨q, hq, rfl⟩ := hyt
    exact (Rat.not_irrational q) (by simpa using hy.1)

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

/-- The pointed irrational extension is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace PointedIrrationalExtension := by
  apply not_countablyMetacompactSpace_of_dense_traces id continuous_id rationalTail
    isClosed_rationalTail antitone_rationalTail iInter_rationalTail
  intro n U hU hFU
  change Dense U
  apply dense_iff_closure_eq.mpr
  rw [closure_eq hU, (dense_image_rationalTail n).mono (image_mono hFU) |>.closure_eq]
  exact preimage_univ

end TopologyByExample.PointedIrrationalExtension

end
end _Consolidated_016

-- Source: TopologyByExample.Theorems.PlaneClosedCover
section _Consolidated_017

/-!
# Closed covers in topologies with continuous coordinate lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A countable closed cover contains a Euclidean rectangle when both coordinate
lines are continuous. -/
theorem exists_rectangle_subset_closed_cover {X : Type*} [TopologicalSpace X]
    (e : ℝ × ℝ → X)
    (hh : ∀ b : ℝ, Continuous fun a : ℝ ↦ e (a, b))
    (hv : ∀ a : ℝ, Continuous fun b : ℝ ↦ e (a, b))
    (C : ℕ → Set X) (hC : ∀ n, IsClosed (C n)) (hcov : ⋃ n, C n = univ) :
    ∃ n, ∃ U V : Set ℝ, IsOpen U ∧ U.Nonempty ∧ IsOpen V ∧ V.Nonempty ∧
      U ×ˢ V ⊆ e ⁻¹' C n := by
  classical
  let I := {q : ℚ × ℚ // q.1 < q.2}
  let E (i : ℕ × I) : Set ℝ :=
    {x | ∀ y ∈ Ioo (i.2.val.1 : ℝ) i.2.val.2, e (x, y) ∈ C i.1}
  have hE : ∀ i, IsClosed (E i) := by
    intro i
    have heq : E i = ⋂ y, ⋂ (_ : y ∈ Ioo (i.2.val.1 : ℝ) i.2.val.2),
        (fun x ↦ e (x, y)) ⁻¹' C i.1 := by
      ext x
      simp [E]
    rw [heq]
    exact isClosed_iInter fun y ↦ isClosed_iInter fun _ ↦ (hC i.1).preimage (hh y)
  have hEc : (univ : Set ℝ) ⊆ ⋃ i, E i := by
    intro x _
    obtain ⟨n, W, hW, hWne, hWC⟩ := exists_subset_of_isOpen_subset_iUnion
      (O := univ) isOpen_univ univ_nonempty
      (C := fun n ↦ (fun y ↦ e (x, y)) ⁻¹' C n)
      (fun n ↦ (hC n).preimage (hv x)) (fun y _ ↦ by
        simpa only [mem_iUnion, mem_preimage] using
          (show e (x, y) ∈ ⋃ n, C n by rw [hcov]; trivial))
    obtain ⟨q, r, hqr, hsub⟩ := exists_rat_Ioo_subset hW hWne
    exact mem_iUnion.mpr ⟨(n, ⟨(q, r), hqr⟩), fun y hy ↦ hWC (hsub hy)⟩
  obtain ⟨i, U, hU, hUne, hUE⟩ := exists_subset_of_isOpen_subset_iUnion
    isOpen_univ univ_nonempty hE hEc
  refine ⟨i.1, U, Ioo (i.2.val.1 : ℝ) i.2.val.2, hU, hUne, isOpen_Ioo,
    nonempty_Ioo.mpr (by exact_mod_cast i.2.property), ?_⟩
  exact fun _ hz ↦ hUE hz.1 _ hz.2

/-- Euclidean-dense decreasing closed sets with empty intersection obstruct
countable metacompactness in a plane topology with continuous coordinate lines. -/
theorem not_countablyMetacompactSpace_of_plane_dense_closed_sets
    {X : Type*} [TopologicalSpace X] (e : ℝ × ℝ → X)
    (hh : ∀ b : ℝ, Continuous fun a : ℝ ↦ e (a, b))
    (hv : ∀ a : ℝ, Continuous fun b : ℝ ↦ e (a, b))
    (F : ℕ → Set X) (hFc : ∀ n, IsClosed (F n)) (hFm : Antitone F)
    (hF : ⋂ n, F n = ∅) (hd : ∀ n, Dense (e ⁻¹' F n)) :
    ¬ CountablyMetacompactSpace X := by
  intro h
  let := h
  obtain ⟨G, hGo, hFG, hG⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hF
  have hcov : ⋃ n, (G n)ᶜ = univ := by rw [← compl_iInter, hG, compl_empty]
  obtain ⟨n, U, V, hU, hUne, hV, hVne, hsub⟩ :=
    exists_rectangle_subset_closed_cover e hh hv (fun n ↦ (G n)ᶜ)
      (fun n ↦ (hGo n).isClosed_compl) hcov
  obtain ⟨z, hzUV, hzF⟩ := (hd n).inter_open_nonempty (U ×ˢ V)
    (hU.prod hV) (hUne.prod hVne)
  exact hsub hzUV (hFG n hzF)

end TopologyByExample

end
end _Consolidated_017

-- Source: TopologyByExample.Theorems.DenseGeneralPosition
section _Consolidated_018

/-!
# Dense subsets of the plane in general position

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set
namespace TopologyByExample

/-- The signed area determinant of three plane points. -/
def planeDet (a b c : ℝ × ℝ) : ℝ :=
  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

/-- A rectangle contains a point avoiding the first coordinates of a finite set
and every nonvertical line through two points of that set. -/
theorem exists_general_position_point (s : Set (ℝ × ℝ)) (hs : s.Finite)
    (a b c d : ℝ) (hab : a < b) (hcd : c < d) :
    ∃ p ∈ Ioo a b ×ˢ Ioo c d, p.1 ∉ Prod.fst '' s ∧
      ∀ q ∈ s, ∀ r ∈ s, q.1 ≠ r.1 → planeDet q r p ≠ 0 := by
  obtain ⟨x, hx, hxs⟩ := (Ioo_infinite hab).exists_notMem_finite (hs.image Prod.fst)
  let H : (ℝ × ℝ) × (ℝ × ℝ) → ℝ := fun qr ↦
    qr.1.2 + (x - qr.1.1) * (qr.2.2 - qr.1.2) / (qr.2.1 - qr.1.1)
  obtain ⟨y, hy, hys⟩ := (Ioo_infinite hcd).exists_notMem_finite ((hs.prod hs).image H)
  refine ⟨(x, y), ⟨hx, hy⟩, hxs, ?_⟩
  intro q hq r hr hqr heq
  apply hys
  refine ⟨(q, r), ⟨hq, hr⟩, ?_⟩
  dsimp [H]
  have hn : r.1 - q.1 ≠ 0 := sub_ne_zero.mpr (Ne.symm hqr)
  have he : (x - q.1) * (r.2 - q.2) / (r.1 - q.1) = y - q.2 := by
    apply (div_eq_iff hn).mpr
    dsimp [planeDet] at heq
    nlinarith
  rw [he]
  ring

/-- A prescribed sequence of rectangles can be met by a sequence whose first
coordinates are distinct and whose earlier pairs are noncollinear with each new point. -/
theorem exists_sequence_general_position
    (a b c d : ℕ → ℝ) (hab : ∀ n, a n < b n) (hcd : ∀ n, c n < d n) :
    ∃ u : ℕ → ℝ × ℝ, Function.Injective (fun n ↦ (u n).1) ∧
      (∀ n, u n ∈ Ioo (a n) (b n) ×ˢ Ioo (c n) (d n)) ∧
      ∀ k i j, i < k → j < k → i ≠ j → planeDet (u i) (u j) (u k) ≠ 0 := by
  classical
  obtain ⟨u, hu⟩ := Set.seq_of_forall_finite_exists
    (P := fun p s ↦ p ∈ Ioo (a s.ncard) (b s.ncard) ×ˢ
        Ioo (c s.ncard) (d s.ncard) ∧ p.1 ∉ Prod.fst '' s ∧
        ∀ q ∈ s, ∀ r ∈ s, q.1 ≠ r.1 → planeDet q r p ≠ 0)
    (fun s hs ↦ exists_general_position_point s hs _ _ _ _ (hab _) (hcd _))
  have hinj : Function.Injective (fun n ↦ (u n).1) := by
    intro i j hij
    rcases lt_trichotomy i j with h | h | h
    · exact False.elim ((hu j).2.1 ⟨u i, ⟨i, h, rfl⟩, hij⟩)
    · exact h
    · exact False.elim ((hu i).2.1 ⟨u j, ⟨j, h, rfl⟩, hij.symm⟩)
  have hui : Function.Injective u := fun i j h ↦ hinj (congrArg Prod.fst h)
  refine ⟨u, hinj, ?_, ?_⟩
  · intro n
    have hn : (u '' Iio n).ncard = n := by
      rw [ncard_image_of_injective _ hui]
      simp
    simpa only [hn] using (hu n).1
  · intro k i j hik hjk hij
    exact (hu k).2.2 (u i) ⟨i, hik, rfl⟩ (u j) ⟨j, hjk, rfl⟩
      (fun h ↦ hij (hinj h))

/-- There is a dense sequence of plane points with distinct first coordinates
and no three collinear. -/
theorem exists_dense_sequence_general_position :
    ∃ u : ℕ → ℝ × ℝ, Function.Injective (fun n ↦ (u n).1) ∧ Dense (range u) ∧
      ∀ i j k, i ≠ j → j ≠ k → k ≠ i → planeDet (u i) (u j) (u k) ≠ 0 := by
  classical
  let B := {q : (ℚ × ℚ) × (ℚ × ℚ) // q.1.1 < q.1.2 ∧ q.2.1 < q.2.2}
  have : Nonempty B := ⟨⟨((0, 1), (0, 1)), by norm_num⟩⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat B
  obtain ⟨u, hui, hu, hdet⟩ := exists_sequence_general_position
    (fun n ↦ ((b n).val.1.1 : ℝ)) (fun n ↦ ((b n).val.1.2 : ℝ))
    (fun n ↦ ((b n).val.2.1 : ℝ)) (fun n ↦ ((b n).val.2.2 : ℝ))
    (fun n ↦ by exact_mod_cast (b n).property.1)
    (fun n ↦ by exact_mod_cast (b n).property.2)
  refine ⟨u, hui, ?_, ?_⟩
  · apply dense_iff_inter_open.mpr
    rintro U hU ⟨⟨x, y⟩, hxy⟩
    obtain ⟨V, W, hV, hW, hx, hy, hVW⟩ := isOpen_prod_iff.mp hU x y hxy
    obtain ⟨a, c, hac, hVac⟩ := exists_rat_Ioo_subset hV ⟨x, hx⟩
    obtain ⟨d, f, hdf, hWdf⟩ := exists_rat_Ioo_subset hW ⟨y, hy⟩
    obtain ⟨n, hn⟩ := hb ⟨((a, c), (d, f)), hac, hdf⟩
    have hnU := hu n
    rw [hn] at hnU
    exact ⟨u n, hVW ⟨hVac hnU.1, hWdf hnU.2⟩, mem_range_self n⟩
  · intro i j k hij hjk hki
    have cyc (p q r : ℝ × ℝ) : planeDet p q r = planeDet q r p := by
      dsimp [planeDet]
      ring
    by_cases hik : i < k
    · by_cases hjk' : j < k
      · exact hdet k i j hik hjk' hij
      · rw [cyc, cyc]
        exact hdet j k i (lt_of_le_of_ne (le_of_not_gt hjk') (Ne.symm hjk))
          (hik.trans_le (le_of_not_gt hjk')) hki
    · rw [cyc]
      have hki' : k < i := lt_of_le_of_ne (le_of_not_gt hik) hki
      by_cases hji : j < i
      · exact hdet i j k hji hki' hjk
      · rw [cyc]
        exact hdet j k i (hki'.trans_le (le_of_not_gt hji))
          (lt_of_le_of_ne (le_of_not_gt hji) hij) hki

end TopologyByExample

end
end _Consolidated_018

-- Source: TopologyByExample.Theorems.RadialCountablyMetacompact
section _Consolidated_019

/-!
# Failure of countable metacompactness in the radial plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Function
namespace TopologyByExample.RadialPlane

/-- A sequence with no three collinear meets every line in finitely many points. -/
theorem finite_line_preimage_general_position (u : ℕ → ℝ × ℝ)
    (hu : ∀ i j k, i ≠ j → j ≠ k → k ≠ i → planeDet (u i) (u j) (u k) ≠ 0)
    (p v : ℝ × ℝ) (hv : v ≠ 0) :
    (line p v ⁻¹' (ofPlane '' range u)).Finite := by
  by_contra h
  let f := Set.Infinite.natEmbedding (line p v ⁻¹' (ofPlane '' range u)) h
  have hf (n : ℕ) : ∃ i, u i = p + (f n).val • v := by
    obtain ⟨q, ⟨i, rfl⟩, hq⟩ := (f n).property
    exact ⟨i, ofPlane_injective hq⟩
  choose idx hidx using hf
  have hi : Injective idx := by
    intro i j hij
    apply f.injective
    apply Subtype.ext
    apply smul_left_injective ℝ hv
    apply add_left_cancel (a := p)
    rw [← hidx i, ← hidx j, hij]
  have hz := hu (idx 0) (idx 1) (idx 2)
    (hi.ne (by decide)) (hi.ne (by decide)) (hi.ne (by decide))
  apply hz
  rw [hidx, hidx, hidx]
  simp only [planeDet, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul]
  ring

/-- The radial plane is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace RadialPlane := by
  obtain ⟨u, hui, hud, hu⟩ := exists_dense_sequence_general_position
  have hui' : Injective u := fun i j h ↦ hui (congrArg Prod.fst h)
  let F (n : ℕ) : Set RadialPlane := ofPlane '' (u '' Ici n)
  have hFc : ∀ n, IsClosed (F n) := by
    intro n
    apply isClosed_of_finite_line
    intro p v hv
    apply (finite_line_preimage_general_position u hu p v hv).subset
    exact preimage_mono (image_mono (image_subset_range _ _))
  have hFm : Antitone F := fun _ _ hij ↦ image_mono (image_mono (Ici_subset_Ici.mpr hij))
  have hF : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨q, ⟨i, _, rfl⟩, hqi⟩ := mem_iInter.mp hx 0
    obtain ⟨r, ⟨j, hj, rfl⟩, hqj⟩ := mem_iInter.mp hx (i + 1)
    have hij := hui' (ofPlane_injective (hqi.trans hqj.symm))
    change i + 1 ≤ j at hj
    omega
  have hd : ∀ n, Dense (ofPlane ⁻¹' F n) := by
    intro n
    apply (hud.sdiff_finite ((finite_lt_nat n).image u)).mono
    rintro q ⟨⟨i, rfl⟩, hi⟩
    refine ⟨u i, ⟨i, ?_, rfl⟩, rfl⟩
    change n ≤ i
    by_contra hin
    exact hi ⟨i, lt_of_not_ge hin, rfl⟩
  exact not_countablyMetacompactSpace_of_plane_dense_closed_sets ofPlane
    continuous_horizontal continuous_vertical F hFc hFm hF hd

end TopologyByExample.RadialPlane

end
end _Consolidated_019

-- Source: TopologyByExample.Theorems.OmegaSmallSelection
section _Consolidated_020

/-!
# Omega-cover selections below the dominating number

Finite subsets of a space smaller than the dominating number still form a
family of that size. Coding finite subsets rather than individual points gives
omega-cover selections. Increasing finite-union covers also prove the
finite-gamma-to-omega implication into finite-union open-to-omega selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Taking finite subsets preserves the bound by an uncountable cardinal. -/
theorem mk_finset_lt_of_aleph0_lt {κ : Cardinal} (hκ : ℵ₀ < κ) (hX : #X < κ) :
    #(Finset X) < κ := by
  classical
  have hle : #(Finset X) ≤ #(List X) := mk_le_of_surjective List.toFinset_surjective
  exact (hle.trans (mk_list_le_max X)).trans_lt (max_lt hκ hX)

omit [TopologicalSpace X] in
/-- Finite initial unions increase with the cutoff. -/
theorem sUnion_initialSelection_mono (U : ℕ → Set X) :
    Monotone (fun k ↦ ⋃₀ (↑(initialSelection U k) : Set (Set X))) := by
  classical
  intro a b hab x hx
  obtain ⟨V, hV, hxV⟩ := hx
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hV
  exact mem_sUnion_initialSelection ((Nat.le_of_lt_succ (Finset.mem_range.mp hj)).trans hab) hxV

/-- Finite gamma-to-omega selection yields finite-union open-to-omega selection. -/
theorem uFinite_open_omega_of_sFinite_gamma_omega [LindelofSpace X]
    (h : SFinite (gammaCovers X) (omegaCovers X)) :
    UFinite (openCovers X) (omegaCovers X) := by
  classical
  intro 𝒰 h𝒰 hn
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  let V (n k : ℕ) := ⋃₀ (↑(initialSelection (U n) k) : Set (Set X))
  have hV (n : ℕ) : range (V n) ∈ gammaCovers X :=
    gammaCovers_initial_unions (h𝒰 n) (hn n) (hU n) (hc n)
  obtain ⟨G, hG, hω⟩ := h (fun n ↦ range (V n)) hV
  choose k hk using fun n ↦
    exists_bound_finite_subfamily (sUnion_initialSelection_mono (U n)) (G n) (hG n)
  let F (n : ℕ) := initialSelection (U n) (k n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  have hfinite (A : Finset X) : ∃ n, (↑A : Set X) ⊆ V n (k n) := by
    obtain ⟨W, hW, hAW⟩ := hω.2.finite_subset A
    obtain ⟨n, hn⟩ := mem_iUnion.mp hW
    exact ⟨n, fun x hx ↦ hk n ⟨W, hn, hAW hx⟩⟩
  have hout : IsCover (range (fun n ↦ V n (k n))) := by
    refine ⟨range_nonempty _, ?_, ?_⟩
    · intro x
      obtain ⟨n, hx⟩ := hfinite {x}
      exact ⟨_, mem_range_self n, hx (Finset.mem_singleton_self x)⟩
    · rintro ⟨n, he⟩
      exact hn n (F n) (hF n) he
  refine ⟨F, hF, ⟨⟨hout, ?_⟩, ⟨hout, ?_⟩⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_sUnion_selection (h𝒰 n) (hF n)
  · intro A
    obtain ⟨n, hn⟩ := hfinite A
    exact ⟨_, mem_range_self n, hn⟩

/-- Finite-union open-to-omega selection implies Menger selection. -/
theorem menger_of_uFinite_open_omega
    (h : UFinite (openCovers X) (omegaCovers X)) : Menger X :=
  menger_of_uFinite_open_open (h.mono subset_rfl omegaCovers_subset_openCovers)

/-- On Lindelöf spaces, finite gamma-to-omega selection implies Menger selection. -/
theorem menger_of_sFinite_gamma_omega [LindelofSpace X]
    (h : SFinite (gammaCovers X) (omegaCovers X)) : Menger X :=
  menger_of_uFinite_open_omega (uFinite_open_omega_of_sFinite_gamma_omega h)

/-- On Lindelöf spaces, finite omega-to-omega selection implies Menger selection. -/
theorem menger_of_sFinite_omega_omega [LindelofSpace X]
    (h : SFinite (omegaCovers X) (omegaCovers X)) : Menger X :=
  menger_of_sFinite_gamma_omega (h.mono gammaCovers_subset_omegaCovers subset_rfl)

/-- Below d, single selections from gamma covers can form an omega cover. -/
theorem sOne_gamma_omega_of_cardinal_lt_dominatingNumber (hX : #X < dominatingNumber) :
    SOne (gammaCovers X) (omegaCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  have he (A : Finset X) (n : ℕ) : ∃ k, ∀ m ≥ k, (↑A : Set X) ⊆ U n m := by
    apply eventually_atTop.mp
    exact A.eventually_all.mpr fun x _ ↦
      (h𝒰 n).2.eventually_mem_of_injective (hU n) (hi n) x
  choose f hf using he
  have hcard : #(Finset X) < dominatingNumber := mk_finset_lt_of_aleph0_lt
    (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber) hX
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hcard :
    #(range f) < dominatingNumber)
  have hfinite (A : Finset X) : ∃ n, (↑A : Set X) ⊆ U n (g n) := by
    have hex : ∃ n, f A n ≤ g n := by
      by_contra! h
      exact hg (f A) (mem_range_self A) (Eventually.of_forall fun n ↦ (h n).le)
    obtain ⟨n, hn⟩ := hex
    exact ⟨n, hf A n (g n) hn⟩
  have hout : IsCover (range fun n ↦ U n (g n)) := by
    refine ⟨range_nonempty _, ?_, ?_⟩
    · intro x
      obtain ⟨n, hn⟩ := hfinite {x}
      exact ⟨_, mem_range_self n, hn (Finset.mem_singleton_self x)⟩
    · rintro ⟨n, hn⟩
      exact (h𝒰 n).1.not_univ (hn ▸ hU n (g n))
  refine ⟨fun n ↦ U n (g n), fun n ↦ hU n (g n), ⟨⟨hout, ?_⟩, ⟨hout, ?_⟩⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hU n (g n))
  · intro A
    obtain ⟨n, hn⟩ := hfinite A
    exact ⟨_, mem_range_self n, hn⟩

/-- Below d, second-countable spaces admit finite omega-to-omega selections. -/
theorem sFinite_omega_omega_of_cardinal_lt_dominatingNumber [SecondCountableTopology X]
    (hX : #X < dominatingNumber) : SFinite (omegaCovers X) (omegaCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hc using fun n ↦ exists_omegaCover_enumeration (h𝒰 n).1 (h𝒰 n).2
  choose f hf using fun (A : Finset X) n ↦ hc n A
  have hcard : #(Finset X) < dominatingNumber := mk_finset_lt_of_aleph0_lt
    (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber) hX
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hcard :
    #(range f) < dominatingNumber)
  let F (n : ℕ) := initialSelection (U n) (g n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  have hfinite (A : Finset X) : ∃ n, ∃ W ∈ F n, (↑A : Set X) ⊆ W := by
    have hex : ∃ n, f A n ≤ g n := by
      by_contra! h
      exact hg (f A) (mem_range_self A) (Eventually.of_forall fun n ↦ (h n).le)
    obtain ⟨n, hn⟩ := hex
    refine ⟨n, U n (f A n), ?_, hf A n⟩
    exact Finset.mem_image.mpr ⟨f A n,
      Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩
  let : Nonempty X := (h𝒰 0).1.toIsCover.nonempty_type
  have hout := isOpenCover_iUnion_selections (fun n ↦ (h𝒰 n).1) F hF (fun x ↦ by
    obtain ⟨n, W, hW, hx⟩ := hfinite {x}
    exact ⟨n, W, hW, hx (Finset.mem_singleton_self x)⟩)
  refine ⟨F, hF, hout, hout.toIsCover, ?_⟩
  intro A
  obtain ⟨n, W, hW, hAW⟩ := hfinite A
  exact ⟨W, mem_iUnion.mpr ⟨n, hW⟩, hAW⟩

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_020

-- Source: TopologyByExample.Theorems.CriticalSelection
section _Consolidated_021

/-!
# The critical real cardinalities for Menger and Hurewicz selection

The least size of a real subspace which is not Hurewicz is the bounding number;
the least size of one which is not Menger is the dominating number. The lower
bounds use countable open subcovers. For the upper bounds, actual extremal
Baire-space families are embedded into the real Cantor set, and their inverse
coordinate maps contradict the continuous-image selection bounds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- A real copy of an unbounded Baire family is not Hurewicz. -/
theorem not_hurewicz_baireReal_image {F : Set (ℕ → ℕ)} (hF : IsUnbounded F) :
    ¬Hurewicz (baireReal '' F) := by
  intro h
  let e := isEmbedding_baireReal.homeomorphImage F
  have hc : Continuous (fun x : baireReal '' F ↦ (e.symm x).val) :=
    continuous_subtypeVal.comp e.symm.continuous
  have hr : range (fun x : baireReal '' F ↦ (e.symm x).val) = F := by
    change range (Subtype.val ∘ e.symm) = F
    rw [range_comp, e.symm.surjective.range_eq, image_univ, Subtype.range_coe_subtype,
      ofPred_mem_eq]
  have hb := h.isEventuallyBounded_range hc
  rw [hr] at hb
  exact hF hb

/-- A real copy of a dominating Baire family is not Menger. -/
theorem not_menger_baireReal_image {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    ¬Menger (baireReal '' F) := by
  intro h
  let e := isEmbedding_baireReal.homeomorphImage F
  have hc : Continuous (fun x : baireReal '' F ↦ (e.symm x).val) :=
    continuous_subtypeVal.comp e.symm.continuous
  have hr : range (fun x : baireReal '' F ↦ (e.symm x).val) = F := by
    change range (Subtype.val ∘ e.symm) = F
    rw [range_comp, e.symm.surjective.range_eq, image_univ, Subtype.range_coe_subtype,
      ofPred_mem_eq]
  apply h.not_isDominating_range hc
  rwa [hr]

/-- There is a real subspace of size b which is not Hurewicz. -/
theorem exists_real_not_hurewicz_cardinal_eq :
    ∃ S : Set ℝ, #S = boundingNumber ∧ ¬Hurewicz S := by
  obtain ⟨F, hF, hcard⟩ := exists_unbounded_cardinal_eq
  refine ⟨baireReal '' F, ?_, not_hurewicz_baireReal_image hF⟩
  exact (Cardinal.mk_congr (isEmbedding_baireReal.homeomorphImage F).toEquiv.symm).trans hcard

/-- There is a real subspace of size d which is not Menger. -/
theorem exists_real_not_menger_cardinal_eq :
    ∃ S : Set ℝ, #S = dominatingNumber ∧ ¬Menger S := by
  obtain ⟨F, hF, hcard⟩ := exists_dominating_cardinal_eq
  refine ⟨baireReal '' F, ?_, not_menger_baireReal_image hF⟩
  exact (Cardinal.mk_congr (isEmbedding_baireReal.homeomorphImage F).toEquiv.symm).trans hcard

/-- The critical cardinality of Hurewicz selection for real subspaces. -/
def nonHurewiczReal : Cardinal := sInf {κ | ∃ S : Set ℝ, ¬Hurewicz S ∧ #S = κ}

/-- The critical cardinality of Menger selection for real subspaces. -/
def nonMengerReal : Cardinal := sInf {κ | ∃ S : Set ℝ, ¬Menger S ∧ #S = κ}

/-- The least cardinality of a non-Hurewicz real subspace is b. -/
theorem nonHurewiczReal_eq_boundingNumber : nonHurewiczReal = boundingNumber := by
  unfold nonHurewiczReal
  obtain ⟨S, hcard, hS⟩ := exists_real_not_hurewicz_cardinal_eq
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hcard⟩
  · apply (le_csInf_iff_of_wellFoundedLT
      (s := {κ | ∃ T : Set ℝ, ¬Hurewicz T ∧ #T = κ}) ⟨_, S, hS, hcard⟩).mpr
    rintro κ ⟨T, hT, rfl⟩
    exact le_of_not_gt fun hlt ↦ hT (hurewicz_of_cardinal_lt_boundingNumber hlt)

/-- The least cardinality of a non-Menger real subspace is d. -/
theorem nonMengerReal_eq_dominatingNumber : nonMengerReal = dominatingNumber := by
  unfold nonMengerReal
  obtain ⟨S, hcard, hS⟩ := exists_real_not_menger_cardinal_eq
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hcard⟩
  · apply (le_csInf_iff_of_wellFoundedLT
      (s := {κ | ∃ T : Set ℝ, ¬Menger T ∧ #T = κ}) ⟨_, S, hS, hcard⟩).mpr
    rintro κ ⟨T, hT, rfl⟩
    exact le_of_not_gt fun hlt ↦ hT (menger_of_cardinal_lt_dominatingNumber hlt)

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_021

-- Source: TopologyByExample.Theorems.SelectionDiagram
section _Consolidated_022

/-!
# The bounding and dominating nodes of the selection diagram

The gamma and finite-selection implications identify every bounding-number
and dominating-number critical cardinal in the open-cover diagram. The
minimum is taken over actual subsets of the reals, and its upper witnesses
come from the constructed real copies of extremal Baire-space families.
The pseudointersection and meagre-covering nodes are separate results.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- The least size of a real subset failing a specified property. -/
def criticalRealCardinal (P : Set ℝ → Prop) : Cardinal :=
  sInf {κ | ∃ S : Set ℝ, ¬P S ∧ #S = κ}

/-- A lower bound and an actual extremal real witness identify the critical cardinal. -/
theorem criticalRealCardinal_eq {P : Set ℝ → Prop} {κ : Cardinal}
    (hlower : ∀ S : Set ℝ, #S < κ → P S) (hupper : ∃ S : Set ℝ, #S = κ ∧ ¬P S) :
    criticalRealCardinal P = κ := by
  unfold criticalRealCardinal
  obtain ⟨S, hcard, hS⟩ := hupper
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hcard⟩
  · apply (le_csInf_iff_of_wellFoundedLT
      (s := {μ | ∃ T : Set ℝ, ¬P T ∧ #T = μ}) ⟨_, S, hS, hcard⟩).mpr
    rintro μ ⟨T, hT, rfl⟩
    exact le_of_not_gt fun hlt ↦ hT (hlower T hlt)

/-- Properties containing all small real sets and implying Menger have critical cardinal d. -/
theorem criticalRealCardinal_eq_dominatingNumber {P : Set ℝ → Prop}
    (hlower : ∀ S : Set ℝ, #S < dominatingNumber → P S) (hupper : ∀ S, P S → Menger S) :
    criticalRealCardinal P = dominatingNumber := by
  apply criticalRealCardinal_eq hlower
  obtain ⟨S, hc, hS⟩ := exists_real_not_menger_cardinal_eq
  exact ⟨S, hc, fun h ↦ hS (hupper S h)⟩

/-- Properties containing all small real sets and implying Hurewicz have critical cardinal b. -/
theorem criticalRealCardinal_eq_boundingNumber {P : Set ℝ → Prop}
    (hlower : ∀ S : Set ℝ, #S < boundingNumber → P S) (hupper : ∀ S, P S → Hurewicz S) :
    criticalRealCardinal P = boundingNumber := by
  apply criticalRealCardinal_eq hlower
  obtain ⟨S, hc, hS⟩ := exists_real_not_hurewicz_cardinal_eq
  exact ⟨S, hc, fun h ↦ hS (hupper S h)⟩

/-- The critical cardinal for single gamma-to-gamma selection is b. -/
theorem critical_sOne_gamma_gamma :
    criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (gammaCovers S)) = boundingNumber :=
  criticalRealCardinal_eq_boundingNumber
    (fun _ h ↦ sOne_gamma_gamma_of_cardinal_lt_boundingNumber h)
    (fun _ h ↦ hurewicz_of_sOne_gamma_gamma h)

/-- The critical cardinal for single gamma-to-open selection is d. -/
theorem critical_sOne_gamma_open :
    criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (openCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sOne_gamma_open_of_cardinal_lt_dominatingNumber h)
    (fun _ h ↦ menger_of_sOne_gamma_open h)

/-- The critical cardinal for single gamma-to-omega selection is d. -/
theorem critical_sOne_gamma_omega :
    criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sOne_gamma_omega_of_cardinal_lt_dominatingNumber h)
    (fun _ h ↦ menger_of_sOne_gamma_open (h.mono subset_rfl omegaCovers_subset_openCovers))

/-- The critical cardinal for finite gamma-to-omega selection is d. -/
theorem critical_sFinite_gamma_omega :
    criticalRealCardinal (fun S ↦ SFinite (gammaCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ (sOne_gamma_omega_of_cardinal_lt_dominatingNumber h).sFinite)
    (fun _ h ↦ menger_of_sFinite_gamma_omega h)

/-- The critical cardinal for finite omega-to-omega selection is d. -/
theorem critical_sFinite_omega_omega :
    criticalRealCardinal (fun S ↦ SFinite (omegaCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sFinite_omega_omega_of_cardinal_lt_dominatingNumber h)
    (fun _ h ↦ menger_of_sFinite_omega_omega h)

/-- The critical cardinal for finite-union open-to-omega selection is d. -/
theorem critical_uFinite_open_omega :
    criticalRealCardinal (fun S ↦ UFinite (openCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ uFinite_open_of_sOne_gamma (sOne_gamma_omega_of_cardinal_lt_dominatingNumber h))
    (fun _ h ↦ menger_of_uFinite_open_omega h)

/-- On Lindelöf spaces, the Gerlits–Nagy property implies Hurewicz selection. -/
theorem GerlitsNagy.hurewicz {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (h : GerlitsNagy X) : Hurewicz X := hurewicz_of_sOne_gamma_gamma h.sOne_gamma_gamma

/-- Hurewicz selection also gives finite-union open-to-omega selection. -/
theorem Hurewicz.uFinite_open_omega {X : Type*} [TopologicalSpace X] (h : Hurewicz X) :
    UFinite (openCovers X) (omegaCovers X) :=
  h.mono subset_rfl gammaCovers_subset_omegaCovers

/-- Rothberger selection restricts to single gamma-to-open selection. -/
theorem Rothberger.sOne_gamma_open {X : Type*} [TopologicalSpace X] (h : Rothberger X) :
    SOne (gammaCovers X) (openCovers X) :=
  h.mono (fun _ h ↦ h.1) subset_rfl

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_022

-- Source: TopologyByExample.Theorems.SelectionCardinalResults
section _Consolidated_023

/-!
# Cardinal and selection theorem statements

These conjunctions collect the established cardinal bounds, covering
implications, image characterisations and critical cardinals in the form
used by their mathematical exposition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.CardinalCharacteristics

/-- The elementary bounds for the three cardinal characteristics. -/
theorem bounding_dominating_splitting_bounds :
    aleph 1 ≤ boundingNumber ∧ boundingNumber ≤ dominatingNumber ∧
      dominatingNumber ≤ continuum ∧ aleph 1 ≤ splittingNumber ∧
      splittingNumber ≤ continuum :=
  ⟨aleph_one_le_boundingNumber, boundingNumber_le_dominatingNumber,
    dominatingNumber_le_continuum, aleph_one_le_splittingNumber,
    splittingNumber_le_continuum⟩

end TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- Basic implications of the open-cover selection principles on Lindelöf spaces. -/
theorem basic_selection_implications {X : Type} [TopologicalSpace X] [LindelofSpace X] :
    (Rothberger X → Menger X) ∧ (Hurewicz X → Menger X) ∧
      (GerlitsNagy X → Rothberger X ∧ Hurewicz X) ∧
      (SOne (gammaCovers X) (gammaCovers X) → Hurewicz X) ∧
      (SOne (gammaCovers X) (openCovers X) → Menger X) :=
  ⟨Rothberger.menger, Hurewicz.menger, fun h ↦ ⟨h.rothberger, h.hurewicz⟩,
    hurewicz_of_sOne_gamma_gamma, menger_of_sOne_gamma_open⟩

/-- The two continuous-image characterisations on zero-dimensional Lindelöf spaces. -/
theorem continuous_image_characterisations {X : Type} [TopologicalSpace X]
    [ZeroDimensionalSpace X] [LindelofSpace X] :
    (Hurewicz X ↔ ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f)) ∧
      (Menger X ↔ ∀ f : X → ℕ → ℕ, Continuous f → ¬IsDominating (range f)) :=
  ⟨hurewicz_iff_continuous_images_bounded, menger_iff_continuous_images_not_dominating⟩

/-- The eight open-cover critical cardinals determined by b and d. -/
theorem bounding_dominating_critical_cardinals :
    criticalRealCardinal (fun S ↦ Hurewicz S) = boundingNumber ∧
      criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (gammaCovers S)) = boundingNumber ∧
      criticalRealCardinal (fun S ↦ Menger S) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (openCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (omegaCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SFinite (gammaCovers S) (omegaCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SFinite (omegaCovers S) (omegaCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ UFinite (openCovers S) (omegaCovers S)) = dominatingNumber :=
  ⟨nonHurewiczReal_eq_boundingNumber, critical_sOne_gamma_gamma,
    nonMengerReal_eq_dominatingNumber, critical_sOne_gamma_open,
    critical_sOne_gamma_omega, critical_sFinite_gamma_omega,
    critical_sFinite_omega_omega, critical_uFinite_open_omega⟩

/-- Small second-countable spaces satisfy the selection principles below their critical sizes. -/
theorem small_selection_bounds {X : Type} [TopologicalSpace X] [SecondCountableTopology X] :
    (#X < boundingNumber → Hurewicz X ∧ SOne (gammaCovers X) (gammaCovers X)) ∧
      (#X < dominatingNumber → Menger X ∧
        SOne (gammaCovers X) (omegaCovers X) ∧ SFinite (omegaCovers X) (omegaCovers X)) :=
  ⟨fun h ↦ ⟨hurewicz_of_cardinal_lt_boundingNumber h,
      sOne_gamma_gamma_of_cardinal_lt_boundingNumber h⟩,
    fun h ↦ ⟨menger_of_cardinal_lt_dominatingNumber h,
      sOne_gamma_omega_of_cardinal_lt_dominatingNumber h,
      sFinite_omega_omega_of_cardinal_lt_dominatingNumber h⟩⟩

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_023

-- Source: TopologyByExample.Theorems.DeletedAlmostDiscreteMetacompact
section _Consolidated_024

/-!
# Metacompactness of deleted products with isolated coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- Deleting the corner from the product of two spaces whose other points are
isolated yields a metacompact space. -/
theorem metacompactSpace_deleted_prod_of_isolated
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (p : X) (q : Y)
    (hp : ∀ x ≠ p, IsOpen ({x} : Set X)) (hq : ∀ y ≠ q, IsOpen ({y} : Set Y)) :
    MetacompactSpace ({(p, q)}ᶜ : Set (X × Y)) := by
  classical
  let Z := ({(p, q)}ᶜ : Set (X × Y))
  let K (z : Z) : Set Z := if z.val.1 = p then {w | w.val.2 = z.val.2}
    else if z.val.2 = q then {w | w.val.1 = z.val.1} else {z}
  have hK (z : Z) : IsOpen (K z) ∧ z ∈ K z := by
    by_cases hzp : z.val.1 = p
    · have hzq : z.val.2 ≠ q := by
        intro h
        exact z.property (Prod.ext hzp h)
      simp only [K, hzp, ite_true]
      exact ⟨(hq _ hzq).preimage (continuous_snd.comp continuous_subtypeVal), rfl⟩
    · by_cases hzq : z.val.2 = q
      · simp only [K, hzp, ite_false, hzq, ite_true]
        exact ⟨(hp _ hzp).preimage (continuous_fst.comp continuous_subtypeVal), rfl⟩
      · simp only [K, hzp, ite_false, hzq]
        have he : ({z} : Set Z) = Subtype.val ⁻¹' ({z.val.1} ×ˢ {z.val.2}) := by
          ext w; simp [Subtype.ext_iff, Prod.ext_iff]
        exact ⟨he ▸ ((hp _ hzp).prod (hq _ hzq)).preimage continuous_subtypeVal, rfl⟩
  have hindex (x : Z) : {z : Z | x ∈ K z}.Finite := by
    apply ((Set.toFinite ({(p, x.val.2), (x.val.1, q), x.val} : Set (X × Y))).preimage
      Subtype.val_injective.injOn).subset
    intro z hz
    change x ∈ K z at hz
    change z.val ∈ ({(p, x.val.2), (x.val.1, q), x.val} : Set (X × Y))
    by_cases hzp : z.val.1 = p
    · have hz2 : x.val.2 = z.val.2 := by simpa only [K, hzp, ite_true, mem_ofPred_eq] using hz
      exact mem_insert_iff.mpr (Or.inl (Prod.ext hzp hz2.symm))
    · by_cases hzq : z.val.2 = q
      · have hz1 : x.val.1 = z.val.1 := by
          simpa only [K, hzp, ite_false, hzq, ite_true, mem_ofPred_eq] using hz
        simp only [mem_insert_iff, mem_singleton_iff]
        exact Or.inr (Or.inl (Prod.ext hz1.symm hzq))
      · have hxz : x = z := by simpa only [K, hzp, ite_false, hzq, mem_singleton_iff] using hz
        simp [← hxz]
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hex (z : Z) : ∃ u ∈ U, z ∈ u := mem_sUnion.mp (hU ▸ mem_univ z)
  choose u hu hzu using hex
  let v (z : Z) := u z ∩ K z
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact (hUo _ (hu z)).inter (hK z).1
  · apply eq_univ_of_forall
    intro z
    exact mem_sUnion.mpr ⟨v z, mem_range_self z, hzu z, (hK z).2⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hindex x).image v).subset
    rintro _ ⟨⟨_, z, rfl⟩, hx, rfl⟩
    exact ⟨z, hx.2, rfl⟩
  · rintro _ ⟨z, rfl⟩
    exact ⟨u z, hu z, inter_subset_left⟩

/-- The deleted Dieudonné plank is metacompact. -/
theorem DeletedDieudonnePlank.metacompactSpace : MetacompactSpace DeletedDieudonnePlank := by
  apply metacompactSpace_deleted_prod_of_isolated
  · intro x hx
    cases x with
    | point => exact (hx rfl).elim
    | coe x => exact Fortissimo.isOpen_singleton_some x
  · intro y hy
    cases y with
    | infty => exact (hy rfl).elim
    | coe n => exact FortSpaces.isOpen_singleton_coe n

end TopologyByExample

end
end _Consolidated_024

-- Source: TopologyByExample.Theorems.ThomasMetacompact
section _Consolidated_025

/-!
# Metacompactness of the Thomas plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.ThomasPlank

/-- The Thomas plank is metacompact by the deleted-product criterion. -/
theorem metacompactSpace : MetacompactSpace ThomasPlank := by
  apply metacompactSpace_deleted_prod_of_isolated
  · intro x hx
    cases x with
    | infty => exact (hx rfl).elim
    | coe x => exact FortSpaces.isOpen_singleton_coe x
  · intro y hy
    cases y with
    | infty => exact (hy rfl).elim
    | coe n => exact FortSpaces.isOpen_singleton_coe n

end TopologyByExample.ThomasPlank

end
end _Consolidated_025
