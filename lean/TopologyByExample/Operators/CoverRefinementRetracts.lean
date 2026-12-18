/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Operators.Wedge

/-!
# Refinements on retracts

Generalizes the pullback of cover refinements along homeomorphisms in
David R. MacIver's `Refinements` to a section and a retraction.
Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology TopologicalSpace
namespace TopologyByExample.RefinementRetracts

universe u
variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Stability under a continuous section and retraction. -/
def Stable (P : (Z : Type u) → [TopologicalSpace Z] → Prop) : Prop :=
  ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B] {i : B → A} {r : A → B},
    Continuous i → Continuous r → Function.LeftInverse r i → P A → P B

/-- Each projection admits a continuous section. -/
theorem Stable.factors {P : (Z : Type u) → [TopologicalSpace Z] → Prop}
    (hp : Stable P) [Nonempty X] [Nonempty Y] (h : P (X × Y)) : P X ∧ P Y := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  exact ⟨hp (continuous_id.prodMk (continuous_const (y := y))) continuous_fst (fun _ ↦ rfl) h,
    hp ((continuous_const (y := x)).prodMk continuous_id) continuous_snd (fun _ ↦ rfl) h⟩

/-- The two inclusions of the wedge have continuous retractions. -/
theorem Stable.summands {P : (Z : Type u) → [TopologicalSpace Z] → Prop}
    (hp : Stable P) [HasClosedPoint X] [HasClosedPoint Y]
    (h : P (ClosedPointWedge X Y)) : P X ∧ P Y := by
  let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
  have h' := hp e.symm.continuous e.continuous e.right_inv h
  exact ⟨hp WedgeAt.continuous_inl WedgeAt.continuous_retractLeft WedgeAt.retractLeft_inl h',
    hp WedgeAt.continuous_inr WedgeAt.continuous_retractRight WedgeAt.retractRight_inr h'⟩

variable {P : (ℕ → Set (Set X)) → Prop} {Q : (ℕ → Set (Set Y)) → Prop}

