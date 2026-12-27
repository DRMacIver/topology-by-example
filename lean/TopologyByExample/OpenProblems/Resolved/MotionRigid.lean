/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.OpenProblems.Resolved.MotionSystem
import Mathlib.SetTheory.Cardinal.Arithmetic
import TopologyByExample.OpenProblems.Resolved.CubeRecursion
import TopologyByExample.OpenProblems.Resolved.MotionExtend

/-!
# An almost disjoint system with few symmetries

Under the Continuum Hypothesis we construct a countable set `X` with an action of a locally finite
group `G` and an almost disjoint system of infinite subsets of `X` with motions such that every
permutation of `X` that maps the members of the system onto members is given by an element of `G`.
The permutations of `X` are listed in a sequence of length `ω₁`, and in every step the system is
extended by the images of one set, which takes care of the next permutation in the list.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Cardinal
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.Motion

variable {G X : Type} [Group G] [MulAction G X] {Φ : Frame G X}

/-- The property depends on finite subfamilies only. -/
theorem system_of_finite {𝒟 : Set (Set X)}
    (h : ∀ 𝓕 ⊆ 𝒟, 𝓕.Finite → ∃ 𝒟' ⊆ 𝒟, 𝓕 ⊆ 𝒟' ∧ System Φ 𝒟') : System Φ 𝒟 where
  inv g D hD := by
    obtain ⟨𝒟', h1, h2, h3⟩ := h {D} (singleton_subset_iff.2 hD) (finite_singleton D)
    exact h1 (h3.inv g D (h2 rfl))
  inf D hD := by
    obtain ⟨𝒟', h1, h2, h3⟩ := h {D} (singleton_subset_iff.2 hD) (finite_singleton D)
    exact h3.inf D (h2 rfl)
  ad D hD D' hD' := by
    obtain ⟨𝒟', h1, h2, h3⟩ := h {D, D'} (insert_subset hD (singleton_subset_iff.2 hD'))
      (toFinite _)
    exact h3.ad D (h2 (.inl rfl)) D' (h2 (.inr rfl))
  move := by
    rintro _ ⟨F, 𝓕, hF, h𝓕, h1, rfl⟩
    obtain ⟨𝒟', h1, h2, h3⟩ := h 𝓕 h1 h𝓕
    exact h3.move _ ⟨F, 𝓕, hF, h𝓕, h2, rfl⟩
  co := by
    rintro _ ⟨F, 𝓕, hF, h𝓕, h1, rfl⟩
    obtain ⟨𝒟', h1, h2, h3⟩ := h 𝓕 h1 h𝓕
    exact h3.co _ ⟨F, 𝓕, hF, h𝓕, h2, rfl⟩

theorem system_empty (Φ : Frame G X) : System Φ ∅ := by
  have h1 {C : Set X} (hC : Small ∅ C) : C.Finite := by
    obtain ⟨F, 𝓕, hF, -, h, rfl⟩ := hC
    rwa [subset_empty_iff.1 h, sUnion_empty, union_empty]
  refine ⟨fun _ _ h ↦ absurd h (notMem_empty _), fun _ h ↦ absurd h (notMem_empty _),
    fun _ h ↦ absurd h (notMem_empty _), fun C hC ↦ Φ.swap C (h1 hC), fun C hC ↦ ?_⟩
  obtain ⟨a, ha, -⟩ := Φ.rich 0 ⊥ bot_le C (h1 hC)
  obtain ⟨b, hb, -⟩ := Φ.rich 0 ⊥ bot_le (C ∪ {a}) ((h1 hC).union (finite_singleton a))
  exact ⟨a, ha, b, fun h ↦ hb (.inl h), fun h ↦ hb (.inr h.symm)⟩

section Recursion

variable {ι : Type} (G)

/-- All images of the sets with an index in `S`. -/
def fam (f : ι → Set X) (S : Set ι) : Set (Set X) := {B | ∃ β ∈ S, ∃ g : G, g • f β = B}

variable {G}

theorem fam_congr {f f' : ι → Set X} {S : Set ι} (h : ∀ β ∈ S, f β = f' β) :
    fam G f S = fam G f' S := by
  ext B
  exact exists_congr fun β ↦ and_congr_right fun hβ ↦ by rw [h β hβ]

theorem fam_mono (f : ι → Set X) {S T : Set ι} (h : S ⊆ T) : fam G f S ⊆ fam G f T :=
  fun _ ⟨β, hβ, hB⟩ ↦ ⟨β, h hβ, hB⟩

theorem countable_fam [Countable G] (f : ι → Set X) {S : Set ι} (hS : S.Countable) :
    (fam G f S).Countable := by
  refine ((hS.prod (countable_univ (α := G))).image fun p ↦ p.2 • f p.1).mono ?_
  rintro _ ⟨β, hβ, g, rfl⟩
  exact ⟨(β, g), ⟨hβ, mem_univ g⟩, rfl⟩

variable [LinearOrder ι]

theorem fam_union (f : ι → Set X) (β : ι) :
    fam G f (Iio β) ∪ range (fun g : G ↦ g • f β) = fam G f (Iic β) := by
  ext B
  constructor
  · rintro (⟨γ, hγ, hB⟩ | ⟨g, rfl⟩)
    · exact ⟨γ, le_of_lt hγ, hB⟩
    · exact ⟨β, le_rfl, g, rfl⟩
  · rintro ⟨γ, hγ, g, rfl⟩
    rcases lt_or_eq_of_le hγ with h | rfl
    · exact .inl ⟨γ, h, g, rfl⟩
    · exact .inr ⟨g, rfl⟩

theorem system_fam {f : ι → Set X} {S : Set ι} (hS : ∀ β ∈ S, Iic β ⊆ S)
    (h : ∀ β ∈ S, System Φ (fam G f (Iic β))) : System Φ (fam G f S) := by
  refine system_of_finite fun 𝓕 h𝓕 hfin ↦ ?_
  rcases 𝓕.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, empty_subset _, subset_rfl, system_empty Φ⟩
  · have : Nonempty ι := ⟨(h𝓕 hne.some_mem).choose⟩
    have h1 : ∀ B ∈ 𝓕, ∃ β, β ∈ S ∧ ∃ g : G, g • f β = B := fun B hB ↦ h𝓕 hB
    choose! β hβ hB using h1
    obtain ⟨B, hBF, hmax⟩ := exists_max_image 𝓕 β hfin hne
    exact ⟨_, fam_mono f (hS _ (hβ B hBF)), fun B' hB' ↦ ⟨β B', hmax B' hB', hB B' hB'⟩,
      h _ (hβ B hBF)⟩

/-- The sets that are forbidden in the step `ξ`. -/
def Bans (G : Type) [Group G] [MulAction G X] (h : ι → Equiv.Perm X) (f : ι → Set X) (ξ : ι) :
    Set (Set X) :=
  {B | ∃ β < ξ, ∃ g : G, B = (h ξ).symm '' (g • f β) ∨ B = g • (h β '' f β)}

theorem countable_bans [Countable G] (h : ι → Equiv.Perm X) (f : ι → Set X) {ξ : ι}
    (hξ : (Iio ξ).Countable) : (Bans G h f ξ).Countable := by
  refine (((hξ.prod (countable_univ (α := G))).image fun p ↦ (h ξ).symm '' (p.2 • f p.1)).union
    ((hξ.prod (countable_univ (α := G))).image fun p ↦ p.2 • (h p.1 '' f p.1))).mono ?_
  rintro B ⟨β, hβ, g, rfl | rfl⟩
  · exact .inl ⟨(β, g), ⟨hβ, mem_univ g⟩, rfl⟩
  · exact .inr ⟨(β, g), ⟨hβ, mem_univ g⟩, rfl⟩

theorem bans_congr {h : ι → Equiv.Perm X} {f f' : ι → Set X} {ξ : ι}
    (hf : ∀ β < ξ, f β = f' β) : Bans G h f ξ = Bans G h f' ξ := by
  ext B
  exact exists_congr fun β ↦ and_congr_right fun hβ ↦ by rw [hf β hβ]

/-- The recursion along a list of all permutations. -/
theorem exists_rigid [WellFoundedLT ι] [Countable X] (Φ : Frame G X)
    (hι : ∀ ξ : ι, (Iio ξ).Countable) (h : ι → Equiv.Perm X) (hh : Surjective h) :
    ∃ 𝒟 : Set (Set X), System Φ 𝒟 ∧ ∀ k : Equiv.Perm X, (∀ D ∈ 𝒟, k '' D ∈ 𝒟) →
      ∃ g : G, ∀ p, k p = g • p := by
  have : Countable G := Φ.countable
  obtain ⟨f, hf⟩ := CubeFaces.exists_rec (fun ξ (f : ι → Set X) (D : Set X) ↦
    System Φ (fam G f (Iio ξ)) → D ∉ Bans G h f ξ ∧
      System Φ (fam G f (Iio ξ) ∪ range fun g : G ↦ g • D) ∧
        ((∀ g : G, ∃ p, h ξ p ≠ g • p) → ∀ g : G, h ξ '' D ≠ g • D))
    (fun ξ f f' D hff' ↦ by rw [fam_congr (G := G) hff', bans_congr hff']; exact id)
    (fun ξ f ↦ by
      by_cases hS : System Φ (fam G f (Iio ξ))
      · obtain ⟨D, hD⟩ := exists_extension hS (countable_fam (G := G) f (hι ξ))
          (countable_bans (G := G) h f (hι ξ)) (h ξ)
        exact ⟨D, fun _ ↦ hD⟩
      · exact ⟨∅, fun h ↦ absurd h hS⟩)
  have hS (ξ : ι) : System Φ (fam G f (Iio ξ)) := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      refine system_fam (fun β hβ γ hγ ↦ lt_of_le_of_lt hγ hβ) fun β hβ ↦ ?_
      rw [← fam_union]
      exact (hf β (ih β hβ)).2.1
  refine ⟨fam G f univ, system_fam (fun _ _ ↦ subset_univ _) fun β _ ↦ ?_, fun k hk ↦ ?_⟩
  · rw [← fam_union]
    exact (hf β (hS β)).2.1
  · obtain ⟨α, rfl⟩ := hh k
    by_contra! hne
    obtain ⟨h1, -, h2⟩ := hf α (hS α)
    obtain ⟨γ, -, g, hg⟩ := hk (f α) ⟨α, mem_univ α, 1, one_smul G _⟩
    rcases lt_trichotomy γ α with h3 | rfl | h3
    · refine h1 ⟨γ, h3, g, .inl ?_⟩
      rw [hg, Equiv.symm_image_image]
    · exact h2 hne g hg.symm
    · refine (hf γ (hS γ)).1 ⟨α, h3, g⁻¹, .inr ?_⟩
      rw [← hg, inv_smul_smul]

end Recursion

/-- Under the Continuum Hypothesis there is a system on a countable set such that every permutation
that preserves the system is given by an element of the group. -/
public theorem exists_rigid_system (hCH : continuum.{0} = aleph 1) :
    ∃ (G X : Type) (_ : Group G) (_ : MulAction G X) (Φ : Frame G X) (𝒟 : Set (Set X)),
      Countable X ∧ System Φ 𝒟 ∧ ∀ k : Equiv.Perm X, (∀ D ∈ 𝒟, k '' D ∈ 𝒟) →
        ∃ g : G, ∀ p, k p = g • p := by
  obtain ⟨G, X, _, _, hX, ⟨Φ⟩⟩ := exists_frame
  let ι := (aleph 1).ord.ToType
  have hι : #ι = aleph 1 := mk_ord_toType _
  have hI (ξ : ι) : (Iio ξ).Countable := by
    have h := Cardinal.mk_Iio_lt ξ (by rw [hι, Ordinal.type_toType])
    rw [hι] at h
    exact le_aleph0_iff_set_countable.1 (lt_aleph_one_iff.1 h)
  have hle : #(Equiv.Perm X) ≤ #ι := by
    refine (mk_le_of_injective (f := fun σ : Equiv.Perm X ↦ (σ : X → X))
      DFunLike.coe_injective).trans ?_
    rw [hι, ← hCH, ← power_def, ← aleph0_power_aleph0]
    refine (power_le_power_right mk_le_aleph0).trans ?_
    exact power_le_power_left aleph0_ne_zero mk_le_aleph0
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.1 hle
  obtain ⟨𝒟, h1, h2⟩ := exists_rigid Φ hI (invFun e) (invFun_surjective e.injective)
  exact ⟨G, X, inferInstance, inferInstance, Φ, 𝒟, hX, h1, h2⟩

end TopologyByExample.OpenProblems.Resolved.Motion
