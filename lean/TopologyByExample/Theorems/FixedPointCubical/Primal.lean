/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Corners

/-!
# Primal potentials in a cubical solid

A cocycle on the edges and squares of the solid has a potential on
each cube. These glue when cocycles split on the nerve of the cubes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

variable {α : Type*} {m : Mesh α} {s : Steps α}

open Set

variable {S : Set α} {o x y : α} {i j : Axis}

open Classical in
theorem glue_sets {ι : Type*} {D : Nerve ι} {s : ι → Set α}
    (hd : D.Splits) (he : ∀ ⦃i j x⦄, x ∈ s i → x ∈ s j → D.edge i j)
    (ht : ∀ ⦃i j k⦄, D.edge i j → D.edge j k → D.edge i k →
      ∃ x, x ∈ s i ∧ x ∈ s j ∧ x ∈ s k)
    (p : ι → α → Bit)
    (ho : ∀ ⦃i j x y⦄, x ∈ s i → x ∈ s j → y ∈ s i → y ∈ s j →
      p i x + p i y = p j x + p j y) :
    ∃ q : α → Bit, ∀ ⦃i x y⦄, x ∈ s i → y ∈ s i →
      q x + q y = p i x + p i y := by
  let U := {x | ∃ i, x ∈ s i}
  let A : Nerve U := ⟨Eq, fun _ ↦ rfl, Eq.symm⟩
  let t := fun i ↦ (Subtype.val : U → α) ⁻¹' s i
  have h : A.Patches D t := by
    refine ⟨?_, fun _ _ _ hi hj ↦ he hi hj, fun _ _ _ hi hj hk ↦ ?_⟩
    · rintro ⟨x, i, hi⟩ _ rfl
      exact ⟨i, hi, hi⟩
    · obtain ⟨x, hx, hx', hx''⟩ := ht hi hj hk
      exact ⟨⟨x, _, hx⟩, hx, hx', hx''⟩
  obtain ⟨q, hq⟩ := h.glue hd (fun i x ↦ p i x.val)
    (fun _ _ _ _ h₁ h₂ h₃ h₄ ↦ ho h₁ h₂ h₃ h₄)
  refine ⟨fun x ↦ if hx : x ∈ U then q ⟨x, hx⟩ else 0, fun i x y hx hy ↦ ?_⟩
  simp only [show x ∈ U from ⟨i, hx⟩, show y ∈ U from ⟨i, hy⟩, ↓reduceDIte]
  exact hq (i := i) (x := ⟨x, i, hx⟩) (y := ⟨y, i, hy⟩) hx hy

variable {k : α → Prop}

/-- Nerve of all the selected closed cubes. -/
def cubes (m : Mesh α) (k : α → Prop) : Nerve {x // k x} where
  edge x y := m.edge x.val y.val
  refl _ := m.refl _
  symm := m.symm

/-- Every selected cube has a collar of its neighbours in the mesh. -/
def Thick (m : Mesh α) (k : α → Prop) : Prop := ∀ ⦃x⦄, k x → m.Room x

/-- The actual edges of the cubical solid. -/
def sides (m : Mesh α) (k : α → Prop) : Marks α := fun i x ↦
  ∃ y z, m.link i x y ∧ k z ∧ m.corner z x ∧ m.corner z y

theorem primal (h : m.Fits s) (hk : m.Thick k) (hd : (m.cubes k).Splits) :
    s.Complete (m.sides k) (s.faces k) := by
  intro f hf
  have hs (x : {x // k x}) : m.ClosedOn {v | m.corner x.val v} f := by
    intro a b c d i j ha hb hc _ hq
    obtain ⟨l, hl, hl', hv⟩ := square_axes _ _ hq.ne
    apply h.sum hq f l hl hl'
    apply hf
    rcases corner.square h ha hb hc hq hv with rfl | he
    · exact Or.inl x.property
    · exact Or.inr (he.symm ▸ x.property)
  choose p hp using fun x ↦ (hk x.property).patch.potential (hs x)
  obtain ⟨q, hq⟩ := glue_sets (s := fun x ↦ {v | m.corner x.val v}) hd
    (fun _ _ _ h₁ h₂ ↦ corner.common h₁ h₂)
    (fun i _ _ h₁ h₂ h₃ ↦ (hk i.property).triple h₁ h₃ h₂) p
    (fun i j _ _ hx hx' hy hy' ↦ (hp i).agree (hp j) (hk i.property).patch hx hy
      (fun _ hz hb ↦ corner.between hx' hy' (corner.edge hx hz) hb))
  refine ⟨q, fun i x he ↦ ?_⟩
  obtain ⟨y, z, hy, hz, h₁, h₂⟩ := he
  rw [Steps.grad, Steps.diff, h hy, hq (i := ⟨z, hz⟩) h₁ h₂]
  exact hp ⟨z, hz⟩ h₁ h₂ hy

end TopologyByExample.FixedPointIndex.Cubical.Mesh
