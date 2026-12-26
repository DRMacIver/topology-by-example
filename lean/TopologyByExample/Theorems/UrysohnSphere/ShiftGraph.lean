/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.Bases
import Mathlib.Topology.DenseEmbedding
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Tactic.Choose

/-!
# Extending partial isometries with prescribed periodic points

We construct the global isometry by closing the union of a chain of partial graphs.
Finite paths can exclude unwanted points of period two. If some even iterate of x moves
a definite distance, then x is separated from every point fixed by the square. We arrange
such paths on a dense sequence and pass to the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.SphereShift

variable {X : Type*} [MetricSpace X] {ρ : ℝ} {a b : X} {Γ : Set (X × X)}

/-- A partial isometry with displacement at most ρ exchanging a and b. -/
structure Admissible (ρ : ℝ) (a b : X) (Γ : Set (X × X)) : Prop where
  /-- The two projections induce the same distances. -/
  iso : ∀ p ∈ Γ, ∀ q ∈ Γ, dist p.1 q.1 = dist p.2 q.2
  /-- The displacement bound. -/
  small : ∀ p ∈ Γ, dist p.1 p.2 ≤ ρ
  /-- The first half of the exchange. -/
  forward : (a, b) ∈ Γ
  /-- The second half of the exchange. -/
  backward : (b, a) ∈ Γ

/-- A point has been included in both projections, with a quantitative exclusion of
points fixed by the square of any extending isometry. -/
structure Witness (ρ : ℝ) (a b : X) (Γ : Set (X × X)) (x : X) : Prop where
  /-- The graph contains an edge from x. -/
  source : x ∈ Prod.fst '' Γ
  /-- The graph contains an edge to x. -/
  target : x ∈ Prod.snd '' Γ
  /-- Every fixed point of the square is separated from x. -/
  bound : ∀ f : X → X, Isometry f → (∀ p ∈ Γ, f p.1 = p.2) →
    ∀ z, f (f z) = z → min ρ (min (dist x a) (dist x b)) ≤ dist x z + dist x z

/-- A path stretching from one step before x to a sufficiently distant even
iterate provides the required exclusion. -/
theorem Witness.of_path (u : ℤ → X) (n : ℕ)
    (hu : ∀ i : ℤ, -1 ≤ i → i ≤ 2 * n → (u i, u (i + 1)) ∈ Γ)
    (hd : min ρ (min (dist (u 0) a) (dist (u 0) b)) ≤ dist (u (2 * n)) (u 0)) :
    Witness ρ a b Γ (u 0) := by
  refine ⟨⟨_, hu 0 (by omega) (by omega), rfl⟩, ⟨_, hu (-1) le_rfl (by omega), rfl⟩, ?_⟩
  intro f hf hΓ z hz
  have h (k : ℕ) (hk : k ≤ n) : dist (u (2 * k)) z = dist (u 0) z := by
    induction k with
    | zero => simp only [Nat.cast_zero, mul_zero]
    | succ k ih =>
      have h₀ : f (u (2 * k)) = u (2 * k + 1) := hΓ _ (hu _ (by omega) (by omega))
      have h₁ : f (u (2 * k + 1)) = u (2 * (k.succ : ℤ)) := by
        rw [show 2 * (k.succ : ℤ) = 2 * k + 1 + 1 by omega]
        exact hΓ _ (hu _ (by omega) (by omega))
      calc
        _ = dist (f (f (u (2 * k)))) (f (f z)) := by rw [h₀, h₁, hz]
        _ = dist (u (2 * k)) z := by rw [hf.dist_eq, hf.dist_eq]
        _ = _ := ih (by omega)
  refine hd.trans ((dist_triangle _ z _).trans ?_)
  rw [h n le_rfl, dist_comm z]

