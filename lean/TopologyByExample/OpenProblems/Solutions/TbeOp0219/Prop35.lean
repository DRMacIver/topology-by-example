/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0219.Lemma49
public import TopologyByExample.OpenProblems.Solutions.TbeOp0219.Lemma410
public import Mathlib.Algebra.Order.Floor.Ring

/-!
# Patrakeev's Proposition 3.5

Let `N` be a neighbourhood assignment on `ℕ → ℝₗ`, and `P` a closed `{0, …, n-1}`-broom satisfying
the reverse induction hypothesis. Then for every `m`, every `A ⊆ {0, …, m-1}` and every closed
`({0, …, m-1} \ A)`-broom `R ⊆ P`, some closed discrete `D ⊆ R` has `N`-neighbourhoods covering
every `r ∈ R` with `box r m ⊆ N r` (`prop_3_5`).

The proof is the paper's induction on `|A|`. For `A ∩ {0, …, n-1} ≠ ∅` we pass to `A \ n`. For
`A ∩ {0, …, n-1} = ∅` the paper covers its bounded space by finitely many cubes; here the space
is all of `ℕ → ℝₗ`, and we use instead the partition into the grid cubes of side `2⁻ᵐ` on the
coordinates in `A`. These cubes are open, so a union of closed discrete subsets of distinct grid
cubes is closed discrete, which replaces the finiteness of the cover. In each cube Lemma 4.9 and
then Lemma 4.10 apply.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Proposition 3.5 and its proof
  in Section 4. Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

section Grid

attribute [local instance] Archimedean.floorRing

/-- The index of the grid cube of side `2⁻ᵐ` containing `p`, normalised to `0` off `A`. -/
def gridIdx (A : Finset ℕ) (m : ℕ) (p : SPow) : ℕ → ℤ :=
  fun i => if i ∈ A then ⌊p i / side m⌋ else 0

/-- The grid cube containing `p`. -/
def gridCube (A : Finset ℕ) (m : ℕ) (p : SPow) : Cube :=
  ⟨A, m, fun i => (gridIdx A m p i : ℝₗ) * side m⟩

