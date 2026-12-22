/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Door

/-!
# Two finiteness criteria for Artinian spaces

A finite dense set determines every regular open set by its trace. A finite
dense set in a subspace contains every isolated point of that subspace.
These observations bound the topology of a semiregular Artinian space and
the size of an Artinian space of finite Cantor–Bendixson rank.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

/-- The trace on a finite dense set gives only finitely many regular open sets. -/
theorem finite_regular_opens_of_dense {F : Set X} (hF : F.Finite) (hd : Dense F) :
    {s : Set X | IsRegularOpen s}.Finite := by
  refine (hF.powerset.image fun S ↦ interior (closure S)).subset ?_
  intro U hU
  have h : IsRegularOpen U := hU
  refine ⟨U ∩ F, inter_subset_right, ?_⟩
  have he : closure (U ∩ F) = closure U :=
    (closure_mono inter_subset_left).antisymm
      (closure_minimal (hd.open_subset_closure_inter h.isOpen) isClosed_closure)
  change interior (closure (U ∩ F)) = U
  rw [he]
  exact h

/-- In a semiregular Artinian space the finite regular-open basis gives a finite topology. -/
theorem finiteOpens_of_semiregular [ArtinianSpace X] [SemiregularSpace X] :
    Finite (Opens X) := by
  obtain ⟨F, _, hF, hd⟩ := finite_dense (univ : Set X)
  have hr := finite_regular_opens_of_dense hF (fun x ↦ hd (mem_univ x))
  have hb := (semiregularSpace_iff_isRegularOpen (X := X)).mp inferInstance
  have h : {U : Set X | IsOpen U}.Finite := by
    refine (hr.powerset.image sUnion).subset ?_
    intro U hU
    exact ⟨{s ∈ {s : Set X | IsRegularOpen s} | s ⊆ U}, fun _ hs ↦ hs.1,
      (hb.open_eq_sUnion' hU).symm⟩
  have := h.to_subtype
  exact Finite.of_injective (fun U : Opens X ↦ (⟨U, U.isOpen⟩ : {U : Set X | IsOpen U}))
    fun _ _ he ↦ SetLike.coe_injective (congrArg Subtype.val he)

/-- Only finitely many points of any subset are isolated in that subset. -/
theorem finite_isolated [ArtinianSpace X] (s : Set X) : (s \ cbDerivedSet s).Finite := by
  obtain ⟨F, hs, hf, hd⟩ := finite_dense s
  refine hf.subset fun x hx ↦ by_contra fun hn ↦ hx.2 ⟨hx.1, closure_mono ?_ (hd hx.1)⟩
  exact fun y hy ↦ ⟨hs hy, fun (he : y = x) ↦ hn (he ▸ hy)⟩

/-- Each of the finitely many Cantor–Bendixson layers is finite. -/
theorem finite_of_finiteRank [ArtinianSpace X] [FiniteCantorBendixsonRankSpace X] :
    Finite X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  suffices aux : ∀ k, (cbDerivedSetIter k (univ : Set X)).Finite → Finite X by
    exact aux n (hn.symm ▸ finite_empty)
  intro k
  induction k with
  | zero => exact finite_univ_iff.mp
  | succ k ih =>
    intro h
    apply ih
    refine ((finite_isolated (cbDerivedSetIter k univ)).union h).subset ?_
    intro x hx
    exact or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, hn⟩

end TopologyByExample.ArtinianSpace
