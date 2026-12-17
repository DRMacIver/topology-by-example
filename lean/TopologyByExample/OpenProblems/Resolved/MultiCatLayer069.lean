/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.Path
import Mathlib.Analysis.Complex.Circle
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0696
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer068
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37Part02
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part02
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part03

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer069`

DAG-level domain-clustered bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0322.lean
section _Consolidated_001

/-!
# A locally compact group with no embedding into a locally compact minimal group

The group `Cover` consists of matrices in `SL₂(ℝ)` equipped with a real lift of the
argument of the automorphy factor at `i`. Two one-parameter subgroups
satisfy a Weyl relation for positive real parameters. The fourth power of the corresponding
Weyl element generates a subgroup with noncompact closure. In a locally compact minimal
group the analogous cyclic closure must be compact, by the following steps.

* Analytic continuation of the Weyl relation shows that every continuous representation
  of the identity component into a complex Banach algebra kills the fourth power.
* Compact normal subgroups with NSS quotients and a first-order representation on the
  quotients show that this fourth power is central in the identity component.
* Minimality and a character coarsening argument give compact closure of every cyclic
  subgroup of the centre of the identity component.

This answers the subgroup question TBE-OP-0682, the retract questions TBE-OP-0322 and
TBE-OP-1578, and their Lie variants TBE-OP-2003 and TBE-OP-2865. The argument also
obstructs quotients admitting specified lifts of the root subgroups. It does not itself
settle the general quotient question TBE-OP-0888.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open QagtPartQ3 RecentProgress3Part1

variable {G M : Type} [Group G] [Group M]

private theorem map_weyl (f : G →* M) (x y : ℝ → G) (t : ℝ) :
    f (weyl x y t) = weyl (f ∘ x) (f ∘ y) t := by
  simp [weyl]

private theorem image_zpowers (f : G →* M) (x : G) :
    f '' (Subgroup.zpowers x : Set G) = (Subgroup.zpowers (f x) : Set M) := by
  ext y
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
    exact Subgroup.mem_zpowers_iff.mpr ⟨n, (map_zpow _ _ _).symm⟩
  · intro hy
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    exact ⟨_, Subgroup.mem_zpowers_iff.mpr ⟨n, rfl⟩, map_zpow _ _ _⟩

variable [TopologicalSpace G] [TopologicalSpace M]

/-- The root relations and the noncompact cyclic closure preclude embedding into a locally
compact minimal group. -/
theorem no_embedding [LocallyCompactSpace G] [LocallyCompactSpace M]
    (p : RootPair G) (hM : IsMinimalGroup M) (i : G →* M) (hi : IsEmbedding i) : False := by
  have : IsTopologicalGroup M := hM.1
  have : T2Space M := hM.2.1
  have hx : Continuous (i ∘ p.x) := hi.continuous.comp p.continuous_x
  have hy : Continuous (i ∘ p.y) := hi.continuous.comp p.continuous_y
  have ha (s t : ℝ) : (i ∘ p.x) (s + t) = (i ∘ p.x) s * (i ∘ p.x) t := by
    simp [p.x_add]
  have hb (s t : ℝ) : (i ∘ p.y) (s + t) = (i ∘ p.y) s * (i ∘ p.y) t := by
    simp [p.y_add]
  have hc := compact_weyl_fourth hM hx hy ha hb (fun t ht => by
    simpa only [map_mul, map_inv, map_weyl] using congrArg i (p.weyl_mul t ht))
  apply p.unbounded
  rw [hi.isCompact_iff, ← (isClosedEmbedding_of_locallyCompact i hi).closure_image_eq,
    image_zpowers, map_pow, map_weyl]
  exact hc

/-- A continuous homomorphism from a locally compact minimal group cannot carry a pair of
one-parameter subgroups satisfying the positive Weyl relation to the designated root pair.
In particular an open quotient with these lifts cannot exist. -/
theorem no_lifted_roots [T2Space G] [LocallyCompactSpace M]
    (p : RootPair G) (hM : IsMinimalGroup M) (q : M →* G) (hq : Continuous q)
    {x y : ℝ → M} (hcx : Continuous x) (hcy : Continuous y)
    (ha : ∀ s t, x (s + t) = x s * x t) (hb : ∀ s t, y (s + t) = y s * y t)
    (hmul : ∀ t : ℝ, 0 < t → weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2))
    (hx : q ∘ x = p.x) (hy : q ∘ y = p.y) : False := by
  have : IsTopologicalGroup M := hM.1
  have : T2Space M := hM.2.1
  have hc := compact_weyl_fourth hM hcx hcy ha hb hmul
  apply p.unbounded
  apply (hc.image hq).closure_of_subset
  rw [← hx, ← hy, ← map_weyl, ← map_pow, ← image_zpowers]
  exact image_mono subset_closure

/-- TBE-OP-0682. The cover does not embed into any locally compact minimal group. -/
theorem not_subgroup : ¬ DikranjanLocallyCompactGroupSubgroupOfLocallyCompactMinimal := by
  intro h
  obtain ⟨M, _, _, i, hm, _, hi⟩ := h Cover inferInstance inferInstance inferInstance
  exact no_embedding coverPair hm i hi

/-- TBE-OP-0322. A group retract would supply a forbidden embedding. -/
theorem not_retract : ¬ DikranjanLocallyCompactGroupRetractOfLocallyCompactMinimal := by
  intro h
  apply not_subgroup
  intro G _ _ hg ht hl
  obtain ⟨M, g, t, i, _, hm, hc, hi, -⟩ := h G hg ht hl
  exact ⟨M, g, t, i, hm, hc, hi⟩

/-- TBE-OP-1578. The equivalent retract formulation has the same obstruction. -/
theorem not_retract_rp : ¬ LocallyCompactGroupRetractOfMinimalLocallyCompactGroup := by
  intro h
  apply not_retract
  intro G _ _ hg ht hl
  obtain ⟨M, g, t, hm, hc, i, r, hi, hr, he⟩ := h G hg ht hl
  exact ⟨M, g, t, i, r, hm, hc, hi, hr, he⟩

/-- TBE-OP-2865. The group with lifted angle has no small subgroups. -/
theorem not_lie_retract : ¬ LieGroupRetractOfMinimalLocallyCompactGroup := by
  intro h
  obtain ⟨M, _, _, hm, _, i, _, hi, -⟩ :=
    h Cover inferInstance inferInstance inferInstance cover_nss
  exact no_embedding coverPair hm i hi

/-- TBE-OP-2003. Adding the Lie hypothesis on the ambient group cannot help. -/
theorem not_lie_retract_lie : ¬ LieGroupRetractOfMinimalLieGroup := by
  intro h
  apply not_lie_retract
  intro G _ _ hg ht hl hn
  obtain ⟨M, g, t, hm, hc, -, hr⟩ := h G hg ht hl hn
  exact ⟨M, g, t, hm, hc, hr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end

end _Consolidated_001

-- Source: TbeOp0508.lean
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TbeOp0696/Paths.lean
section _Consolidated_003

/-!
# Small paths in hyperspaces of finite trees

Join points of two compact sets using a compact correspondence and an interpolation
on the tree. First grow the tracks out of the first set. Then shorten the tracks
toward the second set. At every stage each track meets a common endpoint set, so
connectedness of the endpoints suffices even when the correspondence is disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0718 Family

variable {X K : Type} [MetricSpace X] {P : Prop}

private theorem connected_tracks [Nonempty K] {f : I × K → X}
    (hc : ∀ k, Continuous fun t ↦ f (t, k)) {u : I}
    (hu : IsConnected (range fun k ↦ f (u, k))) : IsConnected (range f) := by
  let A := range fun k ↦ f (u, k)
  obtain ⟨a, ha⟩ := hu.nonempty
  refine ⟨range_nonempty _, isPreconnected_of_forall a ?_⟩
  rintro _ ⟨⟨t, k⟩, rfl⟩
  let B := range fun s ↦ f (s, k)
  have hm : (A ∩ B).Nonempty := ⟨f (u, k), mem_range_self k, mem_range_self u⟩
  refine ⟨A ∪ B, union_subset ?_ ?_, .inl ha, .inr (mem_range_self t),
    (hu.union hm (isConnected_range (hc k))).isPreconnected⟩
  · exact range_subset_iff.mpr fun j ↦ mem_range_self (u, j)
  · exact range_subset_iff.mpr fun s ↦ mem_range_self (s, k)

section Tracks

variable [TopologicalSpace K] [CompactSpace K] [Nonempty K]

private def tracks (q : I × K → X) (hq : Continuous q) (w : I → I) (hw : Continuous w)
    (hc : P → IsConnected (range fun p : I × K ↦ q (w p.1, p.2))) : Family X P :=
  ⟨NonemptyCompacts.map (fun p : I × K ↦ q (w p.1, p.2))
    (hq.comp ((hw.comp continuous_fst).prodMk continuous_snd))
    ⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩, fun h ↦ by
      change IsConnected ((fun p : I × K ↦ q (w p.1, p.2)) '' univ)
      rw [image_univ]
      exact hc h⟩

private theorem pts_tracks {q : I × K → X} {hq : Continuous q} {w : I → I}
    {hw : Continuous w} {hc} :
    pts (tracks (P := P) q hq w hw hc) = range fun p : I × K ↦ q (w p.1, p.2) :=
  image_univ

private theorem continuous_tracks {q : I × K → X} (hq : Continuous q) (w : I → I → I)
    (hw : Continuous (Function.uncurry w)) {hw' : ∀ t, Continuous (w t)}
    {hc : ∀ t, P → IsConnected (range fun z : I × K ↦ q (w t z.1, z.2))} :
    Continuous fun t ↦ tracks (P := P) q hq (w t) (hw' t) (hc t) := by
  let F : NonemptyCompacts (I × K) := ⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩
  have hF : Continuous fun _ : I ↦ F := continuous_const
  exact (hF.nonemptyCompacts_map' (g := fun t p ↦ q (w t p.1, p.2))
    (hq.comp ((hw.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk
      continuous_snd.snd))).subtype_mk _

private theorem sweep_tracks {A B : Family X P} {q : I × K → X} (hq : Continuous q)
    (ha : range (fun k ↦ q (0, k)) = pts A) (hb : range (fun k ↦ q (1, k)) = pts B) :
    ∃ p : Path A B, ∀ t, ∃ w : I → I, pts (p t) = range fun z : I × K ↦ q (w z.1, z.2) := by
  have hmin (t : I) : P → IsConnected (range fun z : I × K ↦ q (min t z.1, z.2)) := by
    intro h
    apply connected_tracks (f := fun z : I × K ↦ q (min t z.1, z.2)) (u := 0)
      (fun k ↦ hq.comp ((continuous_const.min continuous_id).prodMk continuous_const))
    dsimp only
    rw [min_eq_right (show 0 ≤ t from t.property.1), ha]
    exact A.property h
  have hmax (t : I) : P → IsConnected (range fun z : I × K ↦ q (max t z.1, z.2)) := by
    intro h
    apply connected_tracks (f := fun z : I × K ↦ q (max t z.1, z.2)) (u := 1)
      (fun k ↦ hq.comp ((continuous_const.max continuous_id).prodMk continuous_const))
    dsimp only
    rw [max_eq_right (show t ≤ 1 from t.property.2), hb]
    exact B.property h
  let l (t : I) := tracks q hq (min t) (continuous_const.min continuous_id) (hmin t)
  let r (t : I) := tracks q hq (max t) (continuous_const.max continuous_id) (hmax t)
  have h0 : l 0 = A := by
    apply eq_of_pts
    rw [show pts (l 0) = _ from pts_tracks, ← ha]
    simp only [show ∀ t : I, min 0 t = 0 from fun t ↦ min_eq_left t.property.1]
    exact Subset.antisymm (range_subset_iff.mpr fun p ↦ mem_range_self p.2)
      (range_subset_iff.mpr fun k ↦ mem_range_self ((0 : I), k))
  have h1 : r 1 = B := by
    apply eq_of_pts
    rw [show pts (r 1) = _ from pts_tracks, ← hb]
    simp only [show ∀ t : I, max 1 t = 1 from fun t ↦ max_eq_left t.property.2]
    exact Subset.antisymm (range_subset_iff.mpr fun p ↦ mem_range_self p.2)
      (range_subset_iff.mpr fun k ↦ mem_range_self ((0 : I), k))
  have he : l 1 = r 0 := by
    apply eq_of_pts
    rw [show pts (l 1) = _ from pts_tracks, show pts (r 0) = _ from pts_tracks]
    exact congrArg range (funext fun p ↦ by
      rw [min_eq_right (show p.1 ≤ 1 from p.1.property.2),
        max_eq_right (show 0 ≤ p.1 from p.1.property.1)])
  let p : Path A (r 0) := ⟨⟨l, continuous_tracks hq min (continuous_fst.min continuous_snd)⟩,
    h0, he⟩
  let u : Path (r 0) B := ⟨⟨r, continuous_tracks hq max (continuous_fst.max continuous_snd)⟩,
    rfl, h1⟩
  refine ⟨p.trans u, fun t ↦ ?_⟩
  have h := mem_range_self (f := ⇑(p.trans u)) t
  rw [Path.trans_range] at h
  rcases h with ⟨s, hs⟩ | ⟨s, hs⟩
  · rw [← hs]
    exact ⟨min s, show pts (l s) = _ from pts_tracks⟩
  · rw [← hs]
    exact ⟨max s, show pts (r s) = _ from pts_tracks⟩

end Tracks

private theorem interpolation (hX : IsDendroid X) (T : TreeMap X) :
    ∃ m : I × T.carrier × T.carrier → T.carrier, Continuous m ∧
      (∀ a b, m (0, a, b) = a) ∧ (∀ a b, m (1, a, b) = b) ∧ ∀ t a, m (t, a, a) = a := by
  classical
  let Y := ↥T.carrier
  let L := {z : I × Y × Y | z.1 = 0} ∪ {z | z.2.1 = z.2.2}
  let R := {z : I × Y × Y | z.1 = 1}
  have hl : IsClosed L := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd.fst continuous_snd.snd)
  have hr : IsClosed R := isClosed_eq continuous_fst continuous_const
  let f (z : I × Y × Y) := if z.1 = 1 then z.2.2 else z.2.1
  have el : EqOn f (fun z ↦ z.2.1) L := by
    rintro z (h | h)
    · exact ite_eq_right (fun e ↦ zero_ne_one (Eq.trans (Eq.symm h) e))
    · change z.2.1 = z.2.2 at h
      simp only [f, h, ite_self]
  have er : EqOn f (fun z ↦ z.2.2) R := fun _ h ↦ ite_eq_left h
  have hf := (continuous_snd.fst.continuousOn.congr el).union_of_isClosed
    (continuous_snd.snd.continuousOn.congr er) hl hr
  obtain ⟨g, hg, hm, he⟩ := T.extend hX (hl.union hr)
    (continuous_subtypeVal.comp_continuousOn hf) (fun z _ ↦ (f z).property)
  let m (z) : Y := ⟨g z, hm z⟩
  have h : EqOn m f (L ∪ R) := fun _ hz ↦ Subtype.ext (he hz)
  exact ⟨m, hg.subtype_mk _,
    fun a b ↦ (h (x := (0, a, b)) (.inl (.inl rfl))).trans (el (.inl rfl)),
    fun a b ↦ (h (x := (1, a, b)) (.inr rfl)).trans (er rfl),
    fun t a ↦ (h (x := (t, a, a)) (.inl (.inr rfl))).trans (el (.inr rfl))⟩

/-- A compact correspondence with both projections surjective, of width arbitrarily
close to the Hausdorff distance. -/
private theorem matching (A B : Family X P) {η : ℝ} (hη : 0 < η) :
    ∃ K : Set (X × X), IsCompact K ∧ K.Nonempty ∧
      (range fun z : K ↦ z.val.1) = pts A ∧ (range fun z : K ↦ z.val.2) = pts B ∧
      ∀ z ∈ K, dist z.1 z.2 ≤ dist A B + η := by
  let K := (pts A ×ˢ pts B) ∩ {z | dist z.1 z.2 ≤ dist A B + η}
  have hc : IsCompact K := (A.val.isCompact.prod B.val.isCompact).inter_right
    (isClosed_le (continuous_fst.dist continuous_snd) continuous_const)
  have hd : hausdorffDist (pts A) (pts B) < dist A B + η := lt_add_of_pos_right _ hη
  have hfin : hausdorffEDist (pts A) (pts B) ≠ ⊤ := edist_ne_top A.val B.val
  have ha (a) (ha : a ∈ pts A) : ∃ b, (a, b) ∈ K := by
    obtain ⟨b, hb, hab⟩ := exists_dist_lt_of_hausdorffDist_lt ha hd hfin
    exact ⟨b, ⟨ha, hb⟩, hab.le⟩
  obtain ⟨a, ha'⟩ := A.val.nonempty
  obtain ⟨b, hb⟩ := ha a ha'
  refine ⟨K, hc, ⟨_, hb⟩, ?_, ?_, fun _ h ↦ h.2⟩
  · refine Subset.antisymm (range_subset_iff.mpr fun z ↦ z.property.1.1) ?_
    intro x hx
    obtain ⟨y, hy⟩ := ha x hx
    exact ⟨⟨_, hy⟩, rfl⟩
  · refine Subset.antisymm (range_subset_iff.mpr fun z ↦ z.property.1.2) ?_
    intro y hy
    obtain ⟨x, hx, hxy⟩ := exists_dist_lt_of_hausdorffDist_lt' hy hd hfin
    exact ⟨⟨(x, y), ⟨hx, hy⟩, hxy.le⟩, rfl⟩

private theorem small_paths_of_interpolation [CompactSpace X]
    {m : I × X × X → X} (hm : Continuous m)
    (h0 : ∀ a b, m (0, a, b) = a) (h1 : ∀ a b, m (1, a, b) = b)
    (hdiag : ∀ t a, m (t, a, a) = a) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ A B : Family X P, ∃ p : Path A B,
      dist A B < δ → ∀ t, dist (p t) A ≤ ε := by
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hm) ε hε
  refine ⟨δ / 2, half_pos hδ, fun A B ↦ ?_⟩
  obtain ⟨K, hk, hn, ha, hb, hd⟩ := matching A B (half_pos hδ)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Nonempty K := hn.to_subtype
  let q (z : I × K) := m (z.1, z.2.val)
  have hq : Continuous q := hm.comp (continuous_fst.prodMk continuous_snd.subtypeVal)
  have hqa : range (fun k ↦ q (0, k)) = pts A := by simpa only [q, h0] using ha
  have hqb : range (fun k ↦ q (1, k)) = pts B := by simpa only [q, h1] using hb
  obtain ⟨p, hp⟩ := sweep_tracks hq hqa hqb
  refine ⟨p, fun h t ↦ ?_⟩
  have close (u : I) (k : K) : dist (q (u, k)) k.val.1 ≤ ε := by
    have hd' : dist k.val.2 k.val.1 < δ := by
      rw [dist_comm]
      exact (hd _ k.property).trans_lt ((add_lt_add_left h _).trans_eq (add_halves δ))
    have hlt : dist (u, k.val) (u, k.val.1, k.val.1) < δ := by
      simpa [Prod.dist_eq, hδ] using hd'
    simpa only [hdiag] using (hu hlt).le
  obtain ⟨w, hw⟩ := hp t
  change hausdorffDist (pts (p t)) (pts A) ≤ ε
  rw [hw, ← ha]
  refine hausdorffDist_le_of_mem_dist hε.le ?_ ?_
  · rintro _ ⟨⟨u, k⟩, rfl⟩
    exact ⟨_, mem_range_self k, close _ _⟩
  · rintro _ ⟨k, rfl⟩
    exact ⟨_, mem_range_self ((0 : I), k), (dist_comm _ _).le.trans (close _ _)⟩

/-- In either hyperspace of the tree, any two members can be joined by a path,
and one can keep the whole path small when the endpoints are sufficiently close. -/
theorem small_paths (hX : IsDendroid X) (T : TreeMap X) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ A B : Family T.carrier P, ∃ p : Path A B,
      dist A B < δ → ∀ t, dist (p t) A ≤ ε := by
  have : CompactSpace T.carrier := T.tree.1.1
  obtain ⟨m, hm, h0, h1, hd⟩ := interpolation hX T
  exact small_paths_of_interpolation hm h0 h1 hd hε

end TopologyByExample.OpenProblems.Solutions.TbeOp0696

end

end _Consolidated_003

-- Source: TbeOp0718.lean
section _Consolidated_004

/-!
# Small retractions of dendroids and their consequences

J. J. Charatonik, *On an old problem of Knaster*, asks whether every dendroid
has small retractions onto trees. This is the displacement formulation of
TBE-OP-0058. A point and its image belong to the same fiber.

For Questions 2 and 3 we retain the arc hulls in the proof of TBE-OP-0058
and allow an arbitrary prescribed finite set. For the prescribed-tree
strengthening see R. Cauty, *Sur l'approximation interne des dendroïdes par des arbres*
(2007), Theorem 1. Extension into the tree gives
the approximative absolute retract property. Uniform limits of partial
composites give the coordinates of a homeomorphism onto an inverse limit of
nested finite trees. The same construction gives the displacement result
with the local chart convention for trees from the Encyclopedia of General Topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

/-- Every metric dendroid admits arbitrarily small retractions onto finite trees. -/
theorem knaster : CharatonikKnasterDendroidSmallRetractionsOntoTrees := by
  intro X _ hX ε hε
  obtain ⟨T, r, _, hT, hr, hfix, hfib⟩ := TbeOp0058.knaster X hX ε hε
  exact ⟨T, r, hT, hr, hfix, fun x ↦ hfib (r x) x (r x).val rfl (hfix (r x))⟩

/-- Every metric dendroid is an approximative absolute retract
(Charatonik and Prajs, Question 2). -/
theorem aar : CharatonikEveryDendroidIsAar := by
  intro X _ hX
  let : CompactSpace X := hX.1.1.2.1
  let : Nonempty X := hX.1.1.2.2.1.toNonempty
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Y _ e he ε hε
  obtain ⟨T, _, hd⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) hε
  let f : Y → X := Function.extend e T.map (fun _ ↦ T.root)
  have heq (x : X) : f (e x) = T.map x := he.injective.extend_apply T.map _ x
  have hf : ContinuousOn f (range e) := by
    rw [← image_univ, he.isInducing.continuousOn_image_iff, show f ∘ e = T.map from funext heq]
    exact T.map.continuous.continuousOn
  have hm : MapsTo f (range e) T.carrier := by
    rintro _ ⟨x, rfl⟩
    exact (heq x).symm ▸ T.mem x
  obtain ⟨g, hg, _, hgf⟩ := T.extend hX (isCompact_range he.continuous).isClosed hf hm
  refine ⟨g, hg, fun x ↦ ?_⟩
  rw [hgf (mem_range_self x), heq x]
  exact hd x

/-- The displacement theorem with the finite-tree convention of the
Encyclopedia of General Topology, including nondegeneracy and real charts. -/
theorem encyclopedia : EncyclopediaAndHandbook.DendroidEpsilonRetractionOntoTree := by
  intro X _ hX ε hε
  obtain ⟨x, y, hxy⟩ := hX.1.1.1.exists_pair_ne
  obtain ⟨T, hT, hd⟩ := exists_tree hX ((finite_singleton y).insert x) hε
  have hnt : Nontrivial T.carrier :=
    ⟨⟨⟨x, hT (.inl rfl)⟩, ⟨y, hT (.inr rfl)⟩, fun he ↦ hxy (congrArg Subtype.val he)⟩⟩
  exact ⟨T.carrier, fun z ↦ ⟨T.map z, T.mem z⟩, T.encyclopedia hX hnt,
    T.map.continuous.subtype_mk _, fun t ↦ Subtype.ext (T.fixes t.property), hd⟩

/-- Every dendroid is an inverse limit of nested finite trees with
retractions as bonding maps (Charatonik and Prajs, Question 3). -/
theorem inverseLimit : CharatonikDendroidInverseLimitNestedTreesRetractions := by
  intro X _ hX
  let : TopologicalSpace.MetrizableSpace X := hX.1.2
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  let : CompactSpace X := hX.1.1.2.1
  obtain ⟨D⟩ := exists_sequence hX
  have hsub (n : ℕ) : (D.tree n).carrier ⊆ (D.tree (n + 1)).carrier :=
    D.nested (Nat.le_succ n)
  refine ⟨D.Stage, fun _ ↦ inferInstance, fun n ↦ inclusion (hsub n), fun n ↦ D.bond n,
    ?_, ⟨D.homeomorph⟩⟩
  exact fun n ↦ ⟨(D.tree n).tree, IsEmbedding.inclusion _, (D.bond n).continuous,
    fun t ↦ Subtype.ext ((D.tree n).fixes t.property)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end

end _Consolidated_004

-- Source: TbeOp1972And2401.lean
section _Consolidated_005

/-!
# Resolutions of `TBE-OP-1972` and `TBE-OP-2401`

Refutes Dikranjan–Shakhmatov Question 7 (`OPIT II`, Ch. 41, Question 7, p. 390) in both the
general (`TBE-OP-1972`) and abelian (`TBE-OP-2401`) weight-`τ` forms at `τ = ℵ₀`, `n = 1` in ZFC:

1. Every normal space `X` with `CoveringDimLe n X` satisfies `CozeroCoveringDimLe n X`
   (`CoveringDimLe n (StoneCech X)`), via finite shrinking on `StoneCech X`, pullback to `X`,
   preservation of empty finite intersections of closed sets under `closure ∘ (stoneCechUnit '' ·)`
   (by Urysohn's lemma and `stoneCechExtend`), and finite swelling on `StoneCech X`.
   In particular, `Multiplicative ℝ` and `Circle` both satisfy `CozeroCoveringDimLe 1` and have
   `topWeight ≤ ℵ₀`.
2. If both `Multiplicative ℝ` and `Circle` embed as topological subgroups of a Hausdorff
   topological group `H`, then `[0, 1]²` embeds as a closed subspace of `H` (`TbeOp0460`). Since
   every Hausdorff topological group is completely regular (`IsTopologicalGroup.rightUniformSpace`),
   `stoneCechUnit : H → StoneCech H` is injective, so `stoneCechUnit ∘ f` is a closed embedding of
   `[0, 1]²` into `StoneCech H`, contradicting `CozeroCoveringDimLe 1 H`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0478
open TopologyByExample.OpenProblems.Solutions.TbeOp0460

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1972And2401

/-! ### Finite shrinking and swelling lemmas on normal spaces -/

/-- Every finite open cover of a normal space admits an open shrinking whose closures refine it. -/
private theorem finite_shrinking {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {k : ℕ} (U : Fin k → Set X) (hUopen : ∀ i, IsOpen (U i)) (hUcov : ⋃ i, U i = Set.univ) :
    ∃ W : Fin k → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, closure (W i) ⊆ U i) ∧
      ⋃ i, W i = Set.univ := by
  have hstep : ∀ r ≤ k, ∃ W : Fin k → Set X,
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i = Set.univ) ∧
      (∀ i, i.val < r → closure (W i) ⊆ U i) ∧ (∀ i, r ≤ i.val → W i = U i) := by
    intro r
    induction r with
    | zero =>
      intro _
      exact ⟨U, hUopen, hUcov, fun _ h ↦ absurd h (Nat.not_lt_zero _), fun _ _ ↦ rfl⟩
    | succ r ih =>
      intro hr
      obtain ⟨W, hWopen, hWcov, hWlt, hWge⟩ := ih (Nat.le_of_succ_le hr)
      let i₀ : Fin k := ⟨r, hr⟩
      let C : Set X := (⋃ j ∈ ({i₀}ᶜ : Set (Fin k)), W j)ᶜ
      have hCcl : IsClosed C :=
        (isOpen_biUnion fun j _ ↦ hWopen j).isClosed_compl
      have hCsub : C ⊆ U i₀ := by
        intro x hx
        have hmem : x ∈ ⋃ j, W j := hWcov.symm ▸ trivial
        obtain ⟨j, hj⟩ := mem_iUnion.1 hmem
        by_cases hji : j = i₀
        · subst hji; rwa [hWge i₀ le_rfl] at hj
        · exact False.elim (hx (mem_biUnion hji hj))
      obtain ⟨V, hVopen, hCV, hVcl⟩ := normal_exists_closure_subset hCcl (hUopen i₀) hCsub
      refine ⟨Function.update W i₀ V, ?_, ?_, ?_, ?_⟩
      · intro j
        by_cases hji : j = i₀
        · subst hji; simpa using hVopen
        · simpa [Function.update, hji] using hWopen j
      · apply eq_univ_of_forall
        intro x
        by_cases hx : x ∈ ⋃ j ∈ ({i₀}ᶜ : Set (Fin k)), W j
        · obtain ⟨j, hji, hxj⟩ := mem_iUnion₂.1 hx
          refine mem_iUnion.2 ⟨j, ?_⟩
          rw [Function.update_of_ne hji]
          exact hxj
        · refine mem_iUnion.2 ⟨i₀, ?_⟩
          simpa [Function.update] using hCV hx
      · intro j hj
        by_cases hji : j = i₀
        · subst hji; simpa [Function.update] using hVcl
        · have hjlt : j.val < r := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.1 hj) fun h ↦
            hji (Fin.ext h)
          simpa [Function.update, hji] using hWlt j hjlt
      · intro j hj
        have hji : j ≠ i₀ := fun h ↦ by subst h; exact Nat.not_succ_le_self r hj
        simpa [Function.update, hji] using hWge j (Nat.le_of_succ_le hj)
  obtain ⟨W, hWopen, hWcov, hWlt, _⟩ := hstep k le_rfl
  exact ⟨W, hWopen, fun i ↦ hWlt i i.isLt, hWcov⟩

/-- Every finite closed cover of a normal space with order at most `n + 1`, refining an open family
`U`, can be swollen to an open cover refining `U` of the same order at most `n + 1`. -/
private theorem finite_swelling {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {m n : ℕ} (K U : Fin m → Set X) (hKcl : ∀ j, IsClosed (K j)) (hUopen : ∀ j, IsOpen (U j))
    (hKU : ∀ j, K j ⊆ U j) (hKcov : ⋃ j, K j = Set.univ)
    (hKord : ∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, K j = ∅) :
    ∃ V : Fin m → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ U j) ∧ (⋃ j, V j = Set.univ) ∧
      ∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, V j = ∅ := by
  have hstep : ∀ r ≤ m, ∃ (V L : Fin m → Set X),
      (∀ j, j.val < r → IsOpen (V j) ∧ K j ⊆ V j ∧ closure (V j) ⊆ U j ∧ L j = closure (V j)) ∧
      (∀ j, r ≤ j.val → L j = K j) ∧
      (∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, L j = ∅) := by
    intro r
    induction r with
    | zero =>
      intro _
      exact ⟨U, K, fun _ h ↦ absurd h (Nat.not_lt_zero _), fun _ _ ↦ rfl, hKord⟩
    | succ r ih =>
      intro hr
      obtain ⟨V, L, hVlt, hLge, hLord⟩ := ih (Nat.le_of_succ_le hr)
      have hLcl : ∀ j, IsClosed (L j) := fun j ↦ by
        by_cases hj : j.val < r
        · rw [(hVlt j hj).2.2.2]; exact isClosed_closure
        · rw [hLge j (Nat.le_of_not_lt hj)]; exact hKcl j
      let j₀ : Fin m := ⟨r, hr⟩
      let badIdx : Finset (Finset (Fin m)) :=
        Finset.univ.filter fun I ↦ j₀ ∉ I ∧ n + 1 ≤ I.card
      let Bad : Set X := ⋃ I ∈ badIdx, ⋂ l ∈ I, L l
      have hBadcl : IsClosed Bad :=
        (Finset.finite_toSet badIdx).isClosed_biUnion fun I _ ↦
          isClosed_biInter fun l _ ↦ hLcl l
      have hKsub : K j₀ ⊆ U j₀ \ Bad := by
        intro x hx
        refine ⟨hKU j₀ hx, fun hxBad ↦ ?_⟩
        obtain ⟨I, hIbad, hxI⟩ := mem_iUnion₂.1 hxBad
        simp only [badIdx, Finset.mem_filter, Finset.mem_univ, true_and] at hIbad
        have hcard : n + 2 ≤ (insert j₀ I).card := by
          rw [Finset.card_insert_of_notMem hIbad.1]; omega
        have hxIns : x ∈ ⋂ l ∈ insert j₀ I, L l := by
          refine mem_biInter fun l hl ↦ ?_
          rcases Finset.mem_insert.1 hl with rfl | hlI
          · rw [hLge j₀ le_rfl]; exact hx
          · exact mem_iInter₂.1 hxI l hlI
        rw [hLord (insert j₀ I) hcard] at hxIns
        exact hxIns
      obtain ⟨W, hWopen, hKW, hWcl⟩ :=
        normal_exists_closure_subset (hKcl j₀) ((hUopen j₀).sdiff hBadcl) hKsub
      refine ⟨Function.update V j₀ W, Function.update L j₀ (closure W), ?_, ?_, ?_⟩
      · intro j hj
        by_cases hjj : j = j₀
        · subst hjj
          simp only [Function.update_self]
          exact ⟨hWopen, hKW, hWcl.trans sdiff_subset, trivial⟩
        · have hjlt : j.val < r := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.1 hj) fun h ↦
            hjj (Fin.ext h)
          simpa [Function.update, hjj] using hVlt j hjlt
      · intro j hj
        have hjj : j ≠ j₀ := fun h ↦ by subst h; exact Nat.not_succ_le_self r hj
        simpa [Function.update, hjj] using hLge j (Nat.le_of_succ_le hj)
      · intro I hIcard
        by_cases hj₀I : j₀ ∈ I
        · let I' := I.erase j₀
          have hI'bad : I' ∈ badIdx := by
            simp only [badIdx, Finset.mem_filter, Finset.mem_univ, true_and]
            refine ⟨Finset.notMem_erase j₀ I, ?_⟩
            have hce := Finset.card_erase_add_one hj₀I
            dsimp only [I']
            omega
          ext x
          simp only [mem_iInter, mem_empty_iff_false, iff_false]
          intro hx
          have hxW : x ∈ closure W := by
            have := hx j₀ hj₀I
            simpa [Function.update_self] using this
          have hxBad : x ∈ Bad := by
            refine mem_iUnion₂.2 ⟨I', hI'bad, mem_biInter fun l hl ↦ ?_⟩
            have hlj : l ≠ j₀ := (Finset.mem_erase.1 hl).1
            have := hx l (Finset.erase_subset j₀ I hl)
            simpa [Function.update, hlj] using this
          exact (hWcl hxW).2 hxBad
        · have hEq : (⋂ j ∈ I, Function.update L j₀ (closure W) j) = ⋂ j ∈ I, L j := by
            refine iInter₂_congr fun j hj ↦ ?_
            have hjj : j ≠ j₀ := fun h ↦ hj₀I (h ▸ hj)
            simp [Function.update, hjj]
          rw [hEq]
          exact hLord I hIcard
  obtain ⟨V, L, hVlt, _, hLord⟩ := hstep m le_rfl
  refine ⟨V, fun j ↦ (hVlt j j.isLt).1, fun j ↦ subset_closure.trans (hVlt j j.isLt).2.2.1, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hKcov.symm ▸ trivial : x ∈ ⋃ j, K j)
    exact mem_iUnion.2 ⟨j, (hVlt j j.isLt).2.1 hj⟩
  · intro I hIcard
    apply eq_empty_of_subset_empty
    rw [← hLord I hIcard]
    refine iInter₂_mono fun j _ ↦ ?_
    rw [(hVlt j j.isLt).2.2.2]
    exact subset_closure

/-! ### Stone–Čech preservation of covering dimension on normal spaces -/

/-- Two disjoint closed subsets of a normal space have disjoint closures in `StoneCech X`. -/
private theorem disjoint_closure_stoneCechUnit_of_disjoint {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hfA, hfB, hf01⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let g : X → unitInterval := fun x ↦ ⟨f x, hf01 x⟩
  have hg : Continuous g := f.continuous.subtype_mk hf01
  let G : StoneCech X → unitInterval := stoneCechExtend hg
  have hGcont : Continuous G := continuous_stoneCechExtend hg
  have hGA : closure (stoneCechUnit '' A) ⊆ G ⁻¹' {(0 : unitInterval)} := by
    refine (isClosed_singleton.preimage hGcont).closure_subset_iff.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, G]
    have hEq : stoneCechExtend hg (stoneCechUnit x) = g x :=
      congrFun (stoneCechExtend_extends hg) x
    rw [hEq]
    exact Subtype.ext (hfA hx)
  have hGB : closure (stoneCechUnit '' B) ⊆ G ⁻¹' {(1 : unitInterval)} := by
    refine (isClosed_singleton.preimage hGcont).closure_subset_iff.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, G]
    have hEq : stoneCechExtend hg (stoneCechUnit x) = g x :=
      congrFun (stoneCechExtend_extends hg) x
    rw [hEq]
    exact Subtype.ext (hfB hx)
  refine disjoint_left.2 fun y hyA hyB ↦ ?_
  have h0 : G y = 0 := hGA hyA
  have h1 : G y = 1 := hGB hyB
  exact zero_ne_one (congrArg Subtype.val (h0.symm.trans h1))

/-- Any finite family of closed subsets of a normal space with empty intersection has empty
intersection of closures in `StoneCech X`. -/
private theorem biInter_closure_stoneCechUnit_eq_empty {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {ι : Type*} (I : Finset ι) (F : ι → Set X)
    (hFcl : ∀ i ∈ I, IsClosed (F i)) (hempty : ⋂ i ∈ I, F i = ∅) :
    ⋂ i ∈ I, closure (stoneCechUnit '' F i) = ∅ := by
  classical
  induction I using Finset.induction_on generalizing F with
  | empty =>
    simp only [Finset.notMem_empty, iInter_of_empty, iInter_univ] at hempty
    have : IsEmpty X := isEmpty_iff.2 fun x ↦ by
      have : x ∈ (univ : Set X) := trivial
      rw [hempty] at this
      exact this
    ext y
    simp only [Finset.notMem_empty, iInter_of_empty, iInter_univ, mem_univ, mem_empty_iff_false,
      iff_false]
    have hcl : closure (range (stoneCechUnit : X → StoneCech X)) = ∅ := by
      rw [range_eq_empty_iff.2 ‹IsEmpty X›, closure_empty]
    rw [denseRange_stoneCechUnit.closure_eq] at hcl
    have : y ∈ (Set.univ : Set (StoneCech X)) := trivial
    rw [hcl] at this
    exact fun _ ↦ this
  | @insert a s has ih =>
    by_cases hs : s.Nonempty
    · have hdisj : Disjoint (F a) (⋂ i ∈ s, F i) := by
        refine disjoint_left.2 fun x hxa hxs ↦ ?_
        have : x ∈ ⋂ i ∈ insert a s, F i := by
          refine mem_biInter fun i hi ↦ ?_
          rcases Finset.mem_insert.1 hi with rfl | his
          · exact hxa
          · exact mem_iInter₂.1 hxs i his
        rw [hempty] at this
        exact this
      have hFa : IsClosed (F a) := hFcl a (Finset.mem_insert_self a s)
      have hFs : IsClosed (⋂ i ∈ s, F i) :=
        isClosed_biInter fun i hi ↦ hFcl i (Finset.mem_insert_of_mem hi)
      obtain ⟨V, hVopen, hFaV, hVcl⟩ :=
        normal_exists_closure_subset hFa hFs.isOpen_compl hdisj.subset_compl_right
      have hempty' : ⋂ i ∈ s, (F i ∩ closure V) = ∅ := by
        ext x
        simp only [mem_iInter, mem_inter_iff, mem_empty_iff_false, iff_false]
        intro hx
        obtain ⟨i₀, hi₀⟩ := hs
        have hxV : x ∈ closure V := (hx i₀ hi₀).2
        have hxs : x ∈ ⋂ i ∈ s, F i := mem_biInter fun i hi ↦ (hx i hi).1
        exact hVcl hxV hxs
      have hIH := ih (fun i ↦ F i ∩ closure V)
        (fun i hi ↦ (hFcl i (Finset.mem_insert_of_mem hi)).inter isClosed_closure) hempty'
      ext y
      simp only [mem_iInter, mem_empty_iff_false, iff_false]
      intro hy
      have hya : y ∈ closure (stoneCechUnit '' F a) := hy a (Finset.mem_insert_self a s)
      have hys : y ∈ ⋂ i ∈ s, closure (stoneCechUnit '' (F i ∩ closure V)) := by
        refine mem_biInter fun i hi ↦ ?_
        have hyi : y ∈ closure (stoneCechUnit '' F i) := hy i (Finset.mem_insert_of_mem hi)
        have hFi_sub : F i ⊆ (F i ∩ closure V) ∪ (F i \ V) := fun x hx ↦ by
          by_cases hxV : x ∈ V
          · exact Or.inl ⟨hx, subset_closure hxV⟩
          · exact Or.inr ⟨hx, hxV⟩
        have hcl_sub : closure (stoneCechUnit '' F i) ⊆
            closure (stoneCechUnit '' (F i ∩ closure V)) ∪
            closure (stoneCechUnit '' (F i \ V)) := by
          rw [← closure_union, ← image_union]
          exact closure_mono (image_mono hFi_sub)
        rcases hcl_sub hyi with hy1 | hy2
        · exact hy1
        · have hdisj_i : Disjoint (F a) (F i \ V) :=
            disjoint_left.2 fun x hxa hxi ↦ hxi.2 (hFaV hxa)
          have hdisj_cl := disjoint_closure_stoneCechUnit_of_disjoint hFa
            ((hFcl i (Finset.mem_insert_of_mem hi)).sdiff hVopen) hdisj_i
          exact False.elim (disjoint_left.1 hdisj_cl hya hy2)
      rw [hIH] at hys
      exact hys
    · rw [Finset.not_nonempty_iff_eq_empty] at hs
      subst hs
      simp only [Finset.mem_insert, Finset.notMem_empty, or_false,
        iInter_iInter_eq_left] at hempty ⊢
      rw [hempty, image_empty, closure_empty]

/-- Every normal space of covering dimension at most `n` has `CozeroCoveringDimLe n` (i.e., its
Stone–Čech compactification has covering dimension at most `n`). -/
theorem cozeroCoveringDimLe_of_normal_coveringDimLe {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {n : ℕ} (hdim : CoveringDimLe n X) : CozeroCoveringDimLe n X := by
  intro k U hUopen hUcov
  obtain ⟨W, hWopen, hWcl, hWcov⟩ := finite_shrinking U hUopen hUcov
  let A : Fin k → Set X := fun i ↦ stoneCechUnit ⁻¹' W i
  have hAopen : ∀ i, IsOpen (A i) := fun i ↦ (hWopen i).preimage continuous_stoneCechUnit
  have hAcov : ⋃ i, A i = Set.univ := by
    rw [← preimage_iUnion, hWcov, preimage_univ]
  obtain ⟨m, B, hBprop, hBcov, hBord⟩ := hdim k A hAopen hAcov
  obtain ⟨B', hB'open, hB'cl, hB'cov⟩ := finite_shrinking B (fun j ↦ (hBprop j).1) hBcov
  let F : Fin m → Set X := fun j ↦ closure (B' j)
  have hFcl : ∀ j, IsClosed (F j) := fun _ ↦ isClosed_closure
  have hFsubB : ∀ j, F j ⊆ B j := hB'cl
  have hFcov : ⋃ j, F j = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hB'cov.symm ▸ trivial : x ∈ ⋃ j, B' j)
    exact mem_iUnion.2 ⟨j, subset_closure hj⟩
  choose idx hidx using fun j ↦ (hBprop j).2
  let K : Fin m → Set (StoneCech X) := fun j ↦ closure (stoneCechUnit '' F j)
  have hKcl : ∀ j, IsClosed (K j) := fun _ ↦ isClosed_closure
  have hKU : ∀ j, K j ⊆ U (idx j) := fun j ↦ by
    have hsub : stoneCechUnit '' F j ⊆ W (idx j) := by
      rintro _ ⟨x, hx, rfl⟩
      exact hidx j (hFsubB j hx)
    exact (closure_mono hsub).trans (hWcl (idx j))
  have hKcov : ⋃ j, K j = Set.univ := by
    have h1 : (⋃ j, K j) = closure (⋃ j, stoneCechUnit '' F j) :=
      (closure_iUnion_of_finite (f := fun j ↦ stoneCechUnit '' F j)).symm
    rw [h1, ← image_iUnion, hFcov, image_univ, denseRange_stoneCechUnit.closure_eq]
  have hKord : ∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, K j = ∅ := fun I hIcard ↦ by
    refine biInter_closure_stoneCechUnit_eq_empty I F (fun j _ ↦ hFcl j) ?_
    ext x
    simp only [mem_iInter, mem_empty_iff_false, iff_false]
    intro hx
    have hsub : (I : Set (Fin m)) ⊆ {j : Fin m | x ∈ B j} := fun j hj ↦ hFsubB j (hx j hj)
    have hcard : I.card ≤ {j : Fin m | x ∈ B j}.ncard := by
      have h1 := Set.ncard_le_ncard hsub (Set.toFinite _)
      simpa [Set.ncard_coe_finset] using h1
    have hle := hBord x
    omega
  obtain ⟨V, hVopen, hVU, hVcov, hVord⟩ :=
    finite_swelling K (fun j ↦ U (idx j)) hKcl (fun j ↦ hUopen (idx j)) hKU hKcov hKord
  refine ⟨m, V, fun j ↦ ⟨hVopen j, idx j, hVU j⟩, hVcov, fun y ↦ ?_⟩
  classical
  by_contra hgt
  push Not at hgt
  let I : Finset (Fin m) := Finset.univ.filter fun j ↦ y ∈ V j
  have hIcard : n + 2 ≤ I.card := by
    have hEq : (I : Set (Fin m)) = {j : Fin m | y ∈ V j} := by
      ext j; simp [I]
    have : I.card = {j : Fin m | y ∈ V j}.ncard := by
      rw [← hEq, Set.ncard_coe_finset]
    omega
  have hyI : y ∈ ⋂ j ∈ I, V j :=
    mem_biInter fun j hj ↦ (Finset.mem_filter.1 hj).2
  rw [hVord I hIcard] at hyI
  exact hyI

/-! ### Weight and Stone–Čech embedding helpers -/

private theorem topWeight_le_aleph0_of_secondCountable (X : Type) [TopologicalSpace X]
    [SecondCountableTopology X] : topWeight X ≤ ℵ₀ := by
  obtain ⟨B, hBcnt, _, hBbas⟩ := TopologicalSpace.exists_countable_basis X
  have hle : topWeight X ≤ #B := csInf_le (OrderBot.bddBelow _) ⟨B, hBbas, rfl⟩
  exact hle.trans (Cardinal.mk_le_aleph0_iff.2 hBcnt.to_subtype)

private theorem stoneCechUnit_injective_of_t2_topGroup {H : Type*} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] : Function.Injective (stoneCechUnit : H → StoneCech H) := by
  let _ : UniformSpace H := IsTopologicalGroup.rightUniformSpace H
  have _ : CompletelyRegularSpace H := inferInstance
  intro x y hxy
  by_contra hne
  obtain ⟨f, hfc, hfx, hfy⟩ :=
    CompletelyRegularSpace.completely_regular (K := {y}) (x := x) isClosed_singleton hne
  have h0 : stoneCechExtend hfc (stoneCechUnit x) = 0 :=
    (congrFun (stoneCechExtend_extends hfc) x).trans hfx
  have h1 : stoneCechExtend hfc (stoneCechUnit y) = 1 :=
    (congrFun (stoneCechExtend_extends hfc) y).trans (hfy rfl)
  rw [hxy] at h0
  exact zero_ne_one (congrArg Subtype.val (h0.symm.trans h1))

/-! ### Resolutions of `TBE-OP-1972` and `TBE-OP-2401` -/

/-- Refutation of `TBE-OP-1972`: there is no universal 1-dimensional Hausdorff topological group of
weight `ℵ₀`. -/
theorem not_dikranjanShakhmatovUniversalGroupWeightTauDimN :
    ¬ Opit2Ch38To55.DikranjanShakhmatovUniversalGroupWeightTauDimN := by
  intro h
  obtain ⟨H, _, _, _, _, hdim, _, huniv⟩ := h ℵ₀ 1 le_rfl
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : NormalSpace (Multiplicative ℝ) := inferInstanceAs (NormalSpace ℝ)
  have : SecondCountableTopology (Multiplicative ℝ) :=
    inferInstanceAs (SecondCountableTopology ℝ)
  have hRdim : CozeroCoveringDimLe 1 (Multiplicative ℝ) :=
    cozeroCoveringDimLe_of_normal_coveringDimLe realLine_coveringDimLe_one
  have hCdim : CozeroCoveringDimLe 1 Circle :=
    cozeroCoveringDimLe_of_normal_coveringDimLe circle_coveringDimLe_one
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance hRdim
    (topWeight_le_aleph0_of_secondCountable (Multiplicative ℝ))
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance hCdim
    (topWeight_le_aleph0_of_secondCountable Circle)
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  have hf' : IsClosedEmbedding (stoneCechUnit ∘ f) :=
    (continuous_stoneCechUnit.comp hf.continuous).isClosedEmbedding
      (stoneCechUnit_injective_of_t2_topGroup.comp hf.injective)
  exact not_coveringDimLe_one_of_isClosedEmbedding hf' hdim

/-- Refutation of `TBE-OP-2401`: there is no universal 1-dimensional Hausdorff abelian topological
group of weight `ℵ₀`. -/
theorem not_dikranjanShakhmatovUniversalAbelianGroupWeightTauDimN :
    ¬ Opit2Ch38To55.DikranjanShakhmatovUniversalAbelianGroupWeightTauDimN := by
  intro h
  obtain ⟨H, _, _, _, _, hdim, _, huniv⟩ := h ℵ₀ 1 le_rfl
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : NormalSpace (Multiplicative ℝ) := inferInstanceAs (NormalSpace ℝ)
  have : SecondCountableTopology (Multiplicative ℝ) :=
    inferInstanceAs (SecondCountableTopology ℝ)
  have hRdim : CozeroCoveringDimLe 1 (Multiplicative ℝ) :=
    cozeroCoveringDimLe_of_normal_coveringDimLe realLine_coveringDimLe_one
  have hCdim : CozeroCoveringDimLe 1 Circle :=
    cozeroCoveringDimLe_of_normal_coveringDimLe circle_coveringDimLe_one
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance hRdim
    (topWeight_le_aleph0_of_secondCountable (Multiplicative ℝ))
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance hCdim
    (topWeight_le_aleph0_of_secondCountable Circle)
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  have hf' : IsClosedEmbedding (stoneCechUnit ∘ f) :=
    (continuous_stoneCechUnit.comp hf.continuous).isClosedEmbedding
      (stoneCechUnit_injective_of_t2_topGroup.comp hf.injective)
  exact not_coveringDimLe_one_of_isClosedEmbedding hf' hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp1972And2401

end

end _Consolidated_005
