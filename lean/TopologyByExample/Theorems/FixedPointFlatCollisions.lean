/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCriticalPair

/-!
# A finite test for collisions on finitely many affine flats

For each ordered pair of flats test both its direction sum and
the span obtained by adjoining a difference of origins. The
exceptional first components form a finite set because each pair
of flats contributes at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Module

namespace TopologyByExample.FixedPointIndex

variable {E : Type} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E]
  {m k : ℕ}
local notation "SM" => Submodule ℝ (E × E)
local notation "Flat" => ((E × E) × SM)

/-- Finitely many tests on subspaces of dimension at most m suffice to
leave only finitely many exceptional first components. No exceptional
points occur if the dimension inequality is strict. -/
theorem OnFlats.collision_test {G : Set (E × E)} (hG : OnFlats k G) (hk : 2 * k < m) :
    ∃ T : Set SM, T.Finite ∧ (∀ M ∈ T, finrank ℝ M ≤ m) ∧
      ∀ N : SM, (∀ M ∈ T, CriticalProjection m N M) →
        ∃ B : Set E, B.Finite ∧ (2 * k + 1 < m → B = ∅) ∧
          ∀ x ∈ G, ∀ y ∈ G, x - y ∈ N → x.1 ≠ y.1 → x.1 ∈ B := by
  obtain ⟨S, hs, hdim, hflat⟩ := hG
  let T := ⋃ p ∈ S, ⋃ q ∈ S, {p.2 ⊔ q.2, flatSpan p q}
  have ht : T.Finite := hs.biUnion fun _ _ ↦ hs.biUnion fun _ _ ↦
    (finite_singleton _).insert _
  refine ⟨T, ht, ?_, fun N hn ↦ ?_⟩
  · intro M hm
    obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp hm
    obtain ⟨q, hq, h'⟩ := mem_iUnion₂.mp h
    have h₁ := (p.2.finrank_add_le_finrank_add_finrank q.2).trans
      (Nat.add_le_add (hdim p hp) (hdim q hq))
    have h₂ := finrank_flatSpan_le p q
    rcases h' with rfl | h'
    · omega
    rw [mem_singleton_iff.mp h']
    omega
  let C (p q : Flat) := {z : E | ∃ x y : E × E, x - p.1 ∈ p.2 ∧ y - q.1 ∈ q.2 ∧
    x - y ∈ N ∧ x.1 ≠ y.1 ∧ x.1 = z}
  have hpair (p) (hp : p ∈ S) (q) (hq : q ∈ S) :
      ∀ z ∈ C p q, 2 * k + 1 = m ∧ ∀ w ∈ C p q, z = w := by
    rintro _ ⟨x, y, hx, hy, hxy, hne, rfl⟩
    have ha := hn (p.2 ⊔ q.2)
      (mem_iUnion₂.mpr ⟨p, hp, mem_iUnion₂.mpr ⟨q, hq, Or.inl rfl⟩⟩)
    have hb := hn (flatSpan p q)
      (mem_iUnion₂.mpr ⟨p, hp, mem_iUnion₂.mpr ⟨q, hq, Or.inr rfl⟩⟩)
    obtain ⟨heq, huniq⟩ := ha.pair hk (hdim _ hp) (hdim _ hq) hb hx hy hxy hne
    refine ⟨heq, ?_⟩
    rintro _ ⟨u, v, hu, hv, huv, -, rfl⟩
    exact congrArg Prod.fst (huniq u v hu hv huv)
  have hsub (p) (hp : p ∈ S) (q) (hq : q ∈ S) : (C p q).Subsingleton :=
    fun z hz w hw ↦ (hpair p hp q hq z hz).2 w hw
  refine ⟨⋃ p ∈ S, ⋃ q ∈ S, C p q, hs.biUnion fun p hp ↦
    hs.biUnion fun q hq ↦ (hsub p hp q hq).finite, fun hlt ↦ ?_, fun x hx y hy hxy hne ↦ ?_⟩
  · apply eq_empty_iff_forall_notMem.mpr
    intro z hz
    obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp hz
    obtain ⟨q, hq, hz'⟩ := mem_iUnion₂.mp h
    exact hlt.ne (hpair p hp q hq z hz').1
  obtain ⟨p, hp, hp'⟩ := hflat x hx
  obtain ⟨q, hq, hq'⟩ := hflat y hy
  exact mem_iUnion₂.mpr ⟨p, hp, mem_iUnion₂.mpr
    ⟨q, hq, x, y, hp', hq', hxy, hne, rfl⟩⟩

end TopologyByExample.FixedPointIndex
