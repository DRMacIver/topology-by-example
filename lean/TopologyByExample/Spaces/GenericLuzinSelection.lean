/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GenericLuzinSpace
public import TopologyByExample.Theorems.OmegaEnumeration
public import TopologyByExample.Theorems.FinitePowerSelection

/-!
# The generic Luzin set satisfies the standard omega selection principle

The existing CH recursion preserves countable ambient-open omega covers.
Countable omega subcovers and the subspace open-set representation turn that
proved interface into the usual family-based `SOne (omegaCovers X) (omegaCovers X)`.
No second Luzin construction or stronger unproved selection property is added.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.GenericLuzinSpace

open SelectionPrinciples

/-- The constructed CH Luzin set has single omega-to-omega selection for arbitrary open families. -/
theorem sOne_omega_omega (hCH : continuum.{0} = aleph 1) :
    SOne (omegaCovers GenericLuzinSpace) (omegaCovers GenericLuzinSpace) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hω using fun n ↦ exists_omegaCover_enumeration (h𝒰 n).1 (h𝒰 n).2
  have hopen (n k : ℕ) : IsOpen (U n k) := (h𝒰 n).1.isOpen _ (hU n k)
  have hamb : ∀ n k, ∃ W : Set ℝ, IsOpen W ∧
      (Subtype.val : GenericLuzinSpace → ℝ) ⁻¹' W = U n k := by
    intro n k
    exact isOpen_induced_iff.mp (hopen n k)
  choose W hW hWU using hamb
  let V : LuzinGeneric.OpenSequences ℝ := fun n k ↦ ⟨W n k, hW n k⟩
  have hfinite : ∀ n, LuzinGeneric.OmegaCovers
      (fun k ↦ (V n k : Set ℝ)) genericLuzinSet := by
    intro n F hF
    let G : Finset GenericLuzinSpace := F.attach.image
      (fun x ↦ (⟨x.val, hF x.property⟩ : GenericLuzinSpace))
    obtain ⟨k, hk⟩ := hω n G
    refine ⟨k, ?_⟩
    intro x hx
    have hxG : (⟨x, hF hx⟩ : GenericLuzinSpace) ∈ G :=
      Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach F _, rfl⟩
    have hm := hk hxG
    rw [← hWU n k] at hm
    exact hm
  obtain ⟨k, hk⟩ := selection hCH V hfinite
  let T : ℕ → Set GenericLuzinSpace := fun n ↦ U n (k n)
  have hT : ∀ n, T n ∈ 𝒰 n := fun n ↦ hU n (k n)
  have hTf : ∀ F : Finset GenericLuzinSpace, ∃ n, (↑F : Set GenericLuzinSpace) ⊆ T n := by
    intro F
    have hF : (↑(F.image Subtype.val) : Set ℝ) ⊆ genericLuzinSet := by
      rintro x hx
      obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hx
      exact y.property
    obtain ⟨n, hn⟩ := hk (F.image Subtype.val) hF
    refine ⟨n, ?_⟩
    intro x hx
    have hm : x.val ∈ W n (k n) := hn (Finset.mem_image.mpr ⟨x, hx, rfl⟩)
    change x ∈ U n (k n)
    rw [← hWU n (k n)]
    exact hm
  have hc : IsCover (range T) := by
    refine ⟨range_nonempty T, ?_, ?_⟩
    · intro x
      obtain ⟨n, hn⟩ := hTf {x}
      exact ⟨T n, mem_range_self n, hn (Finset.mem_singleton_self x)⟩
    · rintro ⟨n, hn⟩
      exact (h𝒰 n).1.not_univ (hn ▸ hT n)
  refine ⟨T, hT, ⟨⟨hc, ?_⟩, ⟨hc, ?_⟩⟩⟩
  · rintro O ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hT n)
  · intro F
    obtain ⟨n, hn⟩ := hTf F
    exact ⟨T n, mem_range_self n, hn⟩

/-- Every finite power of the actual CH generic Luzin set is Rothberger. -/
theorem rothberger_finite_power (hCH : continuum.{0} = aleph 1) (n : ℕ) :
    Rothberger (Fin n → GenericLuzinSpace) :=
  rothberger_finite_power_of_sOne_omega_omega (sOne_omega_omega hCH)

/-- Every finite power of the actual CH generic Luzin set is Menger. -/
theorem menger_finite_power (hCH : continuum.{0} = aleph 1) (n : ℕ) :
    Menger (Fin n → GenericLuzinSpace) := (rothberger_finite_power hCH n).menger

end TopologyByExample.GenericLuzinSpace
