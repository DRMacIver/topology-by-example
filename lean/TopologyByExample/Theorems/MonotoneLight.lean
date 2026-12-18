/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin017

/-!
# Monotone–light factorization

Collapse the connected components of each fibre of a map from a compact
Hausdorff space to a Hausdorff space. Two components in one fibre are
separated by a clopen partition of that fibre. Disjoint open neighbourhoods
of the two pieces cover every sufficiently nearby fibre, so they give
disjoint open neighbourhoods in the quotient as well. Pulling connected
sets back along the quotient shows that the remaining map has totally
disconnected fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.MonotoneLight

universe u v

variable {A : Type u} {B : Type v} {Y : Type*}
  [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace Y]

/-- Points in different components of a closed set can be separated by
disjoint open sets whose union covers the closed set. -/
private theorem separate [CompactSpace A] [T2Space A] {F : Set A} (hF : IsClosed F)
    {x y : A} (hx : x ∈ F) (hy : y ∈ F) (hne : y ∉ connectedComponentIn F x) :
    ∃ U V : Set A, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ x ∈ U ∧ y ∈ V ∧ F ⊆ U ∪ V := by
  have : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  have h : (⟨y, hy⟩ : F) ∉ connectedComponent ⟨x, hx⟩ := by
    rw [connectedComponentIn_eq_image hx] at hne
    exact fun he ↦ hne ⟨⟨y, hy⟩, he, rfl⟩
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter] at h
  obtain ⟨⟨S, hS, hxS⟩, hyS⟩ := not_forall.mp h
  obtain ⟨U, V, hu, hv, hsu, hsv, hd⟩ := normal_separation
    (hF.isClosedMap_subtypeVal _ hS.isClosed)
    (hF.isClosedMap_subtypeVal _ hS.compl.isClosed)
    (disjoint_image_of_injective Subtype.val_injective disjoint_compl_right)
  refine ⟨U, V, hu, hv, hd, hsu ⟨_, hxS, rfl⟩, hsv ⟨⟨y, hy⟩, hyS, rfl⟩, ?_⟩
  intro z hz
  by_cases hs : (⟨z, hz⟩ : F) ∈ S
  · exact Or.inl (hsu ⟨_, hs, rfl⟩)
  · exact Or.inr (hsv ⟨⟨z, hz⟩, hs, rfl⟩)

