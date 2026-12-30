/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.PseudoCircleRetract
import all TopologyByExample.OpenProblems.Resolved.PseudoCircleImage
import all TopologyByExample.OpenProblems.Resolved.CircleCharts
import TopologyByExample.OpenProblems.Resolved.CircleTowers
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
import Mathlib.Tactic

/-!
# Invertibility of the pseudo-circle

For Bellamy's Questions 1 and 2 we use the approximation idea of Bartoš and Kubiś,
*Hereditarily indecomposable continua as generic mathematical structures*, §5.2.
The lifting theorem for hereditarily indecomposable continua gives a direct construction
of the required homeomorphism. We intersect nested closed relations on the square, refining
the two projections in turn. To start the construction, we modify a circle chart within
its homotopy class to make it constant on the complement of a given open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0493

open CircleLogs CircleCharts CircleTowers

variable {X : Type} [MetricSpace X] {u : X → Circle}

private structure Band (u : X → Circle) where
  f : X → Circle
  g : X → Circle
  r : ℝ
  pos : 0 < r
  left : ∃ ε, IsChart u ε f
  right : ∃ ε, IsChart u ε g

private def Band.rel (b : Band u) (x y : X) : Prop := dist (b.f x) (b.g y) ≤ b.r

private def Band.flip (b : Band u) : Band u :=
  ⟨b.g, b.f, b.r, b.pos, b.right, b.left⟩

private theorem Band.swap (b : Band u) {x y : X} : b.flip.rel y x ↔ b.rel x y :=
  by simp only [Band.rel, Band.flip, dist_comm (b.g y)]

variable [CompactSpace X]

private theorem chart_of_log (hu : ¬ Inessential u) {f : X → Circle} (hf : Continuous f)
    (h : ∃ s : X → ℝ, Continuous s ∧ ∀ x, f x = u x * Circle.exp (s x)) :
    ∃ ε, IsChart u ε f := by
  refine ⟨Metric.diam (univ : Set X) + 1, hf, ?_, fun x y _ ↦ ?_, h⟩
  · intro z
    by_contra hz
    obtain ⟨s, hs, h⟩ := h
    refine hu ((inessential_of_notMem hf hz).congr (s := fun x ↦ -s x) hs.neg fun x ↦ ?_)
    rw [h, Circle.exp_neg, mul_inv_cancel_right]
  · exact (Metric.dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ x)
      (mem_univ y)).trans_lt (lt_add_one _)

variable [ConnectedSpace X]