/-- The closure of an admissible graph is admissible. -/
theorem Admissible.on_closure (h : Admissible ρ a b Γ) : Admissible ρ a b (closure Γ) := by
  refine ⟨?_, ?_, subset_closure h.forward, subset_closure h.backward⟩
  · have hc : IsClosed {r : (X × X) × (X × X) |
        dist r.1.1 r.2.1 = dist r.1.2 r.2.2} :=
      isClosed_eq (continuous_fst.fst.dist continuous_snd.fst)
        (continuous_fst.snd.dist continuous_snd.snd)
    have he := closure_minimal (s := Γ ×ˢ Γ) (fun r hr ↦ h.iso _ hr.1 _ hr.2) hc
    rw [closure_prod_eq] at he
    exact fun p hp q hq ↦ he (a := (p, q)) ⟨hp, hq⟩
  · exact fun _ hp ↦ closure_minimal (s := Γ)
      (t := {p : X × X | dist p.1 p.2 ≤ ρ}) (fun p hp ↦ h.small p hp)
      (isClosed_le (continuous_fst.dist continuous_snd) continuous_const) hp

/-- A bounded partial isometry with dense domain and range extends to a surjective
isometry with the same displacement bound. The first projection of the closure is an
isometry, so its complete image contains the closure of the original domain. -/
theorem Admissible.extend [CompleteSpace X] (h : Admissible ρ a b Γ)
    (hD : Dense (Prod.fst '' Γ)) (hR : Dense (Prod.snd '' Γ)) :
    ∃ f : X → X, Isometry f ∧ Function.Surjective f ∧ (∀ x, dist x (f x) ≤ ρ) ∧
      ∀ p ∈ Γ, f p.1 = p.2 := by
  let π (p : closure Γ) := p.val.1
  have : CompleteSpace (closure Γ) := isClosed_closure.isComplete.completeSpace_coe
  have hp : Isometry π := Isometry.of_dist_eq fun p q ↦ by
    change dist p.val.1 q.val.1 = dist p.val q.val
    rw [Prod.dist_eq, ← h.on_closure.iso _ p.property _ q.property, max_self]
  have hd : Function.Surjective π := by
    have hr : Dense (range π) := hD.mono (by
      rintro _ ⟨p, hp, rfl⟩
      exact ⟨⟨p, subset_closure hp⟩, rfl⟩)
    intro x
    have hx := hr x
    rwa [hp.isClosedEmbedding.isClosed_range.closure_eq] at hx
  choose lift hl using hd
  let f (x : X) := (lift x).val.2
  have hmem (x : X) : (x, f x) ∈ closure Γ := by
    have hx : (lift x).val.1 = x := hl x
    have h : ((lift x).val.1, f x) ∈ closure Γ := (lift x).property
    rwa [hx] at h
  have hf : Isometry f := Isometry.of_dist_eq fun x y ↦
    (h.on_closure.iso _ (hmem x) _ (hmem y)).symm
  have he (p) (hp : p ∈ Γ) : f p.1 = p.2 := by
    have h₁ := h.on_closure.iso _ (hmem p.1) _ (subset_closure hp)
    exact dist_eq_zero.mp (h₁.symm.trans (dist_self _))
  have hr : Dense (range f) := hR.mono (by
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨p.1, he p hp⟩)
  refine ⟨f, hf, fun y ↦ ?_, fun x ↦ h.on_closure.small _ (hmem x), he⟩
  have hy := hr y
  rwa [hf.isClosedEmbedding.isClosed_range.closure_eq] at hy

/-- The union of an increasing sequence of admissible graphs is admissible. -/
theorem Admissible.iUnion {G : ℕ → Set (X × X)} (hm : Monotone G)
    (h : ∀ n, Admissible ρ a b (G n)) : Admissible ρ a b (⋃ n, G n) := by
  refine ⟨?_, ?_, mem_iUnion.mpr ⟨0, (h 0).forward⟩, mem_iUnion.mpr ⟨0, (h 0).backward⟩⟩
  · intro p hp q hq
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    obtain ⟨j, hj⟩ := mem_iUnion.mp hq
    exact (h (max i j)).iso _ (hm (le_max_left i j) hi) _ (hm (le_max_right i j) hj)
  · intro p hp
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    exact (h i).small _ hi

