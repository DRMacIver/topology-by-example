/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfile
public import TopologyByExample.Theorems.PrivateAddresses

/-!
# Finite invariants of an extension by two leaves per point

Exactly the leaves are isolated. In a discrete subset an original point can
take the place of its first leaf since it cannot belong to that subset together
with either leaf. Thus the leaves attain the spread. The closed singletons
are precisely those of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal Set PrivateExtension

variable {X : Type} [TopologicalSpace X]

private theorem private_closed :
    {x : PrivateExtension X | IsClosed ({x} : Set (PrivateExtension X))} =
      base '' {x : X | IsClosed ({x} : Set X)} := by
  ext x
  constructor
  · intro hx
    change IsClosed {x} at hx
    cases x with
    | base x =>
      refine ⟨x, ?_, rfl⟩
      have he : base ⁻¹' {base x} = {x} := by ext; simp
      simpa only [mem_ofPred_eq, he] using hx.preimage embedding.continuous
    | leaf x i =>
      exact (hx.isOpen_compl.2 x (by simp) i rfl).elim
  · rintro ⟨x, h, rfl⟩
    change IsClosed ({x} : Set X) at h
    simpa only [mem_ofPred_eq, image_singleton] using embedding.isClosedMap _ h

private theorem private_isolated :
    {x : PrivateExtension X | IsOpen ({x} : Set (PrivateExtension X))} =
      range (fun p : X × Bool ↦ leaf p.1 p.2) := by
  ext x
  constructor
  · intro hx
    change IsOpen {x} at hx
    cases x with
    | base x =>
      have : leaf x false = base x := hx.2 x rfl false
      contradiction
    | leaf x i => exact ⟨(x, i), rfl⟩
  · rintro ⟨⟨x, i⟩, rfl⟩
    exact open_leaf x i

private def leafAddress : PrivateExtension X → X × Bool
  | base x => (x, false)
  | leaf x i => (x, i)

private theorem private_spread_le : spread (PrivateExtension X) ≤ #(X × Bool) := by
  refine (spread_le_iff _).mpr fun D hd ↦
    mk_le_of_injective (f := fun x : D ↦ leafAddress x.val) ?_
  have hs (x : X) (i : Bool) : leaf x i ⤳ base x :=
    specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2 x hx i
  rintro ⟨x, hx⟩ ⟨y, hy⟩ h
  apply Subtype.ext
  change leafAddress x = leafAddress y at h
  cases x <;> cases y <;> simp only [leafAddress, Prod.mk.injEq] at h
  · exact congrArg base h.1
  · obtain ⟨rfl, _⟩ := h
    exact (hd.eq_of_specializes (hs _ _) hy hx).symm
  · obtain ⟨rfl, _⟩ := h
    exact hd.eq_of_specializes (hs _ _) hx hy
  · exact congrArg₂ leaf h.1 h.2

/-- Adding two leaves over each point triples the size and weight of a finite T₀ space,
doubles its size to give the new density and spread, and preserves the number of closed points. -/
public theorem private_profile [Finite X] [T0Space X] {n d l s : ℕ} (h : Profile X n n d l s l) :
    Profile (PrivateExtension X) (3 * n) (3 * n) (2 * n) l (2 * n) l := by
  have : Finite (PrivateExtension X) := Finite.of_equiv _ (privateAddresses X).symm
  have hn : #(PrivateExtension X) = ↑(3 * n) := by
    rw [mk_congr (privateAddresses X), mk_prod, lift_uzero, lift_uzero, mk_option, mk_bool, h.size]
    norm_num [mul_comm]
  have ht : #(X × Bool) = ↑(2 * n) := by
    rw [mk_prod, lift_uzero, lift_uzero, mk_bool, h.size, mul_comm]
    norm_num
  have hd : density (PrivateExtension X) = ↑(2 * n) := by
    rw [density_eq_mk_isolated, private_isolated, mk_range_eq _ (by
      rintro ⟨x, i⟩ ⟨y, j⟩ hxy
      simpa using hxy)]
    exact ht
  have hl : lindelofDegree (PrivateExtension X) = l := by
    rw [lindelofDegree_eq_mk_closed, private_closed, mk_image_eq embedding.injective,
      ← lindelofDegree_eq_mk_closed]
    exact h.lindelofDegree
  exact profile hn ((weight_eq_mk _).trans hn) hd hl
    (le_antisymm (private_spread_le.trans_eq ht) (hd.ge.trans (density_le_spread _)))
    ((extent_eq_lindelofDegree _).trans hl)

end TopologyByExample.Cardinals.Unfloored
