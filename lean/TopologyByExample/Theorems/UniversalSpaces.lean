/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Cardinals.Basic

/-!
# Universal spaces: embeddings into cubes and surjections from standard models

This module formalizes classical universality theorems expressing when an arbitrary topological
space embeds into a standard cube or is a continuous image of a standard universal space:

* **Alexandroff cube** (`exists_isEmbedding_alexandroffCube`): every `T₀` space of weight `≤ #I`
  embeds into `I → Prop` (with the Sierpiński topology on `Prop`).
* **Tychonoff cube** (`exists_isEmbedding_tychonoffCube`) and **Hilbert cube**
  (`exists_isEmbedding_hilbertCube`): every completely regular `T₀` space of weight `≤ #I` embeds
  into `I → unitInterval` (and into `ℕ → unitInterval` when second-countable).
* **Cantor cube** (`exists_isEmbedding_cantorCube_bool`, `exists_isEmbedding_cantorCube`) and
  **Cantor set** (`exists_isEmbedding_cantorSet`): every zero-dimensional `T₀` space of weight
  `≤ #I` embeds into `I → Bool` and `I → WithDiscreteTopology (Fin 2)` (and into `ℕ → Bool` when
  second-countable).
* **Stone–Čech compactifications** (`exists_continuous_surjective_ultrafilter`,
  `exists_continuous_surjective_stoneCechNat`): every nonempty compact Hausdorff space of density
  `≤ #I` is a continuous image of `Ultrafilter I` (and of `Ultrafilter ℕ` when separable).
* **Baire space** (`exists_continuous_surjective_baireSpace`): every nonempty Polish space is a
  continuous image of `ℕ → ℕ`.
* **Discrete spaces** (`exists_continuous_surjective_discrete`): every nonempty space of
  cardinality `≤ #I` is a continuous image of `WithDiscreteTopology I`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal Filter

namespace TopologyByExample.UniversalSpaces

universe u

section EmbeddingHelper

