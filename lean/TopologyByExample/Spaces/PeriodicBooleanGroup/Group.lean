/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Algebra.Group.Defs
public import TopologyByExample.Spaces.PeriodicBooleanGroup.Matrix
import all TopologyByExample.Spaces.PeriodicBooleanGroup.Matrix
import TopologyByExample.Spaces.PeriodicBooleanGroup.Diagonal
import TopologyByExample.Spaces.PeriodicBooleanGroup.Holes
import TopologyByExample.Spaces.PeriodicBooleanGroup.Refine
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.CompactOpenTranslates
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismQuestions
import TopologyByExample.Theorems.TinyBundle055
import TopologyByExample.Theorems.TinyBundle063
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.CountableLocalOrder
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.TorsionLocalOrbits
import Mathlib.Topology.Instances.ZMod
import Mathlib.Algebra.Module.ZMod
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Dynamics.PeriodicPts.Lemmas

/-!
# A Boolean group with periodic homeomorphisms

A matrix over the two-element field supplies a dense subgroup of infinite cardinality
`μ ≤ 𝔠`, arbitrary coordinate patterns on at most `μ` indices, and continuous scalar functions
interpolating on a sequence in each infinite subset. Van Mill's diagonal
lemma bounds the range of the displacement of a homeomorphism, and the
interpolation property turns that bound into finiteness. For a core of the size of the continuum the
group is not separable, and this group is the type `PeriodicBooleanGroup.Space`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Cardinal Filter Topology TopologicalSpace Function Module

namespace TopologyByExample.PeriodicBooleanGroup

section

variable {bits : Type} [s : Setup bits]

private def core (d : D) : K := (d, 0)

/-- Decode an extension from its values on the dense core, then project to the second
summand. This also assigns a value when the extension does not exist. -/
private def decode (u : D → K) (r : R) : R :=
  (limUnder (comap core (𝓝 ((0, r) : K))) u).2

omit s in
private theorem twice {V : Type} [AddCommGroup V] [Module F V] (x : V) : x + x = 0 := by
  simpa only [add_smul, one_smul, zero_smul] using
    (congrArg (fun a : F ↦ a • x) (show (1 : F) + 1 = 0 by decide))

private structure GroupData where
  H : AddSubgroup R
  proper : H ≠ ⊤
  patterns : ∀ U : Set J, #U ≤ #Index → ∀ z : J → F, ∃ r ∈ H, ∀ j ∈ U, M.col j r = z j
  small : ∀ u : D → K, (∀ r ∈ H, decode u r ∈ H) →
    ∃ A : Set R, #A < κ ∧ ∀ r : R, decode u r ∈ A ∨ decode u r + r ∈ A

