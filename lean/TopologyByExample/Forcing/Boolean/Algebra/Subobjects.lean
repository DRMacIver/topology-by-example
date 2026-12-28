/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Subalgebra

/-!
# Complete subalgebras of a specified forcing

In a fixed ambient algebra we can take intersections and generate
complete subalgebras by arbitrary families, including empty families.
This requires no choice of a support convention for iterations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

universe v

namespace CompleteSubalgebra

variable {A : Type u} {B : Type v} [CompleteBooleanAlgebra A] [CompleteBooleanAlgebra B]

instance : InfSet (CompleteSubalgebra B) where
  sInf S := ofSup {b | ∀ D ∈ S, b ∈ D}
    (fun _ h D hD => D.compl_mem' (h D hD))
    (fun _ h D hD => D.sSupClosed' fun _ hx => h hx D hD)

instance : CompleteLattice (CompleteSubalgebra B) :=
  completeLatticeOfInf _ fun _ =>
    ⟨fun D hD _ hx => hx D hD, fun _ h _ hx _ hD => h hD hx⟩

theorem mem_sInf {S : Set (CompleteSubalgebra B)} {a : B} :
    a ∈ sInf S ↔ ∀ D ∈ S, a ∈ D := Iff.rfl

theorem iSup_mem (D : CompleteSubalgebra B) {ι : Sort*} {f : ι → B} (h : ∀ i, f i ∈ D) :
    (⨆ i, f i) ∈ D :=
  D.sSupClosed' (Set.range_subset_iff.mpr h)

theorem iInf_mem (D : CompleteSubalgebra B) {ι : Sort*} {f : ι → B} (h : ∀ i, f i ∈ D) :
    (⨅ i, f i) ∈ D :=
  D.sInfClosed' (Set.range_subset_iff.mpr h)

/-- The image of a complete homomorphism is closed under all operations. -/
def range (e : CompleteLatticeHom A B) : CompleteSubalgebra B :=
  ofSup (Set.range e)
    (by
      rintro _ ⟨x, rfl⟩
      exact ⟨xᶜ, map_compl' e x⟩)
    (by
      intro s hs
      choose f hf using fun a : s => hs a.property
      refine ⟨⨆ a, f a, ?_⟩
      rw [map_iSup, sSup_eq_iSup']
      exact iSup_congr hf)

end CompleteSubalgebra

end TopologyByExample.Forcing
