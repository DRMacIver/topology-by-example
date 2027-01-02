/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidSplit.Basic
public import TopologyByExample.Spaces.RigidSplit.Swaps
import Mathlib.Data.ZMod.Basic
import Mathlib.Topology.Separation.Regular

/-!
# Moving finitely many points of a rigid split space

The space has no isolated points, and its homeomorphisms move finitely many points independently.
In particular the space is homogeneous, and a finite set can be moved into any nonempty open set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

open Set Function Filter Topology

namespace TopologyByExample.RigidSplit

open RigidGroup

/-- There are no isolated points. -/
public instance neBot (p : Split) : (𝓝[≠] p).NeBot := by
  refine mem_closure_iff_nhdsWithin_neBot.1 (mem_closure_iff_nhds.2 fun U hU ↦ ?_)
  obtain ⟨c, k, h⟩ := exists_cylinder hU
  let d : Seq := c + Pi.single k 1
  have h1 : pt c 0 ∈ cylinder c k := fun i _ ↦ rfl
  have h2 : pt d 0 ∈ cylinder c k := fun i hi ↦ by
    simp [d, hi.ne]
  by_cases hp : pt c 0 = p
  · refine ⟨pt d 0, h h2, fun h3 : pt d 0 = p ↦ ?_⟩
    have h4 := congrFun (congrArg proj (h3.trans hp.symm)) k
    simp [d] at h4
  · exact ⟨pt c 0, h h1, hp⟩

/-- A homeomorphism can move one point and fix finitely many others. -/
public theorem exists_move {p q : Split} {F : Set Split} (hF : F.Finite) (hp : p ∉ F)
    (hq : q ∉ F) : ∃ h : Split ≃ₜ Split, h p = q ∧ ∀ x ∈ F, h x = x := by
  by_cases hpq : p = q
  · exact ⟨Homeomorph.refl _, hpq, fun x _ ↦ rfl⟩
  obtain ⟨h, h1, -, h2⟩ := exists_swap hpq (hF.isClosed.isOpen_compl.mem_nhds hp)
    (hF.isClosed.isOpen_compl.mem_nhds hq)
  exact ⟨h, h1, fun x hx ↦ h2 x (fun h ↦ h hx) fun h ↦ h hx⟩

/-- A homeomorphism can move two points and fix finitely many others. -/
public theorem exists_move_two {x₁ x₂ y₁ y₂ : Split} (hx : x₁ ≠ x₂) (hy : y₁ ≠ y₂) {F : Set Split}
    (hF : F.Finite) (hx₁ : x₁ ∉ F) (hx₂ : x₂ ∉ F) (hy₁ : y₁ ∉ F) (hy₂ : y₂ ∉ F) :
    ∃ h : Split ≃ₜ Split, h x₁ = y₁ ∧ h x₂ = y₂ ∧ ∀ x ∈ F, h x = x := by
  obtain ⟨h, h1, h2⟩ := exists_move hF hx₁ hy₁
  have h3 : h x₂ ∉ insert y₁ F := by
    rintro (h3 | h3)
    · exact hx (h.injective (h1.trans h3.symm))
    · exact hx₂ (h.injective (h2 _ h3) ▸ h3)
  have h4 : y₂ ∉ insert y₁ F := by
    rintro (h4 | h4)
    · exact hy h4.symm
    · exact hy₂ h4
  obtain ⟨k, h5, h6⟩ := exists_move (hF.insert y₁) h3 h4
  refine ⟨h.trans k, ?_, h5, fun x hx ↦ ?_⟩
  · exact (congrArg k h1).trans (h6 _ (mem_insert _ _))
  · exact (congrArg k (h2 x hx)).trans (h6 _ (mem_insert_of_mem _ hx))

