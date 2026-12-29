/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrMonos.Compare

/-!
# Combining two copies of a filtered group

On every complementary vector space choose a map from the square
with finite kernel. Combining these along the filtration gives one
map respecting all layers at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrMonos

open BohrLayers

variable {E : Type} [AddCommGroup E] {p i b t N : ℕ} {L M B : AddSubgroup E}

/-- Two copies of a group can be mapped back to it with finite
kernel, preserving each layer in the filtration. -/
def Fold (p : ℕ) (L : AddSubgroup E) : Prop :=
  ∃ f : L × L →+ L, Finite f.ker ∧ ∀ j (x y : L), x.val ∈ layer E p j →
    y.val ∈ layer E p j → (f (x, y)).val ∈ layer E p j

theorem Fold.finite [Finite L] : Fold p L :=
  ⟨0, inferInstance, fun j _ _ _ _ ↦ (layer E p j).zero_mem⟩

/-- Split both factors and group the two copies of each summand together. -/
def regroup (hb : Split L M B) : L × L ≃+ (B × B) × M × M :=
  (hb.parts.prodCongr hb.parts).trans (AddEquiv.prodProdProdComm B M B M)

theorem fold_step (hp : p.Prime) (h : Fold p (layer E p (i + 1))) :
    Fold p (layer E p i) := by
  obtain ⟨B, hb⟩ := split_exists (D := E) hp i
  obtain ⟨u, hu⟩ := double hp (fun x : B ↦ Subtype.ext (hb.le x.property).1)
  obtain ⟨v, hv, hm⟩ := h
  let f := hb.parts.symm.toAddMonoidHom.comp ((u.prodMap v).comp (regroup hb).toAddMonoidHom)
  refine ⟨f, ker_comp (ker_of_injective hb.parts.symm.injective)
    (ker_comp (ker_prod hu hv) (ker_of_injective (regroup hb).injective)), ?_⟩
  intro j x y hx hy
  rcases le_or_gt j i with h | h
  · exact layer_mono h (f (x, y)).property
  let z : layer E p (i + 1) := ⟨x.val, layer_mono h hx⟩
  let w : layer E p (i + 1) := ⟨y.val, layer_mono h hy⟩
  change (u ((hb.parts x).1, (hb.parts y).1)).val +
    (v ((hb.parts x).2, (hb.parts y).2)).val ∈ layer E p j
  rw [hb.snd x z.property, hb.snd y w.property]
  change (u 0).val + (v (z, w)).val ∈ layer E p j
  rw [map_zero, AddSubgroup.coe_zero, zero_add]
  exact hm j z w hx hy

theorem fold_layer (hE : ∀ x : E, N • x = 0) (h : Part N p b t) (hi : i ≤ b) :
    Fold p (layer E p i) := by
  induction hi using Nat.decreasingInduction with
  | self => rw [h.bottom hE]; exact Fold.finite
  | of_succ _ _ ih => exact fold_step h.prime ih

end TopologyByExample.OpenProblems.Resolved.BohrMonos
