/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Buffer
public import TopologyByExample.Theorems.StationContacts.Shift
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# From straight edges to equal-station crossings

Affine position along finite families of vertical lines suffices to put
all pairs with the same station in regions with finitely many affine rules.
The source and the target can be unrelated open charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

open Sweep (Rules)
open Cancellation

variable {X : Type*}
  {F G : V → X} {D U : Set V} {x : V} {ε : ℝ}

/-- An affine formula for the change of coordinates near a point. -/
def Affine (F G : V → X) (x : V) : Prop :=
  ∃ (A : V →ₗ[ℝ] V) (b : V), ∀ᶠ z in 𝓝 x, F z = G (A z + b)

/-- A continuous change of coordinates given by finitely many affine formulas locally. -/
def Modeled (F G : V → X) (x : V) : Prop :=
  ∃ H : V → V, Continuous H ∧ Rules univ H ∧ ∀ᶠ z in 𝓝 x, F z = G (H z)

theorem open_affine (F G : V → X) : IsOpen {p | Affine F G p} := by
  rw [isOpen_iff_eventually]
  rintro p ⟨A, b, h⟩
  exact h.eventually_nhds.mono fun _ h' ↦ ⟨A, b, h'⟩

theorem open_modeled (F G : V → X) : IsOpen {p | Modeled F G p} := by
  rw [isOpen_iff_eventually]
  rintro p ⟨H, hc, hr, h⟩
  exact h.eventually_nhds.mono fun _ h' ↦ ⟨H, hc, hr, h'⟩
theorem Affine.shift {P Q : V ≃ₜ V} (h : Affine F G (P x))
    (hp : Shift P U ε) (hq : Shift Q U ε) : Modeled (F ∘ P) (G ∘ Q) x := by
  obtain ⟨A, b, ha⟩ := h
  refine ⟨fun z ↦ Q.symm (A (P z) + b),
    Q.symm.continuous.comp ((A.continuous_of_finiteDimensional.comp P.continuous).add
      continuous_const),
    hq.rules.symm.after ((Rules.affine univ A b).after hp.rules), ?_⟩
  filter_upwards [P.continuous.continuousAt.eventually ha] with z hz
  rw [comp_apply, comp_apply, Q.apply_symm_apply, hz]

/-- Availability of affine germs along every finite family of levels. -/
def Lines (D U : Set V) (F G : V → X) : Prop :=
  ∀ {A : Set ℝ} {δ : ℝ}, A.Finite → 0 < δ → ∃ L : V ≃ₜ V, Inside L U ∧
    (∀ p, dist (L p) p < δ) ∧ ∀ p ∈ D, ∀ q ∈ D, F p = G (L q) →
      p.1 ∈ A ∨ q.1 ∈ A → Affine F (G ∘ L) p

/-- Pairs of equal station in a panel. -/
def vertical (D : Set V) : Set (V × V) :=
  (D ×ˢ D) ∩ {p | p.1.1 = p.2.1}

theorem compact_vertical (hd : IsCompact D) : IsCompact (vertical D) :=
  (hd.prod hd).inter_right (isClosed_eq continuous_fst.fst continuous_snd.fst)

/-- A perturbation within a prescribed region and tolerance. -/
structure Small (P : V ≃ₜ V) (U : Set V) (ε : ℝ) : Prop where
  /-- Only change points within a compact part of the region. -/
  inside : Inside P U
  /-- Respect the tolerance in the given coordinates. -/
  small : ∀ x, dist (P x) x < ε

theorem Small.trans {P Q : V ≃ₜ V} (hp : Small P U (ε / 2)) (hq : Small Q U (ε / 2)) :
    Small (P.trans Q) U ε := by
  refine ⟨hp.inside.trans hq.inside, fun z ↦ ?_⟩
  rw [Homeomorph.trans_apply]
  exact (dist_triangle _ (P z) _).trans_lt (by linarith only [hp.small z, hq.small (P z)])

variable [TopologicalSpace X] [T2Space X]

/-- Given affine position along finite sets of levels, two small changes of
coordinates suffice for finite affine rules near all equal-station contacts. -/
theorem Lines.position (hl : Lines D U F G) (hf : Continuous F) (hg : Continuous G)
    (hd : IsCompact D) (hp : ∀ p ∈ D, p.2.1 = 0) (hu : IsOpen U)
    (hs : ∀ p ∈ U, p.2.1 = 0 → p ∈ D) (ht : pairs D F G ⊆ U ×ˢ U) (he : 0 < ε) :
    ∃ P Q : V ≃ₜ V, Small P U ε ∧ Small Q U ε ∧
      ∀ p ∈ vertical D, F (P p.1) = G (Q p.2) → Modeled (F ∘ P) (G ∘ Q) p.1 := by
  obtain ⟨K, hk, hku, hk'⟩ := buffer (compact_pairs hd hf hg) hu ht
  obtain ⟨d, h₀, h₁⟩ := control (hd.prod hd) hf hg (isOpen_interior.prod isOpen_interior)
    (fun p hm h ↦ hk' ⟨hm, h⟩)
  let a := min (d / 2) (ε / 2)
  have ha : 0 < a := lt_min (half_pos h₀) (half_pos he)
  obtain ⟨A, hA, ha'⟩ := stagger hk hu hku ha
  obtain ⟨L, hl, hL, hL'⟩ := hl hA ha
  obtain ⟨δ, hδ, hδ'⟩ := line_control (compact_pairs hd hf (hg.comp L.continuous))
    (open_affine F (G ∘ L)) hA (fun p h ↦ hL' _ h.1.1 _ h.1.2 h.2)
  obtain ⟨P, Q, hP, hQ, hh⟩ := ha' δ hδ
  have hb (p : V) : dist (L (Q p)) p < a + a :=
    (dist_triangle _ (Q p) _).trans_lt (add_lt_add (hL _) (hQ.small _))
  have hε : a + a ≤ ε := by linarith only [show a ≤ ε / 2 from min_le_right _ _]
  have hd' : a + a ≤ d := by linarith only [show a ≤ d / 2 from min_le_left _ _]
  refine ⟨P, Q.trans L, ⟨hP.inside, fun p ↦ (hP.small p).trans
    ((min_le_right _ _).trans_lt (half_lt_self he))⟩,
    ⟨hQ.inside.trans hl, fun p ↦ (hb p).trans_le hε⟩, fun p h eq ↦ ?_⟩
  have hpk := h₁ p h.1 _ _ ((hP.small p.1).trans_le (by linarith only [ha, hd']))
    ((hb _).trans_le hd') eq
  obtain ⟨b, hba, hbb⟩ := hh _ (interior_subset hpk.1) _ (interior_subset hpk.2) h.2
  have heq : (P p.1, Q p.2) ∈ pairs D F (G ∘ L) :=
    ⟨⟨hP.maps hp hs h.1.1, hQ.maps hp hs h.1.2⟩, eq⟩
  exact Affine.shift (G := G ∘ L) (Q := Q) (hδ' _ heq b hba hbb) hP hQ

assert_standard_axioms Lines.position

end TopologyByExample.FixedPointIndex.StationContacts
