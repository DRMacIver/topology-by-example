/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinChains
public import TopologyByExample.Theorems.ArtinianInitialChainsProduct
public import TopologyByExample.Theorems.ArtinianMarkedCutControl
import TopologyByExample.Theorems.CutMore
import TopologyByExample.Theorems.LeafBundle025
import Mathlib.Tactic.TypeStar

/-!
# Marks over all minimal points in a product

Take the closed points of the first factor paired with the isolated
points of the second. A sufficiently long chain at each minimum makes
the set of marks invariant. These chains also give control of every
stabiliser using points neither isolated nor closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.MultiMarks

open MinChains (Marks)
open MarkedFibres.InfiniteBase (Controlled)
open RigidChainProduct

/-- Indices consisting of a closed point of the base and a minimum in the fibre. -/
abbrev Indices (F Y : Type*) [TopologicalSpace F] [TopologicalSpace Y] :=
  closedPoints F × Marks Y

variable {F Y : Type*} [TopologicalSpace F] [TopologicalSpace Y]

/-- The point at which to attach a chain or branch. -/
@[expose] def point (i : Indices F Y) : F × Y := (i.1.val, i.2.val)

/-- The marks form an antichain. -/
theorem antichain (i j : Indices F Y) (h : point i ⤳ point j) : i = j :=
  Prod.ext (Subtype.ext (show j.1.val = i.1.val from
    (specializes_prod.mp h).1.mem_closed i.1.property (mem_singleton _)).symm)
    (MinChains.incomparable i.2 j.2 (specializes_prod.mp h).2)

/-- Projection to the second factor is enough for control whenever all
symmetries preserve the vertical lines. -/
theorem controlled_product (hl : PreservesLines F Y) (hc : Controlled (univ : Set Y)) :
    Controlled (univ : Set (F × Y)) := by
  rintro ⟨x, y⟩ _
  obtain ⟨z, hz, he⟩ := hc y (mem_univ _)
  have hi : Prod.mk x ⁻¹' ({(x, z)} : Set (F × Y)) = {z} := by ext; simp
  have ht : Continuous (Prod.mk x : Y → F × Y) := continuous_const.prodMk continuous_id
  refine ⟨(x, z), ⟨fun h ↦ hz.1 (hi ▸ h.preimage ht), fun h ↦ hz.2 (hi ▸ h.preimage ht)⟩,
    fun e h ↦ ?_⟩
  have hfst := congrArg Prod.fst h
  exact Prod.ext ((hl e x y z).trans hfst)
    (he (fibreOfLines hl e x z) (congrArg Prod.snd h))