/-- A continuous family of maps `g : I → X → Y` separates points and closed sets if for every
open `W ⊆ X` and `x ∈ W`, there exist `i : I` and an open set `V ⊆ Y` with `g i x ∈ V` and
`g i ⁻¹' V ⊆ W`. For a `T₀` space `X`, the evaluation map `x ↦ (fun i ↦ g i x)` is then an
embedding into `I → Y`. -/
private theorem isEmbedding_eval_of_separates {X Y I : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [T0Space X]
    {g : I → X → Y} (hg : ∀ i, Continuous (g i))
    (hsep : ∀ ⦃W : Set X⦄, IsOpen W → ∀ x ∈ W,
      ∃ i : I, ∃ V : Set Y, IsOpen V ∧ g i x ∈ V ∧ g i ⁻¹' V ⊆ W) :
    IsEmbedding (fun x : X ↦ fun i : I ↦ g i x) := by
  let f : X → (I → Y) := fun x i ↦ g i x
  have hcont : Continuous f := continuous_pi hg
  have hind : IsInducing f := by
    rw [isInducing_iff]
    refine TopologicalSpace.ext_iff.mpr fun W ↦ ?_
    constructor
    · intro hW
      refine ⟨⋃ (p : {p : I × Set Y // IsOpen p.2 ∧ g p.1 ⁻¹' p.2 ⊆ W}),
          (fun q : I → Y ↦ q p.val.1) ⁻¹' p.val.2,
        isOpen_iUnion fun p ↦ p.property.1.preimage (continuous_apply p.val.1), ?_⟩
      ext x
      simp only [mem_preimage, mem_iUnion]
      constructor
      · rintro ⟨⟨⟨i, V⟩, _, hsub⟩, hx⟩
        exact hsub hx
      · intro hx
        obtain ⟨i, V, hV, hgx, hsub⟩ := hsep hW x hx
        exact ⟨⟨⟨i, V⟩, hV, hsub⟩, hgx⟩
    · rintro ⟨U, hU, rfl⟩
      exact hU.preimage hcont
  have hinj : Function.Injective f := by
    intro x y hxy
    apply Inseparable.eq
    rw [inseparable_iff_forall_isOpen]
    intro W hW
    constructor
    · intro hx
      obtain ⟨i, V, _, hgx, hsub⟩ := hsep hW x hx
      have hi : g i x = g i y := congrFun hxy i
      have hgy : g i y ∈ V := hi ▸ hgx
      exact hsub hgy
    · intro hy
      obtain ⟨i, V, _, hgy, hsub⟩ := hsep hW y hy
      have hi : g i x = g i y := congrFun hxy i
      have hgx : g i x ∈ V := hi.symm ▸ hgy
      exact hsub hgx
  exact ⟨hind, hinj⟩

end EmbeddingHelper

/-! ### Alexandroff cube (`I → Prop`) -/

/-- Every `T₀` space of weight at most `#I` embeds into the Alexandroff cube `I → Prop`
(where `Prop` carries the Sierpiński topology). -/
theorem exists_isEmbedding_alexandroffCube {X : Type u} [TopologicalSpace X] [T0Space X]
    {I : Type u} (hI : TopologyByExample.Cardinals.weight X ≤ #I) :
    ∃ f : X → (I → Prop), IsEmbedding f := by
  classical
  obtain ⟨B, hB, hBcard⟩ := TopologyByExample.Cardinals.exists_basis_mk_le_weight X
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hBcard.trans hI)
  let U : I → Set X := fun i ↦
    if h : ∃ b : B, e b = i then (Classical.choose h).val else ∅
  have hU_open : ∀ i, IsOpen (U i) := by
    intro i
    dsimp only [U]
    split_ifs with h
    · exact hB.isOpen (Classical.choose h).property
    · exact isOpen_empty
  have hU_eq : ∀ b : B, U (e b) = b.val := by
    intro b
    have hex : ∃ b' : B, e b' = e b := ⟨b, rfl⟩
    have hch : Classical.choose hex = b := e.injective (Classical.choose_spec hex)
    simp only [U, dite_eq_left_of_eq_true (eq_true hex), hch]
  refine ⟨fun x i ↦ x ∈ U i, isEmbedding_eval_of_separates (g := fun i x ↦ x ∈ U i)
    (fun i ↦ continuous_Prop.mpr (hU_open i)) ?_⟩
  intro W hW x hx
  obtain ⟨b, hbB, hxb, hbW⟩ := hB.isOpen_iff.mp hW x hx
  refine ⟨e ⟨b, hbB⟩, {True}, isOpen_singleton_true, ?_, ?_⟩
  · simp [hU_eq ⟨b, hbB⟩, hxb]
  · intro z hz
    simp only [mem_preimage, mem_singleton_iff, eq_iff_iff, iff_true, hU_eq ⟨b, hbB⟩] at hz
    exact hbW hz

/-- Every second-countable `T₀` space embeds into the countable Alexandroff cube `ℕ → Prop`. -/
theorem exists_isEmbedding_alexandroffCube_nat {X : Type} [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] :
    ∃ f : X → (ℕ → Prop), IsEmbedding f :=
  exists_isEmbedding_alexandroffCube
    ((TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr inferInstance).trans mk_nat.symm).le

/-! ### Tychonoff cube (`I → unitInterval`) and Hilbert cube (`ℕ → unitInterval`) -/

/-- Every completely regular `T₀` space of weight at most `#I` embeds into the Tychonoff cube
`I → unitInterval`. -/
theorem exists_isEmbedding_tychonoffCube {X : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] [T0Space X]
    {I : Type u} (hI : TopologyByExample.Cardinals.weight X ≤ #I) :
    ∃ f : X → (I → unitInterval), IsEmbedding f := by
  classical
  obtain ⟨B, hB, hBcard⟩ := TopologyByExample.Cardinals.exists_basis_mk_le_weight X
  let P : Set (B × B) :=
    {p | ∃ φ : C(X, unitInterval), (∀ x ∈ p.1.val, φ x = 0) ∧ (∀ x ∉ p.2.val, φ x = 1)}
  have hPcard : #P ≤ #I := by
    have h1 : #P ≤ #(B × B) := mk_subtype_le _
    have h2 : #(B × B) = #B * #B := by simp
    have h3 : #B * #B ≤
        TopologyByExample.Cardinals.weight X * TopologyByExample.Cardinals.weight X :=
      mul_le_mul' hBcard hBcard
    have h4 : TopologyByExample.Cardinals.weight X * TopologyByExample.Cardinals.weight X =
        TopologyByExample.Cardinals.weight X :=
      mul_eq_self (TopologyByExample.Cardinals.aleph0_le_weight X)
    exact (h1.trans_eq h2).trans (h3.trans_eq h4) |>.trans hI
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hPcard
  let chooseMap : P → C(X, unitInterval) := fun p ↦ Classical.choose p.property
  let g : I → C(X, unitInterval) := fun i ↦
    if h : ∃ p : P, e p = i then chooseMap (Classical.choose h)
    else ContinuousMap.const X (0 : unitInterval)
  have hg_spec : ∀ p : P,
      (∀ x ∈ p.val.1.val, g (e p) x = 0) ∧ (∀ x ∉ p.val.2.val, g (e p) x = 1) := by
    intro p
    have hex : ∃ p' : P, e p' = e p := ⟨p, rfl⟩
    have hch : Classical.choose hex = p := e.injective (Classical.choose_spec hex)
    have hge : g (e p) = chooseMap p := by
      simp only [g, dite_eq_left_of_eq_true (eq_true hex), hch]
    rw [hge]
    exact Classical.choose_spec p.property
  refine ⟨fun x i ↦ g i x, isEmbedding_eval_of_separates (g := fun i x ↦ g i x)
    (fun i ↦ (g i).continuous) ?_⟩
  intro W hW x hx
  obtain ⟨V, hVB, hxV, hVW⟩ := hB.isOpen_iff.mp hW x hx
  obtain ⟨ψ, hψcont, hψx, hψV⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen x V (hB.isOpen hVB) hxV
  have hhalf_open : IsOpen {z : X | (ψ z : ℝ) < (1 / 2 : ℝ)} :=
    isOpen_lt (continuous_subtypeVal.comp hψcont) continuous_const
  have hx_half : x ∈ {z : X | (ψ z : ℝ) < (1 / 2 : ℝ)} := by
    change (ψ x : ℝ) < 1 / 2
    rw [hψx]
    norm_num
  obtain ⟨U, hUB, hxU, hUhalf⟩ := hB.isOpen_iff.mp hhalf_open x hx_half
  let rescale : unitInterval → unitInterval := fun t ↦
    ⟨max 0 (min 1 (2 * (t : ℝ) - 1)), le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩
  have hrescale_cont : Continuous rescale :=
    Continuous.subtype_mk
      (continuous_const.max
        (continuous_const.min
          ((continuous_const.mul continuous_subtypeVal).sub continuous_const))) _
  let φ : C(X, unitInterval) := ⟨rescale ∘ ψ, hrescale_cont.comp hψcont⟩
  have hPmem : (⟨U, hUB⟩, ⟨V, hVB⟩) ∈ P := by
    refine ⟨φ, ?_, ?_⟩
    · intro z hz
      have hlt : (ψ z : ℝ) < 1 / 2 := hUhalf hz
      apply Subtype.ext
      change max 0 (min 1 (2 * (ψ z : ℝ) - 1)) = 0
      have hle : 2 * (ψ z : ℝ) - 1 ≤ 0 := by linarith
      exact max_eq_left ((min_le_right _ _).trans hle)
    · intro z hz
      have h1 : ψ z = 1 := hψV hz
      apply Subtype.ext
      change max 0 (min 1 (2 * (ψ z : ℝ) - 1)) = 1
      rw [h1]
      norm_num
  let p : P := ⟨(⟨U, hUB⟩, ⟨V, hVB⟩), hPmem⟩
  refine ⟨e p, {t : unitInterval | t ≠ 1}, isOpen_ne, ?_, ?_⟩
  · have h0 : g (e p) x = 0 := (hg_spec p).1 x hxU
    simp [h0]
  · intro z hz
    by_contra hzW
    have hzV : z ∉ V := fun h ↦ hzW (hVW h)
    exact hz ((hg_spec p).2 z hzV)

/-- Every second-countable completely regular `T₀` space embeds into the Hilbert cube
`ℕ → unitInterval`. -/
theorem exists_isEmbedding_hilbertCube {X : Type} [TopologicalSpace X]
    [CompletelyRegularSpace X] [T0Space X] [SecondCountableTopology X] :
    ∃ f : X → (ℕ → unitInterval), IsEmbedding f :=
  exists_isEmbedding_tychonoffCube
    ((TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr inferInstance).trans mk_nat.symm).le

/-! ### Cantor cube (`I → Bool`, `I → WithDiscreteTopology (Fin 2)`) and Cantor set (`ℕ → Bool`) -/

/-- Every zero-dimensional `T₀` space of weight at most `#I` embeds into the Cantor cube
`I → Bool`. -/
theorem exists_isEmbedding_cantorCube_bool {X : Type u} [TopologicalSpace X]
    [ZeroDimensionalSpace X] [T0Space X]
    {I : Type u} (hI : TopologyByExample.Cardinals.weight X ≤ #I) :
    ∃ f : X → (I → Bool), IsEmbedding f := by
  classical
  obtain ⟨B, hB, hBcard⟩ := TopologyByExample.Cardinals.exists_basis_mk_le_weight X
  let P : Set (B × B) := {p | ∃ K : Set X, IsClopen K ∧ p.1.val ⊆ K ∧ K ⊆ p.2.val}
  have hPcard : #P ≤ #I := by
    have h1 : #P ≤ #(B × B) := mk_subtype_le _
    have h2 : #(B × B) = #B * #B := by simp
    have h3 : #B * #B ≤
        TopologyByExample.Cardinals.weight X * TopologyByExample.Cardinals.weight X :=
      mul_le_mul' hBcard hBcard
    have h4 : TopologyByExample.Cardinals.weight X * TopologyByExample.Cardinals.weight X =
        TopologyByExample.Cardinals.weight X :=
      mul_eq_self (TopologyByExample.Cardinals.aleph0_le_weight X)
    exact (h1.trans_eq h2).trans (h3.trans_eq h4) |>.trans hI
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hPcard
  let chooseClopen : P → Set X := fun p ↦ Classical.choose p.property
  let K : I → Set X := fun i ↦
    if h : ∃ p : P, e p = i then chooseClopen (Classical.choose h) else ∅
  have hK_clopen : ∀ i, IsClopen (K i) := by
    intro i
    dsimp only [K]
    split_ifs with h
    · exact (Classical.choose_spec (Classical.choose h).property).1
    · exact isClopen_empty
  have hK_spec : ∀ p : P, p.val.1.val ⊆ K (e p) ∧ K (e p) ⊆ p.val.2.val := by
    intro p
    have hex : ∃ p' : P, e p' = e p := ⟨p, rfl⟩
    have hch : Classical.choose hex = p := e.injective (Classical.choose_spec hex)
    have hKe : K (e p) = chooseClopen p := by
      simp only [K, dite_eq_left_of_eq_true (eq_true hex), hch]
    rw [hKe]
    exact (Classical.choose_spec p.property).2
  let g : I → X → Bool := fun i x ↦ decide (x ∈ K i)
  have hg_cont : ∀ i, Continuous (g i) := by
    intro i
    rw [continuous_discrete_rng]
    intro b
    cases b
    · convert (hK_clopen i).isClosed.isOpen_compl
      ext x
      simp [g]
    · convert (hK_clopen i).isOpen
      ext x
      simp [g]
  refine ⟨fun x i ↦ g i x, isEmbedding_eval_of_separates hg_cont ?_⟩
  intro W hW x hx
  obtain ⟨V, hVB, hxV, hVW⟩ := hB.isOpen_iff.mp hW x hx
  obtain ⟨C, hCclopen, hxC, hCV⟩ := exists_isClopen_mem_of_isOpen (hB.isOpen hVB) hxV
  obtain ⟨U, hUB, hxU, hUC⟩ := hB.isOpen_iff.mp hCclopen.isOpen x hxC
  have hPmem : (⟨U, hUB⟩, ⟨V, hVB⟩) ∈ P := ⟨C, hCclopen, hUC, hCV⟩
  let p : P := ⟨(⟨U, hUB⟩, ⟨V, hVB⟩), hPmem⟩
  refine ⟨e p, {true}, isOpen_discrete _, ?_, ?_⟩
  · simp [g, (hK_spec p).1 hxU]
  · intro z hz
    simp only [mem_preimage, mem_singleton_iff, g, decide_eq_true_eq] at hz
    exact hVW ((hK_spec p).2 hz)

/-- Every zero-dimensional `T₀` space of weight at most `#I` embeds into
`I → WithDiscreteTopology (Fin 2)`. -/
theorem exists_isEmbedding_cantorCube {X : Type} [TopologicalSpace X]
    [ZeroDimensionalSpace X] [T0Space X]
    {I : Type} (hI : TopologyByExample.Cardinals.weight X ≤ #I) :
    ∃ f : X → (I → WithDiscreteTopology (Fin 2)), IsEmbedding f := by
  obtain ⟨f, hf⟩ := exists_isEmbedding_cantorCube_bool hI
  let e2 : Bool ≃ₜ WithDiscreteTopology (Fin 2) :=
    { toEquiv :=
        { toFun := fun b ↦ .toTopology ⊥ (if b then (1 : Fin 2) else (0 : Fin 2))
          invFun := fun d ↦ d.ofTopology = (1 : Fin 2)
          left_inv := fun b ↦ by cases b <;> rfl
          right_inv := fun d ↦ by
            cases d with
            | toTopology v => fin_cases v <;> rfl }
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  let ePi : (I → Bool) ≃ₜ (I → WithDiscreteTopology (Fin 2)) :=
    Homeomorph.piCongrRight fun _ ↦ e2
  exact ⟨ePi ∘ f, ePi.isEmbedding.comp hf⟩

/-- Every second-countable zero-dimensional `T₀` space embeds into the Cantor set `ℕ → Bool`. -/
theorem exists_isEmbedding_cantorSet {X : Type} [TopologicalSpace X]
    [ZeroDimensionalSpace X] [T0Space X] [SecondCountableTopology X] :
    ∃ f : X → (ℕ → Bool), IsEmbedding f :=
  exists_isEmbedding_cantorCube_bool
    ((TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr inferInstance).trans mk_nat.symm).le

/-! ### Universal continuous surjections -/

/-- Every nonempty compact Hausdorff space of density at most `#I` is a continuous image of the
Stone–Čech compactification `Ultrafilter I`. -/
theorem exists_continuous_surjective_ultrafilter {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Nonempty X]
    {I : Type u} (hI : TopologyByExample.Cardinals.density X ≤ #I) :
    ∃ f : Ultrafilter I → X, Continuous f ∧ Function.Surjective f := by
  classical
  obtain ⟨D, hD, hDcard⟩ := TopologyByExample.Cardinals.exists_dense_mk_le_density X
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hDcard.trans hI)
  let s : I → X := fun i ↦
    if h : ∃ d : D, e d = i then (Classical.choose h).val else x₀
  have hDsub : D ⊆ range s := by
    intro d hd
    refine ⟨e ⟨d, hd⟩, ?_⟩
    have hex : ∃ d' : D, e d' = e ⟨d, hd⟩ := ⟨⟨d, hd⟩, rfl⟩
    have hch : Classical.choose hex = ⟨d, hd⟩ := e.injective (Classical.choose_spec hex)
    simp only [s, dite_eq_left_of_eq_true (eq_true hex), hch]
  refine ⟨Ultrafilter.extend s, continuous_ultrafilter_extend s, ?_⟩
  have hclosed : IsClosed (range (Ultrafilter.extend s)) :=
    (isCompact_range (continuous_ultrafilter_extend s)).isClosed
  have hsub : D ⊆ range (Ultrafilter.extend s) := by
    intro d hd
    obtain ⟨i, rfl⟩ := hDsub hd
    exact ⟨pure i, ultrafilter_extend_pure s i⟩
  have huniv : Set.univ ⊆ range (Ultrafilter.extend s) := by
    rw [← hD.closure_eq]
    exact closure_minimal hsub hclosed
  intro x
  exact huniv (mem_univ x)

/-- Every nonempty separable compact Hausdorff space is a continuous image of `Ultrafilter ℕ`. -/
theorem exists_continuous_surjective_stoneCechNat {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SeparableSpace X] [Nonempty X] :
    ∃ f : Ultrafilter ℕ → X, Continuous f ∧ Function.Surjective f :=
  exists_continuous_surjective_ultrafilter
    ((TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr inferInstance).trans mk_nat.symm).le

/-- Every nonempty Polish space is a continuous image of Baire space `ℕ → ℕ`. -/
theorem exists_continuous_surjective_baireSpace {X : Type} [TopologicalSpace X]
    [SeparableSpace X] [IsCompletelyMetrizableSpace X] [Nonempty X] :
    ∃ f : (ℕ → ℕ) → X, Continuous f ∧ Function.Surjective f :=
  PolishSpace.exists_nat_nat_continuous_surjective X

/-- Every nonempty space of cardinality at most `#I` is a continuous image of
`WithDiscreteTopology I`. -/
theorem exists_continuous_surjective_discrete {X : Type u} [TopologicalSpace X] [Nonempty X]
    {I : Type u} (hI : #X ≤ #I) :
    ∃ f : WithDiscreteTopology I → X, Continuous f ∧ Function.Surjective f := by
  classical
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hI
  obtain ⟨g, hg⟩ := e.injective.hasLeftInverse
  refine ⟨fun d ↦ g d.ofTopology, continuous_of_discreteTopology,
    fun x ↦ ⟨.toTopology ⊥ (e x), hg x⟩⟩

end TopologyByExample.UniversalSpaces
