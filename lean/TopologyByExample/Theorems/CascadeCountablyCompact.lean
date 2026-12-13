/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.List.OfFn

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
