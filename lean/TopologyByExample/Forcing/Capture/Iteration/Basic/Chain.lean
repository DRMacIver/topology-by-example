/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Suffix
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Reflect

/-!
# The chain condition for an iteration with coherent guides

Map a condition to its guide, appending a tail pattern on disjoint
coordinates. Compatibility of the images suffices for compatibility
of the original conditions. These facts persist in larger models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open CapturePatterns

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {D B E F X i j f : ZFSet.{u}}

/-- Union of two sets as a definable term. -/
theorem union_def : Definable3 V (fun y a b ↦ y = a ∪ b) := by
  have h : Definable3 V (fun y a b ↦ ∀ z ∈ V, z ∈ y ↔ z ∈ a ∨ z ∈ b) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = ρ 1 ∪ ρ 2
  rw [internal_ext (hρ 0) (union_mem (hρ 1) (hρ 2))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_union.symm

/-- Union is internal, in the form used for definable terms. -/
theorem union_internal : ∀ a ∈ V, ∀ b ∈ V, a ∪ b ∈ V := fun _ ha _ hb ↦ union_mem ha hb

/-- Join patterns on disjoint domains. Reflection of compatibility persists if all
three orders are considered in a larger model. -/
theorem reflect_join (H : System V D B) (h : V ⊆ W) (he : E ∈ V) (hf : F ∈ V)
    (hx : X ∈ V) (hu : X = E ∪ F) (hd : ∀ k ∈ E, k ∉ F) :
    ReflectsCompat (prodPoset ((H.poset he).lift h) ((H.poset hf).lift h))
      ((H.poset hx).lift h) (fun x y ↦ ∃ s ∈ (H.poset he).P, ∃ t ∈ (H.poset hf).P,
        x = ZFSet.pair s t ∧ y = s ∪ t) := by
  refine ⟨?_, ?_, ?_⟩
  · have h₁ := h (H.poset he).P_mem
    have h₂ := h (H.poset hf).P_mem
    zfdef [union_def (V := W), union_internal (V := W)]
  · intro x hx'
    obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx'
    exact ⟨s ∪ t, System.join (H := H) (hE := he) (hF := hf) hx hu hd hs ht, s, hs, t, ht, rfl, rfl⟩
  rintro _ _ _ _ _ _ ⟨s, hs, t, ht, rfl, rfl⟩ ⟨s', hs', t', ht', rfl, rfl⟩ hc
  have ha := (System.compat_iff (System.join hx hu hd hs ht) (System.join hx hu hd hs' ht')).mp hc
  have h₁ := (System.compat_iff hs hs').mpr fun i a b ha' hb' ↦
    ha i a b (ZFSet.mem_union.mpr (.inl ha')) (ZFSet.mem_union.mpr (.inl hb'))
  have h₂ := (System.compat_iff ht ht').mpr fun i a b ha' hb' ↦
    ha i a b (ZFSet.mem_union.mpr (.inr ha')) (ZFSet.mem_union.mpr (.inr hb'))
  exact prod_compat h₁ h₂

/-- A coordinate set and its complement partition the ambient domain. -/
theorem split_eq (h : E ⊆ D) : D = E ∪ (D \ E) := by
  ext x
  rw [ZFSet.mem_union, ZFSet.mem_sdiff]
  exact ⟨fun hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, hn⟩,
    fun hx ↦ hx.elim (fun he ↦ h he) And.left⟩

namespace Plan.Iter

variable {C : Plan V} (I : C.Iter f i)
include I

/-- Mapping to guides reflects compatibility, even in an extension. -/
theorem reflect_guide_lift (h : V ⊆ W) :
    ReflectsCompat (I.poset.lift h) ((C.sys.poset I.mem).lift h) (fun p s ↦ s = guide p) := by
  refine ⟨by zfdef [guide_def (V := W), guide_internal (V := W)], ?_, ?_⟩
  · exact fun _ hp ↦ ⟨_, (I.mem_iff.mp hp).guide_mem I.mem, rfl⟩
  rintro _ _ _ _ hp hq rfl rfl hc
  have hp' := I.mem_iff.mp hp
  have hq' := I.mem_iff.mp hq
  exact I.compat_of_agree hp' hq' ((System.compat_iff (hp'.guide_mem I.mem)
    (hq'.guide_mem I.mem)).mp hc)

/-- Mapping to guides reflects compatibility. -/
theorem reflect_guide :
    ReflectsCompat I.poset (C.sys.poset I.mem) (fun p s ↦ s = guide p) :=
  I.reflect_guide_lift (Set.Subset.refl V)

/-- Simultaneous chain condition for the iteration and the remaining pattern order,
considered in any larger model in which the full pattern order remains ccc. -/
theorem prod_tail_ccc_lift (h : V ⊆ W)
    (hc : HasCCC W ((C.sys.poset C.sys.coords).lift h)) :
    HasCCC W (prodPoset (I.poset.lift h) ((C.sys.tail I.mem).lift h)) := by
  have hr := reflect_join C.sys h I.mem (sdiff_mem C.sys.coords I.mem) C.sys.coords
    (split_eq I.sub) (fun _ hx hh ↦ (ZFSet.mem_sdiff.mp hh).2 hx)
  exact ((I.reflect_guide_lift h).prod _).ccc (hr.ccc hc)

/-- The product with the remaining pattern order is ccc. -/
theorem prod_tail_ccc (hc : HasCCC V (C.sys.poset C.sys.coords)) :
    HasCCC V (prodPoset I.poset (C.sys.tail I.mem)) :=
  I.prod_tail_ccc_lift (Set.Subset.refl V) hc

/-- The iteration is ccc. -/
theorem ccc (hc : HasCCC V (C.sys.poset C.sys.coords)) : HasCCC V I.poset :=
  (ReflectsCompat.left _ _).ccc (I.prod_tail_ccc hc)

/-- A ground product test for the chain condition of the iteration. -/
theorem prod_ccc {Z : ForcingPoset V} (hc : HasCCC V (prodPoset (C.sys.poset I.mem) Z)) :
    HasCCC V (prodPoset I.poset Z) :=
  (I.reflect_guide.prod Z).ccc hc

/-- The simultaneous chain condition is preserved on adjoining a common factor if
the full pattern order times that factor is ccc. -/
theorem prod_tail_prod_ccc {Z : ForcingPoset V}
    (hc : HasCCC V (prodPoset (C.sys.poset C.sys.coords) Z)) :
    HasCCC V (prodPoset (prodPoset I.poset (C.sys.tail I.mem)) Z) := by
  have hr := reflect_join C.sys (Set.Subset.refl V) I.mem (sdiff_mem C.sys.coords I.mem)
    C.sys.coords (split_eq I.sub) (fun _ hx hh ↦ (ZFSet.mem_sdiff.mp hh).2 hx)
  exact ((I.reflect_guide.prod _).prod _).ccc ((hr.prod _).ccc hc)

end Plan.Iter

end TopologyByExample.Forcing.CaptureIteration
