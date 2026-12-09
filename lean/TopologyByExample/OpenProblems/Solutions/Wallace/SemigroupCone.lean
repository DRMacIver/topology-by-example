/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.ConeSpec
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# A countably compact cancellative semigroup with non-countably-compact square

Let `I` be a linearly ordered set and `G = I →₀ ℤ`, with basis vectors `e_i = Finsupp.single i 1`.
The *positive cone* `T ⊆ G` consists of `0` together with every nonzero `x` whose coordinate at
the largest index of its support is positive. It is an additive submonoid of `G`.

Given an ordered limit topology on `G` (see `ConeSpec`), we show:

* `T`, with the subspace topology, is a commutative cancellative topological semigroup which is
  regular and `T₁` (it is a subspace of a Hausdorff topological group);
* `T` is countably compact: for an injective sequence `s` in `T`, the ordered limit `e_i` of a
  subsequence lies in `T` and is an accumulation point of the range of `s`;
* if some `i₀ : I` has a strict predecessor and only countably many elements below it, then
  `T × T` is not countably compact. The pairs `(x, y) ∈ T × T` with `x + y = e_{i₀}` form a closed
  set whose first projection is countable and infinite, and in a Hausdorff space whose convergent
  sequences are eventually constant every countable countably compact set is finite.

Consequently Problem 2.5.3 of Arhangel'skii and Tkachenko (a regular countably compact cancellative
topological semigroup whose square is not countably compact) has a positive answer given such a
topology. The cone is the negative of the cone `S` of Banakh and Ravsky (arXiv:1003.5343, Example
3.22). The argument for the square, and the observation that the cone answers Problem 2.5.3, are the
agents' own: no published source stating them was found; they are not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Set

namespace TopologyByExample.Wallace

