/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedStrip.Base
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.Sober
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Connected.PathConnected
import TopologyByExample.Spaces.LongSpaceCardinalities

/-!
# Local topology of the pinched strip

The closed strip controls connectedness and normality, while the two open
charts, away from and above the long edge, suffice for Baire category and
countable π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open scoped OnePoint

namespace TopologyByExample.PinchedStrip
open Space

instance : ConnectedSpace Core :=
  quotient_q.surjective.connectedSpace continuous_q

instance : Nontrivial Core :=
  ⟨e 0, e 1, embed_e.injective.ne zero_ne_one⟩

instance : LocallyConnectedSpace Core := by
  have : LocallyConnectedSpace (OnePoint LongRay) :=
    locallyConnectedSpace_of_exists_linearOrder ClosedLongRay.linearlyOrderable
  have : LocallyConnectedSpace unitInterval :=
    locallyConnectedSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
  exact quotient_q.isCoinducing.locallyConnectedSpace

instance : T0Space Space := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro (x | t) (y | u) h
  · exact congrArg base ((closed_base.isInducing.inseparable_iff.mp h).eq)
  · obtain ⟨_, he⟩ := h.specializes.mem_open open_tip.isOpen_range (mem_range_self u)
    contradiction
  · obtain ⟨_, he⟩ := h.specializes'.mem_open open_tip.isOpen_range (mem_range_self t)
    contradiction
  · exact congrArg tip ((open_tip.isInducing.inseparable_iff.mp h).eq)

instance : QuasiSober Space := by
  constructor
  intro S h hc
  by_cases hu : (S ∩ range tip).Nonempty
  · obtain ⟨_, ht, t, rfl⟩ := hu
    refine ⟨tip t, (isGenericPoint_iff_forall_closed hc ht).mpr ?_⟩
    intro Z hz htz
    refine (subset_closure_inter_of_isPreirreducible_of_isOpen h.2
      open_tip.isOpen_range ⟨tip t, ht, mem_range_self t⟩).trans (closure_minimal ?_ hz)
    rintro _ ⟨hs, u, rfl⟩
    have he : u = t := (h.2.preimage open_tip).subsingleton hs ht
    exact he.symm ▸ htz
  · have hb (x : Space) (hx : x ∈ S) : base (proj x) = x := by
      cases x with
      | base => rfl
      | tip t => exact (hu ⟨_, hx, mem_range_self t⟩).elim
    obtain ⟨x, hx⟩ := h.1
    refine ⟨x, (isGenericPoint_iff_forall_closed hc hx).mpr ?_⟩
    intro Z _ hxz y hy
    have he : proj y = proj x := (h.2.image proj continuous_proj.continuousOn).subsingleton
      (mem_image_of_mem _ hy) (mem_image_of_mem _ hx)
    rwa [← hb y hy, he, hb x hx]

