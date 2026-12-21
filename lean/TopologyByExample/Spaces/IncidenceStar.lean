/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.FiniteNeighbourhoods
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.ZeroDimensionalUnions
import TopologyByExample.Theorems.OrderedBound
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality

/-!
# The incidence space of a star with continuum many leaves

The smallest neighbourhoods of the vertices cover the space with multiplicity
at most two. Sending each leaf to its edge gives an intermediate step in a
contraction onto the central vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.IncidenceStar

/-- The vertices and the edges of the star. -/
inductive Point
  /-- The central vertex. -/
  | hub
  /-- An outer vertex. -/
  | leaf (r : ℝ)
  /-- The edge joining this outer vertex to the centre. -/
  | edge (r : ℝ)

open Point

instance : Nonempty Point := ⟨hub⟩

instance : TopologicalSpace Point where
  IsOpen U := ∀ r, hub ∈ U ∨ leaf r ∈ U → edge r ∈ U
  isOpen_univ _ _ := trivial
  isOpen_inter _ _ hu hv r h :=
    ⟨hu r (h.imp And.left And.left), hv r (h.imp And.right And.right)⟩
  isOpen_sUnion _ hs r h := by
    rcases h with ⟨U, hu, hx⟩ | ⟨U, hu, hx⟩
    · exact ⟨U, hu, hs U hu r (.inl hx)⟩
    · exact ⟨U, hu, hs U hu r (.inr hx)⟩

instance : AlexandrovDiscrete Point where
  isOpen_sInter _ hs r h U hu :=
    hs U hu r (h.imp (fun k ↦ k U hu) (fun k ↦ k U hu))

private theorem incident (r : ℝ) : edge r ⤳ hub ∧ edge r ⤳ leaf r :=
  ⟨specializes_iff_forall_open.mpr fun _ h hx ↦ h r (.inl hx),
   specializes_iff_forall_open.mpr fun _ h hx ↦ h r (.inr hx)⟩

/-- The incidence space contracts onto the central vertex. -/
theorem contractible : ContractibleSpace Point := by
  let f : C(Point, Point) := {
    toFun := fun x ↦ match x with
      | hub => hub
      | edge r | leaf r => edge r
    continuous_toFun := continuous_def.mpr fun _ h r hx ↦
      hx.elim (fun hh ↦ h r (.inl hh)) id }
  refine (contractible_iff_id_nullhomotopic Point).mpr ⟨hub, ?_⟩
  have left : ∀ x, f x ⤳ x := by
    rintro (_ | r | r)
    · exact specializes_rfl
    · exact (incident r).2
    · exact specializes_rfl
  have right : ∀ x, f x ⤳ hub := by
    rintro (_ | r | r)
    · exact specializes_rfl
    · exact (incident r).1
    · exact (incident r).1
  open SpecializationContractions in
    exact (homotopic_of_specializes (g := ContinuousMap.id Point) left).symm.trans
      (homotopic_of_specializes (g := ContinuousMap.const Point hub) right)

private def arm (r : ℝ) : Set Point := {leaf r, edge r}

private theorem arm_open (r : ℝ) : IsOpen (arm r) := by
  intro s h
  simp [arm] at h
  subst s
  simp [arm]

private def centre : Set Point := (range leaf)ᶜ

private theorem centre_open : IsOpen centre := by
  intro r _
  simp [centre]

private theorem centre_sub {U : Set Point} (hu : IsOpen U) (h : hub ∈ U) : centre ⊆ U := by
  rintro (_ | r | r) hx
  · exact h
  · exact (hx (mem_range_self r)).elim
  · exact hu r (.inl h)

/-- The open star of the central vertex is dense. -/
theorem weaklyLindelof : WeaklyLindelofSpace Point := by
  constructor
  intro U hu hc
  obtain ⟨V, hv, h⟩ := mem_sUnion.mp (show hub ∈ ⋃₀ U by rw [hc]; trivial)
  refine ⟨{V}, singleton_subset_iff.mpr hv, countable_singleton _, ?_⟩
  rw [sUnion_singleton]
  rintro (_ | r | r)
  · exact subset_closure h
  · exact (incident r).2.mem_closed isClosed_closure (subset_closure ((hu _ hv) r (.inl h)))
  · exact subset_closure ((hu _ hv) r (.inl h))