section General

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- In a Hausdorff space in which every convergent sequence is eventually equal to its limit,
every countable countably compact set is finite. -/
theorem finite_of_countable_of_isCountablyCompact
    (hseq : ∀ (s : ℕ → X) (x : X), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    {K : Set X} (hK : IsCountablyCompact K) (hc : K.Countable) : K.Finite := by
  by_contra hinf
  obtain ⟨x, -, hacc⟩ := hK.exists_accPt_of_infinite subset_rfl hinf
  rw [accPt_iff_nhds] at hacc
  have hne : (K \ {x}).Nonempty := by
    obtain ⟨y, ⟨-, hy⟩, hyx⟩ := hacc univ univ_mem
    exact ⟨y, hy, hyx⟩
  obtain ⟨y, hy⟩ := (hc.mono sdiff_subset).exists_eq_range hne
  have hyx : ∀ k, y k ≠ x := fun k => by
    have : y k ∈ K \ {x} := hy ▸ mem_range_self k
    exact this.2
  choose V W hVo hWo hxV hyW hVW using fun k => t2_separation (hyx k).symm
  have hU : ∀ n, {p | ∀ k ∈ {k | k ≤ n}, p ∈ V k} ∈ 𝓝 x := fun n =>
    (eventually_all_finite (finite_le_nat n)).2 fun k _ => (hVo k).mem_nhds (hxV k)
  choose z hz hzx using fun n => hacc _ (hU n)
  have htend : Tendsto z atTop (𝓝 x) := by
    by_contra hnt
    obtain ⟨s, hs, hfreq⟩ := not_tendsto_iff_exists_frequently_notMem.1 hnt
    obtain ⟨ψ, hψ, hψs⟩ := extraction_of_frequently_atTop hfreq
    obtain ⟨a, haK, ha⟩ :=
      hK.seq_clusterPt (z ∘ ψ) (Eventually.of_forall fun n => (hz (ψ n)).2)
    rw [mapClusterPt_iff_frequently] at ha
    by_cases hax : a = x
    · subst hax
      obtain ⟨n, hn⟩ := (ha s hs).exists
      exact hψs n hn
    · have ha' : a ∈ range y := hy ▸ ⟨haK, hax⟩
      obtain ⟨k, rfl⟩ := ha'
      obtain ⟨n, hnW, hkn⟩ :=
        ((ha (W k) ((hWo k).mem_nhds (hyW k))).and_eventually (eventually_ge_atTop k)).exists
      have hnV : z (ψ n) ∈ V k := (hz (ψ n)).1 k (hkn.trans (hψ.id_le n))
      exact Set.disjoint_left.1 (hVW k) hnV hnW
  obtain ⟨n, hn⟩ := (hseq z x htend).exists
  exact hzx n hn

end General

variable {I : Type} [LinearOrder I]

/-- A finitely supported `x : I →₀ ℤ` has *positive top coordinate* if some coordinate `x m` is
positive and every coordinate above `m` vanishes. -/
def PosTop (x : I →₀ ℤ) : Prop :=
  ∃ m, 0 < x m ∧ ∀ k, m < k → x k = 0

/-- Positive top coordinates are preserved by addition. -/
theorem PosTop.add {x y : I →₀ ℤ} (hx : PosTop x) (hy : PosTop y) : PosTop (x + y) := by
  obtain ⟨m, hm, hmz⟩ := hx
  obtain ⟨m', hm', hm'z⟩ := hy
  rcases lt_trichotomy m m' with h | rfl | h
  · exact ⟨m', by simp [hmz m' h, hm'], fun k hk => by simp [hmz k (h.trans hk), hm'z k hk]⟩
  · exact ⟨m, by simp only [Finsupp.add_apply]; omega,
      fun k hk => by simp [hmz k hk, hm'z k hk]⟩
  · exact ⟨m, by simp [hm'z m h, hm], fun k hk => by simp [hmz k hk, hm'z k (h.trans hk)]⟩

/-- If `x` has positive top coordinate at `m`, every nonzero coordinate of `x` is at most `m`. -/
theorem le_of_posTop {x : I →₀ ℤ} {m k : I} (hm : ∀ k, m < k → x k = 0) (hk : x k ≠ 0) :
    k ≤ m :=
  le_of_not_gt fun h => hk (hm k h)

/-- A positive multiple of a basis vector has positive top coordinate. -/
theorem posTop_single (i : I) {n : ℤ} (hn : 0 < n) : PosTop (Finsupp.single i n) :=
  ⟨i, by simp [hn], fun k hk => by simp [hk.ne]⟩

variable (I) in
/-- The positive cone `T` in `I →₀ ℤ`: zero and the elements with positive top coordinate. It is
the negative of Banakh and Ravsky's cone. -/
def coneT : AddSubmonoid (I →₀ ℤ) where
  carrier := {x | x = 0 ∨ PosTop x}
  zero_mem' := Or.inl rfl
  add_mem' := by
    rintro x y (rfl | hx) (rfl | hy)
    · exact Or.inl (add_zero 0)
    · exact Or.inr (by simpa using hy)
    · exact Or.inr (by simpa using hx)
    · exact Or.inr (hx.add hy)

/-- Membership in the positive cone. -/
theorem mem_coneT {x : I →₀ ℤ} : x ∈ coneT I ↔ x = 0 ∨ PosTop x := Iff.rfl

/-- A nonnegative multiple of a basis vector lies in the positive cone. -/
theorem single_mem_coneT (i : I) {n : ℤ} (hn : 0 ≤ n) : Finsupp.single i n ∈ coneT I := by
  rcases hn.eq_or_lt with rfl | hn
  · exact Or.inl (Finsupp.single_zero i)
  · exact Or.inr (posTop_single i hn)

/-- If `x, y ∈ T` and `x + y = e_{i₀}`, then every coordinate in the support of `x` is at most
`i₀`. -/
theorem le_of_mem_support_of_add_eq_single {x y : I →₀ ℤ} (hx : x ∈ coneT I) (hy : y ∈ coneT I)
    {i₀ : I} (hxy : x + y = Finsupp.single i₀ 1) : ∀ k ∈ x.support, k ≤ i₀ := by
  intro k hk
  rw [Finsupp.mem_support_iff] at hk
  by_contra hle
  have hlt := lt_of_not_ge hle
  have hval : ∀ m, i₀ < m → x m + y m = 0 := fun m hm => by
    have h := DFunLike.congr_fun hxy m
    simpa [Finsupp.single_apply, hm.ne] using h
  rcases hx with rfl | ⟨m, hm, hmz⟩
  · exact hk rfl
  have hkm := le_of_posTop hmz hk
  have hym : y m = -x m := by have := hval m (hlt.trans_le hkm); omega
  rcases hy with rfl | ⟨m', hm', hm'z⟩
  · simp at hym; omega
  have hmm' : m ≤ m' := le_of_posTop hm'z (by omega)
  rcases hmm'.eq_or_lt with rfl | hlt'
  · omega
  · have := hval m' ((hlt.trans_le hkm).trans hlt')
    rw [hmz m' hlt'] at this
    omega

