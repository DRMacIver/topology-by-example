/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CpBase
import TopologyByExample.OpenProblems.Resolved.CpUpper
import Mathlib.Topology.UniformSpace.CompactConvergence
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Tactic

/-!
# The projective class of iterated function spaces

Each application of the functor `C_p` raises the projective class by one. If `K` is a locally
compact separable completely metrizable space then the iterated function space `C_{p,n}(K)` is a
continuous image of a `Σ¹_n` set for `n ≥ 1`. If `Y` is an infinite Tychonoff space with a countable
network then `C_{p,n+1}(Y)` is not a continuous image of a `Σ¹_n` set.

It follows that the spaces `C_{p,2007}([0, 1])` and `C_{p,2009}([0, 1])` are not homeomorphic, and
that a Tychonoff space `Y` is finite whenever `C_{p,3}(Y)` is homeomorphic to `C_{p,3}(X)` for a
finite space `X`. These are Problems 4.9.5 and 4.2.11 in V. V. Tkachuk, *A C_p-Theory Problem Book.
Topological and Function Spaces*, Springer, 2011.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpProjectiveClass

/-- Homeomorphic spaces have homeomorphic function spaces. -/
private theorem cp_homeo {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    Nonempty (CpSpace X ≃ₜ CpSpace Y) :=
  ⟨{ toFun := fun f ↦ ⟨f.val ∘ e.symm, f.property.comp e.symm.continuous⟩
     invFun := fun f ↦ ⟨f.val ∘ e, f.property.comp e.continuous⟩
     left_inv := fun f ↦ Subtype.ext (funext fun x ↦ congrArg f.val (e.symm_apply_apply x))
     right_inv := fun f ↦ Subtype.ext (funext fun x ↦ congrArg f.val (e.apply_symm_apply x))
     continuous_toFun := (continuous_pi fun _ ↦ continuous_cp_eval _).subtype_mk _
     continuous_invFun := (continuous_pi fun _ ↦ continuous_cp_eval _).subtype_mk _ }⟩

private theorem rep_cp_zero (K : Type) [TopologicalSpace K] [LocallyCompactSpace K]
    [SecondCountableTopology K] : Rep 0 (CpSpace K) := by
  have : SeparableSpace C(K, ℝ) := SecondCountableTopology.to_separableSpace
  exact (Rep.of_polish (E := C(K, ℝ))).map (f := fun f ↦ ⟨f, f.continuous⟩)
    ((continuous_pi fun x ↦ ContinuousEvalConst.continuous_eval_const x).subtype_mk _)
    fun f ↦ ⟨⟨f.val, f.property⟩, rfl⟩

/-- The iterated function spaces of locally compact Polish spaces are continuous images of sets of
the corresponding projective classes. -/
private theorem img_iterate {F : ℕ → Type} [∀ n, TopologicalSpace (F n)]
    (hF : ∀ n, Nonempty (F (n + 1) ≃ₜ CpSpace (F n))) [Nonempty (F 0)]
    [LocallyCompactSpace (F 0)] [PolishSpace (F 0)] (n : ℕ) : Img (n + 1) (F (n + 1)) := by
  have key : ∀ n, Nonempty (F n) ∧ Rep n (F n) ∧ Rep n (F (n + 1)) := fun n ↦ by
    induction n with
    | zero =>
      obtain ⟨e⟩ := hF 0
      exact ⟨inferInstance, .of_polish, (rep_cp_zero (F 0)).map e.symm.continuous e.symm.surjective⟩
    | succ n ih =>
      obtain ⟨_, h1, h2⟩ := ih
      obtain ⟨e⟩ := hF n
      obtain ⟨e'⟩ := hF (n + 1)
      obtain ⟨k⟩ := cp_homeo e
      refine ⟨⟨e.symm ⟨0, continuous_zero⟩⟩, h2.succ, ?_⟩
      exact (h1.cp (h2.map e.continuous e.surjective)).map (e'.symm.continuous.comp
        k.symm.continuous) (e'.symm.surjective.comp k.symm.surjective)
  exact (key n).2.2.img

private theorem Img.succ {E : Type} [TopologicalSpace E] {n : ℕ} (h : Img n E) : Img (n + 1) E := by
  obtain ⟨P, _, S, f, hP, hS, hf, hfs⟩ := h
  borelize P
  exact ⟨P, _, S, f, hP, hS.succ, hf, hfs⟩

private theorem Img.map {E F : Type} [TopologicalSpace E] [TopologicalSpace F] {n : ℕ}
    (h : Img n E) (e : E ≃ₜ F) : Img n F := by
  obtain ⟨P, _, S, f, hP, hS, hf, hfs⟩ := h
  exact ⟨P, _, S, e ∘ f, hP, hS, e.continuous.comp hf, e.surjective.comp hfs⟩

/-- A completely regular space is cosmic if its second iterated function space is. -/
private theorem Cosmic.of_cp_cp {Y : Type} [TopologicalSpace Y] [CompletelyRegularSpace Y]
    (h : Cosmic (CpSpace (CpSpace Y))) : Cosmic Y := by
  let e : Y → CpSpace (CpSpace Y) := fun y ↦ ⟨fun f ↦ f.val y, continuous_cp_eval y⟩
  have he : Continuous e := (continuous_pi fun f ↦ f.property).subtype_mk _
  refine h.of_isInducing (f := e) (isInducing_iff_nhds.2 fun y ↦ le_antisymm
    (he.tendsto y).le_comap fun U hU ↦ ?_)
  obtain ⟨O, hOU, hO, hy⟩ := mem_nhds_iff.1 hU
  obtain ⟨f, hf, hf0, hf1⟩ := CompletelyRegularSpace.completely_regular y Oᶜ hO.isClosed_compl
    fun h ↦ h hy
  let g : CpSpace Y := ⟨fun z ↦ (f z : ℝ), continuous_subtypeVal.comp hf⟩
  refine ⟨{φ | φ.val g < 1}, ?_, fun z hz ↦ hOU (by_contra fun hzO ↦ ?_)⟩
  · refine (isOpen_lt (continuous_cp_eval g) continuous_const).mem_nhds ?_
    change (f y : ℝ) < 1
    rw [hf0]
    exact zero_lt_one
  · have h1 : (f z : ℝ) < 1 := hz
    rw [hf1 hzO] at h1
    exact lt_irrefl _ h1

private theorem exists_chain (X : Type) [TopologicalSpace X] :
    ∃ (F : ℕ → Type) (_ : ∀ n, TopologicalSpace (F n)),
      TkachukCpOpenProblems.IsCpIterChain X F := by
  let G : ℕ → (T : Type) × TopologicalSpace T := fun n ↦ Nat.rec ⟨X, inferInstance⟩
    (fun _ T ↦ ⟨@CpSpace T.1 T.2, @instTopologicalSpaceCpSpace T.1 T.2⟩) n
  exact ⟨fun n ↦ (G n).1, fun n ↦ (G n).2, ⟨@Homeomorph.refl _ (G 0).2⟩,
    fun n ↦ ⟨@Homeomorph.refl _ (G (n + 1)).2⟩⟩

/-- TBE-OP-4809. The iterated function spaces of the unit interval with the indices 2007 and 2009
are not homeomorphic. -/
theorem op4809 : ¬ TkachukCpOpenProblems.IteratedCp2007IntervalHomeoCp2009Interval := by
  intro h
  obtain ⟨F, _, ⟨e₀⟩, hF⟩ := exists_chain (Icc (0 : ℝ) 1)
  obtain ⟨e⟩ := h F ⟨⟨e₀⟩, hF⟩
  have : Infinite (Icc (0 : ℝ) 1) := (Icc_infinite (zero_lt_one' ℝ)).to_subtype
  have : Infinite (F 0) := e₀.toEquiv.infinite_iff.2 this
  have : LocallyCompactSpace (F 0) := e₀.isClosedEmbedding.locallyCompactSpace
  have : PolishSpace (F 0) := e₀.isClosedEmbedding.polishSpace
  have : T35Space (F 0) := e₀.isEmbedding.t35Space
  exact not_img_iterate hF .of_secondCountable 2007 ((img_iterate hF 2006).succ.map e)

/-- A Tychonoff space is finite if its third iterated function space is homeomorphic to that of a
finite space. -/
private theorem finite_of_homeo {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T35Space X] [T35Space Y] [Finite X]
    (e : CpSpace (CpSpace (CpSpace X)) ≃ₜ CpSpace (CpSpace (CpSpace Y))) : Finite Y := by
  by_contra hY
  have : Infinite Y := not_finite_iff_infinite.1 hY
  have hX : DiscreteTopology X := inferInstance
  have hc : Cosmic Y := by
    have := t35Space_cp Y
    have h : Cosmic X := .of_secondCountable
    exact ((h.cp.cp.cp.of_isInducing e.symm.isInducing).of_cp_cp).cp.of_cp_cp
  -- The function space of `X` is a finite power of the line.
  have hK : IsClosedEmbedding (Subtype.val : CpSpace X → X → ℝ) :=
    ⟨IsEmbedding.subtypeVal, by
      convert isClosed_univ
      exact eq_univ_of_forall fun f ↦ ⟨⟨f, continuous_of_discreteTopology⟩, rfl⟩⟩
  obtain ⟨F, _, ⟨a₀⟩, hF⟩ := exists_chain (CpSpace X)
  obtain ⟨G, _, ⟨b₀⟩, hG⟩ := exists_chain Y
  have : LocallyCompactSpace (F 0) := (hK.comp a₀.isClosedEmbedding).locallyCompactSpace
  have : SeparableSpace (X → ℝ) := SecondCountableTopology.to_separableSpace
  have : PolishSpace (F 0) := (hK.comp a₀.isClosedEmbedding).polishSpace
  have : Nonempty (F 0) := ⟨a₀.symm ⟨0, continuous_zero⟩⟩
  have : Infinite (G 0) := b₀.toEquiv.infinite_iff.2 inferInstance
  have : T35Space (G 0) := b₀.isEmbedding.t35Space
  obtain ⟨a₁⟩ := hF 0
  obtain ⟨a₂⟩ := hF 1
  obtain ⟨b₁⟩ := hG 0
  obtain ⟨b₂⟩ := hG 1
  obtain ⟨b₃⟩ := hG 2
  obtain ⟨c₀⟩ := cp_homeo a₀
  obtain ⟨c₁⟩ := cp_homeo (a₁.trans c₀)
  obtain ⟨d₀⟩ := cp_homeo b₀
  obtain ⟨d₁⟩ := cp_homeo (b₁.trans d₀)
  obtain ⟨d₂⟩ := cp_homeo (b₂.trans d₁)
  exact not_img_iterate hG (hc.of_isInducing b₀.isInducing) 1 ((img_iterate hF 1).map
    ((a₂.trans c₁).trans (e.trans (b₃.trans d₂).symm)))

/-- TBE-OP-2319. A Tychonoff space is finite if its third iterated function space is homeomorphic to
the third iterated function space of a finite space. -/
theorem op2319 : TkachukCpOpenProblems.TripleCpHomeoFiniteImpliesFinite := by
  intro X Y _ _ _ _ _ ⟨e⟩
  exact finite_of_homeo e

/-- TBE-OP-3213. A Tychonoff space is finite if its third iterated function space is linearly
homeomorphic to the third iterated function space of a finite space. -/
theorem op3213 : TkachukCpOpenProblems.TripleCpLinearHomeoFiniteImpliesFinite := by
  intro X Y _ _ _ _ _ ⟨e, _⟩
  exact finite_of_homeo e

end TopologyByExample.OpenProblems.Resolved.CpProjectiveClass
