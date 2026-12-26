/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Ramsey.Concentration
public import TopologyByExample.Theorems.UrysohnSphere.Ramsey.Diagonals
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Data.Finset.Union
import Mathlib.Tactic.Linarith

/-!
# Fixed points for actions of the isometry group of the Urysohn sphere

Use the finite extension property to turn any finite list of isometries, restricted
to a finite configuration, into permutations of one finite subspace. Concentration
on words in the resulting finite group equalises a uniformly continuous colouring
on a translate of the original list, up to a prescribed error. Applying this to
an orbit map gives approximate fixed points, and compactness finishes the proof.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Finset

namespace TopologyByExample.Urysohn

variable {U : Type} [MetricSpace U] {X : Type} [MetricSpace X] [CompactSpace X]

private theorem finite_permutations (hp : HasEPPA U) (F : Finset U) (K : Finset (U ≃ᵢ U)) :
    ∃ B : Finset U, ∃ hF : F ⊆ B, ∀ g : K, ∃ p : B ≃ᵢ B,
      ∀ x (hx : x ∈ F), (p ⟨x, hF hx⟩ : U) = (g.val)⁻¹ x := by
  classical
  let A := F ∪ K.biUnion fun g ↦ F.image (fun x ↦ g⁻¹ x)
  have hFA : F ⊆ A := subset_union_left
  obtain ⟨B, hAB, hB⟩ := hp A
  refine ⟨B, hFA.trans hAB, fun g ↦ ?_⟩
  obtain ⟨f, hf, hmap⟩ := hB (g.val)⁻¹
  let t : B → B := fun x ↦ ⟨f x, hmap x x.property⟩
  have ht : Isometry t := Isometry.of_dist_eq fun x y ↦ f.dist_eq x y
  let hb := Equiv.ofBijective t ⟨ht.injective, Finite.surjective_of_injective ht.injective⟩
  refine ⟨⟨hb, ht⟩, fun x hx ↦ hf x (hFA hx) ?_⟩
  exact mem_union_right _ (mem_biUnion.mpr ⟨g, g.property, mem_image_of_mem _ hx⟩)

