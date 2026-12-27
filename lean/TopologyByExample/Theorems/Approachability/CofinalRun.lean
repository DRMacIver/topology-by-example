/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Outputs

/-!
# Selecting one cofinal computation on a small set of inputs

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr CantorColouring Cardinal Order

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {M : Frame T} {D : ℕ → Query} {a : L}
    {p : List T} {r : Reading T L} {e : Sketch}

/-- A countable collection of small domains covers every finite base tuple. -/
def Exhausts (R : Ground T) (V : ℕ → Set (List T)) : Prop :=
  ∀ v, Inside (Iic R.bound) v → ∃ n, v ∈ V n

theorem Reaches.one (h : Reaches s M (span M D p (Iic R.bound)))
    (hc : ℵ₀ < cof (Iio s.top)) (hg : System R M) (hp : Inside M.carrier p)
    {V : ℕ → Set (List T)} (hv : Exhausts R V) :
    ∃ (r : Reading T L) (e : Sketch) (n : ℕ), Recorded M s r ∧ e.width = r.arity ∧
      Ladder s.top (outputs M D p r e (V n) M.carrier) := by
  obtain ⟨F, hf, ht, he⟩ := h
  let G := {z : Reading T L × Sketch × ℕ | z.1 ∈ F ∧ z.2.1.width = z.1.arity}
  let I := ↥G
  have : Countable I := by
    have h' := hf.prod (countable_univ (α := Sketch × ℕ))
    exact (h'.mono (show G ⊆ F ×ˢ Set.univ from fun _ hz ↦ ⟨hz.1, mem_univ _⟩)).to_subtype
  let f (z : I) := outputs M D p z.val.1 z.val.2.1 (V z.val.2.2) M.carrier
  have hl (z : I) : f z ⊆ Iio s.top :=
    (ht _ z.property.1).outputs_below Subset.rfl
  have hh (y) (hy : y < s.top) : ∃ z, ∃ t ∈ f z, y ≤ t := by
    obtain ⟨r, hr, w, hw, hi, t, ht, hyt⟩ := he y hy
    obtain ⟨a, v, hm, ha⟩ := represents hi
    obtain ⟨n, hn⟩ := hv v hm
    exact ⟨⟨(r, a, n), hr, ha.shape.2.symm.trans hw⟩, t,
      ⟨v, hn, w, ha.inside hp (hm.mono hg.initial), ha, ht⟩, hyt⟩
  obtain ⟨z, hz⟩ := cofinal_component hc f hl hh
  exact ⟨_, _, _, ht _ z.property.1, z.property.2, hz⟩

theorem Recorded.cofinal_bounds (h : Recorded M s r) (hc : ℵ₀ < cof (Iio s.top))
    (hg : System R M) (hp : Inside M.carrier p) {V : Set (List T)}
    (hl : Ladder s.top (outputs M D p r e V M.carrier)) :
    ∃ S, Ladder s.top S ∧ ∀ W ⊆ S, W.Countable →
      ∃ c ∈ M.carrier, R.bound ≤ c ∧ Inside (Iic c) p ∧ W ⊆ outputs M D p r e V (Iic c) := by
  let I := {c : T // c ∈ M.carrier ∧ R.bound ≤ c ∧ Inside (Iic c) p}
  let f (c : I) := outputs M D p r e V (Iic c.val)
  have hf (c : I) : f c ⊆ Iio s.top :=
    h.outputs_below fun _ hu ↦ hg.lower hu c.property.1
  have hm : Monotone f := fun _ _ h ↦ outputs_mono (Iic_subset_Iic.mpr h)
  have he (y) (hy : y < s.top) : ∃ c, ∃ t ∈ f c, y ≤ t := by
    obtain ⟨t, ht, hyt⟩ := hl.2 y hy
    obtain ⟨c, hc, hbc, hi, ht'⟩ := outputs_bounded hp ht hg.base
    exact ⟨⟨c, hc, hbc, hi⟩, t, ht', hyt⟩
  obtain ⟨S, hs, he⟩ := cofinal_parts hc f hf hm he
  exact ⟨S, hs, fun W hw hn ↦ by
    obtain ⟨c, h'⟩ := he W hw hn
    exact ⟨c.val, c.property.1, c.property.2.1, c.property.2.2, h'⟩⟩

end TopologyByExample.Approachability
