/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Linear
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Instances.Int

/-!
# The free Tychonoff paratopological group

For a topological space `X`, the *free Tychonoff paratopological group* `FPG(X)` is the free
group on `X` with the finest topology among those that

* make multiplication jointly continuous,
* are completely regular (no `T₀` requirement), and
* make the generator map `ι : X → FPG(X)` continuous.

Such topologies are closed under infima in Mathlib's order (where `t₁ ≤ t₂` means that `t₁` is
finer): multiplication stays jointly continuous (`continuousMul_sInf`) and complete regularity is
preserved (`completelyRegularSpace_iInf`). The topology of `FPG(X)` is the infimum of all of them
(`FreeTychParatop.instTopologicalSpace`).

Main results.

* `FreeTychParatop.continuous_lift`: every continuous map from `X` to a completely regular
  paratopological group `H` extends to a continuous homomorphism `FPG(X) → H`, unique by
  `FreeTychParatop.hom_ext`. Indeed the topology induced by the extension belongs to the family.
* `FreeTychParatop.instT0Space`: if `X` is totally separated, `FPG(X)` is `T₀`, hence Tychonoff.
  Two distinct words are separated by a homomorphism to the discrete free group on a finite
  clopen partition of `X` that separates their letters.
* `FreeTychParatop.isEmbedding_ι`: if `X` is zero-dimensional (has a clopen base), `ι` is a
  topological embedding: the indicator of a clopen set, viewed in the discrete group `ℤ`, extends
  continuously to `FPG(X)`.

The analogue of Markov's theorem for arbitrary Tychonoff spaces (that `ι` is an embedding and the
group is Hausdorff) is not formalized here: separation is proved only for totally separated `X`
and the embedding only for zero-dimensional `X`, which suffices for the examples built on this
file. The notion is the free Tychonoff paratopological group of A. V. Arhangel'skii and
M. Tkachenko, *Topological Groups and Related Structures*, §7.4 (Problem 7.4.3); the construction
as an infimum of topologies and the proofs are written for this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v

/-- A free group fixes every word whose letters are fixed by the map of generators. -/
theorem FreeGroup.map_eq_self_of_forall_mem_toWord {X : Type u} [DecidableEq X] (h : X → X)
    (w : FreeGroup X) (hw : ∀ p ∈ w.toWord, h p.1 = p.1) : FreeGroup.map h w = w := by
  conv_lhs => rw [← FreeGroup.mk_toWord (x := w)]
  rw [FreeGroup.map.mk]
  conv_rhs => rw [← FreeGroup.mk_toWord (x := w)]
  congr 1
  conv_rhs => rw [← List.map_id w.toWord]
  exact List.map_congr_left fun p hp => by rw [hw p hp]; rfl

/-- The free group on `X`, to be equipped with the free Tychonoff paratopological topology. -/
def FreeTychParatop (X : Type u) : Type u := FreeGroup X

namespace FreeTychParatop

variable {X : Type u}

instance : Group (FreeTychParatop X) := inferInstanceAs (Group (FreeGroup X))

/-- The identification with the abstract free group. -/
def toFreeGroup : FreeTychParatop X ≃* FreeGroup X := MulEquiv.refl _

/-- The generator map. -/
def ι (x : X) : FreeTychParatop X := toFreeGroup.symm (FreeGroup.of x)

theorem ι_injective : Function.Injective (ι : X → FreeTychParatop X) :=
  FreeGroup.of_injective

/-- The extension of a map to a group. -/
def lift {H : Type v} [Group H] (f : X → H) : FreeTychParatop X →* H :=
  (FreeGroup.lift f).comp toFreeGroup.toMonoidHom

@[simp] theorem lift_ι {H : Type v} [Group H] (f : X → H) (x : X) : lift f (ι x) = f x :=
  FreeGroup.lift_apply_of

theorem lift_comp_ι {H : Type v} [Group H] (f : X → H) : lift f ∘ ι = f :=
  funext (lift_ι f)

