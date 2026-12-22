/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PatchCone
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWCompact1D

/-!
# Fundamental group injection for a cone admitting compression

Apply compression to a square relative to its boundary to reflect
homotopies of loops in the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.PatchCone

variable {X E : Type} [TopologicalSpace X] [TopologicalSpace E] (f : C(E, X))

/-- Inclusion of the base induces an injection on fundamental groups
whenever maps can be compressed relative to closed subsets. -/
theorem injective_piOne (h : Compress f) (x : X) :
    Function.Injective (FundamentalGroup.map ⟨base f, continuous_base f⟩ x) := by
  rintro ⟨a⟩ ⟨b⟩ hab
  replace hab := congrArg CategoryTheory.End.asHom hab
  congr 1
  induction a using Path.Homotopic.Quotient.ind with | mk p =>
  induction b using Path.Homotopic.Quotient.ind with | mk q =>
  have hh : (p.map (continuous_base f)).Homotopic (q.map (continuous_base f)) :=
    Path.Homotopic.Quotient.exact hab
  obtain ⟨H⟩ := hh
  let S : Set (I × I) := Prod.fst ⁻¹' {0, 1} ∪ Prod.snd ⁻¹' {0, 1}
  have hc : IsClosed ({0, 1} : Set I) := isClosed_singleton.union isClosed_singleton
  have hs : IsClosed S := (hc.preimage continuous_fst).union (hc.preimage continuous_snd)
  have hm : MapsTo H S (range (base f)) := by
    rintro ⟨s, t⟩ (ht | ht)
    · rcases (show s = 0 ∨ s = 1 from ht) with rfl | rfl
      · exact ⟨p t, (H.apply_zero t).symm⟩
      · exact ⟨q t, (H.apply_one t).symm⟩
    · exact ⟨p t, (H.prop' s t ht).symm⟩
  obtain ⟨g, hg⟩ := h ⟨H, H.continuous⟩ S hs hm
  have hi : Function.Injective (base f) := fun _ _ he ↦ Sum.inl.inj (Option.some.inj he)
  have he (u : I × I) (hu : u ∈ S) : base f (g u) = H u := (hg.fst_eq_snd hu).symm
  exact Path.Homotopic.Quotient.eq.mpr ⟨{
    toFun := g
    continuous_toFun := g.continuous
    map_zero_left := fun t ↦ hi ((he (0, t) (.inl (.inl rfl))).trans (H.apply_zero t))
    map_one_left := fun t ↦ hi ((he (1, t) (.inl (.inr rfl))).trans (H.apply_one t))
    prop' := fun s t ht ↦ hi ((he (s, t) (.inr ht)).trans (H.prop' s t ht))
  }⟩

/-- A cone with torsion-free fundamental groups has torsion-free base
when compression is available. -/
theorem torsionFree (h : Compress f) [ht : TorsionFreeFundamentalGroupSpace (Space f)] :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  apply injective_piOne f h x
  rw [map_one]
  exact ht.out _ _ n hn (by rw [← map_pow, hg, map_one])

end TopologyByExample.PatchCone
