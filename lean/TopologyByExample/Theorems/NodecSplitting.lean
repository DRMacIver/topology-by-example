/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecPart
import all TopologyByExample.Theorems.NodecPart

/-!
# Splitting sets outside the hyperconnected part

A countable family of sets outside the open hyperconnected pieces has
a countable exceptional set of points. At every other point, members
containing it can be hit by a discrete set avoiding any prescribed
finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- A nowhere dense set in a Lindelöf nodec space is countable. -/
theorem countable_nowhere [LindelofSpace X] (h : NodecSpace X) {D : Set X}
    (hd : IsNowhereDense D) : D.Countable :=
  (h _ hd).isLindelof.countable_of_isDiscrete (iff_discrete.mp h _ hd)

private theorem infinite_trace {A V : Set X} (hs : A ⊆ (hyperconnectedPart X)ᶜ)
    (hv : IsOpen V) (hn : V.Nonempty) (hc : V ⊆ closure A) : (V ∩ A).Infinite := by
  intro hf
  have hm {D : Set X} (hd : D.Finite) (hs : D ⊆ (hyperconnectedPart X)ᶜ) :
      IsNowhereDense D := by
    induction D, hd using Set.Finite.induction_on with
    | empty => exact isNowhereDense_empty
    | @insert y D _ _ ih =>
      rw [insert_eq]
      exact (nowhereDense_of_preirreducible isPreirreducible_singleton
        (singleton_subset_iff.mpr (hs (mem_insert y D)))).union
        (ih ((subset_insert _ _).trans hs))
  have he := hm hf (inter_subset_right.trans hs)
  have ht : V ⊆ interior (closure (V ∩ A)) :=
    interior_maximal (fun y hy ↦ hv.inter_closure ⟨hy, hc hy⟩) hv
  exact hn.ne_empty (subset_empty_iff.mp (ht.trans he.subset))

private theorem split_exists {A : Set X} (hs : A ⊆ (hyperconnectedPart X)ᶜ)
    {x : X} (hx : x ∈ interior (closure A)) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ (U ∩ A).Infinite ∧ (V ∩ A).Infinite := by
  let T := interior (closure A)
  have hn : ¬IsPreirreducible T := by
    intro ht
    exact closure_minimal hs open_part.isClosed_compl (interior_subset hx)
      ⟨T, isOpen_interior, hx, ht⟩
  rw [IsPreirreducible] at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, h₁, h₂, h₃⟩ := hn
  have htu : IsOpen (T ∩ U) := isOpen_interior.inter hu
  have htv : IsOpen (T ∩ V) := isOpen_interior.inter hv
  exact ⟨_, _, htu, htv, disjoint_left.mpr (fun y hy hz ↦
    eq_empty_iff_forall_notMem.mp h₃ y ⟨hy.1, hy.2, hz.2⟩),
    infinite_trace hs htu h₁ (inter_subset_left.trans interior_subset),
    infinite_trace hs htv h₂ (inter_subset_left.trans interior_subset)⟩

private theorem neighbourhoods (M : Set (Set X)) (hm : M.Countable)
    (s : Set X → Bool → Set X) :
    ∃ F : Set (Set X), F.Countable ∧ univ ∈ F ∧
      ∀ W ∈ F, ∀ N ∈ M, ∀ b, W \ closure (s (W ∩ N) b) ∈ F := by
  let T (n : ℕ) : Set (Set X) := Nat.rec {univ}
    (fun _ S ↦ ⋃ W ∈ S, ⋃ N ∈ M, range fun b ↦ W \ closure (s (W ∩ N) b)) n
  have ht (n : ℕ) : (T n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact ih.biUnion fun _ _ ↦ hm.biUnion fun _ _ ↦ countable_range _
  refine ⟨_, countable_iUnion ht, mem_iUnion.mpr ⟨0, rfl⟩, fun W hw N hn b ↦ ?_⟩
  obtain ⟨n, hu⟩ := mem_iUnion.mp hw
  exact mem_iUnion.mpr ⟨n+1, mem_biUnion hu (mem_biUnion hn (mem_range_self b))⟩

private theorem countable_error [LindelofSpace X] (h : NodecSpace X) (A : Set X) :
    (frontier (closure A)).Countable :=
  h.countable_nowhere (isClosed_frontier.isNowhereDense_iff.mpr
    (interior_frontier isClosed_closure))

/-- Apart from countably many points, any network member containing the
point can be met infinitely often by an open set avoiding a smaller
neighbourhood from a fixed family. -/
theorem splitting_neighbourhoods [LindelofSpace X] (h : NodecSpace X)
    {M : Set (Set X)} (hm : M.Countable) (hs : ∀ N ∈ M, N ⊆ (hyperconnectedPart X)ᶜ) :
    ∃ E : Set X, E.Countable ∧ ∃ F : Set (Set X), univ ∈ F ∧
      ∀ x ∉ E, ∀ W ∈ F, IsOpen W → x ∈ W → ∀ N ∈ M, x ∈ N →
        ∃ V : Set X, IsOpen V ∧ x ∉ closure V ∧ W \ closure V ∈ F ∧
          (V ∩ (W ∩ N)).Infinite := by
  classical
  have aux (A : Set X) (ha : A ⊆ (hyperconnectedPart X)ᶜ)
      (hn : (interior (closure A)).Nonempty) :
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
        (U ∩ A).Infinite ∧ (V ∩ A).Infinite :=
    split_exists ha hn.choose_spec
  choose! U V hu hv hd hi hj using aux
  let s (A : Set X) (b : Bool) := if b then U A else V A
  obtain ⟨F, hf, he, ht⟩ := neighbourhoods M hm s
  let bad (A : Set X) := frontier (closure A) ∪ frontier (closure (U A))
  have hb (A) : (bad A).Countable := (h.countable_error _).union (h.countable_error _)
  refine ⟨_, hf.biUnion (fun W _ ↦ hm.biUnion fun N _ ↦ hb (W ∩ N)), F, he, ?_⟩
  intro x hx W hw _ hwx N hn hnx
  let A := W ∩ N
  have hxm : x ∉ bad A := fun hm ↦ hx (mem_biUnion hw (mem_biUnion hn hm))
  have ht' : A ⊆ (hyperconnectedPart X)ᶜ := inter_subset_right.trans (hs N hn)
  have hxi : x ∈ interior (closure A) := by
    by_contra hi
    exact hxm (.inl ⟨subset_closure (subset_closure ⟨hwx, hnx⟩), hi⟩)
  have ha : (interior (closure A)).Nonempty := ⟨x, hxi⟩
  by_cases hxu : x ∈ closure (U A)
  · have hxt : x ∈ interior (closure (U A)) :=
      by_contra fun hn ↦ hxm (.inr ⟨subset_closure hxu, hn⟩)
    refine ⟨_, hv A ht' ha, ?_, ht W hw N hn false, hj A ht' ha⟩
    intro hxv
    obtain ⟨y, hy, hyv⟩ := mem_closure_iff.mp hxv _ isOpen_interior hxt
    obtain ⟨z, hz, hzu⟩ := mem_closure_iff.mp (interior_subset hy) _ (hv A ht' ha) hyv
    exact disjoint_left.mp (hd A ht' ha) hzu hz
  exact ⟨_, hu A ht' ha, hxu, ht W hw N hn true, hi A ht' ha⟩

end TopologyByExample.NodecSpace