private theorem connected_preimage {S : Set Core} (h : IsConnected S) :
    IsConnected (proj ⁻¹' S) := by
  obtain ⟨x, hx⟩ := h.1
  refine ⟨⟨base x, hx⟩, isPreconnected_closed_iff.mpr ?_⟩
  rintro A B ha hb hab ⟨a, has, ha'⟩ ⟨b, hbs, hb'⟩
  obtain ⟨y, hy, hya, hyb⟩ := isPreconnected_closed_iff.mp h.2 _ _
    (ha.preimage continuous_base) (hb.preimage continuous_base)
    (fun z hz ↦ hab (a := base z) hz)
    ⟨proj a, has, (specializes_proj a).mem_closed ha ha'⟩
    ⟨proj b, hbs, (specializes_proj b).mem_closed hb hb'⟩
  exact ⟨base y, hy, hya, hyb⟩

instance : ConnectedSpace Space where
  isPreconnected_univ := (connected_preimage isConnected_univ).2
  toNonempty := ⟨tip 0⟩

/-- A lift of a subset of the strip contained in the trace of an open set remains inside it. -/
theorem proj_preimage_subset {S : Set Core} {U : Set Space}
    (hu : IsOpen U) (hs : S ⊆ base ⁻¹' U) : proj ⁻¹' S ⊆ U :=
  fun x hx ↦ (specializes_proj x).mem_open hu (hs hx)

instance : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr ?_
  rintro (x | t) U hu
  · obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨V, hv, hov, hxv, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace Core) x _ ((ho.preimage continuous_base).mem_nhds hx)
    exact ⟨_, (proj_preimage_subset ho hv).trans hw, hov.preimage continuous_proj,
      hxv, connected_preimage hc⟩
  · have hi : LocallyConnectedSpace unitInterval :=
      locallyConnectedSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
    obtain ⟨V, hv, hov, hxv, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      hi t _
      (continuous_tip.continuousAt.preimage_mem_nhds hu)
    exact ⟨_, image_subset_iff.mpr hv, open_tip.isOpenMap _ hov,
      mem_image_of_mem _ hxv, hc.image tip continuous_tip.continuousOn⟩

/-- Part of the strip away from the long edge. -/
@[expose] def away : Set Strip := q ⁻¹' (range e)ᶜ

/-- The chart domain is open in the product. -/
theorem open_away : IsOpen away := embed_e.isClosed_range.isOpen_compl.preimage continuous_q

/-- Every fibre through the chart domain is a singleton. -/
theorem unique_away {x : Strip} (h : x ∈ away) {y : Strip} (he : q x = q y) : x = y := by
  obtain hxy | ⟨hx, _, hend, _⟩ := (q_eq _ _).mp he
  · exact hxy
  exact (h ⟨0, (q_eq _ _).mpr (.inr ⟨rfl, hx, Or.inr rfl, hend⟩)⟩).elim

/-- Away from the long edge the quotient chart is open. -/
theorem open_strip : IsOpenEmbedding (fun x : away ↦ base (q x.val)) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_base.comp (continuous_q.comp continuous_subtypeVal))
    (fun x _ h ↦ Subtype.ext (unique_away x.property (Space.base.inj h))) ?_
  intro U hu
  let V := Subtype.val '' U
  have hv : IsOpen V := open_away.isOpenMap_subtypeVal _ hu
  have hq : IsOpen (q '' V) := by
    rw [← quotient_q.isOpen_preimage]
    have he : q ⁻¹' (q '' V) = V := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro x ⟨_, ⟨y, hy, rfl⟩, he⟩
      exact unique_away y.property he ▸ mem_image_of_mem _ hy
    rwa [he]
  have he : (fun x : away ↦ base (q x.val)) '' U = proj ⁻¹' (q '' V) := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨_, mem_image_of_mem _ hy, rfl⟩
    rintro ⟨_, ⟨y, hy, rfl⟩, he⟩
    cases x with
    | base x => exact ⟨_, hy, congrArg base he⟩
    | tip t => exact (y.property ⟨t, he.symm⟩).elim
  rw [he]
  exact hq.preimage continuous_proj