/-- Every cover is refined by the open stars of all vertices. -/
theorem metacompact : MetacompactSpace Point := by
  constructor
  intro U hu hc
  have hit (x : Point) : ∃ V ∈ U, x ∈ V :=
    mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
  let V := insert centre (range arm)
  refine ⟨V, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro _ (rfl | ⟨r, rfl⟩)
    · exact centre_open
    · exact arm_open r
  · rintro (_ | r | r)
    · exact ⟨centre, .inl rfl, by simp [centre]⟩
    · exact ⟨arm r, .inr (mem_range_self r), by simp [arm]⟩
    · exact ⟨centre, .inl rfl, by simp [centre]⟩
  · intro x
    let r : ℝ := match x with
      | hub => 0
      | leaf t | edge t => t
    have fin : ({centre, arm r} : Set (Set Point)).Finite := by simp
    apply (fin.preimage (f := (Subtype.val : V → Set Point)) Subtype.val_injective.injOn).subset
    rintro ⟨s, hs⟩ hx
    rcases hs with rfl | ⟨t, rfl⟩
    · exact .inl rfl
    · right
      change arm t = arm r
      change x ∈ arm t at hx
      cases x <;> simp [arm] at hx <;> simp [r, hx]
  · rintro _ (rfl | ⟨r, rfl⟩)
    · obtain ⟨s, hs, h⟩ := hit hub
      exact ⟨s, hs, centre_sub (hu s hs) h⟩
    · obtain ⟨s, hs, h⟩ := hit (leaf r)
      exact ⟨s, hs, insert_subset h (singleton_subset_iff.mpr (hu s hs r (.inr h)))⟩

private theorem either (x : Point) : IsOpen ({x} : Set Point) ∨ IsClosed ({x} : Set Point) := by
  cases x with
  | edge r => left; intro s h; simp at h
  | hub | leaf _ => right; apply isOpen_compl_iff.mp; intro s _; simp

private theorem eq_of_same_kind {x y : Point} (h : y ⤳ x)
    (h' : IsOpen ({x} : Set Point) ∨ IsClosed ({y} : Set Point)) : y = x := by
  rcases h' with ho | hc
  · exact h.mem_open ho rfl
  · exact (show x = y from h.mem_closed hc rfl).symm

/-- A homeomorphism cannot move a point to a strictly comparable one. -/
theorem compactOpen : CompactOpenHomeoGroup Point := by
  apply compactOpen_of_comparable_orbits
  intro e x h
  have he : e x = x := eq_of_same_kind h ((either x).imp_right fun hc ↦ by
    simpa only [image_singleton] using e.isClosedMap _ hc)
  rw [he]

instance : T0Space Point := by
  refine (t0Space_iff_inseparable Point).mpr fun x y h ↦ ?_
  rcases either x with ho | hc
  · exact (eq_of_same_kind h.symm.specializes (.inl ho)).symm
  · exact eq_of_same_kind h.specializes (.inr hc)

private theorem open_edge (r : ℝ) : IsOpen ({edge r} : Set Point) := by
  intro s h
  simp at h

private theorem vertices : IsDiscrete ((range edge)ᶜ : Set Point) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro (_ | r | r) hx
  · refine ⟨centre, centre_open, ?_⟩
    ext x
    cases x <;> simp [centre]
  · refine ⟨arm r, arm_open r, ?_⟩
    ext x
    cases x <;> simp [arm]
  · exact (hx (mem_range_self r)).elim

/-- Any set meeting the edges has an isolated point there. -/
theorem scattered : ScatteredSpace Point := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : ∃ r, edge r ∈ S
  · obtain ⟨r, hr⟩ := h
    exact ⟨_, hr, _, (open_edge r).mem_nhds rfl, inter_subset_left⟩
  have sub : S ⊆ (range edge)ᶜ := by
    rintro _ hx ⟨r, rfl⟩
    exact h ⟨r, hx⟩
  obtain ⟨x, hx⟩ := hs
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp vertices x (sub hx)
  exact ⟨x, hx, U, hu.mem_nhds (show x ∈ U ∩ (range edge)ᶜ by rw [he]; exact rfl).1,
    (inter_subset_inter_right U sub).trans_eq he⟩

/-- The two levels are discrete subspaces. -/
theorem countableDimensional : CountableDimensionalSpace Point := by
  have h : IsDiscrete (range edge) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨r, rfl⟩
    exact ⟨_, open_edge r, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self r))⟩
  let A : ℕ → Set Point := fun n ↦ if n = 0 then range edge else (range edge)ᶜ
  refine ⟨A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_, fun n ↦ ?_⟩
  · by_cases hx : x ∈ range edge
    · exact ⟨0, hx⟩
    · exact ⟨1, hx⟩
  · have : DiscreteTopology (A n) := by
      rw [← isDiscrete_iff_discreteTopology]
      unfold A
      split
      · exact h
      · exact vertices
    infer_instance

