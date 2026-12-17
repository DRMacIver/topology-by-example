/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin037
import Mathlib.Tactic.TypeStar

/-!
# Recognizing translations by incidence

If a homeomorphism fixes the identity, it can only invert individual elements.
In an abelian group it either inverts every element or fixes every element. A
suitable initial set of labels rules out inversion. Two noncommuting involutions
give another way to force rigidity of the point stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G] {S : Set G}

/-- Every homeomorphism fixing the identity fixes all points. -/
def Sharp (S : Set G) : Prop :=
  ∀ f : Point S ≃ₜ Point S, f ⟨1⟩ = ⟨1⟩ → ∀ x, f x = x

private theorem shift_form (h : Sharp S) (f : Point S ≃ₜ Point S) :
    ∃ g : G, ∀ x, (f x).val = g * x.val := by
  let g := (f ⟨1⟩).val
  let e := f.trans (left S g⁻¹)
  have he : e ⟨1⟩ = ⟨1⟩ := Point.ext (show g⁻¹ * g = 1 from inv_mul_cancel _)
  refine ⟨g, fun x ↦ ?_⟩
  have hx : g⁻¹ * (f x).val = x.val := congrArg Point.val (h e he x)
  rw [← hx, mul_inv_cancel_left]

/-- The action is sharply transitive. -/
theorem unique (h : Sharp S) : UniquelyHomogeneousSpace (Point S) where
  out x y := by
    obtain ⟨f, hf⟩ := (homogeneous (S := S)).out x y
    refine ⟨f, hf, fun g hg ↦ ?_⟩
    obtain ⟨a, ha⟩ := shift_form h f
    obtain ⟨b, hb⟩ := shift_form h g
    have he : a = b := mul_right_cancel ((ha x).symm.trans (by rw [hf, ← hg, hb]))
    apply Homeomorph.ext
    intro z
    exact Point.ext ((hb z).trans (by rw [ha, he]))

/-- Complements of points are compact and open, so the homeomorphism group
with the compact-open topology is discrete. -/
theorem compactOpen (h : Sharp S) : CompactOpenHomeoGroup (Point S) := by
  let X := Point S
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let o : X := ⟨1⟩
  have hd : DiscreteTopology (X ≃ₜ X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    have hs : {f} = {g : X ≃ₜ X | MapsTo g {o}ᶜ {f o}ᶜ} := by
      ext g
      constructor
      · rintro rfl x hx he
        exact hx (g.injective he)
      · intro hg
        have he : g.symm (f o) = o := by
          by_contra hn
          exact hg (show g.symm (f o) ∈ ({o}ᶜ : Set X) from hn) (g.apply_symm_apply _)
        exact ((unique h).out o (f o)).unique (g.symm_apply_eq.mp he).symm rfl
    rw [hs]
    have hk : IsCompact ({o}ᶜ : Set X) := noetherianSpace_iff_isCompact.mp noetherian _
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hk
      (isClosed_singleton (x := f o)).isOpen_compl).preimage continuous_induced_dom
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

/-- Left translations commute if the underlying group is commutative. -/
theorem abelian {A : Type*} [CommGroup A] {T : Set A} (h : Sharp T) :
    AbelianHomeomorphismGroup (Point T) where
  out f g := by
    obtain ⟨a, ha⟩ := shift_form h f
    obtain ⟨b, hb⟩ := shift_form h g
    apply Homeomorph.ext
    intro x
    apply Point.ext
    change (g (f x)).val = (f (g x)).val
    rw [ha, hb, ha, hb, mul_left_comm]

/-- Noncommuting elements give noncommuting translations. -/
theorem not_abelian {a b : G} (hne : a * b ≠ b * a) : ¬ AbelianHomeomorphismGroup (Point S) := by
  intro h
  have he := DFunLike.congr_fun (h.out (left S b) (left S a)) ⟨1⟩
  exact hne (by simpa [left] using congrArg Point.val he)

/-- Translations of a Boolean group can interchange any pair of points. -/
theorem bihomogeneous (hi : ∀ a : G, a⁻¹ = a) : BihomogeneousSpace (Point S) where
  out x y := by
    let a := y.val * x.val⁻¹
    refine ⟨left S a, Point.ext (show a * x.val = y.val by simp [a]), Point.ext ?_⟩
    change a * y.val = x.val
    rw [← hi a]
    simp [a, mul_assoc]

/-- A noninvolutory element cannot be interchanged with the identity. -/
theorem not_bihomogeneous (h : Sharp S) {a : G} (hne : a⁻¹ ≠ a) :
    ¬ BihomogeneousSpace (Point S) := by
  intro hb
  obtain ⟨f, hf, hg⟩ := hb.out ⟨1⟩ ⟨a⟩
  obtain ⟨b, he⟩ := shift_form h f
  have he' : b = a := by simpa [hf] using (he ⟨1⟩).symm
  subst b
  have haa : a * a = 1 := by simpa [hg] using (he ⟨a⟩).symm
  exact hne (mul_right_cancel ((inv_mul_cancel a).trans haa.symm))

