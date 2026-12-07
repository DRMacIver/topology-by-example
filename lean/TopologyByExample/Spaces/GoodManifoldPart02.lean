/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Order.IsLocallyClosed
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.GoodManifoldPart01
public import TopologyByExample.Theorems.BrownMonotoneUnion
public import TopologyByExample.Theorems.ClosedImageNormality
import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.SumCountablyMetacompact

/-!
# Good's manifold and Prüfer-attached spaces (part 2)

Consolidated module combining the following components:
- `GoodManifoldNormalSupport`: Closed normal neighbourhoods and separation
- `GoodManifoldOld`: Gluing the old part from earlier stages and the original strip
- `GoodManifoldOldPlane`: Plane charts on old stages
- `GoodManifoldOldControl`: Retained controls in the glued old stage
- `GoodManifoldOldRay`: The central ray in an old stage
- `GoodManifoldOriginProfile`: The origin-topology interface for simultaneous geometric choices
- `GoodManifoldPositive`: Removing the isolated zero from Good's ordinal space
- `GoodManifoldOriginObstructions`: Ordinal obstructions for flexible origin topologies
- `GoodManifoldFibreControl`: Compact fibre tails and club guessing

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Closed normal neighbourhoods and separation -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

variable {X : Type*} [TopologicalSpace X]

