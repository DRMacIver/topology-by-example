/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.UltrafilterIncidence

/-!
# Failure of the compact-open group condition for incidence extensions

Take the filter of nonempty open sets, restricted to the core. For any
nonempty open set U and any fixed group element x, a typical parameter a
satisfies ax ∈ U. Indeed, ax is a left translate of a by a conjugate of x,
and there are only finitely many such conjugates.

Since the compact sets are finite, this proves that the left translations
converge to every translation in the compact-open topology. Continuity of
composition and inversion would make the constant identity map converge
to a nonidentity homeomorphism, contradicting the T₁ property.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

private abbrev onCore (a : M.G) := M.coreW I (M.pt a)

private noncomputable def translation (a : M.G) : M.W I ≃ₜ M.W I :=
  M.liftW I (M.leftY a) (Equiv.refl I)

private theorem translation_core (a x : M.G) :
    M.translation I a (M.onCore I x) = M.onCore I (a * x) :=
  M.liftW_core I _ _ _

private def coreFilter : Filter M.G where
  sets := {s | ∃ U : Set (M.W I), IsOpen U ∧ U.Nonempty ∧ M.onCore I ⁻¹' U ⊆ s}
  univ_sets := ⟨univ, isOpen_univ, ⟨M.onCore I 1, trivial⟩, subset_univ _⟩
  sets_of_superset := by
    rintro _ _ ⟨U, hU, hne, hs⟩ hst
    exact ⟨U, hU, hne, hs.trans hst⟩
  inter_sets := by
    rintro _ _ ⟨U, hU, ⟨x, hx⟩, hs⟩ ⟨V, hV, ⟨y, hy⟩, ht⟩
    obtain ⟨z, _, hz⟩ := (M.hyperconnectedW I).isPreirreducible_univ U V hU hV
      ⟨x, trivial, hx⟩ ⟨y, trivial, hy⟩
    exact ⟨U ∩ V, hU.inter hV, ⟨z, hz⟩, inter_subset_inter hs ht⟩

private theorem coreFilter_neBot : (M.coreFilter I).NeBot := by
  rw [neBot_iff, Ne, ← empty_mem_iff_bot]
  rintro ⟨U, hu, ⟨x, hx⟩, hs⟩
  obtain ⟨_, _, h, y, rfl⟩ := (M.hyperconnectedW I).isPreirreducible_univ
    U _ hu (M.coreW_open I) ⟨x, trivial, hx⟩
    ⟨_, trivial, mem_range_self (M.pt 1)⟩
  exact hs (a := (M.old y).val) h

private theorem eventually_core {U : Set (M.W I)} (hu : IsOpen U) (hne : U.Nonempty) (x : M.G) :
    ∀ᶠ a in M.coreFilter I, M.onCore I (a * x) ∈ U := by
  let C := range (fun g : M.G ↦ g⁻¹ * x * g)
  have h : ∀ᶠ a in M.coreFilter I, ∀ c ∈ C, M.translation I c (M.onCore I a) ∈ U := by
    apply (eventually_all_finite (M.fc x)).mpr
    intro c _
    exact ⟨M.translation I c ⁻¹' U, hu.preimage (M.translation I c).continuous,
      hne.preimage (M.translation I c).surjective, Subset.rfl⟩
  filter_upwards [h] with a ha
  have hc : a * x * a⁻¹ ∈ C := ⟨a⁻¹, by simp⟩
  simpa [M.translation_core] using ha _ hc


private theorem translation_tendsto (b : M.G) :
    let : TopologicalSpace (M.W I ≃ₜ M.W I) := compactOpenHomeoTopology (M.W I)
    Tendsto (M.translation I) (M.coreFilter I) (𝓝 (M.translation I b)) := by
  rw [nhds_induced, tendsto_comap_iff]
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hu hmap
  change ∀ᶠ a in M.coreFilter I, ∀ z ∈ K, M.translation I a z ∈ U
  apply (eventually_all_finite (M.compactW I hK)).mpr
  intro z hz
  rcases M.casesW I z with ⟨x, rfl⟩ | ⟨i, rfl⟩
  · have hm : M.translation I b (M.coreW I x) ∈ U := hmap hz
    change ∀ᶠ a in M.coreFilter I, M.translation I a (M.onCore I (M.old x).val) ∈ U
    simp_rw [M.translation_core]
    exact M.eventually_core I hu ⟨_, hm⟩ _
  · have hm : M.translation I b (M.extraW I i) ∈ U := hmap hz
    exact Eventually.of_forall fun _ ↦ by simpa [translation] using hm

/-- The translations alone obstruct continuity of the compact-open group operations. -/
public theorem notCogW : ¬ CompactOpenHomeoGroup (M.W I) := by
  intro h
  let : TopologicalSpace (M.W I ≃ₜ M.W I) := compactOpenHomeoTopology (M.W I)
  have : T1Space (M.W I ≃ₜ M.W I) := t1Space_of_injective_of_continuous
    (f := Homeomorph.toContinuousMap)
    (fun _ _ h ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun h x) continuous_induced_dom
  have := M.coreFilter_neBot I
  obtain ⟨b, hb⟩ := exists_ne (1 : M.G)
  have ht := (h.continuous_comp.tendsto _).comp ((M.translation_tendsto I b).prodMk_nhds
    ((h.continuous_symm.tendsto _).comp (M.translation_tendsto I 1)))
  have he : Homeomorph.refl _ = (M.translation I b).trans (M.translation I 1).symm := by
    apply (tendsto_const_nhds_iff (l := M.coreFilter I)).mp
    simpa [Function.comp_def] using ht
  have he' : M.translation I 1 (M.onCore I 1) = M.translation I b (M.onCore I 1) := by
    apply (M.translation I 1).eq_symm_apply.mp
    exact congrArg (fun e : M.W I ≃ₜ M.W I ↦ e (M.onCore I 1)) he
  rw [M.translation_core, M.translation_core, mul_one, mul_one] at he'
  exact hb (congrArg (fun y ↦ (M.old y).val) (M.coreW_inj I he'.symm))

end TopologyByExample.Spaces.Incidence.Model