/-- Closing a chain which can provide a witness for each next point gives an isometry
whose square fixes exactly the exchanged pair. -/
theorem exists_of_witnesses [CompleteSpace X] [SeparableSpace X]
    (hρ : 0 < ρ) {C : Type*} (start : C) (G : C → Set (X × X))
    (hG : ∀ c, Admissible ρ a b (G c))
    (step : ∀ c x, ∃ c', G c ⊆ G c' ∧ Witness ρ a b (G c') x) :
    ∃ f : X → X, Isometry f ∧ Function.Surjective f ∧ (∀ x, dist x (f x) ≤ ρ) ∧
      f a = b ∧ f b = a ∧ ∀ z, f (f z) = z → z = a ∨ z = b := by
  have : Nonempty X := ⟨a⟩
  choose next hn using step
  let u := denseSeq X
  let c : ℕ → C := Nat.rec start (fun k q ↦ next q (u k))
  let Γ := ⋃ k, G (c k)
  have h (k) : G (c k) ⊆ G (c (k + 1)) ∧ Witness ρ a b (G (c (k + 1))) (u k) :=
    hn (c k) (u k)
  have hi (k) : G (c (k + 1)) ⊆ Γ := subset_iUnion (fun k ↦ G (c k)) (k + 1)
  have hg : Admissible ρ a b Γ := Admissible.iUnion
    (monotone_nat_of_le_succ fun k ↦ (h k).1) fun k ↦ hG _
  have hd : DenseRange u := denseRange_denseSeq X
  have hD : Dense (Prod.fst '' Γ) := hd.mono (range_subset_iff.mpr fun k ↦
    image_mono (hi k) (h k).2.source)
  have hR : Dense (Prod.snd '' Γ) := hd.mono (range_subset_iff.mpr fun k ↦
    image_mono (hi k) (h k).2.target)
  obtain ⟨f, hf, hs, hm, he⟩ := hg.extend hD hR
  refine ⟨f, hf, hs, hm, he _ hg.forward, he _ hg.backward, fun z hz ↦ ?_⟩
  have hlim : min ρ (min (dist z a) (dist z b)) ≤ dist z z + dist z z := by
    refine hd.induction_on z (p := fun x ↦ min ρ (min (dist x a) (dist x b)) ≤
      dist x z + dist x z) ?_ ?_
    · exact isClosed_le (continuous_const.min ((continuous_id.dist continuous_const).min
        (continuous_id.dist continuous_const)))
        ((continuous_id.dist continuous_const).add (continuous_id.dist continuous_const))
    · exact fun k ↦ (h k).2.bound f hf (fun p hp ↦ he p (hi k hp)) z hz
  rw [dist_self, add_zero, min_le_iff, min_le_iff] at hlim
  exact (hlim.resolve_left hρ.not_ge).imp dist_le_zero.mp dist_le_zero.mp

omit [MetricSpace X] in
/-- A map exchanging the only points fixed by its square cannot itself be a square,
even in the monoid of all maps. -/
theorem not_square_of_pair {f : X → X} (hab : a ≠ b) (ha : f a = b) (hb : f b = a)
    (hfix : ∀ z, f (f z) = z → z = a ∨ z = b) :
    ¬ ∃ g : X → X, ∀ x, g (g x) = f x := by
  rintro ⟨g, hg⟩
  have hc (x) : f (g x) = g (f x) := by rw [← hg, ← hg]
  rcases hfix (g a) (by rw [hc, hc, ha, hb]) with h | h
  · exact hab (by simpa only [h, ha] using hg a)
  · have h' : g b = b := by simpa only [h, ha] using hg a
    exact hab (by simpa only [h', hb] using (hg b).symm)

end TopologyByExample.SphereShift
