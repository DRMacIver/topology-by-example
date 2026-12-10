/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne.Basic
public import TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne.Thinning

/-!
# `C_p(βω₁)` is not submetacompact

The open cover of `C_p(βω₁)` by the sets `neOneBelow b` and the complement of `vanish` has no
sequence of covering open refinements in which each point lies in finitely many members of some
refinement.

Given such refinements `𝒱 n`, choose for every `α` and `n` a member `V α n` containing the indicator
`f α = chi (Iio α)`; it lies in some `neOneBelow (ℓ α n)` with `α < ℓ α n`, and contains every
function agreeing with `f α` on a finite set `E α n` of ultrafilters. The ranks of the non-uniform
ultrafilters in `E α n` form a finite set of countable ordinals, which is thinned out by
`exists_thinning`. A recursion along `ℕ`, visiting every layer infinitely often, then produces a
bounded set `A ⊆ ω₁` whose indicator agrees with `f α_j` on `E α_j n_j` for infinitely many indices
`α_j` in each layer, with pairwise distinct members `V α_j n_j`.

This follows the method of A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak
topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368, Example 2.8 (read in the authors'
manuscript), which shows that a closed subspace of this function space is not even weakly
submetacompact. The simplification used here, which exploits that each refinement covers the space
(no `Δ`-system or almost disjoint family is needed), was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not claimed
as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

open TkachukCpOpenProblems

/-- For an ultrafilter `p` containing a set `B`, membership of `A` and of `A'` in `p` agree
whenever `A` and `A'` agree on `B`. -/
theorem mem_iff_of_inter_eq {p : BetaOmegaOne} {A A' B : Set OmegaOne} (hB : B ∈ p)
    (h : A ∩ B = A' ∩ B) : A ∈ p ↔ A' ∈ p := by
  rw [← inter_mem_iff_left hB, h, inter_mem_iff_left hB]
  where inter_mem_iff_left {s t : Set OmegaOne} (ht : t ∈ p) : s ∩ t ∈ p ↔ s ∈ p :=
    ⟨fun hs ↦ mem_of_superset hs inter_subset_left, fun hs ↦ inter_mem hs ht⟩

/-- The space `C_p(βω₁)` is not submetacompact. -/
theorem not_isSubmetacompact : ¬ IsSubmetacompact (CpSpace BetaOmegaOne) := by
  classical
  intro H
  obtain ⟨𝒱, h𝒱, hfin⟩ := H (range neOneBelow ∪ {vanishᶜ}) (by
    rintro U (⟨b, rfl⟩ | hU)
    · exact isOpen_neOneBelow b
    · rw [mem_singleton_iff.1 hU]; exact isClosed_vanish.isOpen_compl) sUnion_cover
  have hV : ∀ (α : OmegaOne) (n : ℕ), ∃ V ∈ 𝒱 n, chi (Iio α) ∈ V := fun α n ↦
    mem_sUnion.1 ((h𝒱 n).2 ▸ mem_univ _)
  choose V hV𝒱 hfV using hV
  have hℓ : ∀ α n, ∃ ℓ, V α n ⊆ neOneBelow ℓ := fun α n ↦ by
    obtain ⟨-, U, hU, hVU⟩ := (h𝒱 n).1 _ (hV𝒱 α n)
    rcases hU with ⟨ℓ, rfl⟩ | hU
    · exact ⟨ℓ, hVU⟩
    · rw [mem_singleton_iff.1 hU] at hVU
      exact absurd (chi_mem_vanish (c := α) subset_rfl) (hVU (hfV α n))
  choose ℓ hℓ using hℓ
  have hαℓ : ∀ α n, α < ℓ α n := fun α n ↦ chi_Iio_mem_neOneBelow_iff.1 (hℓ α n (hfV α n))
  have hE : ∀ α n, ∃ E : Finset BetaOmegaOne, ∀ h : CpSpace BetaOmegaOne,
      (∀ p ∈ E, h.val p = (chi (Iio α)).val p) → h ∈ V α n := fun α n ↦ by
    obtain ⟨F, u, hu, hFu⟩ :=
      TbeOp3534.exists_finset_of_isOpen ((h𝒱 n).1 _ (hV𝒱 α n)).1 (hfV α n)
    exact ⟨F, fun h hh ↦ hFu h fun x hx ↦ (hh x hx) ▸ (hu x hx).2⟩
  choose E hE using hE
  let L : ℕ → OmegaOne → Finset OmegaOne := fun n α ↦ ((E α n).filter (· ∉ tail)).image rank
  choose γ hγ using fun n ↦ exists_thinning (L n)
  obtain ⟨b₀, -, hb₀⟩ := OmegaOne.exists_gt_and_forall_gt (γ 0) γ
  let sch : ℕ → ℕ := fun j ↦ (Nat.unpair j).1
  choose a ha haL using fun j b ↦ hγ (sch j) b b
  have hnext : ∀ j b, ∃ c, b < c ∧ a j b < c ∧ ℓ (a j b) (sch j) < c ∧
      ∀ x ∈ L (sch j) (a j b), x < c := fun j b ↦ by
    obtain ⟨u, hu⟩ := ((L (sch j) (a j b)).finite_toSet.insert b |>.insert (a j b)
      |>.insert (ℓ (a j b) (sch j))).bddAbove
    obtain ⟨c, hc⟩ := exists_gt u
    exact ⟨c, (hu (by simp)).trans_lt hc, (hu (by simp)).trans_lt hc, (hu (by simp)).trans_lt hc,
      fun x hx ↦ (hu (by simp [hx])).trans_lt hc⟩
  choose nxt hnxt using hnext
  let b : ℕ → OmegaOne := fun j ↦ Nat.rec b₀ (fun j bj ↦ nxt j bj) j
  have hbs : ∀ j, b (j + 1) = nxt j (b j) := fun _ ↦ rfl
  let α : ℕ → OmegaOne := fun j ↦ a j (b j)
  have hbα : ∀ j, b j < α j := fun j ↦ ha j (b j)
  have hαb : ∀ j, α j < b (j + 1) := fun j ↦ hbs j ▸ (hnxt j (b j)).2.1
  have hℓb : ∀ j, ℓ (α j) (sch j) < b (j + 1) := fun j ↦ hbs j ▸ (hnxt j (b j)).2.2.1
  have hLb : ∀ j, ∀ x ∈ L (sch j) (α j), x < b (j + 1) := fun j ↦ hbs j ▸ (hnxt j (b j)).2.2.2
  have hbmono : StrictMono b := strictMono_nat_of_lt_succ fun j ↦ (hbα j).trans (hαb j)
  have hb0 : ∀ j, b₀ ≤ b j := fun j ↦ hbmono.monotone (Nat.zero_le j)
  obtain ⟨c, -, hc⟩ := OmegaOne.exists_gt_and_forall_gt b₀ b
  let A : Set OmegaOne := {x | x < b₀ ∨ ∃ j, b j ≤ x ∧ x < α j}
  have hAc : A ⊆ Iio c := by
    rintro x (hx | ⟨j, -, hx⟩)
    · exact hx.trans (hc 0)
    · exact (hx.trans (hαb j)).trans (hc (j + 1))
  have hblock : ∀ j, A ∩ Ico (b j) (b (j + 1)) = Iio (α j) ∩ Ico (b j) (b (j + 1)) := by
    intro j; ext x
    simp only [A, mem_inter_iff, mem_ofPred_eq, mem_Iio, mem_Ico]
    constructor
    · rintro ⟨hx | ⟨i, hi1, hi2⟩, h1, h2⟩
      · exact absurd (hx.trans_le (hb0 j)) (not_lt.2 h1)
      · have hij : i = j := by
          refine le_antisymm (not_lt.1 fun h ↦ ?_) (not_lt.1 fun h ↦ ?_)
          · exact absurd ((hbmono.monotone h).trans hi1) (not_le.2 h2)
          · exact absurd ((hbmono.monotone h).trans h1) (not_le.2 (hi2.trans (hαb i)))
        exact ⟨hij ▸ hi2, h1, h2⟩
    · rintro ⟨hx, h1, h2⟩
      exact ⟨Or.inr ⟨j, h1, hx⟩, h1, h2⟩
  have hg : ∀ j, chi A ∈ V (α j) (sch j) := by
    intro j
    refine hE _ _ _ fun p hp ↦ ?_
    rw [chi_apply, chi_apply]
    congr 1
    refine propext ?_
    by_cases hP : p ∈ tail
    · exact iff_of_false (fun h ↦ hP c (mem_of_superset h hAc)) (hP _)
    · have hx : rank p ∈ L (sch j) (α j) :=
        Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨hp, hP⟩)
      rw [mem_iff_rank_le hP]
      by_cases hxγ : rank p ≤ γ (sch j)
      · have hxb : rank p ≤ b₀ := hxγ.trans (hb₀ _).le
        refine iff_of_true (mem_of_superset ((mem_iff_rank_le hP).2 hxb) fun x hx ↦ Or.inl hx) ?_
        exact hxb.trans ((hb0 j).trans (hbα j).le)
      · have hjx : b j < rank p := haL j (b j) _ hx (not_le.1 hxγ)
        have hB : Ico (b j) (b (j + 1)) ∈ p := by
          rw [← Iio_inter_Ici]
          refine inter_mem ((mem_iff_rank_le hP).2 (hLb j _ hx).le) ?_
          rw [← compl_Iio]
          exact Ultrafilter.compl_mem_iff_notMem.2 fun h ↦
            (not_le.2 hjx) ((mem_iff_rank_le hP).1 h)
        exact (mem_iff_of_inter_eq hB (hblock j)).trans (mem_iff_rank_le hP)
  obtain ⟨n, hn⟩ := hfin (chi A)
  let S : Set ℕ := {j | sch j = n}
  have hS : S.Infinite := by
    refine Set.infinite_of_injective_forall_mem (f := fun m ↦ Nat.pair n m) ?_ fun m ↦ ?_
    · intro m m' h
      simpa using congrArg (fun k ↦ (Nat.unpair k).2) h
    · simp [S, sch]
  have hinj : InjOn (fun j ↦ V (α j) n) S := by
    have key : ∀ j ∈ S, ∀ l ∈ S, j < l → V (α j) n ≠ V (α l) n := by
      intro j hj l hl hjl heq
      have h1 : chi (Iio (α l)) ∈ neOneBelow (ℓ (α j) n) := hℓ _ _ (heq ▸ hfV (α l) n)
      have h2 := chi_Iio_mem_neOneBelow_iff.1 h1
      have h3 : ℓ (α j) n < b (j + 1) := hj ▸ hℓb j
      exact absurd (h2.trans (h3.trans_le ((hbmono.monotone hjl).trans (hbα l).le)))
        (lt_irrefl _)
    intro j hj l hl heq
    rcases lt_trichotomy j l with h | h | h
    · exact absurd heq (key j hj l hl h)
    · exact h
    · exact absurd heq.symm (key l hl j hj h)
  refine (hS.image hinj).not_finite (hn.subset ?_)
  rintro _ ⟨j, hj, rfl⟩
  exact ⟨hV𝒱 _ _, hj ▸ hg j⟩

end TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne
