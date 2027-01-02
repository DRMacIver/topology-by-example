/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottPieces
public import TopologyByExample.Theorems.CoherentLocalScottFamilies
import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Starting a compact piece in a dense open set

Choose a maximal family of simultaneously avoidable saturated sets.
We arrange that each predecessor of the bound inside the open set
shares lower bounds there with a set outside the family. This property
persists under refinement. It lets us start the next piece inside a
prescribed dense open set with each of its points sharing such a lower
bound with a given predecessor.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set TopologyByExample.CoherentScott TopologyByExample.ScottDenseLower

namespace TopologyByExample.FirstCountableScott

variable {X : Type*} [TopologicalSpace X] {I : Set (Set X)} {W : Window X}

/-- All predecessors of the bound in the window have a set of
compatible points outside the avoidable family. -/
@[expose] def Piece.Viable (p : Piece W) (I : Set (Set X)) : Prop :=
  ∀ d ∈ W.region, SpecLE d p.bound → saturation (W.region ∩ closure {d}) ∉ I

/-- Refining the piece decreases its bound. -/
theorem Piece.Viable.mono {p q : Piece W} (h : p.Viable I) (hq : q.Refines p) :
    q.Viable I :=
  fun d hd hle ↦ h d hd (hle.trans hq.le)

variable [LocallyCompactSpace X]

private theorem window_inside {U : Set X} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ K : Set X, IsCompact K ∧ K ⊆ U ∧
      ∃ W : Window X, W.region.Nonempty ∧ W.region ⊆ K := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨K, hk, hxk, hK⟩ :=
    exists_compact_between (isCompact_singleton (x := x)) hu (singleton_subset_iff.mpr hx)
  let T := {A : Set X // IsCompact A ∧ A ⊆ interior K}
  have step (A : T) : ∃ B : T, A.val ⊆ interior B.val := by
    obtain ⟨B, hb, hab, hbk⟩ := exists_compact_between A.property.1 isOpen_interior A.property.2
    exact ⟨⟨B, hb, hbk⟩, hab⟩
  choose f hf using step
  let L : ℕ → T := Nat.rec ⟨{x}, isCompact_singleton, hxk⟩ fun _ ↦ f
  let V := ⋃ n, interior (L n).val
  have hs (n) : (L n).val ⊆ V :=
    (hf (L n)).trans (subset_iUnion (fun j ↦ interior (L j).val) (n + 1))
  let W : Window X :=
    { region := V
      isOpen := isOpen_iUnion fun _ ↦ isOpen_interior
      level := fun n ↦ (L n).val
      compact := fun n ↦ (L n).property.1
      inside := fun n ↦ hf (L n)
      sub := hs
      exhausts := fun y hy ↦
        let ⟨n, hn⟩ := mem_iUnion.mp hy
        ⟨n, interior_subset hn⟩ }
  refine ⟨K, hk, hK, W, ⟨x, hs 0 (mem_singleton _)⟩, ?_⟩
  intro y hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  exact interior_subset ((L n).property.2 (interior_subset hn))

variable [ScottTopologySpace X]

/-- In each nonempty open set there is a viable piece avoiding a
specified member of the family. Remove the bad points on each compact
level, then avoid all the resulting exceptions at the bound. -/
theorem exists_viable (hi : Avoidable univ I) {U B : Set X}
    (hu : IsOpen U) (hne : U.Nonempty) (hb : B ∈ I) :
    ∃ (W : Window X) (p : Piece W), p.Viable I ∧ p.carrier ⊆ U \ B := by
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  obtain ⟨K, hk, hK, W, hn, hw⟩ := window_inside hu hne
  choose C hc hgood using fun n ↦ hi.remove_bad isClosed_univ W.isOpen
    (compact_wayBelow (W.compact n) (W.sub n))
  obtain ⟨b, h, havoid⟩ := hi.avoid_seq isClosed_univ (fun n ↦ B ∪ C n)
    (fun n ↦ hi.union_mem hb (hc n)) W.isOpen (by rwa [univ_inter])
  have hcov : Covers W.region b (K ∩ closure {b}) :=
    fun z hz hle ↦ ⟨z, ⟨hw hz, hle⟩, specLE_refl _⟩
  let p : Piece W := ⟨_, hk.inter_right isClosed_closure, b, h.2, fun _ ha ↦ ha.2, hcov⟩
  refine ⟨W, p, ?_, ?_⟩
  · intro d hd hdb
    obtain ⟨n, hn⟩ := W.exhausts d hd
    exact hgood n d ⟨mem_univ _, hn⟩ fun hd' ↦ havoid n (Or.inr
      (isSaturated_iff_forall_specLE.mp (hi.saturated (hc n)) _ hd' _ hdb))
  · exact fun a ha ↦ ⟨hK ha.1, fun ha' ↦ havoid 0 (Or.inl
      (isSaturated_iff_forall_specLE.mp (hi.saturated hb) a ha' b ha.2))⟩

/-- Each point of the next piece has a common lower bound in the old
window with the old bound. -/
theorem Piece.Viable.next {p : Piece W} (h : p.Viable I) (hi : Maximal (Avoidable univ) I)
    {G : Set X} (ho : IsOpen G) (hd : Dense G) :
    ∃ (V : Window X) (q : Piece V), q.Viable I ∧ q.carrier ⊆ G ∧
      ∀ x ∈ q.carrier, ∃ z ∈ W.region, SpecLE z p.bound ∧ SpecLE z x := by
  obtain ⟨B, hb, U, hu, hn, hcov⟩ :=
    cover_of_notMem hi (isSaturated_saturation _) (h p.bound p.mem (specLE_refl _))
  obtain ⟨V, q, hq, hs⟩ := exists_viable hi.prop (hu.inter ho)
    (dense_iff_inter_open.mp hd U hu hn.right) hb
  refine ⟨V, q, hq, fun _ ha ↦ (hs ha).1.2, fun x hx ↦ ?_⟩
  obtain ⟨z, hz, hzx⟩ := mem_saturation_iff.mp
    ((hcov ⟨mem_univ _, (hs hx).1.1⟩).resolve_left (hs hx).2)
  exact ⟨z, hz.1, hz.2, hzx⟩

end TopologyByExample.FirstCountableScott
