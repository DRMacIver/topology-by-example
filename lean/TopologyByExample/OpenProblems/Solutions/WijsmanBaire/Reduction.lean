/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.Baire
public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.Vietoris
public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.AuxSpace

/-!
# From a non-Baire Vietoris hyperspace to a non-Baire Wijsman hyperspace

Let `X` be a metric space all of whose finite powers are Baire, and whose Vietoris hyperspace
`CL(X)` of nonempty closed sets is not Baire. We show that the auxiliary metric space
`Y = AuxSpace X` (see `AuxSpace.lean`) has all finite powers Baire, while its Wijsman hyperspace
is not Baire (`auxSpace_baire_powers`, `not_baireSpace_wijsman_auxSpace`). Consequently the
existence of such an `X` refutes Cao's questions `QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire`
and `QagtPartQ2.CaoZsilinszkyBaireMetricWijsmanBaire` (`not_caoAllFinitePowers_of`,
`not_caoZsilinszky_of`).

This is the argument of B. Beyer de Ryke, *On Baireness of the Wijsman topology*, preprint,
arXiv:2610.35921 (2026), Lemma 3.1 and Theorem 4.1, read directly. That argument shows that the
ball topology on `CL(Y)` restricts to the Vietoris topology on the open set `CL(X)` and then
quotes Zsilinszky's theorem that the ball and Wijsman topologies are Baire together. We take a
shorter route with the same auxiliary space: the map `e : CL(X) → CL(Y)`, `F ↦ F`, is continuous
from the Vietoris topology to the Wijsman topology, its range `{B | d(q, B) > 1}` is
Wijsman-open, and every nonempty Vietoris-open set contains a nonempty set `e ⁻¹' W` with `W`
Wijsman-open (`W` is cut out by the conditions `d(p F, B) > 1` and `d(a, B) < r`). The lemma
`baireSpace_of_pi_embedding` then transfers Baireness from the Wijsman hyperspace of `Y` to the
Vietoris hyperspace of `X`. The finite powers of `Y` are Baire because every point of `Y ^ n`
lies in the range of a continuous open map `X ^ n → Y ^ n` which is the inclusion in some
coordinates and constant (at an isolated point) in the others.

