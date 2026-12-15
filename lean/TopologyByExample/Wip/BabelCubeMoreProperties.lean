/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BabelCube
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.ArcConnectedness
public import Mathlib.Analysis.Real.Cardinality

/-!
# More properties of the Babel cubes

Further values of `TopologyByExample.BabelCube` and `TopologyByExample.ConnectedBabelCube`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

/-! ### Extremal disconnectedness -/

section Extremal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Extremal disconnectedness passes to images under continuous open surjections. -/
theorem extremallyDisconnected_of_isOpenMap {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f)
    (hs : Surjective f) [ExtremallyDisconnected X] : ExtremallyDisconnected Y where
  open_closure U hU := by
    have h := ExtremallyDisconnected.open_closure _ (hU.preimage hf)
    rw [← ho.preimage_closure_eq_closure_preimage hf] at h
    simpa [hs.image_preimage] using ho _ h

/-- The pseudocircle is not extremally disconnected: the closure of `{b₀}` is `{a₀, a₁, b₀}`,
which is not open. -/
theorem not_extremallyDisconnected_pseudocircle : ¬ExtremallyDisconnected Pseudocircle := by
  intro h
  have ho := h.open_closure {Pseudocircle.b₀}
    (Pseudocircle.isOpen_iff.2 fun x y hxy hx ↦ by revert x y; decide)
  rw [Topology.IsUpperSet.closure_eq_lowerClosure, Pseudocircle.isOpen_iff] at ho
  have hb : Pseudocircle.b₁ ∈ (lowerClosure ({Pseudocircle.b₀} : Set Pseudocircle) : Set _) :=
    ho (show Pseudocircle.a₀ ≤ Pseudocircle.b₁ by decide)
      (mem_lowerClosure.2 ⟨Pseudocircle.b₀, rfl, by decide⟩)
  obtain ⟨z, hz, hle⟩ := mem_lowerClosure.1 hb
  rw [mem_singleton_iff] at hz
  subst hz
  exact absurd hle (by decide)

/-- A product of nonempty spaces with a factor that is not extremally disconnected is not
extremally disconnected. -/
theorem not_extremallyDisconnected_pi {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, Nonempty (Z i)] (j : ι) (h : ¬ExtremallyDisconnected (Z j)) :
    ¬ExtremallyDisconnected (∀ i, Z i) := fun _ ↦ h <|
  extremallyDisconnected_of_isOpenMap (continuous_apply j) (isOpenMap_eval j)
    (surjective_eval j)

end Extremal

/-! ### Semiregularity -/

section Semiregular

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] [∀ i, Nonempty (Z i)]

/-- If some factor has a point `a` all of whose neighbourhoods are dense, and a neighbourhood of
`a` other than the whole factor, then the product is not semiregular. -/
theorem not_semiregularSpace_pi (j : ι) {a : Z j} (hd : ∀ s ∈ 𝓝 a, Dense s) {U : Set (Z j)}
    (hU : U ∈ 𝓝 a) (hne : U ≠ univ) : ¬SemiregularSpace (∀ i, Z i) := by
  classical
  intro h
  let x : ∀ i, Z i := update (fun _ ↦ Classical.arbitrary _) j a
  have hxj : x j = a := update_self _ _ _
  have hS : eval j ⁻¹' U ∈ 𝓝 x := (continuous_apply j).continuousAt.preimage_mem_nhds (hxj ▸ hU)
  obtain ⟨W, hW, hxW, hWS⟩ := h.isTopologicalBasis.mem_nhds_iff.1 hS
  have hW' : interior (closure W) = W := hW
  have hWo : IsOpen W := hW' ▸ isOpen_interior
  have hWn := hWo.mem_nhds hxW
  rw [nhds_pi, Filter.mem_pi] at hWn
  obtain ⟨I, hI, t, ht, hIW⟩ := hWn
  obtain ⟨b, hb⟩ : ∃ b, b ∉ U := by
    by_contra! hall
    exact hne (eq_univ_of_forall hall)
  let y := update x j b
  have hV : IsOpen ((I \ {j}).pi fun i ↦ interior (t i)) :=
    isOpen_set_pi (hI.sdiff) fun _ _ ↦ isOpen_interior
  have hyV : y ∈ (I \ {j}).pi fun i ↦ interior (t i) := fun i hi ↦ by
    have hij : i ≠ j := hi.2
    change update x j b i ∈ interior (t i)
    rw [update_of_ne hij]
    exact mem_interior_iff_mem_nhds.2 (ht i)
  have hVW : ((I \ {j}).pi fun i ↦ interior (t i)) ⊆ closure W := by
    refine Subset.trans ?_ (closure_mono hIW)
    rw [closure_pi_set]
    intro z hz i hi
    by_cases hij : i = j
    · subst hij
      change z i ∈ closure (t i)
      rw [(hd _ (hxj ▸ ht i)).closure_eq]
      exact mem_univ _
    · exact subset_closure (interior_subset (hz i ⟨hi, hij⟩))
  have hyW : y ∈ W := hW' ▸ interior_maximal hVW hV hyV
  have := hWS hyW
  simp only [mem_preimage, eval, y, update_self] at this
  exact hb this

