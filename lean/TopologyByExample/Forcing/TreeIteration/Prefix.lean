/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.PrefixStep

/-!
# Protecting levels on both sides of an initial segment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable [TreeIteration.{u}]

namespace TreeIterPrefix

open TreeIterLocal

variable {M : CTM.{u}} {β δ η ξ p q r s t A f D : ZFSet.{u}}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hη : η ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {n : ℕ} {L F : Finset ZFSet.{u}}

omit [TreeIteration.{u}] in
private theorem least_rank (h : F.Nonempty) :
    ∃ ξ ∈ F, ∀ ζ ∈ F, ZFSet.rank ξ ≤ ZFSet.rank ζ := by
  let R : Set Ordinal.{u} := {o | ∃ ζ ∈ F, o = ZFSet.rank ζ}
  obtain ⟨x, hx⟩ := h
  have hR : R.Nonempty := ⟨_, x, hx, rfl⟩
  obtain ⟨ξ, hξ, he⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hR
  refine ⟨ξ, hξ, fun ζ hζ => le_of_not_gt ?_⟩
  rw [← he]
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
    ⟨ζ, hζ, rfl⟩

open Classical in
private theorem Goal.induction (H : Goal M hδ hβ n L p D)
    (hF : ∀ ξ ∈ F, ξ ∈ dom p ∧ ξ ∈ δ) :
    ∃ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q p ∧
      Protect M n (F ∪ L) q p ∧ Success hδ D q := by
  let S := TreeIteration.spec M
  induction F using Finset.strongInductionOn generalizing p with
  | _ F ih =>
    rcases F.eq_empty_or_nonempty with h | h
    · subst F
      have hpδ := csIter_le_restrict S hδ hβ (.refl H.mem)
      obtain ⟨q, hq, _, hqD, hqL⟩ := H.dense _ hpδ
      rw [Finset.empty_union]
      refine ⟨q, hq, hqL, fun r hr => ⟨r, .refl hr.mem_left, ?_⟩⟩
      exact H.down q hq hqD _
        (csIterConcat_props S hδ hβ H.sub hr.mem_left hq.mem_left hr).2.2.1
    obtain ⟨ξ, hx, hmin⟩ := least_rank h
    obtain ⟨hξp, hξδ⟩ := hF ξ hx
    have hξ := csIter_subset_kappa S hδ hξδ
    let η := insert ξ ξ
    have hηδ : η ⊆ δ := by
      intro x h
      rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact hξδ
      exact (csIter_isOrdinal S hδ).isTransitive _ hξδ h
    have hηβ : η ⊆ β := fun _ h => H.sub (hηδ h)
    let E := F.erase ξ ∪ L
    have hE (ζ) (hζ : ζ ∈ E) : ζ ∈ dom p ∧ ζ ∉ η := by
      rcases Finset.mem_union.mp hζ with he | hl
      · obtain ⟨hne, hζF⟩ := Finset.mem_erase.mp he
        refine ⟨(hF ζ hζF).1, fun h => ?_⟩
        rcases ZFSet.mem_insert_iff.mp h with h | h
        · exact hne h
        exact (not_lt_of_ge (hmin ζ hζF)) (ZFSet.rank_lt_of_mem h)
      exact ⟨(H.later ζ hl).1, fun h => (H.later ζ hl).2 (hηδ h)⟩
    have hdense (s) (hs : (succPoset M hξ).Le s (restrict p η)) :
        ∃ u ∈ successful M hδ hβ n E p D, (succPoset M hξ).Le (restrict u η) s := by
      let v := csIterConcat s η p
      have hv := H.splice hηδ hs
      obtain ⟨hvP, hres, hvp, _⟩ :=
        csIterConcat_props S (succ_mem M hξ) hβ hηβ hs.mem_left H.mem hs
      have hdom := ((csIterPoset_le_iff S hβ).mp hvp).2.2.1
      have hF' (ζ) (hζ : ζ ∈ F.erase ξ) : ζ ∈ dom v ∧ ζ ∈ δ := by
        obtain ⟨hζp, hζδ⟩ := hF ζ (Finset.mem_of_mem_erase hζ)
        exact ⟨hdom hζp, hζδ⟩
      obtain ⟨u, huv, hkeep, huD⟩ := ih (F.erase ξ) (Finset.erase_ssubset hx) hv hF'
      have hut := (protect_concat ((mem_csIterP S hβ).mp H.mem).2.1
        ((mem_csIterP S hβ).mp hvP).2.1 hE).mp hkeep
      refine ⟨u, mem_successful.mpr ⟨huv.mem_left, huv.trans hvp, huD, hut⟩, ?_⟩
      have hu := csIter_le_restrict S (succ_mem M hξ) hβ huv
      rw [hres] at hu
      exact hu
    obtain ⟨q, hq, hsucc, hξq, hrest⟩ := H.extend hξ hξp hηδ hE hdense
    refine ⟨q, hq, fun ζ hζ hmem => ?_, hsucc⟩
    by_cases heq : ζ = ξ
    · subst ζ
      exact hξq
    exact hrest ζ hζ (Finset.mem_union.mpr ((Finset.mem_union.mp hmem).imp_left
      fun h => Finset.mem_erase.mpr ⟨heq, h⟩))

end TreeIterPrefix

open Classical in
/-- Preserve a finite set `F` of earlier levels while retaining density along a fixed
prefix. Protection at later coordinates `L` is needed only for the witnesses to the
initial density hypothesis. The set `D` may be arbitrary off the cone below `p`. -/
theorem treeIter_prefix (M : CTM.{u}) {δ β p D : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hδβ : δ ⊆ β) (n : ℕ) (F L : Finset ZFSet.{u})
    (hF : ∀ ξ ∈ F, ξ ∈ dom p ∧ ξ ∈ δ) (hL : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ δ)
    (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (hD : D ∈ M.carrier)
    (hd : ∀ r, (csIterPoset M (TreeIteration.spec M) hδ).Le r (restrict p δ) →
      ∃ u, (csIterPoset M (TreeIteration.spec M) hβ).Le u p ∧
        (csIterPoset M (TreeIteration.spec M) hδ).Le (restrict u δ) r ∧ u ∈ D ∧
        ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ L → TreeIterKeep M hξ (zfNat n) u p)
    (hdown : ∀ u, (csIterPoset M (TreeIteration.spec M) hβ).Le u p → u ∈ D →
      ∀ v, (csIterPoset M (TreeIteration.spec M) hβ).Le v u → v ∈ D) :
    ∃ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q p ∧
      (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F ∪ L → TreeIterKeep M hξ (zfNat n) q p) ∧
      ∀ r, (csIterPoset M (TreeIteration.spec M) hδ).Le r (restrict q δ) →
        ∃ s, (csIterPoset M (TreeIteration.spec M) hδ).Le s r ∧ csIterConcat s δ q ∈ D := by
  have H : TreeIterPrefix.Goal M hδ hβ n L p D := ⟨hδβ, hL, hp, hD, hd, hdown⟩
  exact H.induction hF

end TopologyByExample.Forcing
