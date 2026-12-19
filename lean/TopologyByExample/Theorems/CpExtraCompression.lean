/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpSeparable
public import Mathlib.Data.List.TFAE
import Mathlib.Tactic.TFAE
import TopologyByExample.Theorems.GDeltaProperties
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Separability of the domain and countable pseudocharacter of the pointwise space

Restriction to a countable dense set gives a compression. Conversely, the finite
supports of a countable family of neighbourhoods isolating a constant function
have dense union if the constant can be joined to a different value by a path.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [τ : TopologicalSpace Y]

private theorem restrict_compression (hx : SeparableSpace X)
    {Z : Type*} [TopologicalSpace Z] [MetrizableSpace Z] {j : Y → Z}
    (hj : Continuous j) (hi : Function.Injective j) :
    ∃ t : TopologicalSpace (PointwiseFunctionSpace X Y),
      @instTopologicalSpace X Y _ τ ≤ t ∧
      @MetrizableSpace _ t ∧ (SeparableSpace Z → @SeparableSpace _ t) := by
  classical
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  have : Countable D := hd.to_subtype
  let e (f : PointwiseFunctionSpace X Y) (x : D) := j (f.toFun x.val)
  have he : Continuous e := continuous_pi fun x ↦ hj.comp (continuous_eval x.val)
  have hinj : Function.Injective e := by
    intro f g heq
    have hfg : j ∘ f.toFun = j ∘ g.toFun := hD.denseRange_subtypeVal.equalizer
      (hj.comp f.toContinuousMap.continuous) (hj.comp g.toContinuousMap.continuous) heq
    exact isEmbedding_toFun.injective (funext fun x ↦ hi (congrFun hfg x))
  let := TopologicalSpace.metrizableSpaceMetric Z
  let := Encodable.ofCountable D
  let := PiCountable.metricSpace (F := fun _ : D ↦ Z)
  let t := TopologicalSpace.induced e Pi.topologicalSpace
  refine ⟨t, continuous_iff_le_induced.mp he, ?_⟩
  let : TopologicalSpace (PointwiseFunctionSpace X Y) := t
  have h : IsEmbedding e := ⟨⟨rfl⟩, hinj⟩
  refine ⟨h.metrizableSpace, fun hs ↦ ?_⟩
  have := UniformSpace.secondCountable_of_separable Z
  have := h.isInducing.secondCountableTopology
  infer_instance

/-- A separable domain and a submetrizable target give a submetrizable
pointwise function space. -/
theorem submetrizable (hx : SeparableSpace X) (hy : SubmetrizableSpace Y) :
    SubmetrizableSpace (PointwiseFunctionSpace X Y) := by
  obtain ⟨t, ht, hm⟩ := hy.exists_metrizable_le
  obtain ⟨s, hs, hsm, _⟩ := @restrict_compression X Y _ τ hx Y t hm id
    (@continuous_id_of_le Y τ t ht) Function.injective_id
  let := τ
  let := @instTopologicalSpace X Y _ τ
  exact ⟨s, hs, hsm⟩

/-- A separable metrizable compression of the target passes to pointwise
function spaces on separable domains. -/
theorem separableCompression (hx : SeparableSpace X) (hy : SeparableCompression Y) :
    SeparableCompression (PointwiseFunctionSpace X Y) := by
  obtain ⟨t, ht, hm, hsep⟩ := hy.exists_topology
  obtain ⟨s, hs, hsm, hss⟩ := @restrict_compression X Y _ τ hx Y t hm id
    (@continuous_id_of_le Y τ t ht) Function.injective_id
  let := τ
  let := @instTopologicalSpace X Y _ τ
  exact ⟨s, hs, hsm, hss hsep⟩

/-- Pointwise equality of continuous maps into a Hausdorff space can be
tested on a dense subset. -/
theorem eq_of_eqOn_dense [T2Space Y] {D : Set X} (hd : Dense D)
    {f g : PointwiseFunctionSpace X Y} (he : EqOn f.toFun g.toFun D) : f = g :=
  isEmbedding_toFun.injective (hd.denseRange_subtypeVal.equalizer
    f.toContinuousMap.continuous g.toContinuousMap.continuous (funext fun x ↦ he x.property))

/-- A Gδ diagonal passes to pointwise function spaces on separable domains
when the target is Hausdorff. -/
theorem gdeltaDiagonal (hx : SeparableSpace X) (hy : T2Space Y)
    (h : IsGδ (diagonal Y)) : IsGδ (diagonal (PointwiseFunctionSpace X Y)) := by
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  let e (x : X) (f : PointwiseFunctionSpace X Y) := f.toFun x
  have he : diagonal (PointwiseFunctionSpace X Y) =
      ⋂ x ∈ D, Prod.map (e x) (e x) ⁻¹' diagonal Y := by
    ext ⟨f, g⟩
    simp only [mem_diagonal_iff, mem_iInter, mem_preimage, Prod.map_apply]
    exact ⟨by rintro rfl _ _; rfl, fun hfg ↦ eq_of_eqOn_dense hD fun x hx ↦ hfg x hx⟩
  rw [he]
  exact IsGδ.biInter hd fun x _ ↦ h.preimage ((continuous_eval x).prodMap (continuous_eval x))

