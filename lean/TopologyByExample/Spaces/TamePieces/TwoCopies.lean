/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.TamePieces.Homeomorphisms

/-!
# Two copies of the coarse punctured Cantor group

The sum of two copies of `W` is still strongly locally homogeneous and has periodic homeomorphisms,
but it is not doubly transitive because its components are preserved.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

open Set Function Topology Filter

namespace TopologyByExample.TamePieces

/-- The sum of two copies of the coarse space. -/
public abbrev S := W × Bool

private def comp (i : Bool) : Set S := {x | x.2 = i}

private theorem connected_comp (i : Bool) : IsPreconnected (comp i) := by
  have : comp i = (fun w : W ↦ (w, i)) '' univ := by
    ext ⟨w, j⟩; simp [comp, eq_comm]
  rw [this]
  exact preirreducible.isPreconnected.image _ (by fun_prop)

private theorem snd_eq (h : S ≃ₜ S) {x y : S} (hxy : x.2 = y.2) : (h x).2 = (h y).2 := by
  have h1 : IsPreconnected ((fun z ↦ (h z).2) '' comp x.2) :=
    (connected_comp x.2).image _ (by fun_prop)
  exact h1.subsingleton (mem_image_of_mem _ rfl) (mem_image_of_mem _ hxy.symm)

public instance homogeneousSpace_S : HomogeneousSpace S := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨f, hf⟩ := HomogeneousSpace.out x.1 y.1
  exact ⟨f.prodCongr ((Equiv.swap x.2 y.2).toHomeomorphOfDiscrete),
    Prod.ext hf (Equiv.swap_apply_left x.2 y.2)⟩

public theorem not_two_S : ¬ StronglyTwoHomogeneousSpace S := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne W
  obtain ⟨f, h1, h2⟩ := h.out (a, false) (b, false) (a, false) (a, true)
    (by simp [hab]) (by simp)
  have := snd_eq f (x := (a, false)) (y := (b, false)) rfl
  rw [h1, h2] at this
  simp at this

/-- A homeomorphism of the sum that preserves the two copies has finite order. -/
private theorem period_of_preserves (h : S ≃ₜ S) (hp : ∀ x, (h x).2 = x.2) :
    ∃ n, 0 < n ∧ (h : S → S)^[n] = id := by
  have hp' : ∀ x, (h.symm x).2 = x.2 := fun x ↦ by
    rw [← hp (h.symm x), h.apply_symm_apply]
  let r : Bool → W ≃ₜ W := fun i ↦
    { toFun := fun w ↦ (h (w, i)).1
      invFun := fun w ↦ (h.symm (w, i)).1
      left_inv := fun w ↦ by
        have : ((h (w, i)).1, i) = h (w, i) := Prod.ext rfl (hp (w, i)).symm
        change (h.symm ((h (w, i)).1, i)).1 = w
        rw [this, h.symm_apply_apply]
      right_inv := fun w ↦ by
        have : ((h.symm (w, i)).1, i) = h.symm (w, i) := Prod.ext rfl (hp' (w, i)).symm
        change (h ((h.symm (w, i)).1, i)).1 = w
        rw [this, h.apply_symm_apply]
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have h1 : ∀ i, ∀ w : W, h (w, i) = (r i w, i) := fun i w ↦ Prod.ext rfl (hp (w, i))
  have h2 : ∀ i n, ∀ w : W, (h : S → S)^[n] (w, i) = ((r i : W → W)^[n] w, i) := by
    intro i n
    induction n with
    | zero => intro w; rfl
    | succ n ih => intro w; rw [iterate_succ_apply, h1, ih, iterate_succ_apply]
  choose n hn hn' using fun i ↦ TorsionHomeomorphismGroup.out (r i)
  refine ⟨n true * n false, Nat.mul_pos (hn _) (hn _), funext fun ⟨w, i⟩ ↦ ?_⟩
  rw [h2]
  cases i
  · rw [mul_comm, iterate_mul, hn', iterate_id]; rfl
  · rw [iterate_mul, hn', iterate_id]; rfl

public instance torsionHomeomorphismGroup_S : TorsionHomeomorphismGroup S := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := period_of_preserves (h.trans h) fun x ↦ by
    change (h (h x)).2 = x.2
    by_contra hne
    have h1 : (h x).2 = x.2 ∨ (h (h x)).2 = (h x).2 := by
      cases h2 : (h x).2 <;> cases h3 : (h (h x)).2 <;> cases h4 : x.2 <;> simp_all
    rcases h1 with h1 | h1
    · exact hne ((snd_eq h h1).trans h1)
    · -- the copy containing `h x` is preserved, so its preimage is the same copy
      have h2 : (h (h.symm (h x))).2 = (h (h x)).2 := by rw [h.apply_symm_apply, h1]
      have h3 := snd_eq h.symm (x := h x) (y := h (h x)) h1.symm
      rw [h.symm_apply_apply, h.symm_apply_apply] at h3
      exact hne (h1.trans h3.symm)
  refine ⟨2 * n, by omega, ?_⟩
  rw [iterate_mul]
  exact hn'

public instance stronglyLocallyHomogeneousSpace_S : StronglyLocallyHomogeneousSpace S := by
  refine ⟨fun x O hO hx ↦ ?_⟩
  let U : Set W := (fun w ↦ (w, x.2)) ⁻¹' O
  have hU : IsOpen U := hO.preimage (by fun_prop)
  refine ⟨U ×ˢ {x.2}, hU.prod (isOpen_discrete _), ⟨hx, rfl⟩, ?_, ?_⟩
  · rintro ⟨w, i⟩ ⟨h1, rfl⟩; exact h1
  · rintro ⟨a, i⟩ ⟨ha, rfl⟩ ⟨b, j⟩ ⟨hb, hj⟩
    obtain ⟨σ, h1, h2⟩ := exists_swap hU ha hb
    classical
    let f : Bool → W ≃ₜ W := fun j ↦ if j = x.2 then σ else Homeomorph.refl W
    let e : S ≃ₜ S :=
      { toFun := fun z ↦ (f z.2 z.1, z.2)
        invFun := fun z ↦ ((f z.2).symm z.1, z.2)
        left_inv := fun z ↦ by simp
        right_inv := fun z ↦ by simp
        continuous_toFun := by
          refine (continuous_prod_of_discrete_right.2 fun j ↦ (f j).continuous).prodMk
            continuous_snd
        continuous_invFun := by
          refine (continuous_prod_of_discrete_right.2 fun j ↦ (f j).symm.continuous).prodMk
            continuous_snd }
    refine ⟨e, ?_, fun z hz ↦ ?_⟩
    · have hj' : j = x.2 := hj
      subst hj'
      exact Prod.ext (by simp [e, f, h1]) rfl
    · refine Prod.ext ?_ rfl
      change f z.2 z.1 = z.1
      by_cases hz2 : z.2 = x.2
      · simp only [f, hz2, ite_true]
        exact h2 _ fun h ↦ hz ⟨h, hz2⟩
      · simp [f, hz2]

end TopologyByExample.TamePieces
