/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyProfiniteTranslation

/-!
# Classifying the homeomorphisms of profinite Cayley networks

The label on each arrow recovers the tags at both vertices. Its
difference coordinate then determines all ordinary vertex images
from the image of the identity on the source side.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact.Profinite

variable (G : Type) (n : ℕ) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [TotallyDisconnectedSpace G] [SecondCountableTopology G]

private theorem transport (h : Space G n ≃ₜ Space G n) (b c : Base G n) (j : Bits) :
    ∃ u v, label G n u v = label G n b c ∧
      h ((diagram G n).vertex false b) = (diagram G n).vertex false u ∧
      h ((diagram G n).vertex true c) = (diagram G n).vertex true v ∧
      ∀ x, h ((diagram G n).put (b, c, j) x) = (diagram G n).put (u, v, j) x := by
  obtain ⟨⟨u, v, k⟩, hm, hv, hp⟩ := (diagram G n).preserves h (b, c, j)
  have he : (encode G n (label G n u v), k) = (encode G n (label G n b c), j) :=
    height_injective hm
  obtain ⟨ht, rfl⟩ := Prod.mk.inj he
  exact ⟨u, v, (embedding G n).injective ht, hv false, hv true, hp⟩

private theorem ordinary (h : Space G n ≃ₜ Space G n) (g k : G) :
    ∃ p q : G, p⁻¹ * q = g⁻¹ * k ∧
      h ((diagram G n).vertex false (.inl g)) = (diagram G n).vertex false (.inl p) ∧
      h ((diagram G n).vertex true (.inl k)) = (diagram G n).vertex true (.inl q) := by
  obtain ⟨u, v, hl, hx, hy, -⟩ := transport G n h (.inl g) (.inl k) (fun _ ↦ false)
  rcases u with p | w
  · rcases v with q | l
    · exact ⟨p, q, congrArg Prod.snd hl, hx, hy⟩
    exact (Fin.succ_ne_zero l (congrArg (fun t ↦ t.1.2) hl)).elim
  exact (Fin.succ_ne_zero w (congrArg (fun t ↦ t.1.1) hl)).elim

theorem extra_fixed (h : Space G n ≃ₜ Space G n) (i : Bool) (e : Fin n) :
    h ((diagram G n).vertex i (.inr e)) = (diagram G n).vertex i (.inr e) := by
  obtain ⟨u, v, hl, hx, hy, -⟩ := transport G n h (.inr e) (.inr e) (fun _ ↦ false)
  have eq (b : Base G n) (hb : tag G n b = e.succ) : b = .inr e := by
    rcases b with g | l
    · exact (Fin.succ_ne_zero e hb.symm).elim
    exact congrArg Sum.inr (Fin.succ_injective _ hb)
  rw [eq u (congrArg (fun t ↦ t.1.1) hl)] at hx
  rw [eq v (congrArg (fun t ↦ t.1.2) hl)] at hy
  cases i
  · exact hx
  exact hy

theorem shift_surjective : Surjective (shift G n) := by
  intro h
  let D := diagram G n
  obtain ⟨a, -, -, ha, -⟩ := ordinary G n h 1 1
  have target (k : G) : h (D.vertex true (.inl k)) = D.vertex true (.inl (a * k)) := by
    obtain ⟨p, q, he, hp, hq⟩ := ordinary G n h 1 k
    have hu : p = a := Sum.inl.inj (D.vertex_injective _ (hp.symm.trans ha))
    rw [hu, inv_one, one_mul] at he
    rw [← inv_mul_eq_iff_eq_mul.mp he]
    exact hq
  have source (g : G) : h (D.vertex false (.inl g)) = D.vertex false (.inl (a * g)) := by
    obtain ⟨p, q, he, hp, hq⟩ := ordinary G n h g g
    have hv : q = a * g := Sum.inl.inj (D.vertex_injective _ (hq.symm.trans (target g)))
    rw [inv_mul_cancel, inv_mul_eq_one, hv] at he
    rw [← he]
    exact hp
  have all (i : Bool) (b : Base G n) : h (D.vertex i b) = D.vertex i (slide G n a b) := by
    rcases b with g | e
    · cases i
      · exact source g
      exact target g
    exact extra_fixed G n h i e
  refine ⟨a, Homeomorph.ext fun z ↦ ?_⟩
  obtain ⟨⟨⟨b, c, j⟩, x⟩, rfl⟩ := D.surj z
  obtain ⟨u, v, -, hx, hy, hp⟩ := transport G n h b c j
  have hu : u = slide G n a b := D.vertex_injective _ (hx.symm.trans (all false b))
  have hv : v = slide G n a c := D.vertex_injective _ (hy.symm.trans (all true c))
  rw [hu, hv] at hp
  exact (shift_put G n a b c j x).trans (hp x).symm

end TopologyByExample.Cayley.Compact.Profinite
