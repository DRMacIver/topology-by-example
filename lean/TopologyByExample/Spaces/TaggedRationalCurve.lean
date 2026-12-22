/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalCurve.Baire
public import TopologyByExample.Spaces.RationalCurve.Convergence
public import TopologyByExample.Spaces.RationalCurve.Homeomorphisms
public import TopologyByExample.Spaces.TaggedSpace.Homeomorphisms
public import TopologyByExample.Spaces.TaggedSpace.Properties
public import TopologyByExample.Theorems.GridProperties

/-!
# The tagged rational curve

The rational curve in `ℝ ^ ℝ`, with an isolated point for each set of points having a prescribed
rational value in a prescribed coordinate, points joining these tags to the members of their sets,
and a last point. It is sequential and has finitely many orbits, its homeomorphism group is a
topological group in the compact-open topology, and it has no countable local `π`-base at any point
of the curve.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample

/-- The rational curve in `ℝ ^ ℝ` with its level sets tagged by isolated points. -/
abbrev TaggedRationalCurve : Type := TaggedSpace (RationalCurve.level (κ := ℝ))

namespace TaggedRationalCurve

open TaggedSpace RationalCurve

instance nonempty : Nonempty TaggedRationalCurve := ⟨last⟩

instance t0 : T0Space TaggedRationalCurve := TaggedSpace.t0Space

instance compact : CompactSpace TaggedRationalCurve := TaggedSpace.compactSpace

instance ultraconnected : UltraconnectedSpace TaggedRationalCurve := TaggedSpace.ultraconnectedSpace

instance sober : QuasiSober TaggedRationalCurve := TaggedSpace.quasiSober

instance coherent : CoherentSpace TaggedRationalCurve := TaggedSpace.coherentSpace

instance locallyConnected : LocallyConnectedSpace TaggedRationalCurve :=
  TaggedSpace.locallyConnectedSpace

instance baire : BaireSpace TaggedRationalCurve := TaggedSpace.baireSpace

instance frechet : FrechetUrysohnSpace TaggedRationalCurve := TaggedSpace.frechetUrysohnSpace

instance semiregular : SemiregularSpace TaggedRationalCurve := TaggedSpace.semiregularSpace

instance countableDimensional : CountableDimensionalSpace TaggedRationalCurve :=
  TaggedSpace.countableDimensionalSpace

instance alpha : Alpha.Space .four TaggedRationalCurve := TaggedSpace.alpha_four

instance compactOpen : CompactOpenHomeoGroup TaggedRationalCurve :=
  TaggedSpace.compactOpenHomeoGroup not_isOpen_singleton fun _ _ hU hx ↦ exists_preserved hU hx

theorem not_piCharacter : ¬CountablePiCharacter TaggedRationalCurve :=
  TaggedSpace.not_countablePiCharacter RationalCurve.not_countablePiCharacter

/-- The points of the curve form two orbits, and the tags, the points owned by an incidence, the
joining points and the last point one each. -/
instance orbits : FinitelyManyOrbitsSpace TaggedRationalCurve := by
  have unique {p q : ℝ × ℚ} {x : RationalCurve ℝ} (hp : x ∈ level p) (hq : x ∈ level q) :
      p = q := by
    have hp : x p.1 = p.2 := hp
    have hq : x q.1 = q.2 := hq
    have h1 : p.1 = q.1 := x.property.2 (show ¬Irrational (x p.1) from hp ▸ p.2.not_irrational)
      (show ¬Irrational (x q.1) from hq ▸ q.2.not_irrational)
    exact Prod.ext h1 (Rat.cast_injective (α := ℝ) (by rw [← hp, ← hq, h1]))
  have rational {p : ℝ × ℚ} {x : RationalCurve ℝ} (hp : x ∈ level p) : ∃ j, ¬Irrational (x j) :=
    ⟨p.1, by rw [show x p.1 = p.2 from hp]; exact p.2.not_irrational⟩
  have inc (i j : Incidence (RationalCurve.level (κ := ℝ))) :
      ∃ (σ : ℝ × ℚ ≃ ℝ × ℚ) (g : RationalCurve ℝ ≃ₜ RationalCurve ℝ),
        (∀ p x, g x ∈ level (σ p) ↔ x ∈ level p) ∧ σ i.idx = j.idx ∧ g i.pt = j.pt := by
    obtain ⟨σ, g, hg, h⟩ := RationalCurve.exists_homeomorph
      (iff_of_true (rational i.mem) (rational j.mem))
    exact ⟨σ, g, hg, unique ((hg _ _).2 i.mem) (h ▸ j.mem), h⟩
  have pt (p : ℝ × ℚ) : ∃ x : RationalCurve ℝ, x ∈ level p := by
    classical
    exact ⟨(base ℝ).set p.1 p.2 (.inr fun _ _ ↦ irrational_sqrt_two), set_same ..⟩
  refine TaggedSpace.finitelyManyOrbitsSpace (fun x : RationalCurve ℝ ↦ ∃ j, ¬Irrational (x j))
    (fun x y h ↦ RationalCurve.exists_homeomorph (iff_of_eq h)) (fun p q ↦ ?_) inc
  obtain ⟨x, hx⟩ := pt p
  obtain ⟨y, hy⟩ := pt q
  obtain ⟨σ, g, hg, h, -⟩ := inc ⟨p, x, hx⟩ ⟨q, y, hy⟩
  exact ⟨σ, g, hg, h⟩

instance isolated : HasIsolatedPoint TaggedRationalCurve := ⟨tag (0, 0), isOpen_tag _⟩

theorem mk_le : #TaggedRationalCurve ≤ 𝔠 := by
  let f : TaggedRationalCurve → RationalCurve ℝ ⊕ ((ℝ × ℚ) ⊕ (((ℝ × ℚ) × RationalCurve ℝ) ⊕
      (((ℝ × ℚ) × RationalCurve ℝ) ⊕ Unit)))
    | node x => .inl x
    | tag p => .inr (.inl p)
    | own i => .inr (.inr (.inl (i.idx, i.pt)))
    | join i => .inr (.inr (.inr (.inl (i.idx, i.pt))))
    | last => .inr (.inr (.inr (.inr ())))
  have hf : Function.Injective f := by
    rintro (x | p | i | i | _) (y | q | j | j | _) h <;> simp only [f, reduceCtorEq, Sum.inl.injEq,
      Sum.inr.injEq, Prod.mk.injEq] at h
    · rw [h]
    · rw [h]
    · rw [Incidence.ext h.1 h.2]
    · rw [Incidence.ext h.1 h.2]
    · rfl
  refine (mk_le_of_injective hf).trans ?_
  have h1 : #(RationalCurve ℝ) ≤ 𝔠 := RationalCurve.mk_le mk_real.le
  have h2 : #(ℝ × ℚ) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum mk_real.le (mk_le_aleph0.trans aleph0_le_continuum)
  have h3 : #((ℝ × ℚ) × RationalCurve ℝ) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum h2 h1
  have h0 := aleph0_le_continuum
  simp only [mk_sum, lift_id, mk_fintype, Fintype.card_unit, Nat.cast_one]
  exact add_le_of_le h0 h1 (add_le_of_le h0 h2 (add_le_of_le h0 h3 (add_le_of_le h0 h3
    (one_le_aleph0.trans h0))))

end TaggedRationalCurve

end TopologyByExample
