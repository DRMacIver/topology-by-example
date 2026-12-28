/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Topology.Compactification.StoneCech
import TopologyByExample.Theorems.SparseTwin007

/-!
# Countable local π-bases and maps onto cubes

Let `X` be a compact Hausdorff space in which every countable set `A` has the following property: at
each accumulation point `t` of `A` there is a countable family of open sets which behaves like a
local π-base of `t` in the closure of `A`. Then `X` does not map continuously onto an uncountable
separable cube, and so it contains no copy of `βℕ`. This is the argument at the end of the proof of
Theorem 3.2 in Dow and Shelah, *An Efimov space from Martin's Axiom*: by irreducibility a map onto
the cube would give a point of the cube with a countable local π-base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

/-- At each accumulation point of a countable set there is a countable family of open sets that
meet the closure of the set in nonempty sets forming a local π-base. -/
@[expose] def CountableLocalPiBases (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, A.Countable → ∀ t ∈ closure (A \ {t}), ∃ 𝒲 : Set (Set X), 𝒲.Countable ∧
    (∀ W ∈ 𝒲, IsOpen W ∧ (W ∩ closure A).Nonempty) ∧
      ∀ O, IsOpen O → t ∈ O → ∃ W ∈ 𝒲, W ∩ closure A ⊆ O

/-- No point of an uncountable cube has a countable local π-base. -/
theorem no_countable_piBase_cube {ι : Type} [Uncountable ι] (y : ι → unitInterval)
    {𝒱 : Set (Set (ι → unitInterval))} (hc : 𝒱.Countable)
    (h : ∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty) :
    ¬ ∀ O, IsOpen O → y ∈ O → ∃ V ∈ 𝒱, V ⊆ O := by
  classical
  intro hy
  have h1 : ∀ V ∈ 𝒱, ∃ q ∈ V, ∃ I : Finset ι, ∀ q', (∀ i ∈ I, q' i = q i) → q' ∈ V := by
    intro V hV
    obtain ⟨hVo, q, hq⟩ := h V hV
    obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.mp hVo q hq
    exact ⟨q, hq, I, fun q' hq' ↦ hIu fun i hi ↦ by
      rw [hq' i hi]
      exact (hu i hi).2⟩
  choose! q hq I hI using h1
  have h2 : (⋃ V ∈ 𝒱, (I V : Set ι)).Countable := hc.biUnion fun V _ ↦ (I V).countable_toSet
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ V ∈ 𝒱, (I V : Set ι) := by
    by_contra! h3
    exact not_countable_univ (h2.mono fun i _ ↦ h3 i)
  obtain ⟨w, hw⟩ := exists_ne (y i)
  obtain ⟨V, hV, hVO⟩ := hy {z | z i ≠ w}
    (isOpen_ne_fun (continuous_apply i) continuous_const) hw.symm
  refine hVO (hI V hV (Function.update (q V) i w) fun j hj ↦ ?_) (Function.update_self i _ _)
  exact Function.update_of_ne (fun hji : j = i ↦ hi (mem_iUnion₂.mpr ⟨V, hV, hji ▸ hj⟩)) _ _

/-- A compact space with countable local π-bases in closures of countable sets does not map onto an
uncountable separable cube. -/
theorem CountableLocalPiBases.not_surjective {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hX : CountableLocalPiBases X) {ι : Type} [Uncountable ι]
    [SeparableSpace (ι → unitInterval)] {f : X → ι → unitInterval} (hf : Continuous f) :
    ¬ Function.Surjective f := by
  intro hs
  obtain ⟨E, hEc, hEs, hEmin⟩ := exists_compact_surjective_zorn_subset hf hs
  have hEcl : IsClosed E := (isCompact_iff_compactSpace.mpr hEc).isClosed
  have hmin : ∀ F ⊆ E, IsClosed F → f '' F = univ → F = E := by
    intro F hFE hF hFs
    by_contra hne
    refine hEmin (Subtype.val ⁻¹' F) (fun h ↦ hne (hFE.antisymm fun x hx ↦ ?_))
      (hF.preimage continuous_subtypeVal) ?_
    · exact (h ▸ mem_univ (⟨x, hx⟩ : E) : (⟨x, hx⟩ : E) ∈ Subtype.val ⁻¹' F)
    · rw [← hFs]
      ext y
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨x, hx, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨⟨x, hFE hx⟩, hx, rfl⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (ι → unitInterval)
  have hsec : ∀ y, ∃ x ∈ E, f x = y := fun y ↦ (hEs ▸ mem_univ y : y ∈ f '' E)
  choose g hgE hg using hsec
  let A := g '' D
  have hAE : A ⊆ E := image_subset_iff.mpr fun y _ ↦ hgE y
  have hAcl : closure A = E := by
    refine hmin _ (closure_minimal hAE hEcl) isClosed_closure (eq_univ_of_univ_subset ?_)
    rw [← hDd.closure_eq]
    refine closure_minimal (fun y hy ↦ ⟨g y, subset_closure (mem_image_of_mem g hy), hg y⟩) ?_
    exact (isClosed_closure.isCompact.image hf).isClosed
  have hAinf : A.Infinite := by
    intro hfin
    have h1 : D.Finite := (hfin.image f).subset fun y hy ↦ ⟨g y, mem_image_of_mem g hy, hg y⟩
    have h2 : (univ : Set (ι → unitInterval)).Finite := by
      rw [← hDd.closure_eq, h1.isClosed.closure_eq]
      exact h1
    exact infinite_univ h2
  obtain ⟨t, ht⟩ := hAinf.exists_accPt_principal
  have htA : t ∈ closure (A \ {t}) := 
    mem_closure_iff_clusterPt.mpr (accPt_principal_iff_clusterPt.mp ht)
  have htE : t ∈ E := hAcl ▸ closure_mono sdiff_subset htA
  obtain ⟨𝒲, h𝒲, hW, hWO⟩ := hX A (hDc.image g) t htA
  rw [hAcl] at hW hWO
  have hopen : ∀ W, IsOpen W → IsOpen (f '' (E \ W))ᶜ := fun W hWo ↦
    ((hEcl.sdiff hWo).isCompact.image hf).isClosed.isOpen_compl
  refine no_countable_piBase_cube (f t) (h𝒲.image fun W ↦ (f '' (E \ W))ᶜ)
    (forall_mem_image.mpr fun W h1 ↦ ⟨hopen W (hW W h1).1, ?_⟩) fun O hO htO ↦ ?_
  · by_contra h2
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h2
    obtain ⟨x, hxW, hxE⟩ := (hW W h1).2
    have h3 := hmin _ sdiff_subset (hEcl.sdiff (hW W h1).1) h2
    exact (h3.ge hxE).2 hxW
  · obtain ⟨W, h1, h2⟩ := hWO (f ⁻¹' O) (hO.preimage hf) htO
    refine ⟨_, mem_image_of_mem _ h1, fun y hy ↦ ?_⟩
    have h3 : g y ∈ W := by
      by_contra h3
      exact hy ⟨g y, ⟨hgE y, h3⟩, hg y⟩
    exact hg y ▸ h2 ⟨h3, hgE y⟩

/-- A compact space with countable local π-bases in closures of countable sets contains no copy
of `βℕ`. -/
theorem CountableLocalPiBases.not_containsBetaNat {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hX : CountableLocalPiBases X) : ¬ ContainsBetaNat X := by
  rintro ⟨g, hg⟩
  have : SeparableSpace ((ℕ → Bool) → unitInterval) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective id Function.injective_id
  have : Uncountable (ℕ → Bool) := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa using Cardinal.aleph0_lt_continuum
  have hcl : IsClosedEmbedding g := hg.continuous.isClosedEmbedding hg.injective
  obtain ⟨d, hd⟩ := exists_dense_seq ((ℕ → Bool) → unitInterval)
  have hφ := continuous_ultrafilter_extend d
  obtain ⟨F, hF⟩ := ContinuousMap.exists_extension hcl ⟨Ultrafilter.extend d, hφ⟩
  have hFg : ∀ u, F (g u) = Ultrafilter.extend d u := fun u ↦ DFunLike.congr_fun hF u
  refine hX.not_surjective F.continuous fun y ↦ ?_
  have h1 : y ∈ range (Ultrafilter.extend d) := by
    refine closure_minimal ?_ (isCompact_range hφ).isClosed (hd y)
    rintro _ ⟨n, rfl⟩
    exact ⟨pure n, congrFun (ultrafilter_extend_extends d) n⟩
  obtain ⟨u, hu⟩ := h1
  exact ⟨g u, (hFg u).trans hu⟩

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
