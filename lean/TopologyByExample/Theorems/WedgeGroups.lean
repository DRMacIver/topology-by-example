/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.WedgeRigidity
public import TopologyByExample.Theorems.LeafBundle002
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Homeomorphism groups of wedges

Homeomorphisms of a summand fixing the basepoint extend by the identity to the wedge, and the
extension is an embedding for the compact-open topologies. If every homeomorphism of the summand
fixes the basepoint, the compact-open group property therefore passes from the wedge to the
summand. An ultraconnected space has at most one closed point, so the closed-point wedge is of
this kind whenever one summand is ultraconnected. Such a summand contracts to the basepoint, so
it does not change the Euler characteristic either.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

universe u v

namespace TopologyByExample

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- If the homeomorphisms of `X` embed in those of `Z` by a homomorphism which is inducing for
the compact-open topologies, the compact-open group property passes from `Z` to `X`. -/
theorem compactOpenHomeoGroup_of_isInducing {Z : Type*} [TopologicalSpace Z]
    (φ : (X ≃ₜ X) → (Z ≃ₜ Z))
    (hφ : @IsInducing _ _ (compactOpenHomeoTopology X) (compactOpenHomeoTopology Z) φ)
    (hc : ∀ f g, φ (f.trans g) = (φ f).trans (φ g)) (hs : ∀ f, φ f.symm = (φ f).symm)
    [h : CompactOpenHomeoGroup Z] : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Z ≃ₜ Z) := compactOpenHomeoTopology Z
  refine ⟨hφ.continuous_iff.mpr ?_, hφ.continuous_iff.mpr ?_⟩
  · exact (h.continuous_comp.comp (hφ.continuous.prodMap hφ.continuous)).congr
      fun p ↦ (hc p.1 p.2).symm
  · exact (h.continuous_symm.comp hφ.continuous).congr fun f ↦ (hs f).symm

namespace WedgeAt

variable {x₀ : X} {y₀ : Y}

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem parts (z : WedgeAt X Y x₀ y₀) : (∃ x, inl x = z) ∨ ∃ y, inr y = z := by
  have h : z ∈ range (inl : X → WedgeAt X Y x₀ y₀) ∪ range inr := by
    rw [range_inl_union_range_inr]
    trivial
  exact h

private noncomputable def extendMap (e : X ≃ₜ X) : WedgeAt X Y x₀ y₀ → WedgeAt X Y x₀ y₀ :=
  paste (inl ∘ e) inr

omit [TopologicalSpace Y] in
private theorem extendMap_inl (e : X ≃ₜ X) (x : X) :
    extendMap (x₀ := x₀) (y₀ := y₀) e (inl x) = inl (e x) := paste_inl _ _ x

omit [TopologicalSpace Y] in
private theorem extendMap_inr {e : X ≃ₜ X} (he : e x₀ = x₀) (y : Y) :
    extendMap (x₀ := x₀) (y₀ := y₀) e (inr y) = inr y := paste_inr _ _ (by simp [he]) y

omit [TopologicalSpace Y] in
private theorem extendMap_symm {e : X ≃ₜ X} (he : e x₀ = x₀) :
    LeftInverse (extendMap (x₀ := x₀) (y₀ := y₀) e.symm) (extendMap e) := by
  intro z
  rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · rw [extendMap_inl, extendMap_inl, e.symm_apply_apply]
  · rw [extendMap_inr he, extendMap_inr (e.symm_apply_eq.mpr he.symm)]

private theorem continuous_extendMap {e : X ≃ₜ X} (he : e x₀ = x₀) :
    Continuous (extendMap (x₀ := x₀) (y₀ := y₀) e) :=
  continuous_paste (continuous_inl.comp e.continuous) continuous_inr (by simp [he])

/- Extend a homeomorphism of the left summand fixing the basepoint by the identity. -/
private noncomputable def extend (h : ∀ e : X ≃ₜ X, e x₀ = x₀) (e : X ≃ₜ X) :
    WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀ where
  toFun := extendMap e
  invFun := extendMap e.symm
  left_inv := extendMap_symm (h e)
  right_inv := extendMap_symm (h e.symm)
  continuous_toFun := continuous_extendMap (h e)
  continuous_invFun := continuous_extendMap (h e.symm)