private theorem Band.narrow (hN : HasNestedSubcontinua X) (hu : ¬ Inessential u)
    (hc : ∀ ε, 0 < ε → ∃ ψ, IsChart u ε ψ) (b : Band u) {ε : ℝ} (hε : 0 < ε) :
    ∃ c : Band u, (∀ x y, c.rel x y → b.rel x y) ∧
      ∀ x x' y, c.rel x y → c.rel x' y → dist x x' < ε := by
  obtain ⟨_, hf⟩ := b.left
  obtain ⟨_, hg⟩ := b.right
  obtain ⟨F, hF, -, ha⟩ := exists_map (C := Empty) (e := Empty.elim) (j := Empty.elim)
    hN hu hc (.of_continuous_injective_isClosedMap continuous_of_discreteTopology
      (fun c ↦ c.elim) fun s _ ↦ by rw [s.eq_empty_of_isEmpty, image_empty]; exact isClosed_empty)
    continuous_of_discreteTopology (.inl inferInstance) hf hg.cont (fun c ↦ c.elim)
    (lt_min (half_pos b.pos) (by norm_num : (0 : ℝ) < 1 / 2))
  obtain ⟨δ, hδ, hδf⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hf.cont) (b.r / 2) (half_pos b.pos)
  obtain ⟨p, hp⟩ := hc (min ε δ) (lt_min hε hδ)
  obtain ⟨ρ, hρ, hρp⟩ := exists_radius hp.cont hp.fibre
  have hq : ∃ η, IsChart u η (p ∘ F) := by
    obtain ⟨s, hs, he, -⟩ := exists_log (hf.cont.comp hF) hg.cont fun y ↦
      (ha y).trans_lt ((min_le_right _ _).trans_lt (by norm_num))
    obtain ⟨a, acont, af⟩ := hf.homotopic
    obtain ⟨d, dcont, dg⟩ := hg.homotopic
    obtain ⟨t, tcont, tp⟩ := hp.homotopic
    refine chart_of_log hu (hp.cont.comp hF)
      ⟨fun y ↦ d y + s y - a (F y) + t (F y), by fun_prop, fun y ↦ ?_⟩
    have he' : b.f (F y) = b.g y * Circle.exp (s y) := he y
    rw [comp_apply, tp, Circle.exp_add, Circle.exp_sub, Circle.exp_add,
      ← mul_assoc, ← mul_div_assoc, ← mul_assoc, ← dg, ← he', af, mul_div_cancel_right]
  refine ⟨⟨p, p ∘ F, ρ / 2, half_pos hρ, ⟨_, hp⟩, hq⟩, ?_, ?_⟩
  · intro x y h
    have hd := (hρp x (F y) (le_trans h (half_le_self hρ.le))).trans_le (min_le_right _ _)
    exact (dist_triangle _ (b.f (F y)) _).trans
      ((add_le_add (hδf hd).le ((ha y).trans (min_le_left _ _))).trans (add_halves _).le)
  · intro x x' y hx hx'
    apply lt_of_lt_of_le _ (min_le_left ε δ)
    apply hρp
    change dist (p x') (p (F y)) ≤ ρ / 2 at hx'
    rw [dist_comm] at hx'
    exact (dist_triangle _ (p (F y)) _).trans ((add_le_add hx hx').trans (add_halves _).le)

private theorem Band.step (hN : HasNestedSubcontinua X) (hu : ¬ Inessential u)
    (hc : ∀ ε, 0 < ε → ∃ ψ, IsChart u ε ψ) (b : Band u) {ε : ℝ} (hε : 0 < ε) :
    ∃ d : Band u, (∀ x y, d.rel x y → b.rel x y) ∧
      (∀ x x' y, d.rel x y → d.rel x' y → dist x x' < ε) ∧
      ∀ x y y', d.rel x y → d.rel x y' → dist y y' < ε := by
  obtain ⟨c, hcb, hcx⟩ := b.narrow hN hu hc hε
  obtain ⟨e, hec, hey⟩ := c.flip.narrow hN hu hc hε
  have h (x y) (hxy : e.flip.rel x y) : c.rel x y := c.swap.mp (hec y x (e.swap.mp hxy))
  exact ⟨e.flip, fun x y hxy ↦ hcb x y (h x y hxy),
    fun x x' y h₁ h₂ ↦ hcx x x' y (h x y h₁) (h x' y h₂),
    fun x y y' h₁ h₂ ↦ hey y y' x (e.swap.mp h₁) (e.swap.mp h₂)⟩

omit [ConnectedSpace X] in
private theorem sections (s : ℕ → Band u)
    (hs : ∀ n x y, (s (n + 1)).rel x y → (s n).rel x y) (x : X) :
    ∃ y, ∀ n, (s n).rel x y := by
  have hcl : ∀ n, IsClosed {y | (s n).rel x y} := fun n ↦
    isClosed_le (continuous_const.dist (s n).right.choose_spec.cont) continuous_const
  have hne (n : ℕ) : {y | (s n).rel x y}.Nonempty := by
    obtain ⟨z, hz⟩ := (s n).right.choose_spec.surj ((s n).f x)
    refine ⟨z, ?_⟩
    change dist _ ((s n).g z) ≤ _
    rw [hz, dist_self]
    exact (s n).pos.le
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _
    (fun n z hz ↦ hs n x z hz) hne (hcl 0).isCompact hcl
  exact ⟨y, mem_iInter.mp hy⟩

private theorem Band.homeo (hN : HasNestedSubcontinua X) (hu : ¬ Inessential u)
    (hc : ∀ ε, 0 < ε → ∃ ψ, IsChart u ε ψ) (b : Band u) :
    ∃ h : X ≃ₜ X, ∀ x, b.rel x (h x) := by
  choose next sub small₁ small₂ using fun (n : ℕ) (c : Band u) ↦
    c.step hN hu hc (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
  let s : ℕ → Band u := fun n ↦ Nat.rec b (fun i ↦ next i) n
  have hs : ∀ n x y, (s (n + 1)).rel x y → (s n).rel x y := fun n ↦ sub n (s n)
  choose h hh using sections s hs
  have uni (x y) (hy : ∀ n, (s n).rel x y) : h x = y := by
    refine eq_of_forall_dist_le fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ((small₂ n (s n) x _ _ (hh x (n + 1)) (hy (n + 1))).trans hn).le
  have hi : Injective h := by
    intro x y he
    refine eq_of_forall_dist_le fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ((small₁ n (s n) x y (h y) (he ▸ hh x (n + 1)) (hh y (n + 1))).trans hn).le
  have ho : Surjective h := by
    intro y
    obtain ⟨x, hx⟩ := sections (fun n ↦ (s n).flip)
      (fun n y x hxy ↦ (s n).swap.mpr (hs n x y ((s (n + 1)).swap.mp hxy))) y
    exact ⟨x, uni x y fun n ↦ (s n).swap.mp (hx n)⟩
  have ht : Continuous h := by
    apply continuous_of_isClosed_graph
    have he : graph h = ⋂ n, {z : X × X | (s n).rel z.1 z.2} := by
      ext ⟨x, y⟩
      rw [mem_graph, mem_iInter]
      exact ⟨fun e n ↦ e ▸ hh x n, uni x y⟩
    rw [he]
    exact isClosed_iInter fun n ↦ isClosed_le
      (((s n).left.choose_spec.cont.comp continuous_fst).dist
        ((s n).right.choose_spec.cont.comp continuous_snd)) continuous_const
  exact ⟨ht.homeoOfEquivCompactToT2 (f := Equiv.ofBijective h ⟨hi, ho⟩), fun x ↦ hh x 0⟩

/-- Bellamy's first question. Every pseudo-circle is invertible. -/
public theorem proved0493 : BellamyPseudoCircleIsInvertible := by
  intro X _ hX U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨u, -, hu, hc⟩ := PseudoCircleRetract.exists_charts
    (C := X) ⟨hX.1, hX.2.2.1, hX.2.1, hX.2.2.2⟩
  have : CompactSpace X := hX.2.1.1.1.2.1
  have : ConnectedSpace X := hX.2.1.1.1.2.2.1
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x hx
  obtain ⟨p, hp⟩ := hc ε hε
  obtain ⟨r, hr, hclose⟩ := exists_radius hp.cont hp.fibre
  have hmiss : p x ∉ range (p ∘ (Subtype.val : ↥Uᶜ → X)) := by
    rintro ⟨y, hy⟩
    exact y.property (hball (hp.fibre y x hy))
  obtain ⟨a, ha, hap⟩ := inessential_of_notMem (hp.cont.comp continuous_subtypeVal) hmiss
  obtain ⟨A, hA⟩ := ContinuousMap.exists_extension hU.isClosed_compl.isClosedEmbedding_subtypeVal
    (⟨a, ha⟩ : C(↥Uᶜ, ℝ))
  obtain ⟨t, ht⟩ := Circle.exp_surjective (p x)
  let q : X → Circle := fun y ↦ p y * Circle.exp (t - A y)
  have hq : ∃ η, IsChart u η q := by
    obtain ⟨s, hs, hsp⟩ := hp.homotopic
    have hpc := hp.cont
    refine chart_of_log hu (by unfold q; fun_prop)
      ⟨fun y ↦ s y + (t - A y), by fun_prop, fun y ↦ ?_⟩
    rw [Circle.exp_add, ← mul_assoc, ← hsp]
  let b : Band u := ⟨q, p, r, hr, hq, ⟨_, hp⟩⟩
  obtain ⟨h, hh⟩ := b.homeo (Bellamy.nested_of_hi hX.2.2.1) hu hc
  refine ⟨h, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  have hy' : q y = p x := by
    have h1 : A y = a ⟨y, hy⟩ := DFunLike.congr_fun hA ⟨y, hy⟩
    have h2 : p y = Circle.exp (a ⟨y, hy⟩) := hap ⟨y, hy⟩
    unfold q
    rw [h1, h2, Circle.exp_sub, mul_div_cancel, ht]
  refine hball (hclose (h y) x ?_)
  rw [dist_comm, ← hy']
  exact hh y

/-- Bellamy's second question. The pseudo-circle is a witness. -/
public theorem proved0333 : BellamyInvertibleHereditarilyIndecomposableNotPseudoArc := by
  obtain ⟨X, _, _, hX, -, -⟩ := PseudoCircleImage.exists_pseudoCircle
  refine ⟨X, inferInstance, hX.2.2.1.1, hX.2.1,
    proved0493 X ⟨hX.1, hX.2.2.1, hX.2.1, hX.2.2.2⟩, ⟨fun e ↦ ?_⟩⟩
  refine hX.2.2.2 ⟨hX.2.2.1.1, fun ε hε ↦ ?_⟩
  obtain ⟨δ, hδ, hδe⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous e.symm.continuous) ε hε
  obtain ⟨f, hf, hsmall⟩ := PseudoArcConstruction.arc_like δ hδ
  refine ⟨f ∘ e, f.continuous.comp e.continuous, hf.comp e.surjective, fun t x y hx hy ↦ ?_⟩
  simpa only [Homeomorph.symm_apply_apply] using
    hδe (hsmall (e x) (e y) (hx.trans hy.symm))

end TopologyByExample.OpenProblems.Resolved.TbeOp0493