private theorem group_exists : Nonempty GroupData := by
  have hcode : #(D → K) ≤ κ := by
    rw [mk_arrow, lift_id, lift_id, size_K, size_D, core_power]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp ((prod_bound size_pat hcode).trans_eq size_J.symm)
  let u := invFun e
  have he (p : Pattern) (f : D → K) : u (e (p, f)) = (p, f) := leftInverse_invFun e.injective _
  let Y := fun p : Pattern ↦ {r : R | ∀ n, M.col (p n).1 r = code p (p n).1}
  obtain ⟨H, hne, hp, hs⟩ := VanMill.General.diagonal large (fun x : R ↦ twice x) size_J
    (fun j ↦ decode (u j).2) (fun j ↦ Y (u j).1) (fun j ↦ M.rows _)
  refine ⟨⟨H, hne, ?_, ?_⟩⟩
  · intro U hu z
    obtain ⟨p, hmem, heq⟩ := encode U hu z
    have hr := hp (e (p, 0))
    rw [he] at hr
    obtain ⟨⟨r, hr, hm⟩⟩ := mk_ne_zero_iff.mp (hr.trans_ne
      (aleph0_pos.trans large).ne')
    refine ⟨r, hm, fun j hj ↦ ?_⟩
    obtain ⟨n, rfl⟩ := hmem hj
    exact (hr n).trans (heq _ hj)
  · intro f hf
    let p : Pattern := fun _ ↦ (Classical.arbitrary J, 0)
    have ht := hs (e (p, f))
    rw [he] at ht
    exact ht.resolve_left fun ⟨r, hr, hn⟩ ↦ hn (hf r hr)

private def cfg : GroupData := group_exists.some

/-- The group as a subspace of the sum of the core and the second summand. -/
public def carrier : Submodule F K :=
  (AddSubgroup.toZModSubmodule 2 cfg.H).comap (LinearMap.snd F D R)

/-- The Boolean group with the topology induced by the coordinates. -/
public abbrev X := ↥carrier

/-- The element of the group given by an element of the core. -/
public def dPoint (d : D) : X := ⟨core d, cfg.H.zero_mem⟩

private def rPoint (r : cfg.H) : X := ⟨(0, r.val), r.property⟩

private def phi : X → J → F := coord ∘ Subtype.val

private theorem emb : IsEmbedding phi := coord_emb.comp IsEmbedding.subtypeVal

private theorem cylinder {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ I : Set J, I.Finite ∧ ∀ y : X, EqOn (phi y) (phi x) I → y ∈ U := by
  rw [emb.isInducing.nhds_eq_comap, mem_comap] at hu
  obtain ⟨V, hv, hs⟩ := hu
  rw [nhds_pi, Filter.mem_pi] at hv
  obtain ⟨I, hI, t, ht, h⟩ := hv
  exact ⟨I, hI, fun y he ↦ hs (h fun j hj ↦ (he hj).symm ▸ mem_of_mem_nhds (ht j))⟩

private theorem dense_d : DenseRange dPoint := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨I, hi, hs⟩ := cylinder (hu.mem_nhds hx)
  obtain ⟨d, hd⟩ := dense_core I hi (phi x)
  exact ⟨dPoint d, hs _ (fun j hj ↦ by simpa [phi, coord_apply, dPoint, core] using hd j hj),
    mem_range_self _⟩

private theorem realize (U : Set J) (hu : #U ≤ #Index) (z : J → F) :
    ∃ r : cfg.H, EqOn (phi (rPoint r)) z U := by
  obtain ⟨r, hr, he⟩ := cfg.patterns U hu z
  exact ⟨⟨r, hr⟩, fun j hj ↦ by simpa [phi, coord_apply, rPoint] using he j hj⟩

private theorem dense_r : DenseRange rPoint := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨I, hi, hs⟩ := cylinder (hu.mem_nhds hx)
  obtain ⟨r, hr⟩ := realize I (small_countable hi.countable) (phi x)
  exact ⟨rPoint r, hs _ hr, mem_range_self _⟩

/-- Following finite approximations to a target point, take a cluster point in the ambient
cube. Matching the coordinates of the corresponding basic neighbourhoods suffices. -/
private theorem surjective_bits (f : X → Index → F) (hc : Continuous f) (hd : DenseRange f) :
    Surjective (f ∘ rPoint) := by
  classical
  intro z
  let U (n : Finset Index) := ⋂ i ∈ n, {y : Index → F | y i = z i}
  have ho (n) : IsOpen (U n) := n.finite_toSet.isOpen_biInter fun i _ ↦
    (isOpen_discrete ({z i} : Set F)).preimage (continuous_apply (A := fun _ : Index ↦ F) i)
  have localTest (n : Finset Index) :
      ∃ (x : X) (I : Set J), I.Finite ∧ ∀ y, EqOn (phi y) (phi x) I → f y ∈ U n := by
    obtain ⟨_, hx, x, rfl⟩ := (show Dense (range f) from hd).inter_open_nonempty _
      (ho n) ⟨z, mem_iInter₂.mpr (fun _ _ ↦ rfl)⟩
    exact ⟨x, cylinder (hc.continuousAt ((ho n).mem_nhds hx))⟩
  choose x I hi hs using localTest
  let W := ⋃ n, I n
  have hw : #W ≤ #Index := union_bound (mk_finset_of_infinite _).le fun n ↦
    small_countable (hi n).countable
  obtain ⟨p, hp⟩ : ∃ p, MapClusterPt p atTop (phi ∘ x) :=
    exists_clusterPt_of_compactSpace _
  obtain ⟨r, hr⟩ := realize W hw p
  refine ⟨r, funext fun i ↦ ?_⟩
  have hu : ∀ᶠ y in 𝓝 (rPoint r), f y i = f (rPoint r) i :=
    ((continuous_apply i).comp hc).continuousAt.eventually
      ((isOpen_discrete _).mem_nhds (mem_singleton _))
  obtain ⟨V, hv, hv'⟩ := cylinder hu
  have ht : ∀ᶠ y in 𝓝 p, ∀ j ∈ V, y j = p j :=
    (eventually_all_finite hv).mpr fun j _ ↦ (continuous_apply j).continuousAt.eventually
      ((isOpen_discrete _).mem_nhds (mem_singleton _))
  obtain ⟨n, hpn, hin⟩ :=
    ((hp.frequently ht).and_eventually (eventually_ge_atTop ({i} : Finset Index))).exists
  obtain ⟨a, ha⟩ := realize (I n ∪ V) (small_countable ((hi n).countable.union hv.countable))
    fun j ↦ if j ∈ I n then phi (x n) j else phi (rPoint r) j
  have ha₁ : EqOn (phi (rPoint a)) (phi (x n)) (I n) := fun j hj ↦
    (ha (.inl hj)).trans (ite_eq_left hj)
  have ha₂ : EqOn (phi (rPoint a)) (phi (rPoint r)) V := by
    intro j hj
    rw [ha (.inr hj)]
    dsimp only
    split
    next h => exact (hpn j hj).trans (hr (mem_iUnion.mpr ⟨n, h⟩)).symm
    next => rfl
  exact (show f (rPoint a) i = f (rPoint r) i from hv' _ ha₂).symm.trans
    (mem_iInter₂.mp (hs n _ ha₁) i (hin (Finset.mem_singleton_self i)))

/-- An infinite image contains an interpolating sequence. The coordinate functions of
a dense sequence in the core cube then give a continuous map onto that cube. -/
private theorem finite_range (g : X → K) (hc : Continuous g) (hs : #↥(range (g ∘ rPoint)) < κ) :
    (range g).Finite := by
  by_contra hinf
  obtain ⟨u, hu, hi⟩ := interpolation hinf
  let d := denseSeq (Index → F)
  choose f hf he using fun i ↦ hi fun n ↦ d n i
  let a (y : K) (i : Index) := f i y
  have hd : DenseRange (a ∘ g) := by
    refine (show Dense (range d) from denseRange_denseSeq _).mono ?_
    rintro _ ⟨n, rfl⟩
    obtain ⟨x, hx⟩ := hu n
    exact ⟨x, funext fun i ↦ by simp [a, hx, he]⟩
  have ht := surjective_bits _ ((continuous_pi hf).comp hc) hd
  have hm : Surjective (fun x : range (g ∘ rPoint) ↦ a x.val) := fun y ↦ by
    obtain ⟨r, hr⟩ := ht y
    exact ⟨⟨_, mem_range_self r⟩, hr⟩
  exact hs.not_ge (size_bits.ge.trans (mk_le_of_surjective hm))

private theorem finite_displacement (e : X ≃ₜ X) :
    (range (fun x ↦ e x - x)).Finite := by
  let f (x : X) := (e x).val
  have hf : Continuous f := continuous_subtypeVal.comp e.continuous
  let u := f ∘ dPoint
  have he (r : cfg.H) : decode u r.val = (f (rPoint r)).2 := by
    let L := comap core (𝓝 ((0, r.val) : K))
    have hL : L = comap dPoint (𝓝 (rPoint r)) := by
      rw [IsEmbedding.subtypeVal.isInducing.nhds_eq_comap, comap_comap]
      rfl
    have : NeBot L := by
      rw [hL]
      apply comap_neBot
      intro U hu
      obtain ⟨_, hx, a, rfl⟩ := mem_closure_iff_nhds.mp (dense_d (rPoint r)) U hu
      exact ⟨a, hx⟩
    have h : Tendsto u L (𝓝 (f (rPoint r))) := by
      rw [hL]
      exact (hf.tendsto _).comp tendsto_comap
    exact congrArg Prod.snd h.limUnder_eq
  have hm (r : R) (hr : r ∈ cfg.H) : decode u r ∈ cfg.H := by
    rw [he ⟨r, hr⟩]
    exact (e (rPoint ⟨r, hr⟩)).property
  obtain ⟨A, ha, h⟩ := cfg.small u hm
  let U := {r : cfg.H | decode u r.val ∈ A}
  have small : #U < κ := by
    let v : U → D × A := fun r ↦ ((f (rPoint r.val)).1, ⟨_, r.property⟩)
    have hi : Injective v := by
      intro r s h
      have hs : f (rPoint r.val) = f (rPoint s.val) :=
        Prod.ext (congrArg (fun y : D × A ↦ y.1) h)
          (((he r.val).symm.trans (congrArg (fun y ↦ y.2.val) h)).trans (he s.val))
      exact Subtype.ext (Subtype.ext (congrArg (fun y : X ↦ y.val.2)
        (e.injective (Subtype.ext hs))))
    refine (mk_le_of_injective hi).trans_lt ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt large.le core_lt ha
  let g (x : X) := f x - x.val
  have hg : Continuous g := hf.sub continuous_subtypeVal
  have bound : #↥(range (g ∘ rPoint)) < κ := by
    have hs : range (g ∘ rPoint) ⊆ (g ∘ rPoint) '' U ∪ (Set.univ ×ˢ A) := by
      rintro _ ⟨r, rfl⟩
      rcases h r.val with hr | hr
      · exact .inl (mem_image_of_mem _ hr)
      · right
        refine ⟨trivial, ?_⟩
        change (f (rPoint r)).2 - r.val ∈ A
        rw [← he, sub_eq_add_neg, neg_eq_of_add_eq_zero_right (twice r.val)]
        exact hr
    refine (mk_le_mk_of_subset hs).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt large.le (mk_image_le.trans_lt small) ?_))
    rw [mk_setProd, mk_univ]
    exact mul_lt_of_lt large.le core_lt ha
  have hk := finite_range g hg bound
  exact (hk.preimage (f := Subtype.val) Subtype.val_injective.injOn).subset
    (range_subset_iff.mpr fun x ↦ mem_range_self x)

private instance torsion : TorsionHomeomorphismGroup X where
  out e := by
    let H := Submodule.span F (range (fun x ↦ e x - x))
    let : Fintype H := ((finite_displacement e).submoduleSpan F).fintype
    refine ⟨(Fintype.card H).factorial, Nat.factorial_pos _, ?_⟩
    funext x
    have hm (y : H) : e (x + y.val) - x ∈ H := by
      have h : e (x + y.val) - (x + y.val) ∈ H :=
        Submodule.subset_span (mem_range_self _)
      convert H.add_mem h y.property using 1
      abel
    let f : H → H := fun y ↦ ⟨_, hm y⟩
    have hi : Injective f := fun y z h ↦
      Subtype.ext (add_left_cancel (e.injective (sub_left_inj.mp (congrArg Subtype.val h))))
    have hc (n : ℕ) : e^[n] x = x + (f^[n] 0).val := by
      induction n with
      | zero => simp
      | succ n ih =>
        rw [iterate_succ_apply', iterate_succ_apply', ih]
        exact (add_sub_cancel x (e (x + (f^[n] 0).val))).symm
    rw [hc, injective_iff_iterate_factorial_card_eq_id.mp hi]
    simp

open HomeoGroups

private instance : Uncountable X := by
  obtain ⟨j⟩ := (Cardinal.le_def _ _).mp ((Cardinal.cantor (#Index)).le.trans_eq size_J.symm)
  have hs : Surjective (fun x : X ↦ phi x ∘ j) := by
    intro b
    obtain ⟨r, hr⟩ := realize (range j) mk_range_le (Function.extend j b 0)
    exact ⟨rPoint r, funext fun n ↦
      (hr (mem_range_self n)).trans (j.injective.extend_apply b 0 n)⟩
  exact aleph0_lt_mk_iff.mp (large.trans_le (size_bits.ge.trans (mk_le_of_surjective hs)))
private instance [Countable Index] : SeparableSpace X := ⟨range dPoint, countable_range _, dense_d⟩

private instance : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_
  intro x U hx hu
  obtain ⟨I, hi, hs⟩ := cylinder (hu.mem_nhds hx)
  exact ⟨⋂ j ∈ I, {y : X | phi y j = phi x j},
    hi.isClopen_biInter (f := fun j ↦ {y : X | phi y j = phi x j}) (by
      intro j _
      exact (isClopen_discrete ({phi x j} : Set F)).preimage
        ((continuous_apply j).comp emb.continuous)),
    mem_iInter₂.mpr fun _ _ ↦ rfl, fun y hy ↦ hs y (fun _ hj ↦ mem_iInter₂.mp hy _ hj)⟩

private instance : AdmitsTopologicalGroupStructure X :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

private instance : HomogeneousSpace X where
  out x y := ⟨Homeomorph.addRight (y - x), add_sub_cancel x y⟩

private instance : StronglyTwoHomogeneousSpace X := stronglyTwoHomogeneous_of_totallySeparated

private instance : OpenOrbitsSpace X := homogeneous_openOrbits
private instance : StronglyLocallyHomogeneousSpace X := openOrbits_zeroDimensional_slh

private theorem not_compact : ¬ CompactSpace X := by
  intro h
  have hc : IsClosed (carrier : Set K) := (isCompact_iff_compactSpace.mpr h).isClosed
  apply cfg.proper
  apply top_unique
  intro r _
  have hh : (0, r) ∈ closure (carrier : Set K) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    rw [coord_emb.isInducing.nhds_eq_comap, mem_comap] at hu
    obtain ⟨V, hv, hs⟩ := hu
    rw [nhds_pi, Filter.mem_pi] at hv
    obtain ⟨I, hi, t, ht, ht'⟩ := hv
    obtain ⟨d, hd⟩ := dense_core I hi (coord (0, r))
    refine ⟨core d, hs (ht' fun j hj ↦ ?_), cfg.H.zero_mem⟩
    simpa [core, coord_apply, hd j hj] using mem_of_mem_nhds (ht j)
  rw [hc.closure_eq] at hh
  exact hh

private theorem not_metric : ¬ MetrizableSpace X := by
  intro _
  have : Finite X := finite_of_firstCountable_slh_torsion
  exact _root_.not_finite X

private theorem not_cdh [SeparableSpace X] : ¬ CountableDenseHomogeneousSpace X := by
  intro _
  have : DiscreteTopology X := separable_t1_cdh_torsion_discrete
  have : Finite X := discrete_torsionHomeo_finite
  exact _root_.not_finite X

private theorem not_connected : ¬ PreconnectedSpace X := by
  intro _
  have : Subsingleton X := subsingleton_of_preconnected_totallyDisconnected
  exact not_compact inferInstance

private theorem not_countable : ¬ CountableHomeomorphismGroup X :=
  fun _ ↦ _root_.not_countable (α := X) homogeneous_countableHomeo_countable

private theorem not_hfpp : ¬ HomeomorphismFixedPointProperty X := by
  intro _
  have : Subsingleton X := admitsGroup_hfpp_subsingleton
  exact not_compact inferInstance

private theorem not_cog : ¬ CompactOpenHomeoGroup X :=
  fun _ ↦ not_compact
    (compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup not_connected)

private theorem inf : ¬Finite X := not_finite_iff_infinite.mpr inferInstance

private theorem crowded : ¬HasIsolatedPoint X := by
  intro _
  have : DiscreteTopology X := PolishSpaces.homogeneous_hasIsolatedPoint_discrete
  exact inf discrete_torsionHomeo_finite

private theorem not_abelian : ¬AbelianHomeomorphismGroup X := by
  intro _
  have : DiscreteTopology X := stronglyTwoHomogeneous_abelian_t0_discrete
  exact inf discrete_torsionHomeo_finite

private theorem sum_profile (Y : Type) [TopologicalSpace Y] [Finite Y] [Nonempty Y]
    [DiscreteTopology Y] {P Q : Prop} (h : P) (q : Q) :
    T1Space (X ⊕ Y) ∧ T2Space (X ⊕ Y) ∧ ¬CompactSpace (X ⊕ Y) ∧ ¬MetrizableSpace (X ⊕ Y) ∧
      ¬CountableHomeomorphismGroup (X ⊕ Y) ∧ ¬AbelianHomeomorphismGroup (X ⊕ Y) ∧
      TorsionHomeomorphismGroup (X ⊕ Y) ∧ ¬CompactOpenHomeoGroup (X ⊕ Y) ∧
      ¬HomogeneousSpace (X ⊕ Y) ∧ FinitelyManyOrbitsSpace (X ⊕ Y) ∧ OpenOrbitsSpace (X ⊕ Y) ∧
      P ∧ StronglyLocallyHomogeneousSpace (X ⊕ Y) ∧ Q := by
  have : FiniteHomeomorphismGroup Y := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Y := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : StronglyLocallyHomogeneousSpace Y := discrete_slh
  have inv := sum_preserves_inl_of_noIso_discrete (Y := Y) crowded
  have ht : TorsionHomeomorphismGroup (X ⊕ Y) := sum_torsion_of_inv inv
  have hs : StronglyLocallyHomogeneousSpace (X ⊕ Y) := sum_slh
  refine ⟨inferInstance, inferInstance, fun hc ↦ not_compact (compactSpace_sum_iff.mp hc).1,
    fun hm ↦ not_metric (metrizableSpace_sum_iff.mp hm).1,
    fun _ ↦ not_countable (sum_countableHomeo_reflects (Y := Y)).1,
    fun _ ↦ not_abelian (sum_abelian_reflects (Y := Y)).1, ht,
    fun _ ↦ not_cog (sum_compactOpenHomeoGroup_reflects_left (Y := Y)),
    sum_not_homogeneous_of_inv inv, finitelyManyOrbits_of_slh_torsion, slh_openOrbits, h, hs, q⟩

private theorem puncture (Y : Set X) (hy : ∀ r, rPoint r ∈ Y)
    (hf : Yᶜ.Finite) (hn : Yᶜ.Nonempty) : PeriodicBooleanHoles.Profile Y := by
  have hc : PeriodicBooleanHoles.Cube Y phi := by
    refine ⟨fun {_ _} ↦ cylinder, ?_, ?_⟩
    · intro x S hs
      have h : ∀ᶠ y in 𝓝 x, ∀ j ∈ S, phi y j = phi x j :=
        (eventually_all_finite hs).mpr fun j _ ↦
          ((continuous_apply j).comp emb.continuous).continuousAt.eventually
            ((isOpen_discrete _).mem_nhds (mem_singleton _))
      exact h.mono fun _ he j hj ↦ he j hj
    · intro S hs z
      obtain ⟨r, hr⟩ := realize S (small_countable hs) z
      exact ⟨rPoint r, hy r, hr⟩
  exact PeriodicBooleanHoles.profile hc hf hn (fun x ↦ twice x) not_compact finite_displacement

/-- Remove one or two nonzero points of the core. The other summand continues
to realize all countable coordinate patterns. -/
private theorem holes : ∃ p q : X, p ≠ q ∧ PeriodicBooleanHoles.Profile ({p}ᶜ : Set X) ∧
    PeriodicBooleanHoles.Profile ({p, q}ᶜ : Set X) := by
  have : Infinite D := aleph0_le_mk_iff.mp (size_D.ge.trans' (aleph0_le_mk Index))
  obtain ⟨d, hd⟩ := exists_ne (0 : D)
  obtain ⟨e, he⟩ := (finite_singleton (0 : D)).insert d |>.exists_notMem
  have hed : e ≠ d := fun h ↦ he (.inl h)
  have he0 : e ≠ 0 := fun h ↦ he (.inr h)
  have ne (u : D) (hu : u ≠ 0) (r : cfg.H) : rPoint r ≠ dPoint u :=
    fun h ↦ hu (congrArg (fun x : X ↦ x.val.1) h.symm)
  refine ⟨dPoint d, dPoint e, fun h ↦ hed (congrArg (fun x : X ↦ x.val.1) h.symm),
    puncture _ (ne d hd) (by simp) (by simp), puncture _ ?_ (by simp) (by simp)⟩
  exact fun r h ↦ h.elim (ne d hd r) (ne e he0 r)

/-- Delete subsets of finitely many fibres of the projection to the core.
The core itself remains dense, and each deleted fibre was dense before refinement. -/
private def frame {Y : Set X} (ho : IsOpen Y) (h : PeriodicBooleanHoles.Profile Y) :
    PeriodicBooleanRefine.Frame Y D where
  π y := y.val.val.1
  core := Subtype.val ⁻¹' range dPoint
  avoid U hu hn E he := by
    let V := Subtype.val '' U
    have hv : IsOpen V := ho.isOpenMap_subtypeVal U hu
    have ha : (V \ dPoint '' E).Nonempty := by
      by_contra hem
      have hs : V ⊆ dPoint '' E := fun x hx ↦ by_contra fun hh ↦ hem ⟨x, hx, hh⟩
      obtain ⟨x, _, hx⟩ := exists_isOpen_singleton_of_isOpen_finite
        ((he.image _).subset hs) (hn.image _) hv
      exact crowded ⟨x, hx⟩
    obtain ⟨x, ⟨⟨y, hy, rfl⟩, hx⟩, d, hd⟩ :=
      (show Dense (range dPoint) from dense_d).inter_open_nonempty _
        (hv.sdiff (he.image dPoint).isClosed) ha
    refine ⟨y, hy, ⟨d, hd⟩, fun he' ↦ hx ⟨d, ?_, hd⟩⟩
    exact (show d = y.val.val.1 from congrArg (fun a : X ↦ a.val.1) hd).symm ▸ he'
  fibre := by
    intro y
    refine mem_closure_iff.mpr fun U hu hy ↦ ?_
    obtain ⟨_, ⟨z, hz, rfl⟩, r, hr⟩ :=
      (show Dense (range rPoint) from dense_r).inter_open_nonempty _
        (ho.isOpenMap_subtypeVal U hu) ⟨y.val, mem_image_of_mem _ hy⟩
    exact ⟨z, hz, congrArg (fun a : X ↦ a.val.1) hr.symm⟩
  disp e := by
    refine ((h.disp e).image (fun x : X ↦ x.val.1)).subset ?_
    exact range_subset_iff.mpr fun y ↦ ⟨_, mem_range_self y, rfl⟩

private theorem refined {Y : Set X} (ho : IsOpen Y) (h : PeriodicBooleanHoles.Profile Y) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), StronglyTwoHomogeneousSpace Z ∧
      TorsionHomeomorphismGroup Z ∧ ¬CompactSpace Z ∧ T2Space Z ∧ ¬PreconnectedSpace Z ∧
      ¬MetrizableSpace Z ∧ ¬CountableHomeomorphismGroup Z ∧ ¬CompactOpenHomeoGroup Z ∧
      (HomeomorphismFixedPointProperty Z ↔ HomeomorphismFixedPointProperty Y) ∧
      ¬StronglyLocallyHomogeneousSpace Z ∧
      (Countable Index → ¬CountableDenseHomogeneousSpace Z) ∧
      (¬SeparableSpace X → CountableDenseHomogeneousSpace Z) ∧
      ¬AdmitsTopologicalGroupStructure Z := by
  have : Uncountable Y := h.large
  have : TorsionHomeomorphismGroup Y := h.periodic
  have : StronglyTwoHomogeneousSpace Y := h.two
  have : BihomogeneousSpace Y := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace Y := PolishSpaces.bihomogeneous_homogeneous
  have : ZeroDimensionalSpace Y := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, hncdh, hcdh, ha⟩ :=
    PeriodicBooleanRefine.profile (frame ho h)
  refine ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, ?_, ?_, ha⟩
  · intro _
    exact hncdh ((countable_range dPoint).preimage Subtype.val_injective)
  · intro hns
    apply hcdh
    intro _
    have : CountableDenseHomogeneousSpace Y := h.cdh.mpr hns
    have : DiscreteTopology Y := separable_t1_cdh_torsion_discrete
    have : Finite Y := discrete_torsionHomeo_finite
    exact _root_.not_finite Y

private theorem not_separable (hi : #Index = 𝔠) : ¬SeparableSpace X := by
  classical
  intro _
  let d := denseSeq X
  let f (j : J) (n : ℕ) := phi (d n) j
  have hf : Injective f := by
    intro j k he
    have he' := (denseRange_denseSeq X).equalizer ((continuous_apply j).comp emb.continuous)
      ((continuous_apply k).comp emb.continuous) he
    by_contra hn
    let z : J → F := Function.update 0 j 1
    obtain ⟨r, hr⟩ := realize {j, k} (small_countable ((countable_singleton k).insert j)) z
    have ha : z j = z k := (hr (mem_insert _ _)).symm.trans
      ((congrFun he' (rPoint r)).trans (hr (mem_insert_of_mem _ (mem_singleton _))))
    simp [z, Ne.symm hn] at ha
  have h := mk_le_of_injective hf
  rw [size_J, mk_arrow, lift_id, lift_id, mk_nat, size_F, two_power_aleph0, ← hi] at h
  exact (Cardinal.cantor _).not_ge h

end

private theorem continuumSetup : Setup (ℕ → Bool) :=
  ⟨inferInstance,
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective id injective_id⟩

attribute [local instance] continuumSetup

private theorem large_core : ¬SeparableSpace (X (bits := ℕ → Bool)) :=
  not_separable (by
    change #(ℕ → Bool) = 𝔠
    rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0])

/-- A nonseparable Boolean topological group whose homeomorphisms have finite order. -/
public def Space : Type := X (bits := ℕ → Bool)

namespace Space

/-- The topology of pointwise convergence of the coordinates. -/
@[no_expose] public instance : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (X (bits := ℕ → Bool)))

/-- Addition of elements. -/
@[no_expose] public instance : AddCommGroup Space :=
  inferInstanceAs (AddCommGroup (X (bits := ℕ → Bool)))

/-- Addition and negation are continuous. -/
public instance : IsTopologicalAddGroup Space :=
  inferInstanceAs (IsTopologicalAddGroup (X (bits := ℕ → Bool)))

/-- Distinct points have disjoint neighbourhoods. -/
public instance t2Space : T2Space Space := inferInstanceAs (T2Space (X (bits := ℕ → Bool)))

/-- The space is infinite. -/
public instance infinite : Infinite Space := inferInstanceAs (Infinite (X (bits := ℕ → Bool)))

/-- The coordinates take two values, so the topology has a base of clopen sets. -/
public instance zeroDimensionalSpace : ZeroDimensionalSpace Space :=
  inferInstanceAs (ZeroDimensionalSpace (X (bits := ℕ → Bool)))

/-- The topology comes from a topological group. -/
public instance admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Space :=
  inferInstanceAs (AdmitsTopologicalGroupStructure (X (bits := ℕ → Bool)))

/-- Every homeomorphism has finite order, since its displacement has finite range. -/
public instance torsionHomeomorphismGroup : TorsionHomeomorphismGroup Space :=
  inferInstanceAs (TorsionHomeomorphismGroup (X (bits := ℕ → Bool)))

/-- Clopen sets separate points, so translations can be combined to move two points. -/
public instance stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace Space :=
  inferInstanceAs (StronglyTwoHomogeneousSpace (X (bits := ℕ → Bool)))

/-- Translations and clopen sets give homeomorphisms supported in small sets. -/
public instance stronglyLocallyHomogeneousSpace : StronglyLocallyHomogeneousSpace Space :=
  inferInstanceAs (StronglyLocallyHomogeneousSpace (X (bits := ℕ → Bool)))

/-- The group is a proper dense subgroup of a larger group. -/
public theorem not_compactSpace : ¬CompactSpace Space := not_compact (bits := ℕ → Bool)

/-- The space has nontrivial clopen sets. -/
public theorem not_preconnectedSpace : ¬PreconnectedSpace Space :=
  not_connected (bits := ℕ → Bool)

/-- The core has too many coordinates to be determined on a countable set. -/
public theorem not_separableSpace : ¬SeparableSpace Space := large_core

/-- The group of homeomorphisms is not a topological group in the compact-open topology. -/
public theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Space :=
  not_cog (bits := ℕ → Bool)

end Space

end TopologyByExample.PeriodicBooleanGroup
