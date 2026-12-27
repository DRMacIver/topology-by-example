/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.CountableTightness.Zones
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Conditions on the single spaces which make a family tame

A family of spaces is tame if its members satisfy the following conditions, and if the closed
subsets of the finite products have countable local pi-bases. The spaces are regular and
hereditarily separable, and the sequences of closed sets are continuous at limit ordinals. The
spaces are sequentially compact, except those with indices in a set `I`; in these spaces sequences
converge along a common filter. For countable sets `D (k, j)` which decrease in `j` there is a
function `r` such that each basic open set which contains `D (k, j)` for some `j` contains
`D (k, r k)`, for almost all `k`.

We show that finite products have cluster points of all sequences, that the products of the closed
sets have countable pi-bases, and that smaller numbers can be chosen uniformly for a sequence of
limit numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {I N b i o s t v x z β γ ζ : ZFSet.{u}}

/-- In the space with index `i` the values of `s` on `N` converge to `x`. -/
def ConvAt (V : Set ZFSet.{u}) [TransitiveModel V] (U i N s x : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph1In V, At U i γ x → ∃ n ∈ ZFSet.omega, ∀ k ∈ N, n ∈ k → At U i γ (apply s k)

/-- The spaces with indices outside `I` are sequentially compact. In the spaces with indices in `I`
all sequences on an infinite set `N` converge along a common filter of infinite sets. -/
structure Converge (V : Set ZFSet.{u}) [TransitiveModel V] (X U I : ZFSet.{u}) : Prop where
  subseq : ∀ i ∈ X, i ∉ I → ∀ N ∈ V, IsInfiniteSubOmega N → ∀ s ∈ V, ZFSet.IsFunc N (aleph1In V) s →
    ∃ N' ∈ V, N' ⊆ N ∧ IsInfiniteSubOmega N' ∧ ∃ x ∈ aleph1In V, ConvAt V U i N' s x
  filter : ∀ N ∈ V, IsInfiniteSubOmega N → ∃ F : Set ZFSet.{u},
    (∀ a ∈ F, a ⊆ N ∧ ∃ k, k ∈ a) ∧ (∀ a ∈ F, ∀ b ∈ F, a ∩ b ∈ F) ∧
      (∀ n ∈ ZFSet.omega, ZFSet.sep (fun k ↦ n ∈ k) N ∈ F) ∧
      ∀ i ∈ X, i ∈ I → ∀ s ∈ V, ZFSet.IsFunc N (aleph1In V) s → ∃ x ∈ aleph1In V,
        ∀ γ ∈ aleph1In V, At U i γ x → ZFSet.sep (fun k ↦ At U i γ (apply s k)) N ∈ F

/-- The conditions on the single spaces, and countable local pi-bases for the closed subsets of
finite products. -/
structure Relevant (V : Set ZFSet.{u}) [TransitiveModel V] (X U A I : ZFSet.{u}) : Prop
    extends Spaces V X U A, Converge V X U I where
  /-- The closed set with number `0` is the whole space. -/
  zero : ∀ i ∈ X, ∀ x ∈ aleph1In V, At A i ∅ x
  /-- Different indices belong to different spaces or closed sets. -/
  ext : ∀ i ∈ X, ∀ j ∈ X, (∀ γ ∈ aleph1In V, ∀ x ∈ aleph1In V,
    (At U i γ x ↔ At U j γ x) ∧ (At A i γ x ↔ At A j γ x)) → i = j
  /-- The spaces are regular. -/
  regular : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∀ γ ∈ aleph1In V, At U i γ x →
    ∃ β ∈ aleph1In V, At U i β x ∧ InsideAt V U A i β ∅ γ
  /-- The sequences of closed sets are continuous at limit ordinals. -/
  continuous : ∀ i ∈ X, ∀ z ∈ aleph1In V, Lim z → ∀ x ∈ aleph1In V,
    (∀ y ∈ z, At A i y x) → At A i z x
  /-- The spaces are hereditarily separable. -/
  separable : ∀ i ∈ X, ∀ L ∈ V, L ⊆ aleph1In V → ∃ D ∈ ctbl V (aleph1In V), D ⊆ L ∧
    ∀ x ∈ L, ∀ γ ∈ aleph1In V, At U i γ x → ∃ y ∈ D, At U i γ y
  /-- A single function serves for all basic open sets. -/
  bounded : ∀ i ∈ X, ∀ D ∈ V, D ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (aleph1In V)) →
    IsCountableIn V D → (∀ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ j ∈ m, ∀ x ∈ aleph1In V,
      ZFSet.pair k (ZFSet.pair m x) ∈ D → ZFSet.pair k (ZFSet.pair j x) ∈ D) →
    ∃ r ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega r ∧ ∀ γ ∈ aleph1In V, ∃ n ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, n ∈ k → (∃ j ∈ ZFSet.omega, ∀ x ∈ aleph1In V,
        ZFSet.pair k (ZFSet.pair j x) ∈ D → At U i γ x) →
          ∀ x ∈ aleph1In V, ZFSet.pair k (ZFSet.pair (apply r k) x) ∈ D → At U i γ x
  /-- Closed subsets of finite products have countable local pi-bases. -/
  local_pibase : ∀ v ∈ finSubsetsIn V X, ∀ L ∈ V, L ⊆ tuples V X v →
    (∀ t ∈ tuples V X v, t ∉ L → ∃ o ∈ tuples V X v, Within V X U t ∅ o ∧
      ∀ s ∈ L, ¬ Within V X U s ∅ o) →
    ∀ t ∈ L, ∃ P ∈ V, P ⊆ tuples V X v ∧ IsCountableIn V P ∧
      (∀ p ∈ P, ∃ s ∈ L, Within V X U s ∅ p) ∧
      ∀ o ∈ tuples V X v, Within V X U t ∅ o → ∃ p ∈ P, ∀ s ∈ L, Within V X U s ∅ p →
        Within V X U s ∅ o
  /-- Late points belong to uncountably many boxes of each promise. -/
  safe : Safe V X U A

/-- The values of a sequence of tuples at one index. -/
theorem exists_coord (hX : X ∈ V) (hv : v ∈ finSubsetsIn V X) (hN : N ∈ V) (hs : s ∈ V)
    (hsf : ZFSet.IsFunc N (tuples V X v) s) (hi : i ∈ v) : ∃ c ∈ V,
      ZFSet.IsFunc N (aleph1In V) c ∧ ∀ k ∈ N, apply c k = apply (apply s k) i := by
  have h1 := aleph1In_mem (M := V)
  have h2 := tuples_mem hX (mem_of_mem_finSubsetsIn hX hv)
  have hiV := trans (mem_of_mem_finSubsetsIn hX hv) hi
  obtain ⟨c, hc, hcf, hcP⟩ := exists_selector_of_definable hN h1 (P := fun k x ↦
    ∀ t ∈ tuples V X v, ZFSet.pair k t ∈ s → ZFSet.pair i x ∈ t) (by zfdef) fun k hk ↦ by
      have ht := apply_mem_codomain hsf hk
      refine ⟨_, tuple_apply_mem ht hi, fun t _ hkt ↦ ?_⟩
      rw [((pair_mem_func hsf).mp hkt).2]
      exact (pair_mem_tuple ht).mpr ⟨hi, rfl⟩
  refine ⟨c, hc, hcf, fun k hk ↦ ?_⟩
  have ht := apply_mem_codomain hsf hk
  exact ((pair_mem_tuple ht).mp (hcP k hk _ ht (pair_apply_mem_of_isFunc hsf hk))).2