/-- A real index and a choice of level suffice to encode each point. -/
theorem cardinal : #Point ≤ 𝔠 := by
  let f : ℝ × ℝ → Point := fun p ↦ if p.1 = 0 then hub else
    if p.1 = 1 then leaf p.2 else edge p.2
  have surj : Function.Surjective f := by
    rintro (_ | r | r)
    · exact ⟨(0, 0), by simp [f]⟩
    · exact ⟨(1, r), by simp [f]⟩
    · exact ⟨(2, r), by norm_num [f]⟩
  refine (mk_le_of_surjective surj).trans ?_
  rw [mk_prod, mk_real, lift_id, mul_eq_self aleph0_le_continuum]

private theorem finite_off {K : Set Point} (h : IsCompact K) (hc : hub ∉ K) : K.Finite := by
  obtain ⟨t, ht⟩ := h.elim_finite_subcover arm arm_open (by
    rintro (_ | r | r) hx
    · exact (hc hx).elim
    · exact mem_iUnion.mpr ⟨r, by simp [arm]⟩
    · exact mem_iUnion.mpr ⟨r, by simp [arm]⟩)
  exact (t.finite_toSet.biUnion fun i _ ↦ (show (arm i).Finite by simp [arm])).subset ht

/-- An intersection containing the central vertex contains its entire star.
All other intersections are finite. -/
theorem coherent : CoherentSpace Point := by
  constructor
  intro K L hk sk hl sl
  by_cases h : hub ∈ K
  · by_cases g : hub ∈ L
    · have he : centre ⊆ K ∩ L := by
        rintro (_ | r | r) hx
        · exact ⟨h, g⟩
        · exact (hx (mem_range_self r)).elim
        · have he := specLE_iff_specializes.mpr (incident r).1
          exact ⟨isSaturated_iff_forall_specLE.mp sk _ h _ he,
            isSaturated_iff_forall_specLE.mp sl _ g _ he⟩
      have fin := finite_off (hk.diff centre_open) (by simp [centre])
      have hc : IsCompact centre := by
        have eq : centre = nhdsKer {hub} := by
          exact Subset.antisymm (centre_sub isOpen_nhdsKer (subset_nhdsKer rfl))
            (nhdsKer_singleton_subset_iff_mem_nhds.mpr (centre_open.mem_nhds (by simp [centre])))
        rw [eq]
        exact isCompact_singleton.nhdsKer
      rw [← union_sdiff_cancel he]
      exact hc.union (fin.subset (sdiff_subset_sdiff_left inter_subset_left)).isCompact
    · exact ((finite_off hl g).subset inter_subset_right).isCompact
  · exact ((finite_off hk h).subset inter_subset_left).isCompact

/-- The leaves form a closed discrete set of cardinality continuum. -/
theorem closed_discrete :
    ∃ s : Set Point, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range leaf, isOpen_compl_iff.mp ?_, ?_, ?_⟩
  · intro r _
    simp
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨r, rfl⟩
    refine ⟨arm r, arm_open r, ?_⟩
    ext x
    cases x <;> simp [arm]
  · simpa [mk_real] using (mk_range_eq_of_injective (show Function.Injective leaf from
      fun _ _ h ↦ leaf.inj h)).ge

/-- Assign the star of each vertex to a cover member containing it. -/
theorem dimension : DimAtMostOneSpace Point := by
  constructor
  intro m U hu hc
  have hit (x : Point) : ∃ i, x ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  obtain ⟨a, ha⟩ := hit hub
  choose f hf using fun r ↦ hit (leaf r)
  let V := fun i ↦ {x : Point | match x with
    | hub => i = a
    | leaf r => i = f r
    | edge r => i = a ∨ i = f r}
  refine ⟨V, fun _ _ h ↦ h, ?_, eq_univ_of_forall ?_, ?_⟩
  · rintro i (h | r | r) h
    · exact (show i = a from h).symm ▸ ha
    · exact (show i = f r from h).symm ▸ hf r
    · exact hu i r (Or.imp (fun e ↦ (show i = a from e).symm ▸ ha)
        (fun e ↦ (show i = f r from e).symm ▸ hf r) h)
  · intro x
    apply mem_iUnion.mpr
    cases x with
    | hub => exact ⟨a, rfl⟩
    | leaf r => exact ⟨f r, rfl⟩
    | edge r => exact ⟨a, Or.inl rfl⟩
  · intro x
    cases x with
    | hub => exact (show ({a} : Set (Fin m)).ncard ≤ 2 by simp)
    | leaf r => exact (show ({f r} : Set (Fin m)).ncard ≤ 2 by simp)
    | edge r =>
      exact (ncard_insert_le a {f r}).trans (by simp)

