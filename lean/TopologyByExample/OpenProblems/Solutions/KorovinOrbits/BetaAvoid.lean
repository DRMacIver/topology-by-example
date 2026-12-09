/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.NovakAccumulation

/-!
# Cluster points of sequences in `(βℕ)^ℕ` avoiding a small set

Let `s : ℕ → (ℕ → βℕ)` be a sequence in the countable power of `βℕ` and let `D ⊆ βℕ` have
cardinality less than `2 ^ 𝔠`. We show that `s` has a cluster point `x` (along the cofinite
filter) such that every coordinate `x n` either is one of the values `s k n` or lies outside `D`.

The proof refines the index set coordinate by coordinate: for each coordinate `n` an infinite set
`J_n` of indices is chosen, decreasing in `n`, on which `k ↦ s k n` is either constant or has
pairwise disjoint supports. A pseudo-intersection `K` of the `J_n` carries `2 ^ 𝔠` free
ultrafilters `u`, and each gives the cluster point `x^u` with `x^u n` the `u`-limit of
`k ↦ s k n`. On a constant coordinate `x^u n` is the constant value; on a disjointly supported
coordinate `u ↦ x^u n` is injective, so fewer than `2 ^ 𝔠` of the `u` send some coordinate into
`D` off the values of the sequence.

This is an ultrafilter-limit variant of Lemma 4 of C. Hernández and M. Tkachenko, *Three
examples of pseudocompact quasitopological groups*, Topology Appl. 153 (2006) 3615–3620, which
states that if `Y ⊆ βω ∖ ω` has cardinality at most `𝔠`, then `(βω ∖ Y)^ω` is countably compact.
The formulation and proof here are our own; the result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology
open TopologyByExample.NovakUltrafilterEmbedding TopologyByExample.NovakAccumulation

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

namespace BetaAvoid

/-- A sequence of ultrafilters is *tame* on an index set `J` if it is constant on `J` or has
pairwise disjoint supports there. -/
def Tame (t : ℕ → Ultrafilter ℕ) (J : Set ℕ) : Prop :=
  (∃ c, ∀ k ∈ J, t k = c) ∨
    ∃ A : ℕ → Set ℕ, (∀ k ∈ J, A k ∈ t k) ∧ Pairwise (fun k l ↦ Disjoint (A k) (A l))

