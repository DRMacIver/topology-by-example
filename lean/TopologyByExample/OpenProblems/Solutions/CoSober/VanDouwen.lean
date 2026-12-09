/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CoSober.Basic
public import TopologyByExample.Spaces.VanDouwenFrechet

/-!
# Van Douwen's space is KC, `k`-irreducible and not co-sober

Van Douwen's countable compact `T₁` space `TopologyByExample.VanDouwen.Space d`, in which any two
nonempty open sets meet, is the seed space of both co-sober counterexamples of Xu, Xu, Ji and Qiu.
This file proves the facts about it that those counterexamples use.

* `VanDouwen.kcSpace`: every compact set is closed. Xu–Xu–Ji–Qiu (*Kernel retracts of co-sober
  spaces*, arXiv:2611.01531, preprint, Proposition 3.3) obtain this from the Fréchet property and
  uniqueness of sequential limits through a lemma of Künzi and van der Zypen. The proof here is
  more direct: a point `x` in the closure of a compact set `K` but outside it is the label of a
  family member `A` meeting `K` in an infinite set; an accumulation point of `A ∩ K` in `K` would
  have to be `x`, because every subset of `A` together with `x` is closed.
* `VanDouwen.isKIrr_univ` and `VanDouwen.not_isCoSoberSpace`: the whole space is `k`-irreducible,
  so the space is not co-sober (Lemma 2.2 of the same preprint).
* `VanDouwen.eq_singleton_of_isKIrr`: a proper nonempty compact `k`-irreducible subset is a
  singleton (Proposition 3.4 of the same preprint). The proof follows the preprint: a proper
  closed set lies in finitely many family members with their labels; `k`-irreducibility selects
  one of them, and inside a single member with its label any second point can be split off.
  Instead of the preprint's sets `Q_a` we cover `K` by the compact sets `K ∩ (A ∪ {label A})`.