/-- If the colour of an isometry is controlled by its values on a finite set, a suitable
left translate of any finite list has all colours close to the colour of the translator.
We index the list by its inverses to allow a left action in the application. -/
public theorem exists_almost_monochromatic (h : Sphere U) (hp : HasEPPA U)
    (f : (U ≃ᵢ U) → X) (F : Finset U) {ε δ : ℝ} (hε : 0 < ε) (hδ : 0 < δ)
    (hf : ∀ g l : U ≃ᵢ U, (∀ x ∈ F, dist (g x) (l x) < δ) → dist (f g) (f l) < ε)
    (K : Finset (U ≃ᵢ U)) :
    ∃ k : U ≃ᵢ U, ∀ g ∈ K, dist (f (k * g⁻¹)) (f k) < 4 * ε := by
  classical
  obtain ⟨B, hF, hext⟩ := finite_permutations hp F K
  choose p hperm using hext
  have : Finite (B ≃ᵢ B) :=
    Finite.of_injective (fun e : B ≃ᵢ B ↦ (e : B → B))
      (fun _ _ he ↦ IsometryEquiv.ext (congrFun he))
  obtain ⟨T, _, hT, hcover⟩ := (isCompact_univ (X := X)).finite_cover_balls hε
  have : Finite T := hT
  obtain ⟨n, hn, hword⟩ := exists_hamming_length (B ≃ᵢ B) (K × T) hδ
  obtain ⟨k, hk, hshift⟩ := exists_twisted_diagonals h B hn
  let σ (g : K) : Equiv.Perm (Fin n → (B ≃ᵢ B)) := Equiv.mulRight (fun _ ↦ p g)
  obtain ⟨w, hw⟩ := hword (fun i ↦ σ i.1) (fun i ↦ {v | dist (f (k v)) i.2.val < ε})
  obtain ⟨t, ht, hwt⟩ := Set.mem_iUnion₂.mp (hcover (Set.mem_univ (f (k w))))
  change dist (f (k w)) t < ε at hwt
  refine ⟨k w, fun g hg ↦ ?_⟩
  let g' : K := ⟨g, hg⟩
  obtain ⟨v, hv, hdist⟩ := hw (g', ⟨t, ht⟩) hwt
  change dist (f (k v)) t < ε at hv
  have h₁ : dist (f (k w * g⁻¹)) (f (k (σ g' w))) < ε := by
    apply hf
    intro x hx
    have hpt := hshift w (p g') ⟨x, hF hx⟩
    rw [hperm g' x hx] at hpt
    change k (σ g' w) x = (k w * g⁻¹) x at hpt
    rwa [hpt, dist_self]
  have h₂ : dist (f (k (σ g' w))) (f (k v)) < ε := by
    apply hf
    intro x hx
    exact (hk _ _ ⟨x, hF hx⟩).trans_lt ((div_lt_iff₀ (by exact_mod_cast hn)).mpr hdist)
  linarith only [h₁, h₂, hwt, hv,
    dist_triangle4 (f (k w * g⁻¹)) (f (k (σ g' w))) (f (k v)) (f (k w)),
    dist_triangle_right (f (k v)) (f (k w)) t]

omit [CompactSpace X] in
/-- The inverse orbit map is uniformly controlled by finite configurations. -/
private theorem orbit_map_control (a : (U ≃ᵢ U) → X → X) (he : ∀ x, a 1 x = x)
    (hm : ∀ g h x, a (g * h) x = a g (a h x)) (hs : SmallAction a) (x₀ : X)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Finset U, ∃ δ : ℝ, 0 < δ ∧ ∀ g l : U ≃ᵢ U,
      (∀ x ∈ F, dist (g x) (l x) < δ) → dist (a g⁻¹ x₀) (a l⁻¹ x₀) < ε := by
  obtain ⟨F, δ, hδ, hsmall⟩ := hs ε hε
  refine ⟨F, δ, hδ, fun g l hgl ↦ ?_⟩
  have hmov (x : U) (hx : x ∈ F) : dist ((g⁻¹ * l) x) x < δ := by
    rw [← g.dist_eq, IsometryEquiv.mul_apply, IsometryEquiv.apply_inv_self, dist_comm]
    exact hgl x hx
  have hh := hsmall (g⁻¹ * l) hmov (a l⁻¹ x₀)
  rwa [hm, ← hm l, mul_inv_cancel, he] at hh

/-- Every action of the isometry group on a nonempty compact metric space in which
pointwise small isometries act uniformly near the identity has a common fixed point. -/
public theorem exists_fixed_point [Nonempty X] (h : Sphere U) (hp : HasEPPA U)
    (a : (U ≃ᵢ U) → X → X) (hc : ∀ g, Continuous (a g)) (he : ∀ x, a 1 x = x)
    (hm : ∀ g h x, a (g * h) x = a g (a h x)) (hs : SmallAction a) :
    ∃ x : X, ∀ g, a g x = x := by
  classical
  obtain ⟨x₀⟩ := ‹Nonempty X›
  let C (p : (U ≃ᵢ U) × {r : ℝ // 0 < r}) := {x : X | dist (a p.1 x) x ≤ p.2.val}
  have hC (p) : IsClosed (C p) := isClosed_le ((hc p.1).dist continuous_id) continuous_const
  have hfin (s : Finset ((U ≃ᵢ U) × {r : ℝ // 0 < r})) : (⋂ p ∈ s, C p).Nonempty := by
    by_cases hs' : s.Nonempty
    · obtain ⟨p, _, hmin⟩ := s.exists_min_image (fun p ↦ p.2.val) hs'
      have hε : 0 < p.2.val / 4 := div_pos p.2.property (by norm_num)
      obtain ⟨F, δ, hδ, hf⟩ := orbit_map_control a he hm hs x₀ hε
      obtain ⟨k, hk⟩ := exists_almost_monochromatic h hp (fun k ↦ a k⁻¹ x₀)
        F hε hδ hf (s.image Prod.fst)
      refine ⟨a k⁻¹ x₀, Set.mem_iInter₂.mpr fun q hq ↦ ?_⟩
      have hmoved := hk q.1 (mem_image_of_mem _ hq)
      rw [mul_inv_rev, inv_inv, hm] at hmoved
      exact le_trans (by linarith only [hmoved]) (hmin q hq)
    · exact ⟨x₀, Set.mem_iInter₂.mpr fun p hp' ↦ (hs' ⟨p, hp'⟩).elim⟩
  obtain ⟨x, hx⟩ := CompactSpace.iInter_nonempty hC hfin
  refine ⟨x, fun g ↦ ?_⟩
  by_contra hne
  have hpos := dist_pos.mpr hne
  have hle : dist (a g x) x ≤ dist (a g x) x / 2 :=
    Set.mem_iInter.mp hx (g, ⟨_, half_pos hpos⟩)
  exact (not_lt_of_ge hle) (half_lt_self hpos)

end TopologyByExample.Urysohn