/-- Gδ points pass to pointwise function spaces on separable domains when
the target is Hausdorff. -/
theorem gdeltaPoints (hx : SeparableSpace X) (hy : T2Space Y)
    (h : ∀ y : Y, IsGδ ({y} : Set Y)) (f : PointwiseFunctionSpace X Y) :
    IsGδ ({f} : Set (PointwiseFunctionSpace X Y)) := by
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  have he : {f} = ⋂ x ∈ D, {g : PointwiseFunctionSpace X Y | g.toFun x = f.toFun x} := by
    ext g
    simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
    exact ⟨by rintro rfl _ _; rfl, fun hgf ↦ eq_of_eqOn_dense hD fun x hx ↦ hgf x hx⟩
  rw [he]
  exact IsGδ.biInter hd fun x _ ↦ (h (f.toFun x)).preimage (continuous_eval x)

/-- If a constant function with a nontrivial path in the target starting
at its value is a Gδ point, the completely regular domain is separable. -/
theorem separable_of_gdelta_const [CompletelyRegularSpace X] {a b : Y}
    (p : Path a b) (hab : a ≠ b)
    (h : IsGδ ({⟨ContinuousMap.const X a⟩} : Set (PointwiseFunctionSpace X Y))) :
    SeparableSpace X := by
  classical
  let c : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X a⟩
  obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
  have hu : c ∈ ⋂ n, U n := he ▸ mem_singleton c
  choose s V hv hs using fun n ↦ exists_finset_nhds ((ho n).mem_nhds (mem_iInter.mp hu n))
  let D := ⋃ n, (s n : Set X)
  refine ⟨D, countable_iUnion fun n ↦ (s n).countable_toSet, fun x ↦ ?_⟩
  by_contra hx
  obtain ⟨f, hf, hfx, hfd⟩ :=
    CompletelyRegularSpace.completely_regular x _ isClosed_closure hx
  let g : PointwiseFunctionSpace X Y := ⟨⟨p.symm ∘ f, p.symm.continuous.comp hf⟩⟩
  have hg : g = c := by
    apply mem_singleton_iff.mp
    rw [show {c} = ⋂ n, U n from he]
    refine mem_iInter.mpr fun n ↦ hs n g fun y hy ↦ ?_
    have hfy : f y = 1 := hfd (subset_closure (mem_iUnion.mpr ⟨n, hy⟩))
    change p.symm (f y) ∈ V n y
    rw [hfy, p.symm.target]
    exact mem_of_mem_nhds (hv n y)
  apply hab
  calc
    a = g.toFun x := by rw [hg]; rfl
    _ = b := by change p.symm (f x) = b; rw [hfx, p.symm.source]

/-- Gδ points in the pointwise topology imply separability of the
completely regular domain when the target has a nonconstant path. -/
theorem separable_or_totallyPathDisconnected (hx : CompletelyRegularSpace X)
    (h : ∀ f : PointwiseFunctionSpace X Y, IsGδ ({f} : Set (PointwiseFunctionSpace X Y))) :
    SeparableSpace X ∨ TotallyPathDisconnectedSpace Y := by
  refine or_iff_not_imp_right.mpr fun hp ↦ ?_
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  exact separable_of_gdelta_const p hab (h _)

/-- For real-valued functions on a completely regular domain the Gδ test
at zero characterises separability of the domain and of the double iterate. -/
theorem separability_tfae (X : Type*) [TopologicalSpace X] [CompletelyRegularSpace X] :
    List.TFAE [SeparableSpace X, SeparableCompression (PointwiseFunctionSpace X ℝ),
      SubmetrizableSpace (PointwiseFunctionSpace X ℝ),
      IsGδ (diagonal (PointwiseFunctionSpace X ℝ)),
      ∀ f : PointwiseFunctionSpace X ℝ, IsGδ ({f} : Set (PointwiseFunctionSpace X ℝ)),
      IsGδ ({⟨ContinuousMap.const X 0⟩} : Set (PointwiseFunctionSpace X ℝ)),
      SeparableSpace (PointwiseFunctionSpace (PointwiseFunctionSpace X ℝ) ℝ)] := by
  tfae_have 1 → 2 := fun hx ↦ separableCompression hx SeparableCompression.of_separable
  tfae_have 2 → 3 := fun h ↦ SeparableCompression.submetrizable
  tfae_have 3 → 4 := fun h ↦ gdeltaDiagonal_of_submetrizable
  tfae_have 4 → 5 := gdeltaPoints_of_gdeltaDiagonal
  tfae_have 5 → 6 := fun h ↦ h _
  tfae_have 6 → 1 := separable_of_gdelta_const (PathConnectedSpace.joined 0 (1 : ℝ)).some
    zero_ne_one
  tfae_have 2 → 7 := fun h ↦ separable h inferInstance inferInstance
  tfae_have 7 → 2 := by
    intro h
    exact (compression_or_totallyPathDisconnected (completelyRegularSpace inferInstance)
      (t1Space inferInstance) inferInstance inferInstance h).resolve_right fun ht ↦
      zero_ne_one (ht.eq_of_joined 0 1 (PathConnectedSpace.joined 0 1))
  tfae_finish

/-- Double iteration of the real pointwise function space preserves and
reflects separability on completely regular domains. -/
theorem separable_double_iff [CompletelyRegularSpace X] :
    SeparableSpace (PointwiseFunctionSpace (PointwiseFunctionSpace X ℝ) ℝ) ↔
      SeparableSpace X :=
  (separability_tfae X).out 7 1

end TopologyByExample.PointwiseFunctionSpace
