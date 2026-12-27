/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DoublePoints.Relation
public import TopologyByExample.Theorems.CellLike.EnlargeQuotient
public import TopologyByExample.Theorems.LightDimension

/-!
# A finite-to-one map to the ambient quotient

The quotient is compact metrizable by the closed graph criterion.
The map of the original target into it identifies at most two
points per fibre, so dimension lowering applies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

namespace PairedFibres

variable {X Y Z : Type*} {f : X → Y} {p : X → Z} (h : PairedFibres f p)

/-- The induced map of the original range. -/
def values (hs : Surjective f) (y : Y) : h.Target :=
  h.collapse (p (surjInv hs y))

theorem values_eq (hs : Surjective f) (x : X) :
    h.values hs (f x) = h.collapse (p x) :=
  (h.original _ _).mpr (Or.inl (surjInv_eq hs _))

theorem values_iff (hs : Surjective f) {a b : Y} :
    h.values hs a = h.values hs b ↔ Enlarge.Rel f p a b := by
  unfold values
  rw [h.original, surjInv_eq hs, surjInv_eq hs]

theorem finite_values (hs : Surjective f) (z : h.Target) : (h.values hs ⁻¹' {z}).Finite := by
  rcases (h.values hs ⁻¹' {z}).eq_empty_or_nonempty with he | ⟨a, ha⟩
  · rw [he]
    exact finite_empty
  have he (b : Y) (hb : b ∈ h.values hs ⁻¹' {z}) : Enlarge.Rel f p a b :=
    (h.values_iff hs).mp ((show h.values hs a = z from ha).trans (Eq.symm hb))
  rcases h.class_cases a with hx | ⟨u, v, -, -, -, huv⟩
  · exact (finite_singleton a).subset fun b hb ↦ hx b (he b hb)
  · exact ((finite_singleton (f v)).insert (f u)).subset fun b hb ↦ (huv b).mp (he b hb)

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    [CompactSpace X] [T2Space Y] [MetrizableSpace Z]

theorem closed_graph (hf : Continuous f) (hp : Continuous p) :
    IsClosed {q : Z × Z | Rel p f q.1 q.2} := by
  let K := {q : X × X | Enlarge.Rel f p (f q.1) (f q.2)}
  have hk : IsClosed K := (Enlarge.closed_graph hf hp).preimage (hf.prodMap hf)
  have he : {q : Z × Z | Rel p f q.1 q.2} = diagonal Z ∪ Prod.map p p '' K := by
    ext ⟨a, b⟩
    constructor
    · rintro (e | ⟨x, y, rfl, rfl, hxy⟩)
      · exact Or.inl e
      · exact Or.inr ⟨(x, y), hxy, rfl⟩
    · rintro (e | ⟨⟨x, y⟩, hxy, h'⟩)
      · exact Or.inl e
      · exact Or.inr ⟨x, y, congrArg Prod.fst h', congrArg Prod.snd h', hxy⟩
  rw [he]
  exact isClosed_diagonal.union (hk.isCompact.image (hp.prodMap hp)).isClosed

theorem metrizable [CompactSpace Z] (hf : Continuous f) (hp : Continuous p) :
    MetrizableSpace h.Target :=
  metrizable_quotient_of_closed_graph _ (closed_graph hf hp)

omit [MetrizableSpace Z] in
theorem values_cont (hf : Continuous f) (hs : Surjective f) (hp : Continuous p) :
    Continuous (h.values hs) := by
  apply (hf.isClosedMap.isQuotientMap hf hs).continuous_iff.mpr
  rw [show h.values hs ∘ f = h.collapse ∘ p from funext (h.values_eq hs)]
  exact continuous_quotient_mk'.comp hp

theorem dimension [CompactSpace Y] [CompactSpace Z]
    (hf : Continuous f) (hs : Surjective f) (hp : Continuous p)
    {n : ℕ} (hd : CoveringDimLe h.Target n) : CoveringDimLe Y n := by
  have := h.metrizable hf hp
  refine MonotoneLight.coveringDimLe_of_light ⟨h.values hs, h.values_cont hf hs hp⟩
    (fun z K hK hc ↦ ?_) hd
  exact hc.isDiscrete_iff_subsingleton.mp ((h.finite_values hs z).subset hK).isDiscrete

end PairedFibres

end TopologyByExample.CellLike
