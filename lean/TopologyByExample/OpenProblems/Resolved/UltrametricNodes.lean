/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.Linarith

/-!
# A tree of ultrametrics on initial segments

Let `I` be a well-ordered set. A node is a pseudo-ultrametric on an initial segment `{a | a ≤ t}`
of `I`. Two nodes agree at `e` if they are defined and coincide on `{a | a ≤ e}`. The nodes form a
pseudo-ultrametric space in which the distance of `x` and `y` is the infimum of
`max (x (e, top x)) (y (e, top y))` over all `e` at which the two nodes agree. If `s : I → Y` is a
map to an ultrametric space, the restrictions of the ultrametric induced by `s` are nodes, and the
distance of two of them is the distance of the corresponding points of `Y`. So the space of nodes
contains isometric copies of all ultrametric spaces indexed by `I`. The cardinality of the space of
nodes is at most `#I` when `#I` is uncountable and `2 ^ c ≤ #I` for all `c < #I`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UltrametricNodes

variable (I : Type) [LinearOrder I]

/-- A pseudo-ultrametric on the initial segment `{a | a ≤ top}`, extended by zero. -/
@[ext] structure Node where
  /-- The last element of the initial segment. -/
  top : I
  /-- The pseudo-ultrametric. -/
  D : I → I → ℝ
  off : ∀ a b, ¬ (a ≤ top ∧ b ≤ top) → D a b = 0
  self : ∀ a, D a a = 0
  symm : ∀ a b, D a b = D b a
  tri : ∀ a b c, a ≤ top → b ≤ top → c ≤ top → D a c ≤ max (D a b) (D b c)

variable {I}

namespace Node

theorem nonneg (x : Node I) (a b : I) : 0 ≤ x.D a b := by
  by_cases h : a ≤ x.top ∧ b ≤ x.top
  · have := x.tri a b a h.1 h.2 h.1
    rwa [x.self, x.symm b a, max_self] at this
  · exact (x.off a b h).ge

/-- Two nodes agree at `e` if they are defined and equal up to `e`. -/
@[expose] def Agree (e : I) (x y : Node I) : Prop :=
  e ≤ x.top ∧ e ≤ y.top ∧ ∀ a ≤ e, ∀ b ≤ e, x.D a b = y.D a b

theorem Agree.symm {e : I} {x y : Node I} (h : Agree e x y) : Agree e y x :=
  ⟨h.2.1, h.1, fun a ha b hb ↦ (h.2.2 a ha b hb).symm⟩

theorem Agree.of_le {e d : I} {x y : Node I} (h : Agree e x y) (hd : d ≤ e) : Agree d x y :=
  ⟨hd.trans h.1, hd.trans h.2.1, fun a ha b hb ↦ h.2.2 a (ha.trans hd) b (hb.trans hd)⟩

theorem Agree.trans {e : I} {x y z : Node I} (h : Agree e x y) (h' : Agree e y z) :
    Agree e x z :=
  ⟨h.1, h'.2.1, fun a ha b hb ↦ (h.2.2 a ha b hb).trans (h'.2.2 a ha b hb)⟩

theorem agree_self (x : Node I) : Agree x.top x x := ⟨le_rfl, le_rfl, fun _ _ _ _ ↦ rfl⟩

/-- The distance of two nodes. -/
@[expose] noncomputable def gap (x y : Node I) : ℝ :=
  ⨅ e : {e // Agree e x y}, max (x.D e x.top) (y.D e y.top)

theorem gap_le {e : I} {x y : Node I} (h : Agree e x y) :
    gap x y ≤ max (x.D e x.top) (y.D e y.top) :=
  ciInf_le (f := fun e : {e // Agree e x y} ↦ max (x.D e x.top) (y.D e y.top))
    ⟨0, by rintro _ ⟨e, rfl⟩; exact le_max_of_le_left (x.nonneg _ _)⟩ ⟨e, h⟩

theorem gap_comm (x y : Node I) : gap x y = gap y x := by
  have key : ∀ u v : Node I, (∃ e, Agree e u v) → gap v u ≤ gap u v := by
    intro u v ⟨e, he⟩
    have : Nonempty {e // Agree e u v} := ⟨⟨e, he⟩⟩
    exact le_ciInf fun e ↦ (gap_le e.property.symm).trans_eq (max_comm _ _)
  by_cases h : ∃ e, Agree e x y
  · exact le_antisymm (key y x (h.imp fun _ ↦ Agree.symm)) (key x y h)
  · have : IsEmpty {e // Agree e x y} := ⟨fun e ↦ h ⟨e, e.property⟩⟩
    have : IsEmpty {e // Agree e y x} := ⟨fun e ↦ h ⟨e, e.property.symm⟩⟩
    rw [gap, gap, Real.iInf_of_isEmpty, Real.iInf_of_isEmpty]

variable [OrderBot I]

theorem agree_bot (x y : Node I) : Agree ⊥ x y := by
  refine ⟨bot_le, bot_le, fun a ha b hb ↦ ?_⟩
  rw [le_bot_iff.1 ha, le_bot_iff.1 hb, x.self, y.self]

instance (x y : Node I) : Nonempty {e // Agree e x y} := ⟨⟨⊥, agree_bot x y⟩⟩

theorem gap_self (x : Node I) : gap x x = 0 := by
  refine le_antisymm ((gap_le (agree_self x)).trans_eq ?_)
    (le_ciInf fun e ↦ le_max_of_le_left (x.nonneg _ _))
  rw [x.self, max_self]

theorem gap_nonneg (x y : Node I) : 0 ≤ gap x y :=
  le_ciInf fun _ ↦ le_max_of_le_left (x.nonneg _ _)

theorem gap_triangle (x y z : Node I) : gap x z ≤ max (gap x y) (gap y z) := by
  by_contra! hlt
  obtain ⟨⟨e, he⟩, h1⟩ := exists_lt_of_ciInf_lt ((le_max_left _ _).trans_lt hlt)
  obtain ⟨⟨d, hd⟩, h2⟩ := exists_lt_of_ciInf_lt ((le_max_right _ _).trans_lt hlt)
  obtain ⟨a1, a2⟩ := max_lt_iff.1 h1
  obtain ⟨a3, a4⟩ := max_lt_iff.1 h2
  have h3 := y.tri e y.top d he.2.1 le_rfl hd.1
  rw [y.symm y.top d] at h3
  have h4 := h3.trans_lt (max_lt a2 a3)
  rcases le_total e d with h | h
  · have h5 := z.tri e d z.top (h.trans hd.2.1) hd.2.1 le_rfl
    rw [← hd.2.2 e h d le_rfl] at h5
    exact (gap_le (he.trans (hd.of_le h))).not_gt (max_lt a1 (h5.trans_lt (max_lt h4 a4)))
  · have h5 := x.tri d e x.top (h.trans he.1) he.1 le_rfl
    rw [he.2.2 d h e le_rfl, y.symm d e] at h5
    exact (gap_le ((he.of_le h).trans hd)).not_gt (max_lt (h5.trans_lt (max_lt h4 a1)) a4)

noncomputable instance : PseudoMetricSpace (Node I) where
  dist := gap
  dist_self := gap_self
  dist_comm := gap_comm
  dist_triangle x y z := (gap_triangle x y z).trans
    (max_le_add_of_nonneg (gap_nonneg x y) (gap_nonneg y z))

theorem dist_eq (x y : Node I) : dist x y = gap x y := rfl

end Node

/-! ### Restrictions of an ultrametric -/

section Cut

variable {Y : Type} [PseudoMetricSpace Y] (hY : ∀ x y z : Y, dist x z ≤ max (dist x y) (dist y z))
  (s : I → Y)

open Classical in
/-- The pseudo-ultrametric induced by `s`, restricted to an initial segment. -/
@[expose] noncomputable def cut (t : I) : Node I where
  top := t
  D a b := if a ≤ t ∧ b ≤ t then dist (s a) (s b) else 0
  off a b h := ite_eq_right h
  self a := by split_ifs <;> simp
  symm a b := by simp only [and_comm (a := a ≤ t), dist_comm (s a)]
  tri a b c ha hb hc := by
    simp only [ha, hb, hc, and_self, ite_true]
    exact hY _ _ _

theorem cut_apply {t a b : I} (ha : a ≤ t) (hb : b ≤ t) :
    (cut hY s t).D a b = dist (s a) (s b) := ite_eq_left ⟨ha, hb⟩

theorem dist_cut_of_le [OrderBot I] {a b : I} (h : a ≤ b) :
    dist (cut hY s a) (cut hY s b) = dist (s a) (s b) := by
  rw [Node.dist_eq]
  refine le_antisymm ?_ (le_ciInf fun ⟨e, he⟩ ↦ ?_)
  · have hag : Node.Agree a (cut hY s a) (cut hY s b) := ⟨le_rfl, h, fun u hu v hv ↦ by
      rw [cut_apply hY s hu hv, cut_apply hY s (hu.trans h) (hv.trans h)]⟩
    refine (Node.gap_le hag).trans_eq ?_
    change max ((cut hY s a).D a a) ((cut hY s b).D a b) = _
    rw [Node.self, cut_apply hY s h le_rfl, max_eq_right dist_nonneg]
  · change _ ≤ max ((cut hY s a).D e a) ((cut hY s b).D e b)
    rw [cut_apply hY s (t := a) he.1 le_rfl, cut_apply hY s (t := b) he.2.1 le_rfl]
    rw [dist_comm (s e)]
    exact hY _ _ _

theorem dist_cut [OrderBot I] (a b : I) : dist (cut hY s a) (cut hY s b) = dist (s a) (s b) := by
  rcases le_total a b with h | h
  · exact dist_cut_of_le hY s h
  · rw [dist_comm, dist_cut_of_le hY s h, dist_comm]

end Cut

/-- A node is determined by its last element and a real function on a small set. -/
theorem mk_node_le {τ : Cardinal.{0}} (hτ : ℵ₀ < τ) (h2 : ∀ c < τ, 2 ^ c ≤ τ)
    (hI : #I ≤ τ) (hlow : ∀ b : I, #(Iic b) < τ) : #(Node I) ≤ τ := by
  let D (b : I) : Type := (Iic b × Iic b) → ℝ
  have hD : ∀ b, #(D b) ≤ τ := by
    intro b
    change #(_ → ℝ) ≤ τ
    rw [Cardinal.mk_arrow, Cardinal.mk_real, Cardinal.lift_id, Cardinal.lift_id,
      ← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.mk_prod]
    simp only [Cardinal.lift_id]
    exact h2 _ (Cardinal.mul_lt_of_lt hτ.le hτ (Cardinal.mul_lt_of_lt hτ.le (hlow b) (hlow b)))
  let f : Node I → Σ b, D b := fun x ↦ ⟨x.top, fun q ↦ x.D q.1 q.2⟩
  have hf : f.Injective := by
    intro x y hxy
    obtain ⟨t, R, h1, h2, h3, h4⟩ := x
    obtain ⟨t', R', h1', h2', h3', h4'⟩ := y
    obtain rfl : t = t' := congrArg Sigma.fst hxy
    have h := eq_of_heq (Sigma.mk.inj hxy).2
    refine Node.ext rfl ?_
    funext a b
    by_cases hab : a ≤ t ∧ b ≤ t
    · exact congrFun h (⟨a, hab.1⟩, ⟨b, hab.2⟩)
    · exact (h1 a b hab).trans (h1' a b hab).symm
  refine (Cardinal.mk_le_of_injective hf).trans ?_
  rw [Cardinal.mk_sigma]
  refine (Cardinal.sum_le_mk_mul_iSup _).trans ?_
  exact (mul_le_mul' hI (ciSup_le' hD)).trans (Cardinal.mul_eq_self hτ.le).le

/-- If `τ` is uncountable and `2 ^ c ≤ τ` for all `c < τ`, some pseudo-ultrametric space with at
most `τ` points contains an isometric copy of every ultrametric space with `τ` points. -/
theorem exists_universal {τ : Cardinal.{0}} (hτ : ℵ₀ < τ) (h2 : ∀ c < τ, 2 ^ c ≤ τ) :
    ∃ (I T : Type) (_ : PseudoMetricSpace T), #I = τ ∧ #T ≤ τ ∧
      (∀ x y z : T, dist x z ≤ max (dist x y) (dist y z)) ∧
      ∀ (Y : Type) [PseudoMetricSpace Y], (∀ x y z : Y, dist x z ≤ max (dist x y) (dist y z)) →
        ∀ s : I → Y, ∃ e : I → T, ∀ a b, dist (e a) (e b) = dist (s a) (s b) := by
  let I := τ.ord.ToType
  have hI : #I = τ := Cardinal.mk_ord_toType τ
  have : NoMaxOrder I := Cardinal.noMaxOrder hτ.le
  have : Nonempty I := Cardinal.mk_ne_zero_iff.1 (by
    rw [hI]
    exact (Cardinal.aleph0_pos.trans hτ).ne')
  let : OrderBot I := WellFoundedLT.toOrderBot I
  have hlow : ∀ b : I, #(Iic b) < τ := by
    intro b
    obtain ⟨c, hc⟩ := exists_gt b
    exact (Cardinal.mk_le_mk_of_subset (Iic_subset_Iio.2 hc)).trans_lt
      ((Cardinal.mk_Iio_lt c (by simp [I])).trans_eq hI)
  exact ⟨I, Node I, inferInstance, hI, mk_node_le hτ h2 hI.le hlow,
    Node.gap_triangle, fun Y _ hY s ↦ ⟨cut hY s, dist_cut hY s⟩⟩

end TopologyByExample.OpenProblems.Resolved.UltrametricNodes
