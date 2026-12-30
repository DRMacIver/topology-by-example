/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Cube

/-!
# A Hilbert cube of variable size

Given a continuous height function with values in the interval, take over
each point the cube of sequences bounded by the height. The projection
from the ordinary product rescales all the coordinates. It only identifies
points above height zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

/-- The fibre over a point consists of sequences in the cube bounded by
the height at that point. -/
abbrev Taper {X : Type*} (h : X → I) := {z : X × Q // ∀ i, z.2 i ≤ h z.1}

namespace Taper

variable {X : Type*} {h : X → I}

/-- Rescale all coordinates by the height. -/
def project (h : X → I) (z : X × Q) : Taper h :=
  ⟨(z.1, fun i ↦ h z.1 * z.2 i), fun _ ↦ unitInterval.mul_le_left⟩

/-- At a zero of the height the entire cube projects to one point.
Everywhere else projection preserves all information. -/
theorem project_eq (h : X → I) (z w : X × Q) :
    project h z = project h w ↔ z.1 = w.1 ∧ (h z.1 = 0 ∨ z.2 = w.2) := by
  rcases z with ⟨x, q⟩
  rcases w with ⟨y, r⟩
  change _ ↔ x = y ∧ (h x = 0 ∨ q = r)
  constructor
  · intro he
    have hxy : x = y := congrArg (fun p : Taper h ↦ p.val.1) he
    subst y
    refine ⟨rfl, or_iff_not_imp_left.mpr fun hne ↦ funext fun i ↦ ?_⟩
    have hi : h x * q i = h x * r i := congrArg (fun p : Taper h ↦ p.val.2 i) he
    exact Subtype.ext (mul_left_cancel₀ (unitInterval.coe_ne_zero.mpr hne)
      (congrArg Subtype.val hi))
  · rintro ⟨rfl, he | rfl⟩
    · apply Subtype.ext
      exact Prod.ext rfl (funext fun i ↦ show h x * q i = h x * r i by
        rw [he, zero_mul, zero_mul])
    · rfl

/-- Divide the coordinates by the height to lift a point. At height zero
all coordinates vanish, and the zero sequence is a lift. -/
theorem project_surjective (h : X → I) : Surjective (project h) := by
  rintro ⟨⟨x, q⟩, hq⟩
  change ∀ i, q i ≤ h x at hq
  let r : Q := fun i ↦ ⟨(q i : ℝ) / h x, unitInterval.div_mem (q i).property.1
    (h x).property.1 (hq i)⟩
  refine ⟨(x, r), Subtype.ext (Prod.ext rfl (funext fun i ↦ ?_))⟩
  change h x * r i = q i
  by_cases hx : h x = 0
  · have hz : q i = 0 := le_antisymm ((hq i).trans_eq hx) (q i).property.1
    rw [hx, zero_mul]
    exact hz.symm
  · exact Subtype.ext (mul_div_cancel₀ _ (unitInterval.coe_ne_zero.mpr hx))

variable [TopologicalSpace X]

/-- Compact heights over compact spaces give compact total spaces. -/
theorem compact [CompactSpace X] (hh : Continuous h) : CompactSpace (Taper h) := by
  have hc : IsClosed {z : X × Q | ∀ i, z.2 i ≤ h z.1} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_le ((continuous_apply i).comp continuous_snd)
      (hh.comp continuous_fst)
  exact isCompact_iff_compactSpace.mp hc.isCompact

/-- The map from the product is continuous even at zero height. -/
theorem continuous_project (hh : Continuous h) : Continuous (project h) := by
  refine (continuous_fst.prodMk (continuous_pi fun i ↦ ?_)).subtype_mk _
  exact (((hh.comp continuous_fst).subtypeVal).mul
    (((continuous_apply i).comp continuous_snd).subtypeVal)).subtype_mk _

end Taper

/-- A continuous map constant on the fibres of a compact Hausdorff
quotient descends to its target. -/
theorem descend {K X Y : Type*} [TopologicalSpace K] [CompactSpace K]
    [TopologicalSpace X] [T2Space X] [TopologicalSpace Y]
    {f : K → X} {g : K → Y} (hf : Continuous f) (hs : Surjective f)
    (hg : Continuous g) (h : ∀ a b, f a = f b → g a = g b) :
    ∃ p : X → Y, Continuous p ∧ ∀ a, p (f a) = g a := by
  obtain ⟨s, he⟩ := hs.hasRightInverse
  have hk (a : K) : g (s (f a)) = g a := h _ _ (he _)
  refine ⟨g ∘ s, (hf.isClosedMap.isQuotientMap hf hs).continuous_iff.mpr ?_, hk⟩
  rwa [show (g ∘ s) ∘ f = g from funext hk]

end TopologyByExample.ConeSquare
