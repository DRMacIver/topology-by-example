/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.LocallyFinite
import Mathlib.Topology.Order.IsLUB
import Mathlib.SetTheory.Ordinal.Basic
import Mathlib.Tactic.Linarith

/-!
# A fine metric cover with finite intersecting families

Well-order the centres and take radii Rₙ strictly increasing to ε/2. Assign x to the
first centre a at distance below ε/2 and the first n with d(x,a) ≤ Rₙ. Taking weak
inequalities gives a closed cover. Enlarge each piece a little, keeping a uniform
separation gap at each level.

In a pairwise intersecting family take the least centre a, with level n. No later
centre can occur at level n or above. Even a itself cannot occur at level n+4 or
above, because the inner radius there exceeds the outer radius of the original piece.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts

namespace MetricLayers

variable {X : Type} [MetricSpace X] [LinearOrder X] {R : ℕ → ℝ} {r : ℝ}

private def core (R : ℕ → ℝ) (r : ℝ) (i : X × ℕ) : Set X :=
  {x | dist x i.1 ≤ R i.2} ∩
  (⋂ k ∈ Iio i.2, {x | R k ≤ dist x i.1}) ∩
  (⋂ b ∈ Iio i.1, {x | r ≤ dist x b})

private def region (R : ℕ → ℝ) (i : X × ℕ) : Set X :=
  interior {x | dist x i.1 ≤ R (i.2 + 1) ∧
    (∀ k : ℕ, k + 1 < i.2 → R k ≤ dist x i.1) ∧
    ∀ b < i.1, R (i.2 + 2) ≤ dist x b}

private theorem core_closed (i : X × ℕ) : IsClosed (core R r i) := by
  exact ((isClosed_le (continuous_id.dist continuous_const) continuous_const).inter
    (isClosed_biInter fun _ _ ↦
      isClosed_le continuous_const (continuous_id.dist continuous_const))).inter
    (isClosed_biInter fun _ _ ↦
      isClosed_le continuous_const (continuous_id.dist continuous_const))

private theorem core_sub (hR : StrictMono R) (hr : ∀ n, R n < r) (i : X × ℕ) :
    core R r i ⊆ region R i := by
  intro x hx
  have hu : dist x i.1 ≤ R i.2 := hx.1.1
  have hl (k : ℕ) (hk : k < i.2) : R k ≤ dist x i.1 :=
    mem_iInter₂.mp hx.1.2 k hk
  have hb (b : X) (h : b < i.1) : r ≤ dist x b := mem_iInter₂.mp hx.2 b h
  let V := ⋂ k ∈ Finset.range (i.2 - 1), {z : X | R k < dist z i.1}
  have hv : IsOpen V := isOpen_biInter_finset fun _ _ ↦
    isOpen_lt continuous_const (continuous_id.dist continuous_const)
  have hxv : x ∈ V := by
    refine mem_iInter₂.mpr fun k hk ↦ ?_
    have := Finset.mem_range.mp hk
    exact (hR (Nat.lt_succ_self k)).trans_le (hl _ (by omega))
  apply mem_interior_iff_mem_nhds.mpr
  filter_upwards [ball_mem_nhds x (sub_pos.mpr (hr (i.2 + 2))),
    (isOpen_lt (continuous_id.dist (continuous_const (y := i.1))) continuous_const).mem_nhds
      (hu.trans_lt (hR (Nat.lt_succ_self i.2))), hv.mem_nhds hxv] with z hz hz' hzv
  refine ⟨le_of_lt hz', fun k hk ↦ ?_, fun b h ↦ ?_⟩
  · exact le_of_lt (mem_iInter₂.mp hzv k (Finset.mem_range.mpr (by omega)))
  · have hd := mem_ball.mp hz
    linarith [hb b h, dist_triangle_left x b z]

private theorem cover [WellFoundedLT X] (hr : 0 < r) (ht : Tendsto R atTop (𝓝 r))
    (x : X) : ∃ i, x ∈ core R r i := by
  classical
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min {a : X | dist x a < r}
    ⟨x, by simpa using hr⟩
  have hn : ∃ n, dist x a < R n := ((tendsto_order.mp ht).1 _ ha).exists
  refine ⟨(a, Nat.find hn), ⟨(Nat.find_spec hn).le, mem_iInter₂.mpr ?_⟩,
    mem_iInter₂.mpr ?_⟩
  · exact fun k hk ↦ le_of_not_gt (Nat.find_min hn hk)
  · intro b hb
    change r ≤ dist x b
    exact le_of_not_gt fun h ↦ hmin b h hb

private theorem apart {a b x y : X} {n : ℕ} (hab : a < b)
    (hx : x ∈ region R (a, n)) (hy : y ∈ region R (b, n)) :
    R (n + 2) - R (n + 1) ≤ dist x y := by
  have hu : dist x a ≤ R (n + 1) := (interior_subset hx).1
  have hl : R (n + 2) ≤ dist y a := (interior_subset hy).2.2 _ hab
  linarith [dist_triangle_left y a x]

private theorem near {a b x y : X} {n : ℕ}
    (hx : x ∈ region R (a, n)) (hy : y ∈ region R (b, n))
    (h : dist x y < R (n + 2) - R (n + 1)) : a = b := by
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact (h.not_ge (apart hlt hx hy)).elim
  · exact heq
  · exact (h.not_ge (by rw [dist_comm]; exact apart hgt hy hx)).elim

