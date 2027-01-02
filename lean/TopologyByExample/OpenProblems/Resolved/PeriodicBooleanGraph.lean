/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import all TopologyByExample.Spaces.PeriodicBooleanGroup.Matrix
import all TopologyByExample.Spaces.PeriodicBooleanGroup.Group
import TopologyByExample.Spaces.VanMill.Construction
import TopologyByExample.Theorems.TotallySeparatedInversion
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.SparseTwin041
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Instances.ZMod
import Mathlib.Algebra.Module.ZMod
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# A graph refinement of periodic Boolean groups

If the fibres of a homomorphism into a connected first-countable group realize
all countable coordinate patterns, every clopen subset of its graph descends to
the original group. This retains periodicity while destroying the clopen basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PeriodicBooleanGraph

open HomeoGroups HomeomorphismProfiles

section Extension

variable {G J F Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y]
  {φ : G → J → F} {π : G → Y} {P : G → Prop}

private def trace (φ : G → J → F) (π : G → Y) (P : G → Prop)
    (p : G) (y : Y) (b : Prop) : Prop :=
  ∃ (S : Set J) (U : Set Y), S.Finite ∧ U ∈ 𝓝 y ∧
    ∀ x, EqOn (φ x) (φ p) S → π x ∈ U → (P x ↔ b)

private def Saturated (φ : G → J → F) (π : G → Y) : Prop :=
  ∀ (S : Set J), S.Countable → ∀ (z : J → F) (y : Y), ∃ x, EqOn (φ x) z S ∧ π x = y

