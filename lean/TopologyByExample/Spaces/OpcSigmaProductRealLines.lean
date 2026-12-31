/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.TinyBundle015

/-!
# The one-point compactification of the Σ-product of real lines

Countably many neighbourhoods of zero leave all but countably many
coordinates free. The complement of each neighbourhood of infinity is
bounded in each coordinate. Using a different free coordinate to escape
each bound gives a common point of both families of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter OnePoint

namespace TopologyByExample.PointGames

variable {Γ : Type*}

/-- The one-point compactification of a Σ-product of real lines is KC. -/
theorem kc_onePoint_sigmaGroup : KCSpace (OnePoint ↥(sigmaGroup Γ)) := by
  have := sigma_proximal (Γ := Γ)
  have := ProximalSpace.wSpace (X := sigmaGroup Γ)
  have := WSpace.frechet (X := sigmaGroup Γ)
  have : KCSpace (sigmaGroup Γ) := kcSpace_of_t2Space
  exact kcSpace_onePoint_of_compactlyGeneratedSpace

private theorem zero_coordinates {A : Set (OnePoint ↥(sigmaGroup Γ))}
    (ha : A ∈ 𝓝 (↑(0 : sigmaGroup Γ) : OnePoint ↥(sigmaGroup Γ))) :
    ∃ s : Finset Γ, ∀ x : sigmaGroup Γ, (∀ i ∈ s, x.val i = 0) → ↑x ∈ A := by
  have h : ((↑) : sigmaGroup Γ → OnePoint ↥(sigmaGroup Γ)) ⁻¹' A ∈ 𝓝 (0 : sigmaGroup Γ) :=
    continuous_coe.continuousAt ha
  rw [nhds_subtype_eq_comap, mem_comap] at h
  obtain ⟨U, hu, hs⟩ := h
  rw [nhds_pi, mem_pi'] at hu
  obtain ⟨s, V, hv, hsub⟩ := hu
  refine ⟨s, fun x hx ↦ hs (a := x) (hsub (a := x.val) ?_)⟩
  intro i hi
  rw [hx i hi]
  exact mem_of_mem_nhds (hv i)

private theorem large_coordinate {B : Set (OnePoint ↥(sigmaGroup Γ))} (hb : B ∈ 𝓝 ∞)
    (i : Γ) : ∃ b : ℝ, ∀ x : sigmaGroup Γ, b < x.val i → ↑x ∈ B := by
  obtain ⟨U, hu, ho, hi⟩ := mem_nhds_iff.mp hb
  have hc := ((isOpen_iff_of_mem hi).mp ho).2
  have he : Continuous fun x : sigmaGroup Γ ↦ x.val i :=
    (continuous_apply i).comp continuous_subtypeVal
  obtain ⟨b, h⟩ := (hc.image he).bddAbove
  refine ⟨b, fun x hx ↦ hu ?_⟩
  exact by_contra fun hn ↦ hx.not_ge (h ⟨x, hn, rfl⟩)

/-- An uncountable set of coordinates prevents any sequence of refinements
from separating zero and infinity with multiplicity one everywhere. -/
theorem not_subparacompact_onePoint_sigmaGroup [Uncountable Γ] :
    ¬ SubparacompactSpace (OnePoint ↥(sigmaGroup Γ)) := by
  classical
  apply not_subpara_of_common_point (coe_ne_infty (0 : sigmaGroup Γ))
  intro A B ha hb
  choose s hs using fun n ↦ zero_coordinates (ha n)
  let S := ⋃ n, (s n : Set Γ)
  have hc : S.Countable := countable_iUnion fun n ↦ (s n).countable_toSet
  have hi : Sᶜ.Infinite := fun hf ↦ not_countable_univ
    ((hc.union hf.countable).mono (union_compl_self S).ge)
  let e := Set.Infinite.natEmbedding _ hi
  let f (n : ℕ) := (e n).val
  have hf : Injective f := fun _ _ h ↦ e.injective (Subtype.ext h)
  choose b h using fun n ↦ large_coordinate (hb n) (f n)
  let t := fun n ↦ b n + 1
  let g := extend f t (fun _ ↦ 0)
  have hg (i) (hi : i ∉ range f) : g i = 0 := extend_apply' t (fun _ ↦ 0) i hi
  have hsupp : {i | g i ≠ 0}.Countable := (countable_range f).mono fun i hne ↦
    by_contra fun hn ↦ hne (hg i hn)
  let x : sigmaGroup Γ := ⟨g, hsupp⟩
  refine ⟨↑x, fun n ↦ ⟨hs n x ?_, h n x ?_⟩⟩
  · intro i hi
    apply hg
    rintro ⟨m, rfl⟩
    exact (e m).property (mem_iUnion.mpr ⟨n, hi⟩)
  · change b n < g (f n)
    rw [show g (f n) = b n + 1 from hf.extend_apply t _ n]
    exact lt_add_one _

end TopologyByExample.PointGames
