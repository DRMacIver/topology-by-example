/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Primal

/-!
# Dual potentials in a cubical solid

The occupied cubes through any vertex form a small rooted patch.
Solve locally on these patches. Their potentials agree up to constants
on overlaps, so differences determine a cocycle on the cube nerve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

variable {α : Type*} {m : Mesh α} {s : Steps α}

open Set

variable {S : Set α} {o x y : α} {i j : Axis}

variable {k : α → Prop}

/-- Cubes incident at a lattice vertex. -/
def atVertex (m : Mesh α) (k : α → Prop) (v : α) : Set α :=
  {x | k x ∧ m.corner x v}

/-- A nonempty local cluster of occupied cubes is closed under
moving any coordinate to match a preferred cube in that cluster. -/
def Rooted (m : Mesh α) (k : α → Prop) : Prop :=
  ∀ v, (m.atVertex k v).Nonempty → ∃ o, m.rev.Patch (m.atVertex k v) o

/-- All four cubes about the edge are present. -/
def core (s : Steps α) (k : α → Prop) : Marks α := fun i x ↦
  k x ∧ k (s⁻¹ (nextAxis i) x) ∧ k (s⁻¹ (prevAxis i) x) ∧
    k (s⁻¹ (nextAxis i) (s⁻¹ (prevAxis i) x))

private theorem closed_vertex {f : VectorBits α} (h : m.Fits s)
    (hf : ∀ i x, core s k i x → Steps.curl s⁻¹ f i x = 0) (v : α) :
    m.rev.ClosedOn (m.atVertex k v) f := by
  intro a b c d i j ha hb hc hd hq
  obtain ⟨l, hl, hl', -⟩ := square_axes _ _ hq.ne
  apply h.rev.sum hq f l hl hl'
  apply hf
  have hdir : ∀ i j l : Axis, i ≠ j → l ≠ i → l ≠ j →
      (nextAxis l = i ∧ prevAxis l = j) ∨ (nextAxis l = j ∧ prevAxis l = i) := by decide
  refine ⟨ha.1, ?_⟩
  rcases hdir i j l hq.ne hl hl' with e | e <;>
    rw [e.1, e.2, h.rev hq.ab, h.rev hq.ac]
  · rw [h.rev hq.cd]
    exact ⟨hb.1, hc.1, hd.1⟩
  · rw [h.rev hq.bd]
    exact ⟨hc.1, hb.1, hd.1⟩

private theorem local_dual {f : VectorBits α} (h : m.Fits s) (hr : m.Rooted k)
    (hf : ∀ i x, core s k i x → Steps.curl s⁻¹ f i x = 0) (v : α) :
    ∃ p, m.rev.Potential (m.atVertex k v) f p := by
  by_cases hv : (m.atVertex k v).Nonempty
  · obtain ⟨_, hp⟩ := hr v hv
    exact hp.potential (closed_vertex h hf v)
  exact ⟨0, fun _ x _ hx ↦ (hv ⟨x, hx⟩).elim⟩

private theorem prepared {f : VectorBits α} {p : α → α → Bit} (hr : m.Rooted k)
    (hp : ∀ v, m.rev.Potential (m.atVertex k v) f (p v)) (x y : {x // k x}) :
    ∃ a : Bit, ∀ v, m.corner x.val v → m.corner y.val v → a = p v x.val + p v y.val := by
  by_cases hu : ∃ u, m.corner x.val u ∧ m.corner y.val u
  · obtain ⟨u, hx, hy⟩ := hu
    have hx' : x.val ∈ m.atVertex k u := ⟨x.property, hx⟩
    have hy' : y.val ∈ m.atVertex k u := ⟨y.property, hy⟩
    obtain ⟨o, hs⟩ := hr u ⟨_, hx'⟩
    refine ⟨_, fun v hv hw ↦ (hp u).agree (hp v) hs hx' hy' ?_⟩
    intro z hz hb
    refine ⟨hz.1, (m.rev_corner v z).mp ?_⟩
    exact ((m.rev_corner ..).mpr hv).between ((m.rev_corner ..).mpr hw)
      (hs.close hx' hz) hb
  exact ⟨0, fun v hv hw ↦ (hu ⟨v, hv, hw⟩).elim⟩

theorem dual (h : m.Fits s) (hk : m.Thick k) (hr : m.Rooted k)
    (hd : (m.cubes k).Splits) : Steps.Complete s⁻¹ (s.inner k) (core s k) := by
  classical
  intro f hf
  choose p hp using local_dual h hr hf
  choose c hc using prepared hr hp
  have hcy : (m.cubes k).Cycle c := by
    intro x y z hxy hyz hxz
    obtain ⟨v, hv, hv', hv''⟩ := (hk x.property).triple hxy hxz hyz
    rw [hc x y v hv hv', hc y z v hv' hv'', hc x z v hv hv'', add_assoc,
      ← add_assoc (p v y.val), bit_double, zero_add]
  obtain ⟨q, hq⟩ := hd c hcy
  refine ⟨fun x ↦ if hx : k x then q ⟨x, hx⟩ else 0, fun i x he ↦ ?_⟩
  have hb := h.back (hk he.1) i
  have hxy : (m.cubes k).edge ⟨x, he.1⟩ ⟨s⁻¹ i x, he.2⟩ := m.symm hb.1
  simp only [Steps.grad, Steps.diff, he.1, he.2, ↓reduceDIte]
  rw [← hq hxy, hc _ _ x (m.corner_self _) hb.corner]
  exact hp x ⟨he.1, m.corner_self x⟩ ⟨he.2, hb.corner⟩ ((m.rev_link ..).mpr hb)

end TopologyByExample.FixedPointIndex.Cubical.Mesh
