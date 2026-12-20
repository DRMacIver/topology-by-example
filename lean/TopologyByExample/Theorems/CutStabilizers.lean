/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitCutPoint
import all TopologyByExample.Theorems.OrbitCutPoint
import all TopologyByExample.Theorems.CutPointOrbits
public import TopologyByExample.Theorems.CompactClosuresAndCuts
import Mathlib.Topology.Piecewise
import Mathlib.Tactic.TypeStar

/-!
# Stabilizers in the presence of a fixed cut point

If the whole group fixes a cut point and the stabilizer of a point is trivial,
a side missing that point meets each orbit at most once. With finitely many
orbits this forces an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CutStabilizers

variable {X : Type*} [TopologicalSpace X] {p x : X} {A B : Set X}

private theorem front_inter (ha : frontier A ⊆ {p}) (hb : frontier B ⊆ {p}) :
    frontier (A ∩ B) ⊆ {p} := by
  intro z hz
  rcases frontier_inter_subset _ _ hz with h | h
  · exact ha h.1
  exact hb h.2

private theorem front_pre (ha : frontier A ⊆ {p}) (h : X ≃ₜ X) (hp : h p = p) :
    frontier (h ⁻¹' A) ⊆ {p} := by
  rw [← h.preimage_frontier]
  exact fun _ hz ↦ h.injective ((show h _ = p from ha hz).trans hp.symm)

-- A clopen piece off the cut point cannot be exchanged with a disjoint
-- translate if both miss a point with trivial stabilizer.
private theorem no_swap (hx : ∀ k : X ≃ₜ X, k x = x → k = Homeomorph.refl X)
    (ha : frontier A ⊆ {p}) (h : X ≃ₜ X) (hp : h p = p)
    (hd : ∀ z ∈ A, h z ∉ A) (hm : x ∉ A) (hn : h.symm x ∉ A) :
    ∀ z, z ∉ A := by
  classical
  let B := h.symm ⁻¹' A
  have hi : h.symm p = p := h.symm_apply_eq.mpr hp.symm
  have hb : frontier B ⊆ {p} := front_pre ha _ hi
  have hdisj (z : X) (hz : z ∈ A) : z ∉ B := by
    intro hz'
    exact hd _ hz' (by rwa [h.apply_symm_apply])
  let f := A.piecewise (h : X → X) (B.piecewise h.symm id)
  have hf : Continuous f := by
    refine h.continuous.piecewise ?_ (h.symm.continuous.piecewise ?_ continuous_id)
    · intro y hy
      have he : y = p := ha hy
      rw [he, hp]
      by_cases hm' : p ∈ B <;> simp [piecewise, hm', hi]
    · exact fun y hy ↦ by rw [show y = p from hb hy, hi, id]
  have hleft (z : X) (hz : z ∈ A) : f z = h z := piecewise_eq_of_mem _ _ _ hz
  have hright (z : X) (hz : z ∈ B) : f z = h.symm z := by
    have ha' : z ∉ A := fun h' ↦ hdisj z h' hz
    simp [f, piecewise, ha', hz]
  have hother (z : X) (hz : z ∉ A) (hz' : z ∉ B) : f z = z := by
    simp [f, piecewise, hz, hz']
  have hf' : Function.Involutive f := by
    intro z
    by_cases ha' : z ∈ A
    · rw [hleft _ ha', hright _ (show h z ∈ B by simpa [B]), h.symm_apply_apply]
    by_cases hb' : z ∈ B
    · rw [hright _ hb', hleft _ hb', h.apply_symm_apply]
    rw [hother _ ha' hb', hother _ ha' hb']
  let k : X ≃ₜ X := ⟨⟨f, f, hf', hf'⟩, hf, hf⟩
  intro z hz
  have he : k z = z := by rw [hx k (hother _ hm hn)]; rfl
  have hfix : h z = z := (hleft z hz).symm.trans he
  exact hd _ hz (by rwa [hfix])

private theorem stay (hx : ∀ k : X ≃ₜ X, k x = x → k = Homeomorph.refl X)
    (ha : frontier A ⊆ {p}) (hm : x ∉ A) (h : X ≃ₜ X) (hp : h p = p)
    (z : X) (hz : z ∈ A) (hh : h z ∈ A) : h (h z) ∈ A := by
  let D := A ∩ h ⁻¹' A
  have hf : frontier D ⊆ {p} := front_inter ha (front_pre ha _ hp)
  have he : frontier (D ∩ h ⁻¹' Dᶜ) ⊆ {p} :=
    front_inter hf (front_pre (by rwa [frontier_compl]) _ hp)
  have hs (u : X) (hu : u ∈ D ∩ h ⁻¹' Dᶜ) : h u ∉ D ∩ h ⁻¹' Dᶜ :=
    fun h' ↦ hu.2 h'.1
  by_contra hn
  apply no_swap hx he h hp hs (fun h' ↦ hm h'.1.1) ?_ z ⟨⟨hz, hh⟩, fun h' ↦ hn h'.2⟩
  exact fun h' ↦ hm (by simpa using (show h (h.symm x) ∈ A from h'.1.2))

private theorem injective_on_side (hx : ∀ k : X ≃ₜ X, k x = x → k = Homeomorph.refl X)
    (ha : frontier A ⊆ {p}) (hm : x ∉ A)
    (fixed : ∀ (h : X ≃ₜ X) (y : X), y ∈ A → h y ∈ A → h p = p) :
    InjOn (Quotient.mk (homeoOrbitSetoid X)) A := by
  classical
  rintro y hy z hz he
  obtain ⟨h, rfl⟩ := Quotient.exact he
  have hp := fixed h y hy hz
  have hp' : h.symm p = p := h.symm_apply_eq.mpr hp.symm
  let D := A ∩ h ⁻¹' A
  have hf : frontier D ⊆ {p} := front_inter ha (front_pre ha _ hp)
  have hi (u : X) : h u ∈ D ↔ u ∈ D := by
    constructor
    · rintro ⟨hu, hu'⟩
      refine ⟨?_, hu⟩
      have hv := stay hx ha hm h.symm hp' (h (h u)) hu' (by simpa using hu)
      simpa using hv
    exact fun hu ↦ ⟨hu.2, stay hx ha hm h hp u hu.1 hu.2⟩
  have hj (u : X) : h.symm u ∈ D ↔ u ∈ D := by
    simpa only [h.apply_symm_apply] using (hi (h.symm u)).symm
  have hf' (e : X ≃ₜ X) (he : e p = p) : Continuous (D.piecewise e id) := by
    refine e.continuous.piecewise ?_ continuous_id
    exact fun u hu ↦ by simp [show u = p from hf hu, he]
  let k : X ≃ₜ X :=
    { toFun := D.piecewise h id
      invFun := D.piecewise h.symm id
      left_inv := fun u ↦ by by_cases hu : u ∈ D <;> simp [piecewise, hu, hi]
      right_inv := fun u ↦ by by_cases hu : u ∈ D <;> simp [piecewise, hu, hj]
      continuous_toFun := hf' h hp
      continuous_invFun := hf' h.symm hp' }
  have hk : k = Homeomorph.refl X :=
    hx k (piecewise_eq_of_notMem D h id (show x ∉ D from fun hu ↦ hm hu.1))
  have hy' : k y = h y := piecewise_eq_of_mem D h id (show y ∈ D from ⟨hy, hz⟩)
  rwa [hk] at hy'

private theorem sides [PreconnectedSpace X] (hi : ¬ HasIsolatedPoint X)
    (hp : ¬ IsPreconnected ({p}ᶜ : Set X)) :
    ∃ L R : Set X, IsOpen L ∧ IsOpen R ∧ L.Nonempty ∧ R.Nonempty ∧
      L ∪ R = {p}ᶜ ∧ Disjoint L R := by
  unfold IsPreconnected at hp
  push Not at hp
  obtain ⟨L, R, hl, hr, hc, ⟨u, hu, huL⟩, ⟨v, hv, hvR⟩, hd⟩ := hp
  have hd' : Disjoint L R := by
    by_contra hn
    have he : L ∩ R = {p} := by
      have hs : L ∩ R ⊆ {p} := by
        intro z hz
        by_contra hz'
        exact notMem_empty z (hd ▸ (show z ∈ ({p} : Set X)ᶜ ∩ (L ∩ R) from ⟨hz', hz⟩))
      obtain ⟨z, hz⟩ := not_disjoint_iff_nonempty_inter.mp hn
      exact hs.antisymm (singleton_subset_iff.mpr ((show z = p from hs hz) ▸ hz))
    exact hi ⟨p, he ▸ hl.inter hr⟩
  have hmiss : p ∉ L ∪ R := by
    intro h
    obtain ⟨z, -, hz⟩ := isPreconnected_univ L R hl hr (by grind)
      ⟨u, mem_univ u, huL⟩ ⟨v, mem_univ v, hvR⟩
    exact disjoint_left.mp hd' hz.1 hz.2
  exact ⟨L, R, hl, hr, ⟨u, huL⟩, ⟨v, hvR⟩,
    Subset.antisymm (fun z hz e ↦ hmiss ((show z = p from e) ▸ hz)) hc, hd'⟩

variable [FinitelyManyOrbitsSpace X]

private theorem stabilizer_on_side (hi : ¬ HasIsolatedPoint X)
    (ha : IsOpen A) (hb : IsOpen B) (hne : A.Nonempty) (hc : A ∪ B = {p}ᶜ)
    (hd : Disjoint A B) (hm : x ∉ A)
    (fixed : ∀ (h : X ≃ₜ X) (y : X), y ∈ A → h y ∈ A → h p = p) :
    ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  by_contra! hx
  refine hi (OrbitCutPoint.isolated_of_open ha hne (injective_on_side hx ?_ hm fixed))
  intro z hz
  by_contra hn
  have hb' : z ∈ B := (show z ∈ A ∪ B by rw [hc]; exact hn).resolve_left
    (by simpa [ha.interior_eq] using hz.2)
  exact disjoint_left.mp (hd.symm.closure_right hb) hb' hz.1

/-- In a preconnected space without isolated points and with finitely many orbits,
a cut point fixed by every homeomorphism forces nontrivial point stabilizers. -/
theorem of_fixed [PreconnectedSpace X] (hi : ¬ HasIsolatedPoint X)
    (hp : ¬ IsPreconnected ({p}ᶜ : Set X)) (fixed : ∀ h : X ≃ₜ X, h p = p) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  obtain ⟨L, R, hl, hr, hn, hn', hc, hd⟩ := sides hi hp
  by_cases hm : x ∈ L
  · exact stabilizer_on_side hi hr hl hn' ((union_comm ..).trans hc) hd.symm
      (disjoint_left.mp hd hm) (fun h _ _ _ ↦ fixed h)
  exact stabilizer_on_side hi hl hr hn hc hd hm (fun h _ _ _ ↦ fixed h)

variable [HasCutPoint X]

/-- A torsion group cannot move the cut point into both sides. On a side
missing the orbit the same patching argument gives nontrivial stabilizers. -/
theorem of_torsion [TorsionHomeomorphismGroup X] (hi : ¬ HasIsolatedPoint X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  by_cases h : ∀ g : X ≃ₜ X, g p = p
  · exact of_fixed hi hp h
  push Not at h
  obtain ⟨g, hg⟩ := h
  intro x
  have aux {A B : Set X} (ho : IsOpen A) (hb : IsOpen B) (ha : A.Nonempty)
      (hc : A ∪ B = {p}ᶜ) (hd : Disjoint A B) (hgp : g p ∈ B) :
      ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
    have hs : SeparatedPair A B := ⟨hd.closure_right ho, hd.symm.closure_right hb⟩
    have hmiss (e : X ≃ₜ X) : e p ∉ A :=
      fun he ↦ CutPointSpace.not_separated_in_orbit hc hs e g he hgp
    have disj (e : X ≃ₜ X) (he : e p ≠ p) {y : X} (hy : y ∈ A) : e y ∉ A := by
      have heb := (show e p ∈ A ∪ B by rw [hc]; exact he).resolve_left (hmiss e)
      intro hey
      have h := CutPointSpace.opposite_side ((union_comm ..).trans hc) hs.symm e heb
        (mem_image_of_mem e.symm (mem_insert_of_mem p hey))
      rw [e.symm_apply_apply] at h
      exact disjoint_left.mp hd hy h
    have hfix (e : X ≃ₜ X) (y : X) (hy : y ∈ A) (hey : e y ∈ A) : e p = p :=
      by_contra fun he ↦ disj e he hy hey
    by_cases hx : x ∈ A
    · obtain ⟨e, he, hne⟩ := stabilizer_on_side hi ho hb ha hc hd (disj g hg hx) hfix
      refine ⟨(g.trans e).trans g.symm, by simp [he], fun h ↦ hne ?_⟩
      ext y
      have eq := congrArg (fun k : X ≃ₜ X ↦ k (g.symm y)) h
      exact g.symm.injective (by simpa using eq)
    exact stabilizer_on_side hi ho hb ha hc hd hx hfix
  obtain ⟨L, R, hl, hr, hn, hn', hc, hd⟩ := sides hi hp
  rcases (show g p ∈ L ∪ R by rw [hc]; exact hg) with h | h
  · exact aux hr hl hn' ((union_comm ..).trans hc) hd.symm h
  exact aux hl hr hn hc hd h

variable [AbelianHomeomorphismGroup X]
variable [NowhereLocallyCompactSpace X] [PathPreconnectedSpace X] [LocallyConnectedSpace X]

omit [FinitelyManyOrbitsSpace X] [HasCutPoint X] [AbelianHomeomorphismGroup X]
    [PathPreconnectedSpace X] [LocallyConnectedSpace X] in
private theorem not_isolated : ¬ HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  have he := NowhereLocallyCompactSpace.out _ (isCompact_singleton (x := x))
  exact (singleton_nonempty x).ne_empty (hx.interior_eq.symm.trans he)

/-- The same conclusion follows when compact sets have compact closures. -/
theorem of_compactClosure (hc : ∀ ⦃K : Set X⦄, IsCompact K → IsCompact (closure K)) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  exact of_fixed not_isolated hp (OrbitIntervals.fixes_cut_of_compactClosure hc hp)

/-- It also suffices to separate closed points from closed discrete sets. -/
theorem of_separates [T0Space X] (hs : OrbitIntervals.SeparatesClosedPoints X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  exact of_fixed not_isolated hp (OrbitIntervals.fixes_cut hs hp)

end TopologyByExample.CutStabilizers