/-- Within the region where the two disjoint open sets cover a whole fibre
of the composite, each of them is saturated for the first map. -/
private theorem descend_open [CompactSpace A] [T2Space B] {p : C(A, Y)} {q : C(Y, B)}
    (hp : IsQuotientMap p) (hc : HasConnectedFibers p)
    {U V : Set A} (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V)
    {x : A} (hx : x ∈ U) (hcov : q.comp p ⁻¹' {q (p x)} ⊆ U ∪ V) :
    ∃ W : Set Y, IsOpen W ∧ p x ∈ W ∧ p ⁻¹' W ⊆ U := by
  let N := ((q.comp p) '' (U ∪ V)ᶜ)ᶜ
  have ho : IsOpen N :=
    ((q.comp p).continuous.isClosedMap _ (hu.union hv).isClosed_compl).isOpen_compl
  have hn : q (p x) ∈ N := by
    rintro ⟨z, hz, he⟩
    exact hz (hcov he)
  let W := p '' (U ∩ (q.comp p) ⁻¹' N)
  have he : p ⁻¹' W = U ∩ (q.comp p) ⁻¹' N := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro z ⟨w, ⟨hw, hwN⟩, hwz⟩
    have hzN : q (p z) ∈ N := hwz ▸ (show q (p w) ∈ N from hwN)
    have hs : p ⁻¹' {p z} ⊆ U ∪ V := by
      intro a ha
      by_contra h
      exact hzN ⟨a, h, congrArg q (show p a = p z from ha)⟩
    exact ⟨(hc (p z)).subset_left_of_subset_union hu hv hd hs ⟨w, hwz, hw⟩ rfl, hzN⟩
  refine ⟨W, hp.isOpen_preimage.mp ?_, ⟨x, ⟨hx, hn⟩, rfl⟩, he.le.trans inter_subset_left⟩
  rw [he]
  exact hu.inter (ho.preimage (q.comp p).continuous)

/-- The quotient by components of fibres is Hausdorff. -/
private theorem hausdorff [CompactSpace A] [T2Space A] [T2Space B]
    {p : C(A, Y)} {q : C(Y, B)} (hp : IsQuotientMap p) (hc : HasConnectedFibers p)
    (hmax : ∀ x, connectedComponentIn (q.comp p ⁻¹' {q (p x)}) x ⊆ p ⁻¹' {p x}) :
    T2Space Y := by
  refine ⟨hp.surjective.forall₂.mpr fun x y hne ↦ ?_⟩
  by_cases h : q (p x) = q (p y)
  · obtain ⟨U, V, hu, hv, hd, hx, hy, hcov⟩ := separate
      (isClosed_singleton.preimage (q.comp p).continuous) (x := x) (y := y)
      (show q (p x) = q (p x) from rfl) h.symm (fun he ↦ hne (hmax x he).symm)
    obtain ⟨W, hw, hxw, hwu⟩ := descend_open hp hc hu hv hd hx hcov
    have hcov' : q.comp p ⁻¹' {q (p y)} ⊆ V ∪ U := by rw [← h, union_comm]; exact hcov
    obtain ⟨Z, hz, hyz, hzv⟩ := descend_open hp hc hv hu hd.symm hy hcov'
    refine ⟨W, Z, hw, hz, hxw, hyz, disjoint_left.mpr ?_⟩
    intro z hwz hzz
    obtain ⟨a, rfl⟩ := hp.surjective z
    exact disjoint_left.mp hd (hwu hwz) (hzv hzz)
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  exact ⟨_, _, hu.preimage q.continuous, hv.preimage q.continuous, hx, hy, hd.preimage q⟩

/-- Every continuous map from a compact Hausdorff space to a Hausdorff
space factors through a Hausdorff space by a surjection with connected
fibres followed by a map with totally disconnected fibres. -/
theorem factorization [CompactSpace A] [T2Space A] [T2Space B] (f : C(A, B)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : T2Space Y) (p : C(A, Y)) (q : C(Y, B)),
      Surjective p ∧ (∀ y, IsPreconnected (p ⁻¹' {y})) ∧
      (∀ b, IsTotallyDisconnected (q ⁻¹' {b})) ∧ q.comp p = f := by
  let c (x : A) := connectedComponentIn (f ⁻¹' {f x}) x
  have hmem (x : A) : x ∈ c x := mem_connectedComponentIn rfl
  have hval {x y : A} (he : c x = c y) : f x = f y :=
    connectedComponentIn_subset _ _ (he ▸ hmem x)
  let Z := Quotient (Setoid.ker c)
  let p : C(A, Z) := ⟨Quotient.mk (Setoid.ker c), continuous_quotient_mk'⟩
  have hp : IsQuotientMap p := isQuotientMap_quotient_mk'
  let q : C(Z, B) := ⟨Quotient.lift f (fun _ _ he ↦ hval he),
    f.continuous.quotient_lift _⟩
  have hfib (x : A) : p ⁻¹' {p x} = c x := by
    ext y
    change p y = p x ↔ y ∈ c x
    constructor
    · intro he
      exact (show c y = c x from Quotient.exact he) ▸ hmem y
    · intro hy
      apply Quotient.sound
      have he : f y = f x := connectedComponentIn_subset _ _ hy
      change connectedComponentIn (f ⁻¹' {f y}) y = c x
      rw [he]
      exact (connectedComponentIn_eq hy).symm
  have hc : HasConnectedFibers p := by
    intro z
    obtain ⟨x, rfl⟩ := hp.surjective z
    rw [hfib]
    exact isPreconnected_connectedComponentIn
  have : T2Space Z := hausdorff (q := q) hp hc fun x ↦ (hfib x).ge
  refine ⟨Z, inferInstance, inferInstance, p, q, hp.surjective, hc, ?_, rfl⟩
  intro b S hS hs z hz w hw
  obtain ⟨x, rfl⟩ := hp.surjective z
  obtain ⟨y, rfl⟩ := hp.surjective w
  have hpre := isPreconnected_preimage_of_connectedFibers p.continuous.isClosedMap hc hs
    (fun a _ ↦ hp.surjective a)
  have hsub : p ⁻¹' S ⊆ f ⁻¹' {f x} := fun _ ha ↦
    (show q (p _) = b from hS ha).trans (show q (p x) = b from hS hz).symm
  have hy : y ∈ c x := hpre.subset_connectedComponentIn hz hsub hw
  exact (show p y = p x from (hfib x).ge hy).symm

end TopologyByExample.MonotoneLight
