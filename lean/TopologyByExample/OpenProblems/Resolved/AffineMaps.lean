/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CantorMatching
import TopologyByExample.Theorems.ForcingBaseTwin092
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Instances.NNReal.Lemmas
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Algebra.ConstMulAction

/-!
# Continuous maps that are affine in every visible coordinate

Let `X` be a subset of a space `E` with countably many continuous coordinates taking values in
completely metrizable vector spaces over a countable field. Suppose that `X` meets every Cantor
set on which all the coordinates are injective, and that `X` escapes every continuous prescription
which is not a scalar multiple of a coordinate up to translation. If any three points of `E` are
the ends of a continuous family of tripods, then every continuous map from `X` to itself is affine
in each coordinate.

The argument follows the pattern of J. van Mill, *A topological group having no homeomorphisms
other than translations*, Trans. Amer. Math. Soc. 280 (1983), 491–498.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval NNReal

namespace TopologyByExample.SharpGraphs

variable {F K E : Type} [Field F] {V : K → Type}
  [∀ k, AddCommGroup (V k)] [∀ k, Module F (V k)] [∀ k, TopologicalSpace (V k)]
  [TopologicalSpace E]

/-- The set meets every Cantor set on which all the coordinates are injective. -/
def MeetsCantor (vis : ∀ k, E → V k) (X : Set E) : Prop :=
  ∀ φ : (ℕ → Bool) → E, Continuous φ → (∀ k, Injective (vis k ∘ φ)) → ∃ z, φ z ∈ X

/-- A continuous prescription on a Cantor set, whose difference from each scalar multiple of the
coordinate is injective, is violated at some point of the set. -/
def Escapes (F : Type) [Field F] [∀ k, Module F (V k)] (vis : ∀ k, E → V k) (X : Set E) : Prop :=
  ∀ (k : K) (φ : (ℕ → Bool) → E) (y : (ℕ → Bool) → V k), Continuous φ → Continuous y →
    (∀ j, Injective (vis j ∘ φ)) → (∀ t : F, Injective fun z ↦ y z - t • vis k (φ z)) →
    ∃ z, φ z ∈ X ∧ ∀ x ∈ X, y z ≠ vis k x

/-- A continuous family of tripods with prescribed ends, on which each coordinate has countable
fibres. The ends are approached at infinity and the three legs meet at zero. -/
structure Tripod (vis : ∀ k, E → V k) (x : Fin 3 → E) where
  /-- The legs of the tripods. -/
  leg : Fin 3 × I × ℝ≥0 → E
  /-- The family is continuous. -/
  continuous_leg : Continuous leg
  /-- Each leg tends to its end. -/
  tendsto_leg : ∀ i s, Tendsto (fun τ ↦ leg (i, s, τ)) atTop (𝓝 (x i))
  /-- The legs of a tripod have a common starting point. -/
  meet : ∀ i j s, leg (i, s, 0) = leg (j, s, 0)
  /-- The coordinates have countable fibres. -/
  countable_fibre : ∀ k y, {π | vis k (leg π) = y}.Countable

section

variable [Countable F] [Countable K] [∀ k, IsTopologicalAddGroup (V k)]
  [∀ k, ContinuousConstSMul F (V k)] [∀ k, IsCompletelyMetrizableSpace (V k)]
  {vis : ∀ k, E → V k} {X : Set E}

omit [Countable F] [Countable K] in
/-- An equation between continuous maps on `X` persists at the points of `X` in the closure. -/
private theorem eq_of_mem_closure (hvis : ∀ k, Continuous (vis k)) {k : K} {f : X → X}
    (hf : Continuous f) {t : F} {c : V k} {x : X}
    (hx : x.val ∈ closure (Subtype.val '' {x : X | vis k (f x) = t • vis k x + c})) :
    vis k (f x) = t • vis k x + c := by
  have hA : IsClosed {x : X | vis k (f x) = t • vis k x + c} := by
    have : T2Space (V k) := inferInstance
    exact isClosed_eq ((hvis k).comp (continuous_subtypeVal.comp hf))
      ((((hvis k).comp continuous_subtypeVal).const_smul t).add continuous_const)
  have := closure_subtype.mpr hx
  rwa [hA.closure_eq] at this