theorem mem_gridCube (A : Finset ℕ) (m : ℕ) (p : SPow) : p ∈ (gridCube A m p).Z := by
  intro i hi
  have hi' : i ∈ A := hi
  simp only [gridCube, gridIdx, hi', ite_true]
  have hs := side_pos m
  refine ⟨?_, ?_⟩
  · have := Int.floor_le (p i / side m)
    rwa [le_div_iff₀ hs] at this
  · have := Int.lt_floor_add_one (p i / side m)
    rw [div_lt_iff₀ hs] at this
    linarith

theorem gridCube_eq_of_mem {A : Finset ℕ} {m : ℕ} {p y : SPow} (hy : y ∈ (gridCube A m p).Z) :
    gridCube A m y = gridCube A m p := by
  have hidx : gridIdx A m y = gridIdx A m p := by
    funext i
    by_cases hi : i ∈ A
    · have h := hy i hi
      simp only [gridCube, gridIdx, hi, ite_true] at h
      simp only [gridIdx, hi, ite_true]
      have hs := side_pos m
      rw [Int.floor_eq_iff, le_div_iff₀ hs, div_lt_iff₀ hs]
      constructor
      · exact h.1
      · linarith [h.2]
    · simp [gridIdx, hi]
  simp only [gridCube, hidx]

end Grid

/-- **Patrakeev's Proposition 3.5.** -/
theorem prop_3_5 {N : SPow → Set SPow} (hN : IsNA N) {n : ℕ} {P : Set SPow} (hP : IsClosed P)
    (hPb : IsBroom (Iio n) P) (hRIH : RIH N n P) (l : ℕ) : Star N P l := by
  classical
  induction l using Nat.strong_induction_on with
  | _ l hIH =>
  intro m A hcard hAm R hRP hR hRb
  rcases Nat.eq_zero_or_pos l with rfl | hl
  · -- Case 1: `A = ∅`
    have hA : A = ∅ := Finset.card_eq_zero.1 hcard
    subst hA
    by_cases hex : ∃ r₀ ∈ R, box r₀ m ⊆ N r₀
    · obtain ⟨r₀, hr₀, hr₀N⟩ := hex
      refine ⟨{r₀}, singleton_subset_iff.2 hr₀, isClosedDiscrete_singleton r₀, fun r hr _ => ?_⟩
      refine mem_iUnion₂.2 ⟨r₀, rfl, hr₀N fun i hi => ?_⟩
      rw [hRb r hr r₀ hr₀ i ⟨hi, Finset.notMem_empty i⟩]
      exact ⟨le_rfl, lt_add_of_pos_right _ (side_pos m)⟩
    · push Not at hex
      exact ⟨∅, empty_subset _, isClosedDiscrete_empty, fun r hr hrN => absurd hrN (hex r hr)⟩
  by_cases hAn : ∃ i ∈ A, i < n
  · -- Case 2.1: `A` meets `{0, …, n-1}`
    let B := A.filter fun i => n ≤ i
    have hBA : B ⊂ A := by
      refine Finset.ssubset_iff_subset_ne.2 ⟨Finset.filter_subset _ _, fun he => ?_⟩
      obtain ⟨i, hi, hin⟩ := hAn
      have : i ∈ B := he ▸ hi
      exact absurd (Finset.mem_filter.1 this).2 (not_le.2 hin)
    have hRb' : IsBroom {i | i < m ∧ i ∉ B} R := by
      intro p hp q hq i ⟨hi, hiB⟩
      by_cases hiA : i ∈ A
      · have : i < n := by
          by_contra h; exact hiB (Finset.mem_filter.2 ⟨hiA, not_lt.1 h⟩)
        exact hPb p (hRP hp) q (hRP hq) i this
      · exact hRb p hp q hq i ⟨hi, hiA⟩
    exact hIH _ (hcard ▸ Finset.card_lt_card hBA) m B rfl
      (fun i hi => hAm i (Finset.mem_filter.1 hi).1) R hRP hR hRb'
  -- Case 2.2: `A` misses `{0, …, n-1}`
  push Not at hAn
  obtain ⟨i₀, hi₀⟩ : A.Nonempty := Finset.card_pos.1 (hcard ▸ hl)
  have hnm : n < m := lt_of_le_of_lt (hAn i₀ hi₀) (hAm i₀ hi₀)
  let TK : Cube → Set SPow := fun K => {r | r ∈ R ∩ K.Z ∧ box r m ⊆ N r}
  have hcube : ∀ K : Cube, K.A = A → K.m = m → ∃ Dc, IsClosedDiscrete Dc ∧
      Dc ⊆ closure (TK K) ∧ TK K ⊆ ⋃ d ∈ Dc, N d := by
    rintro K rfl rfl
    have hTP : TK K ⊆ P := fun r hr => hRP hr.1.1
    have hTZ : TK K ⊆ K.Z := fun r hr => hr.1.2
    have hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} (TK K) := hRb.mono fun r hr => hr.1.1
    have hTN : ∀ t ∈ TK K, box t K.m ⊆ N t := fun t ht => ht.2
    obtain ⟨Q, hQT, D, hD, hDT, hTQ, hc, hd⟩ :=
      Cube.lemma_4_9 hN hP hRIH (fun k hk => hIH k (hcard ▸ hk)) rfl hnm hAm hTP hTZ hTb hTN
    obtain ⟨E, hEQ, hE, hQE⟩ := Cube.lemma_4_10 ⟨i₀, hi₀⟩ (hQT.trans hTZ) (hTb.mono hQT)
      (fun q hq => hTN q (hQT hq)) hc hd
    refine ⟨D ∪ E, hD.union hE, union_subset hDT ((hEQ.trans hQT).trans subset_closure), ?_⟩
    intro t ht
    by_cases htQ : t ∈ Q
    · obtain ⟨e, he, hte⟩ := mem_iUnion₂.1 (hQE htQ)
      exact mem_iUnion₂.2 ⟨e, Or.inr he, hte⟩
    · obtain ⟨d, hd, htd⟩ := mem_iUnion₂.1 (hTQ ⟨ht, htQ⟩)
      exact mem_iUnion₂.2 ⟨d, Or.inl hd, htd⟩
  choose! Dc hDccd hDcsub hDccov using hcube
  let G : SPow → Cube := gridCube A m
  have hGA : ∀ p, (G p).A = A := fun _ => rfl
  have hGm : ∀ p, (G p).m = m := fun _ => rfl
  have hTKR : ∀ K, closure (TK K) ⊆ R := fun K =>
    closure_minimal (fun r hr => hr.1.1) hR
  have hTKZ : ∀ K, closure (TK K) ⊆ K.Z := fun K =>
    closure_minimal (fun r hr => hr.1.2) K.isClosed_Z
  refine ⟨⋃ p ∈ R, Dc (G p), ?_, ?_, ?_⟩
  · intro d hd
    obtain ⟨p, -, hd⟩ := mem_iUnion₂.1 hd
    exact hTKR _ (hDcsub _ (hGA p) (hGm p) hd)
  · refine isClosedDiscrete_of_local fun x => ⟨(G x).Z, (G x).isOpen_Z.mem_nhds
      (mem_gridCube A m x), Dc (G x), hDccd _ (hGA x) (hGm x), ?_⟩
    rintro y ⟨hy, hyx⟩
    obtain ⟨p, -, hyp⟩ := mem_iUnion₂.1 hy
    have hyZ : y ∈ (G p).Z := hTKZ _ (hDcsub _ (hGA p) (hGm p) hyp)
    have h1 : G y = G p := gridCube_eq_of_mem hyZ
    have h2 : G y = G x := gridCube_eq_of_mem hyx
    rw [← h2, h1]
    exact hyp
  · intro r hr hrN
    have hrT : r ∈ TK (G r) := ⟨⟨hr, mem_gridCube A m r⟩, hrN⟩
    obtain ⟨d, hd, hrd⟩ := mem_iUnion₂.1 (hDccov _ (hGA r) (hGm r) hrT)
    exact mem_iUnion₂.2 ⟨d, mem_iUnion₂.2 ⟨r, hr, hd⟩, hrd⟩

end TopologyByExample.Patrakeev