private theorem extends_trace (sat : Saturated φ π)
    (h : ∀ x, trace φ π P x (π x) (P x)) (p : G) (y : Y) :
    ∃ b, trace φ π P p y b := by
  classical
  obtain ⟨B, hb, hanti⟩ := (𝓝 y).exists_antitone_basis
  by_contra hn
  let I := {S : Set J // S.Finite}
  have pairs (n : ℕ) (S : I) :
      ∃ (x : Prop → G) (T : I) (U : Prop → Set Y), S.val ⊆ T.val ∧
        ∀ b, EqOn (φ (x b)) (φ p) S.val ∧ π (x b) ∈ B n ∧ π (x b) ∈ U b ∧
          ∀ z, EqOn (φ z) (φ (x b)) T.val → π z ∈ U b → (P z ↔ b) := by
    have bad (b : Prop) : ∃ x, EqOn (φ x) (φ p) S.val ∧ π x ∈ B n ∧ (P x ↔ b) := by
      by_contra! hem
      refine hn ⟨¬b, S.val, B n, S.property, hb.mem_of_mem trivial, ?_⟩
      intro x hx hu
      specialize hem x hx hu
      tauto
    choose x hx hxB hxb using bad
    choose A V ha hv he using fun b ↦ h (x b)
    refine ⟨x, ⟨S.val ∪ ⋃ b, A b, S.property.union (finite_iUnion ha)⟩, V, subset_union_left,
      fun b ↦ ⟨hx b, hxB b, mem_of_mem_nhds (hv b), fun z hz hu ↦ ?_⟩⟩
    exact (he b z (hz.mono ((subset_iUnion A b).trans subset_union_right)) hu).trans (hxb b)
  choose x T U sub data using pairs
  let s : ℕ → I := Nat.rec ⟨∅, finite_empty⟩ T
  have mono : Monotone fun n ↦ (s n).val := monotone_nat_of_le_succ fun n ↦ sub n (s n)
  let W := ⋃ n, (s n).val
  obtain ⟨t, ht, et⟩ := sat W (countable_iUnion fun n ↦ (s n).property.countable) (φ p) y
  obtain ⟨V, D, hv, hd, hc⟩ := h t
  rw [et] at hd
  obtain ⟨m, _, hm⟩ := hb.mem_iff.mp hd
  have eventual : ∀ᶠ n in atTop, ∀ j ∈ V, j ∈ W → j ∈ (s n).val := by
    refine (eventually_all_finite hv).mpr fun j _ ↦ ?_
    by_cases hj : j ∈ W
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hj
      exact (eventually_ge_atTop k).mono fun n hn _ ↦ mono hn hk
    exact Eventually.of_forall fun _ hw ↦ (hj hw).elim
  obtain ⟨n, hn, hmn⟩ := (eventual.and (eventually_ge_atTop m)).exists
  let b := ¬ P t
  let a := x n (s n) b
  obtain ⟨ha, hab, hau, htest⟩ := data n (s n) b
  let A := (s (n + 1)).val
  obtain ⟨z, hz, ez⟩ := sat (A ∪ V) ((s (n + 1)).property.countable.union hv.countable)
    (fun j ↦ if j ∈ A then φ a j else φ t j) (π a)
  have hzA : EqOn (φ z) (φ a) A := fun j hj ↦ (hz (.inl hj)).trans (ite_eq_left hj)
  have hzV : EqOn (φ z) (φ t) V := by
    intro j hj
    rw [hz (.inr hj)]
    dsimp only
    split
    next hA =>
      have hw : j ∈ W := mem_iUnion.mpr ⟨n + 1, hA⟩
      exact (ha (hn j hj hw)).trans (ht hw).symm
    next => rfl
  have he := (hc z hzV (ez.symm ▸ hm (hanti hmn hab))).symm.trans
    (htest z hzA (ez.symm ▸ hau))
  exact iff_not_self he

omit [FirstCountableTopology Y] in
private theorem trace_unique (sat : Saturated φ π) {p : G} {y : Y} {b b' : Prop}
    (h : trace φ π P p y b) (h' : trace φ π P p y b') : b ↔ b' := by
  obtain ⟨S, U, hs, hu, h⟩ := h
  obtain ⟨T, V, ht, hv, h'⟩ := h'
  obtain ⟨z, hz, he⟩ := sat (S ∪ T) (hs.countable.union ht.countable) (φ p) y
  exact (h z (hz.mono subset_union_left) (he.symm ▸ mem_of_mem_nhds hu)).symm.trans
    (h' z (hz.mono subset_union_right) (he.symm ▸ mem_of_mem_nhds hv))

private theorem constant_trace [PreconnectedSpace Y] (sat : Saturated φ π)
    (h : ∀ x, trace φ π P x (π x) (P x)) (p : G) (y : Y) :
    trace φ π P p y (P p) := by
  let A := {z | trace φ π P p z (P p)}
  have ha : IsClopen A := by
    constructor
    · apply isOpen_compl_iff.mp
      rw [isOpen_iff_mem_nhds]
      intro z hz
      obtain ⟨b, S, U, hs, hu, hc⟩ := extends_trace sat h p z
      filter_upwards [eventually_eventually_nhds.mpr hu] with w hw
      intro hw'
      have e := trace_unique sat hw' (show trace φ π P p w b from ⟨S, U, hs, hw, hc⟩)
      exact hz ⟨S, U, hs, hu, fun x hx hU ↦ (hc x hx hU).trans e.symm⟩
    · rw [isOpen_iff_mem_nhds]
      rintro z ⟨S, U, hs, hu, hc⟩
      filter_upwards [eventually_eventually_nhds.mpr hu] with w hw
      exact ⟨S, U, hs, hw, hc⟩
  have he : A = Set.univ := (isClopen_iff.mp ha).resolve_left
    (show A.Nonempty from ⟨π p, h p⟩).ne_empty
  exact (show y ∈ A from he.symm ▸ mem_univ y)

private theorem descends [PreconnectedSpace Y] (sat : Saturated φ π)
    (h : ∀ x, trace φ π P x (π x) (P x)) (p : G) :
    ∃ S : Set J, S.Finite ∧ ∀ x, EqOn (φ x) (φ p) S → (P x ↔ P p) := by
  obtain ⟨S, U, hs, hu, hc⟩ := h p
  refine ⟨S, hs, fun x hx ↦ trace_unique sat (constant_trace sat h x (π p)) ?_⟩
  exact ⟨S, U, hs, hu, fun z hz ↦ hc z (hz.trans hx)⟩

end Extension

section Graph

variable {G J F Y : Type} [TopologicalSpace G] [TopologicalSpace Y]
  [AddCommGroup G] [AddCommGroup Y]

private def graph (π : G →+ Y) : AddSubgroup (G × Y) where
  carrier := {z | π z.1 = z.2}
  zero_mem' := map_zero _
  add_mem' {x y} hx hy := (map_add π x.1 y.1).trans (congrArg₂ (· + ·) hx hy)
  neg_mem' {x} hx := (map_neg π x.1).trans (congrArg Neg.neg hx)

private def lift (π : G →+ Y) : G ≃ graph π where
  toFun x := ⟨(x, π x), rfl⟩
  invFun x := x.val.1
  left_inv _ := rfl
  right_inv x := Subtype.ext (Prod.ext rfl x.property)

private theorem continuous_down (π : G →+ Y) : Continuous (lift π).symm :=
  continuous_fst.comp continuous_subtypeVal

private structure Pattern (φ : G → J → F) (π : G →+ Y) : Prop where
  sat : Saturated φ π
  cylinder : ∀ {x : G} {U : Set G}, U ∈ 𝓝 x →
    ∃ S : Set J, S.Finite ∧ ∀ z, EqOn (φ z) (φ x) S → z ∈ U
  basic : ∀ (x : G) (S : Set J), S.Finite → ∀ᶠ z in 𝓝 x, EqOn (φ z) (φ x) S

variable {φ : G → J → F} {π : G →+ Y}

private theorem Pattern.open_box (c : Pattern φ π)
    {C : Set (graph π)} (ho : IsOpen C) {x : G} (hx : lift π x ∈ C) :
    ∃ (S : Set J) (U : Set Y), S.Finite ∧ U ∈ 𝓝 (π x) ∧
      ∀ z, EqOn (φ z) (φ x) S → π z ∈ U → lift π z ∈ C := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨A, ha, B, hb, hsub⟩ := mem_nhds_prod_iff.mp
    (hw.mem_nhds (show (x, π x) ∈ W from hx))
  obtain ⟨S, hs, he⟩ := c.cylinder ha
  exact ⟨S, B, hs, hb, fun z hz h ↦ hsub (show (z, π z) ∈ A ×ˢ B from ⟨he z hz, h⟩)⟩

variable [FirstCountableTopology Y] [PreconnectedSpace Y]

private theorem Pattern.clopen (c : Pattern φ π)
    {C : Set (graph π)} (hc : IsClopen C) : IsOpen (lift π ⁻¹' C) := by
  let P (x : G) := lift π x ∈ C
  have h (x : G) : trace φ π P x (π x) (P x) := by
    by_cases hx : lift π x ∈ C
    · obtain ⟨S, U, hs, hu, he⟩ := c.open_box hc.isOpen hx
      exact ⟨S, U, hs, hu, fun z hz h ↦ iff_of_true (he z hz h) hx⟩
    · obtain ⟨S, U, hs, hu, he⟩ := c.open_box hc.compl.isOpen (show lift π x ∈ Cᶜ from hx)
      exact ⟨S, U, hs, hu, fun z hz h ↦ iff_of_false (he z hz h) hx⟩
  rw [isOpen_iff_mem_nhds]
  intro p hp
  obtain ⟨S, hs, he⟩ := descends c.sat h p
  exact (c.basic p S hs).mono fun x hx ↦ (he x hx).mpr hp

private theorem Pattern.not_zero (c : Pattern φ π) [T1Space Y] [Nontrivial Y] :
    ¬ ZeroDimensionalSpace (graph π) := by
  intro _
  obtain ⟨y, hy⟩ := exists_ne (π 0)
  let U : Set Y := {y}ᶜ
  have ho : IsOpen ((fun a : graph π ↦ a.val.2) ⁻¹' U) :=
    isOpen_compl_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  obtain ⟨C, hc, hx, hs⟩ := exists_isClopen_mem_of_isOpen ho
    (show lift π 0 ∈ _ from Ne.symm hy)
  obtain ⟨S, hf, he⟩ := c.cylinder ((c.clopen hc).mem_nhds hx)
  obtain ⟨x, hx', ex⟩ := c.sat S hf.countable (φ 0) y
  exact (show π x ≠ y from hs (he x hx')) ex

private theorem Pattern.periodic (c : Pattern φ π) [ZeroDimensionalSpace G]
    [TorsionHomeomorphismGroup G] : TorsionHomeomorphismGroup (graph π) := by
  have aux (e : graph π ≃ₜ graph π) : Continuous ((lift π).symm ∘ e ∘ lift π) := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨C, hc, hm, hs⟩ := exists_isClopen_mem_of_isOpen hu hx
    exact mem_of_superset ((c.clopen (hc.preimage
      ((continuous_down π).comp e.continuous))).mem_nhds hm) fun _ h ↦ hs h
  refine ⟨fun e ↦ ?_⟩
  let f : G ≃ₜ G := ⟨((lift π).trans e.toEquiv).trans (lift π).symm, aux e, aux e.symm⟩
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out f
  have hs : Semiconj (lift π) f e := fun x ↦ (lift π).apply_symm_apply _
  refine ⟨n, hn, funext fun a ↦ ?_⟩
  obtain ⟨x, rfl⟩ := (lift π).surjective a
  exact (hs.iterate_right n x).symm.trans (congrArg (lift π) (congrFun he x))

omit [FirstCountableTopology Y] [PreconnectedSpace Y] in
private theorem Pattern.not_metric (c : Pattern φ π) [Uncountable J] [Nontrivial F] :
    ¬ MetrizableSpace (graph π) := by
  classical
  intro _
  obtain ⟨U, ho, he⟩ := (isClosed_singleton (x := lift π 0)).isGδ.eq_iInter_nat
  have hu : lift π 0 ∈ ⋂ n, U n := he ▸ mem_singleton _
  choose S V hs hv hh using fun n ↦ c.open_box (ho n) (mem_iInter.mp hu n)
  let A := ⋃ n, S n
  have ha : A.Countable := countable_iUnion fun n ↦ (hs n).countable
  obtain ⟨j, hj⟩ := nonempty_compl.mpr (show A ≠ Set.univ from fun h ↦
    not_countable_univ (α := J) (h ▸ ha))
  obtain ⟨b, hb⟩ := exists_ne (φ 0 j)
  obtain ⟨x, hx, ex⟩ := c.sat (insert j A) (ha.insert j) (update (φ 0) j b) (π 0)
  have hm : lift π x ∈ ({lift π 0} : Set (graph π)) := by
    rw [he]
    refine mem_iInter.mpr fun n ↦ hh n x ?_ (ex.symm ▸ mem_of_mem_nhds (hv n))
    intro k hk
    have hka : k ∈ A := mem_iUnion.mpr ⟨n, hk⟩
    exact (hx (.inr hka)).trans (update_of_ne (fun h : k = j ↦ hj (h ▸ hka)) _ _)
  have h0 := (lift π).injective (mem_singleton_iff.mp hm)
  exact hb (by simpa [h0] using (hx (mem_insert j A)).symm)

private theorem Pattern.profile (c : Pattern φ π) [Uncountable J] [Nontrivial F]
    [Nontrivial Y] [T2Space Y] [IsTopologicalAddGroup Y]
    [Uncountable G] [T2Space G] [ZeroDimensionalSpace G] [IsTopologicalAddGroup G]
    [TorsionHomeomorphismGroup G] (hn : ¬ CompactSpace G) :
    StronglyTwoHomogeneousSpace (graph π) ∧ TorsionHomeomorphismGroup (graph π) ∧
      ¬ CompactSpace (graph π) ∧ T2Space (graph π) ∧ ¬ PreconnectedSpace (graph π) ∧
      ¬ MetrizableSpace (graph π) ∧ ¬ CountableHomeomorphismGroup (graph π) ∧
      ¬ CompactOpenHomeoGroup (graph π) ∧ ¬ HomeomorphismFixedPointProperty (graph π) ∧
      ¬ StronglyLocallyHomogeneousSpace (graph π) ∧
      (CountableDenseHomogeneousSpace (graph π) ↔ ¬SeparableSpace (graph π)) ∧
      AdmitsTopologicalGroupStructure (graph π) := by
  let Z := graph π
  have : Uncountable Z := (lift π).injective.uncountable
  have : TotallySeparatedSpace Z := by
    apply totallySeparatedSpace_iff_exists_isClopen.mpr
    intro x y hne
    obtain ⟨C, hc, hx, hy⟩ := exists_isClopen_of_totally_separated
      ((lift π).symm.injective.ne hne)
    exact ⟨(lift π).symm ⁻¹' C, hc.preimage (continuous_down π), hx, hy⟩
  have : HomogeneousSpace Z := ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), add_sub_cancel x y⟩⟩
  have ht : StronglyTwoHomogeneousSpace Z := stronglyTwoHomogeneous_of_totallySeparated
  have hp : TorsionHomeomorphismGroup Z := c.periodic
  have ha : AdmitsTopologicalGroupStructure Z :=
    PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
  have hd : ¬ PreconnectedSpace Z := fun _ ↦
    not_subsingleton Z subsingleton_of_preconnected_totallyDisconnected
  have hs : ¬ StronglyLocallyHomogeneousSpace Z := fun _ ↦
    c.not_zero slh_totallySeparated_zeroDimensional
  refine ⟨ht, hp, ?_, inferInstance, hd, c.not_metric, ?_, ?_, ?_, hs, ?_, ha⟩
  · intro _
    exact hn ((lift π).symm.surjective.compactSpace (continuous_down π))
  · exact fun _ ↦ _root_.not_countable (α := Z) homogeneous_countableHomeo_countable
  · exact fun _ ↦ hs (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)
  · exact fun _ ↦ not_subsingleton Z admitsGroup_hfpp_subsingleton
  · constructor
    · intro _ _
      have : DiscreteTopology Z := separable_t1_cdh_torsion_discrete
      exact hs discrete_slh
    · exact fun h ↦ ⟨fun D _ hc hd _ _ ↦ (h ⟨⟨D, hc, hd⟩⟩).elim⟩

end Graph

open TopologyByExample.PeriodicBooleanGroup

section

variable {bits : Type} [s : Setup bits]

private theorem pattern {π : X →+ VanMill.Plane} (h : Saturated phi π) :
    Pattern phi π where
  sat := h
  cylinder := cylinder
  basic _ _ hs := (eventually_all_finite hs).mpr fun j _ ↦
    ((continuous_apply j).comp emb.continuous).continuousAt.eventually
      ((isOpen_discrete _).mem_nhds (mem_singleton _))

private theorem many_coords : Uncountable J :=
  aleph0_lt_mk_iff.mp (size_J.symm ▸ large)

end

local instance : Module (ZMod 2) VanMill.Plane :=
  AddCommGroup.zmodModule fun x ↦ by rw [two_smul, VanMill.twice]

section

local instance : Setup (ℕ → Bool) :=
  ⟨inferInstance, Solutions.CompactAbelian.separableSpace_pi_of_injective id injective_id⟩

private def indexPlane : Index ≃ VanMill.Plane :=
  (Cardinal.eq.mp (by
    change #(ℕ → Bool) = #VanMill.Plane
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_bool, two_power_aleph0, VanMill.size_plane])).some

private def proj : X →+ VanMill.Plane :=
  (Finsupp.linearCombination F indexPlane).toAddMonoidHom.comp
    ⟨⟨fun x ↦ x.val.1, rfl⟩, fun _ _ ↦ rfl⟩

private theorem proj_sat : Saturated phi proj := by
  intro S hs z y
  let d := dPoint (Finsupp.single (indexPlane.symm y) 1)
  obtain ⟨r, hr⟩ := realize S (small_countable hs) (fun j ↦ z j - phi d j)
  refine ⟨rPoint r + d, fun j hj ↦ ?_, ?_⟩
  · change coord ((rPoint r).val + d.val) j = z j
    rw [map_add, Pi.add_apply]
    change phi (rPoint r) j + phi d j = _
    rw [hr hj, sub_add_cancel]
  · change Finsupp.linearCombination F indexPlane (0 + Finsupp.single (indexPlane.symm y) 1) = y
    rw [zero_add, Finsupp.linearCombination_single, one_smul, Equiv.apply_symm_apply]

/-- The nonseparable graph group realizes TBE-OP-6281. -/
public theorem op6281 : HomeomorphismProfile00001011101100111100000 := by
  have : Uncountable J := many_coords
  obtain ⟨ht, hp, hn, h₂, hd, hm, hu, ho, hf, hs, hc, hg⟩ := (pattern proj_sat).profile not_compact
  let Z : Type := graph (G := X) (Y := VanMill.Plane) proj
  refine ⟨Z, inferInstance, ht, hp, hn, h₂, hd, hm, hu, ho, hf, hs, hc.mpr ?_, hg⟩
  intro _
  have hs := (continuous_down (G := X) (Y := VanMill.Plane) proj)
  exact large_core (Equiv.surjective _ |>.denseRange.separableSpace hs)

assert_standard_axioms op6281

end

/-- Assign a prescribed value on one vector from each large set. -/
private theorem interpolate {V I : Type} [AddCommGroup V] [Module F V]
    (K : I → Set V) (b : I → VanMill.Plane) (hi : #I ≤ 𝔠) (hk : ∀ i, 𝔠 ≤ #(K i)) :
    ∃ l : V →ₗ[F] VanMill.Plane, ∀ i, ∃ v ∈ K i, l v = b i := by
  classical
  obtain ⟨ord, wf, ho⟩ := Cardinal.exists_ord_eq_type_lt I
  have small (i : I) : #((Iio i) →₀ F) < 𝔠 := by
    rcases finite_or_infinite (Iio i) with h | h
    · let := Fintype.ofFinite (Iio i)
      rw [mk_finsupp_of_fintype]
      exact (lt_aleph0_of_finite _).trans aleph0_lt_continuum
    · rw [mk_finsupp_of_infinite]
      exact max_lt ((mk_Iio_lt i ho).trans_le hi)
        ((lt_aleph0_of_finite _).trans aleph0_lt_continuum)
  have step (i : I) (u : Iio i → V) :
      ∃ v ∈ K i, v ∉ LinearMap.range (Finsupp.linearCombination F u) := by
    apply not_subset.mp
    intro h
    exact (small i).not_ge ((hk i).trans ((mk_le_mk_of_subset h).trans mk_range_le))
  choose a ha hn using step
  let next (i : I) (u : ∀ j, j < i → V) := a i (fun j ↦ u j.val j.property)
  let v : I → V := wellFounded_lt.fix next
  have eq (i : I) : v i = a i (fun j ↦ v j.val) := wellFounded_lt.fix_eq next i
  have hv : LinearIndependent F v := by
    by_contra hh
    obtain ⟨s, g, hg, i, hi, hne⟩ := not_linearIndependent_iff.mp hh
    let t := s.filter fun k ↦ g k ≠ 0
    obtain ⟨j, hj, hmax⟩ := t.exists_maximal ⟨i, Finset.mem_filter.mpr ⟨hi, hne⟩⟩
    obtain ⟨hj', hjg⟩ := Finset.mem_filter.mp hj
    let L := Finsupp.linearCombination F (fun k : Iio j ↦ v k.val)
    have hs : ∑ k ∈ s.erase j, g k • v k ∈ LinearMap.range L := by
      refine Submodule.sum_mem _ fun k hk ↦ ?_
      obtain ⟨hne', hk'⟩ := Finset.mem_erase.mp hk
      by_cases h : g k = 0
      · rw [h, zero_smul]
        exact Submodule.zero_mem _
      have hk'' : k < j := lt_of_not_ge fun hjk ↦
        hne' (le_antisymm (hmax (Finset.mem_filter.mpr ⟨hk', h⟩) hjk) hjk)
      exact ⟨Finsupp.single ⟨k, hk''⟩ (g k), Finsupp.linearCombination_single _ _ _⟩
    rw [← Finset.add_sum_erase s _ hj'] at hg
    have hm : g j • v j ∈ LinearMap.range L := by
      rw [eq_neg_of_add_eq_zero_left hg]
      exact Submodule.neg_mem _ hs
    have hm' : v j ∈ LinearMap.range L := by
      simpa [hjg] using (LinearMap.range L).smul_mem (g j)⁻¹ hm
    exact hn j (fun k ↦ v k.val) (eq j ▸ hm')
  obtain ⟨r, hr⟩ := (Finsupp.linearCombination F v).exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr hv)
  refine ⟨(Finsupp.linearCombination F b).comp r, fun i ↦ ⟨v i, eq i ▸ ha i _, ?_⟩⟩
  have hr' : r (v i) = Finsupp.single i 1 := by
    simpa using LinearMap.congr_fun hr (Finsupp.single i 1)
  simp [hr']

section

local instance : Setup ℕ := ⟨inferInstance, inferInstance⟩

private theorem small_card : κ = 𝔠 := by
  change 2 ^ #ℕ = 𝔠
  rw [mk_nat, two_power_aleph0]

private theorem many_realizations (S : Set J) (hs : S.Countable) (z : J → F) :
    𝔠 ≤ #({r : R | r ∈ cfg.H ∧ EqOn (coord (0, r)) z S} : Set R) := by
  classical
  have : Uncountable J := many_coords
  have : Infinite (Sᶜ : Set J) := by
    by_contra h
    have h' : (Sᶜ : Set J).Finite := Set.finite_coe_iff.mp (not_infinite_iff_finite.mp h)
    exact not_countable_univ (α := J) (by simpa using hs.union h'.countable)
  let a := Infinite.natEmbedding (Sᶜ : Set J)
  let i (n : ℕ) := (a n).val
  have hi : Injective i := fun _ _ h ↦ a.injective (Subtype.ext h)
  let T := {r : R | r ∈ cfg.H ∧ EqOn (coord (0, r)) z S}
  have surj : Surjective (fun r : T ↦ coord (0, r.val) ∘ i) := by
    intro b
    obtain ⟨r, hr⟩ := realize (S ∪ range i) (small_countable (hs.union (countable_range _)))
      (fun j ↦ if j ∈ S then z j else Function.extend i b 0 j)
    refine ⟨⟨r.val, r.property, fun j hj ↦ (hr (.inl hj)).trans (ite_eq_left hj)⟩, ?_⟩
    ext n
    change phi (rPoint r) (i n) = b n
    rw [hr (.inr (mem_range_self _))]
    dsimp only
    rw [ite_eq_right (show i n ∉ S from (a n).property)]
    exact hi.extend_apply _ _ _
  exact (size_bits.trans small_card).ge.trans (mk_le_of_surjective surj)

private theorem exists_projection :
    ∃ π : X →+ VanMill.Plane, Saturated phi π ∧ ∀ d, π (dPoint d) = 0 := by
  let Q := TopologyByExample.PeriodicBooleanGroup.Pattern × VanMill.Plane
  let S (q : Q) := range fun n ↦ (q.1 n).1
  let A (q : Q) := {r : R | r ∈ cfg.H ∧ EqOn (coord (0, r)) (code q.1) (S q)}
  have hq : #Q ≤ 𝔠 :=
    (prod_bound size_pat (VanMill.size_plane.trans small_card.symm).le).trans_eq small_card
  obtain ⟨l, hl⟩ := interpolate A Prod.snd hq
    (fun _ ↦ many_realizations _ (countable_range _) _)
  let π : X →+ VanMill.Plane := l.toAddMonoidHom.comp
    ⟨⟨fun x ↦ x.val.2, rfl⟩, fun _ _ ↦ rfl⟩
  refine ⟨π, ?_, fun d ↦ map_zero l⟩
  intro U hu z y
  obtain ⟨p, hp, he⟩ := encode U (small_countable hu) z
  obtain ⟨r, ⟨hr, hm⟩, hv⟩ := hl (p, y)
  exact ⟨rPoint ⟨r, hr⟩, fun j hj ↦ (hm (hp hj)).trans (he j hj), hv⟩

private theorem add_cont {A : Type} [TopologicalSpace A] [AddCommGroup A]
    [IsTopologicalAddGroup A] (a p : A) : Tendsto (fun z ↦ a + z) (𝓝 (p - a)) (𝓝 p) := by
  simpa using (Homeomorph.addLeft a).continuous.tendsto (p - a)

private theorem separable_graph {π : X →+ VanMill.Plane} (h : Saturated phi π)
    (hd : ∀ d, π (dPoint d) = 0) :
    SeparableSpace (graph (G := X) (Y := VanMill.Plane) π) := by
  obtain ⟨y, hy⟩ := exists_dense_seq VanMill.Plane
  choose x _ hx using fun n ↦ h ∅ countable_empty (phi 0) (y n)
  let e := lift (G := X) (Y := VanMill.Plane) π
  let f (a : ℕ × D) := e (x a.1 + dPoint a.2)
  refine ⟨⟨range f, countable_range _, ?_⟩⟩
  intro a
  obtain ⟨p, rfl⟩ := e.surjective a
  refine mem_closure_iff.mpr fun C ho hc ↦ ?_
  obtain ⟨S, V, hs, hv, hh⟩ := (pattern h).open_box ho hc
  obtain ⟨_, hn, n, rfl⟩ := mem_closure_iff_nhds.mp (hy (π p)) V hv
  have ht : ∀ᶠ z in 𝓝 (p - x n), EqOn (phi (x n + z)) (phi p) S := by
    have ht : Tendsto (fun z ↦ x n + z) (𝓝 (p - x n)) (𝓝 p) := by
      exact add_cont (A := X) (x n) p
    exact ht.eventually ((pattern h).basic p S hs)
  obtain ⟨_, hd', d, rfl⟩ := mem_closure_iff_nhds.mp (dense_d (p - x n)) _ ht
  refine ⟨f (n, d), hh _ hd' ?_, mem_range_self _⟩
  rwa [map_add, hx, hd, add_zero]

/-- A graph with countably many dense translates of its core realizes TBE-OP-6272. -/
public theorem op6272 : HomeomorphismProfile00001011101100011100000 := by
  have : Uncountable J := many_coords
  obtain ⟨π, h, hd⟩ := exists_projection
  obtain ⟨ht, hp, hn, h₂, hd', hm, hu, ho, hf, hs, hc, hg⟩ := (pattern h).profile not_compact
  let Z : Type := graph (G := X) (Y := VanMill.Plane) π
  exact ⟨Z, inferInstance, ht, hp, hn, h₂, hd', hm, hu, ho, hf, hs,
    fun hcd ↦ hc.mp hcd (separable_graph h hd), hg⟩

assert_standard_axioms op6272

end

end TopologyByExample.OpenProblems.Resolved.PeriodicBooleanGraph
