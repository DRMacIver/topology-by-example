/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.OscillatingFanPlacement
public import TopologyByExample.Theorems.SparseTwin053
import Mathlib.Topology.Algebra.Module.Basic

/-!
# A common apex for the surviving copies

Adjoin a vertex to the thinned product by multiplying its second coordinate
by the distance from the dispersion point in the first coordinate. Projection
onto the original space has a continuous section along any intact copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan.Pinch

variable {X W E : Type} [MetricSpace X] [TopologicalSpace W]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {p : X} (j : W → E)
    (S : Set (({p}ᶜ : Set X) × W))

/-- The inclusion of the punctured space in the ambient product. -/
def scale (y : S) : X × E := (y.val.1, dist y.val.1.val p • j y.val.2)

theorem embedding (hj : IsEmbedding j) : IsEmbedding (scale j S) := by
  let B := ({p}ᶜ : Set X)
  let g (y : B × E) : B × E := (y.1, dist y.1.val p • y.2)
  let h (y : B × E) : B × E := (y.1, (dist y.1.val p)⁻¹ • y.2)
  have hd : Continuous (fun y : B × E ↦ dist y.1.val p) :=
    (continuous_subtypeVal.comp continuous_fst).dist continuous_const
  have hn (y : B × E) : dist y.1.val p ≠ 0 := dist_ne_zero.mpr y.1.property
  have hg : Continuous g := continuous_fst.prodMk (hd.smul continuous_snd)
  have hh : Continuous h := continuous_fst.prodMk ((hd.inv₀ hn).smul continuous_snd)
  have hi : LeftInverse h g := fun y ↦ Prod.ext rfl (inv_smul_smul₀ (hn y) y.2)
  exact (IsEmbedding.subtypeVal.prodMap IsEmbedding.id).comp
    ((hi.isEmbedding hh hg).comp ((IsEmbedding.id.prodMap hj).comp IsEmbedding.subtypeVal))

/-- The product with a single new point. -/
def space : Set (X × E) := insert (p, 0) (range (scale j S))

/-- The common vertex. -/
def apex : space j S := ⟨(p, 0), Or.inl rfl⟩

/-- Inclusion of the thinned product. -/
def incl (y : S) : space j S := ⟨scale j S y, Or.inr (mem_range_self y)⟩

theorem embedding_incl (hj : IsEmbedding j) : IsEmbedding (incl j S) :=
  (embedding j S hj).codRestrict _ fun y ↦ (incl j S y).property

omit [TopologicalSpace W] in
theorem range_incl : range (incl j S) = {apex j S}ᶜ := by
  ext y
  constructor
  · rintro ⟨z, rfl⟩ h
    exact z.val.1.property (congrArg (fun w : space j S ↦ w.val.1) h)
  · intro h
    rcases y.property with e | ⟨z, hz⟩
    · exact (h (Subtype.ext e)).elim
    · exact ⟨z, Subtype.ext hz⟩

theorem polish [PolishSpace X] [PolishSpace W] [CompleteSpace E] (hj : IsEmbedding j)
    (hs : IsGδ S) : PolishSpace (space j S) := by
  have : PolishSpace ({p}ᶜ : Set X) := isClosed_singleton.isOpen_compl.isGδ.polishSpace
  have : PolishSpace S := hs.polishSpace
  have hm : IsGδ (space j S) := by
    rw [space, insert_eq]
    exact isClosed_singleton.isGδ.union (isGδ_range_of_isEmbedding (embedding j S hj))
  have hsep : SeparableSpace (space j S) :=
    by
      rw [space, insert_eq]
      exact ((countable_singleton _).isSeparable.union
        (isSeparable_range (embedding j S hj).continuous)).separableSpace
  have := hm.isCompletelyMetrizableSpace
  exact ⟨⟩

variable {P : Set W} (hp : ∀ x, ∀ w ∈ P, (x, w) ∈ S)

include hp in
omit [TopologicalSpace W] in
theorem lift_mem {w : W} (hw : w ∈ P) (x : X) :
    (x, dist x p • j w) ∈ space j S := by
  by_cases he : x = p
  · left
    simp [he]
  · exact Or.inr ⟨⟨(⟨x, he⟩, w), hp _ w hw⟩, rfl⟩

/-- A section along a full copy of the original space. -/
def lift (hp : ∀ x, ∀ w ∈ P, (x, w) ∈ S) {w : W} (hw : w ∈ P) (x : X) : space j S :=
  ⟨(x, dist x p • j w), lift_mem j S hp hw x⟩

