/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.TinyBundle003
public import TopologyByExample.OpenProblems.Resolved.LadderPoints

/-!
# Novák's selection with prescribed points

Fewer than `2 ^ 𝔠` nonprincipal ultrafilters which all contain the set of even numbers can be
included among the points selected in Novák's construction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal
open TopologyByExample.NovakAccumulation

namespace TopologyByExample.OpenProblems.Resolved.NovakPrescribed

open NovakInvolution

/-- The swap moves an ultrafilter containing the even numbers off that class. -/
theorem extension_notMem_evens {u : Ultrafilter ℕ} (hu : u ∈ LadderPoints.evens) :
    extension u ∉ LadderPoints.evens := by
  intro h
  have h' : swap ⁻¹' {n : ℕ | n % 2 = 0} ∈ u := h
  have he : swap ⁻¹' {n : ℕ | n % 2 = 0} = {n : ℕ | n % 2 = 0}ᶜ := by
    ext n
    exact swap_even n
  rw [he] at h'
  exact Ultrafilter.compl_mem_iff_notMem.1 h' hu

theorem extension_mem_principals {u : Ultrafilter ℕ} (h : extension u ∈ principals) :
    u ∈ principals := by
  obtain ⟨n, hn⟩ := h
  exact ⟨swap n, by rw [← extension_pure, hn, extension_involutive]⟩

/-- Any fewer than `2 ^ 𝔠` nonprincipal ultrafilters containing the even numbers occur among the
points of some selection in Novák's construction. -/
theorem exists_selection {P : Set (Ultrafilter ℕ)} (hc : #P < κ) (he : P ⊆ LadderPoints.evens)
    (hp : ∀ p ∈ P, p ∉ principals) :
    ∃ f, Cardinals.Standard.NovakSelection f ∧ P ⊆ range f := by
  classical
  let e : P → NovakRecursion.Index κ := fun p ↦ enumeration.symm
    (adjoin ⟨extension p.val, fun h ↦ hp _ p.property (extension_mem_principals h)⟩)
  have hinj : Function.Injective e := by
    intro p q h
    have h1 := congrArg Subtype.val (adjoin_injective (enumeration.symm.injective h))
    exact Subtype.ext (extension_involutive.injective h1)
  have hmem (p : P) : p.val ∈ eligible (enumeration (e p)) := by
    have h1 : (enumeration (e p)).val = insert (extension p.val) principals := by
      simp only [e, Equiv.apply_symm_apply]
      rfl
    refine ⟨?_, ?_⟩
    · rw [h1]
      exact closure_mono (subset_insert _ _) (denseRange_pure p.val)
    · rw [h1]
      rintro ((h | h) | h)
      · exact extension_ne _ h.symm
      · exact hp _ p.property h
      · exact hp _ p.property h
  let Q : Set (Ultrafilter ℕ) := P ∪ extension '' P
  have hQ : #Q < κ := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_lt_kappa.le hc (mk_image_le.trans_lt hc))
  let C : NovakRecursion.Index κ → Set (Ultrafilter ℕ) := fun a ↦ eligible (enumeration a) \ Q
  have hC (a : NovakRecursion.Index κ) : κ ≤ #(C a) := by
    have h1 := cardinal_eligible (enumeration a)
    refine (Cardinal.mk_sdiff_eq_left ?_ (h1.symm ▸ hQ)).ge.trans' h1.ge
    rw [← Set.infinite_coe_iff, Cardinal.infinite_iff, h1]
    exact aleph0_lt_kappa.le
  let g := NovakRecursion.points κ aleph0_lt_kappa.le extension C hC
  have hg (a) : g a ∈ C a := (NovakRecursion.points_spec κ aleph0_lt_kappa.le extension C hC a).1
  have hgi : Function.Injective g :=
    NovakRecursion.points_injective κ aleph0_lt_kappa.le extension C hC
  have hgd : Disjoint (range g) (extension '' range g) :=
    NovakRecursion.disjoint_image κ aleph0_lt_kappa.le extension extension_involutive
      extension_ne C hC
  let f : NovakRecursion.Index κ → Ultrafilter ℕ := fun a ↦
    if h : ∃ p, e p = a then h.choose.val else g a
  have hfe (p : P) : f (e p) = p.val := by
    have h : ∃ q, e q = e p := ⟨p, rfl⟩
    have h1 : f (e p) = h.choose.val := dite_eq_left h
    rw [h1, hinj h.choose_spec]
  have hfg {a} (h : ¬ ∃ p, e p = a) : f a = g a := dite_eq_right h
  refine ⟨f, ⟨?_, ?_, ?_⟩, fun p h ↦ ⟨e ⟨p, h⟩, hfe _⟩⟩
  · intro a b hab
    by_cases ha : ∃ p, e p = a <;> by_cases hb : ∃ p, e p = b
    · obtain ⟨p, rfl⟩ := ha
      obtain ⟨q, rfl⟩ := hb
      rw [hfe, hfe] at hab
      rw [Subtype.ext hab]
    · obtain ⟨p, rfl⟩ := ha
      rw [hfe, hfg hb] at hab
      exact ((hg b).2 (Or.inl (hab ▸ p.property))).elim
    · obtain ⟨p, rfl⟩ := hb
      rw [hfe, hfg ha] at hab
      exact ((hg a).2 (Or.inl (hab ▸ p.property))).elim
    · rw [hfg ha, hfg hb] at hab
      exact hgi hab
  · intro a
    by_cases ha : ∃ p, e p = a
    · obtain ⟨p, rfl⟩ := ha
      rw [hfe]
      exact hmem p
    · rw [hfg ha]
      exact (hg a).1
  · rw [disjoint_left]
    rintro _ ⟨a, rfl⟩ ⟨_, ⟨b, rfl⟩, hab⟩
    by_cases ha : ∃ p, e p = a <;> by_cases hb : ∃ p, e p = b
    · obtain ⟨p, rfl⟩ := ha
      obtain ⟨q, rfl⟩ := hb
      rw [hfe, hfe] at hab
      exact extension_notMem_evens (he q.property) (hab ▸ he p.property)
    · obtain ⟨p, rfl⟩ := ha
      rw [hfe, hfg hb] at hab
      refine (hg b).2 (Or.inr ⟨p.val, p.property, ?_⟩)
      rw [← hab, extension_involutive]
    · obtain ⟨q, rfl⟩ := hb
      rw [hfe, hfg ha] at hab
      exact (hg a).2 (Or.inr ⟨q.val, q.property, hab⟩)
    · rw [hfg ha, hfg hb] at hab
      exact disjoint_left.1 hgd (mem_range_self a) ⟨g b, mem_range_self b, hab⟩

end TopologyByExample.OpenProblems.Resolved.NovakPrescribed