/-- A finite union of closed normal subspaces is normal. -/
theorem normalSpace_closed_union {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    [NormalSpace A] [NormalSpace B] : NormalSpace (A ∪ B : Set X) := by
  let f : A ⊕ B → X := Sum.elim Subtype.val Subtype.val
  have hfc : Continuous f := continuous_subtypeVal.sumElim continuous_subtypeVal
  have hfclosed : IsClosedMap f :=
    hA.isClosedMap_subtypeVal.sumElim hB.isClosedMap_subtypeVal
  have hfmem (p : A ⊕ B) : f p ∈ A ∪ B := by
    cases p with
    | inl p => exact Or.inl p.property
    | inr p => exact Or.inr p.property
  let g : A ⊕ B → (A ∪ B : Set X) := fun p ↦ ⟨f p, hfmem p⟩
  apply normalSpace_of_closed_continuous_surjective (f := g) (hfc.subtype_mk hfmem)
  · intro C hC
    have he : g '' C = Subtype.val ⁻¹' (f '' C) := by
      ext p
      constructor
      · rintro ⟨q, hq, rfl⟩
        exact ⟨q, hq, rfl⟩
      · rintro ⟨q, hq, hqp⟩
        exact ⟨q, hq, Subtype.ext hqp⟩
    rw [he]
    exact (hfclosed C hC).preimage continuous_subtypeVal
  · rintro ⟨x, hx | hx⟩
    · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
    · exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩

/-- A closed normal neighbourhood suffices to separate a closed set globally. -/
theorem separatedNhds_of_closed_normal_neighbourhood {A B H : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hH : IsClosed H) [NormalSpace H] (hAH : A ⊆ interior H) : SeparatedNhds A B := by
  let C : Set H := Subtype.val ⁻¹' A
  let O : Set H := Subtype.val ⁻¹' (interior H ∩ Bᶜ)
  have hC : IsClosed C := hA.preimage continuous_subtypeVal
  have hO : IsOpen O := (isOpen_interior.inter hB.isOpen_compl).preimage continuous_subtypeVal
  have hCO : C ⊆ O := fun x hx ↦ ⟨hAH hx, fun hb ↦ disjoint_left.1 hAB hx hb⟩
  obtain ⟨U, hU, hCU, hUO⟩ := normal_exists_closure_subset hC hO hCO
  obtain ⟨V, hV, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.1 hU
  let F : Set X := Subtype.val '' closure (Subtype.val ⁻¹' V : Set H)
  have hF : IsClosed F := hH.isClosedMap_subtypeVal _ isClosed_closure
  refine ⟨V ∩ interior H, Fᶜ, hV.inter isOpen_interior, hF.isOpen_compl, ?_, ?_, ?_⟩
  · intro x hx
    exact ⟨hCU (a := ⟨x, interior_subset (hAH hx)⟩) hx, hAH hx⟩
  · intro x hx
    rintro ⟨y, hy, rfl⟩
    exact (hUO hy).2 hx
  · apply disjoint_left.2
    intro x hx hxn
    exact hxn ⟨⟨x, interior_subset hx.2⟩, subset_closure hx.1, rfl⟩

/-- For each disjoint closed pair it is enough that one member have a closed normal
neighbourhood. The choice may depend on the pair. -/
theorem normalSpace_of_closed_normal_neighbourhoods
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      (∃ H : Set X, IsClosed H ∧ NormalSpace H ∧ A ⊆ interior H) ∨
      (∃ H : Set X, IsClosed H ∧ NormalSpace H ∧ B ⊆ interior H)) : NormalSpace X := by
  constructor
  intro A B hA hB hAB
  rcases h A B hA hB hAB with ⟨H, hH, hN, hAH⟩ | ⟨H, hH, hN, hBH⟩
  · let := hN
    exact separatedNhds_of_closed_normal_neighbourhood hA hB hAB hH hAH
  · let := hN
    exact (separatedNhds_of_closed_normal_neighbourhood hB hA hAB.symm hH hBH).symm

end TopologyByExample.GoodManifold
end

/-! ## Gluing the old part from earlier stages and the original strip -/

noncomputable section
open Set Order Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

/-- Successor preserves the ordinal order. -/
theorem monotone_next : Monotone next := by
  intro a b hab
  apply indexEquiv.le_iff_le.1
  simp only [next, OrderIso.apply_symm_apply]
  exact Order.succ_le_succ (indexEquiv.monotone hab)

/-- The standard strip up to the right endpoint of a completed stage. -/
abbrev BoundedStrip (a : Index) := Ioo (⊥ : LongRay) (cut (next a)) × Ioo (0 : ℝ) 1

/-- The bounded strip as a subset of the completed stage carrier. -/
def boundedStripPoint (a : Index) (p : BoundedStrip a) : stage a :=
  ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩

/-- Inclusion of standard bounded strips. -/
def boundedStripTransition {a b : Index} (h : a ≤ b) (p : BoundedStrip a) : BoundedStrip b :=
  (⟨p.1.val, p.1.property.1,
    p.1.property.2.trans_le (strictMono_cut.monotone (monotone_next h))⟩, p.2)

/-- Bounded strip inclusions are open embeddings in their standard topologies. -/
theorem isOpenEmbedding_boundedStripTransition {a b : Index} (h : a ≤ b) :
    IsOpenEmbedding (boundedStripTransition h) := by
  have hsub : Ioo (⊥ : LongRay) (cut (next a)) ⊆ Ioo (⊥ : LongRay) (cut (next b)) :=
    fun _ hp ↦ ⟨hp.1, hp.2.trans_le (strictMono_cut.monotone (monotone_next h))⟩
  exact (IsOpenEmbedding.inclusion hsub (isOpen_Ioo.preimage continuous_subtypeVal)).prodMap
    IsOpenEmbedding.id

/-- The already constructed stage topologies needed to form a new old part. -/
structure EarlierStages (a : Index) where
  /-- Earlier completed-stage topologies. -/
  topology : ∀ b : Iio a, TopologicalSpace (stage b.val)
  /-- Each earlier stage already has a plane chart. -/
  chart : ∀ b : Iio a, @Homeomorph (stage b.val) (ℝ × ℝ) (topology b) inferInstance
  /-- Earlier completed stages remain open in later ones. -/
  openEmbedding : ∀ b c : Iio a, ∀ h : b ≤ c,
    @IsOpenEmbedding (stage b.val) (stage c.val) (topology b) (topology c)
      (fun p ↦ ⟨p.val, monotone_stage h p.property⟩)
  /-- Each completed stage retains the native strip as an open subspace. -/
  stripEmbedding : ∀ b : Iio a,
    @IsOpenEmbedding (BoundedStrip b.val) (stage b.val) inferInstance (topology b)
      (boundedStripPoint b.val)
  /-- The longitude remains continuous in every earlier stage. -/
  longitudeContinuous : ∀ b : Iio a,
    @Continuous (stage b.val) LongRay (topology b) inferInstance (fun p ↦ longitude p.val)

namespace EarlierStages

variable {a : Index} (D : EarlierStages a)

/-- An earlier stage carrying its constructed topology. -/
def Stage (_D : EarlierStages a) (b : Iio a) := stage b.val

instance (b : Iio a) : TopologicalSpace (D.Stage b) := D.topology b

/-- The native strip in an earlier topological stage. -/
def strip (b : Iio a) (p : BoundedStrip b.val) : D.Stage b := boundedStripPoint b.val p

/-- The retained native-strip map is an open embedding. -/
theorem isOpenEmbedding_strip (b : Iio a) : IsOpenEmbedding (D.strip b) := D.stripEmbedding b

/-- The inclusion between two earlier topological stages. -/
def transition {b c : Iio a} (h : b ≤ c) (p : D.Stage b) : D.Stage c :=
  ⟨p.val, monotone_stage h p.property⟩

/-- Earlier-stage transition maps retain their open-embedding property. -/
theorem isOpenEmbedding_transition {b c : Iio a} (h : b ≤ c) :
    IsOpenEmbedding (D.transition h) := D.openEmbedding b c h

/-- The new old part, whose topology will be generated by the constructed pieces. -/
def Old (_D : EarlierStages a) := old a

/-- A standard strip piece or one earlier constructed stage. -/
abbrev Part : Option (Iio a) → Type
  | none => BoundedStrip a
  | some b => D.Stage b

instance (i : Option (Iio a)) : TopologicalSpace (D.Part i) := by
  cases i <;> dsimp [Part] <;> infer_instance

/-- Inclusion of each generating piece into the old carrier. -/
def piece : (i : Option (Iio a)) → D.Part i → D.Old
  | none, p => ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩
  | some b, p => ⟨p.val, stage_subset_old b.property p.property⟩

/-- The old topology is generated by all earlier stages and its standard strip. -/
instance : TopologicalSpace D.Old :=
  ⨆ i, TopologicalSpace.coinduced (D.piece i) inferInstance

/-- Openness in the glued old part is detected on its actual pieces. -/
theorem isOpen_old_iff (U : Set D.Old) :
    IsOpen U ↔ ∀ i, IsOpen (D.piece i ⁻¹' U) := by
  rw [isOpen_iSup_iff]
  rfl

/-- Each generating piece maps continuously into the old part. -/
theorem continuous_piece (i : Option (Iio a)) : Continuous (D.piece i) := by
  constructor
  intro U hU
  exact (D.isOpen_old_iff U).1 hU i

/-- The generating maps are injective on their concrete carriers. -/
theorem injective_piece (i : Option (Iio a)) : Function.Injective (D.piece i) := by
  cases i with
  | none =>
    intro p q hpq
    have he := Sum.inl.inj (congrArg Subtype.val hpq)
    exact Prod.ext (Subtype.ext (congrArg (fun p : Strip ↦ p.1.val) he))
      (congrArg (fun p : Strip ↦ p.2) he)
  | some b => exact fun _ _ h ↦ Subtype.ext (congrArg (fun p : D.Old ↦ p.val) h)

/-- Intersecting a strip image with an earlier stage is a native-strip image. -/
theorem stage_preimage_strip_image (b : Iio a) (U : Set (BoundedStrip a)) :
    D.piece (some b) ⁻¹' (D.piece none '' U) =
      D.strip b '' (boundedStripTransition b.property.le ⁻¹' U) := by
  ext p
  constructor
  · rintro ⟨q, hq, he⟩
    have he' : stripPoint (⟨q.1.val, q.1.property.1⟩, q.2) = p.val := congrArg Subtype.val he
    have hqbound : q.1.val < cut (next b.val) := by
      have h := p.property
      rw [← he'] at h
      exact h
    refine ⟨(⟨q.1.val, q.1.property.1, hqbound⟩, q.2), hq, ?_⟩
    exact Subtype.ext he'
  · rintro ⟨q, hq, rfl⟩
    exact ⟨boundedStripTransition b.property.le q, hq, rfl⟩

/-- Intersecting an earlier-stage image with the strip is the corresponding strip trace. -/
theorem strip_preimage_stage_image (b : Iio a) (U : Set (D.Stage b)) :
    D.piece none ⁻¹' (D.piece (some b) '' U) =
      boundedStripTransition b.property.le '' (D.strip b ⁻¹' U) := by
  ext p
  constructor
  · rintro ⟨q, hq, he⟩
    have he' : q.val = stripPoint (⟨p.1.val, p.1.property.1⟩, p.2) := congrArg Subtype.val he
    have hpbound : p.1.val < cut (next b.val) := by
      have h := q.property
      rw [he'] at h
      exact h
    let r : BoundedStrip b.val := (⟨p.1.val, p.1.property.1, hpbound⟩, p.2)
    have hr : D.strip b r = q := Subtype.ext he'.symm
    refine ⟨r, ?_, rfl⟩
    change D.strip b r ∈ U
    rwa [hr]
  · rintro ⟨q, hq, rfl⟩
    exact ⟨D.strip b q, hq, rfl⟩

/-- Every piece sends open sets to open sets in the glued old topology. -/
theorem isOpenMap_piece (i : Option (Iio a)) : IsOpenMap (D.piece i) := by
  intro U hU
  rw [D.isOpen_old_iff]
  intro j
  cases i with
  | none =>
    cases j with
    | none => simpa only [(D.injective_piece none).preimage_image] using hU
    | some b =>
      rw [D.stage_preimage_strip_image]
      exact (D.isOpenEmbedding_strip b).isOpenMap _
        (hU.preimage (isOpenEmbedding_boundedStripTransition b.property.le).continuous)
  | some b =>
    cases j with
    | none =>
      rw [D.strip_preimage_stage_image]
      exact (isOpenEmbedding_boundedStripTransition b.property.le).isOpenMap _
        (hU.preimage (D.isOpenEmbedding_strip b).continuous)
    | some c =>
      rcases le_total b c with h | h
      · have he : D.piece (some c) ⁻¹' (D.piece (some b) '' U) =
            D.transition h '' U := by
          ext p
          constructor
          · rintro ⟨q, hq, he⟩
            exact ⟨q, hq, Subtype.ext (congrArg (fun p : D.Old ↦ p.val) he)⟩
          · rintro ⟨q, hq, rfl⟩
            exact ⟨q, hq, rfl⟩
        rw [he]
        exact (D.isOpenEmbedding_transition h).isOpenMap U hU
      · have he : D.piece (some c) ⁻¹' (D.piece (some b) '' U) =
            D.transition h ⁻¹' U := by
          ext p
          constructor
          · rintro ⟨q, hq, he⟩
            have hq' : q = D.transition h p :=
              Subtype.ext (congrArg (fun p : D.Old ↦ p.val) he)
            change D.transition h p ∈ U
            rwa [← hq']
          · intro hp
            exact ⟨⟨p.val, monotone_stage h p.property⟩, hp, rfl⟩
        rw [he]
        exact hU.preimage (D.isOpenEmbedding_transition h).continuous

/-- Earlier stages and the native strip retain precisely their topologies and are open. -/
theorem isOpenEmbedding_piece (i : Option (Iio a)) : IsOpenEmbedding (D.piece i) :=
  .of_continuous_injective_isOpenMap (D.continuous_piece i) (D.injective_piece i)
    (D.isOpenMap_piece i)

/-- Every old point lies in the native strip or an already constructed stage. -/
theorem exists_piece (p : D.Old) : ∃ i, ∃ q : D.Part i, D.piece i q = p := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => exact ⟨none, (⟨p.1.val, p.1.property, hp⟩, p.2), rfl⟩
  | inr p =>
    exact ⟨some ⟨p.1.val, hp⟩,
      ⟨fibrePoint p.1 p.2, (show p.1.val ≤ p.1.val from le_rfl)⟩, rfl⟩

/-- A map from the glued old part is continuous exactly when its piece maps are. -/
theorem continuous_old_iff {Y : Type*} [TopologicalSpace Y] (f : D.Old → Y) :
    Continuous f ↔ ∀ i, Continuous (f ∘ D.piece i) := by
  constructor
  · intro h i
    exact h.comp (D.continuous_piece i)
  · intro h
    constructor
    intro U hU
    rw [D.isOpen_old_iff]
    exact fun i ↦ hU.preimage (h i)

/-- The retained longitude maps glue to a continuous old-stage longitude. -/
theorem continuous_longitude : Continuous (fun p : D.Old ↦ longitude p.val) := by
  rw [D.continuous_old_iff]
  intro i
  cases i with
  | none => exact continuous_subtypeVal.comp continuous_fst
  | some b => exact D.longitudeContinuous b

end EarlierStages

end TopologyByExample.GoodManifold
end

/-! ## Plane charts on old stages -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.EarlierStages

variable {a : Index} (D : EarlierStages a) (b : Iio a)

/-- Extend a strip homeomorphism by keeping every earlier attached point fixed. -/
def expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) : D.Stage b → D.Old
  | ⟨Sum.inl p, hp⟩ => D.piece none (e (⟨p.1.val, p.1.property, hp⟩, p.2))
  | ⟨Sum.inr p, hp⟩ => D.piece (some b) ⟨Sum.inr p, hp⟩

/-- On the standard strip the expansion is precisely the prescribed chart. -/
theorem expand_strip (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (p : BoundedStrip b.val) :
    D.expand b e (D.strip b p) = D.piece none (e p) := rfl

/-- A strip chart fixed below a collar makes the expansion fixed there as well. -/
theorem expand_eq_of_longitude_le (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) (p : D.Stage b) (hp : longitude p.val ≤ c) :
    D.expand b e p = D.piece (some b) p := by
  obtain ⟨p, hpstage⟩ := p
  cases p with
  | inl p =>
    obtain ⟨hx, hy⟩ := he (⟨p.1.val, p.1.property, hpstage⟩, p.2) hp
    exact Subtype.ext (congrArg stripPoint (Prod.ext (Subtype.ext hx) hy))
  | inr p => rfl

/-- Expansion remains injective because its strip map is a homeomorphism. -/
theorem injective_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) :
    Function.Injective (D.expand b e) := by
  rintro ⟨p, hp⟩ ⟨q, hq⟩ he
  cases p with
  | inl p =>
    cases q with
    | inl q =>
      have h := Sum.inl.inj (congrArg (fun p : D.Old ↦ p.val) he)
      have hcoord : e (⟨p.1.val, p.1.property, hp⟩, p.2) =
          e (⟨q.1.val, q.1.property, hq⟩, q.2) :=
        Prod.ext (Subtype.ext (congrArg (fun p : Strip ↦ p.1.val) h))
          (congrArg (fun p : Strip ↦ p.2) h)
      have hcoord' := e.injective hcoord
      exact Subtype.ext (congrArg stripPoint
        (Prod.ext (Subtype.ext (congrArg (fun p : BoundedStrip b.val ↦ p.1.val) hcoord'))
          (congrArg (fun p : BoundedStrip b.val ↦ p.2) hcoord')))
    | inr q =>
      have h := congrArg (fun p : D.Old ↦ p.val) he
      change Sum.inl _ = Sum.inr _ at h
      cases h
  | inr p =>
    cases q with
    | inl q =>
      have h := congrArg (fun p : D.Old ↦ p.val) he
      change Sum.inr _ = Sum.inl _ at h
      cases h
    | inr q => exact Subtype.ext (congrArg (fun p : D.Old ↦ p.val) he)

/-- Every point lies in the strip or strictly before any collar beyond its last fibre. -/
theorem strip_or_longitude_lt (c : LongRay) (hc : cut b.val < c) (p : D.Stage b) :
    (∃ q : BoundedStrip b.val, D.strip b q = p) ∨ longitude p.val < c := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => exact Or.inl ⟨(⟨p.1.val, p.1.property, hp⟩, p.2), rfl⟩
  | inr p => exact Or.inr ((strictMono_cut.monotone hp).trans_lt hc)

/-- A collar-fixed strip chart defines a continuous expansion of the whole stage. -/
theorem continuous_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (hc : cut b.val < c) (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) : Continuous (D.expand b e) := by
  rw [continuous_iff_continuousAt]
  intro p
  rcases D.strip_or_longitude_lt b c hc p with ⟨q, rfl⟩ | hp
  · apply (D.isOpenEmbedding_strip b).continuousAt_iff.1
    exact ((D.continuous_piece none).comp e.continuous).continuousAt
  · have hopen : IsOpen {q : D.Stage b | longitude q.val < c} :=
      isOpen_lt (D.longitudeContinuous b) continuous_const
    apply (D.continuous_piece (some b)).continuousAt.congr
    filter_upwards [hopen.mem_nhds hp] with q hq
    exact (D.expand_eq_of_longitude_le b e c he q hq.le).symm

/-- A collar-fixed expansion is open, using the same two open pieces. -/
theorem isOpenMap_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (hc : cut b.val < c) (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) : IsOpenMap (D.expand b e) := by
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  rintro y ⟨p, hp, rfl⟩
  rcases D.strip_or_longitude_lt b c hc p with ⟨q, rfl⟩ | hpcl
  · let V := D.strip b ⁻¹' U
    refine ⟨D.piece none '' (e '' V), ?_,
      (D.isOpenEmbedding_piece none).isOpenMap _
        (e.isOpenMap V (hU.preimage (D.isOpenEmbedding_strip b).continuous)), ?_⟩
    · rintro _ ⟨_, ⟨r, hr, rfl⟩, rfl⟩
      exact ⟨D.strip b r, hr, rfl⟩
    · exact ⟨e q, ⟨q, hp, rfl⟩, rfl⟩
  · let V : Set (D.Stage b) := U ∩ {q | longitude q.val < c}
    have hV : IsOpen V := hU.inter (isOpen_lt (D.longitudeContinuous b) continuous_const)
    refine ⟨D.piece (some b) '' V, ?_, (D.isOpenEmbedding_piece (some b)).isOpenMap V hV, ?_⟩
    · rintro _ ⟨q, hq, rfl⟩
      exact ⟨q, hq.1, D.expand_eq_of_longitude_le b e c he q hq.2.le⟩
    · exact ⟨p, ⟨hp, hpcl⟩, (D.expand_eq_of_longitude_le b e c he p hpcl.le).symm⟩

/-- Expanding only the unused collar gives an actual open embedding of the earlier plane. -/
theorem isOpenEmbedding_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (hc : cut b.val < c) (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) : IsOpenEmbedding (D.expand b e) :=
  .of_continuous_injective_isOpenMap (D.continuous_expand b e c hc he)
    (D.injective_expand b e) (D.isOpenMap_expand b e c hc he)

/-- One earlier stage enlarged by the full bounded native strip. -/
def enlarged : Set D.Old := {p | p.val ∈ stage b.val ∨ p.val ∈ range stripPoint}

/-- The expansion has exactly the enlarged-stage carrier. -/
theorem range_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) :
    range (D.expand b e) = D.enlarged b := by
  ext p
  constructor
  · rintro ⟨⟨q, hq⟩, rfl⟩
    cases q with
    | inl q => exact Or.inr ⟨_, rfl⟩
    | inr q => exact Or.inl hq
  · intro hp
    obtain ⟨p, hpold⟩ := p
    cases p with
    | inl p =>
      let q : BoundedStrip a := (⟨p.1.val, p.1.property, hpold⟩, p.2)
      refine ⟨D.strip b (e.symm q), ?_⟩
      rw [D.expand_strip, e.apply_symm_apply]
      rfl
    | inr p =>
      have hpstage : fibrePoint p.1 p.2 ∈ stage b.val := by
        rcases hp with h | ⟨q, hq⟩
        · exact h
        · cases hq
      exact ⟨⟨fibrePoint p.1 p.2, hpstage⟩, rfl⟩

/-- An actual collar stretch gives the enlarged stage as an open copy of the earlier plane. -/
theorem exists_open_expansion : ∃ e : BoundedStrip b.val ≃ₜ BoundedStrip a,
    IsOpenEmbedding (D.expand b e) := by
  obtain ⟨c, hbc, hcb⟩ := exists_between (strictMono_cut (lt_next b.val))
  have hc : (⊥ : LongRay) < c := bot_le.trans_lt hbc
  have hca : c < cut (next a) := hcb.trans_le
    (strictMono_cut.monotone (monotone_next b.property.le))
  obtain ⟨f⟩ := nonempty_orderIso_longRay_Icc hcb hca
  let e : BoundedStrip b.val ≃ₜ BoundedStrip a :=
    (collarOrderIso hc hcb hca f).toHomeomorph.prodCongr (Homeomorph.refl _)
  refine ⟨e, D.isOpenEmbedding_expand b e c hbc ?_⟩
  intro p hp
  exact ⟨collarMap_of_le hc hcb hca f p.1 hp, rfl⟩

/-- The enlarged plane stages are open in the actual old topology. -/
theorem isOpen_enlarged : IsOpen (D.enlarged b) := by
  obtain ⟨e, he⟩ := D.exists_open_expansion b
  rw [← D.range_expand b e]
  exact he.isOpen_range

/-- Each enlarged stage has a plane chart, with no compatibility assumption on that chart. -/
theorem nonempty_homeomorph_enlarged : Nonempty (D.enlarged b ≃ₜ (ℝ × ℝ)) := by
  obtain ⟨e, he⟩ := D.exists_open_expansion b
  let r : range (D.expand b e) ≃ₜ D.enlarged b := Homeomorph.setCongr (D.range_expand b e)
  exact ⟨r.symm.trans (he.isEmbedding.toHomeomorph.symm.trans (D.chart b))⟩

/-- Enlarged stages form an increasing family. -/
theorem monotone_enlarged : Monotone D.enlarged := by
  intro b c hbc p hp
  rcases hp with hp | hp
  · exact Or.inl (monotone_stage hbc hp)
  · exact Or.inr hp

/-- At a positive stage, the earlier enlarged stages cover the old carrier. -/
theorem cover_enlarged (ha : zero < a) : ⋃ b : Iio a, D.enlarged b = univ := by
  apply eq_univ_of_forall
  rintro ⟨p, hp⟩
  cases p with
  | inl p => exact mem_iUnion.2 ⟨⟨zero, ha⟩, Or.inr ⟨p, rfl⟩⟩
  | inr p =>
    exact mem_iUnion.2 ⟨⟨p.1.val, hp⟩, Or.inl (show p.1.val ≤ p.1.val from le_rfl)⟩

/-- The actual old-stage topology is a plane at every positive countable stage. -/
theorem nonempty_homeomorph_old (ha : zero < a) : Nonempty (D.Old ≃ₜ (ℝ × ℝ)) := by
  let : Nonempty (Iio a) := ⟨⟨zero, ha⟩⟩
  obtain ⟨c, hc, hct⟩ := exists_seq_monotone_tendsto_atTop_atTop (Iio a)
  have hcofinal : ∀ b : Iio a, ∃ n, b ≤ c n := fun b ↦
    (hct.eventually (eventually_ge_atTop b)).exists
  let U : ℕ → Set D.Old := fun n ↦ D.enlarged (c n)
  have hcover : ⋃ n, U n = univ := by
    apply eq_univ_of_forall
    intro p
    obtain ⟨b, hb⟩ := mem_iUnion.1 ((D.cover_enlarged ha).symm ▸ mem_univ p)
    obtain ⟨n, hn⟩ := hcofinal b
    exact mem_iUnion.2 ⟨n, D.monotone_enlarged hn hb⟩
  exact BrownMonotone.nonempty_homeomorph_of_open_exhaustion
    (fun n ↦ D.isOpen_enlarged (c n)) (D.monotone_enlarged.comp hc) hcover
    (fun n ↦ Classical.choice (D.nonempty_homeomorph_enlarged (c n)))

end TopologyByExample.GoodManifold.EarlierStages
end

/-! ## Retained controls in the glued old stage -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.EarlierStages

variable {a : Index} (D : EarlierStages a)

/-- Closedness in the glued topology is detected on its generating pieces. -/
theorem isClosed_old_iff (C : Set D.Old) :
    IsClosed C ↔ ∀ i, IsClosed (D.piece i ⁻¹' C) := by
  rw [← isOpen_compl_iff, D.isOpen_old_iff]
  simp only [preimage_compl, isOpen_compl_iff]

/-- Earlier continuous blowdowns give the actual continuous old-stage blowdown. -/
theorem continuous_blowdown
    (h : ∀ b : Iio a, Continuous (fun p : D.Stage b ↦ blowdown p.val)) :
    Continuous (fun p : D.Old ↦ blowdown p.val) := by
  rw [D.continuous_old_iff]
  intro i
  cases i with
  | none =>
    exact (continuous_subtypeVal.comp continuous_fst).prodMk
      ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)
  | some b => exact h b

/-- Density of the retained strips in earlier stages makes the entire native strip dense. -/
theorem denseRange_strip (h : ∀ b : Iio a, DenseRange (D.strip b)) :
    DenseRange (D.piece none) := by
  intro p
  obtain ⟨i, q, rfl⟩ := D.exists_piece p
  cases i with
  | none => exact subset_closure (mem_range_self q)
  | some b =>
    have hq : D.piece (some b) q ∈ closure (D.piece (some b) '' range (D.strip b)) :=
      image_closure_subset_closure_image (D.continuous_piece (some b)) ⟨q, h b q, rfl⟩
    apply closure_mono _ hq
    rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
    exact ⟨boundedStripTransition b.property.le r, rfl⟩

/-- All old origins form a closed set if the origin sets were closed in every earlier stage. -/
theorem isClosed_originSet
    (h : ∀ b : Iio a, IsClosed {p : D.Stage b | ∃ c : PositiveIndex, p.val = origin c}) :
    IsClosed {p : D.Old | ∃ c : PositiveIndex, p.val = origin c} := by
  rw [D.isClosed_old_iff]
  intro i
  cases i with
  | none =>
    have he : D.piece none ⁻¹' {p : D.Old | ∃ c : PositiveIndex, p.val = origin c} = ∅ := by
      ext p
      simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
      rintro ⟨c, hc⟩
      change Sum.inl _ = Sum.inr _ at hc
      cases hc
    rw [he]
    exact isClosed_empty
  | some b => exact h b

end TopologyByExample.GoodManifold.EarlierStages
end

/-! ## The central ray in an old stage -/

noncomputable section
open Set Topology

namespace TopologyByExample.GoodManifold

/-- The original central vertical in the old stage at a positive index. -/
def centralVertical (a : PositiveIndex) (r : Ioo (0 : ℝ) 1) : old a.val :=
  ⟨stripPoint (positiveCut a, r), strictMono_cut (lt_next a.val)⟩

/-- There are no old attached fibres on the new central longitude. -/
theorem centralVertical_image (a : PositiveIndex) (r₀ : ℝ) :
    centralVertical a '' {r : Ioo (0 : ℝ) 1 | r₀ ≤ r.val} =
      {p : old a.val | longitude p.val = cut a.val ∧ r₀ ≤ height p.val} := by
  ext p
  constructor
  · rintro ⟨r, hr, rfl⟩
    exact ⟨rfl, hr⟩
  · rintro ⟨hl, hr⟩
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p =>
      have hfst : p.1 = positiveCut a := Subtype.ext hl
      exact ⟨p.2, hr, Subtype.ext (congrArg stripPoint (Prod.ext hfst.symm rfl))⟩
    | inr p =>
      have he : p.1.val = a.val := strictMono_cut.injective hl
      exact ((ne_of_lt hp) he).elim

/-- Continuous blowdown makes the central ray closed in the old surface. -/
theorem isClosed_centralVertical_image (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (h : Continuous (fun p : old a.val ↦ blowdown p.val)) (r₀ : ℝ) :
    IsClosed (centralVertical a '' {r : Ioo (0 : ℝ) 1 | r₀ ≤ r.val}) := by
  rw [centralVertical_image]
  exact (isClosed_eq h.fst continuous_const).inter
    (isClosed_le continuous_const (continuous_subtypeVal.comp h.snd))

end TopologyByExample.GoodManifold
end

/-! ## The origin-topology interface for simultaneous geometric choices -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The origin-topology properties used by the ordinal obstruction arguments. -/
structure OriginProfile (G : ClubGuessingStarSequence) (S : StationaryLevels) where
  /-- The actual topology on the ordinal carrier. -/
  topology : TopologicalSpace Index
  /-- Bounded initial segments are clopen. -/
  initialClopen : letI := topology; ∀ a : Index, IsClopen (Iic a)
  /-- A neighbourhood meets its centre's rank only at its centre and avoids higher ranks. -/
  lowerNeighbourhood : letI := topology; ∀ a : Index,
    ∃ U : Set Index, IsOpen U ∧ a ∈ U ∧ ∀ b ∈ U, b = a ∨ S.level b < S.level a
  /-- Every neighbourhood contains a tail of the selected lower-rank ladder points. -/
  ladderTail : letI := topology; ∀ (a : LimitStage) (U : Set Index), IsOpen U → a.val ∈ U →
    ∃ k : ℕ, ∀ j ≥ k, S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
      (G.ladder a).point (j + 1) ∈ U

namespace OriginProfile

variable {G : ClubGuessingStarSequence} {S : StationaryLevels} (P : OriginProfile G S)

/-- The ordinal carrier with the supplied topology. -/
def Space (_P : OriginProfile G S) := Index

instance : TopologicalSpace P.Space := P.topology

instance : LinearOrder P.Space := inferInstanceAs (LinearOrder Index)

/-- An ordinal regarded as a point of the supplied topology. -/
def ofIndex (a : Index) : P.Space := a

/-- The initial segments remain clopen in the supplied carrier. -/
theorem isClopen_initial (a : Index) : IsClopen {b : P.Space | (b : Index) ≤ a} :=
  P.initialClopen a

/-- The complementary tail is open. -/
theorem isOpen_tail (a : Index) : IsOpen {b : P.Space | a < (b : Index)} := by
  convert (P.isClopen_initial a).isClosed.isOpen_compl using 1
  ext b
  change a < (b : Index) ↔ ¬(b : Index) ≤ a
  exact lt_iff_not_ge

/-- Every point has an open neighbourhood confined to its own point and lower ranks. -/
theorem exists_lower_neighbourhood (a : P.Space) :
    ∃ U : Set P.Space, IsOpen U ∧ a ∈ U ∧ ∀ b ∈ U, b = a ∨ S.level b < S.level a :=
  P.lowerNeighbourhood a

/-- Finite unions of lower ranks are open. -/
theorem isOpen_level_lt (n : ℕ) : IsOpen {a : P.Space | S.level a < n} := by
  rw [isOpen_iff_forall_mem_open]
  intro a ha
  obtain ⟨U, hU, haU, hUl⟩ := P.exists_lower_neighbourhood a
  refine ⟨U, ?_, hU, haU⟩
  intro b hb
  rcases hUl b hb with rfl | hb
  · exact ha
  · exact hb.trans ha

end OriginProfile

/-- The fixed recursive ordinal example satisfies the more flexible interface. -/
def fixedOriginProfile (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    OriginProfile G S where
  topology := inferInstanceAs (TopologicalSpace (GoodDowker.Space G S.level))
  initialClopen := GoodDowker.isClopen_initial G S.level
  lowerNeighbourhood a := ⟨GoodDowker.basicSet G S.level a 0,
    GoodDowker.isOpen_basicSet G S.level a 0, GoodDowker.mem_basic G S.level a 0,
    fun _ hb ↦ GoodDowker.eq_or_level_lt_of_mem_basic G S.level hb⟩
  ladderTail a U hU haU := by
    obtain ⟨k, hk⟩ := hU (GoodDowker.ofOrdinal G S.level a.val) haU
    refine ⟨k, fun j hj hlev ↦ hk ?_⟩
    exact (GoodDowker.mem_basicSet_limit_iff G S.level a k _).2
      (Or.inr ⟨j, hj, hlev, GoodDowker.mem_basic G S.level _ _⟩)

end TopologyByExample.GoodManifold
end

/-! ## Removing the isolated zero from Good's ordinal space -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics GoodDowker

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- The positive part of Good's ordinal topology. -/
abbrev PositiveSpace := {a : Space G S.level // zero < (a : Index)}

/-- Zero is an isolated clopen point, independently of its assigned level. -/
theorem isClopen_zero : IsClopen ({ofOrdinal G S.level zero} : Set (Space G S.level)) := by
  convert isClopen_initial G S.level zero using 1
  ext a
  change a = ofOrdinal G S.level zero ↔ (a : Index) ≤ zero
  exact ⟨fun h ↦ h ▸ le_rfl, fun h ↦ le_antisymm h (zero_le a)⟩

/-- The positive part is clopen. -/
theorem isClopen_positive : IsClopen {a : Space G S.level | zero < (a : Index)} := by
  convert (isClopen_initial G S.level zero).compl using 1
  ext a
  change zero < (a : Index) ↔ ¬(a : Index) ≤ zero
  exact lt_iff_not_ge

/-- The positive part embeds as a clopen subspace of the ordinal construction. -/
theorem isClosedEmbedding_positive :
    IsClosedEmbedding (Subtype.val : PositiveSpace G S → Space G S.level) :=
  (isClopen_positive G S).isClosed.isClosedEmbedding_subtypeVal

/-- A clopen partition is an actual topological sum decomposition. -/
def clopenSumHomeomorph {X : Type*} [TopologicalSpace X] (A : Set X) (hA : IsClopen A) :
    A ⊕ (Aᶜ : Set X) ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl A).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hA.isOpen.isOpenMap_subtypeVal.sumElim hA.compl.isOpen.isOpenMap_subtypeVal)

/-- The complement of zero is exactly the positive ordinal subspace. -/
def complementZeroHomeomorph :
    ({ofOrdinal G S.level zero}ᶜ : Set (Space G S.level)) ≃ₜ PositiveSpace G S :=
  Homeomorph.setCongr (s := ({ofOrdinal G S.level zero}ᶜ : Set (Space G S.level)))
    (t := {a : Space G S.level | zero < (a : Index)}) (by
    ext a
    change a ≠ ofOrdinal G S.level zero ↔ zero < (a : Index)
    exact ⟨fun h ↦ lt_of_le_of_ne (zero_le a) h.symm, fun h ↦ ne_of_gt h⟩)

/-- Deleting zero leaves a space which is not countably metacompact. -/
theorem positive_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace (PositiveSpace G S) := by
  intro h
  let A : Set (Space G S.level) := {ofOrdinal G S.level zero}
  let : CountablyMetacompactSpace (Aᶜ : Set (Space G S.level)) :=
    (Homeomorph.countablyMetacompactSpace_iff (complementZeroHomeomorph G S)).2 h
  have hs : CountablyMetacompactSpace (A ⊕ (Aᶜ : Set (Space G S.level))) :=
    countablyMetacompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  exact GoodDowker.not_countablyMetacompactSpace G S
    ((Homeomorph.countablyMetacompactSpace_iff
      (clopenSumHomeomorph A (isClopen_zero G S))).1 hs)

/-- Deleting zero leaves a space which is not completely normal. -/
theorem positive_not_completelyNormalSpace : ¬CompletelyNormalSpace (PositiveSpace G S) := by
  intro h
  let A : Set (Space G S.level) := {ofOrdinal G S.level zero}
  let : CompletelyNormalSpace (Aᶜ : Set (Space G S.level)) :=
    (Homeomorph.completelyNormalSpace_iff (complementZeroHomeomorph G S)).2 h
  have hs : CompletelyNormalSpace (A ⊕ (Aᶜ : Set (Space G S.level))) := inferInstance
  exact GoodDowker.not_completelyNormalSpace G S
    ((Homeomorph.completelyNormalSpace_iff
      (clopenSumHomeomorph A (isClopen_zero G S))).1 hs)

end TopologyByExample.GoodManifold
end

/-! ## Ordinal obstructions for flexible origin topologies -/

noncomputable section
open Set Order Filter Topology

namespace TopologyByExample.GoodManifold.OriginProfile

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels} (P : OriginProfile G S)

/-- A cofinal ladder intersection in the preceding level converges to its centre. -/
theorem mem_closure_of_hits {A : Set P.Space} (a : LimitStage) (n : ℕ)
    (ha : S.level a = n + 1) (hA : ∀ x ∈ A, S.level x = n)
    (hh : (G.ladder a).HitsCofinally A) : P.ofIndex a.val ∈ closure A := by
  rw [mem_closure_iff]
  intro U hU haU
  obtain ⟨k, hk⟩ := P.ladderTail a U hU haU
  obtain ⟨j, hj, hjA⟩ := hh ((G.ladder a).point k) ((G.ladder a).below k)
  have hkj : k < j := (G.ladder a).strictMono.lt_iff_lt.1 hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  exact ⟨(G.ladder a).point (i + 1), hk i (by omega) (by rw [hA _ hjA, ha]), hjA⟩

/-- Uncountability on a level forces a club of points of the next level into a closed set. -/
theorem club_next_level {A : Set P.Space} (hAc : IsClosed A) (n : ℕ)
    (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ∃ C : Set Index, IsClub C ∧ ∀ a ∈ C, S.level a = n + 1 → P.ofIndex a ∈ A := by
  obtain ⟨C, hC, hCA⟩ := G.guesses {x ∈ A | S.level x = n} hAn
  refine ⟨C, hC, ?_⟩
  intro a ha hlev
  obtain ⟨halim, hh⟩ := hCA a ha
  apply hAc.closure_subset
  apply closure_mono (s := {x ∈ A | S.level x = n}) (t := A) (fun _ hx ↦ hx.1)
  exact P.mem_closure_of_hits (A := {x ∈ A | S.level x = n})
    ⟨a, halim⟩ n hlev (fun _ hx ↦ hx.2) hh

/-- A closed set uncountable on one level is uncountable on the next. -/
theorem uncountable_next_level {A : Set P.Space} (hAc : IsClosed A) (n : ℕ)
    (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ¬{x ∈ A | S.level x = n + 1}.Countable := by
  obtain ⟨C, hC, hCA⟩ := P.club_next_level hAc n hAn
  apply uncountable_of_isStationary
  exact (isStationary_inter_club (S.stationary (n + 1)) hC).mono
    (fun a ha ↦ ⟨hCA a ha.2 ha.1, ha.1⟩)

/-- Uncountability propagates through all later finite levels. -/
theorem uncountable_later_level {A : Set P.Space} (hAc : IsClosed A)
    {n m : ℕ} (hnm : n ≤ m) (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ¬{x ∈ A | S.level x = m}.Countable := by
  induction m, hnm using Nat.le_induction with
  | base => exact hAn
  | succ m _ ih => exact P.uncountable_next_level hAc m ih

/-- An uncountable set has an uncountable intersection with one finite level. -/
theorem exists_uncountable_level {A : Set P.Space} (hA : ¬A.Countable) :
    ∃ n, ¬{x ∈ A | S.level x = n}.Countable := by
  by_contra! hc
  apply hA
  apply (countable_iUnion hc).mono
  intro x hx
  exact mem_iUnion.2 ⟨S.level x, hx, rfl⟩

/-- Two uncountable closed subsets of Good's ordinal space intersect. -/
theorem closed_inter_nonempty {A B : Set P.Space}
    (hAc : IsClosed A) (hBc : IsClosed B) (hA : ¬A.Countable) (hB : ¬B.Countable) :
    (A ∩ B).Nonempty := by
  obtain ⟨n, hn⟩ := P.exists_uncountable_level hA
  obtain ⟨m, hm⟩ := P.exists_uncountable_level hB
  let k := max n m
  have hAk := P.uncountable_later_level hAc (le_max_left n m) hn
  have hBk := P.uncountable_later_level hBc (le_max_right n m) hm
  obtain ⟨C, hC, hCA⟩ := P.club_next_level hAc k hAk
  obtain ⟨D, hD, hDB⟩ := P.club_next_level hBc k hBk
  obtain ⟨a, ha, haC, haD⟩ := S.stationary (k + 1)
    (hC.inter omegaOne_cof_ne_aleph0 hD)
  exact ⟨a, hCA a haC ha, hDB a haD ha⟩

/-- A closed set confined to finitely many lower levels is countable. -/
theorem countable_closed_below {A : Set P.Space} (hAc : IsClosed A) (n : ℕ)
    (hAn : A ⊆ {x | S.level x < n}) : A.Countable := by
  by_contra hA
  obtain ⟨m, hm⟩ := P.exists_uncountable_level hA
  have hu := P.uncountable_later_level hAc (le_max_left m n) hm
  apply hu
  have he : {x ∈ A | S.level x = max m n} = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    rintro x ⟨hx, he⟩
    have hh := hAn hx
    change S.level x < n at hh
    rw [he] at hh
    exact (not_lt_of_ge (le_max_right m n)) hh
  rw [he]
  exact countable_empty

/-- Good's ordinal space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace P.Space := by
  intro h
  let := h
  let F (n : ℕ) : Set P.Space := {x | n ≤ S.level x}
  have hFc (n : ℕ) : IsClosed (F n) := by
    convert (P.isOpen_level_lt n).isClosed_compl using 1
    ext x
    change n ≤ S.level x ↔ ¬S.level x < n
    exact not_lt.symm
  have hFm : Antitone F := fun _ _ h _ hx ↦ h.trans hx
  have hFe : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro x hx
    exact Nat.not_succ_le_self _ (mem_iInter.1 hx (S.level x + 1))
  obtain ⟨U, hUo, hFU, hUe⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hFe
  have hc (n : ℕ) : (U n)ᶜ.Countable := by
    apply P.countable_closed_below (hUo n).isClosed_compl n
    intro x hx
    change S.level x < n
    exact lt_of_not_ge (fun hn ↦ hx (hFU n hn))
  have hu : (univ : Set P.Space).Countable := by
    have hcU := countable_iUnion hc
    rwa [← compl_iInter, hUe, compl_empty] at hcU
  exact uncountable_of_isStationary IsStationary.univ hu


/-- Disjoint subsets of a single level are separated sets in the whole space. -/
theorem disjoint_closure_of_level {H K : Set P.Space} (n : ℕ)
    (hH : ∀ x ∈ H, S.level x = n) (hK : ∀ x ∈ K, S.level x = n)
    (hd : Disjoint H K) : Disjoint (closure H) K := by
  apply disjoint_left.2
  intro x hx hKx
  obtain ⟨U, hU, hxU, hUl⟩ := P.exists_lower_neighbourhood x
  obtain ⟨y, hyU, hyH⟩ := mem_closure_iff.1 hx U hU hxU
  rcases hUl y hyU with h | h
  · subst y
    exact disjoint_left.1 hd hyH hKx
  · rw [hH y hyH, hK x hKx] at h
    exact h.false

/-- An open neighbourhood of a stationary part of level one meets level zero uncountably. -/
theorem uncountable_open_trace {H : Set Index} (hH : IsStationary H)
    (hHlev : ∀ a ∈ H, S.level a = 1) {U : Set P.Space} (hU : IsOpen U)
    (hHU : ∀ a ∈ H, P.ofIndex a ∈ U) :
    ¬{x ∈ U | S.level x = 0}.Countable := by
  intro hc
  obtain ⟨b, hb⟩ := exists_bound_of_countable hc
  obtain ⟨C, hC, hCS⟩ := G.guesses {a | S.level a = 0}
    (uncountable_of_isStationary (S.stationary 0))
  obtain ⟨a, haH, haC, hba⟩ := hH (hC.inter omegaOne_cof_ne_aleph0 (isClub_Ioi b))
  obtain ⟨halim, hh⟩ := hCS a haC
  have hcl : P.ofIndex a ∈ closure {x : P.Space | S.level x = 0} :=
    P.mem_closure_of_hits ⟨a, halim⟩ 0 (hHlev a haH) (fun _ hx ↦ hx) hh
  obtain ⟨x, hx, hx0⟩ := mem_closure_iff.1 hcl
    (U ∩ {x : P.Space | b < x}) (hU.inter (P.isOpen_tail b))
      ⟨hHU a haH, hba⟩
  exact (not_lt_of_ge (show b ≤ (x : Index) from hx.2.le))
    (show (x : Index) < b from hb ⟨hx.1, hx0⟩)

/-- Open neighbourhoods of two stationary subsets of level one must intersect. -/
theorem open_neighbourhoods_intersect {H K : Set Index}
    (hH : IsStationary H) (hK : IsStationary K)
    (hHlev : ∀ a ∈ H, S.level a = 1) (hKlev : ∀ a ∈ K, S.level a = 1)
    {U V : Set P.Space} (hU : IsOpen U) (hV : IsOpen V)
    (hHU : ∀ a ∈ H, P.ofIndex a ∈ U)
    (hKV : ∀ a ∈ K, P.ofIndex a ∈ V) : (U ∩ V).Nonempty := by
  have hA := P.uncountable_open_trace hH hHlev hU hHU
  obtain ⟨C, hC, hCA⟩ := G.guesses {x ∈ U | S.level x = 0} hA
  obtain ⟨a, haK, haC⟩ := hK hC
  obtain ⟨halim, hh⟩ := hCA a haC
  have hcl := P.mem_closure_of_hits (A := {x ∈ U | S.level x = 0})
    ⟨a, halim⟩ 0 (hKlev a haK) (fun _ hx ↦ hx.2) hh
  obtain ⟨x, hxV, hxU, _⟩ := mem_closure_iff.1 hcl V hV (hKV a haK)
  exact ⟨x, hxU, hxV⟩

/-- Good's ordinal Dowker space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace P.Space := by
  intro h
  let := h
  obtain ⟨T, hT, hdis⟩ := exists_stationary_sequence (S.stationary 1)
  let H : Set P.Space := T 0
  let K : Set P.Space := T 1
  have hHlev : ∀ x ∈ H, S.level x = 1 := (hT 0).2
  have hKlev : ∀ x ∈ K, S.level x = 1 := (hT 1).2
  have hd : Disjoint H K := hdis (by decide : (0 : ℕ) ≠ 1)
  have hsep : SeparatedNhds H K := separatedNhds_iff_disjoint.2
    (completely_normal (P.disjoint_closure_of_level 1 hHlev hKlev hd)
      (P.disjoint_closure_of_level 1 hKlev hHlev hd.symm).symm)
  obtain ⟨U, V, hU, hV, hHU, hKV, hUV⟩ := hsep
  obtain ⟨x, hxU, hxV⟩ := P.open_neighbourhoods_intersect (hT 0).1 (hT 1).1
    (hT 0).2 (hT 1).2 hU hV hHU hKV
  exact disjoint_left.1 hUV hxU hxV


/-- The positive part of Good's ordinal topology. -/
abbrev PositiveSpace := {a : P.Space // zero < (a : Index)}

/-- Zero is an isolated clopen point, independently of its assigned level. -/
theorem isClopen_zero : IsClopen ({P.ofIndex zero} : Set (P.Space)) := by
  convert P.isClopen_initial zero using 1
  ext a
  change a = P.ofIndex zero ↔ (a : Index) ≤ zero
  exact ⟨fun h ↦ h ▸ le_rfl, fun h ↦ le_antisymm h (zero_le a)⟩

/-- The positive part is clopen. -/
theorem isClopen_positive : IsClopen {a : P.Space | zero < (a : Index)} := by
  convert (P.isClopen_initial zero).compl using 1
  ext a
  change zero < (a : Index) ↔ ¬(a : Index) ≤ zero
  exact lt_iff_not_ge

/-- The positive part embeds as a clopen subspace of the ordinal construction. -/
theorem isClosedEmbedding_positive :
    IsClosedEmbedding (Subtype.val : P.PositiveSpace → P.Space) :=
  (P.isClopen_positive).isClosed.isClosedEmbedding_subtypeVal

/-- The complement of zero is exactly the positive ordinal subspace. -/
def complementZeroHomeomorph :
    ({P.ofIndex zero}ᶜ : Set (P.Space)) ≃ₜ P.PositiveSpace :=
  Homeomorph.setCongr (s := ({P.ofIndex zero}ᶜ : Set (P.Space)))
    (t := {a : P.Space | zero < (a : Index)}) (by
    ext a
    change a ≠ P.ofIndex zero ↔ zero < (a : Index)
    exact ⟨fun h ↦ lt_of_le_of_ne (zero_le a) h.symm, fun h ↦ ne_of_gt h⟩)

/-- Deleting zero leaves a space which is not countably metacompact. -/
theorem positive_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace (P.PositiveSpace) := by
  intro h
  let A : Set (P.Space) := {P.ofIndex zero}
  let : CountablyMetacompactSpace (Aᶜ : Set (P.Space)) :=
    (Homeomorph.countablyMetacompactSpace_iff (P.complementZeroHomeomorph)).2 h
  have hs : CountablyMetacompactSpace (A ⊕ (Aᶜ : Set (P.Space))) :=
    countablyMetacompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  exact P.not_countablyMetacompactSpace
    ((Homeomorph.countablyMetacompactSpace_iff
      (clopenSumHomeomorph A (P.isClopen_zero))).1 hs)

/-- Deleting zero leaves a space which is not completely normal. -/
theorem positive_not_completelyNormalSpace : ¬CompletelyNormalSpace (P.PositiveSpace) := by
  intro h
  let A : Set (P.Space) := {P.ofIndex zero}
  let : CompletelyNormalSpace (Aᶜ : Set (P.Space)) :=
    (Homeomorph.completelyNormalSpace_iff (P.complementZeroHomeomorph)).2 h
  have hs : CompletelyNormalSpace (A ⊕ (Aᶜ : Set (P.Space))) := inferInstance
  exact P.not_completelyNormalSpace
    ((Homeomorph.completelyNormalSpace_iff
      (clopenSumHomeomorph A (P.isClopen_zero))).1 hs)


end TopologyByExample.GoodManifold.OriginProfile
end

/-! ## Compact fibre tails and club guessing -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- A nonzero limit stage, regarded as a positive index. -/
def positiveLimit (G : ClubGuessingStarSequence) (a : LimitStage) : PositiveIndex :=
  ⟨a.val, (zero_le ((G.ladder a).point 0)).trans_lt ((G.ladder a).below 0)⟩

/-- Every ladder point after the zeroth is positive. -/
def positiveLadder (G : ClubGuessingStarSequence) (a : LimitStage) (j : ℕ) : PositiveIndex :=
  ⟨(G.ladder a).point (j + 1), (zero_le ((G.ladder a).point j)).trans_lt
    ((G.ladder a).strictMono (Nat.lt_succ_self j))⟩

/-- The precise fibre-containment input supplied by controlled attachments. -/
structure FibreControl {G : ClubGuessingStarSequence} {S : StationaryLevels}
    (P : OriginProfile G S) (X : Type*) [TopologicalSpace X] where
  /-- The points on each positive fibre. -/
  point : PositiveIndex → Fibre → X
  /-- The origins have at least the continuity of the constructed ordinal topology. -/
  continuousOrigin : Continuous (fun a : P.PositiveSpace ↦ point ⟨a.val, a.property⟩ icoZero)
  /-- A fixed compact fibre portion is eventually swallowed along the selected ladder. -/
  compactTail : ∀ (a : LimitStage) (K : Set Fibre), IsCompact K →
    ∀ U ∈ 𝓝 (point (positiveLimit G a) icoZero), ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        point (positiveLadder G a j) '' K ⊆ U

namespace FibreControl

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
variable {P : OriginProfile G S}
variable {X : Type*} [TopologicalSpace X] (F : FibreControl P X)

/-- The indices of fibres met by a set. -/
def fibreIndices (C : Set X) : Set Index :=
  {a | ∃ h : zero < a, ∃ t : Fibre, F.point ⟨a, h⟩ t ∈ C}

/-- The ordinal trace of a set on the positive origins, extended by excluding zero. -/
def originTrace (C : Set X) : Set (P.Space) :=
  Subtype.val '' ((fun a : P.PositiveSpace ↦ F.point ⟨a.val, a.property⟩ icoZero) ⁻¹' C)

/-- A closed set has a closed ordinal trace because the deleted point is isolated. -/
theorem isClosed_originTrace {C : Set X} (hC : IsClosed C) : IsClosed (F.originTrace C) :=
  (P.isClosedEmbedding_positive).isClosedMap _ (hC.preimage F.continuousOrigin)

/-- Cofinal intersection on one level makes the new origin a limit point of the set. -/
theorem origin_mem_closure_of_hits {C : Set X} {A : Set Index} (a : LimitStage) (n : ℕ)
    (ha : S.level a = n + 1) (hA : ∀ b ∈ A, S.level b = n)
    {K : Set Fibre} (hK : IsCompact K)
    (hAC : ∀ b ∈ A, ∃ h : zero < b, ∃ t ∈ K, F.point ⟨b, h⟩ t ∈ C)
    (hh : (G.ladder a).HitsCofinally A) :
    F.point (positiveLimit G a) icoZero ∈ closure C := by
  rw [mem_closure_iff]
  intro U hU haU
  obtain ⟨k, hk⟩ := F.compactTail a K hK U (hU.mem_nhds haU)
  obtain ⟨j, hj, hjA⟩ := hh ((G.ladder a).point k) ((G.ladder a).below k)
  have hkj : k < j := (G.ladder a).strictMono.lt_iff_lt.1 hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  obtain ⟨hpos, t, ht, htC⟩ := hAC _ hjA
  refine ⟨F.point (positiveLadder G a i) t, ?_, htC⟩
  exact hk i (by omega) (by rw [hA _ hjA, ha]) (mem_image_of_mem _ ht)

/-- Uncountably many intersected fibres force uncountably many origins into a closed set. -/
theorem uncountable_originTrace {C : Set X} (hC : IsClosed C)
    (hCI : ¬(F.fibreIndices C).Countable) : ¬(F.originTrace C).Countable := by
  let : LocallyCompactSpace Fibre := isLocallyClosed_Ico.locallyCompactSpace
  obtain ⟨K, hKc, hKcover⟩ := SigmaCompactSpace.exists_compact_covering (X := Fibre)
  let A : ℕ → Set Index := fun m ↦
    {a | ∃ h : zero < a, ∃ t ∈ K m, F.point ⟨a, h⟩ t ∈ C}
  have hAunc : ∃ m, ¬(A m).Countable := by
    by_contra! hc
    apply hCI
    apply (countable_iUnion hc).mono
    rintro a ⟨ha, t, htC⟩
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hKcover.symm ▸ mem_univ t)
    exact mem_iUnion.2 ⟨m, ha, t, hm, htC⟩
  obtain ⟨m, hm⟩ := hAunc
  have hn : ∃ n, ¬{a ∈ A m | S.level a = n}.Countable := by
    by_contra! hc
    apply hm
    have hu : (⋃ n, {a ∈ A m | S.level a = n}).Countable := countable_iUnion hc
    apply hu.mono
    intro a ha
    exact mem_iUnion_of_mem (S.level a)
      (show a ∈ {b ∈ A m | S.level b = S.level a} from ⟨ha, rfl⟩)
  obtain ⟨n, hn⟩ := hn
  obtain ⟨D, hD, hDA⟩ := G.guesses {a ∈ A m | S.level a = n} hn
  apply uncountable_of_isStationary
  apply (isStationary_inter_club (S.stationary (n + 1)) hD).mono
  intro a ha
  obtain ⟨halim, hh⟩ := hDA a ha.2
  have hc : F.point (positiveLimit G ⟨a, halim⟩) icoZero ∈ C := by
    apply hC.closure_subset
    exact F.origin_mem_closure_of_hits (A := {a ∈ A m | S.level a = n})
      ⟨a, halim⟩ n ha.1 (fun _ hb ↦ hb.2)
      (hKc m) (fun _ hb ↦ hb.1) hh
  exact ⟨⟨P.ofIndex a, (positiveLimit G ⟨a, halim⟩).property⟩, hc, rfl⟩

/-- Two closed sets meeting uncountably many fibres must intersect. -/
theorem closed_inter_nonempty {C D : Set X} (hC : IsClosed C) (hD : IsClosed D)
    (hCI : ¬(F.fibreIndices C).Countable) (hDI : ¬(F.fibreIndices D).Countable) :
    (C ∩ D).Nonempty := by
  obtain ⟨a, ⟨b, hb, hba⟩, c, hc, hca⟩ := P.closed_inter_nonempty
    (F.isClosed_originTrace hC) (F.isClosed_originTrace hD)
    (F.uncountable_originTrace hC hCI) (F.uncountable_originTrace hD hDI)
  have he : b = c := Subtype.ext (hba.trans hca.symm)
  subst c
  exact ⟨F.point ⟨b.val, b.property⟩ icoZero, hb, hc⟩

/-- In a disjoint closed pair, one member meets only boundedly many fibres. -/
theorem bounded_fibres_of_disjoint_closed {C D : Set X}
    (hC : IsClosed C) (hD : IsClosed D) (hCD : Disjoint C D) :
    (∃ b : Index, F.fibreIndices C ⊆ Iio b) ∨
      (∃ b : Index, F.fibreIndices D ⊆ Iio b) := by
  by_cases hCI : (F.fibreIndices C).Countable
  · exact Or.inl (exists_bound_of_countable hCI)
  · have hDI : (F.fibreIndices D).Countable := by
      by_contra hDI
      obtain ⟨x, hxC, hxD⟩ := F.closed_inter_nonempty hC hD hCI hDI
      exact disjoint_left.1 hCD hxC hxD
    exact Or.inr (exists_bound_of_countable hDI)

end FibreControl

end TopologyByExample.GoodManifold
end
