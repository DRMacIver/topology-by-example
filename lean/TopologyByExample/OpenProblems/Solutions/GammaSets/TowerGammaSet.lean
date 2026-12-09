/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.GammaSets.CantorInterval
public import TopologyByExample.OpenProblems.Solutions.GammaSets.SparseTower

/-!
# `T ∪ [ℕ]^{<ω}` is a `γ`-set for a sparse tower `T` of length `ω₁`

Orenshtein and Tsaban (Theorem 3.6) prove that for an unbounded tower `T` of cardinality `𝔭`,
the set `T ∪ [ℕ]^{<ω}` of the Cantor space is a `γ`-set. We formalize their proof in the case
where the tower is indexed by an `ω₁`-like well order (`IsOmegaOneLike`), as happens under CH; the
tower is a sparse tower in the sense of `TopologyByExample.SparseTower.IsSparseTower`, which is the
consequence of unboundedness that the proof uses (their Lemma 3.1).

The argument: given an open `ω`-cover, pass to a countable one and extend its members to open
sets `V j` of the Cantor space. Build recursively indices `α 0 < α 1 < ⋯`, interval partitions
`m k` and selections `j k` from the interval lemma applied to the countable initial pieces
`X_{α k}`, choosing `α (k + 1)` so that `x (α (k + 1))` misses the intervals `(m k n, m k (n + 1))`
for `n` in an infinite set `D k`. Let `α` be the least strict upper bound of the `α k`. Jordan's
thinning lemma (Orenshtein–Tsaban, Lemma 2.9) applied to the rows `n ∈ D k` gives infinite sets
of good indices; choosing in row `k` an index `n k` whose interval starts beyond the finitely many
points of `x α ∖ x (α (k + 1))`, the sets `V (j k (n k))` form a `γ`-cover: points of the pieces
`X_{α k}` are handled by the thinning, and the remaining points `x β` (`β ≥ α`) vanish on the
chosen intervals for all large `k`.

Departures from the published proof. The tower is a sparse tower indexed by an `ω₁`-like order
rather than an unbounded tower of length `𝔟 = 𝔭`, so the initial pieces are countable and the
interval lemma is used in its countable form (`exists_interval_selection`). The bookkeeping of
the rows also differs slightly: row `k` of the thinning consists of the sets chosen at stage `k`
with indices in `D k` (the intervals of stage `k` that `x (α (k + 1))` misses), and the index
`n k` is chosen in the thinned part of that same row.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Theorem 3.6 and Lemmas 2.9, 3.1, 3.7.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologyByExample.SparseTower

namespace TopologyByExample.SelectionPrinciples

variable {ι : Type} [LinearOrder ι]

/-- The set `T ∪ [ℕ]^{<ω}` of the Cantor space, for the tower `T = range x`. -/
noncomputable def towerSet (x : ι → Set ℕ) : Set (ℕ → Bool) :=
  indicatorBool '' ({s | s.Finite} ∪ range x)

/-- The initial piece `{x β | β < i} ∪ [ℕ]^{<ω}`. -/
noncomputable def towerSeg (x : ι → Set ℕ) (i : ι) : Set (ℕ → Bool) :=
  indicatorBool '' ({s | s.Finite} ∪ x '' Iio i)

/-- The finite subsets of `ℕ` form a countable family. -/
theorem countable_setOf_finite_nat : {s : Set ℕ | s.Finite}.Countable :=
  (countable_ofPred_finite_subset countable_univ).mono fun s (hs : s.Finite) =>
    show s.Finite ∧ s ⊆ univ from ⟨hs, subset_univ s⟩

/-- Initial pieces are countable in an `ω₁`-like order. -/
theorem towerSeg_countable (hι : IsOmegaOneLike ι) (x : ι → Set ℕ) (i : ι) :
    (towerSeg x i).Countable :=
  (countable_setOf_finite_nat.union ((hι.countable_Iio i).image x)).image _

/-- Initial pieces increase. -/
theorem towerSeg_mono (x : ι → Set ℕ) {i j : ι} (hij : i ≤ j) : towerSeg x i ⊆ towerSeg x j :=
  image_mono (union_subset_union_right _ (image_mono (Iio_subset_Iio hij)))

/-- Initial pieces are contained in the whole set. -/
theorem towerSeg_subset (x : ι → Set ℕ) (i : ι) : towerSeg x i ⊆ towerSet x :=
  image_mono (union_subset_union_right _ (image_subset_range _ _))

/-- Initial pieces contain the indicators of the finite sets. -/
theorem indicatorBool_mem_towerSeg (x : ι → Set ℕ) (i : ι) {s : Set ℕ} (hs : s.Finite) :
    indicatorBool s ∈ towerSeg x i :=
  mem_image_of_mem _ (Or.inl hs)

