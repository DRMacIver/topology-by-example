/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2849.Universal

/-!
# The automorphism group of the universal `ℕ`-valued submeasure is not extremely amenable

Let `ρ` be the Fraïssé limit of the finite `ℕ`-valued submeasures: a submeasure on the finite
subsets of `ℕ` into which every finite `ℕ`-valued submeasure embeds, and for which every
isomorphism between finite substructures extends to an automorphism. Its automorphism group, with
the topology of pointwise convergence, is not extremely amenable.

Two points `a ≠ b` with `ρ {a} = ρ {b} = ρ {a, b} = 0` exist by universality, and by
ultrahomogeneity some automorphism `σ` exchanges them. The group acts continuously on the compact
Hausdorff space of tournaments on `ℕ` (orientations of all pairs of distinct points), and a
tournament fixed by `σ` would orient the pair `{a, b}` both ways; so the action has no fixed point.
This is the standard obstruction behind the Kechris–Pestov–Todorčević correspondence: an
extremely amenable group of permutations of `ℕ` fixes a point of every such compact space of
orientations or orders, so it cannot contain a permutation exchanging two points.

Since the catalogue statement quantifies over all such `ρ`, the disproof also constructs one
(`TbeOp2849.Limit`, `TbeOp2849.BackForth`, `TbeOp2849.Universal`): a chain of finite submeasures on
the initial segments of `ℕ`, each step attaching a new point by the amalgamation
`ν X = min {μ Y + ψ Z : X ⊆ Y ∪ Z}`, gives a submeasure with the one-point extension property;
universality and ultrahomogeneity follow by back and forth.

Source: M. Hrušák and D. Meza-Alcántara, Universal submeasures and ideals, Questions and Answers in
General Topology 31 (2013), Question 2.3 (read), which asks whether the automorphism group of the
universal integer-valued submeasure (and of the rational-valued one) is extremely amenable. The
structure there carries no order, and the answer for the question as printed is elementary. No
published source recording this answer was found; the argument is the agents' own, may well be
known, is not claimed as new, and has not been checked by a human. The rational-valued version is
not addressed here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset Topology
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2849