/-- A homeomorphism can move a finite set into a nonempty open set. -/
public theorem exists_into {Z : Set Split} (hZ : Z.Finite) {O : Set Split} (hO : IsOpen O)
    (hn : O.Nonempty) : ∃ h : Split ≃ₜ Split, ∀ z ∈ Z, h z ∈ O := by
  induction Z, hZ using Set.Finite.induction_on with
  | empty => exact ⟨Homeomorph.refl _, fun z hz ↦ hz.elim⟩
  | @insert z Z hz hZ ih =>
    obtain ⟨h, hh⟩ := ih
    obtain ⟨o, ho⟩ := hn
    have hinf : O.Infinite := infinite_of_mem_nhds o (hO.mem_nhds ho)
    obtain ⟨w, hwO, hw⟩ := (hinf.sdiff (hZ.image h)).nonempty
    have h1 : h z ∉ h '' Z := fun h1 ↦ hz ((h.injective.mem_set_image).1 h1)
    obtain ⟨k, h2, h3⟩ := exists_move (hZ.image h) h1 hw
    refine ⟨h.trans k, ?_⟩
    rintro x (rfl | hx)
    · exact h2 ▸ hwO
    · change k (h x) ∈ O
      rw [h3 _ (mem_image_of_mem h hx)]
      exact hh x hx

/-- The space is homogeneous. -/
public theorem homogeneous (x y : Split) : ∃ h : Split ≃ₜ Split, h x = y := by
  obtain ⟨h, h1, -⟩ := exists_move finite_empty (notMem_empty x) (notMem_empty y)
  exact ⟨h, h1⟩

/-- Every member of the rigid subgroup acts on the space by a translation. Two different points are
interchanged by a homeomorphism of order two for which a point that is moved lies in one of two
given neighbourhoods and its image in the other one. Unless it is one of the two points, it is moved
by a translation that does not belong to a given countable set. So points can be exchanged in small
neighbourhoods, and the space is homogeneous. -/
public theorem translations_and_exchanges :
    (∀ g : G, ∃ T : Split ≃ₜ Split, (∀ x, T (T x) = x) ∧
      ∀ x, proj (T x) = proj x + g ∧ ∀ a : G, (T x).val.2 a = x.val.2 (a + g)) ∧
    (∀ p q : Split, p ≠ q → ∀ U ∈ 𝓝 p, ∀ V ∈ 𝓝 q, ∀ N : Set Seq, N.Countable →
      ∃ h : Split ≃ₜ Split, h p = q ∧ h q = p ∧ (∀ x, h (h x) = x) ∧ ∀ x, h x = x ∨
        ((x ∈ U ∧ h x ∈ V) ∨ (x ∈ V ∧ h x ∈ U)) ∧
          (x = p ∨ x = q ∨ ∃ a ∉ N, proj (h x) = proj x + a)) ∧
    FanSwap.Swappable Split ∧ ∀ x y : Split, ∃ h : Split ≃ₜ Split, h x = y :=
  ⟨exists_translation_apply, fun _ _ hpq _ hU _ hV _ hN ↦ exists_swap_displaced hpq hU hV hN,
    fun p q hpq U hU V hV ↦ by
      obtain ⟨h, h1, h2, -, h3⟩ := exists_swap_displaced hpq hU hV countable_empty
      exact ⟨h, h1, h2, fun x ↦ (h3 x).imp_right And.left⟩, homogeneous⟩

/-- Every point is fixed by a homeomorphism of infinite order. -/
public theorem exists_infiniteOrder (p : Split) :
    ∃ h : Split ≃ₜ Split, h p = p ∧ ∀ n, 0 < n → ∃ x, x ≠ p ∧ h^[n] x ≠ x := by
  have hX : FanSwap.Swappable Split := fun p q hpq U hU V hV ↦ by
    obtain ⟨h, h1, h2, -, h3⟩ := exists_swap_displaced hpq hU hV countable_empty
    exact ⟨h, h1, h2, fun x ↦ (h3 x).imp_right And.left⟩
  obtain ⟨A, hA, hne⟩ := exists_fan p
  exact hX.exists_infiniteOrder hA (fun U hU ↦ hA.exists_subset hU) fun n ↦
    infinite_of_mem_nhds _ ((hA.clopen n).isOpen.mem_nhds (hne n).some_mem)

/-- The space has at least two points. -/
public instance : Nontrivial Split :=
  ⟨pt 0 0, pt 1 0, fun h ↦ zero_ne_one (α := Seq) (congrArg proj h)⟩

end TopologyByExample.RigidSplit
