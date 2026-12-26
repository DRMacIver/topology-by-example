/-
Copyright (c) 2026 Deklan Webster and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.SmallCover.CubeQuotient
public import TopologyByExample.Spaces.CWConnectedSumMarked

/-!
# Cells of the quotient of a cubical space

A cube of the cubical space of a finite graph is given by a clique, whose coordinates are free,
and by the signs of the remaining coordinates. A group of sign changes permutes the cubes. If
the action is free, then the open cubes embed in the quotient, and one cube from each orbit
gives a finite cell structure.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
The cell decomposition was exposed separately by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.CubeManifold

variable {V : Type} {adj : V → V → Prop}

variable (adj) in
/-- A clique together with signs. Only the signs off the clique matter. -/
abbrev Cell : Type :=
  {p : Finset V × (V → ℤˣ) // ∀ u ∈ p.1, ∀ v ∈ p.1, u ≠ v → adj u v}

instance [Finite V] : Finite (Cell adj) := Subtype.finite

variable [DecidableEq V]

/-- The point of a cube with given free coordinates. -/
def Cell.fun (c : Cell adj) (t : Fin c.val.1.card → ℝ) (u : V) : ℝ :=
  if h : u ∈ c.val.1 then t (c.val.1.equivFin ⟨u, h⟩) else ((c.val.2 u : ℤ) : ℝ)

theorem coord_le {n : ℕ} {t : Fin n → ℝ} (ht : t ∈ closedBall 0 1) (i : Fin n) : |t i| ≤ 1 := by
  have := (norm_le_pi_norm t i).trans (mem_closedBall_zero_iff.mp ht)
  simpa using this

theorem coord_lt {n : ℕ} {t : Fin n → ℝ} (ht : t ∈ ball 0 1) (i : Fin n) : |t i| < 1 := by
  have := (norm_le_pi_norm t i).trans_lt (mem_ball_zero_iff.mp ht)
  simpa using this

theorem Cell.mem (c : Cell adj) {t : Fin c.val.1.card → ℝ} (ht : t ∈ closedBall 0 1) :
    c.fun t ∈ Cubes adj univ := by
  refine mem_of_clique {u | u ∈ c.val.1} (fun u ↦ ?_) (fun u hu ↦ absurd (mem_univ u) hu)
    c.property fun u hu ↦ show u ∈ c.val.1 from ?_
  · unfold Cell.fun
    split_ifs
    · exact coord_le ht _
    · exact (unit_abs _).le
  · by_contra h
    apply hu
    rw [Cell.fun, dite_eq_right h]
    exact unit_abs _

open scoped Classical in
/-- The characteristic map of a cube, with an arbitrary value outside the closed ball. -/
def Cell.map (c : Cell adj) (t : Fin c.val.1.card → ℝ) : Full adj :=
  if h : t ∈ closedBall 0 1 then ⟨c.fun t, c.mem h⟩ else ⟨1, one_mem⟩

theorem Cell.map_val (c : Cell adj) {t : Fin c.val.1.card → ℝ} (ht : t ∈ closedBall 0 1) :
    (c.map t).val = c.fun t := by
  rw [Cell.map, dite_eq_left ht]

theorem Cell.continuousOn (c : Cell adj) : ContinuousOn c.map (closedBall 0 1) := by
  rw [continuousOn_iff_continuous_domRestrict]
  have : (closedBall 0 1).domRestrict c.map = fun t ↦ ⟨c.fun t.val, c.mem t.property⟩ := by
    funext t
    exact Subtype.ext (c.map_val t.property)
  rw [this]
  refine Continuous.subtype_mk (continuous_pi fun u ↦ ?_) _
  unfold Cell.fun
  split_ifs with h
  · exact (continuous_apply _).comp continuous_subtypeVal
  · exact continuous_const

theorem Cell.free_iff (c : Cell adj) {t : Fin c.val.1.card → ℝ} (ht : t ∈ ball 0 1) (u : V) :
    |(c.map t).val u| ≠ 1 ↔ u ∈ c.val.1 := by
  rw [c.map_val (ball_subset_closedBall ht), Cell.fun]
  by_cases h : u ∈ c.val.1
  · rw [dite_eq_left h]
    exact iff_of_true (coord_lt ht _).ne h
  · rw [dite_eq_right h]
    exact iff_of_false (fun a ↦ a (unit_abs _)) h

omit [DecidableEq V] in
theorem abs_smul (g : V → ℤˣ) (x : Full adj) (u : V) : |(g • x).val u| = |x.val u| := by
  rw [smul_val, abs_mul, unit_abs, one_mul]

variable (G : Subgroup (V → ℤˣ))

/-- Cubes with the same free coordinates and signs exchanged by the group. -/
def cellSetoid : Setoid (Cell adj) where
  r c c' := c.val.1 = c'.val.1 ∧ ∃ g ∈ G, ∀ u ∉ c.val.1, c'.val.2 u = g u * c.val.2 u
  iseqv := by
    refine ⟨fun c ↦ ⟨rfl, 1, G.one_mem, by simp⟩, ?_, ?_⟩
    · rintro c c' ⟨h, g, hg, hu⟩
      refine ⟨h.symm, g⁻¹, G.inv_mem hg, fun u hc ↦ ?_⟩
      rw [hu u (h ▸ hc), Pi.inv_apply, inv_mul_cancel_left]
    · rintro c c' c'' ⟨h, g, hg, hu⟩ ⟨h', g', hg', hu'⟩
      refine ⟨h.trans h', g' * g, G.mul_mem hg' hg, fun u hc ↦ ?_⟩
      rw [hu' u (h ▸ hc), hu u hc, Pi.mul_apply, mul_assoc]

/-- Points of open cubes in one orbit belong to equivalent cubes. -/
theorem rel_of_smul {c c' : Cell adj} {t : Fin c.val.1.card → ℝ} {t' : Fin c'.val.1.card → ℝ}
    (ht : t ∈ ball 0 1) (ht' : t' ∈ ball 0 1) {g : V → ℤˣ} (hg : g ∈ G)
    (h : g • c.map t = c'.map t') : (cellSetoid G).r c c' := by
  have hF : c.val.1 = c'.val.1 := by
    ext u
    rw [← c.free_iff ht, ← c'.free_iff ht', ← h, abs_smul]
  refine ⟨hF, g, hg, fun u hu ↦ ?_⟩
  have he := congrFun (congrArg Subtype.val h) u
  rw [smul_val, c.map_val (ball_subset_closedBall ht),
    c'.map_val (ball_subset_closedBall ht'), Cell.fun, Cell.fun, dite_eq_right hu,
    dite_eq_right (hF ▸ hu)] at he
  exact Units.ext (by exact_mod_cast he.symm)

variable {G}

omit [DecidableEq V] in
/-- Equal quotient points differ by one of the permitted sign changes. -/
theorem eq_orbit {x y : Full adj} (h : proj G x = proj G y) :
    ∃ g ∈ G, g • x = y := by
  obtain ⟨g, hg⟩ := (MulAction.orbitRel_apply.mp (Quotient.exact h.symm))
  exact ⟨g.val, g.property, hg⟩

/-- The characteristic disks of the quotient, one for each orbit of cubes. -/
def decomposition [Finite V] (hf : Free adj G) :
    CWConnectedSum.Decomposition (Base adj G) (Quotient (cellSetoid (adj := adj) G)) := by
  classical
  have := Fintype.ofFinite V
  refine CWConnectedSum.Decomposition.ofDisks
    (fun i ↦ i.out.val.1.card) (fun i ↦ proj G ∘ i.out.map) (fun i ↦ ?_) (fun i ↦ ?_) ?_ ?_ ?_
  · exact continuous_quot_mk.comp_continuousOn i.out.continuousOn
  · intro t ht t' ht' h
    obtain ⟨g, hg, hh⟩ := eq_orbit h
    have hg1 : g = 1 := by
      refine hf g hg fun u v huv hu hv ↦ ?_
      have key (u : V) (hu : g u ≠ 1) : u ∈ i.out.val.1 := by
        by_contra hc
        have he := congrFun (congrArg Subtype.val hh) u
        rw [smul_val, i.out.map_val (ball_subset_closedBall ht),
          i.out.map_val (ball_subset_closedBall ht'), Cell.fun, Cell.fun, dite_eq_right hc,
          dite_eq_right hc] at he
        have he' : g u * i.out.val.2 u = i.out.val.2 u := Units.ext (by exact_mod_cast he)
        exact hu (mul_eq_right.mp he')
      exact i.out.property u (key u hu) v (key v hv) huv
    rw [hg1, one_smul] at hh
    funext k
    have he := congrFun (congrArg Subtype.val hh) (i.out.val.1.equivFin.symm k).val
    rw [i.out.map_val (ball_subset_closedBall ht),
      i.out.map_val (ball_subset_closedBall ht'), Cell.fun, Cell.fun,
      dite_eq_left (i.out.val.1.equivFin.symm k).property,
      dite_eq_left (i.out.val.1.equivFin.symm k).property] at he
    simpa using he
  · intro i j t t' ht ht' h
    obtain ⟨g, hg, hh⟩ := eq_orbit h
    exact Quotient.out_equiv_out.mp (rel_of_smul G ht ht' hg hh)
  · intro x
    obtain ⟨y, rfl⟩ := Quotient.exists_rep x
    let c : Cell adj := ⟨(({u | |y.val u| ≠ 1} : Finset V), fun u ↦ if y.val u = -1 then -1 else 1),
      fun u hu v hv huv ↦ y.property.2.2 u v huv (by simpa using hu) (by simpa using hv)⟩
    have hc (u : V) (hu : u ∉ c.val.1) : ((c.val.2 u : ℤ) : ℝ) = y.val u := by
      have : |y.val u| = 1 := by simpa [c] using hu
      rcases (abs_eq zero_le_one).mp this with a | a
      · norm_num [c, a]
      · norm_num [c, a]
    let i : Quotient (cellSetoid (adj := adj) G) := @Quotient.mk _ (cellSetoid G) c
    obtain ⟨hF, g, hg, hs⟩ : (cellSetoid G).r c i.out :=
      (cellSetoid G).iseqv.symm (Quotient.mk_out (s := cellSetoid G) c)
    let t : Fin i.out.val.1.card → ℝ := fun k ↦ (g • y).val (i.out.val.1.equivFin.symm k).val
    have ht : t ∈ ball 0 1 := by
      rw [mem_ball_zero_iff]
      refine (pi_norm_lt_iff zero_lt_one).mpr fun k ↦ ?_
      change |(g • y).val _| < 1
      rw [abs_smul]
      refine lt_of_le_of_ne (y.property.1 _) ?_
      have := (Finset.ext_iff.mp hF _).mpr (i.out.val.1.equivFin.symm k).property
      simpa [c] using this
    refine ⟨i, t, ht, ?_⟩
    have he : i.out.map t = g • y := by
      apply Subtype.ext
      funext u
      rw [i.out.map_val (ball_subset_closedBall ht), Cell.fun]
      by_cases hu : u ∈ i.out.val.1
      · rw [dite_eq_left hu]
        simp [t]
      · rw [dite_eq_right hu, hs u (hF ▸ hu), smul_val, ← hc u (hF ▸ hu)]
        push_cast
        rfl
    change proj G (i.out.map t) = proj G y
    rw [he]
    exact Quotient.sound ⟨⟨g, hg⟩, rfl⟩
  · intro i j t t' ht ht' h
    obtain ⟨g, hg, hh⟩ := eq_orbit h
    have htc : t ∈ closedBall 0 1 := sphere_subset_closedBall ht
    have hsub (u : V) (hu : u ∈ j.out.val.1) : |(i.out.map t).val u| ≠ 1 := by
      rw [← abs_smul g, hh]
      exact (j.out.free_iff ht' u).mpr hu
    have hsub' (u : V) (hu : u ∈ j.out.val.1) : u ∈ i.out.val.1 := by
      by_contra hc
      apply hsub u hu
      rw [i.out.map_val htc, Cell.fun, dite_eq_right hc]
      exact unit_abs _
    obtain ⟨k, hk⟩ : ∃ k, |t k| = 1 := by
      by_contra! hne
      have : ‖t‖ < 1 := (pi_norm_lt_iff zero_lt_one).mpr fun k ↦
        lt_of_le_of_ne (coord_le htc k) (hne k)
      exact this.ne (mem_sphere_zero_iff_norm.mp ht)
    refine Finset.card_lt_card (Finset.ssubset_iff_of_subset hsub' |>.mpr
      ⟨(i.out.val.1.equivFin.symm k).val, (i.out.val.1.equivFin.symm k).property, fun hu ↦ ?_⟩)
    apply hsub _ hu
    rw [i.out.map_val htc, Cell.fun, dite_eq_left (i.out.val.1.equivFin.symm k).property]
    simpa using hk

omit [DecidableEq V] in
/-- One cube from each orbit gives a finite cell structure of the quotient. -/
theorem cwComplexSpace [Finite V] (hf : Free adj G) : CWComplexSpace (Base adj G) := by
  classical
  exact (decomposition hf).cw

end TopologyByExample.CubeManifold
