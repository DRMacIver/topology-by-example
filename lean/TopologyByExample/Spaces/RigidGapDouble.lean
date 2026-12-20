/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidGapUniform
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces

/-!
# Two copies of a bouquet

Each homeomorphism maps a connected clopen copy onto a copy. A finite
family enumerating each orbit therefore gives a similar family on the
double, now admitting a fixed-point-free interchange.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Equiv

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A uniform finite bound on the sizes of the orbits forces a common exponent. -/
theorem torsion_of_finite_orbit_cover {ι : Type*} [Finite ι] (p : ι → X ≃ₜ X)
    (h : ∀ (g : X ≃ₜ X) x, ∃ i, g x = p i x) : TorsionHomeomorphismGroup X := by
  let := Fintype.ofFinite ι
  let N := Fintype.card ι
  constructor
  intro g
  refine ⟨N.factorial, N.factorial_pos, funext fun x ↦ ?_⟩
  have hpow (k : ℕ) : ∃ f : X ≃ₜ X, g^[k] x = f x := by
    induction k with
    | zero => exact ⟨Homeomorph.refl _, rfl⟩
    | succ k ih =>
      obtain ⟨f, hf⟩ := ih
      exact ⟨f.trans g, by rw [iterate_succ_apply', hf]; rfl⟩
  choose f hf using hpow
  choose a ha using fun k : Fin (N + 1) ↦ h (f k) x
  obtain ⟨i, j, hne, he⟩ := Fintype.exists_ne_map_eq_of_card_lt a
    (by rw [Fintype.card_fin]; exact Nat.lt_succ_self N)
  have eq : g^[i] x = g^[j] x := by rw [hf, hf, ha, ha, he]
  have rep {i j : Fin (N + 1)} (hi : i < j) (he : g^[j] x = g^[i] x) :
      g^[N.factorial] x = x := by
    obtain ⟨m, hm⟩ := Nat.dvd_factorial (show 0 < j.val - i.val by omega)
      (show j.val - i.val ≤ N by omega)
    rw [hm, iterate_mul]
    exact iterate_fixed (iterate_cancel g.injective he) _
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · exact rep hlt eq.symm
  · exact rep hgt eq

private theorem restrict_to_copy [PreconnectedSpace X] {a b : X → Y}
    (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (ca : IsClopen (range a)) (cb : IsClopen (range b))
    (g : Y ≃ₜ Y) {x y : X} (he : g (a x) = b y) : ∃ f : X ≃ₜ X, f x = y := by
  have hr : g '' range a = range b := by
    have hc := (isPreconnected_range ha.continuous).image g g.continuous.continuousOn
    exact Subset.antisymm (hc.subset_isClopen cb ⟨_, ⟨_, mem_range_self x, he⟩, y, rfl⟩)
      ((isPreconnected_range hb.continuous).subset_isClopen
        ⟨g.isClosedMap _ ca.1, g.isOpenMap _ ca.2⟩
        ⟨_, ⟨y, rfl⟩, _, mem_range_self x, he⟩)
  let t := (g.image (range a)).trans (Homeomorph.setCongr hr)
  refine ⟨ha.toIsEmbedding.toHomeomorph.trans (t.trans hb.toIsEmbedding.toHomeomorph.symm), ?_⟩
  exact hb.toIsEmbedding.toHomeomorph.symm_apply_eq.mpr (Subtype.ext he)

/-- Doubling a connected space preserves the existence of a finite family of
homeomorphisms enumerating every orbit. -/
theorem selfSum_finite_orbit_cover [PreconnectedSpace X] {ι : Type*} (p : ι → X ≃ₜ X)
    (h : ∀ (g : X ≃ₜ X) x, ∃ i, g x = p i x) :
    ∃ q : ι × Bool → (X ⊕ X) ≃ₜ (X ⊕ X), ∀ (g : (X ⊕ X) ≃ₜ (X ⊕ X)) x, ∃ i, g x = q i x := by
  let q (i : ι × Bool) :=
    if i.2 then ((p i.1).sumCongr (p i.1)).trans (Homeomorph.sumComm X X)
    else (p i.1).sumCongr (p i.1)
  have move {a b : X → X ⊕ X} (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
      (ca : IsClopen (range a)) (cb : IsClopen (range b))
      (g : (X ⊕ X) ≃ₜ (X ⊕ X)) {x y : X} (he : g (a x) = b y) : ∃ i, p i x = y := by
    obtain ⟨f, hf⟩ := restrict_to_copy ha hb ca cb g he
    obtain ⟨i, hi⟩ := h f x
    exact ⟨i, hi.symm.trans hf⟩
  refine ⟨q, fun g z ↦ ?_⟩
  rcases z with x | x
  · cases he : g (.inl x) with
    | inl y =>
      obtain ⟨i, rfl⟩ := move .inl .inl isClopen_range_inl isClopen_range_inl g he
      exact ⟨(i, false), rfl⟩
    | inr y =>
      obtain ⟨i, rfl⟩ := move .inl .inr isClopen_range_inl isClopen_range_inr g he
      exact ⟨(i, true), rfl⟩
  · cases he : g (.inr x) with
    | inl y =>
      obtain ⟨i, rfl⟩ := move .inr .inl isClopen_range_inr isClopen_range_inl g he
      exact ⟨(i, true), rfl⟩
    | inr y =>
      obtain ⟨i, rfl⟩ := move .inr .inr isClopen_range_inr isClopen_range_inr g he
      exact ⟨(i, false), rfl⟩

end TopologyByExample.HomeoGroups

namespace TopologyByExample.RepeatedBouquet.Chart

variable {X : Type} [TopologicalSpace X] [PreconnectedSpace X] {n : ℕ}
    (b : Chart (Embedding.refl unitInterval) n X)

include b

/-- A double bouquet has torsion homeomorphism group. -/
theorem double_torsion : TorsionHomeomorphismGroup (X ⊕ X) := by
  obtain ⟨p, hp⟩ := b.orbit_cover
  obtain ⟨q, hq⟩ := HomeoGroups.selfSum_finite_orbit_cover p hp
  exact HomeoGroups.torsion_of_finite_orbit_cover q hq

/-- A double bouquet still has infinitely many orbits. -/
theorem double_infinitelyManyOrbits [NeZero n] : ¬FinitelyManyOrbitsSpace (X ⊕ X) := by
  obtain ⟨p, hp⟩ := b.orbit_cover
  obtain ⟨q, hq⟩ := HomeoGroups.selfSum_finite_orbit_cover p hp
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  rintro ⟨S, hs, h⟩
  have : Infinite X := ⟨fun _ ↦ b.not_separable inferInstance⟩
  apply infinite_univ (α := X ⊕ X)
  refine (hs.biUnion (fun s _ ↦ finite_range fun i ↦ q i s)).subset fun y _ ↦ ?_
  obtain ⟨s, hs', g, rfl⟩ := h y
  obtain ⟨i, hi⟩ := hq g s
  exact mem_iUnion₂.mpr ⟨s, hs', i, hi.symm⟩

/-- Compact-open composition and inversion are continuous on a double bouquet. -/
theorem double_compactOpen [T3Space X] : CompactOpenHomeoGroup (X ⊕ X) := by
  obtain ⟨p, hp⟩ := b.orbit_cover
  obtain ⟨q, hq⟩ := HomeoGroups.selfSum_finite_orbit_cover p hp
  exact HomeoGroups.compactOpenHomeoGroup_of_finite_orbit_cover q hq

end TopologyByExample.RepeatedBouquet.Chart
