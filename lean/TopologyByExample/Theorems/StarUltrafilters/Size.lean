/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Star

/-!
# The size of good ultrafilter spaces and their large intersections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

variable {t : Scale} {K : Type} [TopologicalSpace K] [T2Space K]
    (M : Matrix t K)

theorem Scale.mk_column_eq (t : Scale) : #t.Column = #t.Atom := by
  refine le_antisymm t.mk_column (mk_le_of_injective (f := fun a ↦ ((fun _ ↦ a), a)) ?_)
  exact fun _ _ h ↦ congrArg Prod.snd h

omit [TopologicalSpace K] [T2Space K] in
theorem mk_space_le : #(Space M) ≤ #t.Atom := by
  rw [mk_congr (forget M)]
  let S (f : t.Stage → t.Atom) := {q : Point t | range f ∈ q.val}
  have hc : (univ : Set (Point t)) ⊆ ⋃ f, S f := by
    intro q _
    obtain ⟨A, ha, hm⟩ := q.carried
    obtain ⟨f, rfl⟩ := list_set (ha.trans t.mk_stage.ge)
      (Filter.nonempty_of_mem (f := (q.val : Filter t.Atom)) hm)
    exact mem_iUnion.mpr ⟨f, hm⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hc).trans (small_union t.atom_infinite
    (t.small_functions (t.mk_stage.le.trans t.stage_le_bound) le_rfl)
    fun f ↦ (Point.small_on (range f) (mk_range_le.trans t.mk_stage.le)).trans t.many_atoms.le)

omit [TopologicalSpace K] [T2Space K] in
/-- Even after specifying the compact coordinate and up to the bound
many Boolean entries, there are at least as many possible points as atoms. -/
theorem Full.mk_pattern {X : Type} {e : X → K × (t.Column → Bool)} (h : Full e t.bound)
    (k : K) (F : Set t.Column) (hf : #F ≤ t.bound) (b : t.Column → Bool) :
    #t.Atom ≤ #{x : X | (e x).1 = k ∧ ∀ j ∈ F, (e x).2 j = b j} := by
  classical
  have fd : #t.Atom ≤ #(univ \ F : Set t.Column) := by
    apply large_sdiff t.atom_infinite _ (hf.trans_lt t.many_atoms)
    rw [mk_univ, t.mk_column_eq]
  obtain ⟨i⟩ := (Cardinal.le_def _ _).mp ((mk_index _).le.trans (t.many_atoms.le.trans fd))
  let f : Index t.bound → t.Column := fun a ↦ (i a).val
  have hi : Injective f := Subtype.val_injective.comp i.injective
  have hs : #(F ∪ range f : Set t.Column) ≤ t.bound := (mk_union_le _ _).trans
    (add_le_of_le t.bound_infinite hf (mk_range_le.trans (mk_index _).le))
  let g (A : Set (Index t.bound)) := Function.extend f A.boolIndicator b
  choose x hx hp using fun A ↦ h k _ hs (g A)
  let y (A : Set (Index t.bound)) :
      {x : X | (e x).1 = k ∧ ∀ j ∈ F, (e x).2 j = b j} :=
    ⟨x A, hx A, fun j hj ↦ (hp A j (Or.inl hj)).trans
      (Function.extend_apply' _ _ _ (by rintro ⟨a, rfl⟩; exact (i a).property.2 hj))⟩
  rw [t.mk_atom, ← mk_index t.bound, ← mk_set]
  apply mk_le_of_injective (f := y)
  intro A B hab
  have he := congrArg Subtype.val hab
  change x A = x B at he
  ext a
  have eq (S : Set (Index t.bound)) :
      (e (x S)).2 (f a) = S.boolIndicator a :=
    (hp S _ (Or.inr (mem_range_self a))).trans (hi.extend_apply _ _ _)
  rw [A.mem_iff_boolIndicator a, B.mem_iff_boolIndicator a, ← eq A, ← eq B, he]

/-- This applies to every nonempty Gδ, and even to much longer intersections. -/
theorem mk_inter {I : Type} (hi : #I ≤ t.bound) (U : I → Set (Space M))
    (ho : ∀ i, IsOpen (U i)) (hne : (⋂ i, U i).Nonempty) :
    #(⋂ i, U i) = 2 ^ t.bound := by
  obtain ⟨x, hx⟩ := hne
  choose V hv he using fun i ↦ isOpen_induced_iff.mp
    (show IsOpen[induced (eval M) inferInstance] (U i) from ho i)
  choose F hf hs using fun i ↦ window (hv i)
    (show eval M x ∈ V i by
      change x ∈ eval M ⁻¹' V i
      rw [he]
      exact mem_iInter.mp hx _)
  have hm := small_union t.bound_infinite hi (S := F)
    fun i ↦ (le_aleph0_iff_set_countable.mpr (hf i).countable).trans t.bound_infinite
  rw [← t.mk_atom]
  refine le_antisymm ((mk_set_le _).trans (mk_space_le M)) ?_
  refine (Full.mk_pattern (realize M) (eval M x).1 _ hm (eval M x).2).trans ?_
  refine mk_le_mk_of_subset fun y hy ↦ mem_iInter.mpr fun i ↦ ?_
  rw [← he i]
  exact hs i _ hy.1 (fun j hj ↦ hy.2 j (mem_iUnion.mpr ⟨i, hj⟩))

theorem mk_space : #(Space M) = 2 ^ t.bound := by
  let x := (forget M).symm (Classical.arbitrary (Point t))
  simpa using mk_inter M (mk_le_aleph0.trans t.bound_infinite) (fun _ : ℕ ↦ univ)
    (fun _ ↦ isOpen_univ) ⟨x, by simp⟩

end

end TopologyByExample.StarUltrafilters
