/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.SuccBasic
public import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
public import TopologyByExample.Forcing.PartitionForcing.SlalomLimit
import TopologyByExample.Forcing.Iteration.SuccRecover

/-!
# Iterations of finitely decisive posets

A countable support iteration whose iterands are finitely decisive has the slalom property at
every stage. We argue by induction on the stage, and first describe the extension at a successor
stage as a generic extension of the previous one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

theorem split_full (s : CSIterSucc.Stage.{u}) {K : Set ZFSet.{u}}
    (hK : IsGeneric s.pre K) (he : s.K = K)
    {Q : ForcingPoset (s.M.extend s.pre hK).carrier} (hQ : s.Q.eval hK = Q) :
    ∃ H, ∃ hH : IsGeneric Q H,
      s.after.carrier = ((s.M.extend s.pre hK).extend Q hH).carrier ∧
      (∀ T ∈ H, ∃ p ∈ s.J, s.α ∈ dom p ∧ val K (apply p s.α) = T) ∧
      ∀ p ∈ s.J, s.α ∈ dom p → val K (apply p s.α) ∈ H := by
  subst K Q
  exact ⟨s.H, s.hH, s.after_eq_step, fun _ hT ↦ hT, fun _ hp ↦ s.coord_mem hp⟩

/-- The extension at a successor stage is a generic extension, by the iterand, of the extension
at the previous stage. -/
theorem exists_split {γ : ZFSet.{u}} (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    {J : Set ZFSet.{u}} (hJ : IsGeneric (P S hs) J) :
    ∃ K, ∃ hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K,
      ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H,
        (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hH).carrier := by
  let s : CSIterSucc.Stage := ⟨M, _, S, γ, hγ, hs, _, hJ⟩
  have hK : IsGeneric s.pre s.K :=
    csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hγ) hs s.lo_subset hJ
  obtain ⟨H, hH, h, -⟩ := split_full s hK rfl rfl
  exact ⟨s.K, hK, H, hH, h⟩

/-- An ordinal which is not a limit is the successor of one of its members. -/
theorem eq_succ_of_not_limit {α : ZFSet.{u}} (ha : ZFSet.IsOrdinal α)
    (h : ¬ ∀ γ ∈ α, insert γ γ ∈ α) : ∃ γ ∈ α, α = insert γ γ := by
  push Not at h
  obtain ⟨γ, hg, hnot⟩ := h
  refine ⟨γ, hg, ?_⟩
  rcases (ZFSet.isOrdinal_succ (ha.mem hg)).mem_trichotomous ha with h | h | h
  · exact (hnot h).elim
  · exact h.symm
  · rcases ZFSet.mem_insert_iff.mp h with hEq | hlt
    · exact (ZFSet.mem_irrefl α (hEq ▸ hg)).elim
    · exact (ZFSet.mem_irrefl α (ha.isTransitive.mem_trans hlt hg)).elim

/-- Induction along the stages of an iteration. -/
theorem stage_induction {C : ∀ β : ZFSet.{u}, β ∈ insert κ κ → Prop}
    (h0 : ∀ h : ∅ ∈ insert κ κ, C ∅ h)
    (hs : ∀ γ (hγ : γ ∈ κ) (h : insert γ γ ∈ insert κ κ),
      C γ (ZFSet.mem_insert_of_mem κ hγ) → C (insert γ γ) h)
    (hl : ∀ β (hβ : β ∈ insert κ κ), β ≠ ∅ → (∀ k ∈ β, insert k k ∈ β) →
      (∀ k ∈ β, ∀ hk, C k hk) → C β hβ) (S : CSIterSpec M κ) :
    ∀ β (hβ : β ∈ insert κ κ), C β hβ := by
  intro β
  induction hrk : β.rank using WellFoundedLT.induction generalizing β with
  | ind rk ih =>
    intro hβ
    by_cases hne : β = ∅
    · subst hne; exact h0 hβ
    · by_cases h : ∀ γ ∈ β, insert γ γ ∈ β
      · exact hl β hβ hne h fun k hk hk' ↦ ih k.rank (hrk ▸ ZFSet.rank_lt_of_mem hk) k rfl hk'
      · obtain ⟨γ, hg, rfl⟩ := eq_succ_of_not_limit (csIter_isOrdinal S hβ) h
        exact hs γ (csIter_subset_kappa S hβ hg) hβ
          (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hg) γ rfl _)

/-- The only condition at stage zero is empty. -/
theorem stage_zero {h : ∅ ∈ insert κ κ} {p : ZFSet.{u}} (hp : p ∈ (P S h).P) : p = ∅ := by
  have hs := (mem_csIterP S h).mp hp
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  obtain ⟨δ, v, rfl⟩ := hs.2.1.1 z hz
  exact (ZFSet.notMem_empty δ (hs.2.2.1 (mem_dom.mpr ⟨v, hz⟩))).elim

theorem slalom_zero {h : ∅ ∈ insert κ κ} {G : Set ZFSet.{u}}
    (hG : IsGeneric (P S h) G) : Slalom M.carrier (M.extend _ hG).carrier := by
  refine slalom_of_hit hG fun c γ _ _ h1 X p D hD hp ↦ ?_
  have hDm := hD.mem
  have hpV : p ∈ M.carrier := trans (P S h).P_mem hp
  let Z := ZFSet.pairSep (fun n x ↦ ZFSet.pair p (ZFSet.pair n x) ∈ D) ZFSet.omega X
  have hi {n x} : ZFSet.pair n x ∈ Z ↔ ZFSet.pair p (ZFSet.pair n x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, (hD.sub _ _ _ h).2.1, _, (hD.sub _ _ _ h).2.2, rfl, h⟩
  refine ⟨p, .refl hp, Z, ⟨pairSep_mem (by zfdef) omega_mem hD.set, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have : (slice Z n).Subsingleton := fun x hx y hy ↦ hD.uniq _ _ _ _ (hi.mp hx) (hi.mp hy)
    exact (Set.encard_le_one_iff_subsingleton.mpr this).trans (by exact_mod_cast h1 n)
  · obtain ⟨t, ht, x, hx⟩ := hD.dense n hn s hs
    have : t = p := (stage_zero ht.mem_left).trans (stage_zero hp).symm
    exact ⟨t, ht, x, hx, hi.mpr (this ▸ hx)⟩

/-- **Slaloms in iterations.** Extensions by countable support iterations of finitely decisive
posets have the slalom property. -/
theorem slalom_iteration
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      FinitelyDecisive (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK)) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      Slalom M.carrier (M.extend _ hG).carrier := by
  have hprop : CSIterAllProper M S := fun γ hγ K hK ↦ (hS γ hγ K hK).isProper
  refine stage_induction (fun _ _ hG ↦ slalom_zero hG) (fun γ hγ h ih J hJ ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ slalom_limit hprop hne hl (fun k hk hk' ↦ ih k hk hk') hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  rw [he]
  have := (M.extend _ hK).model
  exact Slalom.trans (W := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) (ih K hK)
    ((hS γ hγ K hK).slalom hH)

end TopologyByExample.Forcing.PartitionForcing
