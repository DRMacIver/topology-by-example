/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.IndRelation
public import TopologyByExample.OpenProblems.Resolved.Alexandroff
public import Mathlib.SetTheory.Ordinal.Basic

/-!
# Small inductive dimension of ordered sets

For an ordered set with the topology of the upper sets we bound the small inductive dimension by
the values of a strictly increasing function with ordinal values, and from below by the length of
chains. A well-ordered set of type `α` has the points `x` as sets of dimension given by the
position of `x`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.RankInd

open IndRelation AlexandroffDim

variable {X : Type} [TopologicalSpace X] [PartialOrder X] [Topology.IsUpperSet X]

/-- An upper bound given by a strictly increasing function with finite values. -/
theorem D_of_rank {r : X → ℕ} (hr : ∀ x y, x < y → r x < r y) : ∀ (k : ℕ) {S : Set X},
    (∀ x ∈ S, r x < k) → D (k : Ordinal.{0}) S
  | 0, _, hS => D_iff.2 fun x hx ↦ (Nat.not_lt_zero _ (hS x hx)).elim
  | k + 1, S, hS => by
    refine D_iff.2 fun x hx U hU hxU ↦ ⟨Ici x, isOpen_Ici x, self_mem_Ici, Ici_subset hU hxU,
      k, by exact_mod_cast k.lt_succ_self, D_of_rank hr k ?_⟩
    rintro y ⟨⟨hy, hcl⟩, hn⟩
    obtain ⟨z, hyz, hz, hxz⟩ := mem_closure_iff.1 hcl _ (isOpen_Ici y) self_mem_Ici
    have h1 := hr y z (lt_of_le_of_ne hyz fun h ↦ hn (h ▸ hxz))
    have h2 := hS z hz
    omega

/-- The points below a point of a set belong to a boundary. -/
theorem mem_bd {S : Set X} {x y : X} (hx : x ∈ S) (hy : y ∈ S) (h : y < x) :
    y ∈ bd S (Ici x) :=
  ⟨⟨hy, mem_closure_iff.2 fun _ hO hyO ↦ ⟨x, Ici_subset hO hyO h.le, hx, self_mem_Ici⟩⟩, h.not_ge⟩

theorem D_boundary {β : Ordinal.{0}} {S : Set X} (h : D β S) {x : X} (hx : x ∈ S) :
    ∃ γ < β, D γ (bd S (Ici x)) := by
  obtain ⟨V, hV, hxV, hVU, γ, hγ, hD⟩ := D_iff.1 h x hx (Ici x) (isOpen_Ici x) self_mem_Ici
  obtain rfl := hVU.antisymm (Ici_subset hV hxV)
  exact ⟨γ, hγ, hD⟩

/-- The dimension is bounded below by the length of chains. -/
theorem le_of_chain : ∀ (m : ℕ) {β : Ordinal.{0}} {S : Set X} {f : Fin m → X}, StrictMono f →
    (∀ i, f i ∈ S) → D β S → (m : Ordinal.{0}) ≤ β
  | 0, _, _, _, _, _, _ => by simp
  | m + 1, β, S, f, hf, hS, h => by
    obtain ⟨γ, hγ, hD⟩ := D_boundary h (hS (Fin.last m))
    have := le_of_chain m (f := fun i ↦ f i.castSucc) (fun i j hij ↦ hf (by simpa using hij))
      (fun i ↦ mem_bd (hS _) (hS _) (hf (Fin.castSucc_lt_last i))) hD
    rw [Nat.cast_add_one, ← Order.succ_eq_add_one, Order.succ_le_iff]
    exact this.trans_lt hγ

/-! ### Well-ordered sets -/

variable {C : Type} [TopologicalSpace C] [LinearOrder C] [Topology.IsUpperSet C]

omit [Topology.IsUpperSet C] in
theorem bd_Ici_subset (S : Set C) (x : C) : bd S (Ici x) ⊆ Iio x := fun _ h ↦ not_le.1 h.2

theorem D_Iio {r : C → Ordinal.{0}} (hr : StrictMono r) : ∀ (β : Ordinal.{0}) {a : C},
    r a ≤ β → D β (Iio a) := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro a ha
    exact D_iff.2 fun x hx U hU hxU ↦ ⟨Ici x, isOpen_Ici x, self_mem_Ici, Ici_subset hU hxU,
      r x, (hr hx).trans_le ha, (ih _ ((hr hx).trans_le ha) le_rfl).mono (bd_Ici_subset _ x)⟩

/-- An upper bound for the dimension at a point of a well-ordered set. -/
theorem at_univ {r : C → Ordinal.{0}} (hr : StrictMono r) (x : C) :
    At (r x + 1) x (univ : Set C) := fun U hU hxU ↦
  ⟨Ici x, isOpen_Ici x, self_mem_Ici, Ici_subset hU hxU, r x,
    by rw [← Order.succ_eq_add_one]; exact Order.lt_succ _,
    (D_Iio hr _ le_rfl).mono (bd_Ici_subset _ x)⟩

variable [WellFoundedLT C]

/-- A lower bound for the dimension of the initial segments. -/
theorem typein_le {β : Ordinal.{0}} : ∀ {S : Set C} {a : C}, Iio a ⊆ S → a ∈ S →
    D β (bd S (Ici a)) → Ordinal.typein (α := C) (· < ·) a ≤ β := by
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro S a hS ha h
    by_contra! hlt
    obtain ⟨b, hb⟩ := (Ordinal.mem_range_typein_iff (α := C) (· < ·)).2
      (hlt.trans (Ordinal.typein_lt_type (α := C) (· < ·) a))
    have hba : b < a := (Ordinal.typein_lt_typein (α := C) (· < ·)).1 (hb ▸ hlt)
    have hsub : Iio a ⊆ bd S (Ici a) := fun y hy ↦ mem_bd ha (hS hy) hy
    obtain ⟨γ, hγ, hD⟩ := D_boundary h (hsub hba)
    have := ih γ hγ (a := b) (fun y hy ↦ hsub (hy.trans hba)) (hsub hba) hD
    rw [hb] at this
    exact hγ.not_ge this

/-- A lower bound for the dimension of a well-ordered set. -/
theorem type_le {β : Ordinal.{0}} (h : D β (univ : Set C)) :
    Ordinal.type (α := C) (· < ·) ≤ β := by
  by_contra! hlt
  obtain ⟨b, hb⟩ := (Ordinal.mem_range_typein_iff (α := C) (· < ·)).2 hlt
  obtain ⟨γ, hγ, hD⟩ := D_boundary h (mem_univ b)
  have := typein_le (subset_univ _) (mem_univ b) hD
  rw [hb] at this
  exact hγ.not_ge this

end TopologyByExample.OpenProblems.Resolved.RankInd
