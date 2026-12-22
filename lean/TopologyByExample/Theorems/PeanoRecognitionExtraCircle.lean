/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeanoRecognition
import TopologyByExample.Spaces.Circle

/-!
# A second circle in a space without cut points

Choose an arc outside a given proper circle. Join its endpoints by another arc
avoiding an interior point of the first. Their union contains a circle, and its
intersection with the given circle lies in an arc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Function unitInterval

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [T2Space X] {a b : X}

private theorem circle_not_subset_arc (e : C(Circle, X)) (he : Injective e)
    (p : Path a b) (hp : Injective p) : ¬range e ⊆ range p := by
  intro h
  choose g hg using fun z ↦ h (mem_range_self z)
  have hcomp : p ∘ g = e := funext hg
  have hc : Continuous g := (p.continuous.isClosedEmbedding hp).isInducing.continuous_iff.mpr
    (hcomp.symm ▸ e.continuous)
  have hi : Injective g := fun z w hw ↦ he ((hg z).symm.trans ((congrArg p hw).trans (hg w)))
  exact Circle.not_injective_of_continuous (fun z ↦ (g z).val) (continuous_subtypeVal.comp hc)
    (Subtype.val_injective.comp hi)

private theorem circle_in_union (p q : Path a b) (hp : Injective p) (hq : Injective q)
    (hn : ¬range p ⊆ range q) :
    ∃ f : C(Circle, X), Injective f ∧ range f ⊆ range p ∪ range q := by
  let S := range p ∪ range q
  let x : S := ⟨a, .inl ⟨0, p.source⟩⟩
  let y : S := ⟨b, .inl ⟨1, p.target⟩⟩
  let u : Path x y :=
    ⟨⟨_, p.continuous.subtype_mk fun t ↦ (show p t ∈ S from .inl (mem_range_self t))⟩,
      Subtype.ext p.source, Subtype.ext p.target⟩
  let v : Path x y :=
    ⟨⟨_, q.continuous.subtype_mk fun t ↦ (show q t ∈ S from .inr (mem_range_self t))⟩,
      Subtype.ext q.source, Subtype.ext q.target⟩
  have hu : Injective u := fun _ _ h ↦ hp (congrArg Subtype.val h)
  have hv : Injective v := fun _ _ h ↦ hq (congrArg Subtype.val h)
  have hn' : ¬range u ⊆ range v := by
    intro h
    apply hn
    rintro _ ⟨t, rfl⟩
    obtain ⟨s, hs⟩ := h (mem_range_self t)
    exact ⟨s, congrArg Subtype.val hs⟩
  obtain ⟨f, hf⟩ := exists_circle_injection_of_arc_not_subset u v hu hv hn'
  exact ⟨⟨_, continuous_subtypeVal.comp f.continuous⟩, Subtype.val_injective.comp hf,
    range_subset_iff.mpr fun z ↦ (f z).property⟩

/-- Any proper embedded circle in a connected locally path connected Hausdorff space
without cut points admits a second embedded circle with incomparable image. -/
theorem extra_circle [PreconnectedSpace X] [LocallyPathConnectedSpace X] (hc : ¬HasCutPoint X)
    (e : C(Circle, X)) (he : Injective e) (hn : ¬Surjective e) :
    ∃ f : C(Circle, X), Injective f ∧ ¬range f ⊆ range e ∧ ¬range e ⊆ range f := by
  obtain ⟨a, ha⟩ := not_forall.mp hn
  have ha' : a ∈ (range e)ᶜ := ha
  let U := pathComponentIn (range e)ᶜ a
  have ho : IsOpen U := (isCompact_range e.continuous).isClosed.isOpen_compl.pathComponentIn a
  have hne : ∃ b ∈ U, a ≠ b := by
    by_contra! h
    have hU : U = {a} := Subset.antisymm (fun x hx ↦ (h x hx).symm)
      (singleton_subset_iff.mpr (mem_pathComponentIn_self ha'))
    have hu : IsClopen U := ⟨hU.symm ▸ isClosed_singleton, ho⟩
    have hall := hu.eq_univ ⟨a, mem_pathComponentIn_self ha'⟩
    have hx : e 1 ∈ U := hall.symm ▸ mem_univ _
    exact pathComponentIn_subset hx (mem_range_self _)
  obtain ⟨b, hb, hab⟩ := hne
  obtain ⟨p₀, hp₀⟩ := hb
  obtain ⟨p, hp, hs⟩ := PathLoopErasure.path_contains_injective p₀ hab
  have hpe : range p ⊆ (range e)ᶜ := hs.trans (range_subset_iff.mpr hp₀)
  obtain ⟨t, ht, ht'⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  have h₀ : a ∈ ({p t} : Set X)ᶜ := fun h ↦ ht.ne (hp (p.source.trans h))
  have h₁ : b ∈ ({p t} : Set X)ᶜ := fun h ↦ ht'.ne (hp (p.target.trans h)).symm
  have hconn : IsConnected ({p t} : Set X)ᶜ :=
    ⟨⟨a, h₀⟩, by_contra fun h ↦ hc ⟨p t, h⟩⟩
  obtain ⟨q₀, hq₀⟩ :=
    (isClosed_singleton.isOpen_compl.isConnected_iff_isPathConnected.mp hconn).joinedIn a h₀ b h₁
  obtain ⟨q, hq, hr⟩ := PathLoopErasure.path_contains_injective q₀ hab
  have hn' : ¬range p ⊆ range q := by
    intro h
    exact (range_subset_iff.mpr hq₀ (hr (h (mem_range_self t)))) rfl
  obtain ⟨f, hf, hsub⟩ := circle_in_union p q hp hq hn'
  have hsq : range f ∩ range e ⊆ range q :=
    fun _ hx ↦ (hsub hx.1).resolve_left fun h ↦ hpe h hx.2
  exact ⟨f, hf,
    fun h ↦ circle_not_subset_arc f hf q hq fun _ hx ↦ hsq ⟨hx, h hx⟩,
    fun h ↦ circle_not_subset_arc e he q hq fun _ hx ↦ hsq ⟨h hx, hx⟩⟩

end TopologyByExample.PolishSpaces
