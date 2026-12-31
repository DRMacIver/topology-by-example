/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EscapeCones.Schedule
import all TopologyByExample.OpenProblems.Resolved.ConeRecursion
import TopologyByExample.OpenProblems.Resolved.CoherentFinite

/-!
# Choosing cones from lists

For a prescribed reference point and rank, collect the entries in each
finite list with the right rank bound and the required finite agreement.
If some subset tends to the prescribed rank from below, attach a point
whose cone contains the entire collection. Otherwise a dummy point suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Order Filter Function

namespace TopologyByExample.OpenProblems.Resolved.EscapeCones

open ConeSystem ConeSystem.Recursion
open LabelledLadders
open scoped Cardinal

variable {T : Type} {B : T → T → Prop} {ρ : T → Ordinal.{0}}
  {D D' : OmegaOne → Datum T} {ξ : OmegaOne}
  {e : ℕ → Pt T} {g : ℕ → ℕ} {x : Pt T} {ε : Ordinal.{0}}

/-- The candidates at one stage. -/
@[expose] public def pool (R : Pt T → Pt T → Prop) (r : Pt T → Ordinal.{0})
    (e : ℕ → Pt T) (g : ℕ → ℕ) (x : Pt T) (ε : Ordinal.{0}) : Set (Pt T) :=
  {y | ∃ n j : ℕ, j < g n ∧ y = e j ∧ r y ≤ ε ∧ R y x ∧
    ∀ i < n, (R y (e i) ↔ R x (e i))}

private theorem attach {X : Set (Pt T)} {R : Pt T → Pt T → Prop} {r : Pt T → Ordinal.{0}}
    (hX : Cones X R r) (he : X = range e) (hx : x ∈ X) (hlt : ε + 1 < r x)
    {A : Set (Pt T)} (ha : A ⊆ pool R r e g x ε) (hr : RankLim r A ε) :
    ∃ W, Adm X R r x W (ε + 1) ∧ pool R r e g x ε ⊆ W := by
  let J := {p : ℕ × ℕ | p.2 < g p.1 ∧ r (e p.2) ≤ ε ∧ R (e p.2) x ∧
    ∀ i < p.1, (R (e p.2) (e i) ↔ R x (e i))}
  let c (p : J) := e p.val.2
  let d (p : J) := p.val.1
  have hfin (i : ℕ) : {p | d p ≤ i}.Finite := by
    have h := (finite_Iic i).biUnion fun n _ ↦ (finite_singleton n).prod (finite_Iio (g n))
    refine (h.preimage (Subtype.val_injective (p := fun p ↦ p ∈ J)).injOn).subset ?_
    exact fun p hp ↦ mem_iUnion₂.mpr ⟨p.val.1, hp, rfl, p.property.1⟩
  have hs : pool R r e g x ε ⊆ range c := by
    rintro _ ⟨n, j, hj, rfl, h⟩
    exact ⟨⟨(n, j), hj, h⟩, rfl⟩
  obtain ⟨W, hw, hl⟩ := hX.exists_adm_family hx hlt he c d hfin
    (fun p ↦ he ▸ mem_range_self p.val.2) (fun p ↦ Order.lt_succ_iff.mpr p.property.2.1)
    (fun p ↦ p.property.2.2) (ha.trans hs) hr
  exact ⟨W, hw, hs.trans hl⟩

/-- On success all sets of candidates tending in rank to `ε` are captured. -/
@[expose] public def Captured (B : T → T → Prop) (ρ : T → Ordinal.{0}) (e : ℕ → Pt T)
    (g : ℕ → ℕ) (x : Pt T) (ε : Ordinal.{0}) (ξ : OmegaOne)
    (D : OmegaOne → Datum T) (t : Datum T) : Prop :=
  x ∈ part T (Iio ξ) → ε + 1 < rank ρ D x →
    ∀ A ⊆ pool (rel B D) (rank ρ D) e g x ε, RankLim (rank ρ D) A ε →
      t.2.2 = ε + 1 ∧ A ⊆ t.2.1

/-- The ordinary cone condition together with the list requirement. -/
@[expose] public def Stage (B : T → T → Prop) (ρ : T → Ordinal.{0}) (e : ℕ → Pt T)
    (g : ℕ → ℕ) (x : Pt T) (ε : Ordinal.{0}) (ξ : OmegaOne) (D : OmegaOne → Datum T) : Prop :=
  Good B ρ (fun _ ↦ ∅) D ξ ∧
    Captured B ρ e g x ε ξ D (D ξ)

private theorem transfer (he : part T (Iio ξ) = range e)
    (h : ∀ c ∈ Iio ξ, D c = D' c) {t : Datum T}
    (ht : Captured B ρ e g x ε ξ D t) : Captured B ρ e g x ε ξ D' t := by
  intro hx hr A ha hl
  have he' (j) : e j ∈ part T (Iio ξ) := he ▸ mem_range_self j
  have h' : ∀ c ∈ Iio ξ, D' c = D c := fun c hc ↦ (h c hc).symm
  have hA : A ⊆ part T (Iio ξ) := by
    intro y hy
    obtain ⟨_, j, _, rfl, _⟩ := ha hy
    exact he' j
  refine ht hx (hr.trans_eq (rank_congr h' hx)) A ?_ (rankLim_congr h' hA hl)
  intro y hy
  obtain ⟨n, j, hj, rfl, hle, hR, hp⟩ := ha hy
  refine ⟨n, j, hj, rfl, (rank_congr h (he' j)).trans_le hle,
    (rel_congr h' (he' j) hx).mp hR, fun i hi ↦ ?_⟩
  exact (rel_congr h (he' j) (he' i)).trans ((hp i hi).trans (rel_congr h' hx (he' i)))

/-- Every stage can be completed using just the data determined by then. -/
public theorem stages (hB : Cones univ B ρ)
    (l : OmegaOne → Pt T × OmegaOne) (e : OmegaOne → ℕ → Pt T) (g : OmegaOne → ℕ → ℕ)
    (he : ∀ ξ, part T (Iio ξ) = range (e ξ)) :
    ∃ D, ∀ ξ, Stage B ρ (e ξ) (g ξ) (l ξ).1 (l ξ).2.toOrd ξ D := by
  classical
  have : Nonempty (Datum T) := ⟨(∅, ∅, 0)⟩
  apply CoherentFinite.exists_rec
  · intro ξ D D' h hD
    refine ⟨hD.1.congr h, ?_⟩
    rw [← h ξ le_rfl]
    exact transfer (he ξ) (fun c hc ↦ h c (le_of_lt hc)) hD.2
  intro ξ D h
  have hX : Cones (part T (Iio ξ)) (rel B D) (rank ρ D) :=
    cones_part (S := fun _ ↦ ∅) hB (fun c hc d hd ↦ hd.trans_lt hc) fun c hc ↦ (h c hc).1
  let x := (l ξ).1
  let ε := (l ξ).2.toOrd
  let P := pool (rel B D) (rank ρ D) (e ξ) (g ξ) x ε
  obtain ⟨y, W, μ, ha, ht⟩ : ∃ y W μ, Adm (part T (Iio ξ)) (rel B D) (rank ρ D) y W μ ∧
      Captured B ρ (e ξ) (g ξ) x ε ξ D (∅, W, μ) := by
    by_cases hr : x ∈ part T (Iio ξ) ∧ ε + 1 < rank ρ D x ∧
        ∃ A ⊆ P, RankLim (rank ρ D) A ε
    · obtain ⟨hx, hlt, A, hA, hl⟩ := hr
      obtain ⟨W, hw, hp⟩ := attach hX (he ξ) hx hlt hA hl
      exact ⟨x, W, ε + 1, hw, fun _ _ _ hs _ ↦ ⟨rfl, hs.trans hp⟩⟩
    obtain ⟨y, hy⟩ := hX.exists_adm
    exact ⟨y, ∅, 0, hy, fun hx hlt A hA hl ↦ (hr ⟨hx, hlt, A, hA, hl⟩).elim⟩
  obtain ⟨t, hgood, ht'⟩ := exists_datum_for (S := fun _ ↦ ∅) hX ha
    (fun _ _ hs ↦ (hs.1 finite_empty).elim)
  refine ⟨t, hgood, ?_⟩
  change Captured B ρ (e ξ) (g ξ) x ε ξ (update D ξ t) (update D ξ t ξ)
  rw [update_self]
  apply transfer (he ξ) (D := D) fun c hc ↦ (update_of_ne (ne_of_lt hc) _ _).symm
  unfold Captured
  rw [ht']
  exact ht

end TopologyByExample.OpenProblems.Resolved.EscapeCones