/-- **Orenshtein–Tsaban, Theorem 3.6** (case of an `ω₁`-like index): for a sparse tower `x`, the
set `T ∪ [ℕ]^{<ω}` of the Cantor space has the property `Ω_Γ`. -/
theorem omegaGamma_towerSet [WellFoundedLT ι] [Nonempty ι] (hι : IsOmegaOneLike ι) {x : ι → Set ℕ}
    (hx : IsSparseTower x) : OmegaGamma (towerSet x) := by
  classical
  intro 𝒰 h𝒰
  obtain ⟨𝒰', h𝒰'sub, h𝒰'c, h𝒰'⟩ := exists_countable_subset_mem_omegaCovers h𝒰
  obtain ⟨V', hV'⟩ := h𝒰'c.exists_eq_range h𝒰'.1.nonempty
  have hV'mem : ∀ j, V' j ∈ 𝒰' := fun j => hV' ▸ mem_range_self j
  choose V hVopen hVeq using fun j => isOpen_induced_iff.1 (h𝒰'.1.isOpen _ (hV'mem j))
  have hω : ∀ F : Finset (ℕ → Bool), ↑F ⊆ towerSet x → ∃ j, ↑F ⊆ V j := by
    intro F hF
    obtain ⟨U, hU, hFU⟩ := h𝒰'.2.finite_subset (F.subtype (· ∈ towerSet x))
    rw [hV'] at hU
    obtain ⟨j, rfl⟩ := hU
    refine ⟨j, fun z hz => ?_⟩
    have : (⟨z, hF hz⟩ : towerSet x) ∈ V' j := hFU (by simpa using hz)
    rw [← hVeq j] at this
    exact this
  -- the interval lemma on each initial piece
  let Good : ι → (ℕ → ℕ) → (ℕ → ℕ) → Prop := fun α m j =>
    StrictMono m ∧ (∀ y ∈ towerSeg x α, ∀ᶠ n in atTop, y ∈ V (j n)) ∧
      ∀ n (z : ℕ → Bool), (∀ t, m n < t → t < m (n + 1) → z t = false) → z ∈ V (j n)
  have hgood : ∀ α, ∃ m j, Good α m j := fun α =>
    exists_interval_selection (towerSeg_countable hι x α)
      (fun _ hs => indicatorBool_mem_towerSeg x α hs) V hVopen
      fun F hF => hω F (hF.trans (towerSeg_subset x α))
  let St := {s : ι × (ℕ → ℕ) × (ℕ → ℕ) // Good s.1 s.2.1 s.2.2}
  have hnext : ∀ s : St, ∃ s' : St, s.val.1 < s'.val.1 ∧
      {n | MissesInterval (x s'.val.1) (s.val.2.1 n) (s.val.2.1 (n + 1))}.Infinite := by
    intro s
    obtain ⟨α', hlt, hD⟩ := hx.exists_sparse s.val.1 s.val.2.1 s.property.1
    obtain ⟨m', j', hg⟩ := hgood α'
    exact ⟨⟨(α', m', j'), hg⟩, hlt, hD⟩
  choose nxt hnxt_lt hnxt_D using hnext
  obtain ⟨m₀, j₀, hg₀⟩ := hgood (Classical.arbitrary ι)
  let stage : ℕ → St := fun k => Nat.rec ⟨(Classical.arbitrary ι, m₀, j₀), hg₀⟩
    (fun _ s => nxt s) k
  have hstage : ∀ k, stage (k + 1) = nxt (stage k) := fun _ => rfl
  let α : ℕ → ι := fun k => (stage k).val.1
  let m : ℕ → ℕ → ℕ := fun k => (stage k).val.2.1
  let j : ℕ → ℕ → ℕ := fun k => (stage k).val.2.2
  have hG : ∀ k, Good (α k) (m k) (j k) := fun k => (stage k).property
  have hαlt : ∀ k, α k < α (k + 1) := fun k => by
    simp only [α, hstage]
    exact hnxt_lt _
  have hαmono : StrictMono α := strictMono_nat_of_lt_succ hαlt
  have hD : ∀ k, {n | MissesInterval (x (α (k + 1))) (m k n) (m k (n + 1))}.Infinite :=
    fun k => by
      simp only [α, hstage]
      exact hnxt_D _
  -- the least strict upper bound of the `α k`
  have hSne : {γ | ∀ k, α k < γ}.Nonempty := by
    obtain ⟨γ, hγ⟩ := hι.exists_gt (range α) (countable_range α)
    exact ⟨γ, fun k => hγ _ (mem_range_self k)⟩
  let αω := wellFounded_lt.min _ hSne
  have hαω : ∀ k, α k < αω := wellFounded_lt.min_mem _ hSne
  -- rows indexed by `D k`
  let d : ∀ k, ℕ ↪ {n | MissesInterval (x (α (k + 1))) (m k n) (m k (n + 1))} := fun k =>
    (hD k).natEmbedding _
  have hdinj : ∀ k, Injective fun i => (d k i : ℕ) := fun k =>
    Subtype.val_injective.comp (d k).injective
  obtain ⟨M, hMinf, hM⟩ := exists_infinite_thinning_of_forall
    (A := fun k => towerSeg x (α k))
    (fun k => isEventualSelectionSet_of_countable (towerSeg_countable hι x (α k)))
    (fun k i => V (j k (d k i))) (fun _ _ => hVopen _) (by
      intro k' a ha k hk
      have ha' : a ∈ towerSeg x (α k) := towerSeg_mono x (hαmono.monotone hk) ha
      have ht : Tendsto (fun i => (d k i : ℕ)) atTop atTop := by
        rw [← Nat.cofinite_eq_atTop]
        exact (hdinj k).tendsto_cofinite
      exact ht.eventually ((hG k).2.1 a ha'))
  -- bounds for the finitely many points of `x αω \ x (α (k + 1))`
  have hfinb : ∀ k, ∃ b, ∀ t ∈ x αω \ x (α (k + 1)), t < b := fun k => by
    obtain ⟨b, hb⟩ := (hx.almostSubset_of_le (hαω (k + 1)).le).bddAbove
    exact ⟨b + 1, fun t ht => Nat.lt_succ_of_le (hb ht)⟩
  choose b hb using hfinb
  have hchoice : ∀ k, ∃ i ∈ M k, k + b k ≤ m k (d k i) := by
    intro k
    have hfin : {i | m k (d k i) < k + b k}.Finite :=
      (finite_Iio (k + b k)).preimage
        (((hG k).1.injective.comp (hdinj k)).injOn)
    obtain ⟨i, hiM, hi⟩ := ((hMinf k).sdiff hfin).nonempty
    exact ⟨i, hiM, not_lt.1 hi⟩
  choose i hiM hib using hchoice
  let W : ℕ → Set (towerSet x) := fun k => V' (j k (d k (i k)))
  have hW : ∀ k, W k ∈ 𝒰' := fun k => hV'mem _
  refine ⟨range W, (range_subset_iff.2 hW).trans h𝒰'sub,
    range_mem_gammaCovers_of_eventually W (fun k => h𝒰'.1.isOpen _ (hW k))
      (fun k h => h𝒰'.1.not_univ (h ▸ hW k)) fun p => ?_⟩
  have hWmem : ∀ k, p.val ∈ V (j k (d k (i k))) → p ∈ W k := fun k h => by
    simp only [W, ← hVeq]
    exact h
  by_cases hseg : ∃ k', p.val ∈ towerSeg x (α k')
  · obtain ⟨k', hk'⟩ := hseg
    filter_upwards [hM k' p.val hk'] with k hk using hWmem k (hk _ (hiM k))
  · push Not at hseg
    obtain ⟨s, hs, hps⟩ := p.property
    rcases hs with hs | ⟨β, rfl⟩
    · exact absurd (hps ▸ indicatorBool_mem_towerSeg x (α 0) hs) (hseg 0)
    have hβ : ∀ k, α k < β := fun k => by
      refine (hαlt k).trans_le (not_lt.1 fun h => hseg (k + 1) ?_)
      rw [← hps]
      exact mem_image_of_mem _ (Or.inr (mem_image_of_mem _ h))
    have hαωβ : αω ≤ β := not_lt.1 (wellFounded_lt.not_lt_min _ hβ)
    obtain ⟨c, hc⟩ := (hx.almostSubset_of_le hαωβ).bddAbove
    filter_upwards [eventually_gt_atTop c] with k hk
    refine hWmem k ((hG k).2.2 _ _ fun t ht1 ht2 => ?_)
    rw [← hps]
    cases hxt : indicatorBool (x β) t
    · rfl
    · exfalso
      rw [indicatorBool_apply] at hxt
      have htb := hib k
      have htω : t ∈ x αω := by
        by_contra h
        have := hc ⟨hxt, h⟩
        omega
      have htk : t ∈ x (α (k + 1)) := by
        by_contra h
        have := hb k t ⟨htω, h⟩
        omega
      exact (d k (i k)).property t htk ⟨ht1, ht2⟩

end TopologyByExample.SelectionPrinciples
