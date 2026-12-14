/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWLabelCover
public import TopologyByExample.Theorems.CWRealization
public import TopologyByExample.Theorems.CWSubdivision

/-!
# The Lefschetz fixed point theorem for rationally acyclic compact CW complexes

A fixed-point-free map would move each point a uniformly positive distance.
Use a finite cover of bounded order and transfer the map to chains of tuples
of labels. In high enough degree the transfer vanishes. A trace calculation
therefore forces a nonzero diagonal entry in lower degree. Its labels come
from a small simplex in the image of the realization of the same tuple.
Local control of that realization contradicts the displacement bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.CWComplexes

namespace Lefschetz

variable {X : Type*} [MetricSpace X] {m : ℕ}

/-- Realize a tuple by a chain, apply the self-map, subdivide and read off labels.
The map in the augmentation degree is the identity. -/
private def transfer (α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n)
    (f : C(X, X)) (k : ℕ) (v : X → Fin m) : ∀ n, K (Fin m) n →ₗ[ℚ] K (Fin m) n
  | 0 => LinearMap.id
  | n + 1 => (label v n).comp (((sdSingular ℚ X n) ^ k).comp
      ((concreteMapChain ℚ f n).comp (α n)))

private theorem transfer_chain {d : ℕ} {b : Fin m → X}
    {α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n}
    (hα : ∀ w, α 0 (Finsupp.single w 1) = Finsupp.single (ContinuousMap.const _ (b (w 0))) 1)
    (hchain : ∀ n < d + 1, ∀ c, concreteBoundary ℚ X n (α (n + 1) c) = α n (del (n + 1) c))
    (f : C(X, X)) (k : ℕ) (v : X → Fin m) :
    ∀ n ≤ d + 1, ∀ c, del n (transfer α f k v (n + 1) c) = transfer α f k v n (del n c) := by
  rintro (_ | n) hn c
  · induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
    | single w r =>
      have he : Finsupp.single w r = r • Finsupp.single w (1 : ℚ) := by
        simp
      rw [he, map_smul, map_smul, map_smul, map_smul]
      congr 1
      simp only [transfer, LinearMap.comp_apply, hα, concreteMapChain_single, sdSingular_zero,
        LinearMap.id_apply]
      change del 0 (label v 0 (((1 : Module.End ℚ (ConcreteChain ℚ X 0)) ^ k) _)) = _
      rw [one_pow, one_apply_eq_self, label_zero, del_single, Fin.sum_univ_one]
      simp only [Fin.val_zero, pow_zero, one_smul]
      congr 1
      exact Subsingleton.elim _ _
  · simp only [transfer, LinearMap.comp_apply, del_label]
    rw [← LinearMap.comp_apply (concreteBoundary ℚ X n), concreteBoundary_comp_sdSingular_pow,
      LinearMap.comp_apply, ← LinearMap.comp_apply (concreteBoundary ℚ X n),
      concreteBoundary_comp_mapChain, LinearMap.comp_apply, hchain n hn]

private theorem uniform_subdivision (α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n)
    (f : C(X, X)) (d : ℕ) {r : ℝ} (hr : 0 < r) :
    ∃ k : ℕ, ∀ n ≤ d + 1, ∀ w,
      ∀ t ∈ (((sdSingular ℚ X n) ^ k)
        (concreteMapChain ℚ f n (α n (Finsupp.single w 1)))).support,
      (∀ x y, dist (t x) (t y) < r) ∧
        ∃ s ∈ (α n (Finsupp.single w 1)).support, Set.range t ⊆ Set.range (f.comp s) := by
  classical
  choose N hN using fun n w ↦
    subdivision_small (concreteMapChain ℚ f n (α n (Finsupp.single w 1))) hr
  let k := (Finset.range (d + 2)).sup fun n ↦ Finset.univ.sup (N n)
  refine ⟨k, fun n hn w t ht ↦ ?_⟩
  have hle : N n w ≤ k :=
    (Finset.le_sup (f := N n) (Finset.mem_univ w)).trans
      (Finset.le_sup (f := fun i ↦ Finset.univ.sup (N i))
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)))
  obtain ⟨hd, s, hs, hts⟩ := hN n w k hle t ht
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
  exact ⟨hd, u, hu, hts⟩

