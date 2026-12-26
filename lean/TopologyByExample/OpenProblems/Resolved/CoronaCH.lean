/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CalmCorona
public import TopologyByExample.OpenProblems.Resolved.HigsonCorona
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005

/-!
# Homeomorphic Higson coronas of coarse structures that are not coarsely equivalent

Let `ℰ₁` be the least finitary connected coarse structure on `ℕ`, whose Higson corona is the
remainder of `ℕ`, and `ℰ₂` the coarse structure `blockCoarse`, in which there are infinitely many
blocks of each finite size. Both are metrizable and finitary, and they are not coarsely equivalent.
Under CH the corona of `ℰ₂` is homeomorphic to the remainder of `ℕ`, by Parovičenko's theorem.
Hence under CH homeomorphic Higson coronas do not imply coarse equivalence, and a homeomorphism of
Higson coronas need not be induced by a coarse equivalence.

These are the negative halves of two questions of T. Banakh and I. Protasov, *Set-theoretical
problems in asymptology* (Q&A in General Topology 40). That the Higson coronas of all unbounded
uniformly locally finite metric spaces of asymptotic dimension `0` are homeomorphic under CH is
due to I. Protasov.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoronaCH

open BlockSystem HigsonImage TopologyByExample.OpenProblems ClopenPatterns

/-! ### The corona of the block system -/

section corona

variable {K : Type} [TopologicalSpace K] {q : BetaNatRemainder → K}
  (hq : QagtPartQ3.IsHigsonCoronaMap blockCoarse K q)
include hq

theorem weightAtMost_corona : WeightAtMost K 𝔠 := by
  refine ⟨_, isTopologicalBasis_hat hq, mk_image_le.trans ((mk_set_le _).trans ?_)⟩
  simp