/-- The elements of `I →₀ ℤ` supported below `i₀` form a countable set when `Iic i₀` is
countable. -/
theorem countable_setOf_support_le {i₀ : I} (h : (Iic i₀).Countable) :
    {z : I →₀ ℤ | ∀ k ∈ z.support, k ≤ i₀}.Countable := by
  have := h.to_subtype
  refine (mapsTo_univ (fun z : I →₀ ℤ => z.subtypeDomain (· ∈ Iic i₀)) _).countable_of_injOn
    ?_ countable_univ
  intro z hz w hw hzw
  ext k
  by_cases hk : k ≤ i₀
  · simpa using DFunLike.congr_fun hzw ⟨k, hk⟩
  · rw [Finsupp.notMem_support_iff.1 fun h => hk (hz k h),
      Finsupp.notMem_support_iff.1 fun h => hk (hw k h)]

section Topology

variable [TopologicalSpace (I →₀ ℤ)]

/-- Given ordered free-ultrafilter limits of injective sequences, the cone `T` is a countably
compact subset of `I →₀ ℤ`. -/
theorem isCountablyCompact_coneT [T1Space (I →₀ ℤ)]
    (hlim : ∀ s : ℕ → I →₀ ℤ, Function.Injective s →
      ∃ (φ : ℕ → ℕ) (p : Ultrafilter ℕ) (i : I),
        StrictMono φ ∧ (p : Filter ℕ) ≤ cofinite ∧
          Tendsto (s ∘ φ) p (𝓝 (Finsupp.single i 1)) ∧
          ∀ n, ∀ j ∈ (s n).support, j < i) :
    IsCountablyCompact (coneT I : Set (I →₀ ℤ)) := by
  rw [isCountablyCompact_iff_infinite_subset_has_accPt]
  intro B hB hinf
  let f := hinf.natEmbedding B
  let s : ℕ → I →₀ ℤ := fun n => (f n : I →₀ ℤ)
  have hs : Function.Injective s := Subtype.val_injective.comp f.injective
  obtain ⟨φ, p, i, -, -, hT, hsupp⟩ := hlim s hs
  refine ⟨Finsupp.single i 1, single_mem_coneT i zero_le_one, accPt_iff_nhds.2 fun U hU => ?_⟩
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (hT hU)
  refine ⟨s (φ n), ⟨hn, (f (φ n)).property⟩, fun h => lt_irrefl i (hsupp (φ n) i ?_)⟩
  simp [h]

/-- Given ordered free-ultrafilter limits of injective sequences, the cone `T` is a countably
compact space. -/
theorem countablyCompactSpace_coneT [T1Space (I →₀ ℤ)]
    (hlim : ∀ s : ℕ → I →₀ ℤ, Function.Injective s →
      ∃ (φ : ℕ → ℕ) (p : Ultrafilter ℕ) (i : I),
        StrictMono φ ∧ (p : Filter ℕ) ≤ cofinite ∧
          Tendsto (s ∘ φ) p (𝓝 (Finsupp.single i 1)) ∧
          ∀ n, ∀ j ∈ (s n).support, j < i) :
    CountablyCompactSpace (coneT I) :=
  isCountablyCompact_iff_countablyCompactSpace.1 (isCountablyCompact_coneT hlim)

