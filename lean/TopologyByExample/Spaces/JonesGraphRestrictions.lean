/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAdjoin
public import TopologyByExample.Spaces.CDHBernsteinGraph

/-!
# Excluding the graph closure of a homeomorphism

An ambient closed relation through a chosen point cannot be
the closure of a self-homeomorphism's graph if its stipulated
image is permanently excluded from the final space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal

/-- The first coordinate of the target may be assigned freely even
after the source has been added to the partial graph. -/
def Eligible (m : Mode) (R : Set (Plane × Plane)) : Prop :=
  ∀ B : Set ℝ, #B < 𝔠 → ∃ p q : Plane, (p, q) ∈ R ∧ p.1 ∉ B ∧ q.1 ∉ grow m B p.1

/-- A witness in the graph rules out the stipulated target. -/
def Sealed (S : Set Plane) (R : Set (Plane × Plane)) : Prop :=
  ∃ p ∈ S, ∃ q : Plane, (p, q) ∈ R ∧ ∃ z ∈ S, z.1 = q.1 ∧ z ≠ q

theorem Sealed.mono {S T : Set Plane} {R : Set (Plane × Plane)} (h : Sealed S R) (hs : S ⊆ T) :
    Sealed T R := by
  obtain ⟨p, hp, q, hq, z, hz, he⟩ := h
  exact ⟨p, hs hp, q, hq, z, hs hz, he⟩

theorem Single.not_sealed {S : Set Plane} (h : Single S) (e : S ≃ₜ S) :
    ¬Sealed S (CDHBernstein.relation e) := by
  rintro ⟨p, hp, q, hq, z, hz, he, hn⟩
  have h' := CDHBernstein.vertical e ⟨p, hp⟩ q hq
  exact hn (h hz (h'.symm ▸ (e ⟨p, hp⟩).property) he)

namespace PartialGraph

variable {m : Mode} (p : PartialGraph m) {κ : Cardinal.{0}}

theorem extend (hk : ℵ₀ ≤ κ) (hp : #p.graph ≤ κ) {a : Plane}
    (ha : a.1 ∉ Prod.fst '' p.graph) :
    ∃ q : PartialGraph m, p ≤ q ∧ #q.graph ≤ κ ∧ a ∈ q.graph ∧
      Prod.fst '' q.graph ⊆ grow m (Prod.fst '' p.graph) a.1 :=
  ⟨⟨_, p.single_grow ha, p.included a p.zero, p.linear_grow a⟩,
    p.included a, p.bound hk hp a, p.added a, p.first a⟩

theorem exclude (hk : ℵ₀ ≤ κ) (hp : #p.graph ≤ κ) (hc : κ < 𝔠)
    {R : Set (Plane × Plane)} (hr : Eligible m R) :
    ∃ q : PartialGraph m, p ≤ q ∧ #q.graph ≤ κ ∧ Sealed q.graph R := by
  obtain ⟨a, b, hab, ha, hb⟩ := hr _ (mk_image_le.trans_lt (hp.trans_lt hc))
  obtain ⟨q, hq, hqk, hqa, hqb⟩ := p.extend hk hp ha
  let z := (b.1, b.2 + 1)
  have hzb : z ≠ b := by
    intro he
    have hh : b.2 + 1 = b.2 + 0 := (congrArg Prod.snd he).trans (add_zero _).symm
    exact one_ne_zero (add_left_cancel hh)
  have hz : z.1 ∉ Prod.fst '' q.graph := fun h ↦ hb (hqb h)
  obtain ⟨u, hu, huk, huz, -⟩ := q.extend hk hqk hz
  exact ⟨u, hq.trans hu, huk, a, hu hqa, b, hab, z, huz, rfl, hzb⟩

end PartialGraph

end TopologyByExample.JonesGraph