theorem countableSeparation_corona : CountableSeparation K := by
  intro A B hd
  choose A' hA' hAA using fun n ↦ exists_eq_hat hq (A n).isClopen
  choose B' hB' hBB using fun n ↦ exists_eq_hat hq (B n).isClopen
  have hAB (k l : ℕ) : (A' k ∩ B' l).Finite := by
    by_contra h
    obtain ⟨p, hp⟩ := exists_mem h
    refine Set.disjoint_left.1 hd (show q p ∈ _ from mem_iUnion.2 ⟨k, ?_⟩) (mem_iUnion.2 ⟨l, ?_⟩)
    · rw [← hAA k, mem_hat hq (hA' k)]
      exact mem_of_superset hp inter_subset_left
    · rw [← hBB l, mem_hat hq (hB' l)]
      exact mem_of_superset hp inter_subset_right
  obtain ⟨C, hC, h1, h2⟩ := exists_separation hA' hAB
  refine ⟨⟨hat q C, isClopen_hat hq hC⟩, iUnion_subset fun k ↦ ?_, iUnion_subset fun l ↦ ?_⟩
  · rw [← hAA k]
    exact hat_mono (h1 k)
  · change (B l : Set K) ⊆ (hat q C)ᶜ
    rw [← hBB l, ← hat_compl hq hC]
    exact hat_mono ((h2 l).subset fun x hx ↦ ⟨hx.1, not_not.1 hx.2⟩)

theorem nonemptyGdeltaInterior_corona : NonemptyGdeltaInterior K := by
  rintro s hs ⟨y, hy⟩
  obtain ⟨p, rfl⟩ := hq.2.2.2.1 y
  obtain ⟨O, hO, rfl⟩ := isGδ_iff_eq_iInter_nat.1 hs
  choose A hA hAp hAO using fun n ↦ exists_hat_subset hq (hO n) (mem_iInter.1 hy n)
  let A' (n : ℕ) : Set ℕ := ⋂ k ∈ Finset.range (n + 1), A k
  have hA' (n : ℕ) : Calm (A' n) := Calm.biInter _ fun k _ ↦ hA k
  have hanti : Antitone A' := fun m n h ↦ biInter_subset_biInter_left fun k hk ↦ by
    have : k < m + 1 := Finset.mem_range.1 hk
    exact Finset.mem_range.2 (by omega)
  have hinf (n : ℕ) : (A' n).Infinite :=
    infinite_of_mem (p := p) ((biInter_mem (Finset.finite_toSet _)).2 fun k _ ↦ hAp k)
  obtain ⟨C, hC, hCinf, hCA⟩ := exists_pseudointersection hA' hanti hinf
  obtain ⟨p', hp'⟩ := exists_mem hCinf
  refine ⟨q p', mem_interior.2 ⟨hat q C, subset_iInter fun n ↦ ?_, (isClopen_hat hq hC).isOpen,
    mem_image_of_mem q hp'⟩⟩
  have hsub : A' n ⊆ A n := biInter_subset_of_mem (Finset.mem_range.2 (Nat.lt_succ_self n))
  exact (hat_mono ((hCA n).subset (sdiff_subset_sdiff_right hsub))).trans (hAO n)

theorem perfectSpace_corona : PerfectSpace K := by
  have := hq.2.1
  rw [perfectSpace_iff_forall_not_isolated]
  intro y
  constructor
  rw [ne_eq, ← isOpen_singleton_iff_punctured_nhds]
  intro hy
  obtain ⟨p, rfl⟩ := hq.2.2.2.1 y
  obtain ⟨A, hA, hAp, hAy⟩ := exists_hat_subset hq hy rfl
  obtain ⟨S, hS, h1, h2⟩ := exists_split (infinite_of_mem hAp)
  obtain ⟨p₁, hp₁⟩ := exists_mem h1
  obtain ⟨p₂, hp₂⟩ := exists_mem h2
  have e₁ : q p₁ = q p := hAy (mem_image_of_mem q (mem_of_superset hp₁ inter_subset_left))
  have e₂ : q p₂ = q p := hAy (mem_image_of_mem q (mem_of_superset hp₂ sdiff_subset))
  have h1' : S ∈ p₁.val := mem_of_superset hp₁ inter_subset_right
  have h2' : S ∈ p₂.val := by rwa [← mem_hat hq hS, e₂, ← e₁, mem_hat hq hS]
  obtain ⟨x, hx, hx'⟩ := Ultrafilter.nonempty_of_mem (inter_mem h2' hp₂)
  exact hx'.2 hx

/-- Under CH the corona of the block system is homeomorphic to the remainder of `ℕ`. -/
theorem nonempty_homeomorph (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Nonempty (BetaNatRemainder ≃ₜ K) := by
  have := hq.1
  have := hq.2.1
  have := perfectSpace_corona hq
  have : ZeroDimensionalSpace K := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine (isTopologicalBasis_hat hq).of_isOpen_of_subset (fun s hs ↦ hs.isOpen) ?_
    rintro _ ⟨A, hA, rfl⟩
    exact isClopen_hat hq hA
  have : Nonempty K := ⟨q (exists_mem infinite_univ).choose⟩
  obtain ⟨e⟩ := nonempty_homeomorph_of_ch hCH (countableSeparation_corona hq)
    (nonemptyGdeltaInterior_corona hq).infinite
    StoneCechRemainder.countableSeparation
    StoneCechRemainder.infiniteGdeltaInterior (weightAtMost_corona hq)
    StoneCechRemainder.weightAtMost_continuum
  exact ⟨Solutions.TbeOp2653.remainderHomeomorph.trans e.symm⟩

end corona

/-! ### The least coarse structure -/

/-- The entourages with only finitely many pairs off the diagonal. -/
def leastCoarse : Set (Set (ℕ × ℕ)) := {E | (E \ {p | p.1 = p.2}).Finite}

theorem isFinitary_leastCoarse : QagtPartQ3.IsFinitaryCoarseNat leastCoarse := by
  refine ⟨⟨finite_empty.subset fun p hp ↦ hp.2 hp.1, fun E hE F hF ↦
    Finite.subset hE (sdiff_subset_sdiff_left hF), fun E hE F hF ↦ ?_, fun E hE ↦ ?_,
    fun E hE F hF ↦ ?_, fun x y ↦ (finite_singleton _).subset sdiff_subset⟩, fun E hE ↦ ?_⟩
  · refine (Finite.union hE hF).subset ?_
    rintro p ⟨h | h, hp⟩
    · exact Or.inl ⟨h, hp⟩
    · exact Or.inr ⟨h, hp⟩
  · refine (Finite.image Prod.swap hE).subset ?_
    rintro ⟨x, y⟩ ⟨h, hp⟩
    exact ⟨(y, x), ⟨h, fun h' ↦ hp (show x = y from (show y = x from h').symm)⟩, rfl⟩
  · refine ((Finite.union hE hF).union ((Finite.image Prod.fst hE).prod
      (Finite.image Prod.snd hF))).subset ?_
    rintro ⟨x, z⟩ ⟨⟨y, hxy, hyz⟩, hxz⟩
    by_cases h1 : x = y
    · subst h1
      exact Or.inl (Or.inr ⟨hyz, hxz⟩)
    · by_cases h2 : y = z
      · subst h2
        exact Or.inl (Or.inl ⟨hxy, h1⟩)
      · exact Or.inr ⟨⟨(x, y), ⟨hxy, h1⟩, rfl⟩, ⟨(y, z), ⟨hyz, h2⟩, rfl⟩⟩
  · have hE' : (E \ {p | p.1 = p.2}).Finite := hE
    have key (x : ℕ) (S T : Set ℕ) (hT : T.Finite) (hS : S ⊆ insert x T) :
        S.Finite ∧ S.ncard ≤ T.ncard + 1 :=
      ⟨(hT.insert x).subset hS, (ncard_le_ncard hS (hT.insert x)).trans (ncard_insert_le _ _)⟩
    have h1 (x : ℕ) := key x {y | (x, y) ∈ E} _ (hE'.image Prod.snd) fun y hy ↦ by
      by_cases h : x = y
      · exact Or.inl h.symm
      · exact Or.inr ⟨(x, y), ⟨hy, h⟩, rfl⟩
    have h2 (x : ℕ) := key x {y | (y, x) ∈ E} _ (hE'.image Prod.fst) fun y hy ↦ by
      by_cases h : y = x
      · exact Or.inl h
      · exact Or.inr ⟨(y, x), ⟨hy, h⟩, rfl⟩
    exact ⟨_, fun x ↦ ⟨(h1 x).1, (h1 x).2.trans (Nat.succ_le_succ (le_max_left _ _)), (h2 x).1,
      (h2 x).2.trans (Nat.succ_le_succ (le_max_right _ _))⟩⟩

theorem isMetrizable_leastCoarse : QagtPartQ3.IsMetrizableCoarseNat leastCoarse := by
  refine ⟨range fun s : Finset (ℕ × ℕ) ↦ {p | p.1 = p.2} ∪ s, ?_, countable_range _, ?_⟩
  · rintro _ ⟨s, rfl⟩
    refine s.finite_toSet.subset ?_
    rintro p ⟨h | h, hp⟩
    · exact absurd h hp
    · exact h
  · intro E hE
    refine ⟨_, ⟨Finite.toFinset hE, rfl⟩, fun p hp ↦ ?_⟩
    by_cases h : p.1 = p.2
    · exact Or.inl h
    · exact Or.inr ((Finite.mem_toFinset _).2 ⟨hp, h⟩)

/-- The corona of the least coarse structure is the remainder of `ℕ`. -/
theorem isHigsonCoronaMap_id :
    QagtPartQ3.IsHigsonCoronaMap leastCoarse BetaNatRemainder id := by
  classical
  refine ⟨RemainderStars.compactSpace_remainder, inferInstance, continuous_id,
    Function.surjective_id, fun p₁ p₂ ↦ ⟨fun h f _ r₁ r₂ h₁ h₂ ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain rfl : p₁ = p₂ := h
    exact tendsto_nhds_unique h₁ h₂
  · by_contra hne
    have : ∃ A ∈ p₁.val, A ∉ p₂.val := by
      by_contra! hA
      refine hne (Subtype.ext (Ultrafilter.coe_injective ?_)).symm
      exact (Ultrafilter.coe_le_coe.1 fun A hA' ↦ hA A hA') ▸ rfl
    obtain ⟨A, hA₁, hA₂⟩ := this
    have h1 : Tendsto (A.indicator (1 : ℕ → ℝ)) (p₁.val : Filter ℕ) (𝓝 1) :=
      tendsto_const_nhds.congr' (by
        filter_upwards [hA₁] with x hx
        simp [hx])
    have h0 : Tendsto (A.indicator (1 : ℕ → ℝ)) (p₂.val : Filter ℕ) (𝓝 0) :=
      tendsto_const_nhds.congr' (by
        filter_upwards [Ultrafilter.compl_mem_iff_notMem.2 hA₂] with x hx
        simp [show x ∉ A from hx])
    refine one_ne_zero (h _ ⟨⟨1, fun x ↦ ?_⟩, fun ε hε E hE ↦ ?_⟩ 1 0 h1 h0)
    · by_cases hx : x ∈ A <;> simp [hx]
    · refine ⟨(Finite.image Prod.fst hE).toFinset, fun x hx y z hy hz ↦ ?_⟩
      have key {y : ℕ} (hy : (x, y) ∈ E) : x = y := by
        by_contra h
        exact hx ((Finite.mem_toFinset _).2 ⟨(x, y), ⟨hy, h⟩, rfl⟩)
      rw [← key hy, ← key hz, sub_self, abs_zero]
      exact hε

/-! ### The two structures are not coarsely equivalent -/

/-- There are infinitely many blocks of each size, and they have as many points. -/
theorem infinite_size (m : ℕ) : {i | size i = m ∧ ∃ g : Fin m → ℕ, Function.Injective g ∧
    ∀ j, blk (g j) = i}.Infinite := by
  intro h
  obtain ⟨B, hB⟩ := (h.image Sigma.fst).bddAbove
  obtain ⟨i, hi, him, g, hg, hgi⟩ := exists_block (l := max m (B + 1)) (le_max_left _ _)
    (fun _ : Fin m ↦ fun _ ↦ ∅)
  have h1 := hB ⟨i, ⟨him, g, hg, fun j ↦ (hgi j).1⟩, rfl⟩
  have h2 := le_max_right m (B + 1)
  rw [← hi] at h2
  exact absurd (h2.trans h1) (by simp)

theorem not_coarselyEquiv : ¬ QagtPartQ3.AreCoarselyEquivNat leastCoarse blockCoarse := by
  rintro ⟨f, g, -, hg, -, ⟨m, hm⟩⟩
  -- all but finitely many points are near to their images under `f ∘ g`
  have hbad : {y | (f (g y), y) ∉ near m}.Finite :=
    (hm.image Prod.snd).subset fun y hy ↦ ⟨(f (g y), y), ⟨⟨y, rfl⟩, hy⟩, rfl⟩
  have hfib (v : ℕ) : {y | g y = v}.Finite := by
    refine (hbad.union ((near_section m (f v)).1)).subset fun y hy ↦ ?_
    by_cases h : (f (g y), y) ∈ near m
    · refine Or.inr ?_
      rwa [show g y = v from hy] at h
    · exact Or.inl h
  -- `g` is constant on almost all blocks of size `m + 2`
  have hpairs := hg (near (m + 2)) ⟨m + 2, finite_empty.subset fun p hp ↦ hp.2 hp.1⟩
  have hmoved : {y | ∃ z, (y, z) ∈ near (m + 2) ∧ g y ≠ g z}.Finite := by
    refine ((Finite.image Prod.fst hpairs).biUnion fun v _ ↦ hfib v).subset ?_
    rintro y ⟨z, hyz, hne⟩
    exact mem_iUnion₂.2 ⟨g y, ⟨(g y, g z), ⟨⟨y, z, hyz, rfl⟩, hne⟩, rfl⟩, rfl⟩
  obtain ⟨i, ⟨him, c, hc, hci⟩, hi⟩ := ((infinite_size (m + 2)).sdiff
    ((hbad.union hmoved).image blk)).nonempty
  have hgood (j : Fin (m + 2)) : (f (g (c j)), c j) ∈ near m ∧
      ∀ z, (c j, z) ∈ near (m + 2) → g (c j) = g z := by
    constructor
    · by_contra h
      exact hi ⟨c j, Or.inl h, hci j⟩
    · intro z hz
      by_contra h
      exact hi ⟨c j, Or.inr ⟨z, hz, h⟩, hci j⟩
  have heq (j : Fin (m + 2)) : f (g (c j)) = c j := by
    rcases (hgood j).1 with h | ⟨h, hs⟩
    · exact h
    · have h1 : blk (f (g (c j))) = i := (show blk (f (g (c j))) = blk (c j) from h).trans (hci j)
      have h2 : size (blk (f (g (c j)))) ≤ m := hs
      rw [h1, him] at h2
      omega
  have h01 : g (c 0) = g (c 1) := (hgood 0).2 _ (Or.inr ⟨(hci 0).trans (hci 1).symm, by
    change size (blk (c 0)) ≤ m + 2
    rw [hci 0, him]⟩)
  have : c 0 = c 1 := by rw [← heq 0, h01, heq 1]
  exact absurd (hc this) (by simp)

/-! ### The two statements -/

/-- Under CH homeomorphic Higson coronas do not imply coarse equivalence. -/
theorem not_op0567_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ QagtPartQ3.BanakhProtasovHomeoHigsonCoronasCoarseEquivConsistent := by
  intro H
  obtain ⟨K, _, q, hq⟩ := exists_higsonCoronaMap blockCoarse
  exact not_coarselyEquiv (H leastCoarse blockCoarse BetaNatRemainder K id q
    isFinitary_leastCoarse isMetrizable_leastCoarse isFinitary_blockCoarse isMetrizable_blockCoarse
    isHigsonCoronaMap_id hq (nonempty_homeomorph hq hCH))

/-- Under CH a homeomorphism of Higson coronas need not be induced by a coarse equivalence. -/
theorem not_op0566_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ QagtPartQ3.BanakhProtasovHigsonCoronaHomeoInducedByCoarseEquiv := by
  intro H
  refine not_op0567_of_ch hCH ?_
  intro ℰ₁ ℰ₂ K₁ K₂ _ _ q₁ q₂ h1 h2 h3 h4 h5 h6 ⟨h⟩
  obtain ⟨f, g, hf, hg, hgf, hfg, -⟩ := H ℰ₁ ℰ₂ K₁ K₂ q₁ q₂ h h1 h2 h3 h4 h5 h6
  exact ⟨f, g, hf, hg, hgf, hfg⟩

end TopologyByExample.OpenProblems.Resolved.CoronaCH

end