instance : FirstCountableTopology away := by
  constructor
  rintro ⟨⟨(_ | x), t⟩, hx⟩
  · exact (hx ⟨t, rfl⟩).elim
  · rw [nhds_subtype_eq_comap]
    change IsCountablyGenerated (comap _ (𝓝 ((x : OnePoint LongRay), t)))
    rw [nhds_prod_eq, ← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
    infer_instance

private theorem cover (x : Space) :
    x ∈ range (fun y : away ↦ base (q y.val)) ∨ ∃ t, tip t ⤳ x := by
  cases x with
  | tip t => exact .inr ⟨t, specializes_rfl⟩
  | base x =>
    by_cases h : x ∈ range e
    · obtain ⟨t, rfl⟩ := h
      exact .inr ⟨t, specializes_proj _⟩
    obtain ⟨y, rfl⟩ := quotient_q.surjective x
    exact .inl ⟨⟨y, h⟩, rfl⟩

private theorem chart {Y : Type} [TopologicalSpace Y] [BaireSpace Y]
    {e : Y → Space} (he : IsOpenEmbedding e) (f : ℕ → Set Space)
    (ho : ∀ n, IsOpen (f n)) (hd : ∀ n, Dense (f n))
    {U : Set Space} (hu : IsOpen U) (hne : (e ⁻¹' U).Nonempty) :
    (U ∩ ⋂ n, f n).Nonempty := by
  have h : Dense (⋂ n, e ⁻¹' f n) := dense_iInter_of_isOpen_nat
    (fun n ↦ (ho n).preimage he.continuous) (fun n ↦ (hd n).preimage he.isOpenMap)
  obtain ⟨y, hy, h'⟩ := h.inter_open_nonempty _ (hu.preimage he.continuous) hne
  exact ⟨e y, hy, mem_iInter.mpr fun n ↦ mem_iInter.mp h' n⟩

instance : BaireSpace Space := by
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨y, rfl⟩ | ⟨t, ht⟩ := cover x
  · have : LocallyCompactSpace away := open_away.locallyCompactSpace
    exact chart open_strip f ho hd hu ⟨y, hx⟩
  · exact chart open_tip f ho hd hu ⟨t, ht.mem_open hu hx⟩

private theorem no_singleton {Y : Type} [TopologicalSpace Y] [ConnectedSpace Y]
    [Nontrivial Y] [T1Space Y] {f : Y → Space} (hf : IsEmbedding f) (x : Y) :
    ¬IsOpen ({f x} : Set Space) := by
  intro ho
  have he : f ⁻¹' {f x} = {x} := by
    ext y
    exact hf.injective.eq_iff
  have h : IsClopen ({x} : Set Y) :=
    ⟨isClosed_singleton, he ▸ ho.preimage hf.continuous⟩
  exact (isClopen_iff.mp h).elim (singleton_nonempty x).ne_empty (singleton_ne_univ x)

/-- Neither piece can have an isolated point. -/
theorem no_isolated : ¬HasIsolatedPoint Space := by
  rintro ⟨⟨x | t, ho⟩⟩
  · exact no_singleton closed_base.isEmbedding x ho
  · exact no_singleton open_tip.isEmbedding t ho

/-- Disjoint closed sets can be separated by pulling back a separation on the strip. -/
theorem normalSpace : NormalSpace Space where
  normal A B ha hb hd := by
    obtain ⟨U, V, hu, hv, hau, hbv, hd'⟩ := normal_separation
      (ha.preimage continuous_base) (hb.preimage continuous_base) (hd.preimage base)
    exact ⟨_, _, hu.preimage continuous_proj, hv.preimage continuous_proj,
      fun x hx ↦ hau ((specializes_proj x).mem_closed ha hx),
      fun x hx ↦ hbv ((specializes_proj x).mem_closed hb hx), hd'.preimage proj⟩

/-- The compact pieces test each trace, and a path tests the endpoint condition. -/
theorem compactlyGeneratedSpace : CompactlyGeneratedSpace Space := by
  classical
  apply compactlyGeneratedSpace_of_isOpen
  intro U h
  refine isOpen_iff.mpr ⟨h _ base continuous_base, h _ tip continuous_tip, ?_⟩
  intro t he
  by_contra ht
  let f := ({0} : Set unitInterval).piecewise (fun _ ↦ base (e t)) (fun _ ↦ tip t)
  have hf : Continuous f := isClosed_singleton.continuous_piecewise_of_specializes
    continuous_const continuous_const (fun _ ↦ specializes_proj (tip t))
  have ho := h _ f hf
  have hpre : f ⁻¹' U = {0} := by
    ext u
    by_cases hu : u = 0 <;> simp [f, piecewise, hu, he, ht]
  rw [hpre] at ho
  have hall := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty 0)
  exact one_ne_zero (show (1 : unitInterval) ∈ ({0} : Set unitInterval) from
    hall.symm ▸ mem_univ _)

private theorem local_pi {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y]
    {e : Y → Space} (he : IsOpenEmbedding e) (y : Y) :
    ∃ B, Sapirovskii.IsLocalPiBase (e y) B ∧ B.Countable := by
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := CountablePiCharacter.of_first.out y
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.image e)⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨he.isOpenMap _ (hb U hu).1, (hb U hu).2.image e⟩
  · intro U hu hx
    obtain ⟨V, hv, hs⟩ := hr _ (hu.preimage he.continuous) hx
    exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩

/-- At a long edge point use a local π-base for its generization. -/
theorem countable_pi : CountablePiCharacter Space := by
  constructor
  intro x
  obtain ⟨y, rfl⟩ | ⟨t, ht⟩ := cover x
  · exact local_pi open_strip y
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := local_pi open_tip t
  exact ⟨B, ⟨hb, fun U hu hx ↦ hr U hu (ht.mem_open hu hx)⟩, hc⟩

/-- The two pieces give the continuum cardinal bound. -/
theorem card : #Space ≤ 𝔠 := by
  have hs : Function.Surjective (Sum.elim base tip) := by
    rintro (x | t)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr t, rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  have hl : #(OnePoint LongRay) = 𝔠 := LongSpaceCardinalities.closedLongRay
  have hi : #unitInterval ≤ 𝔠 := (mk_subtype_le _).trans mk_real.le
  have hs : #Core ≤ 𝔠 := by
    refine (mk_le_of_surjective quotient_q.surjective).trans ?_
    rw [mk_prod, lift_uzero, lift_uzero, hl]
    exact (mul_le_mul' le_rfl hi).trans_eq continuum_mul_self
  rw [mk_sum, lift_uzero, lift_uzero]
  exact (add_le_add hs hi).trans_eq continuum_add_self

end TopologyByExample.PinchedStrip
