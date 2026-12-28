/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ExtentBaseStep
public import TopologyByExample.OpenProblems.Resolved.ExtentLimitStep
public import TopologyByExample.OpenProblems.StrictExtent
import Mathlib.Tactic

/-!
# Regular spaces of small extent have infinitely many disjoint dense subsets

If `κ` is a regular uncountable cardinal and `A` is a set in a regular `T₁` space, such that every
subset with `κ` points has an accumulation point in `A` and every nonempty relatively open part of
`A` has at least `κ` points, then `A` has infinitely many pairwise disjoint dense subsets. With `κ`
the successor of the extent, this answers `StrictExtent.omegaResolvableAboveExtent` positively:
a `T₃` space in which every nonempty open set has more points than the extent has infinitely many
pairwise disjoint dense subsets.

## References

* I. Juhász, L. Soukup, Z. Szentmiklóssy, *Regular spaces of small extent are ω-resolvable*,
  Fund. Math. 228 (2015), 27–46, Theorem 3.1.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Cardinal Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.ExtentResolvability

variable {X : Type} [TopologicalSpace X] [T3Space X] {κ : Cardinal.{0}}

/-- **The theorem of Juhász, Soukup and Szentmiklóssy.** A set of small extent and large dispersion
character has infinitely many pairwise disjoint dense subsets. -/
theorem Large.res_nat (hκ : κ.IsRegular) (hκ₀ : ℵ₀ < κ) {A : Set X} (hA : Large κ A) :
    Res ℕ A := by
  obtain ⟨l, hl⟩ : ∃ l, #A = l := ⟨_, rfl⟩
  induction l using WellFoundedLT.induction generalizing A with
  | ind l IH =>
    have key : ∀ (n : ℕ) (A : Set X), #A ≤ l → Large κ A → Res (Fin (n + 1)) A := by
      intro n
      induction n with
      | zero => exact fun A _ _ ↦ Res.one A
      | succ n ih =>
        intro A hAl hA
        refine Res.of_local fun U hU hne ↦ ?_
        -- a relatively open part of least size
        obtain ⟨V, ⟨hV, hVU, x, hxV, hxA⟩, hmin⟩ := WellFounded.has_min
          (InvImage.wf (fun V : Set X ↦ #(V ∩ A : Set X)) (wellFounded_lt (α := Cardinal.{0})))
          {V | IsOpen V ∧ V ⊆ U ∧ (V ∩ A).Nonempty} ⟨U, hU, subset_rfl, hne⟩
        obtain ⟨W, hW, hxW, hWV⟩ := exists_open_closure_subset hV hxV
        let Q := closure (W ∩ A) ∩ A
        have hQA : Q ⊆ A := inter_subset_right
        have hQV : Q ⊆ V ∩ A := fun y hy ↦ ⟨hWV (closure_mono inter_subset_left hy.1), hy.2⟩
        have hQne : Q.Nonempty := ⟨x, subset_closure ⟨hxW, hxA⟩, hxA⟩
        have hQL : Large κ Q := hA.closure_inter hW
        have hQd : Dispersed #Q Q := by
          rintro G hG ⟨y, hyG, hyc, hyA⟩
          obtain ⟨z, hzG, hzW, hzA⟩ := mem_closure_iff.mp hyc G hG hyG
          have h := not_lt.mp (hmin (G ∩ W) ⟨hG.inter hW,
            inter_subset_right.trans (subset_closure.trans (hWV.trans hVU)), z, ⟨hzG, hzW⟩, hzA⟩)
          refine ((mk_le_mk_of_subset hQV).trans h).trans (mk_le_mk_of_subset ?_)
          exact fun w hw ↦ ⟨hw.1.1, subset_closure ⟨hw.1.2, hw.2⟩, hw.2⟩
        have hQU : Q ⊆ U ∩ A := hQV.trans (inter_subset_inter_left _ hVU)
        have hQl : #Q ≤ l := (mk_le_mk_of_subset hQA).trans hAl
        rcases hQl.lt_or_eq with hlt | heq
        · exact ⟨Q, hQU, hQne, (IH _ hlt hQL rfl).fin_of_nat _⟩
        have hκl : κ ≤ l := by
          have := hQL.dispersed univ isOpen_univ (by simpa using hQne)
          rwa [univ_inter, heq] at this
        obtain ⟨B, hB, hBne, hBr⟩ : ∃ B ⊆ Q, B.Nonempty ∧ Res (Fin (n + 1 + 1)) B := by
          rcases hκl.eq_or_lt with rfl | hκl
          · exact exists_res_succ_of_eq hκ hκ₀ hQl hQne hQL n fun B hB ↦
              ih B ((mk_le_mk_of_subset hB).trans hQl)
          · exact exists_res_succ_of_lt hκ hκl hQl hQne hQL.extent (heq ▸ hQd)
              (fun B _ hBl hBL ↦ IH _ hBl hBL rfl) (n + 1) fun B hB ↦
                ih B ((mk_le_mk_of_subset hB).trans hQl)
        exact ⟨B, hB.trans hQU, hBne, hBr⟩
    refine Res.nat_of_fin fun n ↦ ?_
    rcases n with _ | n
    · exact Res.zero A
    · exact key n A hl.le hA

/-- A `T₃` space in which every nonempty open set has more points than the extent has infinitely
many pairwise disjoint dense subsets. -/
theorem op11743 : StrictExtent.omegaResolvableAboveExtent := by
  intro X _ _ h
  have hκ : (succ (Cardinals.extent X)).IsRegular := isRegular_succ (Cardinals.aleph0_le_extent X)
  have hκ₀ : ℵ₀ < succ (Cardinals.extent X) :=
    (Cardinals.aleph0_le_extent X).trans_lt (lt_succ _)
  have hL : Large (succ (Cardinals.extent X)) (univ : Set X) := by
    refine ⟨fun D _ hD ↦ ?_, fun U hU hne ↦ ?_⟩
    · by_contra hno
      have hacc : ∀ x, ¬ AccPt x (𝓟 D) := fun x hx ↦ hno ⟨x, mem_univ x, hx⟩
      have hc : IsClosed D := isClosed_iff_derivedSet_subset D |>.mpr fun x hx ↦
        absurd hx (hacc x)
      have hd : IsDiscrete D := by
        exact isDiscrete_iff_nhdsNE.mpr fun x _ ↦ not_neBot.mp (hacc x)
      exact ((lt_succ _).trans_le hD).not_ge (Cardinals.mk_le_extent hc hd)
    · rw [inter_univ] at hne ⊢
      exact succ_le_of_lt (h U hU hne)
  obtain ⟨D, hD, hd⟩ := hL.res_nat hκ hκ₀
  exact ⟨D, fun n x ↦ (hd n).2 (mem_univ x), fun i j hij ↦ hD i j hij⟩

end TopologyByExample.OpenProblems.Resolved.ExtentResolvability
