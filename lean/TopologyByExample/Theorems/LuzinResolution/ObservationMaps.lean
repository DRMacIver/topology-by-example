/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Motion
public import Mathlib.Topology.GDelta.Basic

/-!
# Countably many coordinates control maps to spaces with a Gδ diagonal

For a compact family of maps, project off the parameter before
applying finite separation. Countably many tests for equality in
the target give countably many exceptional coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Products

open scoped unitInterval

variable {ι : Type*} {E : ι → Set ℝ}

variable {K Y : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace Y]

/-- A compact family of maps into a space with a Gδ diagonal
uses only countably many exceptional coordinates per factor. -/
theorem countable_observation (h : IsGδ (diagonal Y))
    (f : C(K × Family E, Y)) :
    ∃ S : ∀ i, Set (E i), (∀ i, (S i).Countable) ∧
      ∀ k p q, observe S p = observe S q → f (k, p) = f (k, q) := by
  obtain ⟨U, ho, hu⟩ := h.eq_iInter_nat
  let F (a : K × Family E × Family E) := (f (a.1, a.2.1), f (a.1, a.2.2))
  have hf : Continuous F :=
    (f.continuous.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
      (f.continuous.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))
  let B (n : ℕ) := Prod.snd '' (F ⁻¹' (U n)ᶜ)
  have hb (n) : IsCompact (B n) :=
    ((ho n).isClosed_compl.preimage hf).isCompact.image continuous_snd
  have hd (n) (p : Family E) : (p, p) ∉ B n := by
    rintro ⟨⟨k, q, r⟩, hn, he⟩
    obtain ⟨hq, hr⟩ := Prod.mk.inj he
    subst q r
    have he' : (f (k, p), f (k, p)) ∈ diagonal Y := rfl
    rw [hu] at he'
    exact hn (mem_iInter.mp he' n)
  choose T ht hT using fun n ↦ finite_separation (hb n) (hd n)
  let S (i : ι) := ⋃ n, T n i
  refine ⟨S, fun i ↦ countable_iUnion fun n ↦ (ht n i).countable, fun k p q he ↦ ?_⟩
  change (f (k, p), f (k, q)) ∈ diagonal Y
  rw [hu]
  refine mem_iInter.mpr fun n ↦ by_contra fun hn ↦ ?_
  exact hT n p q ⟨(k, p, q), hn, rfl⟩ (observe_mono (fun i ↦ subset_iUnion _ n) he)

/-- A map from a compactum which is constant on the fibres of a
Hausdorff projection can be precomposed with any map whose projection
is continuous. -/
theorem continuous_from_projection {X Z W : Type*}
    [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Z] [T2Space Z]
    [TopologicalSpace W] {p : X → Z} (hp : Continuous p) {f : X → Y} (hf : Continuous f)
    (he : ∀ x y, p x = p y → f x = f y) {g : W → X} (hg : Continuous (p ∘ g)) :
    Continuous (f ∘ g) := by
  refine continuous_iff_isClosed.mpr fun C hc ↦ ?_
  have eq : (f ∘ g) ⁻¹' C = (p ∘ g) ⁻¹' (p '' (f ⁻¹' C)) := by
    ext w
    refine ⟨fun h ↦ mem_image_of_mem _ h, ?_⟩
    rintro ⟨x, hx, hx'⟩
    change f (g w) ∈ C
    rw [← he x (g w) hx']
    exact hx
  rw [eq]
  exact (hp.isClosedMap _ (hc.preimage hf)).preimage hg

end Products

end TopologyByExample.LuzinResolution
