/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcPowers

/-!
# Splitting off the pseudo-arc from a product

If the pseudo-arc is a retract of a product of continua, some coordinate of the
section already exhibits it as a retract of the corresponding factor. For a
homeomorphism between powers we can apply this in both directions. This
determines the homeomorphism on the whole product, even when it moves the
diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.PseudoArcConstruction

open Function

variable {I J : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]
  [∀ i, CompactSpace (Y i)] [∀ i, ConnectedSpace (Y i)]

/-- If the pseudo-arc is a retract of a product of compact connected spaces,
exactly one coordinate of the section determines the retraction on the entire
cylinder over the image of that coordinate. -/
theorem section_coordinate {r : (∀ i, Y i) → Space} {s : Space → ∀ i, Y i}
    (hr : Continuous r) (hs : Continuous s) (h : LeftInverse r s) :
    ∃! i : I, ∀ t x, t i = s x i → r t = x := by
  classical
  obtain ⟨p, q, hpq⟩ := exists_pair_ne Space
  let g (u : I → Space) (k : I) := s (u k) k
  have hg : Continuous g :=
    continuous_pi fun k => (continuous_apply k).comp (hs.comp (continuous_apply k))
  obtain ⟨i, hi⟩ := operation_eq_coordinate (hr.comp hg) h
  let H (z : (∀ j, Y j) × Space) := r (update z.1 i (s z.2 i))
  have hH : Continuous H :=
    hr.comp (continuous_fst.update i ((continuous_apply i).comp (hs.comp continuous_snd)))
  have hb (x) : H (s p, x) = x := by
    unfold H
    have he : update (s p) i (s x i) = g (update (fun _ => p) i x) := by
      funext k
      by_cases hk : k = i
      · subst k
        simp [g]
      simp only [g, update_of_ne hk]
    rw [he]
    simpa using hi (update (fun _ => p) i x)
  have ht (t : ∀ j, Y j) (x) (e : t i = s x i) : r t = x := by
    simpa [H, ← e] using identity_of_compact_family hH _ hb t x
  refine ⟨i, ht, fun k hk => by_contra fun hki => hpq ?_⟩
  exact (ht (update (s p) k (s q k)) p (update_of_ne (Ne.symm hki) _ _)).symm.trans
    (hk _ q (update_self ..))

/-- A product of compact connected spaces can have the pseudo-arc as
a retract only if one of its factors does. The section into that factor
is a coordinate of the original one. -/
theorem retract_factor {r : (∀ i, Y i) → Space} {s : Space → ∀ i, Y i}
    (hr : Continuous r) (hs : Continuous s) (h : LeftInverse r s) :
    ∃ (i : I) (f : Y i → Space), Continuous f ∧ LeftInverse f (fun x => s x i) := by
  classical
  obtain ⟨i, hi, -⟩ := section_coordinate hr hs h
  obtain ⟨p⟩ := (inferInstance : Nonempty Space)
  exact ⟨i, fun u => r (update (s p) i u), hr.comp (continuous_const.update i continuous_id),
    fun x => hi _ x (update_self ..)⟩

private theorem coordinate_of_equiv [DecidableEq J] (e : (I → Space) ≃ₜ (J → Space))
    (b : J → Space) (j : J) :
    ∃ i : I, ∀ y x, y i = e.symm (update b j x) i → e y j = x := by
  have hs : Continuous fun x => e.symm (update b j x) :=
    e.symm.continuous.comp (continuous_const.update j continuous_id)
  have hr : Continuous fun y => e y j := (continuous_apply j).comp e.continuous
  exact (section_coordinate hr hs fun x => by simp).exists

/-- Each output coordinate of a homeomorphism of powers of the pseudo-arc
is a homeomorphic copy of a single input coordinate. -/
theorem homeomorph_coordinate (e : (I → Space) ≃ₜ (J → Space)) (j : J) :
    ∃ (i : I) (g : Space ≃ₜ Space),
      (∀ y, e y j = g (y i)) ∧ (∀ z, e.symm z i = g.symm (z j)) := by
  classical
  obtain ⟨p⟩ := (inferInstance : Nonempty Space)
  let b : J → Space := fun _ => p
  let c := e.symm b
  obtain ⟨i, hi⟩ := coordinate_of_equiv e b j
  obtain ⟨k, hk⟩ := coordinate_of_equiv e.symm c i
  let S (x : Space) := e.symm (update b j x) i
  let T (x : Space) := e (update c i x) j
  have hTS : LeftInverse T S := fun x => hi _ x (update_self ..)
  have hkj : k = j := by
    by_contra hne
    have h (x) : S x = c i := by
      apply hk _ (c i)
      simp [update_of_ne hne, c]
    obtain ⟨u, v, huv⟩ := exists_pair_ne Space
    exact huv (hTS.injective ((h u).trans (h v).symm))
  subst k
  have hST : LeftInverse S T := fun x => hk _ x (update_self ..)
  have hT : Continuous T :=
    (continuous_apply j).comp (e.continuous.comp (continuous_const.update i continuous_id))
  have hS : Continuous S :=
    (continuous_apply i).comp (e.symm.continuous.comp (continuous_const.update j continuous_id))
  exact ⟨i, ⟨⟨T, S, hST, hTS⟩, hT, hS⟩, fun y => hi _ _ (hST _).symm,
    fun z => hk _ _ (hTS _).symm⟩

