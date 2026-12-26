/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.SmallOmega

/-!
# The critical cardinal of the Gerlits–Nagy property

An open membership relation over a space with the γ-property turns the strong finite
intersection property into a pseudo-intersection. Apply this to characteristic sequences
representing a family of size 𝔭 in the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Function

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- The family read off from a sequence of open sets on a Gerlits–Nagy space has
a pseudo-intersection whenever it has the strong finite intersection property. -/
theorem GerlitsNagy.hasPseudoIntersection_range {X : Type} [TopologicalSpace X]
    (h : GerlitsNagy X) (f : X → Set ℕ) (ho : ∀ n, IsOpen {x | n ∈ f x})
    (hc : HasSFIP (range f)) : HasPseudoIntersection (range f) := by
  classical
  let U (n : ℕ) : Set X := {x | n ∈ f x}
  let D := {n | U n = Set.univ}
  rcases D.finite_or_infinite with hD | hD
  case inr =>
    refine ⟨D, hD, ?_⟩
    rintro _ ⟨x, rfl⟩
    have hs : D ⊆ f x := fun n hn ↦
      show x ∈ U n from (show U n = Set.univ from hn) ▸ mem_univ x
    rw [almostSubset_iff, sdiff_eq_empty.mpr hs]
    exact finite_empty
  have homega : U '' Dᶜ ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ ?_
    · rintro _ ⟨n, _, rfl⟩
      exact ho n
    · rintro ⟨n, hn, he⟩
      exact hn he
    · intro F
      have hin := hc (F.image f) (fun _ hm ↦ by
        obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hm
        exact mem_range_self x)
      obtain ⟨n, hn, hd⟩ := (hin.sdiff hD).nonempty
      exact ⟨U n, mem_image_of_mem U hd, fun x hx ↦
        mem_iInter₂.mp hn (f x) (Finset.mem_image_of_mem _ hx)⟩
  obtain ⟨V, hv, _, hγ⟩ := omegaGamma_of_selectionS1 h _ homega
  obtain ⟨W, hw, hi⟩ := hγ.exists_injective_sequence
  choose g _ hg using fun n ↦ hv (hw n)
  have hg' : Injective g := fun i j hij ↦ hi ((hg i).symm.trans
    ((congrArg U hij).trans (hg j)))
  refine ⟨range g, infinite_range_of_injective hg', ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp (hγ.eventually_mem_of_injective hw hi x)
  apply ((finite_Iio k).image g).subset
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  refine ⟨n, mem_Iio.mpr (lt_of_not_ge (fun hkn ↦ hn ?_)), rfl⟩
  exact show x ∈ U (g n) from (hg n).symm ▸ hk n hkn

/-- A centered family of size 𝔭 without a pseudo-intersection yields a real subspace
of size 𝔭 which is not Gerlits–Nagy. -/
theorem exists_real_not_gerlitsNagy_cardinal_eq :
    ∃ S : Set ℝ, #S = pseudoIntersectionNumber ∧ ¬GerlitsNagy S := by
  classical
  obtain ⟨A, ha, hn, hcard⟩ := pseudoIntersectionNumber_exists_witness
  let f (a : A) (n : ℕ) := if n ∈ a.val then 1 else 0
  have hi : Injective f := by
    intro a b hab
    apply Subtype.ext
    ext n
    calc
      n ∈ a.val ↔ f a n = 1 := by simp [f]
      _ ↔ f b n = 1 := by rw [hab]
      _ ↔ n ∈ b.val := by simp [f]
  let e := isEmbedding_baireReal.homeomorphImage (range f)
  refine ⟨baireReal '' range f, (mk_congr e.toEquiv.symm).trans
    ((mk_range_eq f hi).trans hcard), fun h ↦ ?_⟩
  let g (x : baireReal '' range f) := {n | (e.symm x).val n = 1}
  have hg : range g = A := by
    have he (a : A) : g (e ⟨f a, mem_range_self a⟩) = a.val := by
      ext n
      simp [g, f]
    apply Subset.antisymm
    · rintro _ ⟨x, rfl⟩
      obtain ⟨⟨_, a, rfl⟩, rfl⟩ := e.surjective x
      exact (he a).symm ▸ a.property
    · intro a ha'
      exact ⟨_, he ⟨a, ha'⟩⟩
  have ho (n) : IsOpen {x | n ∈ g x} := (isOpen_discrete ({1} : Set ℕ)).preimage
    ((continuous_apply n).comp (continuous_subtypeVal.comp e.symm.continuous))
  rw [← hg] at ha hn
  exact hn (h.hasPseudoIntersection_range g ho ha)

/-- The least size of a real subspace failing the γ-property is 𝔭. -/
theorem critical_gerlitsNagy :
    criticalRealCardinal (fun S ↦ GerlitsNagy S) = pseudoIntersectionNumber :=
  criticalRealCardinal_eq (fun _ h ↦ gerlitsNagy_of_cardinal_lt_pseudoIntersectionNumber h)
    exists_real_not_gerlitsNagy_cardinal_eq

end TopologyByExample.SelectionPrinciples
