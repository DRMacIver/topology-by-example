/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondRecursion
public import TopologyByExample.Spaces.AlphaTwoDiamondPoints

/-!
# A countable dense subgroup

The standard unit vectors generate each Cantor row topologically.
At every new row they are represented by earlier codes, so the initial
spikes alone generate a dense subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

variable {G : Agenda} {s : State}

/-- Finite sums of the countably many initial spikes. -/
def sums (s : State) : AddSubgroup (Points s) where
  carrier := range (fun l : List (ℕ × ℕ) ↦
    (l.map fun t ↦ gen s (.inl t.1) (unit t.2)).sum)
  zero_mem' := ⟨[],rfl⟩
  add_mem' := by
    rintro _ _ ⟨l,rfl⟩ ⟨m,rfl⟩
    exact ⟨l ++ m,by simp⟩
  neg_mem' := by
    intro x hx
    rwa [neg_eq_of_add_eq_zero_left (points_boolean s x)]

theorem sums_countable (s : State) : (sums s : Set (Points s)).Countable :=
  countable_range _

theorem units_dense {H : AddSubgroup (Points s)} (hc : IsClosed (H : Set (Points s)))
    (r : R) (h : ∀ k, gen s r (unit k) ∈ H) (p : P) : gen s r p ∈ H := by
  let f : P →+ Points s :=
    { toFun := gen s r
      map_zero' := Subtype.ext (map_zero (row s.M r))
      map_add' := fun x y ↦ Subtype.ext (map_add (row s.M r) x y) }
  let a (n : ℕ) : P := ∑ i ∈ Finset.range n, p i • unit i
  have ht : Tendsto a atTop (𝓝 p) := by
    rw [tendsto_pi_nhds]
    intro j
    rw [nhds_discrete,tendsto_pure]
    filter_upwards [eventually_gt_atTop j] with n hn
    simp [a,Finset.sum_apply,unit,mul_ite,hn]
  have ht' : Tendsto (fun n ↦ f (a n)) atTop (𝓝 (gen s r p)) :=
    IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr
      (((row s.M r).continuous.tendsto p).comp ht)
  refine hc.mem_of_tendsto ht' (Eventually.of_forall fun n ↦ ?_)
  change f (a n) ∈ H
  dsimp only [a]
  rw [map_sum]
  refine H.sum_mem fun i _ ↦ ?_
  rcases bit (p i) with hz | ho
  · rw [hz, zero_smul, map_zero]
    exact H.zero_mem
  · rw [ho, one_smul]
    exact h i

theorem generated {E : Set R} {c : Code} (hc : Lives c E)
    {H : AddSubgroup (Points s)} (h : ∀ r ∈ E, ∀ p, gen s r p ∈ H) :
    point s c ∈ H := by
  induction c with
  | nil => exact H.zero_mem
  | cons z c ih =>
    obtain ⟨r,p⟩ := z
    rw [lives_cons] at hc
    exact H.add_mem (h r hc.1 p) (ih hc.2)

theorem Complete.spikes_dense (h : Complete G s) : Dense (sums s : Set (Points s)) := by
  let H := (sums s).topologicalClosure
  have hc : IsClosed (H : Set (Points s)) := (sums s).isClosed_topologicalClosure
  have h₀ (n : ℕ) (p : P) : gen s (.inl n) p ∈ H := by
    refine units_dense hc _ (fun k ↦ (sums s).le_topologicalClosure ?_) p
    exact ⟨[(n,k)],by simp⟩
  have h₁ (a : I) (p : P) : gen s (.inr a) p ∈ H := by
    induction a using (wellFounded_lt (α := I)).induction generalizing p with
    | h a ih =>
      obtain ⟨t,u,hb,hu,he⟩ := h.step a
      refine units_dense hc _ (fun k ↦ ?_) p
      obtain ⟨c,hl,hx⟩ := hu.generators k
      have hr : (.inr a : R) ∈ u.rows := by rw [hu.rows]; exact mem_insert ..
      have he' : point s c = gen s (.inr a) (unit k) :=
        Subtype.ext (he.eq_row (hl.mono hu.ext.rows) hr hx)
      rw [← he']
      refine generated hl ?_
      rw [hb.rows]
      rintro r (⟨n,rfl⟩ | ⟨b,hb,rfl⟩)
      · exact h₀ n
      · exact ih _ hb
  intro x
  obtain ⟨c,hl,hx⟩ := x.property
  change x ∈ H
  rw [← show point s c = x from Subtype.ext hx]
  refine generated hl ?_
  rintro (n | a) _
  · exact h₀ n
  · exact h₁ a

theorem Complete.separable (h : Complete G s) : TopologicalSpace.SeparableSpace (Points s) :=
  ⟨⟨_,sums_countable s,h.spikes_dense⟩⟩

end TopologyByExample.Alpha.DiamondGroup
