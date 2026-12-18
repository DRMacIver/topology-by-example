/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformAttachmentFans
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphisms of the uniform attachment to punctured fans

Every permutation of the discrete double power set of the reals extends by the identity
to a homeomorphism of the attachment, since that summand lies entirely in the marked set.
This gives many homeomorphisms fixing a given point, and shows that the homeomorphism
group is not abelian, not torsion, not countable and not finite, and that the space is neither
rigid nor uniquely homogeneous.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.KnasterKuratowski
open TopologyByExample.SizeTwoGapResolutions

namespace TopologyByExample.UltrafilterAttachment

section General

variable {A D : Type*} [TopologicalSpace D] {F : Ultrafilter A} {K : Set D}

/-- Apply a self-map of the base and fix the core. -/
def mapBase (φ : D → D) : UltrafilterAttachment F K → UltrafilterAttachment F K :=
  Sum.map id φ

theorem continuous_mapBase {φ : D → D} (hφ : Continuous φ) (hK : ∀ d ∈ K, φ d ∈ K) :
    Continuous (mapBase (F := F) (K := K) φ) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu.1.preimage hφ, fun x hx hm ↦ ?_⟩
  have hm' : marked (mapBase (F := F) (K := K) φ x) := by
    rcases x with a | d
    · trivial
    · exact hK d hm
  exact hu.2 _ hx hm'

/-- A homeomorphism of the base preserving the marked set induces one of the attachment. -/
def homeoBase (φ : D ≃ₜ D) (hK : ∀ d, φ d ∈ K ↔ d ∈ K) :
    UltrafilterAttachment F K ≃ₜ UltrafilterAttachment F K where
  toFun := mapBase φ
  invFun := mapBase φ.symm
  left_inv := by
    rintro (a | d) <;> simp [mapBase] <;> rfl
  right_inv := by
    rintro (a | d) <;> simp [mapBase] <;> rfl
  continuous_toFun := continuous_mapBase φ.continuous fun d hd ↦ (hK d).2 hd
  continuous_invFun := continuous_mapBase φ.symm.continuous fun d hd ↦
    (hK _).1 (by rwa [φ.apply_symm_apply])

end General

section Specific

/-- The discrete summand. -/
abbrev S := DiscreteSuperContinuum

/-- Extend a permutation of the discrete summand by the identity on the rest of the base. -/
def baseHomeo (σ : Equiv.Perm S) : (Fans ⊕ Base) ≃ₜ (Fans ⊕ Base) :=
  Homeomorph.sumCongr (Homeomorph.refl _)
    (Homeomorph.sumCongr (Homeomorph.refl _)
      (Homeomorph.sumCongr (Homeomorph.refl _) σ.toHomeomorphOfDiscrete))

/-- Extension of a permutation of the discrete summand to the attachment. -/
def ext (σ : Equiv.Perm S) : UniformFans ≃ₜ UniformFans :=
  homeoBase (baseHomeo σ) (K := bands) (by
    rintro (p | p | p | p) <;> exact Iff.rfl)

/-- The point of the attachment corresponding to a point of the discrete summand. -/
def pt (s : S) : UniformFans := base (Sum.inr (Sum.inr (Sum.inr s)))

theorem ext_pt (σ : Equiv.Perm S) (s : S) : ext σ (pt s) = pt (σ s) := rfl

theorem ext_trans (σ τ : Equiv.Perm S) : (ext σ).trans (ext τ) = ext (τ * σ) := by
  ext (a | p | p | p | s) <;> rfl

theorem pt_injective : Function.Injective pt := fun _ _ h ↦
  Sum.inr_injective (Sum.inr_injective (Sum.inr_injective (Sum.inr_injective h)))

theorem ext_injective : Function.Injective ext := by
  intro σ τ h
  refine Equiv.ext fun s ↦ ?_
  have := congrArg (fun f : UniformFans ≃ₜ UniformFans ↦ f (pt s)) h
  simp only [ext_pt] at this
  exact pt_injective this

