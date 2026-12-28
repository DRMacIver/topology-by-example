/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodePlain

/-!
# Observing generic points through countably many coordinates

The countable model includes a neighbourhood assignment for each positive coordinate
and countably many further assignments chosen in advance. On generic points the earlier
actual values decide whether a positive coordinate vanishes.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces.Plain

/-- A sequence of neighbourhood assignments. -/
abbrev Assign := ℕ → Pt → Set Pt

variable (s : System (cfg False))

/-- The countable part of the construction needed to test a sequence of assignments. -/
structure Probe (V : Assign) where
  /-- Model coordinates. -/
  M : Set Idx
  /-- Only countably many coordinates enter. -/
  count : M.Countable
  /-- Generic points. -/
  G : Set Pt
  /-- All free inputs are possible, even avoiding a countable set. -/
  rich : ∀ v : Idx → Value, ∀ S : Set Pt, S.Countable →
    ∃ z ∈ G, z ∉ S ∧ ∀ i ∈ M, free i z = v i
  /-- No base restrictions on generic points. -/
  clear : ∀ z ∈ G, ∀ i ∈ M, s.clear i z
  /-- The actual values visible before a stage determine its positive domain. -/
  lock : ∀ i ∈ M, ∀ U, s.rule i = .pos U → ∀ x ∈ G, ∀ z ∈ G,
    (∀ j ∈ M, j < i → s.k j x = s.k j z) → x ∈ U → z ∈ U
  /-- An assignment member holding at x is forced by actual or free values on a finite root. -/
  track : ∀ n x, x ∈ G → ∃ R : Box, R.Finite ∧ dom R ⊆ M ∧ x ∈ cell s.k R ∧
    ∃ y, x ∈ V n y ∧ ∀ z ∈ G, (∀ i t, (i, t) ∈ R →
      Pass (s.k i z) t ∨ Pass (s.raw i (free i z)) t) → z ∈ V n y

private theorem assigned (V : Assign) (ho : ∀ n x, IsOpen[s.space] (V n x))
    (hm : ∀ n x, x ∈ V n x) (a : ℕ → Pt) (ha : Injective a) :
    ∃ F : Family, s.Ready F univ ∧ (∀ i x, F.label i x = x) ∧
      (∀ n x, x ∈ F.A (b (a n)) ∧ cell s.k (F.g (b (a n)) x) ⊆ V n x) ∧
      ∀ i U, s.rule i = .pos U → F.A i = U ∧
        ∀ x ∈ U, dom (F.g i x) ⊆ Iio i ∧ cell s.k (F.g i x) ⊆ U := by
  classical
  let A (i : Idx) := match s.rule i with
    | .pos U => U
    | _ => univ
  have aux (i : Idx) (x : Pt) : ∃ R : Box, R.Finite ∧ x ∈ cell s.k R ∧ s.Safe R ∧
      (∀ n, i = b (a n) → cell s.k R ⊆ V n x) ∧
      ∀ U, s.rule i = .pos U → x ∈ U → dom R ⊆ Iio i ∧ cell s.k R ⊆ U := by
    by_cases he : ∃ n, i = b (a n)
    · obtain ⟨n, rfl⟩ := he
      obtain ⟨R, hr, _, hx, hs, h⟩ := s.refine_open id (D := univ)
        (fun _ _ _ _ => mem_univ _) (ho n x) (hm n x)
      refine ⟨R, hr, hx, hs, fun m e => ?_, fun _ e => by rw [s.base] at e; contradiction⟩
      rwa [← ha (b_inj e)]
    have hne (n : ℕ) (e : i = b (a n)) : False := he ⟨n, e⟩
    by_cases hp : ∃ U, s.rule i = .pos U ∧ x ∈ U
    · obtain ⟨U, hu, hx⟩ := hp
      have hv := s.valid i
      rw [hu] at hv
      obtain ⟨R, hr, hd, hx', hs, h⟩ := s.refine_open id (D := Iio i)
        (fun _ hj _ hk => lt_trans hk hj) hv hx
      refine ⟨R, hr, hx', hs, fun n e => (hne n e).elim, fun T ht _ => ?_⟩
      cases hu.symm.trans ht
      exact ⟨hd, h⟩
    exact ⟨∅, finite_empty, fun _ _ h => h.elim, fun _ _ h => h.elim,
      fun n e => (hne n e).elim, fun U u h => (hp ⟨U, u, h⟩).elim⟩
  choose g hg hx hs hb hp using aux
  let F : Family := ⟨A, g, fun _ => id, hg⟩
  exact ⟨F, ⟨fun _ => subset_univ _, hx, hs⟩, fun _ _ => rfl,
    fun n x => ⟨by simp [F, A, s.base], hb _ _ n rfl⟩, fun i U e =>
      ⟨by simp [F, A, e], fun x h => hp _ _ U e h⟩⟩