/-- In the relevant degrees an output tuple has at most `d + 1` labels, and their
centres are close to the image of a single point in the realization of the input. -/
private theorem transfer_support (α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n)
    (f : C(X, X)) (v : X → Fin m) {b : Fin m → X} {d : ℕ} {δ r : ℝ}
    (hr : 0 < r)
    (hcov : ∀ n : ℕ, ∀ w : Fin (n + 1) → Fin m, StrictMono w → ∀ y : X,
      (∀ i, ∃ z, dist z y < r ∧ v z = w i) → n ≤ d ∧ ∀ i, dist (b (w i)) y < δ) :
    ∃ k : ℕ, ∀ n ≤ d + 1, ∀ w,
      ∀ u ∈ (transfer α f k v (n + 1) (Finsupp.single w 1)).support,
        n ≤ d ∧ ∃ s ∈ (α n (Finsupp.single w 1)).support, ∃ t,
          ∀ i, dist (b (u i)) (f (s t)) < δ := by
  classical
  obtain ⟨k, hk⟩ := uniform_subdivision α f d hr
  refine ⟨k, fun n hn w ↦ ?_⟩
  let S : Set (Fin (n + 1) → Fin m) := {u | n ≤ d ∧
    ∃ s ∈ (α n (Finsupp.single w 1)).support, ∃ t, ∀ i, dist (b (u i)) (f (s t)) < δ}
  suffices h : transfer α f k v (n + 1) (Finsupp.single w 1) ∈ Finsupp.supported ℚ ℚ S from
    fun _ hu ↦ (Finsupp.mem_supported ℚ _).mp h hu
  rw [transfer, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply]
  refine lift_support _ _ fun t ht ↦ (Finsupp.mem_supported ℚ _).mpr ?_
  intro u hu
  obtain ⟨hmono, hlabels⟩ := label_support v t hu
  obtain ⟨hd, s, hs, hts⟩ := hk n hn w t ht
  obtain ⟨p, hp⟩ := hts ⟨.single 0, rfl⟩
  have hall : ∀ i, ∃ z, dist z (t (.single 0)) < r ∧ v z = u i := by
    intro i
    obtain ⟨x, hx⟩ := hlabels i
    exact ⟨t x, hd x _, hx⟩
  obtain ⟨hnd, hclose⟩ := hcov n u hmono _ hall
  refine ⟨hnd, s, hs, p, fun i ↦ ?_⟩
  change dist (b (u i)) ((f.comp s) p) < δ
  rw [hp]
  exact hclose i

private theorem fixed [CompactSpace X] [CWComplexSpace X] [RationallyAcyclicSpace X] :
    FixedPointProperty X := by
  classical
  refine ⟨fun g hg ↦ ?_⟩
  let f : C(X, X) := ⟨g, hg⟩
  by_contra! hf
  obtain ⟨ε, hε, hmove, d, hc⟩ := label_cover f hf
  obtain ⟨δ, hδ, halpha⟩ := realization (X := X) (d + 1) hε
  obtain ⟨m, b, v, r, hr, hcov⟩ := hc δ hδ
  obtain ⟨α, hα, hchain, hnear⟩ := halpha (Fin m) b
  obtain ⟨k, hk⟩ := transfer_support α f v hr hcov
  have htop : ∀ c, transfer α f k v (d + 2) c = 0 := by
    intro c
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, hx, hy, zero_add]
    | single w r =>
      have he : Finsupp.single w r = r • Finsupp.single w (1 : ℚ) := by simp
      rw [he, map_smul]
      suffices hz : transfer α f k v (d + 2) (Finsupp.single w 1) = 0 by rw [hz, smul_zero]
      ext u
      rw [Finsupp.zero_apply]
      by_contra hu
      exact Nat.not_succ_le_self _ (hk _ le_rfl w u (Finsupp.mem_support_iff.mpr hu)).1
  have : PathConnectedSpace X := RationallyAcyclicSpace.pathConnected
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨n, hn, w, hw⟩ := diagonal (v x) d (transfer α f k v) (fun _ ↦ rfl)
    (transfer_chain hα hchain f k v) htop
  have hnd : n ≤ d + 1 := by omega
  obtain ⟨_, s, hs, t, hclose⟩ := hk n hnd w w (Finsupp.mem_support_iff.mpr hw)
  exact (hmove (s t)).not_gt (hnear n hnd w _ hclose s hs t)

end Lefschetz

/-- Every continuous self-map of a rationally acyclic compact CW complex has a fixed point. -/
theorem cw_compact_rationallyAcyclic_fixedPointProperty {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [CWComplexSpace X] [RationallyAcyclicSpace X] : FixedPointProperty X := by
  have := cw_compact_metrizable (X := X)
  let := TopologicalSpace.metrizableSpaceMetric X
  exact Lefschetz.fixed

end TopologyByExample.CWComplexes
