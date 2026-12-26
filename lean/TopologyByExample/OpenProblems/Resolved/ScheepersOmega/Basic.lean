/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Single selections accumulating at zero

For the local selection problem with a closure target, passing from a family
to any injective sequence in it preserves the relevant convergence. Both the
local principle and the corresponding open selection principle are invariant
under homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.ScheepersOmega

/-- Select one term from each sequence avoiding a common limit so that the limit
belongs to the closure of the choices. -/
def Diagonal {Y : Type} [TopologicalSpace Y] (y : Y) : Prop :=
  ∀ f : ℕ → ℕ → Y, (∀ n m, f n m ≠ y) → (∀ n, Tendsto (f n) atTop (𝓝 y)) →
    ∃ k : ℕ → ℕ, y ∈ closure (range (fun n ↦ f n (k n)))

/-- The family formulation of the same local principle. -/
def SelectFamilies {Y : Type} [TopologicalSpace Y] (y : Y) : Prop :=
  ∀ A : ℕ → Set Y, (∀ n, (A n).Countable ∧ (A n).Infinite ∧ y ∉ A n ∧
    ∀ U, IsOpen U → y ∈ U → (A n \ U).Finite) →
    ∃ f : ℕ → Y, (∀ n, f n ∈ A n) ∧ y ∈ closure (range f) ∧ y ∉ range f

/-- In a T₁ space a convergent sequence omitting its limit has infinite range.
An injective sequence in a converging family converges to the same point. -/
theorem families_iff {Y : Type} [TopologicalSpace Y] [T1Space Y] (y : Y) :
    SelectFamilies y ↔ Diagonal y := by
  constructor
  · intro h f hne ht
    have hmiss (n) : y ∉ range (f n) := by
      rintro ⟨m, hm⟩
      exact hne n m hm
    have hA (n) : (range (f n)).Countable ∧ (range (f n)).Infinite ∧ y ∉ range (f n) ∧
        ∀ U, IsOpen U → y ∈ U → (range (f n) \ U).Finite := by
      refine ⟨countable_range _, ?_, hmiss n, ?_⟩
      · exact fun hf ↦ hmiss n (hf.isClosed.mem_of_tendsto (ht n)
          (.of_forall fun m ↦ mem_range_self m))
      intro U ho hy
      obtain ⟨N, hN⟩ := eventually_atTop.mp (ht n (ho.mem_nhds hy))
      apply ((finite_Iio N).image (f n)).subset
      rintro _ ⟨⟨m, rfl⟩, hm⟩
      exact ⟨m, lt_of_not_ge fun hn ↦ hm (hN m hn), rfl⟩
    obtain ⟨g, hg, hc, -⟩ := h (fun n ↦ range (f n)) hA
    choose k hk using hg
    exact ⟨k, (funext hk).symm ▸ hc⟩
  intro h A hA
  let e (n : ℕ) := (hA n).2.1.natEmbedding _
  let f (n m : ℕ) := (e n m).val
  have ht (n) : Tendsto (f n) atTop (𝓝 y) := by
    refine tendsto_nhds.mpr fun U ho hy ↦ ?_
    have hi : Injective (f n) := Subtype.val_injective.comp (e n).injective
    have hf := ((hA n).2.2.2 U ho hy).preimage hi.injOn
    change ∀ᶠ m in atTop, f n m ∈ U
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
    exact hf.subset fun m hm ↦ ⟨(e n m).property, hm⟩
  have hn (n m) : f n m ≠ y := by
    intro he
    exact (hA n).2.2.1 (he ▸ show f n m ∈ A n from (e n m).property)
  obtain ⟨k, hk⟩ := h f hn ht
  refine ⟨_, fun n ↦ (e n (k n)).property, hk, ?_⟩
  rintro ⟨n, hy⟩
  exact hn n _ hy

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The zero function in the pointwise topology. -/
def origin (X : Type) [TopologicalSpace X] : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩

private def pull (e : X ≃ₜ Y) (g : CpSpace Y) : CpSpace X :=
  ⟨g.val ∘ e, g.property.comp e.continuous⟩

