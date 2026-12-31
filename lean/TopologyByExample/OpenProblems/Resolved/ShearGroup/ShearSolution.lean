/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ShearGroup.Escape

/-!
# A Lindelöf group without nontrivial metrizable quotients

Suppose an open continuous homomorphism onto a nontrivial metrizable group
detects one of the shears. From each set in a countable neighbourhood basis
at the identity choose a shear image, going farther along its row each time.
The resulting set misses the identity but has closed preimage on every
compact probe, contradicting openness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ShearGroup

open TopologicalSpace

variable {H : Type} [Group H] [TopologicalSpace H] [MetrizableSpace H]
    {φ : G →* H}

omit [MetrizableSpace H] in
private theorem small {i k : ℕ} (h : i ≠ k) (hφ : Continuous φ)
    {U : Set H} (hu : U ∈ 𝓝 1) : ∃ a : ℝ, a ≠ 0 ∧ φ (letter h a) ∈ U := by
  let c (t : unitInterval) := φ (letter h t)
  have hc : c 0 = 1 := by simp [c, letter_zero]
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp
    ((hφ.comp (path h)).continuousAt.preimage_mem_nhds (x := 0) (hc.symm ▸ hu))
  by_contra! hn
  have he : W = {(0 : unitInterval)} := by
    refine Subset.antisymm (fun t ht ↦ ?_) (singleton_subset_iff.mpr hx)
    apply Subtype.ext
    exact by_contra fun h' ↦ hn _ h' (hw ht)
  have hd : IsClopen W := ⟨he ▸ isClosed_singleton, ho⟩
  exact one_ne_zero (α := unitInterval) (show (1 : unitInterval) ∈ {(0 : unitInterval)} from
    he ▸ (hd.eq_univ ⟨_,hx⟩).ge (mem_univ _))

private theorem no_quotient [Nontrivial H] (hφ : Continuous φ) (ho : IsOpenMap φ)
    (hs : Surjective φ) : False := by
  obtain ⟨y, hy⟩ := exists_ne (1 : H)
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨i,j,h,t,ht⟩ := detected φ ⟨x, hy⟩
  obtain ⟨m, hm⟩ := escape φ h ht .one
  let k (n : ℕ) := max m i + n + 1
  have e (n) : i ≠ k n := by unfold k; omega
  obtain ⟨U, hu⟩ := (𝓝 (1 : H)).exists_antitone_basis
  choose a ha hm' using fun n ↦ small (e n) hφ (hu.mem n)
  let z (n : ℕ) := φ (letter (e n) (a n))
  let S := φ ⁻¹' (range z)ᶜ
  have h1 : (1 : G) ∈ S := by
    rintro ⟨n, hn⟩
    exact hm (k n) (by unfold k; omega) _ _ (ha n) (fun _ ↦ ⟨0, by simp⟩) hn.symm
  have hS : IsOpen S := by
    apply (probe_final.opens S).mpr
    intro w
    obtain ⟨b, hb⟩ := escape φ h ht w
    have he : probe w ⁻¹' S = (φ ∘ probe w) ⁻¹' (z '' Iic b)ᶜ := by
      ext p
      constructor
      · exact fun hp hq ↦ hp (image_subset_range _ _ hq)
      intro hp
      rintro ⟨n, hn⟩
      rcases le_or_gt n b with hnb | hnb
      · exact hp ⟨n, hnb, hn⟩
      exact hb (k n) (by unfold k; omega) _ _ (ha n) p hn.symm
    rw [he]
    exact ((finite_Iic b).image z).isClosed.isOpen_compl.preimage
      (hφ.comp (probe_final.continuous w))
  obtain ⟨n, _, hn⟩ := hu.toHasBasis.mem_iff.mp ((ho S hS).mem_nhds ⟨1,h1,map_one φ⟩)
  obtain ⟨g,hg,he⟩ := hn (hm' n)
  exact hg ⟨n, he.symm⟩

/-- TBE-OP-1584 has a negative answer even for a σ-compact group. -/
theorem op1584 : ¬ TopologicalGroups.LeidermanMorrisTkachenkoSeparableQuotientLindelof := by
  intro h
  obtain ⟨H, g, t, _, ht, hi, _, hm, φ, hc, ho, hs⟩ :=
    h G inferInstance inferInstance inferInstance not_td
  exact no_quotient hc ho hs

end TopologyByExample.OpenProblems.Resolved.ShearGroup
