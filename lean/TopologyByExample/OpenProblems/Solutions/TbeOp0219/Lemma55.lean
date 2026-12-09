/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0219.Cube

/-!
# Patrakeev's Lemma 5.5 and the statement of Proposition 3.5

`Star N P l` is the statement of Patrakeev's Proposition 3.5 for coordinate sets `A` of
cardinality `l` (the paper's `✪(φ, n, P, l)`), with "`rank(r, φ) = m`" replaced by the weaker
`box r m ⊆ N r`: for every `m`, every `A ⊆ {0, …, m-1}` with `|A| = l` and every closed
`({0, …, m-1} \ A)`-broom `R ⊆ P`, some closed discrete `D ⊆ R` has `N`-neighbourhoods covering
every `r ∈ R` with `box r m ⊆ N r`.

`lemma_5_5` is the paper's Lemma 5.5: under the reverse induction hypothesis, the part of the
closure of `T` in the bottom of `T` is covered by a closed discrete subset of itself. As in the
paper, the bottom is split into the fibres of the points with given coordinates on `A`; each
fibre is a closed `{0, …, m-1}`-broom inside `P`, to which the reverse induction hypothesis
applies. The closed discreteness argument uses pieces instead of subsequences.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Notation 4.8 and Lemma 5.5
  with its proof in Section 6. Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

/-- The statement of Proposition 3.5 for coordinate sets of cardinality `l`. -/
def Star (N : SPow → Set SPow) (P : Set SPow) (l : ℕ) : Prop :=
  ∀ (m : ℕ) (A : Finset ℕ), A.card = l → (∀ i ∈ A, i < m) → ∀ R ⊆ P, IsClosed R →
    IsBroom {i | i < m ∧ i ∉ A} R →
    ∃ D ⊆ R, IsClosedDiscrete D ∧ ∀ r ∈ R, box r m ⊆ N r → r ∈ ⋃ d ∈ D, N d

theorem mem_closure_inter_of_mem_nhds {X : Type*} [TopologicalSpace X] {Y V : Set X} {r : X}
    (hr : r ∈ closure Y) (hV : V ∈ 𝓝 r) : r ∈ closure (Y ∩ V) := by
  rw [mem_closure_iff_nhds] at hr ⊢
  intro t ht
  obtain ⟨y, ⟨hyt, hyV⟩, hyY⟩ := hr (t ∩ V) (inter_mem ht hV)
  exact ⟨y, hyt, hyY, hyV⟩

theorem isClosed_eqOn (A : Finset ℕ) (x : SPow) : IsClosed {y : SPow | EqOn A y x} := by
  have : {y : SPow | EqOn A y x} = ⋂ i ∈ A, (fun y : SPow => y i) ⁻¹' {x i} := by
    ext y; simp [EqOn]
  rw [this]
  exact isClosed_biInter fun i _ => isClosed_singleton.preimage (continuous_apply i)

/-- If `r` is in the closure of `Y`, some piece of `Y` at `r` has `r` in its closure. -/
theorem exists_piece_of_mem_closure {A : Finset ℕ} {r : SPow} {Y : Set SPow}
    (hr : r ∈ closure Y) : ∃ B ∈ A.powerset, r ∈ closure (Y ∩ {y | Rel A B r y}) := by
  by_contra h
  push Not at h
  exact not_mem_closure_of_pieces h hr

namespace Cube

variable {K : Cube}

/-- **Patrakeev's Lemma 5.5.** -/
theorem lemma_5_5 {N : SPow → Set SPow} {n : ℕ} {P : Set SPow} (hP : IsClosed P)
    (hRIH : RIH N n P) (hnm : n < K.m) {T : Set SPow}
    (hTP : T ⊆ P) (hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} T) :
    ∃ G, IsClosedDiscrete G ∧ G ⊆ closure T ∩ K.bottom T ∧
      closure T ∩ K.bottom T ⊆ ⋃ g ∈ G, N g := by
  classical
  let fib : SPow → Set SPow := fun x => closure T ∩ {y | EqOn K.A y x}
  let 𝒬 : Set (Set SPow) := fib '' K.bottom T
  have hfib : ∀ Q ∈ 𝒬, Correct N Q := by
    rintro _ ⟨x, -, rfl⟩
    refine hRIH K.m hnm _ (inter_subset_left.trans (closure_minimal hTP hP))
      (isClosed_closure.inter (isClosed_eqOn _ _)) ?_
    intro p hp q hq i hi
    by_cases hiA : i ∈ K.A
    · rw [hp.2 i hiA, hq.2 i hiA]
    · exact hTb.closure p hp.1 q hq.1 i ⟨hi, hiA⟩
  choose! G' hG'Q hG'cd hG'cov using hfib
  have hfib_eq : ∀ x x', EqOn K.A x x' → fib x = fib x' := by
    intro x x' he
    ext y
    simp only [fib, mem_inter_iff, mem_ofPred_eq]
    exact and_congr_right fun _ =>
      ⟨fun h i hi => (h i hi).trans (he i hi), fun h i hi => (h i hi).trans (he i hi).symm⟩
  have hfib_bot : ∀ x ∈ K.bottom T, fib x ⊆ closure T ∩ K.bottom T :=
    fun x hx y hy => ⟨hy.1, sat_bottom T x hx y (EqOn.symm hy.2)⟩
  refine ⟨⋃ Q ∈ 𝒬, G' Q, ?_, ?_, ?_⟩
  rotate_left
  · rintro y hy
    obtain ⟨Q, ⟨x, hx, rfl⟩, hyQ⟩ := mem_iUnion₂.1 hy
    exact hfib_bot x hx (hG'Q _ ⟨x, hx, rfl⟩ hyQ)
  · rintro y ⟨hyT, hyb⟩
    have hy : y ∈ fib y := ⟨hyT, fun _ _ => rfl⟩
    obtain ⟨d, hd, hyd⟩ := mem_iUnion₂.1 (hG'cov _ ⟨y, hyb, rfl⟩ hy)
    exact mem_iUnion₂.2 ⟨d, mem_iUnion₂.2 ⟨_, ⟨y, hyb, rfl⟩, hd⟩, hyd⟩
  -- closed discreteness
  intro r hr
  refine not_mem_closure_of_pieces (A := K.A) (fun B _ hrB => ?_) hr
  obtain ⟨p₀, -, ⟨hp₀G, -⟩, hp₀r⟩ := mem_closure_iff_nhds.1 hrB univ univ_mem
  obtain ⟨Q₀, ⟨x₀, hx₀, rfl⟩, hp₀Q⟩ := mem_iUnion₂.1 hp₀G
  have hp₀b : p₀ ∈ K.bottom T := hfib_bot x₀ hx₀ (hG'Q _ ⟨x₀, hx₀, rfl⟩ hp₀Q) |>.2
  have hQ₀ : fib p₀ ∈ 𝒬 := ⟨p₀, hp₀b, rfl⟩
  apply hG'cd (fib p₀) hQ₀ r
  refine closure_mono ?_ (mem_closure_inter_of_mem_nhds hrB (below_mem_nhds hp₀r))
  rintro y ⟨⟨⟨hyG, hyr⟩, hyB⟩, hyV⟩
  refine ⟨?_, hyr⟩
  obtain ⟨Q, ⟨x, hx, rfl⟩, hyQ⟩ := mem_iUnion₂.1 hyG
  have hyx : EqOn K.A y x := (hG'Q _ ⟨x, hx, rfl⟩ hyQ).2
  have hyb : y ∈ K.bottom T := sat_bottom T x hx y hyx.symm
  have hyp₀ : Rel K.A B y p₀ := fun i hi =>
    ⟨fun hiB => ((hyB i hi).1 hiB).symm.trans ((hp₀r i hi).1 hiB), hyV i hi⟩
  have he : EqOn K.A y p₀ := hp₀b.2 y hyb.1 hyp₀.le
  have : fib x = fib p₀ := hfib_eq x p₀ fun i hi => ((hyx i hi).symm.trans (he i hi))
  rw [← this]
  exact hyQ

end Cube

end TopologyByExample.Patrakeev
