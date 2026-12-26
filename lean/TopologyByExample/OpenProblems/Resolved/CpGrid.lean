/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSquareBase
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Order.Filter.Finite
import Mathlib.Data.Set.Finite.Lattice

/-!
# Fresh samples in locally finite layers

At scale k take a bump covering subordinate to small balls and keep just the
bumps that are nonzero somewhere on F. Each sample request now has an open
set containing a nonisolated point. Well-order the requests, giving priority
to smaller n+k. In a suitable neighbourhood only finitely many earlier
requests could have used up points. This works even for uncountable layers.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpSquare

variable {X : Type} [MetricSpace X]

omit [MetricSpace X] in
private theorem samples {J : Type} (r : J → ℕ) (C : J → Set X)
    (h : ∀ j, ∃ W ⊆ C j, W.Infinite ∧
      {i | r i ≤ r j ∧ (C i ∩ W).Nonempty}.Finite) :
    ∃ f : J → X, Function.Injective f ∧ ∀ j, f j ∈ C j := by
  classical
  choose W hw hi ht using h
  let : LinearOrder J := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT J := ⟨(IsWellOrder.wf (α := J) (r := WellOrderingRel)).apply⟩
  let key (j : J) : ℕ ×ₗ J := toLex (r j, j)
  let S (j : J) := {i | key i < key j ∧ (C i ∩ W j).Nonempty}
  have hs (j : J) : (S j).Finite := by
    refine (ht j).subset fun i hx ↦ ⟨?_, hx.2⟩
    rcases Prod.Lex.lt_iff.mp hx.1 with hlt | ⟨he, _⟩
    · exact le_of_lt hlt
    · exact le_of_eq he
  have pick (j : J) (v : ∀ i, key i < key j → X) :
      ∃ y ∈ W j, ∀ i (hij : key i < key j), (C i ∩ W j).Nonempty → y ≠ v i hij := by
    have : Finite (S j) := finite_coe_iff.mpr (hs j)
    obtain ⟨y, hy, hn⟩ := (hi j).exists_notMem_finite
      (finite_range (fun i : S j ↦ v i.val i.property.1))
    exact ⟨y, hy, fun i hij hne e ↦ hn ⟨⟨i, hij, hne⟩, e.symm⟩⟩
  choose step hstep hn using pick
  have wf : WellFounded (fun i j ↦ key i < key j) := InvImage.wf key wellFounded_lt
  let f := wf.fix (C := fun _ ↦ X) step
  have he (j : J) : f j = step j (fun i _ ↦ f i) := wf.fix_eq step j
  have hmem (j : J) : f j ∈ C j := hw j (he j ▸ hstep j (fun i _ ↦ f i))
  have fresh {i j : J} (hij : key i < key j) : f j ≠ f i := by
    intro hfi
    have hj : f j ∈ W j := he j ▸ hstep j (fun i _ ↦ f i)
    exact hn j (fun i _ ↦ f i) i hij ⟨f i, hmem i, hfi ▸ hj⟩ ((he j).symm.trans hfi)
  refine ⟨f, ?_, hmem⟩
  intro i j heq
  rcases lt_trichotomy (key i) (key j) with hlt | he' | hgt
  · exact (fresh hlt heq.symm).elim
  · exact congrArg (fun z : ℕ ×ₗ J ↦ (ofLex z).2) he'
  · exact (fresh hgt heq).elim

private abbrev Slot (I : ℕ → Type) := (ℕ × (Σ k, I k)) × Bool

