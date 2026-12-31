/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Loops.Deck

/-!
# Paths inside a single cube

A clique supplies a convex cube in the full cubical space once all
other coordinates are fixed to signs. Interpolation also works for
homotopies relative to the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Path.Homotopic.Quotient

namespace TopologyByExample.PolygonCover

/-- A set of directions spanning a cube. -/
def Clique (s : Finset V) : Prop := ∀ i ∈ s, ∀ j ∈ s, i ≠ j → graph i j

/-- The coordinates outside the given set are fixed signs. -/
def Changes (s : Finset V) (a b : Full) : Prop :=
  ∀ i ∉ s, a.val i = b.val i ∧ |a.val i| = 1

variable {s t : Finset V} {u v w : Full}

theorem Changes.symm (h : Changes s u v) : Changes s v u := by
  intro i hi
  obtain ⟨e, d⟩ := h i hi
  exact ⟨e.symm, e ▸ d⟩

theorem Changes.trans (h : Changes s u v) (k : Changes s v w) : Changes s u w :=
  fun i hi ↦ ⟨(h i hi).1.trans (k i hi).1, (h i hi).2⟩

theorem Changes.mono (h : Changes s u v) (k : s ⊆ t) : Changes t u v :=
  fun i hi ↦ h i (mt (@k i) hi)

theorem Changes.shift (h : Changes s u v) (g : group) : Changes s (shift g u) (shift g v) := by
  intro i hi
  obtain ⟨e, d⟩ := h i hi
  change (g.val • u).val i = (g.val • v).val i ∧ |(g.val • u).val i| = 1
  simp only [CubeManifold.smul_val, abs_mul, CubeManifold.unit_abs, d, ← e, one_mul,
    and_self]

theorem changes_vertex {a b : Bits} (h : ∀ i ∉ s, a i = b i) :
    Changes s (vertex a) (vertex b) := by
  intro i hi
  have e : flips a i = flips b i := by rw [flips, flips, h i hi]
  rw [vertex, vertex, CubeManifold.smul_val, CubeManifold.smul_val, e, abs_mul,
    CubeManifold.unit_abs, one_mul]
  exact ⟨rfl, abs_one⟩

/-- A path class represented in the cube with the indicated directions. -/
def Inside (s : Finset V) (p : Arc u v) : Prop :=
  ∃ r : Path u v, mk r = p ∧ ∀ z, Changes s u (r z)

namespace Inside

variable {p : Arc u v} {q : Arc v w}

theorem mono (h : Inside s p) (k : s ⊆ t) : Inside t p := by
  obtain ⟨r, e, hr⟩ := h
  exact ⟨r, e, fun z ↦ (hr z).mono k⟩

theorem trans (h : Inside s p) (k : Inside s q) : Inside s (p.trans q) := by
  obtain ⟨r, rfl, hr⟩ := h
  obtain ⟨t, rfl, ht⟩ := k
  refine ⟨r.trans t, mk_trans r t, fun z ↦ ?_⟩
  have hz : r.trans t z ∈ Set.range (r.trans t) := Set.mem_range_self z
  rw [Path.trans_range] at hz
  rcases hz with ⟨y, e⟩ | ⟨y, e⟩
  · exact e ▸ hr y
  · have hu : Changes s u v := by simpa using hr 1
    exact e ▸ hu.trans (ht y)

theorem shift_map (h : Inside s p) (g : group) : Inside s (p.map (shift g)) := by
  obtain ⟨r, rfl, hr⟩ := h
  exact ⟨r.map (shift g).continuous, mk_map _ _, fun z ↦ (hr z).shift g⟩

/-- Linear interpolation of two points in one cube. -/
def mix (hs : Clique s) (h : Changes s u v) (z : I) : Full :=
  ⟨_, CubeManifold.segment_mem u.property v.property s hs h z.property.1 z.property.2⟩

theorem mix_zero (hs : Clique s) (h : Changes s u v) : mix hs h 0 = u := by
  apply Subtype.ext
  simp [mix]

theorem mix_one (hs : Clique s) (h : Changes s u v) : mix hs h 1 = v := by
  apply Subtype.ext
  simp [mix]

theorem mix_self (hs : Clique s) (h : Changes s u v) (z : I) (e : u = v) : mix hs h z = u := by
  subst v
  apply Subtype.ext
  simp only [mix, ← add_smul, sub_add_cancel, one_smul]

theorem exists_arc (hs : Clique s) (h : Changes s u v) : ∃ p : Arc u v, Inside s p := by
  let p : Path u v := ⟨⟨mix hs h, by unfold mix; fun_prop⟩, mix_zero hs h, mix_one hs h⟩
  refine ⟨mk p, p, rfl, fun z i hi ↦ ⟨?_, (h i hi).2⟩⟩
  change u.val i = (mix hs h z).val i
  simp only [mix, Pi.add_apply, Pi.smul_apply, smul_eq_mul, ← (h i hi).1]
  ring

theorem unique (hs : Clique s) {q : Arc u v} (hp : Inside s p) (hq : Inside s q) : p = q := by
  obtain ⟨p, rfl, hp⟩ := hp
  obtain ⟨q, rfl, hq⟩ := hq
  have h (y : I) := (hp y).symm.trans (hq y)
  apply Path.Homotopic.Quotient.eq.mpr
  refine ⟨⟨⟨⟨fun z ↦ mix hs (h z.2) z.1, ?_⟩,
    fun y ↦ mix_zero hs (h y), fun y ↦ mix_one hs (h y)⟩, ?_⟩⟩
  · unfold mix
    fun_prop
  · rintro z y (rfl | rfl)
    · exact mix_self hs (h 0) z (p.source.trans q.source.symm)
    · exact mix_self hs (h 1) z (p.target.trans q.target.symm)

end Inside

end TopologyByExample.PolygonCover