include hp in
omit [TopologicalSpace W] in
theorem cont_lift {w : W} (hw : w ∈ P) : Continuous (lift j S hp hw) :=
  (continuous_id.prodMk ((continuous_id.dist continuous_const).smul continuous_const)).subtype_mk _

include hp in
theorem connected [PreconnectedSpace X] (hj : IsEmbedding j) (hd : Dense P) :
    PreconnectedSpace (space j S) := by
  have hfull {U : Set (space j S)} (hu : IsClopen U) (ha : apex j S ∈ U) : U = univ := by
    have hcopy (w : W) (hw : w ∈ P) (x : X) : lift j S hp hw x ∈ U := by
      have he : lift j S hp hw p = apex j S := Subtype.ext (by simp [lift, apex])
      have hu' := (hu.preimage (cont_lift j S hp hw)).eq_univ
        ⟨p, by rw [mem_preimage, he]; exact ha⟩
      exact show x ∈ lift j S hp hw ⁻¹' U by rw [hu']; trivial
    apply eq_univ_of_forall
    intro z
    by_cases h : z = apex j S
    · rwa [h]
    obtain ⟨y, rfl⟩ := show z ∈ range (incl j S) by rw [range_incl]; exact h
    have hc := hu.isClosed.preimage (embedding_incl j S hj).continuous
    apply show y ∈ (incl j S) ⁻¹' U from ?_
    by_contra hn
    obtain ⟨T, ht, he⟩ := isOpen_induced_iff.mp hc.isOpen_compl
    have hm : y.val ∈ T := show y ∈ Subtype.val ⁻¹' T by rw [he]; exact hn
    obtain ⟨w, hw, hw'⟩ := hd.exists_mem_open (ht.preimage
      ((continuous_const (y := y.val.1)).prodMk continuous_id)) ⟨y.val.2, hm⟩
    let a : S := ⟨(y.val.1, w), hp _ w hw⟩
    have hat : a ∈ Subtype.val ⁻¹' T := hw'
    rw [he] at hat
    exact hat (hcopy w hw y.val.1)
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_cases h : apex j S ∈ U
  · exact Or.inr (hfull hu h)
  · exact Or.inl (by simpa using congrArg (fun A : Set (space j S) ↦ Aᶜ) (hfull hu.compl h))

include hp in
omit [TopologicalSpace W] in
theorem no_fpp (hn : P.Nonempty) (nf : ¬FixedPointProperty X) :
    ¬FixedPointProperty (space j S) := by
  obtain ⟨w, hw⟩ := hn
  let r (y : space j S) : X := y.val.1
  have hr : Continuous r := continuous_subtypeVal.fst
  intro h
  refine nf ⟨fun f hf ↦ ?_⟩
  obtain ⟨z, hz⟩ := h.out (lift j S hp hw ∘ f ∘ r)
    ((cont_lift j S hp hw).comp (hf.comp hr))
  exact ⟨r z, congrArg r hz⟩

theorem dispersion [TotallyDisconnectedSpace S] (hj : IsEmbedding j) :
    IsTotallyDisconnected ({apex j S}ᶜ : Set (space j S)) := by
  rw [← range_incl]
  let h := (embedding_incl j S hj).toHomeomorph.symm
  apply totallyDisconnectedSpace_subtype_iff.mp
  exact ⟨isTotallyDisconnected_of_image h.continuous.continuousOn h.injective
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

theorem rigid [PreconnectedSpace (space j S)] [TotallyDisconnectedSpace S] (hj : IsEmbedding j)
    (hr : RigidSpace S) : RigidSpace (space j S) := by
  refine ⟨fun h ↦ Homeomorph.ext fun z ↦ ?_⟩
  have hf := fixes_dispersion_point (dispersion j S hj) h
  by_cases he : z = apex j S
  · subst z; exact hf
  obtain ⟨y, rfl⟩ := show z ∈ range (incl j S) by rw [range_incl]; exact he
  let e := (embedding_incl j S hj).toHomeomorph
  have hc (w) : w ∈ range (incl j S) ↔ h w ∈ range (incl j S) := by
    rw [range_incl]
    exact (h.injective.ne_iff' hf).symm
  let g := e.trans ((h.subtype hc).trans e.symm)
  have hy : e (g y) = e y := by rw [hr.out g]; rfl
  change e (e.symm _) = _ at hy
  rw [e.apply_symm_apply] at hy
  exact congrArg Subtype.val hy

end TopologyByExample.OpenProblems.Solutions.OscillatingFan.Pinch
