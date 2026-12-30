/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.LayeredPi

/-!
# Closures of open sets for upward directed layers

Replace each slice in an open set by the corresponding open set
of the ground space. Its closure then determines the closure of
the original open set. Countable π-weight provides the countable
witnesses needed in the modified topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open Sapirovskii CountableModification Cardinals

variable {X P : Type} [TopologicalSpace X] {ℓ : X → P}
section Preorder

variable [Preorder P]

/-- Forget the threshold of every basic slice contained in U. -/
def region (U : Set (Modified ℓ)) : Set X :=
  ⋃₀ {b | IsOpen b ∧ ∃ p, slice ℓ p b ⊆ U}

/-- A region is open in the ground space. -/
theorem region_open (U : Set (Modified ℓ)) : IsOpen (region U) :=
  isOpen_sUnion fun _ hb ↦ hb.1

variable [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X] [CountablePiWeight X]

/-- A nonempty open set contains a slice over a nonempty open set. -/
theorem exists_slice {U : Set (Modified ℓ)} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ b : Set X, IsOpen b ∧ b.Nonempty ∧ ∃ p, slice ℓ p b ⊆ U := by
  obtain ⟨B,hb,hc⟩ := CountablePiWeight.out (X := X)
  obtain ⟨b,h,p,hp⟩ := refine_slice hb hc hu hn
  exact ⟨b,(hb.1 b h).1,(hb.1 b h).2,p,hp⟩

end Preorder

variable [SemilatticeSup P] [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]
  [CountablePiWeight X]

/-- The closure of any open set is the full inverse image of the
closure of its region. -/
theorem closure_eq {U : Set (Modified ℓ)} (hu : IsOpen U) :
    closure U = (tag ℓ).symm ⁻¹' closure (region U) := by
  apply Subset.antisymm
  · refine closure_minimal (fun z hz ↦ mem_closure_iff.mpr fun V hv hx ↦ ?_)
      (isClosed_closure.preimage continuous_forget)
    obtain ⟨b,hb,hn,p,h⟩ := exists_slice (hu.inter (hv.preimage continuous_forget))
      ⟨z,hz,hx⟩
    obtain ⟨y,hy,he⟩ := Layered.exists_mem_layer (ℓ := ℓ) hb hn p
    exact ⟨y,(h (show tag ℓ y ∈ slice ℓ p b from ⟨hy,he.ge⟩)).2,
      mem_sUnion.mpr ⟨b,⟨hb,p,h.trans inter_subset_left⟩,hy⟩⟩
  intro z hz
  obtain ⟨x,rfl⟩ := (tag ℓ).surjective z
  obtain ⟨B,hb,hc⟩ := CountablePiWeight.out (X := X)
  let I := {b ∈ B | ∃ p, slice ℓ p b ⊆ U}
  have hi : I.Countable := hc.mono (fun _ h ↦ h.1)
  have := hi.to_subtype
  have he (b : I) : ∃ y ∈ b.val, ℓ x ≤ ℓ y ∧ tag ℓ y ∈ U := by
    obtain ⟨p,hp⟩ := b.property.2
    obtain ⟨ho,hn⟩ := hb.1 _ b.property.1
    obtain ⟨y,hy,h⟩ := Layered.exists_mem_layer (ℓ := ℓ) ho hn (ℓ x ⊔ p)
    exact ⟨y,hy,le_sup_left.trans h.ge,hp ⟨hy,le_sup_right.trans h.ge⟩⟩
  choose y hy hl hyu using he
  let f (b : I) : Layered ℓ := ⟨y b⟩
  refine CountableModification.mem_closure_iff.mpr
    ⟨range f,?_,countable_range _,Layered.mem_closure_iff'.mpr fun V hv hx ↦ ?_⟩
  · rintro _ ⟨b,rfl⟩
    exact hyu b
  obtain ⟨w,hw,hr⟩ := mem_closure_iff.mp (show x ∈ closure (region U) from hz) V hv hx
  obtain ⟨v,⟨ho,p,hp⟩,hwv⟩ := mem_sUnion.mp hr
  obtain ⟨b,h,hb'⟩ := hb.2 _ (hv.inter ho) ⟨w,hw,hwv⟩
  have hm : b ∈ I := ⟨h,p,fun _ ht ↦ hp ⟨(hb' ht.1).2,ht.2⟩⟩
  exact ⟨f ⟨b,hm⟩,mem_range_self _,(hb' (hy ⟨b,hm⟩)).1,hl _⟩

/-- Extremal disconnectedness survives both refinements. -/
theorem extremallyDisconnected [ExtremallyDisconnected X] :
    ExtremallyDisconnected (Modified ℓ) := by
  constructor
  intro U hu
  rw [closure_eq hu]
  exact (ExtremallyDisconnected.open_closure _ (region_open U)).preimage continuous_forget

/-- Closures of open sets come from the ground space, so extremal disconnectedness is kept. -/
theorem open_closures :
    (∀ U : Set (Modified ℓ), IsOpen U →
      closure U = (tag ℓ).symm ⁻¹' closure (region U)) ∧
      (ExtremallyDisconnected X → ExtremallyDisconnected (Modified ℓ)) :=
  ⟨fun _ hu ↦ closure_eq hu, fun _ ↦ extremallyDisconnected⟩

end TopologyByExample.SpreadClosure