The preprint arXiv:2611.01531 was read directly. Van Douwen's space and its properties are
imported from the library (`Spaces/VanDouwen*.lean`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CoSober.VanDouwen

open TopologyByExample.VanDouwen MADSlicing SpmAndArxivSurveys

variable (d : LabelledFamily)

/-- Van Douwen's space is KC: every compact subset is closed. -/
theorem kcSpace : KCSpace (Space d) := by
  refine ⟨fun K hK ↦ ?_⟩
  rw [← closure_subset_iff_isClosed]
  intro x hx
  by_contra hxK
  obtain ⟨A, hA, hinf, hL⟩ := exists_supported_label_of_mem_closure d hx hxK
  obtain ⟨y, hyK, hy⟩ := Set.Infinite.exists_accPt_of_subset_isCompact (X := Space d) hinf hK
    inter_subset_right
  have hyx : y ≠ d.label A := fun h ↦ hxK (hL ▸ h ▸ hyK)
  let C : Set (Space d) := insert (d.label A) ((A ∩ K) \ {y})
  have hC : IsClosed C := isClosed_insert_label d hA (sdiff_subset.trans inter_subset_left)
  have hyC : y ∉ C := by
    rintro (h | h)
    · exact hyx h
    · exact h.2 rfl
  obtain ⟨z, ⟨hzC, hzAK⟩, hzy⟩ := accPt_iff_nhds.mp hy _ (hC.isOpen_compl.mem_nhds hyC)
  exact hzC (Or.inr ⟨hzAK, hzy⟩)

attribute [local instance] kcSpace

/-- The whole of van Douwen's space is `k`-irreducible. -/
theorem isKIrr_univ : IsKIrr (univ : Set (Space d)) := CoSober.isKIrr_univ

/-- Van Douwen's space is not co-sober. -/
theorem not_isCoSoberSpace : ¬IsCoSoberSpace (Space d) := CoSober.not_isCoSoberSpace

/-- A proper nonempty compact `k`-irreducible subset of van Douwen's space is a singleton. -/
theorem eq_singleton_of_isKIrr {K : Set (Space d)} (hne : K.Nonempty) (hK : IsCompact K)
    (hKu : K ≠ univ) (hirr : IsKIrr K) : ∃ q, K = {q} := by
  classical
  have hcl : IsClosed K := KCSpace.isClosed_of_isCompact K hK
  obtain ⟨x, hx⟩ := nonempty_compl.mpr hKu
  obtain ⟨F, hF, hFA, hKF⟩ := exists_finite_hull_of_isOpen d hcl.isOpen_compl hx
  rw [compl_compl] at hKF
  have hcov : K = ⋃ A ∈ hF.toFinset, K ∩ insert (d.label A) A := by
    refine subset_antisymm (fun y hy ↦ ?_) (iUnion₂_subset fun _ _ ↦ inter_subset_left)
    obtain ⟨A, hA, hyA⟩ := mem_iUnion₂.mp (hKF hy)
    exact mem_iUnion₂.mpr ⟨A, hF.mem_toFinset.mpr hA, hy, hyA⟩
  have hFne : hF.toFinset.Nonempty := by
    obtain ⟨y, hy⟩ := hne
    obtain ⟨A, hA, -⟩ := mem_iUnion₂.mp (hKF hy)
    exact ⟨A, hF.mem_toFinset.mpr hA⟩
  obtain ⟨A, hA, hKA⟩ := hirr.exists_eq_of_finset hF.toFinset hFne _
    (fun A hA ↦ (isCompact_insert_label d (hFA (hF.mem_toFinset.mp hA))).inter_left hcl)
    (fun _ _ ↦ isSaturatedSet_of_t1Space _) hcov
  have hA' : A ∈ d.family := hFA (hF.mem_toFinset.mp hA)
  have hsub : K ⊆ insert (d.label A) A := by rw [hKA]; exact inter_subset_right
  obtain ⟨p, hp⟩ := hne
  refine ⟨p, subset_antisymm (fun q hq ↦ ?_) (singleton_subset_iff.mpr hp)⟩
  by_contra hqp
  rw [mem_singleton_iff] at hqp
  -- one of the two distinct points `p, q` is not the label; split it off
  have key : ∀ u ∈ K, ∀ v ∈ K, u ≠ v → u ≠ d.label A → False := by
    intro u hu v hv huv hul
    have huA : u ∈ A := (hsub hu).resolve_left hul
    let L : Set (Space d) := K ∩ insert (d.label A) (A \ {u})
    have hLc : IsCompact L :=
      ((isCompact_insert_label d hA').of_isClosed_subset
        (isClosed_insert_label d hA' sdiff_subset)
        (insert_subset_insert sdiff_subset)).inter_left hcl
    have hvL : v ∈ L := by
      refine ⟨hv, ?_⟩
      rcases hsub hv with h | h
      · exact Or.inl h
      · exact Or.inr ⟨h, fun h' ↦ huv h'.symm⟩
    have hKuL : K = {u} ∪ L := by
      refine subset_antisymm (fun w hw ↦ ?_) (union_subset (singleton_subset_iff.mpr hu)
        inter_subset_left)
      by_cases hwu : w = u
      · exact Or.inl hwu
      · refine Or.inr ⟨hw, ?_⟩
        rcases hsub hw with h | h
        · exact Or.inl h
        · exact Or.inr ⟨h, hwu⟩
    rcases hirr {u} L (singleton_nonempty u) isCompact_singleton (isSaturatedSet_of_t1Space _)
      ⟨v, hvL⟩ hLc (isSaturatedSet_of_t1Space _) hKuL with h | h
    · exact huv (by rw [h] at hv; exact hv.symm)
    · rw [h] at hu
      rcases hu.2 with h' | h'
      · exact hul h'
      · exact h'.2 rfl
  by_cases hpl : p = d.label A
  · exact key q hq p hp hqp (fun h ↦ hqp (h.trans hpl.symm))
  · exact key p hp q hq (Ne.symm hqp) hpl

end TopologyByExample.OpenProblems.Solutions.CoSober.VanDouwen