theorem ext_ne_refl {σ : Equiv.Perm S} (h : σ ≠ 1) : ext σ ≠ Homeomorph.refl _ := by
  intro h'
  apply h
  apply ext_injective
  rw [h']
  ext (a | p | p | p | s) <;> rfl

instance : Uncountable S := discreteSuperContinuum_uncountable

theorem infinite_of_uncountable : Infinite S := by
  by_contra hf
  rw [not_infinite_iff_finite] at hf
  exact (not_uncountable_iff (α := S)).mpr inferInstance inferInstance

theorem exists_three : ∃ a b c : S, a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  have : Infinite S := infinite_of_uncountable
  obtain ⟨a⟩ := (inferInstance : Nonempty S)
  obtain ⟨b, hb⟩ := Infinite.exists_notMem_finset ({a} : Finset S)
  obtain ⟨c, hc⟩ := Infinite.exists_notMem_finset ({a, b} : Finset S)
  simp only [Finset.mem_singleton, Finset.mem_insert, not_or] at hb hc
  exact ⟨a, b, c, Ne.symm hb, Ne.symm hc.1, Ne.symm hc.2⟩

theorem swap_ne_one {a b : S} (h : a ≠ b) : Equiv.swap a b ≠ 1 := fun h' ↦ by
  have := congrArg (fun f : Equiv.Perm S ↦ f a) h'
  simp at this
  exact h this.symm

/-- The attachment is not rigid. -/
theorem uniform_not_rigidSpace : ¬ RigidSpace UniformFans := by
  rintro ⟨h⟩
  obtain ⟨a, b, _, hab, _, _⟩ := exists_three
  exact ext_ne_refl (swap_ne_one hab) (h _)

/-- The attachment is not uniquely homogeneous. -/
theorem uniform_not_uniquelyHomogeneousSpace : ¬ UniquelyHomogeneousSpace UniformFans := by
  rintro ⟨h⟩
  obtain ⟨a, b, c, hab, hac, hbc⟩ := exists_three
  obtain ⟨g, _, hg⟩ := h (pt c) (pt c)
  have h1 := hg (Homeomorph.refl _) rfl
  have h2 := hg (ext (Equiv.swap a b))
    (by change ext (Equiv.swap a b) (pt c) = pt c
        rw [ext_pt, Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm])
  exact ext_ne_refl (swap_ne_one hab) (h2.trans h1.symm)

/-- The attachment does not have an abelian homeomorphism group. -/
theorem uniform_not_abelianHomeomorphismGroup : ¬ AbelianHomeomorphismGroup UniformFans := by
  rintro ⟨h⟩
  obtain ⟨a, b, c, hab, hac, hbc⟩ := exists_three
  have := congrArg (fun f : UniformFans ≃ₜ UniformFans ↦ f (pt a))
    (h (ext (Equiv.swap a b)) (ext (Equiv.swap b c)))
  simp only [Homeomorph.trans_apply, ext_pt] at this
  have h2 := pt_injective this
  have : c = b := by simpa [Equiv.swap_apply_of_ne_of_ne hab hac] using h2
  exact hbc this.symm

theorem iterate_ext_pt (σ : Equiv.Perm S) (n : ℕ) (s : S) :
    (⇑(ext σ))^[n] (pt s) = pt (σ^[n] s) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, ext_pt]

/-- The attachment does not have a torsion homeomorphism group. -/
theorem uniform_not_torsionHomeomorphismGroup : ¬ TorsionHomeomorphismGroup UniformFans := by
  rintro ⟨h⟩
  classical
  have : Infinite S := infinite_of_uncountable
  let ι : ℤ → S := fun k ↦ Infinite.natEmbedding S (Encodable.encode k)
  have hι : Function.Injective ι := fun k l hkl ↦
    Encodable.encode_injective ((Infinite.natEmbedding S).injective hkl)
  let σ : Equiv.Perm S := (Equiv.addRight (1 : ℤ)).extendDomain (Equiv.ofInjective ι hι)
  have hσ (k : ℤ) : σ (ι k) = ι (k + 1) := by
    have := Equiv.Perm.extendDomain_apply_image (Equiv.addRight (1 : ℤ))
      (Equiv.ofInjective ι hι) k
    simpa [σ] using this
  have hit (n : ℕ) : σ^[n] (ι 0) = ι n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply', ih, hσ]; push_cast; rfl
  obtain ⟨n, hn, hid⟩ := h (ext σ)
  have := congrArg (fun f : UniformFans → UniformFans ↦ f (pt (ι 0))) hid
  simp only [iterate_ext_pt, hit, id] at this
  have := hι (pt_injective this)
  omega

theorem uncountable_homeo : Uncountable (UniformFans ≃ₜ UniformFans) := by
  obtain ⟨a, b, _⟩ := exists_three
  refine Function.Injective.uncountable (f := fun s : S ↦ ext (Equiv.swap a s)) ?_
  intro s t hst
  have := ext_injective hst
  have := congrArg (fun f : Equiv.Perm S ↦ f a) this
  simpa using this

/-- The attachment does not have a countable homeomorphism group. -/
theorem uniform_not_countableHomeomorphismGroup :
    ¬ CountableHomeomorphismGroup UniformFans := by
  rintro ⟨h⟩
  have := uncountable_homeo
  exact not_uncountable_iff.mpr h this

/-- The attachment does not have a finite homeomorphism group. -/
theorem uniform_not_finiteHomeomorphismGroup : ¬ FiniteHomeomorphismGroup UniformFans := by
  rintro ⟨h⟩
  have := uncountable_homeo
  exact not_uncountable_iff.mpr (Finite.to_countable) this

end Specific

end TopologyByExample.UltrafilterAttachment