theorem hom_ext {M : Type v} [Monoid M] {φ ψ : FreeTychParatop X →* M}
    (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ :=
  FreeGroup.ext_hom φ ψ h

variable [TopologicalSpace X]

/-- The topologies on the free group making multiplication jointly continuous, completely
regular, and making the generator map continuous. -/
def admissible (X : Type u) [TopologicalSpace X] : Set (TopologicalSpace (FreeTychParatop X)) :=
  {t | @ContinuousMul _ t _ ∧ @CompletelyRegularSpace _ t ∧ Continuous[_, t] (ι : X → _)}

/-- The free Tychonoff paratopological topology: the infimum (finest) of the admissible
topologies. -/
instance instTopologicalSpace : TopologicalSpace (FreeTychParatop X) := sInf (admissible X)

instance instContinuousMul : ContinuousMul (FreeTychParatop X) :=
  continuousMul_sInf fun _ ht => ht.1

instance instCompletelyRegularSpace : CompletelyRegularSpace (FreeTychParatop X) := by
  change @CompletelyRegularSpace _ (sInf (admissible X))
  rw [sInf_eq_iInf']
  exact completelyRegularSpace_iInf fun t => t.property.2.1

@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeTychParatop X) :=
  continuous_sInf_rng.2 fun _ ht => ht.2.2

/-- The free topology is finer than every admissible topology. -/
theorem le_of_mem_admissible {t : TopologicalSpace (FreeTychParatop X)} (ht : t ∈ admissible X) :
    instTopologicalSpace ≤ t :=
  sInf_le ht

/-- The universal property: a continuous map from `X` to a completely regular paratopological
group extends to a continuous homomorphism. -/
theorem continuous_lift {H : Type v} [Group H] [TopologicalSpace H] [ContinuousMul H]
    [CompletelyRegularSpace H] {f : X → H} (hf : Continuous f) : Continuous (lift f) := by
  refine continuous_iff_le_induced.2 (le_of_mem_admissible ⟨?_, ?_, ?_⟩)
  · exact continuousMul_induced (lift f)
  · exact completelyRegularSpace_induced inferInstance _
  · exact continuous_induced_rng.2 (by rw [lift_comp_ι]; exact hf)

/-- A homomorphism from `FPG(X)` to a completely regular paratopological group is continuous as
soon as its restriction to `X` is. -/
theorem continuous_of_continuous_comp_ι {H : Type v} [Group H] [TopologicalSpace H]
    [ContinuousMul H] [CompletelyRegularSpace H] (φ : FreeTychParatop X →* H)
    (hφ : Continuous (φ ∘ ι)) : Continuous φ := by
  have : φ = lift (φ ∘ ι) := hom_ext fun x => by simp
  rw [this]
  exact continuous_lift hφ

/-! ### Separation for totally separated `X` -/

/-- The quotient map onto the classes of a setoid with open classes is continuous for the
discrete topology on the quotient. -/
theorem continuous_quotientMk_bot {s : Setoid X} (hs : FreeBoolean.IsOpenSetoid s) :
    Continuous[_, ⊥] (Quotient.mk s) := by
  refine @continuous_def _ _ _ ⊥ _ |>.2 fun U _ => ?_
  have : Quotient.mk s ⁻¹' U = ⋃ x ∈ Quotient.mk s ⁻¹' U, {y | s y x} := by
    ext y
    simp only [mem_preimage, mem_iUnion, exists_prop]
    exact ⟨fun hy => ⟨y, hy, Setoid.refl y⟩, fun ⟨x, hx, hyx⟩ => (Quotient.sound hyx) ▸ hx⟩
  rw [this]
  exact isOpen_biUnion fun x _ => hs x

/-- Distinct words are separated by a continuous homomorphism to a discrete group. -/
theorem exists_continuous_hom_ne [TotallySeparatedSpace X] {w v : FreeTychParatop X}
    (hwv : w ≠ v) : ∃ (Q : Type u) (φ : FreeTychParatop X →* FreeGroup Q),
      Continuous[_, ⊥] φ ∧ φ w ≠ φ v := by
  classical
  let L : Finset X := ((toFreeGroup w).toWord ++ (toFreeGroup v).toWord).toFinset.image Prod.fst
  obtain ⟨s, hs, hinj⟩ := FreeBoolean.exists_isOpenSetoid_injOn L
  let _ : TopologicalSpace (Quotient s) := ⊥
  have : DiscreteTopology (Quotient s) := ⟨rfl⟩
  let φ : FreeTychParatop X →* FreeGroup (Quotient s) :=
    lift (fun x => FreeGroup.of (Quotient.mk s x))
  refine ⟨Quotient s, φ, ?_, ?_⟩
  · let _ : TopologicalSpace (FreeGroup (Quotient s)) := ⊥
    have : DiscreteTopology (FreeGroup (Quotient s)) := ⟨rfl⟩
    exact continuous_lift ((continuous_of_discreteTopology :
      Continuous (FreeGroup.of : Quotient s → FreeGroup (Quotient s))).comp
        (continuous_quotientMk_bot hs))
  · -- a left inverse of the quotient map on the letters
    rcases isEmpty_or_nonempty X with hX | hX
    · exact absurd (Subsingleton.elim (α := FreeGroup X) _ _) hwv
    let g : Quotient s → X := Function.invFunOn (Quotient.mk s) (L : Set X)
    have hφ (u : FreeTychParatop X) : φ u = FreeGroup.map (Quotient.mk s) (toFreeGroup u) := by
      revert u
      refine DFunLike.congr_fun (hom_ext (ψ := (FreeGroup.map (Quotient.mk s)).comp
        toFreeGroup.toMonoidHom) fun x => ?_)
      change FreeGroup.lift _ (FreeGroup.of x) = FreeGroup.map _ (FreeGroup.of x)
      rw [FreeGroup.lift_apply_of, FreeGroup.map.of]
    have hback (u : FreeTychParatop X) (hu : ∀ p ∈ (toFreeGroup u).toWord, p.1 ∈ L) :
        FreeGroup.map g (φ u) = toFreeGroup u := by
      rw [hφ, FreeGroup.map.comp]
      exact FreeGroup.map_eq_self_of_forall_mem_toWord _ _ fun p hp =>
        Function.invFunOn_eq (f := Quotient.mk s) ⟨p.1, hu p hp, rfl⟩ |> fun h =>
          hinj (Function.invFunOn_mem ⟨p.1, hu p hp, rfl⟩) (hu p hp) h
    intro h
    apply hwv
    have hw := hback w fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_left _ hp), rfl⟩
    have hv := hback v fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_right _ hp), rfl⟩
    rw [h] at hw
    exact toFreeGroup.injective (hw.symm.trans hv)

