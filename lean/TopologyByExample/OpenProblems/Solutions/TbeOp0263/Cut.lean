/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0263.Network

/-!
# Cutting a closure-preserving family by an open neighborhood

For a closed family with closed subunions, choose an open neighborhood of a given
closed set such that on each member of the family, taking the trace commutes with
taking the closure of the neighborhood. To do this, process one incidence level at
a time. Enlarge two disjoint open sides and ensure that every point of their common
boundary already has the required approximation from the first side.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

namespace Stratification

variable (S : Stratification X)

include S in
/-- Enlarge separated sets to disjoint open sets, allowing their closures to touch
only where the original closures do. -/
theorem separate {A B : Set X} (ha : A ⊆ (closure B)ᶜ) (hb : B ⊆ (closure A)ᶜ) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U ⊆ Vᶜ ∧ A ⊆ U ∧ B ⊆ V ∧
      closure U ∩ closure V ⊆ closure A ∩ closure B := by
  let U := S.expand A (closure B)ᶜ
  have hu : closure U ⊆ (closure B)ᶜ ∪ closure A := S.closure_expand_subset _ _
  have hbu : B ⊆ (closure U)ᶜ := by
    intro x hx hx'
    exact (hu hx').elim (fun h => h (subset_closure hx)) (fun h => hb hx h)
  let V := S.expand B (closure U)ᶜ
  refine ⟨U, V, S.isOpen_expand _ _, S.isOpen_expand _ _, subset_compl_comm.mpr ?_,
    S.subset_expand isClosed_closure.isOpen_compl ha,
    S.subset_expand isClosed_closure.isOpen_compl hbu, ?_⟩
  · exact (S.expand_subset _ _).trans (compl_subset_compl.mpr subset_closure)
  · rintro x ⟨hx, hy⟩
    have hxb : x ∈ closure B :=
      (S.closure_expand_subset B (closure U)ᶜ hy).resolve_left fun hn => hn hx
    exact ⟨(hu hx).resolve_left fun hn => hn hxb, hxb⟩

end Stratification

/-! ## Inductive choice of the two open sides -/

namespace Cut

variable {K : ι → Set X}

/-- The point is approximated from inside `U` within each incident member of `K`. -/
def Approached (K : ι → Set X) (U : Set X) (x : X) : Prop :=
  ∀ i, x ∈ K i → x ∈ closure (U ∩ K i)

/-- Previously established approximations persist on enlarging the open side. -/
theorem Approached.mono {U V : Set X} {x : X} (h : Approached K U x) (hu : U ⊆ V) :
    Approached K V x := fun i hi => closure_mono (inter_subset_inter_left _ hu) (h i hi)

/-- Disjoint open sides with control of their common boundary. -/
structure Sides (K : ι → Set X) where
  /-- The side from which to approximate. -/
  u : Set X
  /-- The side to be avoided. -/
  v : Set X
  /-- Openness on the first side. -/
  left : IsOpen u
  /-- Openness on the second side. -/
  right : IsOpen v
  /-- The sides are disjoint. -/
  disj : u ⊆ vᶜ
  /-- The common boundary is already approached on each incident member. -/
  good : ∀ ⦃x⦄, x ∈ closure u → x ∈ closure v → Approached K u x

/-- Both sides are enlarged and the next level is dealt with. -/
def Step (D : Strata K) (m : ℕ) (a b : Sides K) : Prop :=
  a.u ⊆ b.u ∧ a.v ⊆ b.v ∧
    ∀ ⦃x⦄, x ∈ ⋃ P, D.d m P → x ∉ b.v → Approached K b.u x

variable (S : Stratification X) (D : Strata K)

include S in
/-- Start with disjoint closures. -/
theorem start {F W : Set X} (hf : IsClosed F) (hw : IsOpen W) (h : F ⊆ W) :
    ∃ a : Sides K, F ⊆ a.u ∧ Wᶜ ⊆ a.v := by
  have ha : F ⊆ (closure Wᶜ)ᶜ := by rwa [hw.isClosed_compl.closure_eq, compl_compl]
  have hb : Wᶜ ⊆ (closure F)ᶜ := by rw [hf.closure_eq]; exact compl_subset_compl.mpr h
  obtain ⟨U, V, hu, hv, hd, hfu, hwv, hc⟩ := S.separate ha hb
  refine ⟨⟨U, V, hu, hv, hd, ?_⟩, hfu, hwv⟩
  intro x hx hy
  have hh := hc ⟨hx, hy⟩
  rw [hf.closure_eq, hw.isClosed_compl.closure_eq] at hh
  exact (hh.2 (h hh.1)).elim

include S in
/-- Decide the next level by a relatively open part on the first side, and the
complement of its relative closure on the second. The only new points of contact
lie in that closure. -/
theorem step (m : ℕ) (a : Sides K) : ∃ b : Sides K, Step D m a b := by
  let L := ⋃ P, D.d m P
  let C := closure a.u \ closure a.v
  let E := closure a.v \ closure a.u
  let W := S.expand C (closure a.v)ᶜ
  have hw : IsOpen W := S.isOpen_expand _ _
  have hcw : C ⊆ W := S.subset_expand isClosed_closure.isOpen_compl fun _ h => h.2
  have hwe : E ⊆ (closure W)ᶜ := by
    intro x hx hh
    rcases S.closure_expand_subset C (closure a.v)ᶜ hh with h | h
    · exact h hx.1
    · exact hx.2 (closure_minimal (show C ⊆ closure a.u from sdiff_subset) isClosed_closure h)
  let A := C ∪ (W ∩ L)
  let B := E ∪ (L \ closure A)
  have haw : A ⊆ W := union_subset hcw inter_subset_left
  have ha : A ⊆ (closure B)ᶜ := by
    refine haw.trans (avoids_closure hw ?_)
    intro x hx hh
    rcases hh with h | h
    · exact hwe h (subset_closure hx)
    · exact h.2 (subset_closure (.inr ⟨hx, h.1⟩))
  have hb : B ⊆ (closure A)ᶜ :=
    union_subset (hwe.trans (compl_subset_compl.mpr (closure_mono haw))) fun _ h => h.2
  obtain ⟨U, V, hu, hv, hd, hau, hbv, hc⟩ := S.separate ha hb
  have hleft : a.u ⊆ U := by
    intro x hx
    exact hau (.inl ⟨subset_closure hx, avoids_closure a.left a.disj hx⟩)
  have hright : a.v ⊆ V := by
    intro x hx
    exact hbv (.inl ⟨subset_closure hx, avoids_closure a.right (subset_compl_comm.mp a.disj) hx⟩)
  have hgood : ∀ ⦃x⦄, x ∈ closure A → Approached K U x := by
    intro x hx
    change x ∈ closure (C ∪ W ∩ L) at hx
    rw [closure_union] at hx
    rcases hx with hx | hx
    · have hxu := closure_minimal (show C ⊆ closure a.u from sdiff_subset) isClosed_closure hx
      by_cases hxv : x ∈ closure a.v
      · exact (a.good hxu hxv).mono hleft
      · exact fun i hi => subset_closure ⟨hau (.inl ⟨hxu, hxv⟩), hi⟩
    · have hxl : x ∈ L := closure_minimal inter_subset_right (D.closed_level m) hx
      intro i hi
      obtain ⟨N, hn, hxn, hnK⟩ := D.local_subset hxl hi
      refine closure_mono ?_ (hn.inter_closure ⟨hxn, hx⟩)
      exact fun y hy => ⟨hau (.inr hy.2), hnK ⟨hy.1, hy.2.2⟩⟩
  refine ⟨⟨U, V, hu, hv, hd, fun _ hx hy => hgood (hc ⟨hx, hy⟩).1⟩, hleft, hright, ?_⟩
  intro x hx hx'
  apply hgood
  by_contra hh
  exact hx' (hbv (.inr ⟨hx, hh⟩))

end Cut

/-- The union of the first sides is open, avoids every second side, and has the
specified approximation property everywhere on its closure. -/
theorem exists_cut (S : Stratification X) {K : ι → Set X} (D : Strata K)
    {F W : Set X} (hf : IsClosed F) (hw : IsOpen W) (h : F ⊆ W) :
    ∃ U, IsOpen U ∧ F ⊆ U ∧ U ⊆ W ∧ ∀ ⦃x⦄, x ∈ closure U → Cut.Approached K U x := by
  obtain ⟨a, hfa, hwa⟩ := Cut.start (K := K) S hf hw h
  choose next hnext using Cut.step S D
  let b : ℕ → Cut.Sides K := Nat.rec a next
  have hs (m : ℕ) : Cut.Step D m (b m) (b (m + 1)) := hnext m (b m)
  have hum : Monotone fun m => (b m).u := monotone_nat_of_le_succ fun m => (hs m).1
  have hvm : Monotone fun m => (b m).v := monotone_nat_of_le_succ fun m => (hs m).2.1
  let U := ⋃ m, (b m).u
  have hdis (n : ℕ) : (b n).v ⊆ (closure U)ᶜ := by
    refine avoids_closure (b n).right (subset_compl_comm.mpr (iUnion_subset ?_))
    intro m x hx hy
    exact (b (max m n)).disj (hum (le_max_left _ _) hx) (hvm (le_max_right _ _) hy)
  refine ⟨U, isOpen_iUnion fun m => (b m).left, hfa.trans (subset_iUnion (fun m => (b m).u) 0),
    ?_, ?_⟩
  · intro x hx
    by_contra hh
    exact hdis 0 (hwa hh) (subset_closure hx)
  · intro x hx
    obtain ⟨m, P, hp⟩ := D.cover x
    have hh := (hs m).2.2 (mem_iUnion.mpr ⟨P, hp⟩) (fun hv => hdis (m + 1) hv hx)
    exact hh.mono (subset_iUnion (fun m => (b m).u) (m + 1))

/-- At any one closure-preserving level, the neighborhood can be chosen so that
intersecting with it preserves closure preservation. -/
theorem exists_cp_cut (S : Stratification X) {B : ι → Set X} (hcp : IsClosurePreserving B)
    {F W : Set X} (hf : IsClosed F) (hw : IsOpen W) (h : F ⊆ W) :
    ∃ U, IsOpen U ∧ F ⊆ U ∧ U ⊆ W ∧ IsClosurePreserving (fun i => U ∩ B i) := by
  obtain ⟨D⟩ := exists_strata S.exhaustion (fun _ => isClosed_closure) (closed_subunion hcp)
  obtain ⟨U, hu, hfu, huw, happ⟩ := exists_cut S D hf hw h
  refine ⟨U, hu, hfu, huw, cp_of_subset ?_⟩
  intro J x hx
  have hxU : x ∈ closure U := closure_mono (iUnion₂_subset fun _ _ => inter_subset_left) hx
  have hxB : x ∈ closure (⋃ i ∈ J, B i) :=
    closure_mono (iUnion₂_mono fun _ _ => inter_subset_right) hx
  rw [hcp J] at hxB
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxB
  exact mem_iUnion₂.mpr ⟨i, hi, closure_minimal hu.inter_closure isClosed_closure
    (happ hxU i hxi)⟩

end TopologyByExample.OpenProblems.Op0263