/-- A finite subcover on the interval over the centre already has dense union. -/
theorem interval_weaklyLindelof : WeaklyLindelofSpace (Point × unitInterval) := by
  constructor
  intro U hu hc
  let f : unitInterval → Point × unitInterval := fun t ↦ (hub, t)
  have hf : Continuous f := continuous_const.prodMk continuous_id
  obtain ⟨s, hs⟩ := (isCompact_range hf).elim_finite_subcover (fun u : U ↦ u.val)
    (fun u ↦ hu _ u.property) (by
      intro z _
      obtain ⟨W, hw, hz⟩ := mem_sUnion.mp (show z ∈ ⋃₀ U by rw [hc]; trivial)
      exact mem_iUnion.mpr ⟨⟨W, hw⟩, hz⟩)
  let V := Subtype.val '' (s : Set U)
  have sub : V ⊆ U := by rintro _ ⟨u, _, rfl⟩; exact u.property
  refine ⟨V, sub, (s.finite_toSet.image _).countable, ?_⟩
  rintro ⟨x, t⟩
  obtain ⟨W, hw, ht⟩ := mem_iUnion₂.mp (hs (mem_range_self t))
  have h (r : ℝ) : (edge r, t) ∈ ⋃₀ V := by
    refine ⟨W.val, ⟨W, hw, rfl⟩, ?_⟩
    exact ((incident r).1.prod specializes_rfl).mem_open (hu _ W.property) ht
  cases x with
  | hub => exact subset_closure ⟨W.val, ⟨W, hw, rfl⟩, ht⟩
  | edge r => exact subset_closure (h r)
  | leaf r =>
    exact ((incident r).2.prod specializes_rfl).mem_closed isClosed_closure (subset_closure (h r))

open PolishSpaces in
/-- Shrink the cover in each vertical interval over a vertex, and extend
each shrinking constantly over the vertex star. -/
theorem interval_finiteDimensional : FiniteDimensionalSpace (Point × unitInterval) := by
  have : GeneralizedOrderedSpace unitInterval :=
    generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  have hd := (GeneralizedOrderedSpace.dimAtMostOne (X := unitInterval)).out
  refine ⟨3, ?_⟩
  intro m U hu hc
  choose W hw hs he hm using fun x : Point ↦ hd m (fun i ↦ {t | (x, t) ∈ U i})
    (fun i ↦ (hu i).preimage (continuous_const.prodMk continuous_id))
    (eq_univ_of_forall fun t ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (show (x, t) ∈ ⋃ i, U i by rw [hc]; trivial)
      exact mem_iUnion.mpr ⟨i, hi⟩)
  let V := fun i ↦ (centre ×ˢ W hub i) ∪ ⋃ r, (arm r ×ˢ W (leaf r) i)
  refine ⟨V, fun i ↦ (centre_open.prod (hw _ _)).union
    (isOpen_iUnion fun r ↦ (arm_open r).prod (hw _ _)), ?_, ?_, ?_⟩
  · rintro i ⟨x, t⟩ h
    have ho : IsOpen {z | (z, t) ∈ U i} :=
      (hu i).preimage (continuous_id.prodMk continuous_const)
    rcases h with h | h
    · exact centre_sub ho (hs hub i h.2) h.1
    · obtain ⟨r, hx, ht⟩ := mem_iUnion.mp h
      have hr : (leaf r, t) ∈ U i := hs _ _ ht
      rcases hx with rfl | hx
      · exact hr
      · change x = edge r at hx
        exact hx.symm ▸ ((incident r).2.mem_open ho hr : (edge r, t) ∈ U i)
  · apply eq_univ_of_forall
    rintro ⟨x, t⟩
    by_cases h : x ∈ range leaf
    · obtain ⟨r, rfl⟩ := h
      obtain ⟨i, hi⟩ := mem_iUnion.mp (show t ∈ ⋃ i, W (leaf r) i by rw [he]; trivial)
      exact mem_iUnion.mpr ⟨i, Or.inr (mem_iUnion.mpr ⟨r, by simp [arm], hi⟩)⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (show t ∈ ⋃ i, W hub i by rw [he]; trivial)
      exact mem_iUnion.mpr ⟨i, Or.inl ⟨h, hi⟩⟩
  · rintro ⟨x, t⟩
    let r := match x with
      | hub => (0 : ℝ)
      | leaf a | edge a => a
    have bound := (ncard_union_le _ _).trans (Nat.add_le_add (hm hub t) (hm (leaf r) t))
    refine (ncard_le_ncard ?_).trans bound
    rintro i (h | h)
    · exact Or.inl h.2
    obtain ⟨a, hx, ht⟩ := mem_iUnion.mp h
    have ha : r = a := by cases x <;> simp [arm] at hx <;> simp [r, hx]
    exact Or.inr (ha.symm ▸ ht : t ∈ W (leaf r) i)

end TopologyByExample.IncidenceStar