private theorem iterate_val (f : Point S ≃ₜ Point S) {g : G} (hg : ∀ x, (f x).val = g * x.val)
    (n : ℕ) (x : Point S) : (f^[n] x).val = g ^ n * x.val := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', hg, ih, pow_succ', mul_assoc]

/-- Finite orders in the group give finite orders of all homeomorphisms. -/
theorem torsion (h : Sharp S) (ht : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup (Point S) where
  out f := by
    obtain ⟨g, hg⟩ := shift_form h f
    obtain ⟨n, hn, he⟩ := ht g
    refine ⟨n, hn, funext fun x ↦ Point.ext ?_⟩
    rw [iterate_val f hg, he, one_mul]; rfl

/-- An element of infinite order gives a homeomorphism of infinite order. -/
theorem not_torsion {g : G} (ht : ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup (Point S) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out (left S g)
  have hi := iterate_val (left S g) (g := g) (fun _ ↦ rfl) n ⟨1⟩
  rw [he] at hi
  exact ht n hn (by simpa using hi.symm)

variable [Infinite G]

private theorem sign (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S)
    (hf : f ⟨1⟩ = ⟨1⟩) (x : Point S) : f x = x ∨ (f x).val = x.val⁻¹ := by
  simpa [hf, Point.ext_iff] using preserves h hc f ⟨1⟩ x

/-- Boolean labels force each normalized homeomorphism to be the identity. -/
theorem sharp_boolean (h : Labels S) (hc : FC G) (hi : ∀ x : G, x⁻¹ = x) : Sharp S := by
  intro f hf x
  exact (sign h hc f hf x).elim id fun e ↦ Point.ext (e.trans (hi _))

private theorem mixed (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S)
    (hf : f ⟨1⟩ = ⟨1⟩) (x y : Point S) (hx : f x ≠ x) (hy : f y = y) :
    x.val * y.val = y.val⁻¹ * x.val := by
  have he := (sign h hc f hf x).resolve_left hx
  have hp := preserves h hc f x y
  rw [he, hy, inv_inv, mul_inv_rev, inv_inv] at hp
  exact hp.resolve_left fun e ↦ hx (Point.ext (he.trans (mul_right_cancel e).symm))

/-- In the abelian case a point moved by a normalized homeomorphism forces
global inversion, which is ruled out by the initial choice of labels. -/
theorem sharp_asymmetric {A : Type*} [CommGroup A] [Infinite A] {T : Set A} (h : Labels T)
    (ha : ∀ a : A, ∃ x ∈ T, a * x⁻¹ ∉ T) : Sharp T := by
  intro f hf x
  by_contra hx
  have hinv (y : Point T) : (f y).val = y.val⁻¹ := by
    rcases sign h (fc_comm A) f hf y with hy | hy
    · have he := mixed h (fc_comm A) f hf x y hx hy
      rw [mul_comm] at he
      rw [hy]
      exact mul_right_cancel he
    · exact hy
  obtain ⟨g, hg⟩ := map_block h (fc_comm A) f 1
  obtain ⟨a, ha', hn⟩ := ha g⁻¹
  have hm : f ⟨a⟩ ∈ block T g := hg ▸ mem_image_of_mem f (show (⟨a⟩ : Point T) ∈ block T 1 by
    simpa [block] using ha')
  exact hn (by simpa [block, hinv] using hm)

private theorem commutes (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S)
    (hf : f ⟨1⟩ = ⟨1⟩) (x : Point S) (hx : f x ≠ x) {a : G} (ha : a⁻¹ = a) :
    x.val * a = a * x.val := by
  have hy : f ⟨a⟩ = ⟨a⟩ := (sign h hc f hf ⟨a⟩).elim id (fun e ↦ Point.ext (e.trans ha))
  simpa only [ha] using mixed h hc f hf x ⟨a⟩ hx hy

/-- Two noncommuting involutions force a trivial stabilizer. -/
theorem sharp_involutions (h : Labels S) (hc : FC G) {a b : G} (ha : a⁻¹ = a) (hb : b⁻¹ = b)
    (hne : a * b ≠ b * a) : Sharp S := by
  intro f hf x
  by_contra hx
  have hy : f ⟨a * b⟩ = ⟨a * b⟩ := by
    by_contra hy
    have he : a * b * a = a * (a * b) := commutes h hc f hf _ hy ha
    rw [mul_assoc] at he
    exact hne (mul_left_cancel he.symm)
  have he : x.val * (a * b) = (a * b)⁻¹ * x.val := mixed h hc f hf x _ hx hy
  rw [← mul_assoc, commutes h hc f hf x hx ha, mul_assoc, commutes h hc f hf x hx hb,
    ← mul_assoc, mul_inv_rev, ha, hb] at he
  exact hne (mul_right_cancel he)

end TopologyByExample.Spaces.Incidence