instance instT0Space [TotallySeparatedSpace X] : T0Space (FreeTychParatop X) := by
  refine t0Space_iff_inseparable _ |>.2 fun w v hwv => ?_
  by_contra hne
  obtain ⟨Q, φ, hφ, hne'⟩ := exists_continuous_hom_ne hne
  let _ : TopologicalSpace (FreeGroup Q) := ⊥
  have : DiscreteTopology (FreeGroup Q) := ⟨rfl⟩
  exact hne' ((hwv.map hφ).eq)

instance instT35Space [TotallySeparatedSpace X] : T35Space (FreeTychParatop X) where

/-! ### The generator map is an embedding for zero-dimensional `X` -/

/-- For a clopen set `C`, the preimage of `C` is the trace on `X` of an open set. -/
theorem isOpen_induced_of_isClopen {C : Set X} (hC : IsClopen C) :
    IsOpen[TopologicalSpace.induced ι instTopologicalSpace] C := by
  classical
  let f : X → Multiplicative ℤ := fun x => if x ∈ C then Multiplicative.ofAdd 1 else 1
  have hf : Continuous f := by
    refine continuous_def.2 fun U _ => ?_
    by_cases h1 : Multiplicative.ofAdd (1 : ℤ) ∈ U <;> by_cases h0 : (1 : Multiplicative ℤ) ∈ U
    · convert isOpen_univ; ext x; by_cases hx : x ∈ C <;> simp [f, hx, h1, h0]
    · convert hC.isOpen; ext x; by_cases hx : x ∈ C <;> simp [f, hx, h1, h0]
    · convert hC.compl.isOpen; ext x; by_cases hx : x ∈ C <;> simp [f, hx, h1, h0]
    · convert isOpen_empty; ext x; by_cases hx : x ∈ C <;> simp [f, hx, h1, h0]
  refine ⟨lift f ⁻¹' {Multiplicative.ofAdd 1}, (isOpen_discrete _).preimage (continuous_lift hf),
    ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [f, hx]
  · simp only [mem_preimage, lift_ι, mem_singleton_iff, f, ite_false, hx, iff_false]
    intro h
    have h' : Multiplicative.toAdd (1 : Multiplicative ℤ) = Multiplicative.toAdd
      (Multiplicative.ofAdd (1 : ℤ)) := by rw [h]
    simp at h'

theorem induced_ι [ZeroDimensionalSpace X] :
    TopologicalSpace.induced (ι : X → FreeTychParatop X) instTopologicalSpace =
      ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι)
  intro U hU
  rw [isTopologicalBasis_isClopen.isOpen_iff] at hU
  have : U = ⋃ C ∈ {C : Set X | IsClopen C ∧ C ⊆ U}, C := by
    ext x
    simp only [mem_iUnion, exists_prop]
    exact ⟨fun hx => by obtain ⟨C, hC, hxC, hCU⟩ := hU x hx; exact ⟨C, ⟨hC, hCU⟩, hxC⟩,
      fun ⟨C, ⟨_, hCU⟩, hxC⟩ => hCU hxC⟩
  rw [this]
  exact @isOpen_biUnion _ _ (TopologicalSpace.induced ι instTopologicalSpace) _ _
    fun C hC => isOpen_induced_of_isClopen hC.1

theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeTychParatop X) :=
  ⟨⟨induced_ι.symm⟩, ι_injective⟩

end FreeTychParatop

end TopologyByExample
