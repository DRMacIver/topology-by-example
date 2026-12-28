/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LinkedGuard
public import TopologyByExample.OpenProblems.Resolved.LinkedNagami

/-!
# Finite weak precalibers of groups of bounded Nagami number

We use induction on the required intersection size. At each step we
thin the indices to obtain finite covers, then retain finitely many
earlier indices for each possible last index. Pressing down makes this
finite set constant. Concentrating the points in one open set at these
finitely many scales lets us invoke induction on smaller open sets.

The large subfamily can depend on the prescribed natural number n.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Filter Topology Cardinal Order
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Resolved.WeakPrecaliber

variable {I G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem linked_words [LinearOrder I] [WellFoundedLT I] [IsRegularCardinalOrder I]
    (h : ℵ₀ < #I) (hn : CompactNetwork G #I) (x : I → G) (n : ℕ)
    (A : Set I) (ha : #A = #I) (U : I → Set G)
    (ho : ∀ i, IsOpen (U i)) (hx : ∀ i, x i ∈ U i) :
    ∃ S ⊆ A, #S = #I ∧ ∀ F : Finset I, F.Nonempty →
      (∀ i ∈ F, i ∈ S) → F.card ≤ n →
      ∃ w ∈ words n (x '' A), ∀ i ∈ F, w ∈ U i := by
  classical
  induction n generalizing A U with
  | zero =>
    exact ⟨A, Subset.rfl, ha, fun F he _ hf =>
      False.elim ((Finset.card_pos.mpr he).not_ge hf)⟩
  | succ n ih =>
    choose W V hw hxw hv hm hu using fun i => shrink (ho i) (hx i)
    obtain ⟨B, hb, hB, hc⟩ := many_covers h hn (fun p => p.1 * p.2⁻¹)
      (continuous_fst.mul continuous_snd.inv) (fun _ => mul_inv_cancel _) n x V hv ha
    choose! R hr hguard using fun k (hk : k ∈ B) =>
      finite_obstruction hk x U W V n hm (hu k) (hc k hk)
    obtain ⟨C, hC, hcov, P, hp⟩ := pressFinite h hB R hr
    have hP : (⋂ i ∈ P, V i) ∈ 𝓝 (1 : G) :=
      (biInter_finset_mem P).mpr (fun i _ => hv i)
    obtain ⟨T, ht, hT, O, hO, hxo, hsmall⟩ := one_piece h hn x hP hcov
    let Y (i : I) := if i ∈ T then W i ∩ O else W i
    have hy (i : I) : IsOpen (Y i) := by
      unfold Y
      split
      · exact (hw i).inter hO
      · exact hw i
    have hxy (i : I) : x i ∈ Y i := by
      unfold Y
      split
      · exact ⟨hxw i, hxo i (by assumption)⟩
      · exact hxw i
    obtain ⟨S, hs, hS, hsub⟩ := ih T hT Y hy hxy
    have htb : T ⊆ B := ht.trans hC
    refine ⟨S, (hs.trans htb).trans hb, hS, fun F he hf hcard => ?_⟩
    let k := F.max' he
    have hk : k ∈ F := Finset.max'_mem F he
    have hkt := hs (hf k hk)
    have hkb := htb hkt
    have hprev : ∀ i ∈ F.erase k, i ∈ B ∧ i < k := by
      intro i hi
      obtain ⟨hne, him⟩ := Finset.mem_erase.mp hi
      exact ⟨htb (hs (hf i him)), lt_of_le_of_ne (Finset.le_max' F i him) hne⟩
    have hwit : ∃ w ∈ words n (x '' B), w ∈ O ∧ ∀ i ∈ F.erase k, w ∈ W i := by
      by_cases hne : (F.erase k).Nonempty
      · have hsize : (F.erase k).card ≤ n :=
          Nat.le_of_succ_le_succ ((Finset.card_erase_add_one hk).le.trans hcard)
        have hfs (i) (hi : i ∈ F.erase k) := hf i (Finset.mem_of_mem_erase hi)
        obtain ⟨w, hw, hwY⟩ := hsub _ hne hfs hsize
        have hw' (i) (hi : i ∈ F.erase k) : w ∈ W i ∩ O := by
          rw [← show Y i = W i ∩ O from ite_eq_left (hs (hfs i hi))]
          exact hwY i hi
        obtain ⟨j, hj⟩ := hne
        exact ⟨w, words_mono n (image_mono htb) hw, (hw' j hj).2,
          fun i hi => (hw' i hi).1⟩
      · exact ⟨x k, subset_words n _ (mem_image_of_mem x hkb), hxo k hkt,
          fun i hi => (hne ⟨i, hi⟩).elim⟩
    obtain ⟨w, hw, hwo, hwW⟩ := hwit
    have hsm : ∀ i ∈ R k, w⁻¹ * x k ∈ V i := by
      rw [hp k (ht hkt)]
      exact mem_iInter₂.mp (hsmall w hwo (x k) (hxo k hkt))
    obtain ⟨z, hz, hzk, hzF⟩ := hguard k hkb _ hprev w hw hwW hsm
    refine ⟨z, words_mono (n + 1) (image_mono hb) hz, fun i hi => ?_⟩
    by_cases heq : i = k
    · exact heq.symm ▸ hzk
    · exact hzF i (Finset.mem_erase.mpr ⟨heq, hi⟩)

/-- Each finite weak precaliber follows from a small compact network. -/
public theorem of_network (h : ℵ₀ < #I) (hr : (#I).IsRegular)
    (hn : CompactNetwork G #I) (n : ℕ) : HasWeakPrecaliber G I n := by
  obtain ⟨lo, wf, ho⟩ := exists_ord_eq_type_lt I
  have : IsRegularCardinalOrder I :=
    ⟨by rw [← Ordinal.cof_type, ← ho, hr.cof_ord]⟩
  intro U hu
  choose x hx using fun i => (hu i).2
  obtain ⟨S, _, hS, hs⟩ := linked_words h hn x n univ mk_univ U (fun i => (hu i).1) hx
  refine ⟨S, hS, fun F hf hc => ?_⟩
  by_cases he : F.Nonempty
  · obtain ⟨w, _, hw⟩ := hs F he hf hc
    exact ⟨w, mem_iInter₂.mpr hw⟩
  · exact ⟨1, mem_iInter₂.mpr (fun i hi => (he ⟨i, hi⟩).elim)⟩

/-- TBE-OP-2789. The index set is allowed to depend on n. -/
public theorem op2789 : At546NagamiGroupWeakPrecaliberAllN := by
  intro τ κ n G _ _ ht hk _ _ _ hn
  have hτ : τ < #κ := hk.symm ▸ lt_succ τ
  have h := ht.trans_lt hτ
  exact of_network h (by rw [hk]; exact isRegular_succ ht) (of_nagami h hτ hn) n

/-- TBE-OP-2351. The three-fold case. -/
public theorem op2351 : At546NagamiGroupWeakPrecaliberThree := by
  intro τ κ G _ _ ht hk
  exact op2789 τ κ 3 G ht hk (by decide)

/-- TBE-OP-1505. A σ-compact space has a countable compact network. -/
public theorem op1505 : At546SigmaCompactGroupWeakPrecaliberAlephOneThree := by
  intro κ G _ _ hk _ _ _
  have h : ℵ₀ < #κ := by rw [hk]; exact aleph0_lt_aleph_one
  exact of_network h (by rw [hk]; exact isRegular_aleph_one) (of_sigma_compact h) 3

end TopologyByExample.OpenProblems.Resolved.WeakPrecaliber
