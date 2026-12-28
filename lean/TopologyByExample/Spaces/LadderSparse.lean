/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderThin
public import Mathlib.Order.Zorn

/-!
# Ladder systems with finite coordinate images

Take a maximal almost disjoint family among injective sequences
on which each of a prescribed list of coordinates takes only
finitely many values. These are the two combinatorial tests of
Gruenhage, *Spaces having a small diagonal*, Lemma 5.1.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.LadderSystems.Coordinates

variable {N Γ : Type} (y : ℕ → N → Γ)

/-- Each coordinate has only finitely many values on this set. -/
def Small (D : Set N) : Prop := ∀ n, (y n '' D).Finite

/-- A maximal almost disjoint family subject to the coordinate restriction. -/
theorem exists_family :
    ∃ S : Set (ℕ ↪ N), S.Pairwise (fun u v ↦ (range u ∩ range v).Finite) ∧
      (∀ u ∈ S, Small y (range u)) ∧
      ∀ D : Set N, D.Infinite → Small y D → ∃ u ∈ S, (D ∩ range u).Infinite := by
  let R (u v : ℕ ↪ N) := (range u ∩ range v).Finite
  obtain ⟨S, ⟨hp, hs⟩, hm⟩ := zorn_subset
    {S : Set (ℕ ↪ N) | S.Pairwise R ∧ ∀ u ∈ S, Small y (range u)} (by
      intro c hc hchain
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
      · rintro u ⟨A, hA, hu⟩ v ⟨B, hB, hv⟩ hne
        rcases hchain.total hA hB with hab | hba
        · exact (hc hB).1 (hab hu) hv hne
        exact (hc hA).1 hu (hba hv) hne
      rintro u ⟨A, hA, hu⟩
      exact (hc hA).2 u hu)
  refine ⟨S, hp, hs, fun D hd hD ↦ ?_⟩
  let u : ℕ ↪ N := (hd.natEmbedding D).trans (Function.Embedding.subtype _)
  have hu : range u ⊆ D := range_subset_iff.mpr fun n ↦ (hd.natEmbedding D n).property
  by_contra! he
  have ht (v) (hv : v ∈ S) : R u v := (he v hv).subset (inter_subset_inter_left _ hu)
  have hS : (insert u S).Pairwise R := by
    rintro v (rfl | hv) w (rfl | hw) hne
    · exact (hne rfl).elim
    · exact ht w hw
    · unfold R
      rw [inter_comm]
      exact ht v hv
    exact hp hv hw hne
  have huS : ∀ v ∈ insert u S, Small y (range v) := by
    rintro v (rfl | hv)
    · exact fun n ↦ (hD n).subset (image_mono hu)
    exact hs v hv
  have hm' := hm ⟨hS, huS⟩ (subset_insert _ _)
  exact infinite_range_of_injective u.injective
    ((he u (hm' (mem_insert _ _))).subset fun _ h ↦ ⟨hu h, h⟩)

/-- The tips of the chosen family. -/
abbrev Tips := (exists_family y).choose

/-- Use one sequence per tip. -/
def system : Data (Tips y) N where
  s i := i.val
  inj i := i.val.injective
  apart {i j} h := by
    have hf := (exists_family y).choose_spec.1 i.property j.property (mt Subtype.ext h)
    obtain ⟨k, hk⟩ := (hf.preimage i.val.injective.injOn).bddAbove
    exact ⟨k + 1, fun n hn he ↦ Nat.not_succ_le_self k
      (hn.trans (hk (show i.val n ∈ range i.val ∩ range j.val from ⟨mem_range_self _, he⟩)))⟩

/-- Thin to a set where a single coordinate is injective. -/
theorem thin (h : ∀ H : Set N, ¬ H.Countable → ∃ n, ¬ (y n '' H).Countable) :
    (system y).doubleNodes.Thin := by
  intro H hu
  have he : ¬ (Prod.fst '' H).Countable := by
    intro hc
    have hc' : ((Prod.fst '' H) ×ˢ (univ : Set (Fin 2))).Countable := hc.prod countable_univ
    have hs : H ⊆ (Prod.fst '' H) ×ˢ (univ : Set (Fin 2)) := fun p hp ↦
      ⟨mem_image_of_mem Prod.fst hp, mem_univ _⟩
    exact hu (Set.Countable.mono hs hc')
  obtain ⟨n, hn⟩ := h _ he
  rw [image_image] at hn
  let f (p : N × Fin 2) := y n p.1
  obtain ⟨D, hd, hi, heq⟩ :=
    (show SurjOn f H (f '' H) from Subset.rfl).exists_subset_injOn_image_eq
  refine ⟨D, hd, fun hc ↦ hn (heq ▸ hc.image f), fun i ↦ ?_⟩
  apply Set.Finite.of_finite_image _ (hi.mono inter_subset_left)
  have hf := (exists_family y).choose_spec.2.1 i.val i.property n
  refine hf.subset (image_subset_iff.mpr fun p hp ↦ ?_)
  exact mem_image_of_mem _ (((system y).mem_range_doubleNodes i _).mp hp.2)

/-- An infinite monochromatic set with finite coordinate images obstructs
a grading on the doubled system. -/
theorem not_graded (h : ∀ r : N → ℕ, ∃ k D, D.Infinite ∧ Small y D ∧ ∀ u ∈ D, r u = k) :
    ¬ (system y).doubleNodes.Graded := by
  rintro ⟨r, hr⟩
  obtain ⟨k, D, hd, hD, hk⟩ := h fun u ↦ r (u, 0)
  obtain ⟨u, hu, hU⟩ := (exists_family y).choose_spec.2.2 D hd hD
  let i : Tips y := ⟨u, hu⟩
  obtain ⟨m, hm⟩ := hr i (k + 1)
  refine hU ((((finite_Iio m).image ((system y).doubleNodes.s i)).image Prod.fst).subset ?_)
  rintro x ⟨hx, ht⟩
  obtain ⟨n, hn⟩ := ((system y).mem_range_doubleNodes i (x, 0)).mpr ht
  refine ⟨(x, 0), ⟨n, ?_, hn⟩, rfl⟩
  change n < m
  refine lt_of_not_ge fun hge ↦ ?_
  have hh := hm n hge
  rw [hn] at hh
  exact Nat.not_succ_le_self k (hh.trans_eq (hk x hx))

end TopologyByExample.LadderSystems.Coordinates