end Semiregular

/-! ### Countable dispersion sets -/

section Dispersion

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- An uncountable product with a finite factor that has two distinct inseparable points has no
countable dispersion set: changing that coordinate only, the projection forgetting it has
uncountable range, and outside a countable set two inseparable points remain. -/
theorem not_hasCountableDispersionSet_pi (j : ι) [Finite (Z j)] {a b : Z j} (hab : a ≠ b)
    (hins : Inseparable a b) (hunc : ¬Countable (∀ i, Z i)) :
    ¬HasCountableDispersionSet (∀ i, Z i) := by
  classical
  rintro ⟨D, hD, htd⟩
  let f : (∀ i, Z i) → (∀ i, Z i) := fun w ↦ update w j a
  have hrange : ¬(range f).Countable := by
    intro hc
    have : Countable (range f) := hc.to_subtype
    refine hunc (Function.Injective.countable (f := fun w ↦ ((⟨f w, w, rfl⟩ : range f), w j)) ?_)
    intro w w' hww
    simp only [Prod.mk.injEq] at hww
    funext i
    by_cases hij : i = j
    · subst hij
      exact hww.2
    · have := congrFun (congrArg Subtype.val hww.1) i
      simpa [f, update_of_ne hij] using this
  obtain ⟨r, ⟨w, rfl⟩, hr⟩ : (range f \ f '' D).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact hrange ((hD.image f).mono h)
  have hff : f (f w) = f w := update_idem _ _ _
  let r' := update (f w) j b
  have hfr' : f r' = f w := by simp only [f, r', update_idem]
  have h1 : f w ∉ D := fun h ↦ hr ⟨f w, h, hff⟩
  have h2 : r' ∉ D := fun h ↦ hr ⟨r', h, hfr'⟩
  have hins' : Inseparable (f w) r' := by
    refine inseparable_pi.2 fun i ↦ ?_
    by_cases hij : i = j
    · subst hij
      simpa [f, r'] using hins
    · simp only [r', update_of_ne hij]
      rfl
  have hpre : IsPreconnected ({f w, r'} : Set (∀ i, Z i)) :=
    isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert _ _))
      (insert_subset_iff.2 ⟨subset_closure rfl, singleton_subset_iff.2
        (specializes_iff_mem_closure.1 hins'.specializes)⟩)
  have hsub : ({f w, r'} : Set (∀ i, Z i)) ⊆ Dᶜ :=
    insert_subset_iff.2 ⟨h1, singleton_subset_iff.2 h2⟩
  have heq : f w = r' := htd _ hsub hpre (mem_insert _ _) (mem_insert_of_mem _ rfl)
  have := congrFun heq j
  simp only [f, r', update_self] at this
  exact hab this

end Dispersion

/-! ### Indiscrete factors -/

/-- Two distinct points of the two-point indiscrete space are inseparable. -/
theorem inseparable_indiscrete (x y : Indiscrete 1) : Inseparable x y :=
  inseparable_iff_forall_isOpen.2 fun s hs ↦ by
    rcases (TopologicalSpace.isOpen_top_iff s).1 hs with rfl | rfl <;> simp

/-- A space homeomorphic to an indiscrete space is indiscrete. -/
theorem indiscreteTopology_of_homeomorph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [IndiscreteTopology A] (e : A ≃ₜ B) : IndiscreteTopology B :=
  e.symm.isInducing.indiscreteTopology

/-- Every neighbourhood of `a₀` in the pseudocircle is dense. -/
theorem pseudocircle_dense_of_mem_nhds {s : Set Pseudocircle} (hs : s ∈ 𝓝 Pseudocircle.a₀) :
    Dense s := by
  rw [Topology.IsUpperSet.nhds_eq_principal_Ici, mem_principal] at hs
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun y ↦ ?_)
  rw [Topology.IsUpperSet.closure_eq_lowerClosure]
  cases y
  · exact mem_lowerClosure.2 ⟨.b₀, hs (show Pseudocircle.a₀ ≤ .b₀ by decide), by decide⟩
  · exact mem_lowerClosure.2 ⟨.b₀, hs (show Pseudocircle.a₀ ≤ .b₀ by decide), by decide⟩
  · exact mem_lowerClosure.2 ⟨.b₀, hs (show Pseudocircle.a₀ ≤ .b₀ by decide), le_rfl⟩
  · exact mem_lowerClosure.2 ⟨.b₁, hs (show Pseudocircle.a₀ ≤ .b₁ by decide), le_rfl⟩

/-- A product of nonempty spaces with a factor homeomorphic to the pseudocircle is not
semiregular. -/
theorem not_semiregularSpace_pi_of_homeomorph {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, Nonempty (Z i)] (j : ι) (e : Pseudocircle ≃ₜ Z j) :
    ¬SemiregularSpace (∀ i, Z i) := by
  refine not_semiregularSpace_pi j (a := e .a₀) (fun s hs ↦ ?_)
    (U := e.symm ⁻¹' Ici .a₀) (e.symm.continuous.continuousAt.preimage_mem_nhds ?_) fun h ↦ ?_
  · have hd := pseudocircle_dense_of_mem_nhds (e.continuous.continuousAt.preimage_mem_nhds hs)
    simpa [image_preimage_eq s e.surjective] using
      e.surjective.denseRange.dense_image e.continuous hd
  · rw [e.symm_apply_apply]
    exact (Pseudocircle.isOpen_iff.2 (IsUpperSet.Ici _)).mem_nhds self_mem_Ici
  · have : e .a₁ ∈ e.symm ⁻¹' Ici Pseudocircle.a₀ := h ▸ mem_univ (e .a₁)
    rw [mem_preimage, e.symm_apply_apply] at this
    exact absurd this (by decide)

end BabelCube

/-! ### The Babel cube -/

namespace BabelCube

/-- The Babel cube is not extremally disconnected: the pseudocircle is a factor. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  refine not_extremallyDisconnected_pi (Z := Factor) j fun h ↦ ?_
  exact not_extremallyDisconnected_pseudocircle
    (extremallyDisconnected_of_isOpenMap e.symm.continuous e.symm.isOpenMap e.symm.surjective)

/-- The Babel cube is not semiregular: the pseudocircle is a factor. -/
theorem not_semiregularSpace : ¬SemiregularSpace BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  exact not_semiregularSpace_pi_of_homeomorph (Z := Factor) j e

theorem not_countable : ¬Countable BabelCube := fun h ↦ by
  have := Cardinal.mk_le_aleph0_iff.2 h
  rw [mk_eq_continuum] at this
  exact absurd this (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The Babel cube has no countable dispersion set: a factor is the indiscrete two-point
space. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Indiscrete 1)
  exact not_hasCountableDispersionSet_pi (Z := Factor) j
    (a := e (show Indiscrete 1 from (0 : Fin 2))) (b := e (show Indiscrete 1 from (1 : Fin 2)))
    (fun h ↦ absurd (e.injective h) (by change (0 : Fin 2) ≠ 1; decide)) ((inseparable_indiscrete _ _).map e.continuous)
    not_countable

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- The connected Babel cube is not extremally disconnected: the pseudocircle is a factor. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  refine not_extremallyDisconnected_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ fun h ↦ ?_
  exact not_extremallyDisconnected_pseudocircle
    (extremallyDisconnected_of_isOpenMap e.symm.continuous e.symm.isOpenMap e.symm.surjective)

/-- The connected Babel cube is not semiregular: the pseudocircle is a factor. -/
theorem not_semiregularSpace : ¬SemiregularSpace ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  exact not_semiregularSpace_pi_of_homeomorph (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ e

theorem not_countable : ¬Countable ConnectedBabelCube := fun h ↦ by
  have := Cardinal.mk_le_aleph0_iff.2 h
  rw [mk_eq_continuum] at this
  exact absurd this (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The connected Babel cube has no countable dispersion set: a factor is the indiscrete
two-point space. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Indiscrete 1)
  exact not_hasCountableDispersionSet_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩
    (a := e (show Indiscrete 1 from (0 : Fin 2))) (b := e (show Indiscrete 1 from (1 : Fin 2)))
    (fun h ↦ absurd (e.injective h) (by change (0 : Fin 2) ≠ 1; decide)) ((inseparable_indiscrete _ _).map e.continuous)
    not_countable

end ConnectedBabelCube

end TopologyByExample