/-- Every infinite index set contains an infinite index set on which a given sequence of
ultrafilters is tame. -/
theorem exists_tame (t : ℕ → Ultrafilter ℕ) {I : Set ℕ} (hI : I.Infinite) :
    ∃ J ⊆ I, J.Infinite ∧ Tame t J := by
  classical
  by_cases h : ∃ c, {k | k ∈ I ∧ t k = c}.Infinite
  · obtain ⟨c, hc⟩ := h
    exact ⟨{k | k ∈ I ∧ t k = c}, fun k hk ↦ hk.1, hc, Or.inl ⟨c, fun k hk ↦ hk.2⟩⟩
  push Not at h
  have himg : (t '' I).Infinite := by
    intro hfin
    apply hI
    refine (hfin.biUnion fun c _ ↦ h c).subset ?_
    intro k hk
    exact mem_biUnion (mem_image_of_mem t hk) ⟨hk, rfl⟩
  obtain ⟨p, A, hpS, hpA, hA⟩ := NovakDisjointSupports.exists_disjoint_supports himg
  choose g hgI hg using hpS
  have hp : Function.Injective p := by
    intro a b hab
    by_contra hne
    have hb : A b ∈ p a := by rw [hab]; exact hpA b
    have he := inter_mem (hpA a) hb
    rw [(hA hne).eq_bot] at he
    exact Ultrafilter.empty_notMem he
  have hgi : Function.Injective g := by
    intro a b hab
    apply hp
    rw [← hg a, ← hg b, hab]
  refine ⟨range g, ?_, infinite_range_of_injective hgi, Or.inr ⟨fun k ↦ ⋃ m, ⋃ (_ : g m = k), A m,
    ?_, ?_⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact hgI n
  · rintro _ ⟨m, rfl⟩
    rw [hg m]
    exact mem_of_superset (hpA m) (subset_iUnion₂_of_subset m rfl subset_rfl)
  · intro k l hkl
    simp only [disjoint_iUnion_left, disjoint_iUnion_right]
    intro m hm m' hm'
    apply hA
    rintro rfl
    exact hkl (hm'.symm.trans hm)

/-- One refinement step: an infinite subset of `I` on which `t` is tame. -/
def step (t : ℕ → Ultrafilter ℕ) (I : {I : Set ℕ // I.Infinite}) : {J : Set ℕ // J.Infinite} :=
  ⟨Classical.choose (exists_tame t I.property),
    (Classical.choose_spec (exists_tame t I.property)).2.1⟩

/-- The refinement step stays inside the given set. -/
theorem step_subset (t : ℕ → Ultrafilter ℕ) (I : {I : Set ℕ // I.Infinite}) :
    (step t I).val ⊆ I.val :=
  (Classical.choose_spec (exists_tame t I.property)).1

/-- The sequence is tame on the refinement. -/
theorem step_tame (t : ℕ → Ultrafilter ℕ) (I : {I : Set ℕ // I.Infinite}) :
    Tame t (step t I).val :=
  (Classical.choose_spec (exists_tame t I.property)).2.2

/-- The decreasing chain of index sets: the `n`-th handles coordinate `n`. -/
def chain (s : ℕ → ℕ → Ultrafilter ℕ) : ℕ → {J : Set ℕ // J.Infinite}
  | 0 => step (fun k ↦ s k 0) ⟨univ, infinite_univ⟩
  | n + 1 => step (fun k ↦ s k (n + 1)) (chain s n)

/-- Coordinate `n` is tame on the `n`-th index set. -/
theorem chain_tame (s : ℕ → ℕ → Ultrafilter ℕ) (n : ℕ) :
    Tame (fun k ↦ s k n) (chain s n).val := by
  cases n <;> exact step_tame _ _

/-- The index sets decrease. -/
theorem chain_antitone (s : ℕ → ℕ → Ultrafilter ℕ) : Antitone (fun n ↦ (chain s n).val) :=
  antitone_nat_of_succ_le fun _ ↦ step_subset _ _

/-- A strictly increasing selection with `pick s n ∈ chain s n`. -/
def pick (s : ℕ → ℕ → Ultrafilter ℕ) : ℕ → ℕ
  | 0 => (chain s 0).property.nonempty.some
  | n + 1 => Classical.choose ((chain s (n + 1)).property.exists_gt (pick s n))

/-- The `n`-th selected index lies in the `n`-th index set. -/
theorem pick_mem (s : ℕ → ℕ → Ultrafilter ℕ) (n : ℕ) : pick s n ∈ (chain s n).val := by
  cases n with
  | zero => exact (chain s 0).property.nonempty.some_mem
  | succ n => exact (Classical.choose_spec ((chain s (n + 1)).property.exists_gt (pick s n))).1

/-- The selection is strictly increasing. -/
theorem pick_strictMono (s : ℕ → ℕ → Ultrafilter ℕ) : StrictMono (pick s) :=
  strictMono_nat_of_lt_succ fun n ↦
    (Classical.choose_spec ((chain s (n + 1)).property.exists_gt (pick s n))).2

/-- Every free ultrafilter containing the range of `pick s` contains every `chain s n`. -/
theorem chain_mem (s : ℕ → ℕ → Ultrafilter ℕ) {u : Ultrafilter ℕ}
    (hK : range (pick s) ∈ u) (hu : (u : Filter ℕ) ≤ cofinite) (n : ℕ) :
    (chain s n).val ∈ u := by
  have hfin : (range (pick s) \ (chain s n).val).Finite := by
    refine ((finite_Iio n).image (pick s)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hmn
    exact hm (chain_antitone s (not_lt.mp hmn) (pick_mem s m))
  have hc : (range (pick s) \ (chain s n).val)ᶜ ∈ u := hu hfin.compl_mem_cofinite
  refine mem_of_superset (inter_mem hK hc) ?_
  rintro k ⟨hk, hk'⟩
  by_contra hkn
  exact hk' ⟨hk, hkn⟩

/-- The `u`-limit of a sequence in `(βℕ)^ℕ` is a cluster point along `atTop` when `u` is free. -/
theorem mapClusterPt_extension (s : ℕ → ℕ → Ultrafilter ℕ) {u : Ultrafilter ℕ}
    (hu : (u : Filter ℕ) ≤ cofinite) :
    MapClusterPt (fun n ↦ extension (fun k ↦ s k n) u) atTop s := by
  have ht : Tendsto s u (𝓝 fun n ↦ extension (fun k ↦ s k n) u) := by
    refine tendsto_pi_nhds.2 fun n ↦ ?_
    have h := ((continuous_extension (fun k ↦ s k n)).tendsto u).comp
      (Ultrafilter.tendsto_pure_self u)
    have he : (extension (fun k ↦ s k n) ∘ pure) = fun k ↦ s k n :=
      funext (extension_pure _)
    rwa [he] at h
  exact ClusterPt.mono ht.mapClusterPt (map_mono (hu.trans Nat.cofinite_eq_atTop.le))

end BetaAvoid

open BetaAvoid in
/-- A sequence in `(βℕ)^ℕ` has a cluster point each of whose coordinates is a value of the
sequence in that coordinate or avoids a prescribed set of fewer than `2 ^ 𝔠` points. -/
theorem exists_mapClusterPt_avoiding (s : ℕ → ℕ → Ultrafilter ℕ) (D : Set (Ultrafilter ℕ))
    (hD : Cardinal.mk D < 2 ^ Cardinal.continuum) :
    ∃ x : ℕ → Ultrafilter ℕ, MapClusterPt x atTop s ∧
      ∀ n, x n ∈ Set.range (fun k ↦ s k n) ∨ x n ∉ D := by
  classical
  set K := range (pick s)
  set U : Set (Ultrafilter ℕ) := {u | K ∈ u} \ principals
  have hfree : ∀ u ∈ U, (u : Filter ℕ) ≤ cofinite := by
    intro u hu
    rcases u.le_cofinite_or_eq_pure with h | ⟨a, rfl⟩
    · exact h
    · exact absurd ⟨a, rfl⟩ hu.2
  have hJ : ∀ u ∈ U, ∀ n, (chain s n).val ∈ u := fun u hu ↦ chain_mem s hu.1 (hfree u hu)
  -- `U` has the full cardinality
  have hU : #U = κ := by
    have hi : {u : Ultrafilter ℕ | K ∈ u}.Infinite := by
      refine ((infinite_range_of_injective (pick_strictMono s).injective).image
        Ultrafilter.pure_injective.injOn).mono ?_
      rintro _ ⟨k, hk, rfl⟩
      exact Ultrafilter.mem_pure.2 hk
    have hc := NovakDisjointSupports.cardinal_infinite_closed (ultrafilter_isClosed_basic K) hi
    have hs : #principals < #{u : Ultrafilter ℕ | K ∈ u} := by
      rw [hc]
      exact (le_aleph0_iff_set_countable.mpr principals_countable).trans_lt aleph0_lt_kappa
    exact (mk_sdiff_eq_left hi hs).trans hc
  -- the bad ultrafilters for coordinate `n`
  let x : Ultrafilter ℕ → ℕ → Ultrafilter ℕ := fun u n ↦ extension (fun k ↦ s k n) u
  let Bad : ℕ → Set (Ultrafilter ℕ) := fun n ↦
    {u | u ∈ U ∧ x u n ∉ range (fun k ↦ s k n) ∧ x u n ∈ D}
  have hinj : ∀ n, ∀ u ∈ Bad n, ∀ v ∈ Bad n, x u n = x v n → u = v := by
    intro n u hu v hv huv
    rcases chain_tame s n with ⟨c, hc⟩ | ⟨A, hAmem, hA⟩
    · -- constant coordinate: `x u n` is the constant value, a value of the sequence
      exfalso
      have hxc : x u n = c := Ultrafilter.eq_of_le fun B hB ↦ by
        refine (mem_extension _ _ _).2 (mem_of_superset (hJ u hu.1 n) fun k hk ↦ ?_)
        change B ∈ s k n
        rw [show s k n = c from hc k hk]
        exact hB
      exact hu.2.1 ⟨pick s n, (hc _ (pick_mem s n)).trans hxc.symm⟩
    · -- disjointly supported coordinate: the limit determines the ultrafilter
      by_contra hne
      obtain ⟨W, hWu, hWv⟩ : ∃ W, W ∈ u ∧ W ∉ v := by
        by_contra! hall
        apply hne
        ext W
        refine ⟨hall W, fun hW ↦ ?_⟩
        by_contra hWu
        exact (Ultrafilter.compl_mem_iff_notMem.mp (hall _
          (Ultrafilter.compl_mem_iff_notMem.mpr hWu))) hW
      set J := (chain s n).val
      set B := ⋃ k ∈ W ∩ J, A k
      have key : ∀ k ∈ J, B ∈ s k n → k ∈ W ∩ J := by
        intro k hk hB
        by_contra hkW
        have hd : Disjoint (A k) B := by
          refine disjoint_iUnion₂_right.2 fun l hl ↦ hA ?_
          rintro rfl
          exact hkW hl
        have he := inter_mem (hAmem k hk) hB
        rw [hd.eq_bot] at he
        exact Ultrafilter.empty_notMem he
      have hBu : B ∈ x u n := by
        rw [mem_extension]
        refine mem_of_superset (inter_mem hWu (hJ u hu.1 n)) fun k hk ↦ ?_
        exact mem_of_superset (hAmem k hk.2) (subset_iUnion₂_of_subset k hk subset_rfl)
      rw [huv, mem_extension] at hBu
      refine hWv (mem_of_superset (inter_mem hBu (hJ v hv.1 n)) ?_)
      rintro k ⟨hk, hkJ⟩
      exact (key k hkJ hk).1
  have hBad : ∀ n, #(Bad n) ≤ #D := by
    intro n
    refine mk_le_of_injective (f := fun u : Bad n ↦ (⟨x u n, u.property.2.2⟩ : D)) ?_
    intro u v huv
    exact Subtype.ext (hinj n u u.property v v.property (congrArg Subtype.val huv))
  have hsmall : #(⋃ n, Bad n) < κ := by
    refine (mk_iUnion_le Bad).trans_lt ?_
    rw [mk_nat]
    exact mul_lt_of_lt aleph0_lt_kappa.le aleph0_lt_kappa
      ((ciSup_le' hBad).trans_lt hD)
  obtain ⟨u, hu, hgood⟩ : ∃ u ∈ U, ∀ n, u ∉ Bad n := by
    by_contra! h
    have hsub : U ⊆ ⋃ n, Bad n := fun u hu ↦ by
      obtain ⟨n, hn⟩ := h u hu
      exact mem_iUnion.2 ⟨n, hn⟩
    exact (mk_le_mk_of_subset hsub).not_gt (hU ▸ hsmall)
  refine ⟨x u, mapClusterPt_extension s (hfree u hu), fun n ↦ ?_⟩
  by_contra! h
  exact hgood n ⟨hu, h.1, h.2⟩

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits
