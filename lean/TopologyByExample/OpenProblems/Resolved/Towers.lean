/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.OpenProblems.Resolved.RemainderStars

/-!
# Towers of length `ω₁` and covers of `ℕ*` by nowhere dense sets

A decreasing (modulo finite sets) sequence of infinite subsets of `ℕ` of length `ω₁` can be chosen
to avoid `ω₁` given nowhere dense subsets of `ℕ*`, one at each step. Under CH there are only `ω₁`
permutations of `ℕ`, so the images of one nowhere dense set under all of them do not cover `ℕ*`.
This is the negative half of TBE-OP-2994; the argument is recorded by Hart and van Mill, *Problems
on `βℕ`* (arXiv:2205.11204), with references to Balcar, Pelant and Simon.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Towers

open RemainderStars

/-- Countably many sets with infinite finite intersections have an infinite pseudo-intersection. -/
theorem exists_pseudoIntersection {ι : Type} [Countable ι] (A : ι → Set ℕ)
    (h : ∀ F : Finset ι, (⋂ i ∈ F, A i).Infinite) :
    ∃ T : Set ℕ, T.Infinite ∧ ∀ i, (T \ A i).Finite := by
  classical
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨univ, infinite_univ, fun i => isEmptyElim i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  let F : ℕ → Finset ι := fun n => (Finset.range (n + 1)).image e
  have hex : ∀ n m : ℕ, ∃ k ∈ ⋂ i ∈ F n, A i, m < k := fun n m => (h (F n)).exists_gt m
  choose g hg hgm using hex
  let x : ℕ → ℕ := fun n => Nat.rec (g 0 0) (fun n a => g (n + 1) a) n
  have hx : ∀ n, x n ∈ ⋂ i ∈ F n, A i := fun n => by
    cases n with
    | zero => exact hg 0 0
    | succ n => exact hg (n + 1) _
  have hmono : StrictMono x := strictMono_nat_of_lt_succ fun n => hgm (n + 1) (x n)
  refine ⟨range x, infinite_range_of_injective hmono.injective, fun i => ?_⟩
  obtain ⟨k, rfl⟩ := he i
  refine ((Set.finite_lt_nat k).image x).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  refine ⟨n, show n < k from not_le.1 fun hkn => hn ?_, rfl⟩
  exact mem_iInter₂.1 (hx n) (e k)
    (Finset.mem_image_of_mem e (Finset.mem_range.2 (Nat.lt_succ_of_le hkn)))

/-- Along a decreasing sequence modulo finite sets, finite intersections are infinite. -/
private theorem infinite_biInter {ι : Type} [LinearOrder ι] {B : ι → Set ℕ} {α : ι}
    (hinf : ∀ γ < α, (B γ).Infinite) (hdec : ∀ δ < α, ∀ γ < δ, (B δ \ B γ).Finite)
    (F : Finset (Iio α)) : (⋂ i ∈ F, B i.val).Infinite := by
  rcases F.eq_empty_or_nonempty with rfl | hF
  · simpa using infinite_univ
  · let m := F.max' hF
    have hsub : B m.val \ ⋃ i ∈ F, (B m.val \ B i.val) ⊆ ⋂ i ∈ F, B i.val := by
      rintro x ⟨hx, hx'⟩
      refine mem_iInter₂.2 fun i hi => ?_
      by_contra hc
      exact hx' (mem_iUnion₂.2 ⟨i, hi, hx, hc⟩)
    refine Infinite.mono hsub ((hinf m.val m.property).sdiff ?_)
    refine F.finite_toSet.biUnion fun i hi => ?_
    rcases (F.le_max' i hi).lt_or_eq with h | h
    · exact hdec m.val m.property i.val h
    · have : i = m := h
      simp [this]

/-- A tower of length `ω₁` whose `α`-th member has a property that every infinite set can be
shrunk to have. -/
theorem exists_tower (N : OmegaOne → Set ℕ → Prop)
    (hstep : ∀ α (A : Set ℕ), A.Infinite → ∃ B ⊆ A, B.Infinite ∧ N α B) :
    ∃ B : OmegaOne → Set ℕ, (∀ α, (B α).Infinite ∧ N α (B α)) ∧
      ∀ α, ∀ γ < α, (B α \ B γ).Finite := by
  classical
  let G : ∀ α : OmegaOne, (∀ γ < α, Set ℕ) → Set ℕ := fun α prev =>
    if h : ∃ T : Set ℕ, (T.Infinite ∧ N α T) ∧ ∀ γ (hγ : γ < α), (T \ prev γ hγ).Finite
    then h.choose else ∅
  let B : OmegaOne → Set ℕ := (wellFounded_lt (α := OmegaOne)).fix G
  have hB : ∀ α, B α = G α fun γ _ => B γ := fun α => WellFounded.fix_eq _ _ _
  have key : ∀ α, ((B α).Infinite ∧ N α (B α)) ∧ ∀ γ < α, (B α \ B γ).Finite := by
    intro α
    induction α using (wellFounded_lt (α := OmegaOne)).induction with
    | _ α ih =>
    have hex : ∃ T : Set ℕ, (T.Infinite ∧ N α T) ∧ ∀ γ (_ : γ < α), (T \ B γ).Finite := by
      have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
      obtain ⟨T, hT, hTB⟩ := exists_pseudoIntersection (fun i : Iio α => B i.val)
        (infinite_biInter (fun γ hγ => (ih γ hγ).1.1) fun δ hδ => (ih δ hδ).2)
      obtain ⟨T', h1, h2, h3⟩ := hstep α T hT
      exact ⟨T', ⟨h2, h3⟩, fun γ hγ => (hTB ⟨γ, hγ⟩).subset (sdiff_subset_sdiff_left h1)⟩
    rw [hB α]
    simp only [G, dite_eq_left hex]
    exact hex.choose_spec
  exact ⟨B, fun α => (key α).1, fun α => (key α).2⟩

/-- A tower has a free ultrafilter containing all its members. -/
theorem exists_remainder_of_tower {B : OmegaOne → Set ℕ} (hinf : ∀ α, (B α).Infinite)
    (hdec : ∀ α, ∀ γ < α, (B α \ B γ).Finite) :
    ∃ V : BetaNatRemainder, ∀ α, B α ∈ V.val := by
  have : Nonempty OmegaOne := Cardinal.mk_ne_zero_iff.1 (by
    rw [OrdinalCardinalities.omegaOne]
    exact (aleph_pos 1).ne')
  have hdir : Directed (· ⊇ ·) fun α => star (B α) := by
    intro α β
    have hle : ∀ α β, α ≤ β → star (B β) ⊆ star (B α) := fun α β h => by
      rcases h.eq_or_lt with rfl | h
      · exact Subset.rfl
      · exact star_subset_iff.2 (hdec β α h)
    exact ⟨max α β, hle _ _ (le_max_left _ _), hle _ _ (le_max_right _ _)⟩
  obtain ⟨V, hV⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun α => star (B α)) hdir (fun α => star_nonempty (hinf α))
    (fun α => (isClopen_star _).isClosed.isCompact) fun α => (isClopen_star _).isClosed
  exact ⟨V, fun α => mem_iInter.1 hV α⟩

/-- Under CH there is an enumeration in type `ω₁` of every nonempty type of size at most `𝔠`. -/
theorem exists_enumeration (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) {T : Type} [Nonempty T] (hT : #T ≤ 𝔠) :
    ∃ e : OmegaOne → T, Function.Surjective e := by
  have h1 : #T ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact hT
  obtain ⟨f⟩ := Cardinal.le_def _ _ |>.1 h1
  exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩

/-- **TBE-OP-2994**, the negative half: under CH the images of a nowhere dense set under the
permutations of `ℕ` do not cover `ℕ*`. -/
theorem not_op2994 (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ BetaNatAndUltrafilters.ClosedNowhereDensePsetPermutationCover := by
  rintro ⟨A, -, hA, -, hcov⟩
  have hperm : #(Equiv.Perm ℕ) ≤ 𝔠 := by
    rw [mk_perm_eq_self_power, ← aleph0_power_aleph0, mk_nat]
  obtain ⟨π, hπ⟩ := exists_enumeration hCH hperm
  obtain ⟨B, hB, hdec⟩ := exists_tower
    (fun α B => ∀ U ∈ A, B ∉ U.val.map (π α)) (by
      intro α S hS
      have hS' : (π α ⁻¹' S).Infinite := hS.preimage (by simp)
      have hne := star_nonempty hS'
      obtain ⟨u, hu, huA⟩ : (star (π α ⁻¹' S) \ closure A).Nonempty := by
        rw [sdiff_nonempty]
        intro hsub
        have := interior_maximal hsub (isClopen_star _).isOpen
        rw [show interior (closure A) = ∅ from hA] at this
        exact hne.ne_empty (subset_empty_iff.1 this)
      obtain ⟨C, hCu, hC⟩ := exists_star_subset
        ((isClopen_star (π α ⁻¹' S)).isOpen.inter isClosed_closure.isOpen_compl) ⟨hu, huA⟩
      have hmem : C ∩ π α ⁻¹' S ∈ u.val := inter_mem hCu hu
      refine ⟨π α '' (C ∩ π α ⁻¹' S), ?_, ?_, fun U hU hUB => ?_⟩
      · rintro _ ⟨x, hx, rfl⟩
        exact hx.2
      · exact (infinite_of_mem hmem).image (π α).injective.injOn
      · rw [Ultrafilter.mem_map, preimage_image_eq _ (π α).injective] at hUB
        exact (hC (show U ∈ star C from mem_of_superset hUB inter_subset_left)).2
          (subset_closure hU))
  obtain ⟨V, hV⟩ := exists_remainder_of_tower (fun α => (hB α).1) hdec
  obtain ⟨σ, U, hU, hUV⟩ := hcov V
  obtain ⟨α, rfl⟩ := hπ σ
  exact (hB α).2 U hU (hUV ▸ hV α)

end TopologyByExample.OpenProblems.Resolved.Towers
