/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteIncidenceIntersections
public import TopologyByExample.Cardinals.TinyBundle003

/-!
# Unfloored cardinal functions of the triangle incidence space

The three vertices generate the dense set. All six faces are needed to cover
the space by least open neighbourhoods. They form an antichain and one
obtains a partition into six chains by pairing a vertex with its singleton face.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.FiniteIncidence

open Point Cardinals.Unfloored

private abbrev F := Face (fun s : Finset (Fin 3) ↦ s.card ≤ 2)

private def faces : Fin 6 → F :=
  ![⟨{0}, by decide⟩, ⟨{1}, by decide⟩, ⟨{2}, by decide⟩,
    ⟨{0, 1}, by decide⟩, ⟨{0, 2}, by decide⟩, ⟨{1, 2}, by decide⟩]

private def point : Fin 3 ⊕ Fin 6 ≃ Triangle :=
  (Equiv.sumCongr (Equiv.refl _) (Equiv.ofBijective faces (by
      unfold Function.Bijective Function.Injective Function.Surjective
      decide +kernel))).trans
    ⟨Sum.elim vertex face, (fun | vertex i => .inl i | face s => .inr s),
      by rintro (_ | _) <;> rfl, by rintro (_ | _) <;> rfl⟩

private def table : Table (Fin 3 ⊕ Fin 6) Triangle where
  point := point
  rel
    | .inl i, .inl j => decide (j = i)
    | .inl i, .inr j => decide (i ∈ (faces j).val)
    | .inr _, .inl _ => false
    | .inr i, .inr j => decide (j = i)
  spec a b := by
    rw [Topology.IsUpperSet.specializes_iff_le]
    change point b = point a ∨ incident (point b) (point a) ↔ _
    rw [point.injective.eq_iff]
    cases a <;> cases b <;> simp [point, incident]

/-- The six faces certify both the cover degree and the width. -/
theorem triangleProfile : Profile Triangle 9 9 3 6 6 6 :=
  table.profile_t0 Sum.inl Sum.inr Sum.inr
    (Sum.elim (fun i ↦ i.castLE (by decide)) id) (by decide +kernel)

/-- There are three vertices and six faces. -/
theorem triangle_size : #Triangle = 9 := by simpa using triangleProfile.size

end TopologyByExample.FiniteIncidence