/-- Convergence is inherited by subsequences. -/
theorem ConvAt.mono {N' : ZFSet.{u}} (h : ConvAt V U i N s x) (hN : N' ⊆ N) :
    ConvAt V U i N' s x := fun γ hγ hx ↦
  let ⟨n, hn, h⟩ := h γ hγ hx
  ⟨n, hn, fun k hk ↦ h k (hN hk)⟩

namespace Converge

variable (C : Converge V X U I)

include C

/-- Each sequence has a cluster point. -/
theorem cluster_at (hi : i ∈ X) (hN : N ∈ V) (hNi : IsInfiniteSubOmega N) (hs : s ∈ V)
    (hsf : ZFSet.IsFunc N (aleph1In V) s) : ∃ x ∈ aleph1In V, ∀ γ ∈ aleph1In V, At U i γ x →
      ∀ n ∈ ZFSet.omega, ∃ k ∈ N, n ∈ k ∧ At U i γ (apply s k) := by
  by_cases hiI : i ∈ I
  · obtain ⟨F, h1, h2, h3, h4⟩ := C.filter N hN hNi
    obtain ⟨x, hx, h5⟩ := h4 i hi hiI s hs hsf
    refine ⟨x, hx, fun γ hγ h n hn ↦ ?_⟩
    obtain ⟨-, k, hk⟩ := h1 _ (h2 _ (h5 γ hγ h) _ (h3 n hn))
    obtain ⟨hk, hk'⟩ := ZFSet.mem_inter.mp hk
    exact ⟨k, (ZFSet.mem_sep.mp hk).1, (ZFSet.mem_sep.mp hk').2, (ZFSet.mem_sep.mp hk).2⟩
  · obtain ⟨N', -, hN'N, hN'i, x, hx, h1⟩ := C.subseq i hi hiI N hN hNi s hs hsf
    refine ⟨x, hx, fun γ hγ h n hn ↦ ?_⟩
    obtain ⟨m, hm, h2⟩ := h1 γ hγ h
    obtain ⟨j, hj, h3⟩ := omega_max hm hn
    obtain ⟨k, hk, hjk⟩ := hN'i.2 j hj
    obtain ⟨h4, h5⟩ := h3 k (hN'i.1 hk) hjk
    exact ⟨k, hN'N hk, h5, h2 k hk h4⟩

/-- **Cluster points in finite products.** We first take a subsequence which converges at the
indices outside `I`, and then the limit along the filter for this subsequence. -/
theorem cluster (hX : X ∈ V) (hv : v ∈ finSubsetsIn V X) (hN : N ∈ V)
    (hNi : IsInfiniteSubOmega N) (hs : s ∈ V) (hsf : ZFSet.IsFunc N (tuples V X v) s) :
    ∃ t ∈ tuples V X v, ∀ o ∈ tuples V X v, Within V X U t ∅ o → ∀ n ∈ ZFSet.omega,
      ∃ k ∈ N, n ∈ k ∧ Within V X U (apply s k) ∅ o := by
  have hvf := ((mem_finSubsetsIn_iff hX).mp hv).2
  have key : ∃ N' ∈ V, N' ⊆ N ∧ IsInfiniteSubOmega N' ∧ ∀ i ∈ {i | i ∈ v ∧ i ∉ I},
      ∃ x ∈ aleph1In V, ∀ γ ∈ aleph1In V, At U i γ x → ∃ n ∈ ZFSet.omega, ∀ k ∈ N', n ∈ k →
        At U i γ (apply (apply s k) i) := by
    refine (hvf.subset fun i hi ↦ hi.1 : {i | i ∈ v ∧ i ∉ I}.Finite).induction_on_subset _
      ⟨N, hN, fun _ h ↦ h, hNi, fun _ h ↦ h.elim⟩ ?_
    rintro i u ⟨hi, hiI⟩ hu - ⟨N', hN', hN'N, hN'i, h⟩
    obtain ⟨s', hs', hsf', hss⟩ := exists_selector_of_definable hN'
      (tuples_mem hX (mem_of_mem_finSubsetsIn hX hv)) (P :=
      fun k t ↦ ZFSet.pair k t ∈ s) (by zfdef) fun k hk ↦
        ⟨_, apply_mem_codomain hsf (hN'N hk), pair_apply_mem_of_isFunc hsf (hN'N hk)⟩
    obtain ⟨c, hc, hcf, hcs⟩ := exists_coord hX hv hN' hs' hsf' hi
    have hcs' {k} (hk : k ∈ N') : apply c k = apply (apply s k) i := by
      rw [hcs k hk, ((pair_mem_func hsf).mp (hss k hk)).2]
    obtain ⟨N'', hN'', h1, h2, x, hx, h3⟩ :=
      C.subseq i (subset_of_mem_finSubsetsIn hX hv hi) hiI N' hN' hN'i c hc hcf
    refine ⟨N'', hN'', fun _ h ↦ hN'N (h1 h), h2, fun j hj ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hj with rfl | hj
    · refine ⟨x, hx, fun γ hγ hxγ ↦ ?_⟩
      obtain ⟨n, hn, h4⟩ := h3 γ hγ hxγ
      exact ⟨n, hn, fun k hk hnk ↦ hcs' (h1 hk) ▸ h4 k hk hnk⟩
    · obtain ⟨y, hy, h4⟩ := h j hj
      refine ⟨y, hy, fun γ hγ hyγ ↦ ?_⟩
      obtain ⟨n, hn, h5⟩ := h4 γ hγ hyγ
      exact ⟨n, hn, fun k hk ↦ h5 k (h1 hk)⟩
  obtain ⟨N', hN', hN'N, hN'i, h⟩ := key
  obtain ⟨F, hF, hFi, hFt, hFl⟩ := C.filter N' hN' hN'i
  obtain ⟨t, ht, htP⟩ := exists_tuple hX hv (P := fun i x ↦ ∀ γ ∈ aleph1In V, At U i γ x →
    ∃ a ∈ F, ∀ k ∈ a, At U i γ (apply (apply s k) i)) fun i hi ↦ by
      by_cases hiI : i ∈ I
      · obtain ⟨c, hc, hcf, hcs⟩ := exists_coord hX hv hN hs hsf hi
        obtain ⟨c', hc', hcf', hcs'⟩ := exists_selector_of_definable hN' (aleph1In_mem (M := V))
          (P := fun k x ↦ ZFSet.pair k x ∈ c) (by zfdef) fun k hk ↦
            ⟨_, apply_mem_codomain hcf (hN'N hk), pair_apply_mem_of_isFunc hcf (hN'N hk)⟩
        obtain ⟨x, hx, h1⟩ := hFl i (subset_of_mem_finSubsetsIn hX hv hi) hiI c' hc' hcf'
        refine ⟨x, hx, fun γ hγ hxγ ↦ ⟨_, h1 γ hγ hxγ, fun k hk ↦ ?_⟩⟩
        obtain ⟨hk, h2⟩ := ZFSet.mem_sep.mp hk
        rwa [((pair_mem_func hcf).mp (hcs' k hk)).2, hcs k (hN'N hk)] at h2
      · obtain ⟨x, hx, h1⟩ := h i ⟨hi, hiI⟩
        refine ⟨x, hx, fun γ hγ hxγ ↦ ?_⟩
        obtain ⟨n, hn, h2⟩ := h1 γ hγ hxγ
        exact ⟨_, hFt n hn, fun k hk ↦ h2 k (ZFSet.mem_sep.mp hk).1 (ZFSet.mem_sep.mp hk).2⟩
  refine ⟨t, ht, fun o ho hto n hn ↦ ?_⟩
  have hto := (within_iff hX hv (fun _ h ↦ h) ht ho).mp hto
  obtain ⟨a, ha, haP⟩ : ∃ a ∈ F, ∀ i ∈ {i | i ∈ v}, ∀ k ∈ a,
      At U i (apply o i) (apply (apply s k) i) := by
    refine hvf.induction_on_subset _ ⟨_, hFt n hn, fun _ h ↦ h.elim⟩ ?_
    rintro i u hi hu - ⟨a, ha, h1⟩
    obtain ⟨b, hb, h2⟩ := htP i hi _ (tuple_apply_mem ho hi) (hto i hi)
    refine ⟨_, hFi a ha b hb, fun j hj k hk ↦ ?_⟩
    obtain ⟨hka, hkb⟩ := ZFSet.mem_inter.mp hk
    rcases Set.mem_insert_iff.mp hj with rfl | hj
    exacts [h2 k hkb, h1 j hj k hka]
  obtain ⟨-, k, hk⟩ := hF _ (hFi a ha _ (hFt n hn))
  obtain ⟨hka, hk⟩ := ZFSet.mem_inter.mp hk
  obtain ⟨hk, hnk⟩ := ZFSet.mem_sep.mp hk
  exact ⟨k, hN'N hk, hnk, (within_iff hX hv (fun _ h ↦ h) (apply_mem_codomain hsf (hN'N hk))
    ho).mpr fun i hi ↦ haP i hi k hka⟩