private theorem coordinate_eq {i k : I} (g : Space → Space)
    (h : ∀ y : I → Space, y i = g (y k)) : i = k := by
  classical
  by_contra hn
  obtain ⟨p, q, hpq⟩ := exists_pair_ne Space
  have hp : p = g q := by simpa [update_of_ne hn] using h (update (fun _ => p) k q)
  exact hpq (hp.trans (h fun _ => q).symm)

/-- Homeomorphisms between arbitrary powers of the pseudo-arc are exactly
reindexings followed by independent homeomorphisms in the output coordinates.
There is no assumption on the image of the diagonal. -/
theorem classify_power_homeomorph (e : (I → Space) ≃ₜ (J → Space)) :
    ∃ (σ : J ≃ I) (g : J → Space ≃ₜ Space), ∀ y j, e y j = g j (y (σ j)) := by
  choose σ g h h' using homeomorph_coordinate e
  choose τ u k k' using homeomorph_coordinate e.symm
  have hl : LeftInverse τ σ := by
    intro j
    symm
    apply coordinate_eq (fun x => g j (u (σ j) x))
    intro z
    simpa only [e.apply_symm_apply, k] using h j (e.symm z)
  have hr : RightInverse τ σ := by
    intro i
    symm
    apply coordinate_eq (fun x => u i (g (τ i) x))
    intro y
    have eq := k i (e y)
    rwa [e.symm_apply_apply, h] at eq
  exact ⟨⟨σ, τ, hl, hr⟩, g, fun y j => h j y⟩

/-- The index cardinal can be recovered from the topology of a power. -/
theorem powers_homeomorphic_iff :
    Nonempty ((I → Space) ≃ₜ (J → Space)) ↔ Nonempty (I ≃ J) := by
  constructor
  · rintro ⟨e⟩
    obtain ⟨σ, -⟩ := classify_power_homeomorph e
    exact ⟨σ.symm⟩
  rintro ⟨σ⟩
  exact ⟨Homeomorph.piCongrLeft (Y := fun _ : J => Space) σ⟩

/-- A self-homeomorphism of a power acting trivially outside a proper
cylinder over one coordinate acts trivially on all other coordinates. -/
theorem support_cylinder (e : (I → Space) ≃ₜ (I → Space)) (i : I)
    (p : Space) (he : ∀ y, y i = p → e y = y) :
    ∀ j, j ≠ i → ∀ y, e y j = y j := by
  classical
  intro j hji
  obtain ⟨k, g, h, -⟩ := homeomorph_coordinate e j
  have hk : k = j := by
    by_contra hne
    have hs (x : Space) : x = g p := by
      have a := h (update (fun _ => p) j x)
      rwa [he _ (update_of_ne hji.symm _ _), update_self, update_of_ne hne] at a
    obtain ⟨u, v, huv⟩ := exists_pair_ne Space
    exact huv ((hs u).trans (hs v).symm)
  subst k
  intro y
  have a := h (update y i p)
  rw [he _ (update_self ..), update_of_ne hji] at a
  exact (h y).trans a.symm

/-- A self-homeomorphism fixed on one coordinate slice in each of two
different directions is the identity. -/
theorem fixed_slices (e : (I → Space) ≃ₜ (I → Space)) {i j : I} (hij : i ≠ j)
    (p q : Space) (hi : ∀ y, y i = p → e y = y) (hj : ∀ y, y j = q → e y = y) :
    ∀ y, e y = y := by
  intro y
  funext k
  by_cases hk : k = i
  · exact support_cylinder e j q hj k (hk ▸ hij) y
  exact support_cylinder e i p hi k hk y

end TopologyByExample.PseudoArcConstruction
