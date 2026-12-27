/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerMatches

/-!
# Extending a match inside a controlled neighbourhood

For an unmatched point restrict the support of the next move both
in the image and in the domain. The binary tests then stay fixed
even on points not yet matched.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

variable {X J : Type} [TopologicalSpace X] {T : Tests X J} {c : Control T}
  {W D E : Set X} {P : X → X → Prop}

theorem inside {U : Set X} {e : X ≃ₜ X} (h : EqOn e id Uᶜ) {x : X} :
    e x ∈ U ↔ x ∈ U := by
  constructor
  · intro hx
    by_contra hn
    exact hn ((show e x = x from h hn) ▸ hx)
  intro hx
  by_contra hn
  exact hn ((e.injective (show e (e x) = e x from h hn)).symm ▸ hx)

theorem preserve {B : Type} {U : Set X} {e : X ≃ₜ X} (h : EqOn e id Uᶜ)
    (f : X → B) {b : B} (hf : ∀ y ∈ U, f y = b) (x : X) : f (e x) = f x := by
  by_cases hx : x ∈ U
  · exact (hf _ ((inside h).mpr hx)).trans (hf x hx).symm
  exact congrArg f (h hx)

namespace Match

theorem forward [T1Space X] (s : Match c W D E P) (n : ℕ)
    (hd : D ⊆ c.H) (he : E ⊆ c.H) (ho : IsOpen W) (hw : D ⊆ W)
    (hE : Flexible W D E P) {x : X} (hx : x ∈ D) :
    ∃ t, Next n s t ∧ x ∈ t.K := by
  by_cases h : x ∈ s.K
  · exact ⟨s, Next.refl n s, h⟩
  let y := s.h x
  have hy : y ∈ c.H := (s.core x).mpr (hd hx)
  have hu : y ∉ s.h '' s.K := fun hm ↦ h ((s.h.injective.mem_set_image).mp hm)
  let U := {z | z ∉ s.h '' s.K ∧
      (∀ j, c.time j ≤ n → T.read z j = T.read y j) ∧
      ∀ j, c.time j ≤ n → T.read (s.h.symm z) j = T.read x j}
  have hU : U ∈ 𝓝 y := by
    have ht : Tendsto s.h.symm (𝓝 y) (𝓝 x) := by
      simpa [y] using s.h.symm.continuous.tendsto y
    exact inter_mem ((s.finite.image s.h).isClosed.isOpen_compl.mem_nhds hu)
      (inter_mem (c.quiet y hy n) (ht.eventually (c.quiet x (hd hx) n)))
  have hyw : y ∈ W := (inside s.outside).mpr (hw hx)
  obtain ⟨z, hm, hz, hp⟩ := mem_closure_iff_nhds.mp (hE x hx hyw) _
    (c.moves y hy (U ∩ W) (inter_mem hU (ho.mem_nhds hyw)))
  obtain ⟨e, heq, hb', hg⟩ := hm (he hz)
  have hb : EqOn e id Uᶜ := hb'.mono (compl_subset_compl.mpr inter_subset_left)
  have keep : EqOn (s.h.trans e) s.h s.K := fun a ha ↦
    hb (show s.h a ∈ Uᶜ from fun h' ↦ h'.1 (mem_image_of_mem _ ha))
  let t : Match c W D E P :=
    ⟨s.h.trans e, insert x s.K, s.finite.insert _, insert_subset hx s.source, by
      intro a ha
      rcases ha with rfl | ha
      · exact heq.symm ▸ hz
      exact (keep ha).symm ▸ s.target ha, fun a ↦ (hg _).trans (s.core a), by
      intro a ha
      change e (s.h a) = a
      rw [show s.h a = a from s.outside ha]
      exact hb' (fun h ↦ ha h.2), by
      intro a ha
      rcases ha with rfl | ha
      · exact heq.symm ▸ hp
      exact (keep ha).symm ▸ s.allowed a ha⟩
  refine ⟨t, ⟨subset_insert _ _, keep, ?_, ?_⟩, mem_insert _ _⟩
  · intro j hj a
    exact preserve hb (fun z ↦ T.read z j) (fun _ h' ↦ h'.2.1 j hj) (s.h a)
  intro j hj a
  have he' := preserve hb (fun z ↦ T.read (s.h.symm z) j)
    (fun _ h' ↦ h'.2.2 j hj) (e.symm a)
  rw [Homeomorph.apply_symm_apply] at he'
  exact he'.symm

end Match

end TopologyByExample.SplitPower