/-- A mark can be controlled using the top of its initial chain. -/
theorem controlled {k : ℕ} (h : InitialChains Y k) (hn : ¬HasClosedPoint Y) :
    Controlled (univ : Set Y) := by
  intro b _
  by_cases hb : IsOpen ({b} : Set Y)
  · obtain ⟨f, he, hl, _, hs⟩ := h b fun _ hw ↦ hw.mem_open hb (mem_singleton _)
    let t : Fin (k + 2) := Fin.last _
    have ht : b ⤳ f t := he ▸ (hl 0 t).mpr (Fin.zero_le _)
    refine ⟨f t, ⟨?_, fun hc ↦ hn ⟨_, hc⟩⟩, fun e hfix ↦ ?_⟩
    · intro ho
      have he' : f 0 = f t := he.trans (ht.mem_open ho (mem_singleton _))
      have hz := (hl t 0).mp (by rw [he'])
      have : k + 1 ≤ 0 := hz
      omega
    have hm : e b ⤳ f t := hfix ▸ ht.map e.continuous
    obtain ⟨j, hj⟩ := hs t (e b) hm
    have he' : IsOpen ({e b} : Set Y) := by
      simpa only [image_singleton] using e.isOpenMap _ hb
    have hb' : b ⤳ e b := by rw [← hj, ← he]; exact (hl 0 j).mpr (Fin.zero_le _)
    exact (show b = e b from hb'.mem_open he' (mem_singleton _)).symm
  exact ⟨b, ⟨hb, fun h ↦ hn ⟨_, h⟩⟩, fun _ h ↦ h⟩

/-- The old product has no cut points even for a singleton first factor. -/
theorem no_cut [Nontrivial Y] [UltraconnectedSpace Y] (hn : ¬HasClosedPoint Y) :
    ¬HasCutPoint (F × Y) := by
  intro h
  rcases subsingleton_factor_of_hasCutPoint h with hf | hy
  · have : UltraconnectedSpace (F × Y) := by
      refine ultraconnectedSpace_iff_exists_specializes.mpr fun p q ↦ ?_
      obtain ⟨z, hz, ht⟩ := ultraconnectedSpace_iff_exists_specializes.mp
        (inferInstance : UltraconnectedSpace Y) p.2 q.2
      exact ⟨(p.1, z), specializes_prod.mpr ⟨specializes_rfl, hz⟩,
        specializes_prod.mpr ⟨by rw [Subsingleton.elim q.1 p.1], ht⟩⟩
    exact ChainAttachment.product_no_closed (F := F) hn HasCutPoint.closed_of_ultraconnected
  exact false_of_nontrivial_of_subsingleton Y

/-- Two distinct isolated points with a common specialisation preclude
extremal disconnectedness. -/
theorem not_extremal {p q z : Y} (hn : p ≠ q) (hp : IsOpen ({p} : Set Y))
    (hq : IsOpen ({q} : Set Y)) (hs : p ⤳ z) (ht : q ⤳ z) : ¬ExtremallyDisconnected Y := by
  intro h
  have hm := ht.mem_open (h.open_closure _ hp) (specializes_iff_mem_closure.mp hs)
  exact hn ((specializes_iff_mem_closure.mpr hm).mem_open hq (mem_singleton _))

variable [Finite F] [ArtinianSpace Y]

/-- There are finitely many marks. -/
theorem finite : Finite (Indices F Y) := by
  have : Finite (Marks Y) := MinChains.finite_marks
  infer_instance

/-- Homeomorphisms preserving vertical lines permute all the marks. -/
theorem permuted (hl : PreservesLines F Y) (e : F × Y ≃ₜ F × Y) :
    ∃ s : Equiv.Perm (Indices F Y), ∀ i, e (point i) = point (s i) := by
  have : Finite (Indices F Y) := finite
  have he (i : Indices F Y) : ∃ j, e (point i) = point j := by
    let g := fibreOfLines hl e i.1.val i.2.val
    obtain ⟨s, hs⟩ := MinChains.permuted g
    exact ⟨(ChainAttachment.closedPerm (baseOfLines hl e i.2.val) i.1, s i.2),
      Prod.ext rfl (hs i.2)⟩
  choose s hs using he
  have hin : Function.Injective s := by
    intro i j hij
    have h := e.injective ((hs i).trans (hij ▸ (hs j).symm))
    exact antichain i j (by rw [h])
  exact ⟨Equiv.ofBijective s ⟨hin, Finite.injective_iff_surjective.mp hin⟩, hs⟩

variable [T0Space F] [T0Space Y] [Nonempty F] [Nonempty Y]

/-- There is a mark on every closed vertical line. -/
theorem nonempty : Nonempty (Indices F Y) := by
  obtain ⟨c⟩ := ChainAttachment.finite_closed_nonempty (F := F)
  obtain ⟨b, hb, _⟩ := MarkedFibres.InfiniteBase.isolated (Classical.arbitrary Y)
  exact ⟨(c, ⟨b, hb⟩)⟩

/-- A fixed-point-free homeomorphism gives two incomparable marks on
one vertical line. -/
theorem pair (hm : ¬HomeomorphismFixedPointProperty Y) :
    ∃ i j : Indices F Y, i ≠ j ∧ i.1 = j.1 := by
  obtain ⟨⟨c, b⟩⟩ := nonempty (F := F) (Y := Y)
  have hn : ¬∀ e : Y ≃ₜ Y, ∃ y, e y = y := fun h ↦ hm ⟨h⟩
  push Not at hn
  obtain ⟨e, he⟩ := hn
  obtain ⟨s, hs⟩ := MinChains.permuted e
  refine ⟨(c, b), (c, s b), fun h ↦ he b.val ?_, rfl⟩
  exact (hs b).trans (congrArg Subtype.val (congrArg Prod.snd h).symm)

/-- The two marks have a common specialisation if the second factor
is ultraconnected. -/
theorem common [UltraconnectedSpace Y] (hm : ¬HomeomorphismFixedPointProperty Y) :
    ∃ (i j : Indices F Y) (z : F × Y), i ≠ j ∧ point i ⤳ z ∧ point j ⤳ z := by
  obtain ⟨i, j, hn, he⟩ := pair (F := F) hm
  obtain ⟨z, hz, ht⟩ := ultraconnectedSpace_iff_exists_specializes.mp
    (inferInstance : UltraconnectedSpace Y) i.2.val j.2.val
  exact ⟨i, j, (i.1.val, z), hn, specializes_prod.mpr ⟨specializes_rfl, hz⟩,
    specializes_prod.mpr ⟨by rw [he], ht⟩⟩

end TopologyByExample.MultiMarks
