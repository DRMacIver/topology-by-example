/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpaceProperties.LineTwoOriginsPowerArc
public import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
public import TopologyByExample.Theorems.SparseTwin075
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.TinyBundle016
public import TopologyByExample.Theorems.TinyBundle025
public import TopologyByExample.Theorems.TinyBundle058
public import TopologyByExample.Theorems.PathlessPlacement

/-!
# A locally connected union of arcless sine continua

Use the first interval coordinate of the sine-insertion continuum. Outside countably
many selected levels this coordinate determines a thread. Folding the interval about
an unselected value gives a height with an ordinary zero level, so countably many copies
can be placed densely in metric balls with their exceptional levels disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SineContinuumNetwork

open LocalPathless

section Seed

open SineInsertionConstruction SineInsertion SequentialInverseLimit

private theorem zero_unique {x y : Space} (h : x.val 0 ∉ (stage 0).selected)
    (e : x.val 0 = y.val 0) : x = y := by
  have he (n : ℕ) : x.val n ∉ (stage n).selected ∧ x.val n = y.val n := by
    induction n with
    | zero => exact ⟨h, e⟩
    | succ n ih =>
      constructor
      · intro hh
        obtain ⟨d, t, _, hd⟩ := mem_iUnion.mp hh
        apply ih.1
        rw [← x.property n, ← hd]
        exact d.property
      · have hs : (bonding n ⁻¹' {x.val n}).Subsingleton := by
          change (simultaneousProjection (stage n).selected ⁻¹' {x.val n}).Subsingleton
          rw [simultaneousFiber_eq_singleton _ ih.1]
          exact subsingleton_singleton
        exact hs (show x.val (n + 1) ∈ bonding n ⁻¹' {x.val n} from x.property n)
          (show y.val (n + 1) ∈ bonding n ⁻¹' {x.val n} from (y.property n).trans ih.2.symm)
  exact Subtype.ext (funext fun n ↦ (he n).2)

private theorem seed_height : Nonempty (Height Space) := by
  let π : C(Space, unitInterval) :=
    projection (X := fun n ↦ (stage n).carrier) bonding 0
  have hπ : Function.Surjective π :=
    surjective_projection (X := fun n ↦ (stage n).carrier) bonding surjective_bonding 0
  let bad := Subtype.val '' (show Set unitInterval from (stage 0).selected)
  have hb : bad.Countable := (stage 0).countable.image _
  obtain ⟨p, hp, hreg⟩ := Metric.dense_iff.mp (hb.dense_compl ℝ) (1/4) (1/4) (by norm_num)
  rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hp
  have hp0 : 0 < p := by linarith
  have hp1 : p < 1 := by linarith
  have hd : 0 < 1 - p := sub_pos.mpr hp1
  obtain ⟨x, hx⟩ := hπ ⟨p, hp0.le, hp1.le⟩
  obtain ⟨y, hy⟩ := hπ 1
  let g : ℝ → ℝ := fun r ↦ |r - p| / (1 - p)
  have hg : Continuous g := by unfold g; fun_prop (disch := exact hd.ne')
  refine ⟨⟨⟨fun z ↦ g (π z).val, hg.comp (continuous_subtypeVal.comp π.continuous)⟩,
    ?_, x, y, ?_, ?_, g '' bad, hb.image g, ?_, ?_⟩⟩
  · intro z
    change g (π z).val ∈ Icc (0 : ℝ) 1
    refine ⟨div_nonneg (abs_nonneg _) hd.le, (div_le_iff₀ hd).mpr ?_⟩
    exact abs_le.mpr ⟨by linarith [(π z).property.1], by linarith [(π z).property.2]⟩
  · change g (π x).val = 0
    simp [hx, g]
  · change g (π y).val = 1
    simp [hy, g, abs_of_pos hd, hd.ne']
  · rintro ⟨r, hr, he⟩
    have h : r = p := sub_eq_zero.mp (abs_eq_zero.mp
      ((div_eq_zero_iff.mp he).resolve_right hd.ne'))
    exact hreg (h ▸ hr)
  · intro t ht
    change {z | g (π z).val = t}.Countable
    let A : Set ℝ := {p + t * (1 - p), p - t * (1 - p)}
    have hc : A.Countable := (countable_singleton _).insert _
    have hm : MapsTo (fun z ↦ (π z).val) {z | g (π z).val = t} A := by
      intro z hz
      have hu : |(π z).val - p| = t * (1 - p) := (div_eq_iff hd.ne').mp hz
      rcases le_total 0 ((π z).val - p) with h | h
      · rw [abs_of_nonneg h] at hu
        exact Or.inl (show (π z).val = p + t * (1 - p) by linarith)
      · rw [abs_of_nonpos h] at hu
        exact Or.inr (show (π z).val = p - t * (1 - p) by linarith)
    refine hm.countable_of_injOn ?_ hc
    intro z hz w _ he
    apply zero_unique _ (show π z = π w from Subtype.ext he)
    exact fun h ↦ ht ⟨_, ⟨π z, h, rfl⟩, hz⟩

end Seed

/-- Ambient vector space in which all the copies are placed. -/
abbrev E := Ambient SineInsertionConstruction.Space

/-- Placements with separate exceptional levels. -/
theorem exists_net : ∃ F : Family SineInsertionConstruction.Space E, F.SeparateLevels := by
  let := metrizableSpaceMetric SineInsertionConstruction.Space
  exact seed_height.some.exists_family

/-- The sequence of placements of the sine continuum. -/
def net : Family SineInsertionConstruction.Space E := exists_net.choose

/-- Adding at most countably many points on each vertical level preserves a countable
dispersion set. -/
theorem dispersion (S : Set E) (hs : net.carrier ⊆ S)
    (hS : ∀ t, {y | y ∈ S ∧ y ∉ net.carrier ∧ y.1 = t}.Countable) :
    HasCountableDispersionSet S :=
  exists_net.choose_spec.dispersion SpaceProperties.ArclessDispersion.hasCountableDispersionSet
    S hs hS

/-- The union of countably many compact copies. -/
abbrev Space := ↥net.carrier

instance : Nontrivial Space := net.nontrivial subset_rfl

instance : PreconnectedSpace Space := net.connected subset_rfl

instance : LocallyConnectedSpace Space := net.locallyConnected subset_rfl

instance : SigmaCompactSpace Space := net.sigmaCompact

instance : TotallyPathDisconnectedSpace Space := net.pathless

theorem hasCountableDispersionSet : HasCountableDispersionSet Space :=
  dispersion _ subset_rfl fun _ ↦ countable_empty.mono fun _ h ↦ (h.2.1 h.1).elim

end TopologyByExample.SineContinuumNetwork