The existence of a suitable `X` is J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers
and the Vietoris topology*, Proc. Amer. Math. Soc. 135 (2007), Example 3.3; it is proved in
`CaoTomita.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

universe u

variable {X : Type u} [MetricSpace X]

/-- The map `CL(X) → CL(AuxSpace X)` sending a closed set to its image. -/
def hyperIncl (A : VietorisHyperspace X) : VietorisHyperspace (AuxSpace X) :=
  ⟨auxIncl '' A.val, isClosed_image_auxIncl A.property.1, A.property.2.image _⟩

/-- The map underlying the Wijsman topology: a closed set goes to its distance function. -/
noncomputable def wijsmanMap (Y : Type u) [MetricSpace Y] (B : VietorisHyperspace Y) : Y → ℝ :=
  fun y => sInf ((fun b : Y => dist y b) '' B.val)

theorem wijsmanMap_hyperIncl (A : VietorisHyperspace X) (y : AuxSpace X) :
    wijsmanMap (AuxSpace X) (hyperIncl A) y = sInf ((fun a => dist y (auxIncl a)) '' A.val) := by
  simp only [wijsmanMap, hyperIncl, image_image]

/-- `hyperIncl` is continuous from the Vietoris topology to the Wijsman topology. -/
theorem continuous_hyperIncl :
    Continuous[_, wijsmanTopology (AuxSpace X)] (hyperIncl (X := X)) := by
  refine continuous_induced_rng.2 (continuous_pi fun y => ?_)
  have := continuous_sInf_image (X := X) (g := fun a => dist y (auxIncl a))
    (continuous_const.dist continuous_auxIncl) (fun a => dist_nonneg)
  refine this.congr fun A => ?_
  exact (wijsmanMap_hyperIncl A y).symm

theorem isOpen_wijsman_preimage {S : Set (AuxSpace X → ℝ)} (hS : IsOpen S) :
    IsOpen[wijsmanTopology (AuxSpace X)] (wijsmanMap (AuxSpace X) ⁻¹' S) :=
  isOpen_induced hS

/-- The range of `hyperIncl` is the Wijsman-open set `{B | 1 < d(q, B)}`. -/
theorem range_hyperIncl : range (hyperIncl (X := X)) =
    wijsmanMap (AuxSpace X) ⁻¹' {f | 1 < f (auxPt none)} := by
  ext B
  simp only [mem_range, mem_preimage, mem_ofPred_eq]
  constructor
  · rintro ⟨A, rfl⟩
    rw [wijsmanMap_hyperIncl]
    have : (fun a => dist (auxPt (X := X) none) (auxIncl a)) '' A.val = {2} := by
      simp only [dist_q_auxIncl]
      exact A.property.2.image_const 2
    rw [this, csInf_singleton]
    norm_num
  · intro h
    have hsub : B.val ⊆ range auxIncl := by
      intro b hb
      have := lt_of_lt_sInf_image (fun _ => dist_nonneg) h hb
      rcases auxSpace_cases b with ⟨x, rfl⟩ | ⟨p, rfl⟩
      · exact mem_range_self x
      · exact absurd this (not_lt.2 (dist_q_auxPt_le p))
    obtain ⟨b, hb⟩ := B.property.2
    obtain ⟨x, rfl⟩ := hsub hb
    refine ⟨⟨auxIncl ⁻¹' B.val, B.property.1.preimage continuous_auxIncl, ⟨x, hb⟩⟩, ?_⟩
    exact Subtype.ext (image_preimage_eq_of_subset hsub)

theorem isOpen_range_hyperIncl :
    IsOpen[wijsmanTopology (AuxSpace X)] (range (hyperIncl (X := X))) := by
  rw [range_hyperIncl]
  exact isOpen_wijsman_preimage (isOpen_lt continuous_const (continuous_apply _))

/-- Every nonempty Vietoris-open subset of `CL(X)` contains a nonempty set `hyperIncl ⁻¹' W`
with `W` Wijsman-open. -/
theorem exists_wijsman_open_inside {U : Set (VietorisHyperspace X)} (hU : IsOpen U)
    (hne : U.Nonempty) :
    ∃ W : Set (VietorisHyperspace (AuxSpace X)), IsOpen[wijsmanTopology (AuxSpace X)] W ∧
      (hyperIncl ⁻¹' W).Nonempty ∧ hyperIncl ⁻¹' W ⊆ U := by
  obtain ⟨A, hA⟩ := hne
  obtain ⟨U₀, 𝒱, hU₀, hAU₀, hfin, h𝒱, hbasic⟩ := exists_basic_nhd hU hA
  have hpt : ∀ V : 𝒱, ∃ a ∈ A.val, ∃ r : ℝ, 0 < r ∧ r ≤ 1 ∧ ball a r ⊆ V.val := by
    intro V
    obtain ⟨hVo, a, haA, haV⟩ := h𝒱 V.val V.property
    obtain ⟨r, hr, hrV⟩ := Metric.isOpen_iff.1 hVo a haV
    exact ⟨a, haA, min r 1, lt_min hr one_pos, min_le_right _ _,
      (ball_subset_ball (min_le_left _ _)).trans hrV⟩
  choose a haA r hr hr1 hrV using hpt
  obtain ⟨p, hp⟩ := exists_auxPt_sep hU₀
  have : Finite 𝒱 := hfin.to_subtype
  let S : Set (AuxSpace X → ℝ) :=
    {f | 1 < f (auxPt p)} ∩ ⋂ V : 𝒱, {f | f (auxIncl (a V)) < r V}
  have hS : IsOpen S :=
    (isOpen_lt continuous_const (continuous_apply _)).inter
      (isOpen_iInter_of_finite fun V => isOpen_lt (continuous_apply _) continuous_const)
  refine ⟨wijsmanMap (AuxSpace X) ⁻¹' S, isOpen_wijsman_preimage hS, ?_, ?_⟩
  · -- the finite set `T = {a₀} ∪ range a` lies in `hyperIncl ⁻¹' W`
    obtain ⟨a₀, ha₀⟩ := A.property.2
    let T : Set X := insert a₀ (range a)
    have hTfin : T.Finite := (finite_range a).insert a₀
    have hTA : T ⊆ A.val := by
      rintro t (rfl | ⟨V, rfl⟩)
      exacts [ha₀, haA V]
    let AT : VietorisHyperspace X := ⟨T, hTfin.isClosed, ⟨a₀, mem_insert _ _⟩⟩
    refine ⟨AT, ?_, mem_iInter.2 fun V => ?_⟩
    · change 1 < wijsmanMap (AuxSpace X) (hyperIncl AT) (auxPt p)
      rw [wijsmanMap_hyperIncl]
      obtain ⟨t, ht, heq⟩ := (AT.property.2.image
        (fun a => dist (auxPt p) (auxIncl a))).csInf_mem (hTfin.image _)
      rw [← heq]
      exact (hp t).2 (hAU₀ (hTA ht))
    · change wijsmanMap (AuxSpace X) (hyperIncl AT) (auxIncl (a V)) < r V
      rw [wijsmanMap_hyperIncl]
      refine (sInf_image_le (fun _ => dist_nonneg) (show a V ∈ T from
        mem_insert_of_mem _ ⟨V, rfl⟩)).trans_lt ?_
      simpa using hr V
  · rintro B ⟨hBp, hBV⟩
    refine hbasic B (fun b hb => (hp b).1 ?_) fun V hV => ?_
    · have h := hBp
      simp only [mem_ofPred_eq, wijsmanMap_hyperIncl] at h
      exact lt_of_lt_sInf_image (fun _ => dist_nonneg) h hb
    · have h := mem_iInter.1 hBV ⟨V, hV⟩
      simp only [mem_ofPred_eq, wijsmanMap_hyperIncl] at h
      obtain ⟨b, hb, hlt⟩ := exists_lt_of_sInf_image_lt B.property.2 h
      refine ⟨b, hb, hrV ⟨V, hV⟩ ?_⟩
      rw [dist_auxIncl] at hlt
      rw [mem_ball, dist_comm]
      rcases min_cases (dist (a ⟨V, hV⟩) b) 1 with ⟨h', -⟩ | ⟨h', -⟩ <;> rw [h'] at hlt
      · exact hlt
      · exact absurd (hlt.trans_le (hr1 _)) (lt_irrefl _)

/-- If the Wijsman hyperspace of `AuxSpace X` is Baire, so is the Vietoris hyperspace of `X`. -/
theorem baireSpace_vietoris_of_wijsman
    (h : @BaireSpace (VietorisHyperspace (AuxSpace X)) (wijsmanTopology (AuxSpace X))) :
    BaireSpace (VietorisHyperspace X) :=
  @baireSpace_of_pi_embedding _ _ _ (wijsmanTopology (AuxSpace X)) h hyperIncl
    continuous_hyperIncl isOpen_range_hyperIncl fun _ hU hne => exists_wijsman_open_inside hU hne

/-- The map `X → AuxSpace X` used in a coordinate of a slice through `c`: the inclusion if `c`
lies in `X`, the constant map at `c` otherwise. -/
def sliceMap (c : AuxSpace X) : X → AuxSpace X :=
  Sum.elim (fun _ => auxIncl) (fun p _ => auxPt p) c

theorem continuous_sliceMap (c : AuxSpace X) : Continuous (sliceMap c) := by
  rcases auxSpace_cases c with ⟨x, rfl⟩ | ⟨p, rfl⟩
  exacts [continuous_auxIncl, continuous_const]

theorem isOpenMap_sliceMap (c : AuxSpace X) : IsOpenMap (sliceMap c) := by
  rcases auxSpace_cases c with ⟨x, rfl⟩ | ⟨p, rfl⟩
  · exact isOpenMap_auxIncl
  · intro U _
    rcases U.eq_empty_or_nonempty with rfl | hU
    · simp
    · change IsOpen ((fun _ => auxPt p) '' U)
      rw [hU.image_const]
      exact isOpen_singleton_auxPt p

theorem mem_range_sliceMap [Nonempty X] (c : AuxSpace X) : c ∈ range (sliceMap c) := by
  rcases auxSpace_cases c with ⟨x, rfl⟩ | ⟨p, rfl⟩
  · exact ⟨x, rfl⟩
  · exact ⟨Classical.arbitrary X, rfl⟩

/-- If all finite powers of a nonempty `X` are Baire, so are all finite powers of
`AuxSpace X`. -/
theorem auxSpace_baire_powers [Nonempty X] (hX : ∀ n : ℕ, BaireSpace (Fin n → X)) (n : ℕ) :
    BaireSpace (Fin n → AuxSpace X) := by
  refine baireSpace_of_forall_isOpenMap fun y => ⟨Fin n → X, inferInstance, hX n,
    Pi.map fun i => sliceMap (y i), Continuous.piMap fun i => continuous_sliceMap (y i),
    IsOpenMap.piMap (fun i => isOpenMap_sliceMap (y i)) (by simp [cofinite_eq_bot]), ?_⟩
  choose x hx using fun i => mem_range_sliceMap (y i)
  exact ⟨x, funext hx⟩

/-- If all finite powers of `X` are Baire, then `AuxSpace X` is Baire. -/
theorem auxSpace_baire [Nonempty X] (hX : ∀ n : ℕ, BaireSpace (Fin n → X)) :
    BaireSpace (AuxSpace X) :=
  have := auxSpace_baire_powers hX 1
  (Homeomorph.funUnique (Fin 1) (AuxSpace X)).baireSpace

/-- A metric space with a non-Baire Vietoris hyperspace is nonempty. -/
theorem nonempty_of_not_baireSpace_vietoris (hV : ¬ BaireSpace (VietorisHyperspace X)) :
    Nonempty X := by
  by_contra h
  rw [not_nonempty_iff] at h
  have : IsEmpty (VietorisHyperspace X) := ⟨fun A => h.elim A.property.2.some⟩
  exact hV baire_of_finite

/-- **De Ryke's reduction.** If all finite powers of `X` are Baire and the Vietoris hyperspace
of `X` is not Baire, then all finite powers of `AuxSpace X` are Baire, `AuxSpace X` is Baire,
and the Wijsman hyperspace of `AuxSpace X` is not Baire. -/
theorem not_baireSpace_wijsman_auxSpace (hX : ∀ n : ℕ, BaireSpace (Fin n → X))
    (hV : ¬ BaireSpace (VietorisHyperspace X)) :
    (∀ n : ℕ, BaireSpace (Fin n → AuxSpace X)) ∧ BaireSpace (AuxSpace X) ∧
      ¬ @BaireSpace (VietorisHyperspace (AuxSpace X)) (wijsmanTopology (AuxSpace X)) := by
  have := nonempty_of_not_baireSpace_vietoris hV
  exact ⟨auxSpace_baire_powers hX, auxSpace_baire hX,
    fun h => hV (baireSpace_vietoris_of_wijsman h)⟩

/-- A metric space `X : Type` with all finite powers Baire and non-Baire Vietoris hyperspace
refutes Cao's Question 4.4 as formalized. -/
theorem not_caoAllFinitePowers_of (X : Type) [MetricSpace X]
    (hX : ∀ n : ℕ, BaireSpace (Fin n → X)) (hV : ¬ BaireSpace (VietorisHyperspace X)) :
    ¬ QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire := fun h =>
  (not_baireSpace_wijsman_auxSpace hX hV).2.2 (h (AuxSpace X) (not_baireSpace_wijsman_auxSpace
    hX hV).1)

/-- A metric space `X : Type` with all finite powers Baire and non-Baire Vietoris hyperspace
refutes Zsilinszky's question (Cao's Question 4.5) as formalized. -/
theorem not_caoZsilinszky_of (X : Type) [MetricSpace X]
    (hX : ∀ n : ℕ, BaireSpace (Fin n → X)) (hV : ¬ BaireSpace (VietorisHyperspace X)) :
    ¬ QagtPartQ2.CaoZsilinszkyBaireMetricWijsmanBaire := fun h =>
  (not_baireSpace_wijsman_auxSpace hX hV).2.2 (h (AuxSpace X) (not_baireSpace_wijsman_auxSpace
    hX hV).2.1)

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire
