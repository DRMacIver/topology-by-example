/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ScottPairs
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Spaces.OmegaOne
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01

/-!
# Countable supports beneath a copy of βℕ

Adjoin all countably supported points to a copy of βℕ in the continuum
power of the Sierpiński space. Countably supported points have countable
local bases. A sequence tending to any other point must eventually lie
in βℕ since its countably supported terms together use only countably
many coordinates. Thus it is eventually constant.

Under CH every point is the limit of the increasing chain of its
countable initial restrictions. Each restriction lies below the given
point in the specialization order. This proves pseudoradiality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.CountableSupports

open RadialMore

private abbrev Cube := SierpinskiPower.Space

private def small (a : Cube) := {i | a i}.Countable

private abbrev X (f : Ultrafilter ℕ → Cube) := {a : Cube // small a ∨ a ∈ range f}

variable {f : Ultrafilter ℕ → Cube}

private def copy (f : Ultrafilter ℕ → Cube) (u : Ultrafilter ℕ) : X f :=
  ⟨f u, Or.inr (mem_range_self u)⟩

private theorem emb (hf : IsEmbedding f) : IsEmbedding (copy f) := by
  exact IsEmbedding.of_comp (g := Subtype.val) (hf.continuous.subtype_mk _) continuous_subtypeVal hf

private theorem countable_at (x : X f) (h : small x.val) : (𝓝 x).IsCountablyGenerated := by
  let S := {i | x.val i}
  have : Countable S := h.to_subtype
  let p (y : X f) (i : S) := y.val i.val
  have he : 𝓝 x = comap p (𝓝 (p x)) := by
    apply le_antisymm
    · exact map_le_iff_le_comap.mp
        (show Continuous p from continuous_pi fun i ↦
          (continuous_apply i.val).comp continuous_subtypeVal).continuousAt
    apply tendsto_id'.mp
    apply tendsto_subtype_rng.mpr
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
    have ht : Tendsto p (comap p (𝓝 (p x))) (𝓝 (p x)) := tendsto_comap
    exact tendsto_nhds_Prop.mp (tendsto_pi_nhds.mp ht (⟨i, hi⟩ : S)) hi
  rw [he]
  infer_instance

private theorem alpha (hf : IsEmbedding f) : Alpha.Space .one (X f) := by
  constructor
  intro x s hs _
  by_cases hx : small x.val
  · have := countable_at x hx
    exact Alpha.diagonal _ s hs (fun _ _ ↦ inferInstance)
  obtain ⟨u, hu, _, ht⟩ := Alpha.tendsto_of_infinite (hs 0).2.2 (hs 0).2.1
  let D := {n | small (u n).val}
  let S := ⋃ n ∈ D, {i | (u n).val i}
  have hc : S.Countable := D.to_countable.biUnion fun n hn ↦ hn
  obtain ⟨i, hi, his⟩ := not_subset.mp (show ¬{i | x.val i} ⊆ S from fun h ↦ hx (hc.mono h))
  have hev := tendsto_nhds_Prop.mp (tendsto_pi_nhds.mp
    (tendsto_subtype_rng.mp ht) i) hi
  obtain ⟨k, hk⟩ := eventually_atTop.mp hev
  have hr (n : ℕ) : u (n + k) ∈ range (copy f) := by
    have hn : ¬small (u (n + k)).val := fun h ↦ his
      (mem_iUnion₂.mpr ⟨_, h, hk _ (Nat.le_add_left k n)⟩)
    obtain ⟨v, hv⟩ := (u (n + k)).property.resolve_left hn
    exact ⟨v, Subtype.ext hv⟩
  obtain ⟨v, hv⟩ := x.property.resolve_left hx
  have he : copy f v = x := Subtype.ext hv
  choose w hw using hr
  have htw : Tendsto w atTop (𝓝 v) := by
    rw [(emb hf).isInducing.tendsto_nhds_iff, he]
    exact (ht.comp (tendsto_add_atTop_nat k)).congr (fun n ↦ (hw n).symm)
  have := StoneCechNaturals.extremallyDisconnected
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto w v htw)
  have heq := hu ((hw n).symm.trans ((congrArg (copy f)
    ((hn n le_rfl).trans (hn (n+1) (Nat.le_succ n)).symm)).trans (hw (n+1))))
  omega

private theorem pseudo (f : Ultrafilter ℕ → Cube) (ch : Cardinal.continuum.{0} = ℵ₁) :
    Pseudo (X f) := by
  obtain ⟨r⟩ : Nonempty (Set ℕ ≃ OmegaOne) := Cardinal.eq.mp (by
    rw [mk_set_nat, ch, OmegaOne, mk_toType, Ordinal.card_omega])
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  let y (a : OmegaOne) (i : Set ℕ) := r i ≤ a ∧ x.val i
  have hsmall (a : OmegaOne) : small (y a) :=
    ((OmegaOne.countable_Iic a).preimage r.injective).mono fun _ hi ↦ hi.1
  let z (a : OmegaOne) : X f := ⟨y a, .inl (hsmall a)⟩
  refine ha.mem (f := z) (fun a ↦ ?_) ?_
  · have hc : z a ∈ closure A := by
      have ht : Tendsto (fun _ : ℕ ↦ x) atTop (𝓝 (z a)) := by
        apply tendsto_subtype_rng.mpr
        refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
        exact Eventually.of_forall fun _ ↦ hi.2
      exact isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun _ ↦ hx)
    have := countable_at (z a) (hsmall a)
    obtain ⟨S, _, _, _, hs, ht⟩ := (based_countable (𝓝 (z a))).radial hc
    exact ha S hs _ ht
  apply tendsto_subtype_rng.mpr
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
  exact (eventually_ge_atTop (r i)).mono fun _ h ↦ ⟨h, hi⟩

/-- Under CH the augmented copy of βℕ is pseudoradial and satisfies α₄. -/
public theorem op11337 (ch : Cardinal.continuum.{0} = ℵ₁) : FrontierMined.RankedTriple0365 := by
  obtain ⟨f, hf⟩ := SierpinskiPower.containsBeta.out
  exact ⟨X f, inferInstance, Alpha.three_four (Alpha.two_three (Alpha.one_two (alpha hf))),
    ⟨copy f, emb hf⟩, pseudo f ch⟩

end TopologyByExample.OpenProblems.CountableSupports