/-- If addition is continuous on `I →₀ ℤ`, the space is Hausdorff, convergent sequences are
eventually constant, and some `i₀` has a strict predecessor and countably many elements below
it, then `T × T` is not countably compact. -/
theorem not_countablyCompactSpace_coneT_prod [ContinuousAdd (I →₀ ℤ)] [T2Space (I →₀ ℤ)]
    (hseq : ∀ (s : ℕ → I →₀ ℤ) (x : I →₀ ℤ), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    (hI : ∃ j i₀ : I, j < i₀ ∧ (Iic i₀).Countable) :
    ¬ CountablyCompactSpace (coneT I × coneT I) := by
  intro hcc
  obtain ⟨j, i₀, hj, hc⟩ := hI
  let A : Set (coneT I × coneT I) := {q | (q.1 : I →₀ ℤ) + (q.2 : I →₀ ℤ) = Finsupp.single i₀ 1}
  have hcont₁ : Continuous fun q : coneT I × coneT I => (q.1 : I →₀ ℤ) :=
    continuous_induced_dom.comp continuous_fst
  have hcont₂ : Continuous fun q : coneT I × coneT I => (q.2 : I →₀ ℤ) :=
    continuous_induced_dom.comp continuous_snd
  have hA : IsClosed A := isClosed_eq (hcont₁.add hcont₂) continuous_const
  have hAcc : IsCountablyCompact A :=
    hcc.isCountablyCompact_univ.of_isClosed_subset hA (subset_univ _)
  have hBcc := hAcc.image hcont₁
  have hBc : ((fun q : coneT I × coneT I => (q.1 : I →₀ ℤ)) '' A).Countable :=
    (countable_setOf_support_le hc).mono (by
      rintro _ ⟨q, hq, rfl⟩
      exact le_of_mem_support_of_add_eq_single q.1.property q.2.property hq)
  have hinj : Function.Injective fun n : ℕ => Finsupp.single j (n : ℤ) := fun a b h => by
    simpa using DFunLike.congr_fun h j
  have hsub : range (fun n : ℕ => Finsupp.single j (n : ℤ)) ⊆
      (fun q : coneT I × coneT I => (q.1 : I →₀ ℤ)) '' A := by
    rintro _ ⟨n, rfl⟩
    have hmem : Finsupp.single i₀ 1 - Finsupp.single j (n : ℤ) ∈ coneT I :=
      Or.inr ⟨i₀, by simp [hj.ne],
        fun k hk => by simp [hk.ne, (hj.trans hk).ne]⟩
    exact ⟨(⟨_, single_mem_coneT j (Int.natCast_nonneg n)⟩, ⟨_, hmem⟩),
      add_sub_cancel _ _, rfl⟩
  exact (infinite_range_of_injective hinj).mono hsub
    (finite_of_countable_of_isCountablyCompact hseq hBcc hBc)

end Topology

open OpenProblems.ArhangelskiiTkachenkoGroups1 in
/-- Given an ordered limit topology on `I →₀ ℤ`, where some `i₀ : I` has a strict predecessor and
only countably many elements below it, the positive cone `T` (written multiplicatively) is a
regular `T₁` countably compact cancellative topological semigroup whose square is not countably
compact. This answers Problem 2.5.3 of Arhangel'skii and Tkachenko positively given such a
topology. -/
theorem OrderedLimitTopology.at253 (L : OrderedLimitTopology I)
    (hI : ∃ j i₀ : I, j < i₀ ∧ (Iic i₀).Countable) :
    At253ZfcRegularCountablyCompactCancelSemigroupNonCcSquare := by
  let := L.topology
  have := L.isTopologicalAddGroup
  have := L.t2Space
  refine ⟨Multiplicative (coneT I), inferInstance, inferInstanceAs (TopologicalSpace (coneT I)),
    ⟨?_, fun a b c h => mul_left_cancel h, fun a b c h => mul_right_cancel h⟩,
    inferInstanceAs (RegularSpace (coneT I)), inferInstanceAs (T1Space (coneT I)),
    countablyCompactSpace_coneT L.limit,
    not_countablyCompactSpace_coneT_prod L.eventually_eq hI⟩
  exact (continuous_add : Continuous fun p : coneT I × coneT I => p.1 + p.2)

end TopologyByExample.Wallace