end Converge

/-- Finitely many members of a limit ordinal have a bound in it. -/
private theorem exists_bound_below (hz : z ∈ aleph1In V) (hl : Lim z)
    (hs : ZFSet.IsFunc ZFSet.omega z s) (n : ℕ) :
    ∃ y ∈ z, ∀ m < n, apply s (zfNat m) ⊆ y := by
  induction n with
  | zero => exact ⟨∅, hl.1, fun m hm ↦ (Nat.not_lt_zero m hm).elim⟩
  | succ n ih =>
    obtain ⟨y, hy, h⟩ := ih
    obtain ⟨y', hy', h1, h2⟩ := exists_max_mem hz hy (apply_mem_codomain hs (zfNat_mem_omega n))
    refine ⟨y', hy', fun m hm ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hm | rfl
    exacts [fun _ hx ↦ h1 (h m hm hx), h2]

/-- For a sequence of limit ordinals there is a table of cofinal sequences. -/
private theorem exists_table (hN : N ∈ V) (hζ : ζ ∈ V) (hζf : ZFSet.IsFunc N (aleph1In V) ζ)
    (hl : ∀ k ∈ N, Lim (apply ζ k)) : ∃ c ∈ V,
      ZFSet.IsFunc (ZFSet.prod N ZFSet.omega) (aleph1In V) c ∧
        (∀ k ∈ N, ∀ j ∈ ZFSet.omega, apply c (ZFSet.pair k j) ∈ apply ζ k) ∧
          ∀ k ∈ N, ∀ y ∈ apply ζ k, ∃ n ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, n ∈ j →
            y ⊆ apply c (ZFSet.pair k j) := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hP := powersetIn_mem (prod_mem hω h1)
  obtain ⟨g, hg, hgf, hgP⟩ := exists_selector_of_definable hN hP (P := fun k e ↦
    ∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ → ZFSet.IsFunc ZFSet.omega z e ∧
      ∀ y ∈ z, ∃ n ∈ ZFSet.omega, ZFSet.pair n y ∈ e) (by zfdef) fun k hk ↦ by
    have hz := apply_mem_codomain hζf hk
    obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn (trans h1 hz) hω (hl k hk).1
      (isCountableIn_of_mem_aleph1In hz)
    refine ⟨e, (mem_powersetIn (prod_mem hω h1)).mpr ⟨he, fun x hx ↦ ?_⟩, fun z _ hkz ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hx)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive.mem_trans hy hz⟩
    · rw [((pair_mem_func hζf).mp hkz).2]
      exact ⟨hef, hes⟩
  have hg' {k} (hk : k ∈ N) :=
    hgP k hk _ (apply_mem_codomain hζf hk) (pair_apply_mem_of_isFunc hζf hk)
  obtain ⟨c, hc, hcf, hcP⟩ := exists_selector_of_definable (prod_mem hN hω) h1 (P := fun e y ↦
    ∀ k ∈ N, ∀ j ∈ ZFSet.omega, e = ZFSet.pair k j → (∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ →
      y ∈ z) ∧ ∀ d ∈ powersetIn V (ZFSet.prod ZFSet.omega (aleph1In V)), ZFSet.pair k d ∈ g →
        ∀ n ∈ j, ∀ x ∈ aleph1In V, ZFSet.pair n x ∈ d → x ⊆ y) (by zfdef) fun e he ↦ by
    obtain ⟨k, hk, j, hj, rfl⟩ := ZFSet.mem_prod.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
    have hz := apply_mem_codomain hζf hk
    obtain ⟨y, hy, h⟩ := exists_bound_below hz (hl k hk) (hg' hk).1 m
    refine ⟨y, isOrdinal_aleph1In.isTransitive.mem_trans hy hz, fun k' _ j' _ he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨fun z _ hkz ↦ ((pair_mem_func hζf).mp hkz).2 ▸ hy, fun d _ hkd n hn x _ hnx ↦ ?_⟩
    obtain ⟨-, rfl⟩ := (pair_mem_func hgf).mp hkd
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hj hn)
    rw [((pair_mem_func (hg' hk).1).mp hnx).2]
    exact h n (zfNat_mem_iff.mp hn)
  have hc' {k j} (hk : k ∈ N) (hj : j ∈ ZFSet.omega) :=
    hcP _ (ZFSet.pair_mem_prod.mpr ⟨hk, hj⟩) k hk j hj rfl
  refine ⟨c, hc, hcf, fun k hk j hj ↦ (hc' hk hj).1 _ (apply_mem_codomain hζf hk)
    (pair_apply_mem_of_isFunc hζf hk), fun k hk y hy ↦ ?_⟩
  obtain ⟨n, hn, h⟩ := (hg' hk).2 y hy
  exact ⟨n, hn, fun j hj hnj ↦
    (hc' hk hj).2 _ (apply_mem_codomain hgf hk) (pair_apply_mem_of_isFunc hgf hk) n
    hnj y (isOrdinal_aleph1In.isTransitive.mem_trans hy (apply_mem_codomain hζf hk)) h⟩

namespace Relevant

variable (S : Relevant V X U A I)

include S

/-- **Uniform numbers at one index.** -/
private theorem uniform_at (hi : i ∈ X) (hN : N ∈ V) (hNi : IsInfiniteSubOmega N) (hζ : ζ ∈ V)
    (hζf : ZFSet.IsFunc N (aleph1In V) ζ) (hl : ∀ k ∈ N, Lim (apply ζ k)) (hs : s ∈ V)
    (hsf : ZFSet.IsFunc N (aleph1In V) s) : ∃ r ∈ V, ZFSet.IsFunc N (aleph1In V) r ∧
      (∀ k ∈ N, apply r k ∈ apply ζ k) ∧ ∀ γ ∈ aleph1In V, ∀ β ∈ aleph1In V,
        InsideAt V U A i γ ∅ β → ∃ n ∈ ZFSet.omega, ∀ k ∈ N, n ∈ k →
          InsideAt V U A i (apply s k) (apply ζ k) γ →
            InsideAt V U A i (apply s k) (apply r k) β := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hU := S.open_mem
  have hA := S.closed_mem
  have hiV := trans S.index_mem hi
  have hNω := hNi.1
  have hCt := ctbl_mem h1
  have hNO := prod_mem hN hω
  obtain ⟨c, hc, hcf, hcζ, hcl⟩ := exists_table hN hζ hζf hl
  -- the closed sets
  let F (k c x : ZFSet.{u}) : Prop := ZFSet.pair i (ZFSet.pair c x) ∈ A ∧
    ∀ β ∈ aleph1In V, ZFSet.pair k β ∈ s → ∀ η ∈ aleph1In V, ZFSet.pair i (ZFSet.pair η x) ∈ U →
      ∃ y ∈ aleph1In V, ZFSet.pair i (ZFSet.pair η y) ∈ U ∧ ZFSet.pair i (ZFSet.pair β y) ∈ U
  obtain ⟨E, hE, hEf, hEP⟩ := exists_selector_of_definable hNO hCt (P := fun e D ↦
    ∀ k ∈ N, ∀ j ∈ ZFSet.omega, ∀ a ∈ aleph1In V, e = ZFSet.pair k j → ZFSet.pair e a ∈ c →
      (∀ x ∈ D, F k a x) ∧ ∀ x ∈ aleph1In V, F k a x → ∀ γ ∈ aleph1In V,
        ZFSet.pair i (ZFSet.pair γ x) ∈ U → ∃ y ∈ D, ZFSet.pair i (ZFSet.pair γ y) ∈ U)
          (by unfold F; zfdef) fun e he ↦ by
    obtain ⟨k, hk, j, hj, rfl⟩ := ZFSet.mem_prod.mp he
    have hkV := trans hN hk
    have ha := trans h1 (apply_mem_codomain hcf he)
    obtain ⟨D, hD, h2, h3⟩ := S.separable i hi (ZFSet.sep (F k (apply c (ZFSet.pair k j)))
      (aleph1In V)) (sep_mem_of_definable (by unfold F; zfdef) h1) ZFSet.sep_subset
    refine ⟨D, hD, fun k' _ j' _ a _ he' hea ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨-, rfl⟩ := (pair_mem_func hcf).mp hea
    exact ⟨fun x hx ↦ (ZFSet.mem_sep.mp (h2 hx)).2, fun x hx h ↦ h3 x (ZFSet.mem_sep.mpr ⟨hx, h⟩)⟩
  have hE' {k j} (hk : k ∈ N) (hj : j ∈ ZFSet.omega) := by
    have he := ZFSet.pair_mem_prod.mpr ⟨hk, hj⟩
    exact hEP _ he k hk j hj _ (apply_mem_codomain hcf he) rfl (pair_apply_mem_of_isFunc hcf he)
  -- the decreasing countable sets
  let R (e d : ZFSet.{u}) : Prop := ∃ k ∈ N, ∃ l ∈ ZFSet.omega, ∃ D ∈ ctbl V (aleph1In V),
    ∃ j ∈ ZFSet.omega, ∃ x ∈ D, e = ZFSet.pair k l ∧ ZFSet.pair e D ∈ E ∧ j ⊆ l ∧
      d = ZFSet.pair k (ZFSet.pair j x)
  let B := ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (aleph1In V))
  have hB : B ∈ V := prod_mem hω (prod_mem hω h1)
  have hR : Definable2 V R := by unfold R; zfdef
  let D := ZFSet.sep (fun d ↦ ∃ e ∈ ZFSet.prod N ZFSet.omega, R e d) B
  have hD : D ∈ V := sep_mem_of_definable (by zfdef [hR]) hB
  have hDc : IsCountableIn V D := by
    refine CccPrecaliber.isCountableIn_biUnion hNO hB (isCountableIn_prod hN hω
      (isCountableIn_of_subset hN hω hNω isCountableIn_omega) isCountableIn_omega) hR fun e he ↦ ?_
    have hD' := apply_mem_codomain hEf he
    obtain ⟨hD1, -, hD2⟩ := (mem_ctbl h1).mp hD'
    have heV := trans hNO he
    refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef [hR]) hB) (prod_mem hω
      (prod_mem hω hD1)) (fun d hd ↦ ?_) (isCountableIn_prod hω (prod_mem hω hD1)
        isCountableIn_omega (isCountableIn_prod hω hD1 isCountableIn_omega hD2))
    obtain ⟨-, k, hk, l, -, D', -, j, hj, x, hx, -, h3, -, rfl⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨-, rfl⟩ := (pair_mem_func hEf).mp h3
    exact ZFSet.pair_mem_prod.mpr ⟨hNω hk, ZFSet.pair_mem_prod.mpr ⟨hj, hx⟩⟩
  have hDm {k j x} : ZFSet.pair k (ZFSet.pair j x) ∈ D ↔ k ∈ N ∧ j ∈ ZFSet.omega ∧
      ∃ l ∈ ZFSet.omega, j ⊆ l ∧ x ∈ apply E (ZFSet.pair k l) := by
    constructor
    · intro h
      obtain ⟨-, e, -, k', hk, l, hl, D', -, j', hj, x', hx, rfl, h3, h4, h5⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, h6⟩ := ZFSet.pair_inj.mp h5
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h6
      obtain ⟨-, rfl⟩ := (pair_mem_func hEf).mp h3
      exact ⟨hk, hj, l, hl, h4, hx⟩
    · rintro ⟨hk, hj, l, hl, h4, hx⟩
      have he := ZFSet.pair_mem_prod.mpr ⟨hk, hl⟩
      have hD' := apply_mem_codomain hEf he
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hNω hk, ZFSet.pair_mem_prod.mpr
        ⟨hj, ((mem_ctbl h1).mp hD').2.1 hx⟩⟩, _, he, k, hk, l, hl, _, hD', j, hj, x, hx, rfl,
          pair_apply_mem_of_isFunc hEf he, h4, rfl⟩
  obtain ⟨r, hr, hrf, hrP⟩ := S.bounded i hi D hD ZFSet.sep_subset hDc
    fun k _ m hm j hj x _ h ↦ by
      obtain ⟨hk, -, l, hl, h2, h3⟩ := hDm.mp h
      exact hDm.mpr ⟨hk, isOrdinal_omega.isTransitive _ hm hj, l, hl, fun y hy ↦ h2
        ((isOrdinal_omega.mem hm).isTransitive.mem_trans hy hj), h3⟩
  obtain ⟨r', hr', hr'f, hr'P⟩ := exists_selector_of_definable hN h1 (P := fun k y ↦
    ∀ j ∈ ZFSet.omega, ZFSet.pair k j ∈ r → ZFSet.pair (ZFSet.pair k j) y ∈ c) (by zfdef)
      fun k hk ↦ by
    have he := ZFSet.pair_mem_prod.mpr ⟨hk, apply_mem_codomain hrf (hNω hk)⟩
    refine ⟨_, apply_mem_codomain hcf he, fun j _ hkj ↦ ?_⟩
    obtain ⟨-, rfl⟩ := (pair_mem_func hrf).mp hkj
    exact pair_apply_mem_of_isFunc hcf he
  have hr'c {k} (hk : k ∈ N) : apply r' k = apply c (ZFSet.pair k (apply r k)) :=
    ((pair_mem_func hcf).mp (hr'P k hk _ (apply_mem_codomain hrf (hNω hk))
      (pair_apply_mem_of_isFunc hrf (hNω hk)))).2
  refine ⟨r', hr', hr'f, fun k hk ↦ hr'c hk ▸ hcζ k hk _ (apply_mem_codomain hrf (hNω hk)),
    fun γ hγ β hβ hγβ ↦ ?_⟩
  obtain ⟨n, hn, h⟩ := hrP γ hγ
  refine ⟨n, hn, fun k hk hnk hin x hx hxA hxβ ↦ ?_⟩
  have hz := apply_mem_codomain hζf hk
  have hb := apply_mem_codomain hsf hk
  have hrk := apply_mem_codomain hrf (hNω hk)
  -- some of the sets is contained in the smaller basic set
  have hex : ∃ j ∈ ZFSet.omega, ∀ x ∈ aleph1In V, ZFSet.pair k (ZFSet.pair j x) ∈ D →
      At U i γ x := by
    by_contra! hno
    have hkV := trans hN hk
    have hγV := trans h1 hγ
    obtain ⟨f, hf, hff, hfP⟩ := exists_selector_of_definable hω h1 (P := fun j x ↦
      ZFSet.pair k (ZFSet.pair j x) ∈ D ∧ ¬ ZFSet.pair i (ZFSet.pair γ x) ∈ U) (by zfdef) hno
    obtain ⟨x, hx, hxc⟩ := S.cluster_at hi hω isInfinite_omega hf hff
    have hfx {j} (hj : j ∈ ZFSet.omega) : ∃ l ∈ ZFSet.omega, j ⊆ l ∧
        F k (apply c (ZFSet.pair k l)) (apply f j) := by
      obtain ⟨-, -, l, hl, h2, h3⟩ := hDm.mp (hfP j hj).1
      exact ⟨l, hl, h2, (hE' hk hl).1 _ h3⟩
    have hxA : At A i (apply ζ k) x := S.continuous i hi _ hz (hl k hk) x hx fun y hy ↦ by
      have hy1 := isOrdinal_aleph1In.isTransitive.mem_trans hy hz
      by_contra hn
      obtain ⟨η, hη, h2, h3⟩ := S.closed i hi y hy1 x hx hn
      obtain ⟨m, hm, h4⟩ := hcl k hk y hy
      obtain ⟨j, hj, hmj, h5⟩ := hxc η hη h2 m hm
      obtain ⟨l, hl, hjl, h6, -⟩ := hfx hj
      have hfj := apply_mem_codomain hff hj
      exact h3 _ hfj h5 (S.closed_le hi (apply_mem_codomain hcf (ZFSet.pair_mem_prod.mpr ⟨hk, hl⟩))
        (h4 l hl (hjl hmj)) hy1 hfj h6)
    by_cases hxγ : At U i γ x
    · obtain ⟨j, hj, -, h2⟩ := hxc γ hγ hxγ _ ZFSet.omega_zero
      exact (hfP j hj).2 h2
    · obtain ⟨η, hη, h2, h3⟩ := hin x hx hxA hxγ
      obtain ⟨j, hj, -, h4⟩ := hxc η hη h2 _ ZFSet.omega_zero
      obtain ⟨l, hl, -, -, h5⟩ := hfx hj
      obtain ⟨y, hy, h6, h7⟩ := h5 _ hb (pair_apply_mem_of_isFunc hsf hk) η hη h4
      exact h3 y hy h6 h7
  by_contra! hno
  obtain ⟨η, hη, h2, h3⟩ := hγβ x hx (S.zero i hi x hx) hxβ
  obtain ⟨y, hy, h4⟩ := (hE' hk hrk).2 x hx ⟨hr'c hk ▸ hxA, fun β' _ hkβ η hη h ↦ by
    rw [((pair_mem_func hsf).mp hkβ).2]
    exact hno η hη h⟩ η hη h2
  have hy1 := ((mem_ctbl h1).mp (apply_mem_codomain hEf (ZFSet.pair_mem_prod.mpr ⟨hk, hrk⟩))).2.1 hy
  exact h3 y hy1 h4 (h k (hNω hk) hnk hex y hy1 (hDm.mpr ⟨hk, hrk, _, hrk, fun _ h ↦ h, hy⟩))

/-- **Uniform numbers in finite products.** -/
theorem uniform (hv : v ∈ finSubsetsIn V X) (hN : N ∈ V) (hNi : IsInfiniteSubOmega N)
    (hζ : ζ ∈ V) (hζf : ZFSet.IsFunc N (aleph1In V) ζ) (hl : ∀ k ∈ N, Lim (apply ζ k)) (hs : s ∈ V)
    (hsf : ZFSet.IsFunc N (tuples V X v) s) : ∃ r ∈ V, ZFSet.IsFunc N (aleph1In V) r ∧
        (∀ k ∈ N, apply r k ∈ apply ζ k) ∧ ∀ o ∈ tuples V X v, ∀ e ∈ boxes V X,
          Inside V X U A o ∅ e → ∃ n ∈ ZFSet.omega, ∀ k ∈ N, n ∈ k →
            Inside V X U A (apply s k) (apply ζ k) o →
              Inside V X U A (apply s k) (apply r k) e := by
  have hX := S.index_mem
  have h1 := aleph1In_mem (M := V)
  have hvf := ((mem_finSubsetsIn_iff hX).mp hv).2
  obtain ⟨r, hr, hrf, hrζ, h⟩ : ∃ r ∈ V, ZFSet.IsFunc N (aleph1In V) r ∧
      (∀ k ∈ N, apply r k ∈ apply ζ k) ∧ ∀ i ∈ {i | i ∈ v}, ∀ γ ∈ aleph1In V, ∀ β ∈ aleph1In V,
        InsideAt V U A i γ ∅ β → ∃ n ∈ ZFSet.omega, ∀ k ∈ N, n ∈ k →
          InsideAt V U A i (apply (apply s k) i) (apply ζ k) γ →
            InsideAt V U A i (apply (apply s k) i) (apply r k) β := by
    refine hvf.induction_on_subset _ ?_ ?_
    · obtain ⟨r, hr, hrf, h⟩ := exists_selector_of_definable hN h1 (P := fun k y ↦
        ∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ → y ∈ z) (by zfdef) fun k hk ↦
          ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun z _ hkz ↦
            ((pair_mem_func hζf).mp hkz).2 ▸ (hl k hk).1⟩
      exact ⟨r, hr, hrf, fun k hk ↦
        h k hk _ (apply_mem_codomain hζf hk) (pair_apply_mem_of_isFunc hζf hk),
        fun _ h ↦ h.elim⟩
    · rintro i u hi hu - ⟨r₁, hr₁, hr₁f, hr₁ζ, h₁⟩
      have hiX := subset_of_mem_finSubsetsIn hX hv hi
      obtain ⟨c, hc, hcf, hcs⟩ := exists_coord hX hv hN hs hsf hi
      obtain ⟨r₂, hr₂, hr₂f, hr₂ζ, h₂⟩ := S.uniform_at hiX hN hNi hζ hζf hl hc hcf
      obtain ⟨r, hr, hrf, h⟩ := exists_selector_of_definable hN h1 (P := fun k m ↦
        (∀ y ∈ aleph1In V, ZFSet.pair k y ∈ r₁ → y ⊆ m) ∧
          (∀ y ∈ aleph1In V, ZFSet.pair k y ∈ r₂ → y ⊆ m) ∧
            ∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ → m ∈ z) (by zfdef) fun k hk ↦ by
        have hz := apply_mem_codomain hζf hk
        obtain ⟨m, hm, h7, h8⟩ := exists_max_mem hz (hr₁ζ k hk) (hr₂ζ k hk)
        exact ⟨m, isOrdinal_aleph1In.isTransitive.mem_trans hm hz,
          fun y _ hy ↦ ((pair_mem_func hr₁f).mp hy).2 ▸ h7,
            fun y _ hy ↦ ((pair_mem_func hr₂f).mp hy).2 ▸ h8,
              fun z _ hy ↦ ((pair_mem_func hζf).mp hy).2 ▸ hm⟩
      have hr₁r {k} (hk : k ∈ N) : apply r₁ k ⊆ apply r k :=
        (h k hk).1 _ (apply_mem_codomain hr₁f hk) (pair_apply_mem_of_isFunc hr₁f hk)
      have hr₂r {k} (hk : k ∈ N) : apply r₂ k ⊆ apply r k :=
        (h k hk).2.1 _ (apply_mem_codomain hr₂f hk) (pair_apply_mem_of_isFunc hr₂f hk)
      refine ⟨r, hr, hrf, fun k hk ↦ (h k hk).2.2 _ (apply_mem_codomain hζf hk)
        (pair_apply_mem_of_isFunc hζf hk), fun j hj γ hγ β hβ hγβ ↦ ?_⟩
      have hanti {i b y z} (hi : i ∈ X) (hz : z ∈ aleph1In V) (hy : y ∈ aleph1In V) (hyz : y ⊆ z)
          (h : InsideAt V U A i b y β) : InsideAt V U A i b z β :=
        fun x hx hA ↦ h x hx (S.closed_le hi hz hyz hy hx hA)
      rcases Set.mem_insert_iff.mp hj with rfl | hj
      · obtain ⟨n, hn, h3⟩ := h₂ γ hγ β hβ hγβ
        refine ⟨n, hn, fun k hk hnk h4 ↦ ?_⟩
        have h5 := h3 k hk hnk
        rw [hcs k hk] at h5
        exact hanti hiX (apply_mem_codomain hrf hk) (apply_mem_codomain hr₂f hk) (hr₂r hk) (h5 h4)
      · obtain ⟨n, hn, h3⟩ := h₁ j hj γ hγ β hβ hγβ
        exact ⟨n, hn, fun k hk hnk h4 ↦
          hanti (subset_of_mem_finSubsetsIn hX hv (hu hj)) (apply_mem_codomain hrf hk)
          (apply_mem_codomain hr₁f hk) (hr₁r hk) (h3 k hk hnk h4)⟩
  refine ⟨r, hr, hrf, hrζ, fun o ho e he hoe ↦ ?_⟩
  have key : ∃ n ∈ ZFSet.omega, ∀ i ∈ {i | i ∈ v}, ∀ β ∈ aleph1In V, ZFSet.pair i β ∈ e →
      ∀ k ∈ N, n ∈ k → InsideAt V U A i (apply (apply s k) i) (apply ζ k) (apply o i) →
        InsideAt V U A i (apply (apply s k) i) (apply r k) β := by
    -- the box `e` may have several numbers at one index
    have hee : {p : ZFSet.{u} | p ∈ e}.Finite := ((mem_boxes hX).mp he).2
    have h2 : ∃ n ∈ ZFSet.omega, ∀ p ∈ {p : ZFSet.{u} | p ∈ e}, ∀ i ∈ v, ∀ β ∈ aleph1In V,
        p = ZFSet.pair i β → ∀ k ∈ N, n ∈ k →
          InsideAt V U A i (apply (apply s k) i) (apply ζ k) (apply o i) →
            InsideAt V U A i (apply (apply s k) i) (apply r k) β := by
      refine hee.induction_on_subset _ ⟨∅, ZFSet.omega_zero, fun _ h ↦ h.elim⟩ ?_
      rintro p u hp - - ⟨n, hn, h3⟩
      by_cases hp' : ∃ i ∈ v, ∃ β ∈ aleph1In V, p = ZFSet.pair i β
      · obtain ⟨i, hi, β, hβ, rfl⟩ := hp'
        have hoi := tuple_apply_mem ho hi
        obtain ⟨m, hm, h4⟩ :=
          h i hi _ hoi β hβ (hoe i (subset_of_mem_finSubsetsIn hX hv hi) _ hoi β hβ
          ((pair_mem_tuple ho).mpr ⟨hi, rfl⟩) hp)
        obtain ⟨n', hn', h5⟩ := omega_max hn hm
        refine ⟨n', hn', fun q hq j hj β' hβ' hqe k hk hnk ↦ ?_⟩
        obtain ⟨h6, h7⟩ := h5 k (hNi.1 hk) hnk
        rcases Set.mem_insert_iff.mp hq with rfl | hq
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqe
          exact h4 k hk h7
        · exact h3 q hq j hj β' hβ' hqe k hk h6
      · refine ⟨n, hn, fun q hq j hj β' hβ' hqe ↦ ?_⟩
        rcases Set.mem_insert_iff.mp hq with rfl | hq
        exacts [(hp' ⟨j, hj, β', hβ', hqe⟩).elim, h3 q hq j hj β' hβ' hqe]
    obtain ⟨n, hn, h3⟩ := h2
    exact ⟨n, hn, fun i hi β hβ hiβ ↦ h3 _ hiβ i hi β hβ rfl⟩
  obtain ⟨n, hn, h2⟩ := key
  refine ⟨n, hn, fun k hk hnk hin i _ b _ β hβ hib hiβ ↦ ?_⟩
  have hsk := apply_mem_codomain hsf hk
  obtain ⟨hi, rfl⟩ := (pair_mem_tuple hsk).mp hib
  exact h2 i hi β hβ hiβ k hk hnk ((inside_iff hX hv hsk ho).mp hin i hi)

/-- **Countable pi-bases.** The products of the closed sets with one number are separable, and we
take the local pi-bases at the points of a countable dense set. -/
theorem pibase (hv : v ∈ finSubsetsIn V X) (hz : z ∈ aleph1In V) : ∃ E ∈ V,
    E ⊆ ZFSet.prod ZFSet.omega (boxes V X) ∧
      (∀ n ∈ ZFSet.omega, ∀ b ∈ boxes V X, ∀ d ∈ boxes V X, ZFSet.pair n b ∈ E →
        ZFSet.pair n d ∈ E → b = d) ∧
      ∀ o ∈ tuples V X v, Meets V X U A z o → ∃ n ∈ ZFSet.omega, ∃ b ∈ tuples V X v,
        ZFSet.pair n b ∈ E ∧ Meets V X U A z b ∧ Inside V X U A b z o := by
  have hX := S.index_mem
  have hU := S.open_mem
  have hA := S.closed_mem
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hzV := trans h1 hz
  have hvV := mem_of_mem_finSubsetsIn hX hv
  have hvf := ((mem_finSubsetsIn_iff hX).mp hv).2
  have hvc := isCountableIn_of_finite hvV hvf
  have hT := tuples_mem hX hvV
  have hCt := ctbl_mem h1
  have h5 := S.definable_within
  have h6 := Tame.definable_inside S.toSpaces
  have h7 := S.definable_meets
  -- the closed set
  let L := ZFSet.sep (fun t ↦ ∀ i ∈ v, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ t →
    ZFSet.pair i (ZFSet.pair z x) ∈ A) (tuples V X v)
  have hL : L ∈ V := sep_mem_of_definable (by zfdef) hT
  have hLm {t} (ht : t ∈ tuples V X v) : t ∈ L ↔ ∀ i ∈ v, At A i z (apply t i) := by
    refine ZFSet.mem_sep.trans ((and_iff_right ht).trans ⟨fun h i hi ↦ h i hi _
      (tuple_apply_mem ht hi) ((pair_mem_tuple ht).mpr ⟨hi, rfl⟩), fun h i hi x _ hix ↦ ?_⟩)
    rw [((pair_mem_tuple ht).mp hix).2]
    exact h i hi
  have hLc : ∀ t ∈ tuples V X v, t ∉ L → ∃ o ∈ tuples V X v, Within V X U t ∅ o ∧
      ∀ s ∈ L, ¬ Within V X U s ∅ o := by
    intro t ht htL
    rw [hLm ht] at htL
    push Not at htL
    obtain ⟨i, hi, hn⟩ := htL
    obtain ⟨o, ho, hoP⟩ := exists_tuple hX hv (P := fun j γ ↦ At U j γ (apply t j) ∧
      (j = i → ∀ y ∈ aleph1In V, At U i γ y → ¬ At A i z y)) fun j hj ↦ by
        by_cases hji : j = i
        · subst hji
          obtain ⟨γ, hγ, h2, h3⟩ :=
            S.closed j (subset_of_mem_finSubsetsIn hX hv hj) z hz _ (tuple_apply_mem ht hj) hn
          exact ⟨γ, hγ, h2, fun _ ↦ h3⟩
        · obtain ⟨γ, hγ, h⟩ :=
            S.cover j (subset_of_mem_finSubsetsIn hX hv hj) _ (tuple_apply_mem ht hj)
          exact ⟨γ, hγ, h, fun h ↦ (hji h).elim⟩
    refine ⟨o, ho, (within_iff hX hv (fun _ h ↦ h) ht ho).mpr fun j hj ↦ (hoP j hj).1,
      fun s hs hso ↦ ?_⟩
    have hst := (ZFSet.mem_sep.mp hs).1
    exact (hoP i hi).2 rfl _ (tuple_apply_mem hst hi)
      ((within_iff hX hv (fun _ h ↦ h) hst ho).mp hso i hi) ((hLm hst).mp hs i hi)
  -- a countable dense set
  obtain ⟨E, hE, hEf, hEP⟩ := exists_selector_of_definable hvV hCt (P := fun i D ↦
    (∀ x ∈ D, ZFSet.pair i (ZFSet.pair z x) ∈ A) ∧ ∀ x ∈ aleph1In V,
      ZFSet.pair i (ZFSet.pair z x) ∈ A → ∀ γ ∈ aleph1In V, ZFSet.pair i (ZFSet.pair γ x) ∈ U →
        ∃ y ∈ D, ZFSet.pair i (ZFSet.pair γ y) ∈ U) (by zfdef) fun i hi ↦ by
    have hiV := trans hvV hi
    obtain ⟨D, hD, h2, h3⟩ :=
      S.separable i (subset_of_mem_finSubsetsIn hX hv hi) (ZFSet.sep (fun x ↦
      ZFSet.pair i (ZFSet.pair z x) ∈ A) (aleph1In V)) (sep_mem_of_definable (by zfdef) h1)
        ZFSet.sep_subset
    exact ⟨D, hD, fun x hx ↦ (ZFSet.mem_sep.mp (h2 hx)).2, fun x hx h ↦
      h3 x (ZFSet.mem_sep.mpr ⟨hx, h⟩)⟩
  have hC := cells_mem (V := V) hX
  let R (i e : ZFSet.{u}) : Prop := ∃ D ∈ ctbl V (aleph1In V), ∃ x ∈ D,
    ZFSet.pair i D ∈ E ∧ e = ZFSet.pair i x
  have hR : Definable2 V R := by unfold R; zfdef
  let W := ZFSet.sep (fun e ↦ ∃ i ∈ v, R i e) (cells V X)
  have hW : W ∈ V := sep_mem_of_definable (by zfdef [hR]) hC
  have hWc : IsCountableIn V W := by
    refine CccPrecaliber.isCountableIn_biUnion hvV hC hvc hR fun i hi ↦ ?_
    have hiV := trans hvV hi
    obtain ⟨hD1, -, hD2⟩ := (mem_ctbl h1).mp (apply_mem_codomain hEf hi)
    refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef [hR]) hC) (prod_mem hvV hD1)
      (fun e he ↦ ?_) (isCountableIn_prod hvV hD1 hvc hD2)
    obtain ⟨-, D, -, x, hx, h3, rfl⟩ := ZFSet.mem_sep.mp he
    obtain ⟨-, rfl⟩ := (pair_mem_func hEf).mp h3
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  have hWm {i x} (hi : i ∈ v) (hx : x ∈ apply E i) : ZFSet.pair i x ∈ W := by
    have hD := apply_mem_codomain hEf hi
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨subset_of_mem_finSubsetsIn hX hv hi,
      ((mem_ctbl h1).mp hD).2.1 hx⟩, i, hi, _, hD, x, hx, pair_apply_mem_of_isFunc hEf hi, rfl⟩
  let D := ZFSet.sep (fun t ↦ t ∈ L) (finSubsetsIn V W)
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) (finSubsetsIn_mem hW)
  have hDc : IsCountableIn V D := isCountableIn_of_subset hD (finSubsetsIn_mem hW)
    ZFSet.sep_subset (hasInjectionIn_finSubsetsIn hW hω (isCardinalIn_alephNatIn 0)
      (fun _ h ↦ h) hWc)
  have hDL : D ⊆ L := fun t ht ↦ (ZFSet.mem_sep.mp ht).2
  have hDd : ∀ o ∈ tuples V X v, Meets V X U A z o → ∃ t ∈ D, Within V X U t ∅ o := by
    intro o ho hm
    rw [meets_iff hX hv ho] at hm
    obtain ⟨t, ht, htP⟩ := exists_tuple hX hv (P := fun i x ↦ x ∈ apply E i ∧
      At U i (apply o i) x) fun i hi ↦ by
        obtain ⟨x, hx, h2, h3⟩ := hm i hi
        obtain ⟨y, hy, h4⟩ := (hEP i hi).2 x hx h2 _ (tuple_apply_mem ho hi) h3
        exact ⟨y, ((mem_ctbl h1).mp (apply_mem_codomain hEf hi)).2.1 hy, hy, h4⟩
    refine ⟨t, ZFSet.mem_sep.mpr ⟨(mem_finSubsetsIn_iff hW).mpr ⟨fun e he ↦ ?_,
      ((mem_boxes hX).mp (mem_tuples.mp ht).1).2⟩, (hLm ht).mpr fun i hi ↦
        (hEP i hi).1 _ (htP i hi).1⟩, (within_iff hX hv (fun _ h ↦ h) ht ho).mpr fun i hi ↦
          (htP i hi).2⟩
    obtain ⟨i, hi, x, -, rfl⟩ := ZFSet.mem_prod.mp ((mem_tuples.mp ht).2.1 he)
    rw [((pair_mem_tuple ht).mp he).2]
    exact hWm hi (htP i hi).1
  -- the local pi-bases
  have hCT := ctbl_mem hT
  obtain ⟨g, hg, hgf, hgP⟩ := exists_selector_of_definable hD hCT (P := fun t P ↦
    (∀ p ∈ P, ∃ s ∈ L, Within V X U s ∅ p) ∧ ∀ o ∈ tuples V X v, Within V X U t ∅ o →
      ∃ p ∈ P, ∀ s ∈ L, Within V X U s ∅ p → Within V X U s ∅ o)
        (by have := empty_mem V; zfdef [h5]) fun t ht ↦ by
    obtain ⟨P, hP, h2, h3, h4⟩ := S.local_pibase v hv L hL ZFSet.sep_subset hLc t (hDL ht)
    exact ⟨P, (mem_ctbl hT).mpr ⟨hP, h2, h3⟩, h4⟩
  let R' (t p : ZFSet.{u}) : Prop := ∃ P ∈ ctbl V (tuples V X v), ZFSet.pair t P ∈ g ∧ p ∈ P
  have hR' : Definable2 V R' := by unfold R'; zfdef
  let Q := ZFSet.sep (fun p ↦ ∃ t ∈ D, R' t p) (tuples V X v)
  have hQ : Q ∈ V := sep_mem_of_definable (by zfdef [hR']) hT
  have hQc : IsCountableIn V Q := by
    refine CccPrecaliber.isCountableIn_biUnion hD hT hDc hR' fun t ht ↦ ?_
    have htV := trans hD ht
    obtain ⟨hP1, -, hP2⟩ := (mem_ctbl hT).mp (apply_mem_codomain hgf ht)
    refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef [hR']) hT) hP1
      (fun p hp ↦ ?_) hP2
    obtain ⟨-, P, -, h2, h3⟩ := ZFSet.mem_sep.mp hp
    rwa [((pair_mem_func hgf).mp h2).2] at h3
  have hQm {t p} (ht : t ∈ D) (hp : p ∈ apply g t) : p ∈ Q := by
    have hP := apply_mem_codomain hgf ht
    exact ZFSet.mem_sep.mpr ⟨((mem_ctbl hT).mp hP).2.1 hp, t, ht, _, hP,
      pair_apply_mem_of_isFunc hgf ht, hp⟩
  have hQL {p} (hp : p ∈ Q) : ∃ s ∈ L, Within V X U s ∅ p := by
    obtain ⟨-, t, ht, P, -, h2, h3⟩ := ZFSet.mem_sep.mp hp
    rw [((pair_mem_func hgf).mp h2).2] at h3
    exact (hgP t ht).1 p h3
  -- the family of boxes is not empty
  obtain ⟨q₀, hq₀⟩ : ∃ q, q ∈ Q := by
    obtain ⟨o, ho, hoP⟩ := exists_tuple hX hv (P := fun i γ ↦ ∃ x ∈ aleph1In V, At A i z x ∧
      At U i γ x) fun i hi ↦ by
        obtain ⟨x, hx, h2⟩ := S.nonempty i (subset_of_mem_finSubsetsIn hX hv hi) z hz
        obtain ⟨γ, hγ, h3⟩ := S.cover i (subset_of_mem_finSubsetsIn hX hv hi) x hx
        exact ⟨γ, hγ, x, hx, h2, h3⟩
    obtain ⟨t, ht, hto⟩ := hDd o ho ((meets_iff hX hv ho).mpr hoP)
    obtain ⟨p, hp, -⟩ := (hgP t ht).2 o ho hto
    exact ⟨p, hQm ht hp⟩
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hQ hω hq₀ hQc
  obtain ⟨G, hG, hGf, hGP⟩ := exists_selector_of_definable hω hT (P := fun n b ↦ ∀ p ∈ Q,
    ZFSet.pair n p ∈ f → Meets V X U A z b ∧ Inside V X U A b ∅ p)
      (by have := empty_mem V; zfdef [h6, h7]) fun n hn ↦ by
    have hp := apply_mem_codomain hff hn
    have hpt := (ZFSet.mem_sep.mp hp).1
    obtain ⟨s, hs, hsp⟩ := hQL hp
    have hst := (ZFSet.mem_sep.mp hs).1
    rw [within_iff hX hv (fun _ h ↦ h) hst hpt] at hsp
    obtain ⟨b, hb, hbP⟩ := exists_tuple hX hv (P := fun i β ↦ At U i β (apply s i) ∧
      InsideAt V U A i β ∅ (apply (apply f n) i)) fun i hi ↦
        S.regular i (subset_of_mem_finSubsetsIn hX hv hi) _ (tuple_apply_mem hst hi) _
          (tuple_apply_mem hpt hi)
          (hsp i hi)
    refine ⟨b, hb, fun p _ hnp ↦ ?_⟩
    rw [((pair_mem_func hff).mp hnp).2]
    exact ⟨(meets_iff hX hv hb).mpr fun i hi ↦ ⟨_, tuple_apply_mem hst hi, (hLm hst).mp hs i hi,
      (hbP i hi).1⟩, (inside_iff hX hv hb hpt).mpr fun i hi ↦ (hbP i hi).2⟩
  refine ⟨G, hG, fun e he ↦ ?_, fun n _ b _ d _ hb hd ↦ ?_, fun o ho hm ↦ ?_⟩
  · obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hGf.1 he)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, (mem_tuples.mp hb).1⟩
  · rw [((pair_mem_func hGf).mp hb).2, ((pair_mem_func hGf).mp hd).2]
  · obtain ⟨t, ht, hto⟩ := hDd o ho hm
    obtain ⟨p, hp, hpo⟩ := (hgP t ht).2 o ho hto
    have hpQ := hQm ht hp
    have hpt := (ZFSet.mem_sep.mp hpQ).1
    obtain ⟨n, hn, hnp⟩ := hfs p hpQ
    have hb := apply_mem_codomain hGf hn
    obtain ⟨h2, h3⟩ := hGP n hn p hpQ hnp
    refine ⟨n, hn, _, hb, pair_apply_mem_of_isFunc hGf hn, h2, (inside_iff hX hv hb ho).mpr
      fun i hi x hx hxA hxo ↦ ?_⟩
    refine (inside_iff hX hv hb hpt).mp h3 i hi x hx (S.zero i (subset_of_mem_finSubsetsIn hX hv hi)
      x hx) fun hxp ↦
      hxo ?_
    obtain ⟨s, hs, hsp⟩ := hQL hpQ
    have hst := (ZFSet.mem_sep.mp hs).1
    rw [within_iff hX hv (fun _ h ↦ h) hst hpt] at hsp
    obtain ⟨s', hs', hsP⟩ := exists_tuple hX hv (P := fun j y ↦ (j = i → y = x) ∧
      At A j z y ∧ At U j (apply p j) y) fun j hj ↦ by
        by_cases hji : j = i
        · subst hji
          exact ⟨x, hx, fun _ ↦ rfl, hxA, hxp⟩
        · exact ⟨_, tuple_apply_mem hst hj, fun h ↦ (hji h).elim, (hLm hst).mp hs j hj, hsp j hj⟩
    have h8 := (within_iff hX hv (fun _ h ↦ h) hs' ho).mp (hpo s' ((hLm hs').mpr fun j hj ↦
      (hsP j hj).2.1) ((within_iff hX hv (fun _ h ↦ h) hs' hpt).mpr fun j hj ↦ (hsP j hj).2.2)) i hi
    rwa [(hsP i hi).1 rfl] at h8

/-- **Tame families.** -/
theorem tame : Tame V X U A where
  toSpaces := S.toSpaces
  zero := S.zero
  ext := S.ext
  regular := S.regular
  cluster _ hv _ hN hNi _ hs hsf := S.toConverge.cluster S.index_mem hv hN hNi hs hsf
  local_pibase := S.local_pibase
  pibase _ hv _ hz := S.pibase hv hz
  uniform _ hv _ hN hNi _ hζ hζf hl _ hs hsf := S.uniform hv hN hNi hζ hζf hl hs hsf
  safe := S.safe

end Relevant

end TopologyByExample.Forcing.SpacePromise