private theorem pull {i : Y → X} {r : X → Y}
    (hi : Continuous i) (hr : Continuous r) (hri : Function.LeftInverse r i)
    (h : CoverRefinable X P)
    (hp : ∀ V, P V → Q (fun n ↦ Set.preimage i '' V n)) : CoverRefinable Y Q := by
  constructor
  intro A ho hc
  obtain ⟨V, hv, hpv⟩ := h.refineCover (Set.preimage r '' A)
    (by rintro _ ⟨a, ha, rfl⟩; exact (ho a ha).preimage hr)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨_, fun n ↦ ⟨?_, ?_, ?_⟩, hp V hpv⟩
  · rintro _ ⟨v, hv', rfl⟩
    exact ((hv n).isOpen v hv').preimage hi
  · rw [sUnion_image, ← preimage_sUnion, (hv n).cover, preimage_univ]
  · rintro _ ⟨v, hv', rfl⟩
    obtain ⟨_, ⟨a, ha, rfl⟩, hsub⟩ := (hv n).refines v hv'
    exact ⟨a, ha, fun y hy ↦ by simpa only [hri y] using show r (i y) ∈ a from hsub hy⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem atPoint (i : Y → X) (V : Set (Set X)) (y : Y) :
    {w ∈ Set.preimage i '' V | y ∈ w} ⊆ Set.preimage i '' {v ∈ V | i y ∈ v} := by
  rintro _ ⟨⟨v, hv, rfl⟩, hy⟩
  exact ⟨v, ⟨hv, hy⟩, rfl⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem meeting (i : Y → X) (V : Set (Set X)) (t : Set X) :
    {w ∈ Set.preimage i '' V | (w ∩ i ⁻¹' t).Nonempty} ⊆
      Set.preimage i '' {v ∈ V | (v ∩ t).Nonempty} := by
  rintro _ ⟨⟨v, hv, rfl⟩, y, hy, ht⟩
  exact ⟨v, ⟨hv, i y, hy, ht⟩, rfl⟩

/-- Meta-Lindelöfness passes to retracts. -/
theorem metaL : Stable MetaLindelofSpace := by
  intro A B _ _ i r hi hr hri h
  exact pull hi hr hri h fun _ hv y ↦ ((hv (i y)).image _).mono (atPoint i _ y)

/-- Para-Lindelöfness passes to retracts. -/
theorem para : Stable ParaLindelofSpace := by
  intro A B _ _ i r hi hr hri h
  exact pull hi hr hri h fun V hv y ↦ by
    obtain ⟨t, ht, hc⟩ := hv (i y)
    exact ⟨_, hi.continuousAt ht, (hc.image _).mono (meeting i _ t)⟩

/-- Strong paracompactness passes to retracts. -/
theorem strong : Stable StronglyParacompactSpace := by
  intro A B _ _ i r hi hr hri h
  exact pull hi hr hri h fun V hv ↦ by
    rintro _ ⟨t, ht, rfl⟩
    exact ((hv t ht).image _).subset (meeting i _ t)

/-- Ultraparacompactness passes to retracts. -/
theorem ultra : Stable UltraparacompactSpace := by
  intro A B _ _ i r hi hr hri h
  exact pull hi hr hri h fun _ hv y ↦ ((hv (i y)).image _).anti (atPoint i _ y)

/-- Subparacompactness passes to retracts. -/
theorem subpara : Stable SubparacompactSpace := by
  intro A B _ _ i r hi hr hri h
  exact pull hi hr hri h fun V hv y ↦ by
    obtain ⟨n, hn⟩ := hv (i y)
    exact ⟨n, (hn.image _).anti (atPoint i _ y)⟩

/-- Submetacompactness passes to retracts. -/
theorem submeta : Stable SubmetacompactSpace := by
  intro A B _ _ i r hi hr hri h
  exact pull hi hr hri h fun V hv y ↦ by
    obtain ⟨n, hn⟩ := hv (i y)
    exact ⟨n, (hn.image _).subset (atPoint i _ y)⟩

/-- Restrict the chosen open neighbourhood of each point to its finite fibre. -/
theorem hereditarilyParacompact_discrete_prod_finite {X Y : Type*}
    [TopologicalSpace X] [DiscreteTopology X] [TopologicalSpace Y] [Finite Y] :
    HereditarilyParacompactSpace (X × Y) := by
  constructor
  intro S
  constructor
  intro ι U ho hc
  choose f hf using iUnion_eq_univ_iff.mp hc
  let p (x : S) := x.val.1
  have hp : Continuous p := continuous_fst.comp continuous_subtypeVal
  let V (x : S) := p ⁻¹' {p x}
  have hV (x : S) : IsOpen (V x) := (isOpen_discrete _).preimage hp
  refine ⟨S, fun x ↦ U (f x) ∩ V x, fun x ↦ (ho _).inter (hV x),
    iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hf x, rfl⟩, ?_, fun x ↦ ⟨f x, inter_subset_left⟩⟩
  intro x
  have hfin : ({p x} ×ˢ (univ : Set Y)).Finite :=
    (finite_singleton _).prod (toFinite _)
  refine ⟨V x, (hV x).mem_nhds rfl,
    (hfin.preimage (f := (Subtype.val : S → X × Y)) Subtype.val_injective.injOn).subset ?_⟩
  rintro y ⟨z, ⟨_, hy⟩, hx⟩
  exact ⟨(show p z = p y from hy).symm.trans hx, trivial⟩

/-- Commute the factors for the corresponding right-discrete transfer. -/
theorem hereditarilyParacompact_finite_prod_discrete [Finite X] [DiscreteTopology Y] :
    HereditarilyParacompactSpace (X × Y) :=
  (Homeomorph.hereditarilyParacompactSpace_iff (Homeomorph.prodComm X Y)).mpr
    hereditarilyParacompact_discrete_prod_finite

end TopologyByExample.RefinementRetracts
