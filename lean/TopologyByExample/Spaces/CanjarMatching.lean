/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarFrame
public import TopologyByExample.Spaces.CanjarUniform
public import TopologyByExample.Spaces.CanjarRuns
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Countable dense homogeneity at P-points

Match two countable dense sets by a sequence of prefix-preserving
permutations, protecting one point on each side in every round. The
simultaneous construction of two runs retains a common large set of
columns for the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} [Countable J] {A : Set ℕ}
  {D E : Set (Power p J)}

private theorem image_eq {s : ℕ → Frame A D E} {a b : ℕ → Power p J} {T : ℕ → Set ℕ}
    (hr : ∀ n, Frame.Round n (a n) (b n) (s n) (s (n + 1)) (T n))
    {e : Power p J ≃ₜ Power p J} (he : ∀ x n, Near n ((s n).f.bij x) (e x))
    (ha : D ⊆ range a) (hb : E ⊆ range b) : e '' D = E := by
  have hm : Monotone (fun n ↦ (s n).s) := monotone_nat_of_le_succ fun n ↦ (hr n).2.1
  have perm (n) : EqOn e (s n).f.bij (s n).s := by
    intro x hx
    apply eq_of_near
    intro i
    have hs : (s n).f.bij x = (s (max n i)).f.bij x :=
      propagate (f := fun m ↦ (s m).f.bij x)
        (fun m h ↦ ((hr m).2.2.1 (hm h hx)).symm) (le_max_left _ _)
    rw [hs]
    exact (he _ _).symm.lower (le_max_right _ _)
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    obtain ⟨n, rfl⟩ := ha hx
    have h := (hr n).2.2.2.1
    rw [perm (n + 1) h]
    exact (s (n + 1)).target h
  · intro y hy
    obtain ⟨n, rfl⟩ := hb hy
    obtain ⟨x, hx, heq⟩ := (hr n).2.2.2.2
    exact ⟨x, (s (n + 1)).source hx, (perm _ hx).trans heq⟩

/-- Countable dense sets whose rows have a common pseudointersection
are equivalent by an autohomeomorphism of the power. -/
theorem matching (hp : p.toFilter ≤ cofinite) (ha : A ∈ p) (hc : D.Countable)
    (hd : Dense D) (hD : ∀ x ∈ D, Thick A x) (hc' : E.Countable)
    (he : Dense E) (hE : ∀ x ∈ E, Thick A x) :
    ∃ e : Power p J ≃ₜ Power p J, e '' D = E := by
  obtain ⟨x, -⟩ := point (p := p) (s := univ) (univ_mem (f := p.toFilter))
  have : Nonempty (Power p J) := ⟨fun _ ↦ x⟩
  obtain ⟨a, ha'⟩ := (Set.countable_iff_exists_surjective hd.nonempty).mp hc
  obtain ⟨b, hb'⟩ := (Set.countable_iff_exists_surjective he.nonempty).mp hc'
  obtain ⟨s, L, -, hl, hs⟩ := run p
    (fun n ↦ Frame.Round (A := A) (D := D) (E := E) n (a n).val (b n).val)
    Frame.init fun n f _ hf ↦ Frame.step hd he hD hE n (a n).property (b n).property f hf
  choose T ht hr using hs
  have hu (n) : Update n (A ∩ L) (s n).f (s (n + 1)).f := (hr n).1.mono
    fun _ hx ↦ ⟨hx.1, fun h ↦ disjoint_left.mp (ht n) h hx.2⟩
  obtain ⟨e, h⟩ := Motion.limit (u := fun n ↦ (s n).f) hp ha
    (inter_mem (f := p.toFilter) ha hl) hu
  refine ⟨e, image_eq hr h ?_ ?_⟩
  · intro y hy
    obtain ⟨i, hi⟩ := ha' ⟨y, hy⟩
    exact ⟨i, congrArg Subtype.val hi⟩
  · intro y hy
    obtain ⟨i, hi⟩ := hb' ⟨y, hy⟩
    exact ⟨i, congrArg Subtype.val hi⟩

/-- Every countable power of a free P-point is countable dense homogeneous. -/
theorem PPoint.cdh (h : PPoint p) (hp : p.toFilter ≤ cofinite) :
    CountableDenseHomogeneousSpace (Power p J) := by
  constructor
  intro D E hc hd hc' he
  obtain ⟨A, ha, hA⟩ := h.thick (hc.union hc')
  exact matching hp ha hc hd (fun _ hx ↦ hA _ (.inl hx)) hc' he
    (fun _ hx ↦ hA _ (.inr hx))

end TopologyByExample.Canjar
