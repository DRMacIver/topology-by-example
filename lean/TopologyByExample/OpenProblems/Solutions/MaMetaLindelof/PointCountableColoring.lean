/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.SetTheory.Ordinal.Rank
public import Mathlib.Logic.Relation

/-!
# An `ℵ₁`-colouring separating a point-countable family from countable sets

Let `B` be a point-countable family of subsets of `X` indexed by `T` (each point lies in only
countably many `B t`) and let `Y t` be countable subsets of `X`. Then `T` can be coloured with at
most `ℵ₁` colours so that `B s` is disjoint from `Y t` whenever `s ≠ t` have the same colour.

This is a variant of a lemma of Gruenhage and Koszmider. Put an edge `t → s` when `s ≠ t` and
`B s` meets `Y t`; every vertex has countably many out-neighbours, so the set reachable from a
vertex is countable. Fix a well-order of `T`, let `ρ t` be the least root from which `t` is
reachable, and colour `t` by its position in a fixed enumeration of the vertices reachable from
`ρ t`, together with its rank for the well-founded relation "`t → s` and `ρ s < ρ t`". That rank
is a countable ordinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.MaMetaLindelof

open Set Cardinal Ordinal

universe u

namespace PointCountableColoring

variable {X T : Type u} (B Y : T → Set X)

/-- The edge relation: `Edge B Y t s` when `s ≠ t` and `B s` meets `Y t`. -/
def Edge (t s : T) : Prop := s ≠ t ∧ (B s ∩ Y t).Nonempty

/-- The vertices reachable from `r` along edges (including `r` itself). -/
def Reach (r : T) : Set T := {s | Relation.ReflTransGen (Edge B Y) r s}

variable {B Y}

/-- Each vertex has countably many out-neighbours. -/
theorem countable_edge (hBpc : ∀ x : X, {t : T | x ∈ B t}.Countable)
    (hYc : ∀ t, (Y t).Countable) (t : T) : {s | Edge B Y t s}.Countable := by
  refine ((hYc t).biUnion fun x _ => hBpc x).mono ?_
  rintro s ⟨-, x, hxs, hxt⟩
  exact mem_biUnion hxt hxs

/-- The vertices at the end of a walk of length `n` starting at `r`. -/
private def layer (r : T) : ℕ → Set T
  | 0 => {r}
  | n + 1 => ⋃ t ∈ layer r n, {s | Edge B Y t s}

private theorem countable_layer (hBpc : ∀ x : X, {t : T | x ∈ B t}.Countable)
    (hYc : ∀ t, (Y t).Countable) (r : T) : ∀ n, (layer (B := B) (Y := Y) r n).Countable
  | 0 => countable_singleton r
  | n + 1 => (countable_layer hBpc hYc r n).biUnion fun t _ => countable_edge hBpc hYc t

/-- The set of vertices reachable from a vertex is countable. -/
theorem countable_reach (hBpc : ∀ x : X, {t : T | x ∈ B t}.Countable)
    (hYc : ∀ t, (Y t).Countable) (r : T) : (Reach B Y r).Countable := by
  refine (countable_iUnion (countable_layer hBpc hYc r)).mono ?_
  intro s hs
  induction hs with
  | refl => exact mem_iUnion.2 ⟨0, rfl⟩
  | tail _ hbc ih =>
    obtain ⟨n, hn⟩ := mem_iUnion.1 ih
    exact mem_iUnion.2 ⟨n + 1, mem_biUnion hn hbc⟩

/-- The fixed well-order on `T` is well-founded. -/
theorem wellFounded_wellOrderingRel : WellFounded (WellOrderingRel : T → T → Prop) :=
  WellOrderingRel.isWellOrder.wf

/-- The least root (in the fixed well-order) from which `t` is reachable. -/
noncomputable def root (B Y : T → Set X) (t : T) : T :=
  wellFounded_wellOrderingRel.min {r | t ∈ Reach B Y r} ⟨t, Relation.ReflTransGen.refl⟩

/-- Every vertex is reachable from its root. -/
theorem mem_reach_root (t : T) : t ∈ Reach B Y (root B Y t) :=
  wellFounded_wellOrderingRel.min_mem {r | t ∈ Reach B Y r} ⟨t, Relation.ReflTransGen.refl⟩

/-- The root of `t` is minimal among the vertices from which `t` is reachable. -/
theorem not_lt_root {r t : T} (h : t ∈ Reach B Y r) : ¬ WellOrderingRel r (root B Y t) :=
  wellFounded_wellOrderingRel.not_lt_min {r | t ∈ Reach B Y r} h

/-- Along an edge `t → s` the root does not increase. -/
theorem not_root_lt_of_edge {s t : T} (h : Edge B Y t s) :
    ¬ WellOrderingRel (root B Y t) (root B Y s) :=
  not_lt_root ((mem_reach_root t).tail h)

/-- The descent relation: `s` precedes `t` when `t → s` and the root of `s` is smaller. -/
def Prec (B Y : T → Set X) (s t : T) : Prop :=
  Edge B Y t s ∧ WellOrderingRel (root B Y s) (root B Y t)

/-- The descent relation is well-founded, since the root strictly decreases. -/
theorem wellFounded_prec : WellFounded (Prec B Y) :=
  Subrelation.wf (fun h => h.2) (InvImage.wf (root B Y) wellFounded_wellOrderingRel)

/-- The rank of `t` for the descent relation. -/
noncomputable def theta (B Y : T → Set X) (t : T) : Ordinal.{u} :=
  ((wellFounded_prec (B := B) (Y := Y)).apply t).rank

/-- The descent rank of every vertex is a countable ordinal. -/
theorem card_theta_le (hBpc : ∀ x : X, {t : T | x ∈ B t}.Countable)
    (hYc : ∀ t, (Y t).Countable) (t : T) : (theta B Y t).card ≤ ℵ₀ := by
  induction t using (wellFounded_prec (B := B) (Y := Y)).induction with
  | _ t ih =>
    rw [theta, Acc.rank_eq]
    refine Ordinal.card_iSup_le ?_ fun b => ?_
    · have hc : {b | Prec B Y b t}.Countable :=
        (countable_edge hBpc hYc t).mono fun b hb => hb.1
      exact mk_le_aleph0_iff.2 hc.to_subtype
    · rw [Order.succ_eq_add_one, Ordinal.card_add_one]
      exact add_le_aleph0.2 ⟨ih b b.property, one_le_aleph0⟩

/-- The descent rank of every vertex is below `ω₁`. -/
theorem theta_lt (hBpc : ∀ x : X, {t : T | x ∈ B t}.Countable)
    (hYc : ∀ t, (Y t).Countable) (t : T) : theta B Y t < ω₁ := by
  have h := card_theta_le hBpc hYc t
  rwa [← aleph_zero, Ordinal.card_le_aleph_iff, zero_add] at h

end PointCountableColoring

open PointCountableColoring in
/-- **An `ℵ₁`-colouring for a point-countable family.** If every point of `X` lies in only
countably many of the sets `B t` and every `Y t` is countable, then `T` admits a colouring with at
most `ℵ₁` colours such that `B s` and `Y t` are disjoint whenever `s ≠ t` have the same colour. -/
theorem exists_aleph1_coloring_of_pointCountable {X T : Type u} (B Y : T → Set X)
    (hBpc : ∀ x : X, {t : T | x ∈ B t}.Countable) (hYc : ∀ t, (Y t).Countable) :
    ∃ (C : Type u) (c : T → C), #C ≤ ℵ₁ ∧
      ∀ s t, s ≠ t → c s = c t → Disjoint (B s) (Y t) := by
  have hcode : ∀ r, ∃ f : Reach B Y r → ℕ, Function.Injective f := fun r =>
    have := (countable_reach hBpc hYc r).to_subtype
    Countable.exists_injective_nat _
  choose code hcode using hcode
  let k : T → ℕ := fun t => code (root B Y t) ⟨t, mem_reach_root t⟩
  let c : T → ULift.{u} ℕ × (ω₁ : Ordinal.{u}).ToType := fun t =>
    (ULift.up (k t), Ordinal.ToType.mk ⟨theta B Y t, theta_lt hBpc hYc t⟩)
  refine ⟨_, c, ?_, fun s t hst hc => ?_⟩
  · simp only [mk_prod, mk_toType, Ordinal.card_omega, Cardinal.lift_id, mk_uLift, mk_nat,
      lift_aleph0]
    exact (mul_le_max_of_aleph0_le_right (aleph0_le_aleph 1)).trans
      (max_le aleph0_lt_aleph_one.le le_rfl)
  · rw [Prod.mk.injEq] at hc
    have hk : k s = k t := congrArg ULift.down hc.1
    have hθ : theta B Y s = theta B Y t :=
      congrArg Subtype.val (Ordinal.ToType.mk.injective hc.2)
    rw [Set.disjoint_iff_inter_eq_empty, ← Set.not_nonempty_iff_eq_empty]
    intro hne
    have he : Edge B Y t s := ⟨hst, hne⟩
    rcases trichotomous_of WellOrderingRel (root B Y s) (root B Y t) with h | h | h
    · exact (Acc.rank_lt_of_rel (wellFounded_prec.apply t) (⟨he, h⟩ : Prec B Y s t)).ne hθ
    · have key : ∀ r r' (hs : s ∈ Reach B Y r) (ht : t ∈ Reach B Y r'), r = r' →
          code r ⟨s, hs⟩ = code r' ⟨t, ht⟩ → s = t := by
        rintro r _ hs ht rfl heq
        exact congrArg Subtype.val (hcode r heq)
      exact hst (key _ _ _ _ h hk)
    · exact not_root_lt_of_edge he h

end TopologyByExample.MaMetaLindelof