private theorem continuous_pull (e : X ≃ₜ Y) : Continuous (pull e) := by
  have hv : Continuous (fun g : CpSpace Y ↦ g.val) := continuous_subtypeVal
  exact (continuous_pi fun x ↦ (continuous_apply (e x)).comp hv).subtype_mk _

private theorem pull_pull (e : X ≃ₜ Y) (g : CpSpace Y) : pull e.symm (pull e g) = g := by
  apply Subtype.ext
  funext y
  exact congrArg g.val (e.apply_symm_apply y)

/-- The diagonal selection principle is invariant under homeomorphisms of the domain. -/
theorem diagonal_map (e : X ≃ₜ Y) (h : Diagonal (origin X)) : Diagonal (origin Y) := by
  intro f hn ht
  have hne (n m) : pull e (f n m) ≠ origin X := by
    intro he
    exact hn n m ((pull_pull e _).symm.trans (congrArg (pull e.symm) he))
  obtain ⟨k, hk⟩ := h (fun n m ↦ pull e (f n m)) hne
    (fun n ↦ ((continuous_pull e).tendsto _).comp (ht n))
  have hm : MapsTo (pull e.symm) (range fun n ↦ pull e (f n (k n)))
      (range fun n ↦ f n (k n)) := by
    rintro _ ⟨n, rfl⟩
    exact ⟨n, (pull_pull e _).symm⟩
  exact ⟨k, hm.closure (continuous_pull _) hk⟩

private theorem gamma_preimage (e : X ≃ₜ Y) {A : Set (Set Y)} (hA : A ∈ gammaCovers Y) :
    preimage e '' A ∈ gammaCovers X := by
  have hi := e.surjective.preimage_injective
  have hc : IsCover (preimage e '' A) := by
    refine ⟨hA.1.nonempty.image _, fun x ↦ ?_, ?_⟩
    · obtain ⟨U, hu, hx⟩ := hA.1.covers (e x)
      exact ⟨_, mem_image_of_mem _ hu, hx⟩
    · rintro ⟨U, hu, he⟩
      exact hA.1.not_univ (hi (show preimage e U = preimage e univ from he) ▸ hu)
  refine ⟨⟨hc, ?_⟩, hc, (infinite_image_iff hi.injOn).mpr hA.2.infinite, ?_⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact (hA.1.isOpen U hu).preimage e.continuous
  intro x
  apply ((hA.2.finite_missing (e x)).image (preimage e)).subset
  rintro _ ⟨⟨U, hu, rfl⟩, hx⟩
  exact ⟨U, ⟨hu, hx⟩, rfl⟩

/-- Pull a sequence of γ-covers back along a homeomorphism and push the ω-cover forward. -/
theorem selection_map (e : X ≃ₜ Y) (h : SelectionS1 (gammaCovers X) (omegaCovers X)) :
    SelectionS1 (gammaCovers Y) (omegaCovers Y) := by
  classical
  intro A ha
  obtain ⟨U, hu, hc⟩ := h (fun n ↦ preimage e '' A n) (fun n ↦ gamma_preimage e (ha n))
  choose V hv he using hu
  have hV : IsCover (range V) := by
    refine ⟨range_nonempty _, fun y ↦ ?_, ?_⟩
    · obtain ⟨W, ⟨n, rfl⟩, hw⟩ := hc.1.covers (e.symm y)
      rw [← he n, mem_preimage, e.apply_symm_apply] at hw
      exact ⟨V n, mem_range_self n, hw⟩
    · rintro ⟨n, hn⟩
      exact (ha n).1.not_univ (hn ▸ hv n)
  refine ⟨V, hv, ⟨hV, ?_⟩, hV, fun F ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (ha n).1.isOpen _ (hv n)
  obtain ⟨W, ⟨n, rfl⟩, hW⟩ := hc.2.finite_subset (F.image e.symm)
  refine ⟨V n, mem_range_self n, fun y hy ↦ ?_⟩
  have hy' := hW (Finset.mem_image_of_mem e.symm hy)
  rwa [← he n, mem_preimage, e.apply_symm_apply] at hy'

end TopologyByExample.OpenProblems.Resolved.ScheepersOmega
