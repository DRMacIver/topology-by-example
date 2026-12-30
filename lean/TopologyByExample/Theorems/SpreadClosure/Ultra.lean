/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.LocalCountability

/-!
# Testing openness with one ultrafilter at each point

An assignment of ultrafilters specifies the finest topology in
which each assigned ultrafilter tends to its point. Every such
topology is extremally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

variable {X : Type}

/-- The topology specified by one convergent ultrafilter per point. -/
def Ultra (_u : X → Ultrafilter X) := X

namespace Ultra

/-- Change only the topology. -/
def of (u : X → Ultrafilter X) : X ≃ Ultra u := Equiv.refl _

variable {u : X → Ultrafilter X}

instance : TopologicalSpace (Ultra u) where
  IsOpen U := ∀ x, of u x ∈ U → (of u ⁻¹' U) ∈ u x
  isOpen_univ _ _ := univ_mem
  isOpen_inter _ _ ha hb x h := inter_mem (ha x h.1) (hb x h.2)
  isOpen_sUnion U h x hx := by
    obtain ⟨V,hv,hy⟩ := mem_sUnion.mp hx
    exact mem_of_superset (h V hv x hy) (preimage_mono (subset_sUnion_of_mem hv))

/-- The assigned ultrafilter converges to the assigned point. -/
theorem tendsto (x : X) : Tendsto (of u) (u x : Filter X) (𝓝 (of u x)) := by
  refine tendsto_nhds.mpr fun _ hu hx ↦ ?_
  exact hu x hx

/-- This topology refines any topology in which the same convergences hold. -/
theorem continuous_forget [TopologicalSpace X] (h : ∀ x, (u x : Filter X) ≤ 𝓝 x) :
    Continuous (of u).symm :=
  continuous_def.mpr fun _ hv x hx ↦ h x (hv.mem_nhds hx)

/-- A point newly in the closure must see the closure in its ultrafilter. -/
theorem closure_mem {x : X} {U : Set (Ultra u)} (hx : of u x ∈ closure U)
    (he : of u x ∉ U) : of u ⁻¹' closure U ∈ u x := by
  by_contra hn
  have hm := Ultrafilter.compl_mem_iff_notMem.mpr hn
  let V := insert (of u x) (closure U)ᶜ
  have hv : IsOpen V := by
    intro y hy
    rcases hy with h | h
    · have hyx := (of u).injective h
      subst y
      exact mem_of_superset hm (fun _ h ↦ Or.inr h)
    have hc : IsOpen (closure U)ᶜ := isClosed_closure.isOpen_compl
    exact mem_of_superset (hc y h) (fun _ h' ↦ Or.inr h')
  obtain ⟨y,hy,h⟩ := mem_closure_iff.mp hx V hv (mem_insert _ _)
  rcases hy with rfl | hn'
  · exact he h
  exact hn' (subset_closure h)

/-- The closure of each open set is open. -/
theorem extremallyDisconnected : ExtremallyDisconnected (Ultra u) := by
  constructor
  intro U hu x hx
  by_cases h : of u x ∈ U
  · exact mem_of_superset (hu x h) (preimage_mono subset_closure)
  exact closure_mem hx h

/-- If each set misses the closure of the other, their closures are disjoint. -/
theorem closures_disjoint {A B : Set (Ultra u)} (ha : Disjoint A (closure B))
    (hb : Disjoint B (closure A)) : Disjoint (closure A) (closure B) := by
  have ho : IsOpen (closure A ∩ closure B) := by
    intro x hx
    exact inter_mem (closure_mem hx.1 (fun h ↦ disjoint_left.mp ha h hx.2))
      (closure_mem hx.2 (fun h ↦ disjoint_left.mp hb h hx.1))
  refine disjoint_left.mpr fun z h₁ h₂ ↦ ?_
  obtain ⟨_,hy,h⟩ := mem_closure_iff.mp h₁ _ ho ⟨h₁,h₂⟩
  exact disjoint_left.mp ha h hy.2

/-- Every subspace is extremally disconnected. -/
theorem hereditary (S : Set (Ultra u)) : ExtremallyDisconnected S := by
  constructor
  intro U hu
  let A := Subtype.val '' U
  let B := Subtype.val '' (closure U)ᶜ
  have ha : Disjoint A (closure B) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x,hx,rfl⟩ h
    have hb : x ∈ closure (closure U)ᶜ := closure_subtype.mpr h
    obtain ⟨_,hy,hn⟩ := mem_closure_iff.mp hb U hu hx
    exact hn (subset_closure hy)
  have hb : Disjoint B (closure A) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x,hx,rfl⟩ h
    exact hx (closure_subtype.mpr h)
  have he : closure U = Subtype.val ⁻¹' (closure B)ᶜ := by
    ext x
    exact ⟨fun h h' ↦ disjoint_left.mp (closures_disjoint ha hb) (closure_subtype.mp h) h',
      fun h ↦ by_contra fun hn ↦ h (subset_closure (mem_image_of_mem _ hn))⟩
  rw [he]
  exact isClosed_closure.isOpen_compl.preimage continuous_subtypeVal

/-- Membership of a punctured set in a chosen ultrafilter gives an accumulation point. -/
theorem accPt {x : X} {S : Set X} (h : S \ {x} ∈ u x) :
    AccPt (of u x) (𝓟 (of u '' S)) := by
  refine accPt_iff_nhds.mpr fun U hu ↦ ?_
  have hm : of u ⁻¹' U ∈ (u x : Filter X) := (tendsto x) hu
  obtain ⟨y,hy,hs,he⟩ := Filter.nonempty_of_mem (inter_mem hm h)
  exact ⟨of u y,⟨hy,mem_image_of_mem _ hs⟩,(of u).injective.ne he⟩

end Ultra

end TopologyByExample.SpreadClosure