/-- On three given points a continuous self-map of `X` agrees with one affine map in each
coordinate. -/
theorem exists_affine_three (hvis : ∀ k, Continuous (vis k)) (hm : MeetsCantor vis X)
    (he : Escapes F vis X) (f : X → X) (hf : Continuous f) (k : K) (x : Fin 3 → X)
    (T : Tripod vis fun i ↦ (x i).val) :
    ∃ (t : F) (c : V k), ∀ i, vis k (f (x i)) = t • vis k (x i) + c := by
  classical
  have : Nonempty K := ⟨k⟩
  obtain ⟨P, hP, hlim, hmeet, hfib⟩ := T
  let g : P ⁻¹' X → (Fin 3 × I × ℝ≥0) × V k := fun π ↦ (π.val, vis k (f ⟨P π.val, π.property⟩))
  have hg : Continuous g := continuous_subtypeVal.prodMk
    ((hvis k).comp (continuous_subtypeVal.comp (hf.comp
      ((hP.comp continuous_subtypeVal).subtype_mk _))))
  let G := closure (range g)
  let := upgradeIsCompletelyMetrizable (V k)
  have hsep : IsSeparable G := (isSeparable_range hg).closure
  have : SeparableSpace G := hsep.separableSpace
  have : IsCompletelyMetrizableSpace G := isClosed_closure.isCompletelyMetrizableSpace
  have : PolishSpace G := by
    let := upgradeIsCompletelyMetrizable G
    have : SecondCountableTopology G := UniformSpace.secondCountable_of_separable G
    exact { }
  have hgraph (π) (y : V k) (hy : (π, y) ∈ G) (hπ : P π ∈ X) : y = vis k (f ⟨P π, hπ⟩) := by
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
    choose v hv using hu
    obtain rfl : g ∘ v = u := funext hv
    have h1 : Tendsto (fun n ↦ (v n).val) atTop (𝓝 π) := (continuous_fst.tendsto _).comp ht
    have h2 : Tendsto v atTop (𝓝 (⟨π, hπ⟩ : P ⁻¹' X)) := tendsto_subtype_rng.mpr h1
    have h3 := tendsto_nhds_unique ht ((hg.tendsto _).comp h2)
    exact congrArg Prod.snd h3
  let Y : K ⊕ F → Type := fun i ↦ V (i.elim id fun _ ↦ k)
  let p : ∀ i, G → Y i := fun i ↦ match i with
    | .inl j => fun w ↦ vis j (P w.val.1)
    | .inr t => fun w ↦ w.val.2 - t • vis k (P w.val.1)
  have hp : ∀ i, Continuous (p i) := fun i ↦ match i with
    | .inl j => (hvis j).comp (hP.comp (continuous_fst.comp continuous_subtypeVal))
    | .inr t => by
      change Continuous fun w : G ↦ w.val.2 - t • vis k (P w.val.1)
      exact (continuous_snd.comp continuous_subtypeVal).sub
        (((hvis k).comp (hP.comp (continuous_fst.comp continuous_subtypeVal))).const_smul t)
  rcases fibres_or_cantor p hp with ⟨S, hS, hcov⟩ | ⟨Φ, hΦ, hinj⟩
  swap
  · obtain ⟨z, hz, hn⟩ := he k (fun z ↦ P (Φ z).val.1) (fun z ↦ (Φ z).val.2)
      (hP.comp (continuous_fst.comp (continuous_subtypeVal.comp hΦ)))
      (continuous_snd.comp (continuous_subtypeVal.comp hΦ))
      (fun j ↦ hinj (.inl j)) (fun t ↦ hinj (.inr t))
    exact (hn _ (f ⟨_, hz⟩).property (hgraph _ _ (Φ z).property hz)).elim
  -- A `G_δ` subset of the parameter space with countable trace is countable.
  have small {W : Set (Fin 3 × I × ℝ≥0)} (hW : IsGδ W) (h : (W ∩ P ⁻¹' X).Countable) :
      W.Countable := by
    have h1 : IsGδ (W \ (W ∩ P ⁻¹' X)) := by
      rw [sdiff_eq]
      exact hW.inter h.isGδ_compl
    have h2 : (W \ (W ∩ P ⁻¹' X)).Countable := by
      refine countable_of_no_cantor (fun j ↦ vis j ∘ P) (fun j ↦ (hvis j).comp hP) hfib h1 ?_
      intro φ hφ hi hr
      obtain ⟨z, hz⟩ := hm (P ∘ φ) (hP.comp hφ) hi
      have := hr (mem_range_self z)
      exact this.2 ⟨this.1, hz⟩
    exact (h2.union h).mono fun x hx ↦ by
      by_cases hh : x ∈ W ∩ P ⁻¹' X
      · exact .inr hh
      · exact .inl ⟨hx, hh⟩
  let S' (t : F) : Set (V k) := S (.inr t)
  let J := Σ t : F, S' t
  have : ∀ t, Countable (S' t) := fun t ↦ (hS (.inr t)).to_subtype
  have : Countable J := inferInstance
  let A (j : J) : Set X := {x : X | vis k (f x) = j.1 • vis k x + j.2.val}
  let C (j : J) : Set E := closure (Subtype.val '' A j)
  have hCP (j : J) : IsClosed (P ⁻¹' C j) := isClosed_closure.preimage hP
  let Z₁ := (⋃ j, P ⁻¹' C j)ᶜ
  have hZ₁ : Z₁.Countable := by
    refine small ?_ ?_
    · rw [show Z₁ = ⋂ j, (P ⁻¹' C j)ᶜ from compl_iUnion _]
      exact IsGδ.iInter fun j ↦ (hCP j).isOpen_compl.isGδ
    · refine (countable_iUnion fun j : K ↦ (hS (.inl j)).biUnion fun y _ ↦
        hfib j y).mono fun π hπ ↦ ?_
      obtain ⟨i, hi⟩ := hcov ⟨g ⟨π, hπ.2⟩, subset_closure (mem_range_self _)⟩
      match i, hi with
      | .inl j, hi => exact mem_iUnion.mpr ⟨j, mem_iUnion₂.mpr ⟨_, hi, rfl⟩⟩
      | .inr t, hi =>
        refine (hπ.1 (mem_iUnion.mpr ⟨⟨t, ⟨_, hi⟩⟩, subset_closure
          ⟨⟨P π, hπ.2⟩, ?_, rfl⟩⟩)).elim
        change vis k (f ⟨P π, hπ.2⟩) = t • vis k (P π) +
          (vis k (f ⟨P π, hπ.2⟩) - t • vis k (P π))
        abel
  have hZ₂ (i j : J) (hij : i ≠ j) : (P ⁻¹' C i ∩ P ⁻¹' C j).Countable := by
    refine small ((hCP i).inter (hCP j)).isGδ ?_
    have key (e : X) (h1 : e.val ∈ C i) (h2 : e.val ∈ C j) :
        i.1 • vis k e.val + i.2.val = j.1 • vis k e.val + j.2.val :=
      (eq_of_mem_closure hvis hf h1).symm.trans (eq_of_mem_closure hvis hf h2)
    by_cases ht : i.1 = j.1
    · refine Set.Countable.mono (s₂ := ∅) ?_ countable_empty
      rintro π ⟨⟨h1, h2⟩, h3⟩
      have := key ⟨P π, h3⟩ h1 h2
      obtain ⟨t, c⟩ := i
      obtain ⟨t', c'⟩ := j
      obtain rfl : t = t' := ht
      exact hij (congrArg _ (Subtype.ext (add_left_cancel this)))
    · refine (hfib k ((i.1 - j.1)⁻¹ • (j.2.val - i.2.val))).mono ?_
      rintro π ⟨⟨h1, h2⟩, h3⟩
      have := key ⟨P π, h3⟩ h1 h2
      change vis k (P π) = _
      rw [eq_inv_smul_iff₀ (sub_ne_zero.mpr ht), sub_smul, sub_eq_sub_iff_add_eq_add, this,
        add_comm]
  let Z := Z₁ ∪ ⋃ q : {q : J × J // q.1 ≠ q.2}, P ⁻¹' C q.val.1 ∩ P ⁻¹' C q.val.2
  have hZ : Z.Countable := hZ₁.union (countable_iUnion fun q ↦ hZ₂ _ _ q.property)
  obtain ⟨s, hs⟩ : ∃ s : I, s ∉ (fun π : Fin 3 × I × ℝ≥0 ↦ π.2.1) '' Z := by
    by_contra! h
    have hu : (univ : Set I).Countable := (hZ.image _).mono fun s _ ↦ h s
    have : (Icc (0 : ℝ) 1).Countable := countable_coe_iff.mp (countable_univ_iff.mp hu)
    have h0 := Cardinal.le_aleph0_iff_set_countable.mpr this
    rw [Cardinal.mk_Icc_real zero_lt_one] at h0
    exact Cardinal.aleph0_lt_continuum.not_ge h0
  have hsZ (i τ) : (i, s, τ) ∉ Z := fun h ↦ hs ⟨_, h, rfl⟩
  have hcovs (i τ) : ∃ j, P (i, s, τ) ∈ C j := by
    by_contra! h
    exact hsZ i τ (.inl fun h' ↦ by obtain ⟨j, hj⟩ := mem_iUnion.mp h'; exact h j hj)
  have hdis (i : Fin 3) : Pairwise (Disjoint on fun j ↦ {τ : ℝ≥0 | P (i, s, τ) ∈ C j}) := by
    intro a b hab
    refine disjoint_left.mpr fun τ h1 h2 ↦ hsZ i τ (.inr ?_)
    exact mem_iUnion.mpr ⟨⟨(a, b), hab⟩, h1, h2⟩
  obtain ⟨j₀, hj₀⟩ := hcovs 0 0
  have hall (i τ) : P (i, s, τ) ∈ C j₀ := by
    obtain ⟨j, hj⟩ := hcovs i τ
    have hc : Continuous fun τ ↦ P (i, s, τ) := by fun_prop
    have := IsPreconnected.subsingleton_setOf_inter_nonempty
      (F := fun j ↦ {τ : ℝ≥0 | P (i, s, τ) ∈ C j}) (C := Icc 0 τ)
      (fun j ↦ isClosed_closure.preimage hc) (hdis i) isPreconnected_Icc isCompact_Icc
      (fun ρ _ ↦ mem_iUnion.mpr (hcovs i ρ))
    have e : j₀ = j := this ⟨0, ⟨le_rfl, zero_le⟩, by
      simpa only [mem_ofPred_eq, hmeet i 0 s] using hj₀⟩ ⟨τ, ⟨zero_le, le_rfl⟩, hj⟩
    exact e ▸ hj
  refine ⟨j₀.1, j₀.2.val, fun i ↦ eq_of_mem_closure hvis hf (x := x i) ?_⟩
  exact isClosed_closure.mem_of_tendsto (hlim i s) (Eventually.of_forall fun τ ↦ hall i τ)

/-- Every continuous self-map of `X` is affine in each coordinate. -/
theorem exists_affine (hvis : ∀ k, Continuous (vis k)) (hm : MeetsCantor vis X)
    (he : Escapes F vis X) (hT : ∀ x : Fin 3 → E, Nonempty (Tripod vis x))
    (f : X → X) (hf : Continuous f) (k : K) (hne : ∃ x y : X, vis k x ≠ vis k y) :
    ∃ (t : F) (c : V k), ∀ x : X, vis k (f x) = t • vis k x + c := by
  obtain ⟨a, b, hab⟩ := hne
  obtain ⟨t, c, h⟩ := exists_affine_three hvis hm he f hf k ![a, b, b] (hT _).some
  refine ⟨t, c, fun x ↦ ?_⟩
  obtain ⟨t', c', h'⟩ := exists_affine_three hvis hm he f hf k ![a, b, x] (hT _).some
  have h0 : vis k (f a) = t • vis k a + c := h 0
  have h1 : vis k (f b) = t • vis k b + c := h 1
  have h0' : vis k (f a) = t' • vis k a + c' := h' 0
  have h1' : vis k (f b) = t' • vis k b + c' := h' 1
  have h2' : vis k (f x) = t' • vis k x + c' := h' 2
  have ht : t = t' := by
    by_contra hn
    have e : t • (vis k a.val - vis k b.val) = t' • (vis k a.val - vis k b.val) := by
      rw [smul_sub, smul_sub]
      have e1 := h0.symm.trans h0'
      have e2 := h1.symm.trans h1'
      calc t • vis k a.val - t • vis k b.val
          = (t • vis k a.val + c) - (t • vis k b.val + c) := by abel
        _ = (t' • vis k a.val + c') - (t' • vis k b.val + c') := by rw [e1, e2]
        _ = _ := by abel
    rw [← sub_eq_zero, ← sub_smul, smul_eq_zero] at e
    exact e.elim (fun h ↦ hn (sub_eq_zero.mp h)) (fun h ↦ hab (sub_eq_zero.mp h))
  subst ht
  rw [h2', add_left_cancel (h0.symm.trans h0')]

end

end TopologyByExample.SharpGraphs