private theorem assign {I : ℕ → Type} (B : (k : ℕ) → I k → Set X)
    (hl : ∀ k, LocallyFinite (B k))
    (hb : ∀ k i, ∃ x : X, B k i ∈ 𝓝 x ∧ ¬ IsOpen {x}) :
    ∃ f : Slot I → X, Function.Injective f ∧
      ∀ a, f a ∈ B a.1.2.1 a.1.2.2 := by
  let r (a : Slot I) := a.1.1 + a.1.2.1
  refine samples r (fun a ↦ B a.1.2.1 a.1.2.2) ?_
  intro a
  obtain ⟨x, hx, hn⟩ := hb a.1.2.1 a.1.2.2
  choose U hu ht using fun k ↦ hl k x
  let R := Iic (r a)
  let W := B a.1.2.1 a.1.2.2 ∩ ⋂ k ∈ R, U k
  have hr : R.Finite := finite_Iic _
  have hw : W ∈ 𝓝 x := inter_mem hx ((biInter_mem hr).mpr fun k _ ↦ hu k)
  refine ⟨W, inter_subset_left, fun hfin ↦ hn (isOpen_singleton_of_finite_mem_nhds x hw hfin), ?_⟩
  let T := ⋃ n ∈ R, ⋃ k ∈ R, ⋃ b : Bool,
    (fun i : I k ↦ (((n, ⟨k, i⟩), b) : Slot I)) '' {i | (B k i ∩ U k).Nonempty}
  have hT : T.Finite := hr.biUnion fun _ _ ↦ hr.biUnion fun k _ ↦
    finite_iUnion fun _ ↦ (ht k).image _
  refine hT.subset ?_
  rintro ⟨⟨n, ⟨k, i⟩⟩, b⟩ ⟨h, y, hy, hw'⟩
  change n + k ≤ r a at h
  have hk : k ∈ R := (Nat.le_add_left k n).trans h
  have hn' : n ∈ R := (Nat.le_add_right n k).trans h
  exact mem_iUnion₂.mpr ⟨n, hn', mem_iUnion₂.mpr ⟨k, hk,
    mem_iUnion.mpr ⟨b, ⟨i, ⟨y, hy, mem_iInter₂.mp hw'.2 k hk⟩, rfl⟩⟩⟩⟩

/-- Every closed set of nonisolated points has sampling data for all precisions. -/
public theorem grid (F : Set X) (hf : IsClosed F) (hn : ∀ x ∈ F, ¬ IsOpen ({x} : Set X)) :
    ∃ I : ℕ → Type, Nonempty (Grid X F I) := by
  classical
  let ε (k : ℕ) := 1 / ((k : ℝ) + 1)
  have hε (k : ℕ) : 0 < ε k / 2 := by unfold ε; positivity
  let U (k : ℕ) (x : X) := Metric.ball x (ε k / 2)
  choose ρ hρ using fun k ↦ BumpCovering.exists_isSubordinate hf (U k)
    (fun _ ↦ Metric.isOpen_ball) (fun x _ ↦ mem_iUnion.mpr ⟨x, Metric.mem_ball_self (hε k)⟩)
  let I (k : ℕ) := {i : X // ∃ x ∈ F, ρ k i x ≠ 0}
  let B (k : ℕ) (i : I k) := Function.support (ρ k i.val)
  have hl (k : ℕ) : LocallyFinite (B k) := (ρ k).locallyFinite.comp_injective
    (Subtype.val_injective (p := fun i ↦ ∃ x ∈ F, ρ k i x ≠ 0))
  have hb (k : ℕ) (i : I k) : ∃ x : X, B k i ∈ 𝓝 x ∧ ¬ IsOpen {x} := by
    obtain ⟨x, hx, hv⟩ := i.property
    exact ⟨x, (ρ k i.val).continuous.isOpen_support.mem_nhds hv, hn _ hx⟩
  obtain ⟨f, hfi, hf'⟩ := assign B hl hb
  refine ⟨I, ⟨{
    B := B
    lf := hl
    diam := ?_
    ρ := fun k i ↦ ρ k i.val
    nonneg := fun k i ↦ (ρ k).nonneg i.val
    le_one := fun k i ↦ (ρ k).le_one i.val
    support := fun _ _ ↦ subset_rfl
    plateau := ?_
    p := fun n k i ↦ f ((n, ⟨k, i⟩), false)
    q := fun n k i ↦ f ((n, ⟨k, i⟩), true)
    hp := fun n k i ↦ hf' ((n, ⟨k, i⟩), false)
    hq := fun n k i ↦ hf' ((n, ⟨k, i⟩), true)
    fresh := fun _ _ h ↦ (Prod.mk.inj (hfi h)).1
    sep := fun _ _ _ _ _ _ h ↦ Bool.false_ne_true (Prod.mk.inj (hfi h)).2
  }⟩⟩
  · intro k i x hx y hy
    have h₁ : dist x i.val < ε k / 2 := Metric.mem_ball.mp (hρ k i.val (subset_closure hx))
    have h₂ : dist y i.val < ε k / 2 := Metric.mem_ball.mp (hρ k i.val (subset_closure hy))
    change dist x y < ε k
    linarith [dist_triangle_right x y i.val]
  · intro k x hx
    obtain ⟨i, hi⟩ := (ρ k).eventuallyEq_one' x hx
    exact ⟨⟨i, x, hx, hi.eq_of_nhds.trans_ne one_ne_zero⟩, hi⟩

end TopologyByExample.OpenProblems.Resolved.CpSquare