/-- If every homeomorphism of the left summand fixes the basepoint, the compact-open group
property passes from the wedge to that summand. -/
theorem compactOpenHomeoGroup_left (hy : IsClosed ({y₀} : Set Y))
    (h : ∀ e : X ≃ₜ X, e x₀ = x₀) [CompactOpenHomeoGroup (WedgeAt X Y x₀ y₀)] :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀) := compactOpenHomeoTopology _
  have hc : Continuous (extend (Y := Y) (y₀ := y₀) h) := by
    refine continuous_induced_rng.mpr (ContinuousMap.continuous_compactOpen.mpr ?_)
    intro K hK U hU
    have hl : IsOpen {e : X ≃ₜ X | MapsTo e (inl (x₀ := x₀) (y₀ := y₀) ⁻¹' K) (inl ⁻¹' U)} :=
      (ContinuousMap.isOpen_setOfPred_mapsTo
        ((isClosedEmbedding_inl hy).isCompact_preimage hK)
        (hU.preimage continuous_inl)).preimage continuous_induced_dom
    have el (e : X ≃ₜ X) (x : X) : ((Homeomorph.toContinuousMap ∘ extend (Y := Y) (y₀ := y₀) h) e)
        (inl x) = inl (e x) := extendMap_inl e x
    have er (e : X ≃ₜ X) (y : Y) : ((Homeomorph.toContinuousMap ∘ extend (Y := Y) (y₀ := y₀) h) e)
        (inr y) = inr y := extendMap_inr (h e) y
    by_cases hr : MapsTo (inr (x₀ := x₀) (y₀ := y₀)) (inr ⁻¹' K) U
    · convert hl using 1
      ext e
      constructor
      · intro he x hx
        have := he hx
        rwa [el] at this
      · intro he z hz
        rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
        · rw [el]
          exact he hz
        · rw [er]
          exact hr hz
    · convert isOpen_empty using 1
      refine eq_empty_of_forall_notMem fun e he ↦ hr fun y hy ↦ ?_
      have := he hy
      rwa [er] at this
  let i : C(X, WedgeAt X Y x₀ y₀) := ⟨inl, continuous_inl⟩
  let r : C(WedgeAt X Y x₀ y₀, X) := ⟨retractLeft, continuous_retractLeft⟩
  have hr : Continuous fun e : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀ ↦
      r.comp (e.toContinuousMap.comp i) :=
    (ContinuousMap.continuous_postcomp r).comp
      ((ContinuousMap.continuous_precomp i).comp continuous_induced_dom)
  refine compactOpenHomeoGroup_of_isInducing (extend h) (IsInducing.of_comp hc hr ?_) ?_ ?_
  · convert IsInducing.induced (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) using 1
    ext e x
    change retractLeft (extendMap e (inl x)) = e x
    rw [extendMap_inl, retractLeft_inl]
  · intro f g
    ext z
    change extendMap (f.trans g) z = extendMap g (extendMap f z)
    rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · simp only [extendMap_inl, Homeomorph.trans_apply]
    · rw [extendMap_inr (h _), extendMap_inr (h _), extendMap_inr (h _)]
  · exact fun _ ↦ rfl

end WedgeAt

/-- A homeomorphism of an ultraconnected space fixes every closed point. -/
theorem UltraconnectedSpace.homeomorph_apply_of_isClosed [hX : UltraconnectedSpace X] {x : X}
    (hx : IsClosed ({x} : Set X)) (e : X ≃ₜ X) : e x = x := by
  obtain ⟨z, hz, hz'⟩ := hX.closure_inter_closure_nonempty (e x) x
  have he : IsClosed ({e x} : Set X) := by simpa using e.isClosedMap _ hx
  rw [he.closure_eq, mem_singleton_iff] at hz
  rw [hx.closure_eq, mem_singleton_iff] at hz'
  exact hz.symm.trans hz'

/-- The compact-open group property passes from a closed-point wedge to an ultraconnected left
summand. -/
theorem ClosedPointWedge.compactOpenHomeoGroup_left [hX : HasClosedPoint X]
    [hY : HasClosedPoint Y] [UltraconnectedSpace X]
    [h : CompactOpenHomeoGroup (ClosedPointWedge X Y)] : CompactOpenHomeoGroup X := by
  have := (Homeomorph.compactOpenHomeoGroup_iff (equivWedgeAt (X := X) (Y := Y))).mp h
  exact WedgeAt.compactOpenHomeoGroup_left (isClosed_canonicalBasepoint hY)
    (UltraconnectedSpace.homeomorph_apply_of_isClosed (isClosed_canonicalBasepoint hX))

/-- The compact-open group property passes from a closed-point wedge to an ultraconnected right
summand. -/
theorem ClosedPointWedge.compactOpenHomeoGroup_right [HasClosedPoint X] [HasClosedPoint Y]
    [UltraconnectedSpace Y] [h : CompactOpenHomeoGroup (ClosedPointWedge X Y)] :
    CompactOpenHomeoGroup Y := by
  have := (Homeomorph.compactOpenHomeoGroup_iff (wedgeComm (X := X) (Y := Y))).mp h
  exact compactOpenHomeoGroup_left (X := Y) (Y := X)

/-- Wedging with an ultraconnected space on the right does not change whether the Euler
characteristic is zero. -/
theorem ClosedPointWedge.eulerCharacteristicZeroSpace_iff {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [HasClosedPoint X]
    [HasClosedPoint Y] [UltraconnectedSpace Y] :
    EulerCharacteristicZeroSpace (ClosedPointWedge X Y) ↔ EulerCharacteristicZeroSpace X :=
  (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    SatX2.Wedge.closedPointHomotopyEquiv).symm

end TopologyByExample
