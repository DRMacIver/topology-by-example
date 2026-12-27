/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.BlockHomotopy
public import TopologyByExample.Theorems.MaltsevCompact.K.ChangeCharts

/-!
# Injectivity of the equivariant Bott homomorphism

Stable equality of two coordinate classes is an isomorphism between
their glued bundles after adding constant summands. It gives a homotopy
between two coordinate blocks, with changes of chart on the base. Equality
of the coordinate summands now follows from the polynomial index.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

variable {P Q : Bundle (X.prod (sphere χ))}

/-- Recover the original K classes from any stable identification of
two bundles clutched by their coordinates. -/
theorem coordinate_cancel (d : Display (coordinate χ E) P) (e : Display (coordinate χ F) Q)
    (U V : Bundle X) (h : (P.add (U.over (sphere χ))).Iso (Q.add (V.over (sphere χ)))) :
    k E = k F := by
  obtain ⟨l, r, c, h₀, h₁⟩ :=
    (d.add (Display.ident χ U)).homotopy (e.add (Display.ident χ V)) h
  let B : Block χ (E.add U) ((E.twist χ).add U) := ⟨F, V, l, r⟩
  let C : Block χ (E.add U) ((E.twist χ).add U) := ⟨E, U, .project _, .ident _⟩
  exact (B.homotopy C c (fun x z ↦ ContinuousLinearMap.ext (h₀ x z))
    (fun x z ↦ ContinuousLinearMap.ext (h₁ x z))).symm

theorem coordinate_injective (h : symbol (coordinate χ E) = symbol (coordinate χ F)) :
    k E = k F := by
  obtain ⟨P, ⟨d⟩⟩ := realize (coordinate χ E)
  obtain ⟨Q, ⟨e⟩⟩ := realize (coordinate χ F)
  have hs : k (P.add ((F.twist χ).over (sphere χ))) =
      k (Q.add ((E.twist χ).over (sphere χ))) := by
    rw [k_add, k_add, d.eq, e.eq]
    exact sub_eq_sub_iff_add_eq_add.mp h
  obtain ⟨W, hw⟩ := stable hs
  apply coordinate_cancel d e ((F.twist χ).add (.full X W)) ((E.twist χ).add (.full X W))
  exact ((Bundle.iso_assoc P _ _).symm.trans hw).trans (Bundle.iso_assoc Q _ _)

/-- Equivariant Bott injectivity for a character line. -/
theorem bott_injective (χ : G →* Circle) (X : Base G) : Injective (bott χ (X := X)) := by
  intro a b h
  obtain ⟨E, F, e⟩ := represent (a - b)
  have q : bott χ (a-b) = 0 := by rw [map_sub, h, sub_self]
  rw [e, map_sub, bott_k, bott_k] at q
  exact sub_eq_zero.mp (e.trans (sub_eq_zero.mpr (coordinate_injective (sub_eq_zero.mp q))))

end TopologyByExample.MaltsevCompact.K