/-- Tournaments on `ℕ`: orientations of all pairs of distinct points. -/
def Tournament : Type :=
  {R : ℕ × ℕ → Bool // ∀ x y, x ≠ y → R (x, y) = !R (y, x)}

instance : TopologicalSpace Tournament := instTopologicalSpaceSubtype

lemma isClosed_tournament :
    IsClosed {R : ℕ × ℕ → Bool | ∀ x y, x ≠ y → R (x, y) = !R (y, x)} := by
  simp only [Set.ofPred_forall]
  refine isClosed_iInter fun x => isClosed_iInter fun y => ?_
  by_cases hxy : x = y
  · simp [hxy]
  · simp only [ne_eq, hxy, not_false_eq_true, Set.iInter_true]
    have h2 : Continuous fun R : ℕ × ℕ → Bool => !R (y, x) :=
      (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply (y, x))
    exact isClosed_eq (continuous_apply (x, y)) h2

instance : CompactSpace Tournament :=
  isCompact_iff_compactSpace.mp isClosed_tournament.isCompact

instance : T2Space Tournament := inferInstanceAs (T2Space (Subtype _))

instance : Nonempty Tournament :=
  ⟨⟨fun p => decide (p.1 < p.2), fun x y hxy => by
    rcases lt_or_gt_of_ne hxy with h | h
    · simp [h, h.not_gt]
    · simp [h, h.not_gt]⟩⟩

/-- An automorphism acts on tournaments by moving the vertices. -/
def tournamentAct (ρ : Finset ℕ → ℕ) (g : SubmeasureAutGroup ρ) (R : Tournament) : Tournament :=
  ⟨fun p => R.val (g.val.symm p.1, g.val.symm p.2),
    fun _ _ hxy => R.property _ _ fun h => hxy (g.val.symm.injective h)⟩

lemma continuous_symm_apply (ρ : Finset ℕ → ℕ) (x : ℕ) :
    @Continuous (SubmeasureAutGroup ρ) ℕ (submeasureAutTopology ρ) _
      fun g => g.val.symm x := by
  let _ := submeasureAutTopology ρ
  refine continuous_discrete_rng.2 fun c => isOpen_induced_iff.2
    ⟨(fun f : ℕ → ℕ => f c) ⁻¹' {x}, (continuous_apply c).isOpen_preimage _ (isOpen_discrete _),
      ?_⟩
  ext g
  simp only [Set.mem_preimage, Set.mem_singleton_iff]
  rw [Equiv.symm_apply_eq, eq_comm]

lemma continuous_eval_of_discrete {X : Type*} [TopologicalSpace X] {f : X → ℕ × ℕ}
    {h : X → ℕ × ℕ → Bool} (hf : Continuous f) (hh : Continuous h) :
    Continuous fun x => h x (f x) := by
  refine continuous_iff_continuousAt.2 fun x₀ => ?_
  refine ((continuous_apply (f x₀)).comp hh).continuousAt.congr ?_
  filter_upwards [(hf.isOpen_preimage {f x₀} (isOpen_discrete _)).mem_nhds rfl] with x hx
  simp only [Set.mem_preimage, Set.mem_singleton_iff] at hx
  simp [hx]

lemma continuous_tournamentAct (ρ : Finset ℕ → ℕ) :
    @Continuous (SubmeasureAutGroup ρ × Tournament) Tournament
      (@instTopologicalSpaceProd _ _ (submeasureAutTopology ρ) _) _
      (fun p => tournamentAct ρ p.1 p.2) := by
  let _ := submeasureAutTopology ρ
  refine continuous_induced_rng.2 (continuous_pi fun q => ?_)
  refine continuous_eval_of_discrete (f := fun p : SubmeasureAutGroup ρ × Tournament =>
    (p.1.val.symm q.1, p.1.val.symm q.2)) (h := fun p => p.2.val) ?_ ?_
  · exact ((continuous_symm_apply ρ q.1).comp continuous_fst).prodMk
      ((continuous_symm_apply ρ q.2).comp continuous_fst)
  · exact continuous_subtypeVal.comp continuous_snd

/-- The automorphism group of the universal `ℕ`-valued submeasure is not extremely amenable: its
action on the compact space of tournaments on `ℕ` has no fixed point, since some automorphism
exchanges two points. -/
theorem disproved : ¬ HrusakMezaUniversalSubmeasureAutExtremelyAmenable := by
  intro hP
  obtain ⟨e, he⟩ := univSubmeasure_universal 2 (fun _ => 0) rfl (fun _ _ _ => le_rfl)
    (fun _ _ => Nat.zero_le _)
  have hzero : ∀ (A : Finset (Fin 2)) (B : Finset ℕ), (B : Set ℕ) = e '' (A : Set (Fin 2)) →
      univSubmeasure B = 0 := he
  set e' : Fin 2 ↪ ℕ := (Equiv.swap (0 : Fin 2) 1).toEmbedding.trans e
  obtain ⟨σ, hσ, hσe⟩ := univSubmeasure_homogeneous 2 e e' (fun A B₁ B₂ h₁ h₂ => by
    rw [hzero A B₁ h₁, hzero (A.image (Equiv.swap (0 : Fin 2) 1)) B₂ (by
      rw [h₂, coe_image, Set.image_image]
      rfl)])
  set g : SubmeasureAutGroup univSubmeasure := ⟨σ, hσ⟩
  obtain ⟨R, hR⟩ := hP univSubmeasure isFraisseUniversalNatSubmeasure_univSubmeasure Tournament
    inferInstance inferInstance inferInstance (tournamentAct univSubmeasure)
    (continuous_tournamentAct univSubmeasure)
    (fun g R hg => by
      apply Subtype.ext
      funext p
      simp only [tournamentAct, hg]
      rfl)
    (fun g h gh R hgh => by
      apply Subtype.ext
      funext p
      simp [tournamentAct, hgh, Equiv.Perm.mul_def])
  have h0 : σ (e 0) = e 1 := by simpa [e'] using hσe 0
  have h1 : σ (e 1) = e 0 := by simpa [e'] using hσe 1
  have hne : e 0 ≠ e 1 := fun h => absurd (e.injective h) (by decide)
  have hfix := congrArg (fun R : Tournament => R.val (e 0, e 1)) (hR g)
  simp only [tournamentAct, g] at hfix
  rw [(Equiv.symm_apply_eq σ).2 h1.symm, (Equiv.symm_apply_eq σ).2 h0.symm] at hfix
  have := R.property _ _ hne
  rw [← hfix] at this
  cases h : R.val (e 1, e 0) <;> simp [h] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp2849