private theorem same_level (hR : StrictMono R) (i j : X × ℕ) (he : i.2 = j.2)
    (hne : i ≠ j) : Disjoint (region R i) (region R j) := by
  obtain ⟨a, n⟩ := i
  obtain ⟨b, m⟩ := j
  change n = m at he
  subst m
  refine disjoint_left.mpr fun x hx hy ↦ hne (Prod.ext (near hx hy ?_) rfl)
  rw [dist_self]
  exact sub_pos.mpr (hR (Nat.lt_succ_self _))

private theorem local_finite (hR : StrictMono R) (n : ℕ) :
    LocallyFinite (fun i : {i : X × ℕ // i.2 = n} ↦ region R i.val) := by
  intro x
  have hg : 0 < R (n + 2) - R (n + 1) := sub_pos.mpr (hR (Nat.lt_succ_self _))
  refine ⟨ball x ((R (n + 2) - R (n + 1)) / 2), ball_mem_nhds x (half_pos hg),
    Set.Subsingleton.finite ?_⟩
  rintro ⟨⟨a, m⟩, hm⟩ ⟨y, hy, hxy⟩ ⟨⟨b, k⟩, hk⟩ ⟨z, hz, hxz⟩
  change m = n at hm
  change k = n at hk
  subst m k
  refine Subtype.ext (Prod.ext (near hy hz ?_) rfl)
  linarith [mem_ball.mp hxy, mem_ball.mp hxz, dist_triangle_right y z x]

private theorem bounded [WellFoundedLT X] (hR : StrictMono R) (s : Set (X × ℕ))
    (hp : ∀ i ∈ s, ∀ j ∈ s, (region R i ∩ region R j).Nonempty) : s.Finite := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · exact finite_empty
  obtain ⟨a, ⟨⟨b, n⟩, hi, rfl⟩, hmin⟩ := wellFounded_lt.has_min (Prod.fst '' s) (hs.image _)
  have hbound : Prod.snd '' s ⊆ Iic (n + 3) := by
    rintro _ ⟨⟨c, m⟩, hj, rfl⟩
    change m ≤ n + 3
    by_contra! h
    obtain ⟨x, hx, hy⟩ := hp _ hi _ hj
    have hu : dist x b ≤ R (n + 1) := (interior_subset hx).1
    have hbc : b ≤ c := le_of_not_gt (hmin _ (mem_image_of_mem _ hj))
    rcases hbc.eq_or_lt with rfl | hbc
    · have hl : R (n + 2) ≤ dist x b :=
        (interior_subset hy).2.1 (n + 2) (show n + 2 + 1 < m by omega)
      exact (hR (Nat.lt_succ_self (n + 1))).not_ge (hl.trans hu)
    · have hl : R (m + 2) ≤ dist x b := (interior_subset hy).2.2 _ hbc
      exact (hR (show n + 1 < m + 2 by omega)).not_ge (hl.trans hu)
  refine ((finite_Iic _).subset hbound).of_finite_image ?_
  intro i hi j hj he
  by_contra hne
  exact (hp _ hi _ hj).ne_empty (disjoint_iff_inter_eq_empty.mp (same_level hR i j he hne))

end MetricLayers

open MetricLayers

/-- Fine metric covers by discrete layers with only finite pairwise intersecting subfamilies. -/
public theorem layers (X : Type) [MetricSpace X] (ε : ℝ) (hε : 0 < ε) :
    ∃ (I : Type) (level : I → ℕ) (K O : I → Set X),
      (∀ i, IsClosed (K i)) ∧ (∀ i, IsOpen (O i)) ∧ (∀ i, K i ⊆ O i) ∧
      (∀ x : X, ∃ i, x ∈ K i) ∧
      (∀ i j, level i = level j → i ≠ j → Disjoint (O i) (O j)) ∧
      (∀ n, LocallyFinite (fun i : {i // level i = n} ↦ O i.val)) ∧
      (∀ i, ∀ x ∈ O i, ∀ y ∈ O i, dist x y < ε) ∧
      ∀ s : Set I, (∀ i ∈ s, ∀ j ∈ s, (O i ∩ O j).Nonempty) → s.Finite := by
  let : LinearOrder X := WellOrderingRel.isWellOrder.linearOrder
  have : WellFoundedLT X := (WellOrderingRel.isWellOrder (α := X)).wf
  obtain ⟨R, hR, hr, ht⟩ := exists_seq_strictMono_tendsto (ε / 2)
  refine ⟨X × ℕ, Prod.snd, core R (ε / 2), region R, core_closed, fun _ ↦ isOpen_interior,
    core_sub hR hr, cover (half_pos hε) ht, same_level hR, local_finite hR, ?_, bounded hR⟩
  intro i x hx y hy
  have h₁ : dist x i.1 ≤ R (i.2 + 1) := (interior_subset hx).1
  have h₂ : dist y i.1 ≤ R (i.2 + 1) := (interior_subset hy).1
  linarith [hr (i.2 + 1), dist_triangle_right x y i.1]

end TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts
