/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DenseOpenTopology
import TopologyByExample.Theorems.HomeomorphismGroupBoost

/-!
# Properties of the topology of dense open sets

We transfer properties of the homeomorphism group of a zero-dimensional space to the topology of
dense open sets, and show that this topology is T₁ and not Hausdorff. If all its compact sets are
nowhere dense in the original space, then composition of homeomorphisms is not continuous in the
compact-open topology.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DenseOpen

variable {Y : Type} [TopologicalSpace Y]

/-- No point is isolated. -/
def Crowded (Y : Type) [TopologicalSpace Y] : Prop := ∀ y : Y, ¬ IsOpen ({y} : Set Y)

theorem interior_singleton_eq (hc : Crowded Y) (y : Y) : interior ({y} : Set Y) = ∅ := by
  rcases subset_singleton_iff_eq.mp (interior_subset (s := ({y} : Set Y))) with h | h
  · exact h
  · exact (hc y (h ▸ isOpen_interior)).elim

theorem t1Space [T1Space Y] (hc : Crowded Y) : T1Space (Dop Y) :=
  ⟨fun y ↦ isClosed_of_nowhereDense (isClosed_singleton (x := ofDop y))
    (interior_singleton_eq hc _)⟩

/-- Two nonempty open sets of the coarser topology intersect. -/
theorem not_t2Space [Nonempty Y] (hc : Crowded Y) : ¬ T2Space (Dop Y) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty Y›
  obtain ⟨b, hb⟩ : ∃ b, b ≠ a := by
    by_contra! h1
    exact hc a (by
      rw [eq_univ_of_forall (s := ({a} : Set Y)) h1]
      exact isOpen_univ)
  obtain ⟨U, V, hU, hV, haU, hbV, hd⟩ := t2_separation (X := Dop Y) (x := toDop a) (y := toDop b)
    fun h ↦ hb h.symm
  have hU' := (isOpen_iff.mp hU).resolve_left (Set.Nonempty.ne_empty ⟨a, haU⟩)
  have hV' := (isOpen_iff.mp hV).resolve_left (Set.Nonempty.ne_empty ⟨b, hbV⟩)
  obtain ⟨y, h1, h2⟩ := hU'.2.inter_open_nonempty _ hV'.1 ⟨b, hbV⟩
  exact disjoint_left.mp hd h2 h1

theorem lift_iterate (e : Y ≃ₜ Y) (n : ℕ) (y : Y) :
    (lift e)^[n] (toDop y) = toDop (e^[n] y) := by
  induction n generalizing y with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply, iterate_succ_apply, lift_apply, ih]

theorem torsion [ZeroDimensionalSpace Y] (hg : Generated Y) [TorsionHomeomorphismGroup Y] :
    TorsionHomeomorphismGroup (Dop Y) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨e', rfl⟩ := exists_lift hg e
  obtain ⟨n, hn, h⟩ := TorsionHomeomorphismGroup.out e'
  exact ⟨n, hn, funext fun y ↦ (lift_iterate e' n (ofDop y)).trans
    (congrArg toDop (congrFun h (ofDop y)))⟩

theorem stronglyTwoHomogeneous [StronglyTwoHomogeneousSpace Y] :
    StronglyTwoHomogeneousSpace (Dop Y) :=
  ⟨fun a b c d hab hcd ↦ by
    obtain ⟨e, h1, h2⟩ := StronglyTwoHomogeneousSpace.out (ofDop a) (ofDop b) (ofDop c)
      (ofDop d) hab hcd
    exact ⟨lift e, h1, h2⟩⟩

theorem not_countableHomeo (h : ¬ CountableHomeomorphismGroup Y) :
    ¬ CountableHomeomorphismGroup (Dop Y) := by
  intro hc
  have := hc.out
  refine h ⟨Injective.countable (f := lift (Y := Y)) fun e f he ↦ Homeomorph.ext fun y ↦ ?_⟩
  exact congrArg (fun g : Dop Y ≃ₜ Dop Y ↦ ofDop (g (toDop y))) he

theorem hfpp_iff [ZeroDimensionalSpace Y] (hg : Generated Y) :
    HomeomorphismFixedPointProperty (Dop Y) ↔ HomeomorphismFixedPointProperty Y := by
  constructor
  · intro h
    exact ⟨fun e ↦ h.out (lift e)⟩
  · intro h
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨e', rfl⟩ := exists_lift hg e
    exact h.out e'

theorem stronglyLocallyHomogeneous [T2Space Y] [ZeroDimensionalSpace Y] [HomogeneousSpace Y] :
    StronglyLocallyHomogeneousSpace (Dop Y) := by
  refine ⟨fun x W hW hx ↦ ⟨W, hW, hx, subset_rfl, fun a ha b hb ↦ ?_⟩⟩
  by_cases hab : a = b
  · exact ⟨Homeomorph.refl _, hab, fun _ _ ↦ rfl⟩
  have hW' := hW.preimage continuous_toDop
  obtain ⟨e, h1, h2⟩ := exists_exchange (Y := Y) (a := ofDop a) (b := ofDop b) hab hW' hW' ha hb
  refine ⟨lift e, h1, fun z hz ↦ ?_⟩
  rcases h2 (ofDop z) with h | h | h
  · exact h
  · exact (hz h.1).elim
  · exact (hz h.1).elim

theorem separableSpace [SeparableSpace Y] : SeparableSpace (Dop Y) :=
  (Surjective.denseRange fun y ↦ ⟨ofDop y, rfl⟩ : DenseRange (toDop : Y → Dop Y)).separableSpace
    continuous_toDop

theorem not_cdh [Nonempty Y] [T1Space Y] [SeparableSpace Y] [ZeroDimensionalSpace Y]
    (hc : Crowded Y) (hg : Generated Y) [TorsionHomeomorphismGroup Y] :
    ¬ CountableDenseHomogeneousSpace (Dop Y) := by
  intro _
  have := t1Space hc
  have := torsion hg
  have := separableSpace (Y := Y)
  have : DiscreteTopology (Dop Y) := HomeoGroups.separable_t1_cdh_torsion_discrete
  exact not_t2Space hc inferInstance

/-- If the compact sets of the coarser topology are nowhere dense, then composition is not
continuous in the compact-open topology. -/
theorem not_compactOpen [Nonempty Y] [T2Space Y] [ZeroDimensionalSpace Y] [HomogeneousSpace Y]
    (hc : Crowded Y)
    (hK : ∀ K : Set (Dop Y), IsCompact K → interior (closure (toDop ⁻¹' K)) = ∅) :
    ¬ CompactOpenHomeoGroup (Dop Y) := by
  intro h
  have := t1Space hc
  let : TopologicalSpace (Dop Y ≃ₜ Dop Y) := compactOpenHomeoTopology (Dop Y)
  have hcomp : Continuous fun p : (Dop Y ≃ₜ Dop Y) × (Dop Y ≃ₜ Dop Y) ↦ p.1.trans p.2 :=
    h.continuous_comp
  let S (B : Set Y) : Set (Dop Y ≃ₜ Dop Y) :=
    {g | ∀ y : Y, ofDop (g (toDop y)) = y ∨ y ∉ B ∨ ofDop (g (toDop y)) ∉ B}
  have hS {B B' : Set Y} (h : B ⊆ B') : S B' ⊆ S B := fun g hg y ↦
    (hg y).imp_right fun h' ↦ h'.imp (fun h1 h2 ↦ h1 (h h2)) fun h1 h2 ↦ h1 (h h2)
  have hunion {B B' : Set Y} (h1 : IsClosed B) (h2 : interior B = ∅) (h4 : interior B' = ∅) :
      interior (B ∪ B') = ∅ := by
    rw [interior_union_isClosed_of_interior_empty h1 h4, h2]
  let l : Filter (Dop Y ≃ₜ Dop Y) :=
    { sets := {A | ∃ B : Set Y, IsClosed B ∧ interior B = ∅ ∧ S B ⊆ A}
      univ_sets := ⟨∅, isClosed_empty, interior_empty, subset_univ _⟩
      sets_of_superset := fun ⟨B, h1, h2, h3⟩ h4 ↦ ⟨B, h1, h2, h3.trans h4⟩
      inter_sets := fun ⟨B, h1, h2, h3⟩ ⟨B', h1', h2', h3'⟩ ↦
        ⟨B ∪ B', h1.union h1', hunion h1 h2 h2',
          subset_inter ((hS subset_union_left).trans h3) ((hS subset_union_right).trans h3')⟩ }
  have hl : Tendsto id l (𝓝 (Homeomorph.refl (Dop Y))) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hKc U hU hKU
    by_cases hU0 : U = univ
    · exact .of_forall fun _ _ _ ↦ hU0 ▸ mem_univ _
    rcases K.eq_empty_or_nonempty with rfl | ⟨k₀, hk₀⟩
    · exact .of_forall fun _ ↦ mapsTo_empty _ _
    obtain ⟨h1, h2⟩ := nowhereDense_of_isClosed hU.isClosed_compl fun h3 ↦
      (compl_univ_iff.mp h3).subset (hKU hk₀)
    refine ⟨toDop ⁻¹' Uᶜ ∪ closure (toDop ⁻¹' K), h1.union isClosed_closure,
      hunion h1 h2 (hK K hKc), fun g hg k hk ↦ ?_⟩
    rcases hg (ofDop k) with h3 | h3 | h3
    · change toDop (ofDop (g (toDop (ofDop k)))) ∈ U
      rw [h3]
      exact hKU hk
    · exact (h3 (.inr (subset_closure hk))).elim
    · by_contra h4
      exact h3 (.inl h4)
  obtain ⟨x⟩ := ‹Nonempty Y›
  have hne (B : Set Y) (h1 : IsClosed B) (h2 : interior B = ∅) : ∃ y, y ∉ B := by
    by_contra! h3
    rw [eq_univ_of_forall h3, interior_univ] at h2
    exact (Set.Nonempty.ne_empty ⟨x, mem_univ x⟩) h2
  obtain ⟨z, hz⟩ := hne {x} isClosed_singleton (interior_singleton_eq hc x)
  have hev : ∀ᶠ p in l ×ˢ l, (p.1.trans p.2) (toDop x) ∈ ({toDop z}ᶜ : Set (Dop Y)) := by
    have h1 : Tendsto (fun p : (Dop Y ≃ₜ Dop Y) × (Dop Y ≃ₜ Dop Y) ↦ p.1.trans p.2) (l ×ˢ l)
        (𝓝 (Homeomorph.refl (Dop Y))) :=
      (hcomp.tendsto (Homeomorph.refl _, Homeomorph.refl _)).comp
        ((hl.comp tendsto_fst).prodMk_nhds (hl.comp tendsto_snd))
    have h2 : Tendsto (fun p : (Dop Y ≃ₜ Dop Y) × (Dop Y ≃ₜ Dop Y) ↦
        (p.1.trans p.2).toContinuousMap) (l ×ˢ l) (𝓝 (Homeomorph.refl (Dop Y)).toContinuousMap) :=
      (continuous_induced_dom.tendsto _).comp h1
    have h3 := ContinuousMap.tendsto_nhds_compactOpen.mp h2 {toDop x} isCompact_singleton
      {toDop z}ᶜ isOpen_compl_singleton (by
        rintro _ rfl
        exact fun h ↦ hz (h.symm))
    exact h3.mono fun p hp ↦ hp rfl
  obtain ⟨A, ⟨B, hB1, hB2, hBA⟩, A', ⟨B', hB1', hB2', hBA'⟩, hAA⟩ := mem_prod_iff.mp hev
  have hB'' := hunion hB1 hB2 hB2'
  obtain ⟨y, hy⟩ := hne ((B ∪ B') ∪ ({x} ∪ {z}))
    ((hB1.union hB1').union (isClosed_singleton.union isClosed_singleton))
    (hunion (hB1.union hB1') hB'' (hunion isClosed_singleton (interior_singleton_eq hc x)
      (interior_singleton_eq hc z)))
  simp only [mem_union, mem_singleton_iff, not_or] at hy
  have hW : IsOpen (B ∪ B')ᶜ := (hB1.union hB1').isOpen_compl
  have hyW : y ∈ (B ∪ B')ᶜ := fun h ↦ h.elim hy.1.1 hy.1.2
  obtain ⟨e, he, he'⟩ := exists_exchange (Ne.symm hy.2.1) isOpen_univ hW (mem_univ x) hyW
  obtain ⟨f, hf, hf'⟩ := exists_exchange hy.2.2 hW isOpen_univ hyW (mem_univ z)
  have h1 : lift e ∈ S (B ∪ B') := fun u ↦ by
    rcases he' u with h | h | h
    · exact .inl h
    · exact .inr (.inr h.2)
    · exact .inr (.inl h.1)
  have h2 : lift f ∈ S (B ∪ B') := fun u ↦ by
    rcases hf' u with h | h | h
    · exact .inl h
    · exact .inr (.inl h.1)
    · exact .inr (.inr h.2)
  have h3 := hAA (mk_mem_prod (hBA (hS subset_union_left h1)) (hBA' (hS subset_union_right h2)))
  apply h3
  change toDop (f (e x)) = toDop z
  rw [he, hf]

end TopologyByExample.DenseOpen