/-- Realize all countably many assignments on a single set of generic points. -/
theorem probe (V : Assign) (ho : ∀ n x, IsOpen[s.space] (V n x))
    (hm : ∀ n x, x ∈ V n x) (seed : Set Idx) (hs : seed.Countable) :
    ∃ d : Probe s V, seed ⊆ d.M := by
  classical
  have : Infinite Pt := by
    by_contra! h
    exact large (Set.to_countable _)
  let a := Infinite.natEmbedding Pt
  obtain ⟨F, hr, hl, hb, hp⟩ := assigned s V ho hm a a.injective
  obtain ⟨d, hd⟩ := s.scheme id F univ hr _ (hs.union (countable_range (b ∘ a)))
  let G := {z | d.Generic z ∧ b z ∉ d.M ∧ ∀ i ∈ d.C, s.clear i z}
  have force (i : Idx) (hi : i ∈ d.M) (x : Pt) (hx : x ∈ G) (hA : x ∈ F.A i) :
      ∃ y ∈ F.A i, ∀ z ∈ G, (∀ j t, (j, t) ∈ restrictBox (F.g i x) d.M →
        Pass (s.k j z) t ∨ Pass (s.raw j (free j z)) t) → z ∈ cell s.k (F.g i y) := by
    have htype := d.refl i hi x hA (by rw [hl]; exact hx.2.1) (by
      intro j t h _ u e
      have h' := ((hr.centre i x j t h).2.trans e)
      rw [no_labels] at h'
      contradiction)
    obtain ⟨y, _, hy⟩ := d.use _ htype
    refine ⟨y 0, (hy 0).1, fun z hz h => (hy 0).2 z hz.1.1 hz.1.2 ?_⟩
    exact fun j t ht => (h j t ht).imp_right fun he => ⟨hz.2.2 j (d.sub ht.2), he⟩
  refine ⟨⟨d.M, d.count.mono d.sub, G, ?_, fun z hz i hi => hz.2.2 i (d.sub hi), ?_, ?_⟩,
    subset_union_left.trans hd⟩
  · intro v S hc
    obtain ⟨z, hz, hcl, he⟩ := fresh s d.C d.count (fun i => if i ∈ d.M then v i else d.v i)
      _ (hc.union (d.count.preimage b_inj))
    exact ⟨z, ⟨⟨fun i hi => Or.inl (hcl i hi),
      fun i hi hn => (he i hi).trans (ite_eq_right hn)⟩,
      fun h => hz (Or.inr (d.sub h)), hcl⟩, fun h => hz (Or.inl h),
      fun i hi => (he i (d.sub hi)).trans (ite_eq_left hi)⟩
  · intro i hi U e x hx z hz h hU
    obtain ⟨hA, hsub⟩ := hp i U e
    obtain ⟨y, hy, hy'⟩ := force i hi x hx (hA.symm ▸ hU)
    rw [hA] at hy
    refine (hsub y hy).2 (hy' z hz ?_)
    intro j t ht
    left
    rw [← h j ht.2 ((hsub x hU).1 (mem_dom ht.1))]
    exact hr.centre i x j t ht.1
  · intro n x hx
    let i := b (a n)
    obtain ⟨y, _, hy⟩ := force i (hd (Or.inr (mem_range_self n))) x hx (hb n x).1
    refine ⟨restrictBox (F.g i x) d.M, (F.fin i x).subset (sep_subset _ _), ?_, ?_, y, ?_,
      fun z hz h => (hb n y).2 (hy z hz h)⟩
    · rintro _ ⟨_, ht, rfl⟩
      exact ht.2
    · exact fun j t h => hr.centre i x j t h.1
    · exact (hb n y).2 (hy x hx fun j t h => Or.inl (hr.centre i x j t h.1))

namespace Probe

variable {s} {V : Assign} (d : Probe s V)

/-- Earlier input agreement forces agreement at each tested coordinate. -/
theorem agree {x z : Pt} (hx : x ∈ d.G) (hz : z ∈ d.G) (i : Idx) (hi : i ∈ d.M)
    (h : ∀ j ∈ d.M, j ≤ i → free j x = free j z) : s.k i x = s.k i z := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have he (j : Idx) (hj : j ∈ d.M) (hlt : j < i) : s.k j x = s.k j z :=
      ih j hlt hj (fun k hk hk' => h k hk (hk'.trans hlt.le))
    rw [s.value i x, s.value i z, h i hi le_rfl]
    have hv := s.valid i
    cases e : s.rule i <;> rw [e] at hv
    case base y => simp [evaluate, d.clear x hx i hi y hv, d.clear z hz i hi y hv]
    case pos U =>
      have hu : x ∈ U ↔ z ∈ U :=
        ⟨d.lock i hi U e x hx z hz he, d.lock i hi U e z hz x hx (fun j hj h' => (he j hj h').symm)⟩
      by_cases hU : x ∈ U
      · simp [evaluate, hU, hu.mp hU]
      · simp [evaluate, hU, mt hu.mpr hU]
    case sep => exact hv.1.elim
    case cut => exact hv.1.elim

end Probe

end TopologyByExample.OpenProblems.Resolved.CodedSpaces.Plain
