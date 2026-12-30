/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Lifts

/-!
# Observing selected coordinates in a product of resolutions

Compactness makes finitely many fibre coordinates suffice to
separate two points in any compact family of distinct pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Products

open scoped unitInterval

variable {ι : Type*} {E : ι → Set ℝ}

/-- Product of resolutions with the indicated site sets. -/
abbrev Family (E : ι → Set ℝ) := ∀ i, Space (E i)

/-- Retain all base coordinates and the specified exceptional coordinates. -/
def observe (S : ∀ i, Set (E i)) (p : Family E) : (ι → Box) × (∀ i, S i → ℝ) :=
  (fun i ↦ base (p i), fun i x ↦ z x.val (p i))

/-- Every coordinate projection in an observation is continuous. -/
theorem continuous_observe (S : ∀ i, Set (E i)) : Continuous (observe S) :=
  (continuous_pi fun i ↦ continuous_base.comp (continuous_apply i)).prodMk
    (continuous_pi fun i ↦ continuous_pi fun x ↦ (continuous_z x.val).comp (continuous_apply i))

/-- Keeping more sites gives a finer equivalence relation. -/
theorem observe_mono {S T : ∀ i, Set (E i)} (h : ∀ i, S i ⊆ T i)
    {p q : Family E} (he : observe T p = observe T q) : observe S p = observe S q := by
  have hbase := congrArg Prod.fst he
  refine Prod.ext hbase (funext fun i ↦ funext fun x ↦ ?_)
  exact congrFun (congrFun (congrArg Prod.snd he) i) ⟨x.val, h i x.property⟩

/-- Separating a compact set from the diagonal takes only finitely
many exceptional coordinates in addition to the base coordinates. -/
theorem finite_separation {K : Set (Family E × Family E)} (hk : IsCompact K)
    (hd : ∀ p, (p, p) ∉ K) :
    ∃ S : ∀ i, Set (E i), (∀ i, (S i).Finite) ∧
      ∀ p q, (p, q) ∈ K → observe S p ≠ observe S q := by
  classical
  let B (p : Family E) (i : ι) := base (p i)
  have hb : Continuous B := continuous_pi fun i ↦ continuous_base.comp (continuous_apply i)
  let L := K ∩ {a : Family E × Family E | B a.1 = B a.2}
  have hl : IsCompact L := hk.inter_right
    (isClosed_eq (hb.comp continuous_fst) (hb.comp continuous_snd))
  let U (w : Σ i, E i) := {a : Family E × Family E | z w.2 (a.1 w.1) ≠ z w.2 (a.2 w.1)}
  have hu (w) : IsOpen (U w) :=
    isOpen_ne_fun ((continuous_z _).comp ((continuous_apply _).comp continuous_fst))
      ((continuous_z _).comp ((continuous_apply _).comp continuous_snd))
  have hcover : L ⊆ ⋃ w, U w := by
    rintro ⟨p, q⟩ ⟨h, he⟩
    by_contra hn
    have he' : p = q := by
      refine funext fun i ↦ point_eq (congrFun he i) fun x ↦ ?_
      exact by_contra fun h' ↦ hn (mem_iUnion.mpr ⟨⟨i, x⟩, h'⟩)
    exact hd q (he' ▸ h)
  obtain ⟨F, hF⟩ := hl.elim_finite_subcover U hu hcover
  let S (i : ι) := {x : E i | (⟨i, x⟩ : Σ i, E i) ∈ F}
  refine ⟨S, fun i ↦ F.finite_toSet.preimage
    ((show Injective (fun x : E i ↦ (⟨i, x⟩ : Σ i, E i)) from
      fun _ _ h ↦ by simpa using h).injOn), ?_⟩
  intro p q h he
  obtain ⟨⟨i, x⟩, hx, hne⟩ := mem_iUnion₂.mp
    (hF (show (p, q) ∈ L from ⟨h, congrArg Prod.fst he⟩))
  exact hne (congrFun (congrFun (congrArg Prod.snd he) i) ⟨x, hx⟩)

end Products

end TopologyByExample.LuzinResolution
