/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Puncture
public import TopologyByExample.Theorems.PL.Surface.Shelling
public import TopologyByExample.Theorems.PL.Bistellar.Homeomorphism

/-!
# Conical filling of a punctured spherical surface

The deletion of any vertex of a spherical surface is bistellarly equivalent,
relative to the link, to the cone on that link. On realizations this gives a
homeomorphism preserving every boundary point in its original coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

namespace SphericalSurface

variable {V : Type*} [DecidableEq V] {K : PreAbstractSimplicialComplex V} {v : V}

/-- Bistellar equivalence relative to the link of the deleted vertex. -/
theorem deletion_bistellar [Finite V] (h : SphericalSurface K) (hv : {v} ∈ K) :
    Bistellar.Equivalent (link K {v}) (deletion K v) (cone (link K {v}) v) := by
  obtain ⟨A, hs, hdel, hlink⟩ := h.punctured_disk hv
  rw [← hdel, ← hlink]
  apply hs.bistellar
  rw [hdel]
  exact fun g ↦ (mem_deletion.mp g).2 (mem_singleton_self _)

/-- A spherical surface with a vertex removed is homeomorphic to the
cone over the link by a map that restricts to the identity on the link. -/
theorem deletion_cone [Fintype V] (h : SphericalSurface K) (hv : {v} ∈ K) :
    ∃ f : Realization (deletion K v) ≃ₜ Realization (cone (link K {v}) v),
      ∀ x : Realization (link K {v}),
        (f (incl (link_singleton_le_deletion K v) x)).val = x.val := by
  obtain ⟨f, hf⟩ := (h.deletion_bistellar hv).realization
  exact ⟨f, fun x ↦ hf (incl (link_singleton_le_deletion K v) x) x.support_mem⟩

end SphericalSurface

end TopologyByExample.PL
