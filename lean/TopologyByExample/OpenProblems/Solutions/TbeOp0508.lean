/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0508.Products
public import TopologyByExample.OpenProblems.Solutions.TbeOp0718.Extension

/-!
# Fixed points on the symmetric products of dendroids

For the finite subsets in Nadler's question (Problem 27 in Chapter 35 of
*Open Problems in Topology II*), apply the small tree retractions from
TBE-OP-0058 and TBE-OP-0718, following the reduction to Knaster's problem.
For the underlying tree approximation method see R. Cauty,
*Sur l'approximation interne des dendroïdes par des arbres* (preprint, 2007).

On an approximating tree the extension theorem provides a homotopy shrinking
small neighborhoods of finitely many points to those points simultaneously.
Direct images give local contractions of the symmetric product. Controlled
extension on finite cubes now gives fixed points on the approximating symmetric
products, hence approximate fixed points on the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric unitInterval TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.OpenProblems.Solutions.TbeOp0718

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

variable {X Y : Type} [MetricSpace X] [MetricSpace Y] {n : ℕ}

/-- Extension for a homotopy prescribed on a closed subset of the cylinder. -/
private def Extends (Y : Type) [MetricSpace Y] : Prop :=
  ∀ F : Set (I × Y), IsClosed F → ∀ f : I × Y → Y, ContinuousOn f F →
    ∃ H : I × Y → Y, Continuous H ∧ EqOn H f F

private theorem extends_tree (hX : IsDendroid X) (T : TreeMap X) : Extends T.carrier := by
  intro F hc f hf
  obtain ⟨H, hH, hm, he⟩ := T.extend hX hc
    (continuous_subtypeVal.comp_continuousOn hf) (fun p _ ↦ (f p).property)
  exact ⟨fun p ↦ ⟨H p, hm p⟩, hH.subtype_mk _, fun _ hp ↦ Subtype.ext (he hp)⟩

private theorem contract (he : Extends Y) (a : Y) :
    ∃ H : I × Y → Y, Continuous H ∧ (∀ y, H (0, y) = y) ∧ ∀ y, H (1, y) = a := by
  classical
  let F (t : I) := {p : I × Y | p.1 = t}
  have hc (t : I) : IsClosed (F t) := isClosed_eq continuous_fst continuous_const
  let f (p : I × Y) := if p.1 = 0 then p.2 else a
  have h0 : EqOn f Prod.snd (F 0) := fun _ hp ↦ ite_eq_left hp
  have h1 : EqOn f (fun _ ↦ a) (F 1) := fun _ hp ↦
    ite_eq_right (fun h ↦ zero_ne_one (h.symm.trans hp))
  have hf := (continuous_snd.continuousOn.congr h0).union_of_isClosed
    (continuousOn_const.congr h1) (hc 0) (hc 1)
  obtain ⟨H, hH, hfix⟩ := he _ ((hc 0).union (hc 1)) f hf
  exact ⟨H, hH, fun y ↦ (hfix (x := (0, y)) (.inl rfl)).trans (h0 rfl),
    fun y ↦ (hfix (x := (1, y)) (.inr rfl)).trans (h1 rfl)⟩

private theorem separated {E : Set Y} (hf : E.Finite) :
    ∃ δ : E → ℝ, (∀ a, 0 < δ a) ∧ ∀ a b : E, ∀ x ∈ closedBall a.val (δ a),
      x ∈ closedBall b.val (δ b) → a = b := by
  let V (a : E) := ⋂ b ∈ E \ {a.val}, {x : Y | dist x a.val < dist x b}
  have ho (a : E) : IsOpen (V a) := (hf.sdiff).isOpen_biInter fun _ _ ↦
    isOpen_lt (continuous_id.dist continuous_const) (continuous_id.dist continuous_const)
  have hv (a : E) : a.val ∈ V a := by
    refine mem_iInter₂.mpr fun b hb ↦ ?_
    change dist a.val a.val < dist a.val b
    rw [dist_self]
    exact dist_pos.mpr (Ne.symm hb.2)
  choose δ hd hs using fun a ↦ nhds_basis_closedBall.mem_iff.mp ((ho a).mem_nhds (hv a))
  refine ⟨δ, hd, fun a b x hx hy ↦ ?_⟩
  by_contra hn
  have h : a.val ≠ b.val := fun h ↦ hn (Subtype.ext h)
  have ha : dist x a.val < dist x b.val := mem_iInter₂.mp (hs a hx) b.val ⟨b.property, Ne.symm h⟩
  exact lt_asymm ha (mem_iInter₂.mp (hs b hy) a.val ⟨a.property, h⟩)

