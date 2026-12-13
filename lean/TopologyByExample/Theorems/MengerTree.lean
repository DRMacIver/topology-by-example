/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Spaces.DuncanSpace

/-!
# Finite selections on trees of countable open covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MengerMore

open CoverGames

variable {X S : Type} [TopologicalSpace X]

/-- An increasing sequence of open sets covering the space. -/
structure Sweep (X : Type) [TopologicalSpace X] where
  /-- The member at each index of the cover. -/
  sets : ℕ → Set X
  opened : ∀ n, IsOpen (sets n)
  mono : Monotone sets
  full : ∀ x, ∃ n, x ∈ sets n

/-- In increasing covers finite selections can be replaced by one bound. -/
theorem bounded (V : ℕ → Sweep X) (h : Wins .point .fin .sequence X) :
    ∃ b : ℕ → ℕ, ∀ x, ∃ n, x ∈ (V n).sets (b n) := by
  classical
  let U n := range (V n).sets
  have hu (n : ℕ) : Legal .point (U n) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (V n).opened,
      fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨k, hk⟩ := (V n).full x
    exact ⟨_, mem_range_self k, singleton_subset_iff.mpr hk⟩
  obtain ⟨F, -, hf⟩ := h.out
  obtain ⟨hs, hc⟩ := hf U hu
  have aux (n : ℕ) : ∃ b, ∀ A ∈ F U n, A ⊆ (V n).sets b := by
    choose! f hsel using fun A (ha : A ∈ F U n) ↦ (hs n).1 ha
    have hfin : (F U n).Finite := (hs n).2
    obtain ⟨b, hb⟩ := (hfin.image f).bddAbove
    exact ⟨b, fun A ha ↦ (hsel A ha) ▸ (V n).mono (hb (mem_image_of_mem f ha))⟩
  choose b hb using aux
  refine ⟨b, fun x ↦ ?_⟩
  obtain ⟨A, ha, hx⟩ := hc {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  exact ⟨n, hb n A hn (hx (mem_singleton x))⟩

/-- Duncan's sequences can grow faster than any prescribed bounds. -/
theorem duncan : ¬Wins .point .fin .sequence DuncanSpace := by
  intro h
  let V (n : ℕ) : Sweep DuncanSpace :=
    { sets := fun k ↦ {x | x.val.1 n ≤ k}
      opened := fun k ↦ (isOpen_discrete (Iic k)).preimage
        ((continuous_apply n).comp DuncanSpace.continuous_sequence)
      mono := fun _ _ h _ hx ↦ le_trans hx h
      full := fun x ↦ ⟨x.val.1 n, le_refl (x.val.1 n)⟩ }
  obtain ⟨b, hb⟩ := bounded V h
  obtain ⟨n, hn⟩ := hb (DuncanSpace.sparsePoint b)
  exact (DuncanSpace.bound_sparseAbove b n).not_ge hn

/-- At a node, admit points covered by some initial move j ≤ k for which
all responses up to j lead to points admitted by the corresponding child. -/
private def combine (U : Sweep X) (V : ℕ → Sweep X) : Sweep X where
  sets k := ⋃ j ≤ k, U.sets j ∩ ⋂ i ∈ Finset.Iic j, (V i).sets k
  opened k := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (U.opened j).inter
    (isOpen_biInter_finset (s := Finset.Iic j) (fun i _ ↦ (V i).opened k))
  mono := by
    intro k l h x hx
    obtain ⟨j, hj, hx, hm⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨j, hj.trans h, hx,
      mem_iInter₂.mpr fun i hi ↦ (V i).mono h (mem_iInter₂.mp hm i hi)⟩
  full x := by
    obtain ⟨j, hj⟩ := U.full x
    choose k hk using fun i ↦ (V i).full x
    obtain ⟨m, hm⟩ := ((finite_Iic j).image k).bddAbove
    exact ⟨max m j, mem_iUnion₂.mpr ⟨j, le_max_right .., hj, mem_iInter₂.mpr fun i hi ↦
      (V i).mono ((hm (mem_image_of_mem _ (Finset.mem_Iic.mp hi))).trans (le_max_left ..)) (hk i)⟩⟩


private def depth (U : S → Sweep X) (next : S → ℕ → S) : ℕ → S → Sweep X
  | 0, s => U s
  | n+1, s => combine (U s) (fun k ↦ depth U next n (next s k))

/-- A tree of increasing covers refutes Menger when every branch misses a point. -/
theorem tree (U : S → Sweep X) (next : S → ℕ → S) (root : S)
    (miss : ∀ b : ℕ → ℕ, ∃ (s : ℕ → S) (x : X), s 0 = root ∧
      (∀ i, s (i+1) = next (s i) (b i)) ∧ ∀ i, x ∉ (U (s i)).sets (b i)) :
    ¬Wins .point .fin .sequence X := by
  intro h
  obtain ⟨b, hb⟩ := bounded (fun n ↦ depth U next n root) h
  obtain ⟨s, x, h0, hs, hx⟩ := miss b
  have aux (n i : ℕ) : x ∉ (depth U next n (s i)).sets (b (i+n)) := by
    induction n generalizing i with
    | zero => exact hx i
    | succ n ih =>
      intro ht
      obtain ⟨j, _, hj, hm⟩ := mem_iUnion₂.mp ht
      have hlt : b i < j := lt_of_not_ge fun h ↦ hx i ((U (s i)).mono h hj)
      apply ih (i+1)
      rw [hs, show i+1+n = i+(n+1) by omega]
      exact mem_iInter₂.mp hm _ (Finset.mem_Iic.mpr hlt.le)
  obtain ⟨n, hn⟩ := hb x
  exact aux n 0 (by simpa [h0] using hn)

end TopologyByExample.MengerMore
