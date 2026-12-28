/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecSplitting
public import TopologyByExample.Theorems.LindelofSigma
import all TopologyByExample.Theorems.NodecPart

/-!
# Hyperconnected open sets in nodec Lindelöf Σ-spaces

A network modulo compact sets controls the points with no open
hyperconnected neighbourhood. Hitting every network member around
a compact set by a closed discrete set disjoint from it would violate
the network property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

private theorem discrete_trace {x : X} {F : Set (Set X)} (he : univ ∈ F)
    (N : ℕ → Set X) (hn : ∀ n, N n ⊆ (hyperconnectedPart X)ᶜ)
    (ht : ∀ W ∈ F, IsOpen W → x ∈ W → ∀ n : ℕ,
      ∃ V : Set X, IsOpen V ∧ x ∉ closure V ∧ W \ closure V ∈ F ∧
        (V ∩ (W ∩ N n)).Infinite)
    {K : Set X} (hf : (K \ hyperconnectedPart X).Finite) :
    ∃ D : Set X, D ⊆ (hyperconnectedPart X)ᶜ ∧ IsDiscrete D ∧ Disjoint K D ∧
      ∀ n, (N n ∩ D).Nonempty := by
  let S := {W : Set X // W ∈ F ∧ IsOpen W ∧ x ∈ W}
  choose V hv hx ho hi using fun n (s : S) ↦ ht s.val s.property.1 s.property.2.1 s.property.2.2 n
  let step (n : ℕ) (s : S) : S :=
    ⟨s.val \ closure (V n s), ho n s, s.property.2.1.sdiff isClosed_closure,
      s.property.2.2, hx n s⟩
  let W : ℕ → S := Nat.rec ⟨univ, he, isOpen_univ, mem_univ _⟩ step
  have ha : Antitone fun n ↦ (W n).val := antitone_nat_of_succ_le fun _ ↦ sdiff_subset
  have hex (n : ℕ) : ∃ y ∈ V n (W n) ∩ ((W n).val ∩ N n), y ∉ K := by
    by_contra! hy
    exact hi n (W n) (hf.subset fun y h ↦ ⟨hy y h, hn n h.2.2⟩)
  choose y hy hyk using hex
  let U (n : ℕ) := (W n).val ∩ V n (W n)
  have hu (n) : y n ∈ U n := ⟨(hy n).2.1, (hy n).1⟩
  have hh {n m : ℕ} (hm : n < m) : Disjoint (U n) (U m) := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    have hs : z ∈ (W (n+1)).val := ha hm hz'.1
    exact hs.2 (subset_closure hz.2)
  refine ⟨range y, forall_mem_range.mpr fun n ↦ hn n (hy n).2.2,
    isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, disjoint_left.mpr ?_, fun n ↦
      ⟨y n, (hy n).2.2, mem_range_self n⟩⟩
  · rintro _ ⟨n, rfl⟩
    refine ⟨U n, (W n).property.2.1.inter (hv n _),
      subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hu n, mem_range_self n⟩)⟩
    rintro _ ⟨hz, m, rfl⟩
    rcases lt_trichotomy n m with h | rfl | h
    · exact (disjoint_left.mp (hh h) hz (hu m)).elim
    · rfl
    exact (disjoint_left.mp (hh h) (hu m) hz).elim
  · rintro _ hk ⟨n, rfl⟩
    exact hyk n hk

/-- In a nodec Lindelöf Σ-space at most countably many points lack
a hyperconnected open neighbourhood. -/
theorem countable_outside_part (h : NodecSpace X) (hl : LindelofSigma X) :
    (hyperconnectedPart X)ᶜ.Countable := by
  have := hl.lindelof
  obtain ⟨M, hm, hk⟩ := hl
  let trim (U : Set X) := U \ hyperconnectedPart X
  obtain ⟨E, hc, F, he, ht⟩ := h.splitting_neighbourhoods (hm.image trim)
    (forall_mem_image.mpr fun _ _ ↦ sdiff_subset_compl _ _)
  refine hc.mono fun x hx ↦ ?_
  by_contra hxe
  obtain ⟨K, hK, hkc, hkn⟩ := hk x
  let C := {U ∈ M | K ⊆ U}
  have : Countable C := (hm.mono (show C ⊆ M from fun _ h ↦ h.1)).to_subtype
  obtain ⟨U, hu, hv, -⟩ := hkn univ Filter.univ_mem
  have : Nonempty C := ⟨U, hu, hv⟩
  obtain ⟨N, hn⟩ := exists_surjective_nat C
  obtain ⟨D, hd, hi, hs, hall⟩ := discrete_trace (x := x) he (fun n ↦ trim (N n).val)
    (fun _ ↦ sdiff_subset_compl _ _) (fun W hw ho hxw n ↦
      ht x hxe W hw ho hxw _ (mem_image_of_mem trim (N n).property.1)
        ⟨(N n).property.2 hK, hx⟩)
    (h.finite_outside_part hkc)
  have hd' := h _ (nowhereDense_of_discrete hi hd)
  obtain ⟨B, hb, hkb, hbd⟩ := hkn _ (hd'.isOpen_compl.mem_nhdsSet.mpr
    (disjoint_left.mp hs))
  obtain ⟨n, hr⟩ := hn ⟨B, hb, hkb⟩
  obtain ⟨y, hy, hyd⟩ := hall n
  rw [hr] at hy
  exact hbd hy.1 hyd

end TopologyByExample.NodecSpace