/-- Shrink a neighborhood of each point in a finite set while fixing the
points throughout. At time `t` prescribe the constant map on a closed ball
of radius proportional to `t`. -/
private theorem shrink (he : Extends Y) {E : Set Y} (hf : E.Finite) :
    ∃ (V : E → Set Y) (H : I × Y → Y), (∀ a, IsOpen (V a)) ∧ (∀ a, a.val ∈ V a) ∧
      Continuous H ∧ (∀ y, H (0, y) = y) ∧ (∀ t, ∀ y ∈ E, H (t, y) = y) ∧
      ∀ a, ∀ y ∈ V a, H (1, y) = a.val := by
  classical
  let : Finite E := hf
  obtain ⟨δ, hd, hdis⟩ := separated hf
  let D (a : E) := {p : I × Y | dist p.2 a.val ≤ δ a * p.1.val}
  have hc (a : E) : IsClosed (D a) :=
    isClosed_le (continuous_snd.dist continuous_const)
      (continuous_const.mul continuous_fst.subtypeVal)
  have sub {a : E} {p : I × Y} (h : p ∈ D a) : p.2 ∈ closedBall a.val (δ a) :=
    le_trans h (mul_le_of_le_one_right (hd a).le p.1.property.2)
  let f (p : I × Y) := if h : ∃ a, p ∈ D a then h.choose.val else p.2
  have hD (a : E) : EqOn f (fun _ ↦ a.val) (D a) := by
    intro p hp
    have h : ∃ a, p ∈ D a := ⟨a, hp⟩
    simp only [f, dite_eq_left h]
    exact congrArg Subtype.val (hdis _ _ _ (sub h.choose_spec) (sub hp))
  let F := {p : I × Y | p.1 = 0}
  have hF : IsClosed F := isClosed_eq continuous_fst continuous_const
  have h0 : EqOn f Prod.snd F := by
    intro p hp
    change p.1 = 0 at hp
    by_cases h : ∃ a, p ∈ D a
    · obtain ⟨a, ha⟩ := h
      change dist p.2 a.val ≤ δ a * p.1.val at ha
      have heq : p.2 = a.val := dist_eq_zero.mp (le_antisymm
        (by simpa [hp] using ha) dist_nonneg)
      exact (hD a ha).trans heq.symm
    · exact dite_eq_right h
  have hu : ContinuousOn f (⋃ a, D a) := (locallyFinite_of_finite D).continuousOn_iUnion hc
    fun a ↦ continuousOn_const.congr (hD a)
  obtain ⟨H, hH, hfix⟩ := he _ (hF.union (isClosed_iUnion_of_finite hc)) f
    ((continuous_snd.continuousOn.congr h0).union_of_isClosed hu hF
      (isClosed_iUnion_of_finite hc))
  have hall (a : E) {p : I × Y} (hp : p ∈ D a) : H p = a.val :=
    (hfix (.inr (mem_iUnion.mpr ⟨a, hp⟩))).trans (hD a hp)
  refine ⟨fun a ↦ ball a.val (δ a), H, fun _ ↦ isOpen_ball, fun a ↦ mem_ball_self (hd a),
    hH, fun y ↦ (hfix (x := (0, y)) (.inl rfl)).trans (h0 rfl), ?_, ?_⟩
  · intro t y hy
    apply hall (⟨y, hy⟩ : E)
    change dist y y ≤ δ _ * t.val
    rw [dist_self]
    exact mul_nonneg (hd _).le t.property.1
  · intro a y hy
    apply hall a
    change dist y a.val ≤ δ a * 1
    rw [mul_one]
    exact (mem_ball.mp hy).le

namespace FiniteSets

private theorem lift_zero {H : I × Y → Y} (hc : Continuous H)
    (h0 : ∀ y, H (0, y) = y) (A : FiniteSets Y n) : lift H hc (0, A) = A :=
  eq_of_pts ((image_congr (s := pts A) (f := fun y ↦ H (0, y)) (g := id)
    (fun y _ ↦ h0 y)).trans (image_id _))

private theorem global [Nonempty Y] (he : Extends Y) :
    ∃ H : I × FiniteSets Y n → FiniteSets Y n, Contracts H univ := by
  let a := Classical.arbitrary Y
  obtain ⟨H, hc, h0, h1⟩ := contract he a
  have heq (A : FiniteSets Y n) : pts (lift H hc (1, A)) = {a} :=
    (image_congr (s := pts A) (f := fun y ↦ H (1, y)) (g := fun _ ↦ a)
      (fun y _ ↦ h1 y)).trans (A.val.nonempty.image_const a)
  exact ⟨lift H hc, continuous_lift hc, lift_zero hc h0,
    fun A _ B _ ↦ eq_of_pts ((heq A).trans (heq B).symm)⟩

private theorem local_contraction (he : Extends Y) : Local (FiniteSets Y n) := by
  intro A
  let : Finite ↥(pts A) := A.property.1
  obtain ⟨V, H, ho, ha, hc, h0, hfix, h1⟩ := shrink he A.property.1
  have hm : A ∈ basic V :=
    ⟨fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, ha _⟩,
      mem_iInter.mpr fun a ↦ ⟨a.val, a.property, ha a⟩⟩
  have heq (B : FiniteSets Y n) (hb : B ∈ basic V) : lift H hc (1, B) = A := by
    apply eq_of_pts
    change (fun y ↦ H (1, y)) '' pts B = pts A
    refine Subset.antisymm (image_subset_iff.mpr ?_) ?_
    · intro y hy
      obtain ⟨a, hv⟩ := mem_iUnion.mp (hb.1 hy)
      change H (1, y) ∈ pts A
      rw [h1 a y hv]
      exact a.property
    · intro a ha
      obtain ⟨y, hy, hv⟩ := mem_iInter.mp hb.2 (⟨a, ha⟩ : pts A)
      exact ⟨y, hy, h1 _ _ hv⟩
  refine ⟨basic V, lift H hc, isOpen_basic ho, hm, ⟨continuous_lift hc, lift_zero hc h0,
    fun B hb C hC ↦ (heq B hb).trans (heq C hC).symm⟩, fun t ↦ ?_⟩
  exact eq_of_pts ((image_congr (s := pts A) (f := fun y ↦ H (t, y)) (g := id)
    (hfix t)).trans (image_id _))

/-- Finite subsets of an approximating tree have the fixed-point property. -/
theorem tree (hX : IsDendroid X) (T : TreeMap X) (hn : 1 ≤ n) :
    HasFixedPointProperty (FiniteSets T.carrier n) := by
  let : CompactSpace T.carrier := T.tree.1.1
  let : Nonempty T.carrier := ⟨⟨_, T.mem T.root⟩⟩
  let : CompactSpace (FiniteSets T.carrier n) := compact hn
  let : Nonempty (FiniteSets T.carrier n) := inhabited hn
  exact fixedPoint_of_contractions (fine hX T.carrier n)
    (local_contraction (extends_tree hX T)) (global (extends_tree hX T))

/-- A fixed point on a sufficiently close tree gives an approximate fixed
point on the original symmetric product. -/
theorem dendroid (hX : IsDendroid X) (hn : 1 ≤ n) : HasFixedPointProperty (FiniteSets X n) := by
  let : CompactSpace X := hX.1.1.2.1
  let : CompactSpace (FiniteSets X n) := compact hn
  intro f hf
  apply fixedPoint_of_approx hf
  intro ε hε
  obtain ⟨T, _, hd⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) hε
  let r (x : X) : T.carrier := ⟨T.map x, T.mem x⟩
  have hr : Continuous r := T.map.continuous.subtype_mk _
  let i : T.carrier → X := Subtype.val
  have hi : Continuous i := continuous_subtypeVal
  obtain ⟨A, ha⟩ := tree hX T hn (push r hr ∘ f ∘ push i hi)
    ((continuous_push hr).comp (hf.comp (continuous_push hi)))
  let B := push i hi A
  have heq : pts B = T.map '' pts (f B) := by
    have he : pts A = r '' pts (f B) := congrArg pts ha.symm
    change i '' pts A = _
    rw [he, image_image]
  refine ⟨B, ?_⟩
  change hausdorffDist (pts B) (pts (f B)) ≤ ε
  rw [heq]
  refine hausdorffDist_le_of_mem_dist hε.le ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hx, (dist_comm _ _).le.trans (hd x).le⟩
  · exact fun x hx ↦ ⟨_, mem_image_of_mem _ hx, (hd x).le⟩

end FiniteSets

/-- For every dendroid and every positive `n`, each continuous self-map of
the nonempty subsets with at most `n` points has a fixed point. -/
theorem nadler : NadlerDendroidSymmetricProductFpp := by
  intro X _ n hn hX
  let : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  let : CompactSpace X := hX.1.1.2.1
  exact fixedPoint_of_homeomorph (FiniteSets.homeomorph X n) (FiniteSets.dendroid hX hn)

end TopologyByExample.OpenProblems.Solutions.TbeOp0508
