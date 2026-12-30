/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Theorems.PolishPathOpen
import TopologyByExample.Theorems.ClosedEquivalence
import TopologyByExample.Theorems.Banach.HomeomorphismGroup
public import Mathlib.Topology.FiberBundle.Trivialization
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Topology.Covering.Basic
import TopologyByExample.Theorems.TorusTrick.Seams
import TopologyByExample.Theorems.TorusTrick.Compactification
import TopologyByExample.Theorems.AnnularExtension.Holes
import TauCetiPlane.AlgebraicTopology.Singular.InvarianceOfDomain
import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.Tactic
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Homogeneous continua with manifold neighbourhood components

The homogeneous continuum admits local charts that are products of a Euclidean ball with a
compact zero-dimensional transversal. Effros openness gives finite clopen partitions of the
transversals that agree under changes of chart. To turn a choice of transverse labels into
actual fibres, we glue compact families of disjoint slices. At each step the old identification
of plaques has to be extended over a new box.

We prove the required Euclidean extension theorem by induction over cubical cells. For a cell
already fixed near its boundary, the torus trick in the normal coordinates leaves the axial
coordinates unchanged. The fixed collars allow the holes to be filled as separated cubes.
The passage to zero-dimensional parameters uses selection in a space of pairs of maps and
their inverses.

The quotient by the resulting relation is a compact manifold. Given a small homeomorphism,
move a point by it and project back to the original fibre in a local chart. These pairs
generate a relation invariant under changing the base point within a chart. The quotients
associated with shrinking identity neighbourhoods are the desired covering spaces.

The local product, invariant partition and bundle arguments adapt earlier work by Codex
under the same direction. The handle proof adapts the periodic grid and lifting arguments
in TorusTrick.Grid, Uniform, Lift and Exterior, written by Codex working under the direction
of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace Filter Relation

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1638

attribute [local instance] Banach.homeomorphTopology

variable {X M T ι : Type} [TopologicalSpace X] [TopologicalSpace M] [TopologicalSpace T]
  {p : X → M} {n : ℕ}

/-- Bundle charts over a finite cover by open coordinate balls. The larger sets U
allow transport to be evaluated up to the boundary of each ball W. Coordinates
outside their charts are arbitrary. -/
public structure Atlas (p : X → M) (n : ℕ) (T ι : Type) [TopologicalSpace T] where
  /-- The projection is continuous. -/
  cont : Continuous p
  /-- The smaller coordinate balls. -/
  W : ι → Set M
  /-- The trivializing neighbourhoods. -/
  U : ι → Set M
  /-- Each point belongs to some smaller ball. -/
  cover : ∀ m, ∃ i, m ∈ W i
  /-- The smaller balls are open. -/
  wo : ∀ i, IsOpen (W i)
  /-- The larger neighbourhoods are open. -/
  uo : ∀ i, IsOpen (U i)
  /-- The closed smaller balls still fit in the neighbourhoods. -/
  inside : ∀ i, closure (W i) ⊆ U i
  /-- Each smaller ball has a manifold chart. -/
  chart : ∀ i, Nonempty (W i ≃ₜ (Fin n → ℝ))
  /-- The fibre coordinate. -/
  t : ι → X → T
  /-- Continuous fibre coordinates on the trivializations. -/
  tc : ∀ i, ContinuousOn (t i) (p ⁻¹' U i)
  /-- The point with given base and fibre coordinates. -/
  s : ι → M → T → X
  /-- Each section is continuous. -/
  sc : ∀ i u, ContinuousOn (fun m ↦ s i m u) (U i)
  /-- The projection reads the base coordinate. -/
  ps : ∀ i m, m ∈ U i → ∀ u, p (s i m u) = m
  /-- The transverse coordinate reads the fibre coordinate. -/
  ts : ∀ i m, m ∈ U i → ∀ u, t i (s i m u) = u
  /-- Two coordinates determine a point. -/
  st : ∀ i x, p x ∈ U i → s i (p x) (t i x) = x

namespace Atlas

variable (D : Atlas p n T ι) {i j : ι}

private theorem sub (i : ι) : D.W i ⊆ D.U i := subset_closure.trans (D.inside i)

private def small (g : X ≃ₜ X) : Prop :=
  ∀ i j x, p x ∈ D.W i → p x ∈ D.W j →
    ∃ S : Set M, IsPreconnected S ∧ S ⊆ D.U i ∩ D.U j ∧ p x ∈ S ∧ p (g x) ∈ S

private theorem stays {g : X ≃ₜ X} (hg : D.small g) {x : X} (hx : p x ∈ D.W i) :
    p (g x) ∈ D.U i := by
  obtain ⟨_, _, hs, _, h⟩ := hg i i x hx hx
  exact (hs h).1

variable [TotallySeparatedSpace T]

private theorem agrees {g : X ≃ₜ X} (hg : D.small g) {x y : X} (hi : p x ∈ D.W i)
    (hj : p x ∈ D.W j) (he : p y = p x) (ht : D.t i y = D.t i (g x)) :
    D.t j y = D.t j (g x) := by
  obtain ⟨S, hc, hs, h, h'⟩ := hg i j x hi hj
  let f m := D.s i m (D.t i (g x))
  have hf : ContinuousOn (D.t j ∘ f) S := by
    refine (D.tc j).comp ((D.sc i _).mono (hs.trans inter_subset_left)) ?_
    intro m hm
    change p (D.s i m _) ∈ D.U j
    rw [D.ps i _ (hs hm).1]
    exact (hs hm).2
  have h1 : f (p x) = y := by
    unfold f
    rw [← ht, ← he, D.st i _ (he.symm ▸ (hs h).1)]
  have h2 : f (p (g x)) = g x := D.st i _ (hs h').1
  exact (hc.image _ hf).subsingleton ⟨_, h, congrArg (D.t j) h1⟩ ⟨_, h', congrArg (D.t j) h2⟩

private theorem stable {g : X ≃ₜ X} (hg : D.small g) (u : T) {a b : M}
    (ha : a ∈ D.W i) (hb : b ∈ D.W i) :
    D.t i (g (D.s i a u)) = D.t i (g (D.s i b u)) := by
  obtain ⟨e⟩ := D.chart i
  have : ConnectedSpace (D.W i) := e.symm.surjective.connectedSpace e.symm.continuous
  have hc := isPreconnected_iff_preconnectedSpace.mpr
    (inferInstance : PreconnectedSpace (D.W i))
  have hf : ContinuousOn (D.t i ∘ g ∘ fun m ↦ D.s i m u) (D.W i) := by
    refine (D.tc i).comp (g.continuous.comp_continuousOn ((D.sc i u).mono (D.sub i))) ?_
    intro m hm
    exact D.stays hg (i := i) (by rwa [D.ps i _ (D.sub i hm)])
  exact (hc.image _ hf).subsingleton (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)

omit [TotallySeparatedSpace T] in
private theorem eval [CompactSpace X] [T2Space X] :
    Continuous (fun z : (X ≃ₜ X) × X ↦ z.1 z.2) :=
  (Banach.isEmbedding_toContinuousMap.continuous.comp continuous_fst).eval continuous_snd

omit [TotallySeparatedSpace T] in
private theorem small_nhds [CompactSpace X] [T2Space X] [Finite ι] [LocallyConnectedSpace M] :
    {g | D.small g} ∈ 𝓝 (1 : X ≃ₜ X) := by
  refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ ?_
  let K := p ⁻¹' (closure (D.W i) ∩ closure (D.W j))
  have hk : IsCompact K := ((isClosed_closure.inter isClosed_closure).preimage D.cont).isCompact
  suffices ∀ᶠ g in 𝓝 (1 : X ≃ₜ X), ∀ x ∈ K, ∃ S : Set M, IsPreconnected S ∧
      S ⊆ D.U i ∩ D.U j ∧ p x ∈ S ∧ p (g x) ∈ S from
    this.mono fun _ h x h1 h2 ↦ h x ⟨subset_closure h1, subset_closure h2⟩
  refine hk.eventually_forall_of_forall_eventually fun x hx ↦ ?_
  let S := connectedComponentIn (D.U i ∩ D.U j) (p x)
  have hs : IsOpen S := ((D.uo i).inter (D.uo j)).connectedComponentIn
  have h : p x ∈ S := mem_connectedComponentIn ⟨D.inside i hx.1, D.inside j hx.2⟩
  filter_upwards [(D.cont.comp continuous_snd).continuousAt.preimage_mem_nhds (hs.mem_nhds h),
    (D.cont.comp eval).continuousAt.preimage_mem_nhds (hs.mem_nhds h)] with z h1 h2
  exact ⟨S, isPreconnected_connectedComponentIn, connectedComponentIn_subset _ _, h1, h2⟩

private def R (H : Set (X ≃ₜ X)) (x y : X) : Prop :=
  p x = p y ∧ ∃ g ∈ H, D.small g ∧ ∀ i, p x ∈ D.W i → D.t i y = D.t i (g x)

private abbrev Q (H : Set (X ≃ₜ X)) := Quot (D.R H)

private abbrev π (H : Set (X ≃ₜ X)) := Quot.mk (D.R H)

private def base (H : Set (X ≃ₜ X)) : D.Q H → M := Quot.lift p fun _ _ h ↦ h.1

variable {D} {H : Set (X ≃ₜ X)}

omit [TotallySeparatedSpace T] in
private theorem proj_eq {x y : X} (he : D.π H x = D.π H y) : p x = p y :=
  congrArg (D.base H) he

omit [TotallySeparatedSpace T] in
private theorem base_cont : Continuous (D.base H) :=
  isQuotientMap_quot_mk.continuous_iff.mpr D.cont

private theorem move {g : X ≃ₜ X} (hg : g ∈ H) (hs : D.small g) {x : X}
    (hx : p x ∈ D.W i) :
    D.π H x = D.π H (D.s i (p x) (D.t i (g x))) := by
  have he := D.ps i _ (D.sub i hx) (D.t i (g x))
  exact Quot.sound ⟨he.symm, g, hg, hs, fun _ hj ↦ D.agrees hs hx hj he
    (D.ts _ _ (D.sub i hx) _)⟩

private theorem shift {x y : X} (he : D.π H x = D.π H y) (hi : p x ∈ D.W i)
    {m : M} (hm : m ∈ D.W i) :
    D.π H (D.s i m (D.t i x)) = D.π H (D.s i m (D.t i y)) := by
  have h := Quot.eqvGen_exact he
  clear he
  induction h with
  | refl => rfl
  | symm a b h ih => exact (ih (proj_eq (Quot.eqvGen_sound h) ▸ hi)).symm
  | trans a b c h _ ih ih' =>
    exact (ih hi).trans (ih' (proj_eq (Quot.eqvGen_sound h) ▸ hi))
  | rel a b h =>
    obtain ⟨-, g, hg, hs, ht⟩ := h
    have hp := D.ps i m (D.sub i hm) (D.t i a)
    have hz := move hg hs (i := i) (x := D.s i m (D.t i a)) (hp.symm ▸ hm)
    rw [hp, D.stable hs _ hm hi, D.st i a (D.sub i hi), ← ht i hi] at hz
    exact hz

private def sheet (D : Atlas p n T ι) (H : Set (X ≃ₜ X)) (i : ι) (u : T) : Set (D.Q H) :=
  {z | D.base H z ∈ D.W i ∧ D.π H (D.s i (D.base H z) u) = z}

omit [TotallySeparatedSpace T] in
private theorem own {x : X} (hi : p x ∈ D.W i) : D.π H x ∈ D.sheet H i (D.t i x) :=
  ⟨hi, congrArg _ (D.st i x (D.sub i hi))⟩

omit [TotallySeparatedSpace T] in
private theorem section_mem (u : T) {m : M} (hm : m ∈ D.W i) :
    D.π H (D.s i m u) ∈ D.sheet H i u := by
  have h : D.base H (D.π H (D.s i m u)) = m := D.ps _ _ (D.sub i hm) _
  exact ⟨h.symm ▸ hm, congrArg (fun b ↦ D.π H (D.s i b u)) h⟩

private theorem collision {u v : T} {z : D.Q H} (hu : z ∈ D.sheet H i u)
    (hv : z ∈ D.sheet H i v) {m : M} (hm : m ∈ D.W i) :
    D.π H (D.s i m u) = D.π H (D.s i m v) := by
  have h := D.ps _ _ (D.sub i hu.1) u
  have he := shift (hu.2.trans hv.2.symm) (i := i) (h.symm ▸ hu.1) hm
  rwa [D.ts _ _ (D.sub i hu.1), D.ts _ _ (D.sub i hu.1)] at he

omit [TotallySeparatedSpace T] in
private theorem orbit_open [CompactSpace X] [T2Space X] [MetrizableSpace X]
    (h : IsHomogeneousSpace X) (x : X) :
    IsOpenMap (fun g : X ≃ₜ X ↦ g x) := by
  have := Banach.isTopologicalGroup_homeomorph X
  have := Banach.polishSpace_homeomorph (X := X)
  exact PolishGroup.isOpenMap_orbit (fun (g : X ≃ₜ X) y ↦ g y) eval
    (fun _ ↦ rfl) (fun _ _ _ ↦ rfl) h x

variable [CompactSpace X] [T2Space X] [MetrizableSpace X] [Finite ι] [LocallyConnectedSpace M]
  (h : IsHomogeneousSpace X) (hh : H ∈ 𝓝 (1 : X ≃ₜ X))

include h hh in
private theorem open_sheet (D : Atlas p n T ι) (i : ι) (u : T) :
    IsOpen (D.sheet H i u) := by
  change IsOpen (D.π H ⁻¹' D.sheet H i u)
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  have hi : p x ∈ D.W i := hx.1
  have hc : {g : X ≃ₜ X | p (g x) ∈ D.W i} ∈ 𝓝 (1 : X ≃ₜ X) :=
    (D.cont.comp (eval.comp (continuous_id.prodMk continuous_const))).continuousAt.preimage_mem_nhds
      ((D.wo i).mem_nhds hi)
  refine mem_of_superset ((orbit_open h x).image_mem_nhds
    (inter_mem hh (inter_mem D.small_nhds hc))) ?_
  rintro _ ⟨g, ⟨hg, hs, hg'⟩, rfl⟩
  have he := move hg hs hi
  have h1 := shift he hi (m := p (g x)) hg'
  rw [D.ts _ _ (D.sub i hi)] at h1
  exact ⟨hg', (collision hx (own hi) hg').trans
    (h1.trans (congrArg _ (D.st i (g x) (D.sub i hg'))))⟩


private def equiv (D : Atlas p n T ι) (H : Set (X ≃ₜ X)) (i : ι) (u : T) :
    D.sheet H i u ≃ₜ D.W i where
  toFun z := ⟨D.base H z.val, z.property.1⟩
  invFun m := ⟨D.π H (D.s i m.val u), section_mem _ m.property⟩
  left_inv z := Subtype.ext z.property.2
  right_inv m := Subtype.ext (D.ps _ _ (D.sub i m.property) _)
  continuous_toFun := (base_cont.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (isQuotientMap_quot_mk.continuous.comp
    (continuousOn_iff_continuous_domRestrict.mp ((D.sc i u).mono (D.sub i)))).subtype_mk _

include h hh in
private theorem local_base (D : Atlas p n T ι) : IsLocalHomeomorph (D.base H) := by
  refine isLocalHomeomorph_iff_isOpenEmbedding_restrict.mpr fun z ↦ ?_
  obtain ⟨x, rfl⟩ := Quot.exists_rep z
  obtain ⟨i, hi⟩ := D.cover (p x)
  exact ⟨_, (open_sheet h hh D i (D.t i x)).mem_nhds (own hi),
    (D.wo i).isOpenEmbedding_subtypeVal.comp (D.equiv H i (D.t i x)).isOpenEmbedding⟩

include h hh in
private theorem sep [T2Space M] (D : Atlas p n T ι) : T2Space (D.Q H) := by
  refine ⟨fun a b hne ↦ ?_⟩
  by_cases he : D.base H a = D.base H b
  · obtain ⟨x, rfl⟩ := Quot.exists_rep a
    obtain ⟨y, rfl⟩ := Quot.exists_rep b
    change p x = p y at he
    obtain ⟨i, hi⟩ := D.cover (p x)
    have hj : p y ∈ D.W i := he ▸ hi
    refine ⟨_, _, open_sheet h hh D i (D.t i x), open_sheet h hh D i (D.t i y),
      own hi, own hj, disjoint_left.mpr fun _ hu hv ↦ hne ?_⟩
    have he' := collision hu hv hi
    rw [D.st i x (D.sub i hi), he, D.st i y (D.sub i hj)] at he'
    exact he'
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation he
  exact ⟨_, _, hu.preimage base_cont, hv.preimage base_cont, ha, hb, hd.preimage (D.base H)⟩

include h hh in
private theorem manifold [T2Space M] [ConnectedSpace X] (D : Atlas p n T ι) :
    Opit2Ch18To37.IsTopologicalNManifold n (D.Q H) := by
  refine ⟨sep h hh D, Quot.mk_surjective.connectedSpace isQuotientMap_quot_mk.continuous,
    fun z ↦ ?_⟩
  obtain ⟨x, rfl⟩ := Quot.exists_rep z
  obtain ⟨i, hi⟩ := D.cover (p x)
  obtain ⟨e⟩ := D.chart i
  exact ⟨_, open_sheet h hh D i (D.t i x), own hi, ⟨(D.equiv H i (D.t i x)).trans e⟩⟩

private def bond (D : Atlas p n T ι) {G H : Set (X ≃ₜ X)} (hle : G ⊆ H) :
    D.Q G → D.Q H := Quot.lift (D.π H) fun _ _ h ↦ by
  obtain ⟨he, g, hg, hs⟩ := h
  exact Quot.sound ⟨he, g, hle hg, hs⟩

omit [CompactSpace X] [T2Space X] [MetrizableSpace X] [Finite ι] [LocallyConnectedSpace M]
  [TotallySeparatedSpace T] in
private theorem compact (D : Atlas p n T ι) (H : Set (X ≃ₜ X)) [CompactSpace X] :
    CompactSpace (D.Q H) :=
  Quot.mk_surjective.compactSpace isQuotientMap_quot_mk.continuous

include h hh in
private theorem cover_map [T2Space M] {G : Set (X ≃ₜ X)} (hg : G ∈ 𝓝 (1 : X ≃ₜ X))
    (D : Atlas p n T ι) (hle : G ⊆ H) :
    IsCoveringMap (D.bond hle) := by
  have := D.compact G
  have := sep h hh D
  have := sep h hg D
  have he : D.base H ∘ D.bond hle = D.base G := by
    funext z
    obtain ⟨x, rfl⟩ := Quot.exists_rep z
    rfl
  have h1 : IsLocalHomeomorph (D.base H ∘ D.bond hle) := he ▸ local_base h hg D
  exact isLocalHomeomorph_iff_isCoveringMap.mp (h1.of_comp (local_base h hh D)
    (isQuotientMap_quot_mk.continuous_iff.mpr isQuotientMap_quot_mk.continuous))

end Atlas

private theorem convert_cover {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    {f : A → B} (hf : IsCoveringMap f) (hs : Surjective f) :
    Opit2Ch18To37.IsCoveringMap f := by
  refine ⟨hf.continuous, hs, fun y ↦ ?_⟩
  obtain ⟨inst, U, hy, hu, hU, e, he⟩ := hf y
  let E := f ⁻¹' {y}
  let V (i : E) := {a | ∃ h : f a ∈ U, (e ⟨a, h⟩).2 = i}
  refine ⟨U, hu, hy, E, V, ?_, ?_, ?_, ?_⟩
  · intro i
    have heq : V i = Subtype.val '' ((Prod.snd ∘ e) ⁻¹' {i}) := by
      ext a
      exact ⟨fun ⟨h, h'⟩ ↦ ⟨⟨a, h⟩, h', rfl⟩, by
        rintro ⟨⟨x, hx⟩, h, rfl⟩
        exact ⟨hx, h⟩⟩
    rw [heq]
    exact hU.isOpenMap_subtypeVal _ ((isOpen_discrete _).preimage e.continuous.snd)
  · rintro i j hne
    exact disjoint_left.mpr fun a ⟨_, hi⟩ ⟨_, hj⟩ ↦ hne (hi.symm.trans hj)
  · ext a
    exact ⟨fun h ↦ mem_iUnion.mpr ⟨_, h, rfl⟩, fun h ↦ (mem_iUnion.mp h).choose_spec.choose⟩
  · intro i
    let k : V i → f ⁻¹' U := fun a ↦ ⟨a.val, a.property.choose⟩
    have hk : Continuous k := continuous_subtypeVal.subtype_mk _
    have hm (z : U) : (e.symm (z, i)).val ∈ V i :=
      ⟨(e.symm (z, i)).property, congrArg Prod.snd (e.apply_symm_apply (z, i))⟩
    let g : V i ≃ₜ U :=
      { toFun a := (e (k a)).1
        invFun z := ⟨(e.symm (z, i)).val, hm z⟩
        left_inv a := by
          have h : (e (k a)).2 = i := a.property.choose_spec
          refine Subtype.ext ?_
          change (e.symm ((e (k a)).1, i)).val = _
          rw [show ((e (k a)).1, i) = e (k a) from Prod.ext rfl h.symm]
          exact congrArg Subtype.val (e.symm_apply_apply (k a))
        right_inv z := congrArg Prod.fst (e.apply_symm_apply (z, i))
        continuous_toFun := (e.continuous.comp hk).fst
        continuous_invFun := (continuous_subtypeVal.comp
          (e.symm.continuous.comp (continuous_id.prodMk continuous_const))).subtype_mk _ }
    exact ⟨g, fun a ↦ he (k a)⟩

namespace Atlas

variable (D : Atlas p n T ι) [CompactSpace X] [T2Space X]

private theorem keep (i : ι) {C : Set T} (hc : IsClopen C) :
    ∀ᶠ g in 𝓝 (1 : X ≃ₜ X), ∀ x ∈ p ⁻¹' closure (D.W i),
      D.t i x ∈ C ↔ D.t i (g x) ∈ C := by
  refine (isClosed_closure.preimage D.cont).isCompact.eventually_forall_of_forall_eventually
    fun x hx ↦ ?_
  have ht := (D.tc i).continuousAt (((D.uo i).preimage D.cont).mem_nhds
    (show x ∈ p ⁻¹' D.U i from D.inside i hx))
  have h1 : ContinuousAt (fun z : (X ≃ₜ X) × X ↦ D.t i z.2) (1, x) :=
    ht.comp continuousAt_snd
  have h2 : ContinuousAt (fun z : (X ≃ₜ X) × X ↦ D.t i (z.1 z.2)) (1, x) :=
    ht.comp eval.continuousAt
  by_cases h : D.t i x ∈ C
  · filter_upwards [h1.preimage_mem_nhds (hc.isOpen.mem_nhds h),
      h2.preimage_mem_nhds (hc.isOpen.mem_nhds h)] with z hz hz'
    exact iff_of_true hz hz'
  · filter_upwards [h1.preimage_mem_nhds (hc.isClosed.isOpen_compl.mem_nhds h),
      h2.preimage_mem_nhds (hc.isClosed.isOpen_compl.mem_nhds h)] with z hz hz'
    exact iff_of_false hz hz'

private theorem separate [TotallySeparatedSpace T] {H : ℕ → Set (X ≃ₜ X)}
    (hH : (𝓝 (1 : X ≃ₜ X)).HasAntitoneBasis H) {x y : X}
    (he : ∀ k, D.π (H k) x = D.π (H k) y) : x = y := by
  have hp := proj_eq (he 0)
  obtain ⟨i, hi⟩ := D.cover (p x)
  have hj : p y ∈ D.W i := hp ▸ hi
  suffices ht : D.t i x = D.t i y by
    calc x = D.s i (p x) (D.t i x) := (D.st i _ (D.sub i hi)).symm
         _ = D.s i (p y) (D.t i y) := by rw [hp, ht]
         _ = y := D.st i _ (D.sub i hj)
  by_contra ht
  obtain ⟨C, hc, hx, hy⟩ := exists_isClopen_of_totally_separated ht
  obtain ⟨k, hk⟩ := hH.mem_iff.mp (D.keep i hc)
  suffices aux : ∀ a b, EqvGen (D.R (H k)) a b → p a ∈ D.W i →
      (D.t i a ∈ C ↔ D.t i b ∈ C) from
    hy ((aux x y (Quot.eqvGen_exact (he k)) hi).mp hx)
  intro a b hab
  induction hab with
  | refl => exact fun _ ↦ Iff.rfl
  | symm a b h ih => exact fun ha ↦ (ih (proj_eq (Quot.eqvGen_sound h) ▸ ha)).symm
  | trans a b c h _ ih ih' =>
    exact fun ha ↦ (ih ha).trans (ih' (proj_eq (Quot.eqvGen_sound h) ▸ ha))
  | rel a b h =>
    intro ha
    obtain ⟨-, g, hg, -, ht'⟩ := h
    rw [ht' i ha]
    exact hk hg a (subset_closure ha)

end Atlas

/-- A homogeneous metric continuum admitting a bundle atlas with totally separated
fibre is a limit of coverings of compact manifolds, in the sense of Prajs's question. -/
public theorem of_bundle [LocallyConnectedSpace M] [T2Space M] [TotallySeparatedSpace T]
    [Finite ι] (D : Atlas p n T ι) (hx : IsMetricContinuum X) (h : IsHomogeneousSpace X) :
    ∃ (N : ℕ → Type) (_ : ∀ k, TopologicalSpace (N k)) (b : ∀ k, N (k + 1) → N k),
      (∀ k, CompactSpace (N k) ∧ Opit2Ch18To37.IsTopologicalNManifold n (N k) ∧
        Opit2Ch18To37.IsCoveringMap (b k)) ∧
      Nonempty (X ≃ₜ {s : ∀ k, N k // ∀ k, b k (s (k + 1)) = s k}) := by
  have := hx.1.2.1
  have := hx.1.2.2.1
  have := hx.1.2.2.2
  have := hx.2
  have := Banach.polishSpace_homeomorph (X := X)
  obtain ⟨H, hH⟩ := (𝓝 (1 : X ≃ₜ X)).exists_antitone_basis
  let N (k : ℕ) := D.Q (H k)
  let b (k : ℕ) : N (k+1) → N k := D.bond (hH.antitone (Nat.le_succ k))
  have ht (k : ℕ) : T2Space (N k) := Atlas.sep h (hH.mem k) D
  have hc (k : ℕ) : Continuous (D.π (H k)) := isQuotientMap_quot_mk.continuous
  refine ⟨N, fun _ ↦ inferInstance, b, fun k ↦ ⟨D.compact _,
    Atlas.manifold h (hH.mem k) D, convert_cover (Atlas.cover_map h (hH.mem k)
      (hH.mem (k + 1)) D (hH.antitone (Nat.le_succ k))) ?_⟩, ?_⟩
  · intro z
    obtain ⟨x, rfl⟩ := Quot.exists_rep z
    exact ⟨D.π (H (k + 1)) x, rfl⟩
  let L := {s : ∀ k, N k // ∀ k, b k (s (k + 1)) = s k}
  let f (x : X) : L := ⟨fun k ↦ D.π (H k) x, fun _ ↦ rfl⟩
  have hf : Continuous f := (continuous_pi fun k ↦ hc k).subtype_mk _
  have hi : Injective f := fun _ _ he ↦ D.separate hH fun k ↦
    congrArg (fun z : L ↦ z.val k) he
  have hs : Surjective f := by
    intro z
    let K (k : ℕ) := D.π (H k) ⁻¹' {z.val k}
    have hcl (k) : IsClosed (K k) := isClosed_singleton.preimage (hc k)
    have hm (k) : K (k+1) ⊆ K k := fun _ hk ↦
      (congrArg (b k) (show _ = z.val (k+1) from hk)).trans (z.property k)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K hm
      (fun k ↦ Quot.exists_rep (z.val k)) (hcl 0).isCompact hcl
    exact ⟨x, Subtype.ext (funext fun k ↦ mem_iInter.mp hx k)⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hi, hs⟩) hf⟩


private theorem ball_chart [T2Space M] (hm : Opit2Ch18To37.IsTopologicalNManifold n M)
    {x : M} {V : Set M} (hv : V ∈ 𝓝 x) :
    ∃ W : Set M, IsOpen W ∧ x ∈ W ∧ closure W ⊆ V ∧ Nonempty (W ≃ₜ (Fin n → ℝ)) := by
  obtain ⟨L, hl, hx, ⟨e⟩⟩ := hm.2.2 x
  let g : (Fin n → ℝ) → M := Subtype.val ∘ e.symm
  have hg : IsOpenEmbedding g := hl.isOpenEmbedding_subtypeVal.comp e.symm.isOpenEmbedding
  let a := e ⟨x, hx⟩
  have ha : g a = x := by simp [g, a]
  obtain ⟨r, hr, hs⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (hg.continuous.continuousAt.preimage_mem_nhds (show V ∈ 𝓝 (g a) by rwa [ha]))
  let f := OpenPartialHomeomorph.univBall a r
  have hf := f.isOpenEmbedding (OpenPartialHomeomorph.univBall_source a r)
  have he := hg.comp hf
  have hK : IsClosed (g '' Metric.closedBall a r) :=
    ((isCompact_closedBall _ _).image hg.continuous).isClosed
  refine ⟨range (g ∘ f), he.isOpen_range, ⟨0, ?_⟩,
    (closure_minimal ?_ hK).trans (image_subset_iff.mpr hs), ⟨he.isEmbedding.toHomeomorph.symm⟩⟩
  · exact (congrArg g (OpenPartialHomeomorph.univBall_apply_zero a r)).trans ha
  rw [range_comp]
  refine image_mono ?_
  rw [← image_univ, ← OpenPartialHomeomorph.univBall_source a r,
    f.image_source_eq_target, OpenPartialHomeomorph.univBall_target _ hr]
  exact Metric.ball_subset_closedBall

/-- The inverse-limit conclusion in Prajs's question follows from a bundle projection
onto a compact manifold, with totally separated fibre and ordinary local trivializations. -/
public theorem of_trivializations [CompactSpace M] [TotallySeparatedSpace T]
    (hx : IsMetricContinuum X) (h : IsHomogeneousSpace X)
    (hm : Opit2Ch18To37.IsTopologicalNManifold n M)
    (hp : Continuous p) (hc : ∀ y : M, ∃ e : Bundle.Trivialization T p, y ∈ e.baseSet) :
    ∃ (N : ℕ → Type) (_ : ∀ k, TopologicalSpace (N k)) (b : ∀ k, N (k + 1) → N k),
      (∀ k, CompactSpace (N k) ∧ Opit2Ch18To37.IsTopologicalNManifold n (N k) ∧
        Opit2Ch18To37.IsCoveringMap (b k)) ∧
      Nonempty (X ≃ₜ {s : ∀ k, N k // ∀ k, b k (s (k + 1)) = s k}) := by
  have := hm.1
  have : LocallyConnectedSpace M := by
    refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hu ↦ ?_
    obtain ⟨W, hw, hx, hs, ⟨e⟩⟩ := ball_chart hm hu
    exact ⟨W, subset_closure.trans hs, hw, hx, isConnected_iff_connectedSpace.mpr
      (e.symm.surjective.connectedSpace e.symm.continuous)⟩
  choose e he using hc
  choose W hw hwx hsub hch using fun y ↦
    ball_chart hm ((e y).open_baseSet.mem_nhds (he y))
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover W hw (fun x _ ↦ mem_iUnion.mpr ⟨x, hwx x⟩)
  refine of_bundle (p := p) (ι := ↥F) (T := T)
    { cont := hp
      W := fun i ↦ W i
      U := fun i ↦ (e i).baseSet
      cover := fun y ↦ ?_
      wo := fun i ↦ hw _
      uo := fun i ↦ (e i).open_baseSet
      inside := fun i ↦ hsub _
      chart := fun i ↦ hch _
      t := fun i x ↦ (e i x).2
      tc := fun i ↦ ?_
      s := fun i m u ↦ (e i).toOpenPartialHomeomorph.symm (m, u)
      sc := fun i u ↦ ?_
      ps := fun i _ h _ ↦ (e i).proj_symm_apply' h
      ts := fun i _ h _ ↦ congrArg Prod.snd ((e i).apply_symm_apply' h)
      st := fun i _ h ↦ (e i).symm_apply_mk_proj ((e i).mem_source.mpr h) } hx h
  · obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hf (mem_univ y))
    exact ⟨⟨i, hi⟩, hy⟩
  · exact ((e i).toOpenPartialHomeomorph.continuousOn.snd.mono
      fun x hx ↦ (e i).mem_source.mpr hx)
  · exact (e i).toOpenPartialHomeomorph.symm.continuousOn.comp
      (continuous_id.prodMk continuous_const).continuousOn (fun m hm ↦ (e i).mem_target.mpr hm)

namespace Box

variable (f : (Fin n → ℝ) × T → X) (hf : IsOpenEmbedding f) [Nonempty T]

open Metric

/-- The closed inner part of a box. -/
@[expose] public def core : Set X := f '' (closedBall 0 1 ×ˢ (univ : Set T))

/-- Transverse coordinate, meaningful on the image of the box. -/
@[expose] public noncomputable def coord (x : X) : T := (invFun f x).2

include hf in
private theorem apply (b : Fin n → ℝ) (t : T) : coord f (f (b,t)) = t := by
  rw [coord, leftInverse_invFun hf.injective _]

include hf in
private theorem coord_cont : ContinuousOn (coord f) (range f) := by
  refine continuous_snd.comp_continuousOn (fun x hx ↦ ?_)
  refine ContinuousAt.continuousWithinAt ?_
  obtain ⟨z, rfl⟩ := hx
  rw [ContinuousAt, ← hf.map_nhds_eq, tendsto_map'_iff,
    (leftInverse_invFun hf.injective).id, leftInverse_invFun hf.injective z]
  exact tendsto_id

variable {f} {g : (Fin n → ℝ) × T → X}

include hf in
private theorem compat [TotallySeparatedSpace T] (hg : IsOpenEmbedding g)
    {x : X} (hx : x ∈ range f) (hy : x ∈ range g) :
    ∃ V ∈ 𝓝 x, ∀ y ∈ V, ∀ z ∈ V, coord f y = coord f z → coord g y = coord g z := by
  obtain ⟨⟨b,t⟩, rfl⟩ := hx
  have ho := hf.continuous.continuousAt.preimage_mem_nhds (hg.isOpen_range.mem_nhds hy)
  rw [nhds_prod_eq] at ho
  obtain ⟨U, hu, W, hw, hs⟩ := mem_prod_iff.mp ho
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp hu
  refine ⟨_, hf.isOpenMap.image_mem_nhds (prod_mem_nhds (ball_mem_nhds b hr) hw), ?_⟩
  rintro _ ⟨⟨b',t'⟩, ⟨hb', ht'⟩, rfl⟩ _ ⟨⟨b'',t''⟩, ⟨hb'', _⟩, rfl⟩ he
  rw [apply _ hf, apply _ hf] at he
  subst t''
  have hc : ContinuousOn (coord g ∘ f ∘ fun a ↦ (a,t')) (ball b r) :=
    (coord_cont _ hg).comp
      (hf.continuous.comp (continuous_id.prodMk continuous_const)).continuousOn
      (fun _ ha ↦ hs ⟨hb ha, ht'⟩)
  exact (isPreconnected_ball.image _ hc).subsingleton
    (mem_image_of_mem _ hb') (mem_image_of_mem _ hb'')


private noncomputable def act (f : (Fin n → ℝ) × T → X) (σ : X ≃ₜ X) (t : T) : T :=
  coord f (σ (f (0,t)))

private def small (f : (Fin n → ℝ) × T → X) (σ : X ≃ₜ X) : Prop :=
  MapsTo σ (core f) (range f) ∧ ∀ t, σ (f (0,t)) ∈ core f

include hf in
private theorem stable [TotallySeparatedSpace T] {σ : X ≃ₜ X} (hs : small f σ)
    {x : X} (hx : x ∈ core f) : coord f (σ x) = act f σ (coord f x) := by
  obtain ⟨⟨b,t⟩, ⟨hb, _⟩, rfl⟩ := hx
  rw [apply _ hf]
  have hc : ContinuousOn (coord f ∘ σ ∘ f ∘ fun a ↦ (a,t)) (closedBall 0 1) :=
    (coord_cont _ hf).comp
      ((σ.continuous.comp hf.continuous).comp (continuous_id.prodMk continuous_const)).continuousOn
      (fun _ ha ↦ hs.1 (mem_image_of_mem _ ⟨ha, mem_univ t⟩))
  exact (isPreconnected_closedBall.image _ hc).subsingleton
    (mem_image_of_mem _ hb) (mem_image_of_mem _ (mem_closedBall_self zero_le_one))

include hf in
private theorem back [TotallySeparatedSpace T] {σ : X ≃ₜ X} (hs : small f σ)
    (ht : small f σ⁻¹) (t : T) : act f σ⁻¹ (act f σ t) = t := by
  have he := (stable hf ht (hs.2 t)).symm
  rw [Homeomorph.inv_apply, Homeomorph.symm_apply_apply, apply _ hf] at he
  exact he

variable [CompactSpace X] [T2Space X] [CompactSpace T]

omit [Nonempty T] [CompactSpace X] [T2Space X] in
private theorem compact_core (hf : IsOpenEmbedding f) : IsCompact (core f) :=
  ((isCompact_closedBall _ _).prod isCompact_univ).image hf.continuous

omit [CompactSpace X] [T2Space X] [Nonempty T] [CompactSpace T] in
private theorem moves {K V : Set X} (hk : IsCompact K) (hv : IsOpen V) (hs : K ⊆ V) :
    ∀ᶠ σ in 𝓝 (1 : X ≃ₜ X), MapsTo (σ : X ≃ₜ X) K V :=
  Banach.isEmbedding_toContinuousMap.continuous.continuousAt.preimage_mem_nhds
    ((ContinuousMap.isOpen_setOfPred_mapsTo hk hv).mem_nhds (show MapsTo (1 : X ≃ₜ X) K V from hs))

omit [Nonempty T] in
omit [CompactSpace X] [T2Space X] in
include hf in
private theorem small_nhds : ∀ᶠ σ in 𝓝 (1 : X ≃ₜ X), small f σ := by
  let U := ball (0 : Fin n → ℝ) 1 ×ˢ (univ : Set T)
  have hm : range (fun t ↦ f (0,t)) ⊆ f '' U := by
    rintro _ ⟨t, rfl⟩
    exact mem_image_of_mem _ ⟨mem_ball_self zero_lt_one, mem_univ t⟩
  have hc : IsCompact (range (fun t ↦ f (0,t))) :=
    isCompact_range (hf.continuous.comp (continuous_const.prodMk continuous_id))
  filter_upwards [moves (compact_core hf) hf.isOpen_range (image_subset_range _ _),
    moves hc (hf.isOpenMap U (isOpen_ball.prod isOpen_univ)) hm] with σ h1 h2
  exact ⟨h1, fun t ↦ image_mono (Set.prod_mono ball_subset_closedBall (Subset.refl _))
    (h2 (mem_range_self t))⟩


private def patch (f g : (Fin n → ℝ) × T → X) (H : Set (X ≃ₜ X)) (x : X) : Prop :=
  ∃ V ∈ 𝓝 x, ∀ y ∈ V, ∀ z ∈ V, ∀ σ ∈ H, coord f (σ y) = coord f z ↔ coord g (σ y) = coord g z

include hf in
private theorem patches [TotallySeparatedSpace T] (hg : IsOpenEmbedding g) :
    ∃ H ∈ 𝓝 (1 : X ≃ₜ X), ∀ x ∈ core f ∩ core g, patch f g H x := by
  let K := core f ∩ core g
  have hk : IsCompact K := (compact_core hf).inter (compact_core hg)
  have aux (x : K) : ∃ V ∈ 𝓝 x.val, ∃ W : Set X, IsCompact V ∧ IsOpen W ∧ V ⊆ W ∧
      ∀ y ∈ W, ∀ z ∈ W, coord f y = coord f z ↔ coord g y = coord g z := by
    have h1 : x.val ∈ range f := image_subset_range _ _ x.property.1
    have h2 : x.val ∈ range g := image_subset_range _ _ x.property.2
    obtain ⟨U, hu, hU⟩ := compat hf hg h1 h2
    obtain ⟨V, hv, hV⟩ := compat hg hf h2 h1
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp (inter_mem hu hv)
    obtain ⟨L, hl, hc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
    exact ⟨L, hl, W, hc.isCompact, ho, hs, fun y hy z hz ↦
      ⟨hU y (hw hy).1 z (hw hz).1, hV y (hw hy).2 z (hw hz).2⟩⟩
  choose V hv W hc ho hs he using aux
  obtain ⟨F, hF⟩ := hk.elim_nhds_subcover' (fun x hx ↦ interior (V ⟨x,hx⟩))
    (fun x hx ↦ interior_mem_nhds.mpr (hv ⟨x,hx⟩))
  refine ⟨{σ | ∀ i : ↥F, MapsTo (σ : X ≃ₜ X) (V i) (W i)},
    eventually_all.mpr (fun i ↦ moves (hc i) (ho i) (hs i)), fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hF hx)
  exact ⟨V i, mem_interior_iff_mem_nhds.mp hxi,
    fun y hy z hz σ hσ ↦ he i _ (hσ ⟨i,hi⟩ hy) _ (hs i hz)⟩


private def jump (f : (Fin n → ℝ) × T → X) (H : Set (X ≃ₜ X)) (u v : T) : Prop :=
  ∃ σ ∈ H, act f σ u = v

variable {H : Set (X ≃ₜ X)} (hs : ∀ σ ∈ H, small f σ) (hi : ∀ σ ∈ H, σ⁻¹ ∈ H)

omit [CompactSpace X] [CompactSpace T] [T2Space X] in
include hs hi hf in
private theorem jump_symm [TotallySeparatedSpace T] :
    Std.Symm (jump f H) := by
  constructor
  rintro t _ ⟨σ, hσ, rfl⟩
  exact ⟨σ⁻¹, hi _ hσ, back hf (hs _ hσ) (hs _ (hi _ hσ)) t⟩


omit [CompactSpace T] in
include hf in
private theorem opened [MetrizableSpace X] (h : IsHomogeneousSpace X)
    (hH : H ∈ 𝓝 (1 : X ≃ₜ X)) (u : T) : IsOpen {t | ReflTransGen (jump f H) u t} := by
  refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
  have hc : Continuous (fun t ↦ f (0,t)) :=
    hf.continuous.comp (continuous_const.prodMk continuous_id)
  refine mem_of_superset (hc.continuousAt.preimage_mem_nhds
    ((Atlas.orbit_open h (f (0,t))).image_mem_nhds hH)) ?_
  rintro z ⟨σ,hσ,he⟩
  refine ReflTransGen.tail ht ⟨σ, hσ, ?_⟩
  exact (congrArg (coord f) he).trans (apply _ hf _ _)

omit [CompactSpace X] [T2Space X] in
include hf in
private theorem clopen_moves {C : Set T} (hc : IsClopen C) :
    ∀ᶠ σ in 𝓝 (1 : X ≃ₜ X), ∀ t, t ∈ C → act f σ t ∈ C := by
  let U := (univ : Set (Fin n → ℝ)) ×ˢ C
  have hm : (fun t ↦ f (0,t)) '' C ⊆ f '' U := by
    rintro _ ⟨t, ht, rfl⟩
    exact mem_image_of_mem _ ⟨mem_univ _, ht⟩
  have hK := hc.isClosed.isCompact.image
    (show Continuous (fun t ↦ f (0,t)) from
      hf.continuous.comp (continuous_const.prodMk continuous_id))
  filter_upwards [moves hK (hf.isOpenMap _ (isOpen_univ.prod hc.isOpen)) hm] with σ hσ t ht
  obtain ⟨⟨b,z⟩, ⟨_,hz⟩, he⟩ := hσ (mem_image_of_mem _ ht)
  unfold act
  rw [← he, apply _ hf]
  exact hz

omit [TopologicalSpace T] [CompactSpace T] [CompactSpace X] [T2Space X] in
private theorem change_box {S : Set X} {x : X} (hx : x ∈ S)
    (hσ : ∀ y ∈ S, ∀ z ∈ S, ∀ σ ∈ H,
      act f σ (coord f y) = coord f z ↔ act g σ (coord g y) = coord g z)
    (he : ∀ y ∈ S, ∀ z ∈ S, coord f y = coord f z ↔ coord g y = coord g z)
    (hb : BijOn (coord f) S {t | ReflTransGen (jump f H) (coord f x) t}) :
    BijOn (coord g) S {t | ReflTransGen (jump g H) (coord g x) t} := by
  have step : ∀ y ∈ S, ∀ σ ∈ H, ∃ z ∈ S, act f σ (coord f y) = coord f z ∧
      act g σ (coord g y) = coord g z := by
    intro y hy σ hs'
    obtain ⟨z, hz, he'⟩ := hb.2.2 (ReflTransGen.tail (hb.1 hy) ⟨σ, hs', rfl⟩)
    exact ⟨z, hz, he'.symm, (hσ y hy z hz σ hs').mp he'.symm⟩
  refine ⟨?_, fun y hy z hz h' ↦ hb.2.1 hy hz ((he y hy z hz).mpr h'), ?_⟩
  · intro y hy
    suffices aux : ∀ t, ReflTransGen (jump f H) (coord f x) t →
        ∃ z ∈ S, t = coord f z ∧ ReflTransGen (jump g H) (coord g x) (coord g z) by
      obtain ⟨z, hz, he', h'⟩ := aux _ (hb.1 hy)
      rwa [hb.2.1 hy hz he']
    intro t ht
    induction ht with
    | refl => exact ⟨x, hx, rfl, .refl⟩
    | tail _ h' ih =>
      obtain ⟨z, hz, rfl, h1⟩ := ih
      obtain ⟨σ, hs', rfl⟩ := h'
      obtain ⟨w, hw, h2, h3⟩ := step z hz σ hs'
      exact ⟨w, hw, h2, h1.tail ⟨σ, hs', h3⟩⟩
  · intro t ht
    change ReflTransGen (jump g H) (coord g x) t at ht
    induction ht with
    | refl => exact mem_image_of_mem _ hx
    | tail _ h' ih =>
      obtain ⟨z, hz, rfl⟩ := ih
      obtain ⟨σ, hs', rfl⟩ := h'
      obtain ⟨w, hw, -, h2⟩ := step z hz σ hs'
      exact ⟨w, hw, h2.symm⟩

omit [Nonempty T] [CompactSpace X] [T2Space X] in
private theorem finite (r : Setoid T) (ho : ∀ u, IsOpen {t | r.r u t}) :
    Finite (Quotient r) ∧ ∀ u, IsClopen {t | r.r u t} := by
  have eq (t : T) : {u | r.r t u} = Quotient.mk r ⁻¹' {Quotient.mk r t} := by
    ext u
    exact ⟨fun hu ↦ (Quotient.sound hu).symm, fun hu ↦ Quotient.exact (Eq.symm hu)⟩
  have : DiscreteTopology (Quotient r) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun u ↦ ?_
    obtain ⟨t, rfl⟩ := Quotient.mk_surjective u
    change IsOpen (Quotient.mk r ⁻¹' {Quotient.mk r t})
    rw [← eq]
    exact ho t
  exact ⟨finite_univ_iff.mp isCompact_univ.finite_of_discrete, fun u ↦
    ⟨by rw [eq]; exact isClosed_singleton.preimage continuous_quotient_mk', ho u⟩⟩

/-- For a finite family of boxes in a homogeneous space, one can partition their
transversals into arbitrarily fine finite clopen partitions. A sufficiently small
set meeting each plaque of one class exactly once is again such a set in another
box on overlaps. The neighbourhoods controlling the size of these sets are fixed
before any fineness constraints on the partitions are chosen. -/
public theorem partitions [Finite ι] [MetrizableSpace X] [TotallySeparatedSpace T]
    (h : IsHomogeneousSpace X) (e : ι → (Fin n → ℝ) × T → X)
    (he : ∀ i, IsOpenEmbedding (e i)) :
    ∃ U : ∀ i j, ↥(core (e i) ∩ core (e j)) → Set X, (∀ i j x, U i j x ∈ 𝓝 x.val) ∧
      ∀ C : Finset (Set T), (∀ L ∈ C, IsClopen L) →
        ∃ r : ι → Setoid T, (∀ i, Finite (Quotient (r i)) ∧ ∀ t, IsClopen {u | (r i).r t u}) ∧
          (∀ i L, L ∈ C → ∀ t u, (r i).r t u → t ∈ L → u ∈ L) ∧
          ∀ i j x (S : Set X), S ⊆ U i j x ∩ (core (e i) ∩ core (e j)) → ∀ y ∈ S,
            BijOn (coord (e i)) S {t | (r i).r (coord (e i) y) t} →
            BijOn (coord (e j)) S {t | (r j).r (coord (e j) y) t} := by
  have := Banach.isTopologicalGroup_homeomorph X
  choose W hw hp using fun i j ↦ patches (he i) (he j)
  have aux (i j : ι) (x : ↥(core (e i) ∩ core (e j))) :
      ∃ V ∈ 𝓝 x.val, ∀ y ∈ V, ∀ z ∈ V, ∀ σ ∈ W i j,
        coord (e i) (σ y) = coord (e i) z ↔ coord (e j) (σ y) = coord (e j) z :=
    hp i j x.val x.property
  choose U hu heq using aux
  refine ⟨U, hu, fun C hc ↦ ?_⟩
  let A (σ : X ≃ₜ X) := (∀ i j, σ ∈ W i j) ∧ (∀ i, small (e i) σ) ∧
    ∀ i (L : ↥C), ∀ t, t ∈ L.val → act (e i) σ t ∈ L.val
  have ha : ∀ᶠ σ in 𝓝 (1 : X ≃ₜ X), A σ :=
    (eventually_all.mpr fun i ↦ eventually_all.mpr (hw i)).and
      ((eventually_all.mpr fun i ↦ small_nhds (he i)).and
        (eventually_all.mpr fun i ↦ eventually_all.mpr fun L ↦
          clopen_moves (he i) (hc _ L.property)))
  let H := {σ | A σ ∧ A σ⁻¹}
  have hH : H ∈ 𝓝 (1 : X ≃ₜ X) :=
    ha.and (continuous_inv.continuousAt.eventually (by simpa only [inv_one] using ha))
  have hI (σ) (hs : σ ∈ H) : σ⁻¹ ∈ H := ⟨hs.2, by rw [inv_inv]; exact hs.1⟩
  have sym (i : ι) : Std.Symm (jump (e i) H) :=
    jump_symm (he i) (fun _ h' ↦ h'.1.2.1 i) hI
  let r (i : ι) : Setoid T :=
    ⟨ReflTransGen (jump (e i) H), fun _ ↦ .refl,
      fun {_ _} h' ↦ Std.Symm.symm _ _ h', fun h1 h2 ↦ h1.trans h2⟩
  refine ⟨r, fun i ↦ finite (r i) (opened (he i) h hH), ?_, ?_⟩
  · intro i L hl t u htu ht
    change ReflTransGen (jump (e i) H) t u at htu
    induction htu with
    | refl => exact ht
    | tail _ h' ih =>
      obtain ⟨σ, hs', rfl⟩ := h'
      exact hs'.1.2.2 i ⟨L,hl⟩ _ ih
  · intro i j x S hs y hy hb
    refine change_box hy ?_ ?_ hb
    · intro a ha b hb σ hσ
      rw [← stable (he i) (hσ.1.2.1 i) (hs ha).2.1, ← stable (he j) (hσ.1.2.1 j) (hs ha).2.2]
      exact heq i j x a (hs ha).1 b (hs hb).1 σ (hσ.1.1 i j)
    · intro a ha b hb
      exact heq i j x a (hs ha).1 b (hs hb).1 1 (mem_of_mem_nhds (hw i j))

end Box

namespace Transversal

variable [CompactSpace X] [T2Space X] [Nonempty X] [T2Space M] [Nonempty T] [T2Space T]

omit [CompactSpace X] [T2Space X] [Nonempty T] [T2Space T] in
private theorem inv_cont {g : X → M} {K : Set X} {L : Set M}
    (hg : ContinuousOn g K) (hk : IsCompact K) (hb : BijOn g K L) :
    ContinuousOn (invFunOn g K) L := by
  have := isCompact_iff_compactSpace.mp hk
  have hs : Surjective (hb.1.restrict g K L) := by
    intro y
    obtain ⟨x, hx, he⟩ := hb.2.2 y.property
    exact ⟨⟨x,hx⟩, Subtype.ext he⟩
  rw [continuousOn_iff_continuous_domRestrict]
  rw [(IsQuotientMap.of_surjective_continuous hs (hg.mapsToRestrict hb.1)).continuous_iff]
  exact continuous_subtypeVal.congr fun z ↦ (hb.invOn_invFunOn.1 z.property).symm

open Box

omit [T2Space X] in
private theorem data [CompactSpace M] (hp : Continuous p) {y : M} {f : (Fin n → ℝ) × T → X}
    (hf : IsOpenEmbedding f)
    (hs : ∀ᶠ m in 𝓝 y, p ⁻¹' {m} ⊆ range f ∧ BijOn (coord f) (p ⁻¹' {m}) univ) :
    ∃ E : Bundle.Trivialization T p, y ∈ E.baseSet ∧
      ∀ x, p x ∈ E.baseSet → x ∈ range f ∧ (E x).2 = coord f x := by
  obtain ⟨K, hk, hc, hK⟩ := exists_mem_nhds_isClosed_subset hs
  let U := interior K
  let F := fun x ↦ (p x, coord f x)
  have h1 : p ⁻¹' K ⊆ range f := fun x hx ↦ (hK hx).1 (mem_preimage.mpr rfl)
  have h2 : ContinuousOn F (p ⁻¹' K) :=
    hp.continuousOn.prodMk ((coord_cont _ hf).mono h1)
  have hb : BijOn F (p ⁻¹' K) (K ×ˢ univ) := by
    refine ⟨fun x hx ↦ ⟨hx, mem_univ _⟩, ?_, ?_⟩
    · intro a ha b _ he
      exact (hK ha).2.injOn (show p a = p a from rfl)
        (show p b = p a from (congrArg Prod.fst he).symm)
        (congrArg (fun z : M × T ↦ z.2) he)
    · rintro ⟨m,t⟩ ⟨hm,_⟩
      obtain ⟨x, hx, hxt⟩ := (hK hm).2.surjOn (mem_univ t)
      have hx' : p x = m := hx
      exact ⟨x, mem_preimage.mpr (hx'.symm ▸ hm), Prod.ext hx' hxt⟩
  have hU : U ⊆ K := interior_subset
  have h3 : U ×ˢ (univ : Set T) ⊆ K ×ˢ univ := Set.prod_mono hU (Subset.refl _)
  refine ⟨{ toFun := F
            invFun := invFunOn F (p ⁻¹' K)
            source := p ⁻¹' U
            target := U ×ˢ univ
            map_source' := fun _ h ↦ ⟨h, mem_univ _⟩
            map_target' := fun z hz ↦ ?_
            left_inv' := fun _ h ↦ hb.invOn_invFunOn.1 (hU h)
            right_inv' := fun _ h ↦ hb.invOn_invFunOn.2 (h3 h)
            open_source := isOpen_interior.preimage hp
            open_target := isOpen_interior.prod isOpen_univ
            continuousOn_toFun := h2.mono (preimage_mono hU)
            continuousOn_invFun := (inv_cont h2 (hc.preimage hp).isCompact hb).mono h3
            baseSet := U
            open_baseSet := isOpen_interior
            source_eq := rfl
            target_eq := rfl
            proj_toFun := fun _ _ ↦ rfl },
    mem_interior_iff_mem_nhds.mpr hk, fun _ h ↦ ⟨h1 (hU h), rfl⟩⟩
  change (F (invFunOn F (p ⁻¹' K) z)).1 ∈ U
  exact (congrArg Prod.fst (hb.invOn_invFunOn.2 (h3 hz))).symm ▸
    (show z.1 ∈ U from hz.1)

omit [CompactSpace X] [T2Space X] [Nonempty X] [T2Space M] [T2Space T] in
private theorem plaque (hp : Continuous p) {f : (Fin n → ℝ) × T → X}
    (hf : IsOpenEmbedding f) (E : Bundle.Trivialization T p)
    (he : ∀ x, p x ∈ E.baseSet → x ∈ range f ∧ (E x).2 = coord f x) :
    ∃ e : OpenPartialHomeomorph (Fin n → ℝ) M, e.target = E.baseSet := by
  obtain ⟨t⟩ := ‹Nonempty T›
  let a := fun b ↦ p (f (b,t))
  let s := fun m ↦ E.toOpenPartialHomeomorph.symm (m,t)
  let b := fun m ↦ (invFun f (s m)).1
  have ha : Continuous a := hp.comp (hf.continuous.comp (continuous_id.prodMk continuous_const))
  have hs : ContinuousOn s E.baseSet := E.toOpenPartialHomeomorph.symm.continuousOn.comp
    (continuous_id.prodMk continuous_const).continuousOn (fun _ h ↦ E.mem_target.mpr h)
  have hp' {m} (hm : m ∈ E.baseSet) : p (s m) = m := E.proj_symm_apply' hm
  have hi {m} (hm : m ∈ E.baseSet) : p (s m) ∈ E.baseSet := (hp' hm).symm ▸ hm
  have h1 {m} (hm : m ∈ E.baseSet) : a (b m) = m := by
    have ht := (he (s m) (hi hm)).2.symm.trans
      (congrArg (fun z : M × T ↦ z.2) (E.apply_symm_apply' hm))
    have h' : (b m,t) = invFun f (s m) := Prod.ext rfl ht.symm
    unfold a
    rw [h', invFun_eq (he _ (hi hm)).1]
    exact hp' hm
  have h2 {z} (hz : a z ∈ E.baseSet) : b (a z) = z := by
    have ht : E (f (z,t)) = (a z,t) := Prod.ext (E.proj_toFun _ (E.mem_source.mpr hz))
      ((he _ hz).2.trans (Box.apply _ hf z t))
    have he' : s (a z) = f (z,t) := by
      unfold s
      rw [← ht]
      exact E.left_inv (E.mem_source.mpr hz)
    unfold b
    rw [he', leftInverse_invFun hf.injective _]
  have hc : ContinuousOn (invFun f) (range f) := hf.isOpenMap.continuousOn_range_of_leftInverse
    (leftInverse_invFun hf.injective)
  exact ⟨{ toFun := a
           invFun := b
           source := a ⁻¹' E.baseSet
           target := E.baseSet
           map_source' := fun _ h ↦ h
           map_target' := fun _ h ↦ mem_preimage.mpr ((h1 h).symm ▸ h)
           left_inv' := fun _ h ↦ h2 h
           right_inv' := fun _ h ↦ h1 h
           open_source := E.open_baseSet.preimage ha
           open_target := E.open_baseSet
           continuousOn_toFun := ha.continuousOn
           continuousOn_invFun := (hc.comp hs fun _ h ↦ (he _ (hi h)).1).fst }, rfl⟩

omit [CompactSpace X] [T2Space X] [Nonempty X] [T2Space M] [Nonempty T] [T2Space T] in
private theorem chart {y : M} (e : OpenPartialHomeomorph (Fin n → ℝ) M) (hy : y ∈ e.target) :
    ∃ U : Set M, IsOpen U ∧ y ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ)) := by
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (e.open_source.mem_nhds (e.map_target hy))
  let f := OpenPartialHomeomorph.univBall (e.symm y) r
  have h : (f.trans e).source = univ := by
    rw [OpenPartialHomeomorph.trans_source, OpenPartialHomeomorph.univBall_source, univ_inter]
    exact eq_univ_of_forall fun x ↦ hs (by
      rw [← OpenPartialHomeomorph.univBall_target (e.symm y) hr]
      exact f.map_source (by rw [OpenPartialHomeomorph.univBall_source]; trivial))
  have hf := (f.trans e).isOpenEmbedding h
  exact ⟨_, hf.isOpen_range, ⟨0, (congrArg e
    (OpenPartialHomeomorph.univBall_apply_zero (e.symm y) r)).trans (e.right_inv hy)⟩,
    ⟨hf.isEmbedding.toHomeomorph.symm⟩⟩

/-- Every equivalence class meeting a sufficiently small neighbourhood of a point
is a graph over the transverse factor of a box at that point. The transverse factor
may vary from box to box. -/
@[expose] public def Slices (p : X → M) (n : ℕ) : Prop :=
  ∀ x, ∃ (F : Type) (_ : TopologicalSpace F) (_ : CompactSpace F) (_ : Nonempty F)
    (_ : TotallySeparatedSpace F) (f : (Fin n → ℝ) × F → X), IsOpenEmbedding f ∧
      ∀ᶠ y in 𝓝 x, p ⁻¹' {p y} ⊆ core f ∧ BijOn (coord f) (p ⁻¹' {p y}) univ

omit [T2Space X] [CompactSpace X] [Nonempty X] [Nonempty T] [T2Space T] in
private theorem open_map (hp : IsQuotientMap p) (h : Slices p n) : IsOpenMap p := by
  intro V hv
  refine hp.isOpen_preimage.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  obtain ⟨a, ha, he⟩ := hx
  obtain ⟨F, τ, hF, hn, ht, f, hf, hs⟩ := h x
  let K := f '' (Metric.closedBall 0 1 ×ˢ {coord f a}) ∩ Vᶜ
  have hc : IsCompact K :=
    (((isCompact_closedBall _ _).prod isCompact_singleton).image hf.continuous).inter_right
      hv.isClosed_compl
  have hne : p x ∈ (p '' K)ᶜ := by
    rintro ⟨_, ⟨⟨⟨b,t⟩, ⟨_,ht'⟩, rfl⟩, hz'⟩, he'⟩
    have h' : coord f (f (b,t)) = coord f a := (Box.apply _ hf _ _).trans ht'
    exact hz' ((hs.self_of_nhds.2.injOn he he' h'.symm) ▸ ha)
  filter_upwards [hs, hp.continuous.continuousAt.preimage_mem_nhds
    ((hc.image hp.continuous).isClosed.isOpen_compl.mem_nhds hne)] with y hy hy'
  obtain ⟨z, hz, he'⟩ := hy.2.surjOn (mem_univ (coord f a))
  refine ⟨z, ?_, hz⟩
  by_contra hz'
  obtain ⟨⟨b,t⟩, ⟨hb,_⟩, rfl⟩ := hy.1 hz
  rw [Box.apply _ hf] at he'
  exact hy' ⟨_, ⟨⟨⟨b,t⟩, ⟨hb,he'⟩, rfl⟩, hz'⟩, hz⟩

omit [CompactSpace X] [Nonempty X] [T2Space X] [T2Space M] [Nonempty T] [T2Space T] in
private theorem same_fibre [ConnectedSpace M]
    (h : ∀ y : M, ∃ (F : Type) (_ : TopologicalSpace F) (_ : TotallySeparatedSpace F)
      (E : Bundle.Trivialization F p), y ∈ E.baseSet) :
    ∃ (F : Type) (_ : TopologicalSpace F) (_ : TotallySeparatedSpace F),
      ∀ y, ∃ E : Bundle.Trivialization F p, y ∈ E.baseSet := by
  obtain ⟨m⟩ := ‹ConnectedSpace M›.toNonempty
  obtain ⟨F, τ, hF, E, hm⟩ := h m
  let P := fun y ↦ Nonempty (↥(p ⁻¹' {y}) ≃ₜ F)
  have hc : IsLocallyConstant P := by
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun y ↦ ?_
    obtain ⟨A, τA, hA, D, hd⟩ := h y
    filter_upwards [D.open_baseSet.mem_nhds hd] with z hz
    let e := (D.preimageSingletonHomeomorph hz).trans (D.preimageSingletonHomeomorph hd).symm
    exact propext ⟨fun ⟨g⟩ ↦ ⟨e.symm.trans g⟩, fun ⟨g⟩ ↦ ⟨e.trans g⟩⟩
  refine ⟨F, τ, hF, fun y ↦ ?_⟩
  have hy : P y := (hc.apply_eq_of_preconnectedSpace m y) ▸
    (show P m from ⟨E.preimageSingletonHomeomorph hm⟩)
  obtain ⟨g⟩ := hy
  obtain ⟨A, τA, hA, D, hd⟩ := h y
  exact ⟨D.transFiberHomeomorph ((D.preimageSingletonHomeomorph hd).symm.trans g), hd⟩

end Transversal

/-- A global closed equivalence relation with sufficiently small transverse
classes gives the full inverse-limit representation in Prajs's question. -/
public theorem of_transversal (hx : IsMetricContinuum X) (h : IsHomogeneousSpace X)
    (R : Setoid X) (hR : IsClosed {z : X × X | R z.1 z.2})
    (hs : Transversal.Slices (Quotient.mk R) n) :
    ∃ (N : ℕ → Type) (_ : ∀ k, TopologicalSpace (N k)) (b : ∀ k, N (k + 1) → N k),
      (∀ k, CompactSpace (N k) ∧ Opit2Ch18To37.IsTopologicalNManifold n (N k) ∧
        Opit2Ch18To37.IsCoveringMap (b k)) ∧
      Nonempty (X ≃ₜ {s : ∀ k, N k // ∀ k, b k (s (k + 1)) = s k}) := by
  have := hx.1.2.1
  have := hx.1.2.2.1
  have := hx.1.2.2.2
  have := t2Space_of_closed_relation R hR
  let q := Quotient.mk R
  have hq : IsQuotientMap q := isQuotientMap_quotient_mk'
  have ho := Transversal.open_map hq hs
  have := hq.surjective.connectedSpace hq.continuous
  have := hq.surjective.compactSpace hq.continuous
  have aux (y : Quotient R) :
      (∃ U : Set (Quotient R), IsOpen U ∧ y ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))) ∧
      ∃ (F : Type) (_ : TopologicalSpace F) (_ : TotallySeparatedSpace F)
        (E : Bundle.Trivialization F q), y ∈ E.baseSet := by
    obtain ⟨x, rfl⟩ := hq.surjective y
    obtain ⟨F, τ, hF, hn, ht, f, hf, hfs⟩ := hs x
    have hc : ∀ᶠ m in 𝓝 (q x),
        q ⁻¹' {m} ⊆ range f ∧ BijOn (Box.coord f) (q ⁻¹' {m}) univ := by
      filter_upwards [ho.image_mem_nhds hfs]
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨hz.1.trans (image_subset_range _ _), hz.2⟩
    obtain ⟨E, hy, he⟩ := Transversal.data hq.continuous hf hc
    obtain ⟨e, he'⟩ := Transversal.plaque hq.continuous hf E he
    exact ⟨Transversal.chart e (he'.symm ▸ hy), F, τ, ht, E, hy⟩
  obtain ⟨F, τ, ht, he⟩ := Transversal.same_fibre (fun y ↦ (aux y).2)
  exact of_trivializations hx h ⟨inferInstance, inferInstance, fun y ↦ (aux y).1⟩
    hq.continuous he

end TopologyByExample.OpenProblems.Resolved.TbeOp1638

open Metric
open TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1638

attribute [local instance] Banach.homeomorphTopology

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [MetrizableSpace X]


omit [CompactSpace X] [T2Space X] [MetrizableSpace X] in
private theorem same_component {M B : Set X} (hB : IsPreconnected B)
    {g : X ≃ₜ X} (hg : MapsTo g B M) {x : X} (hx : x ∈ B) (y : M)
    (hy : y.val ∈ g '' B) :
    ConnectedComponents.mk y = ConnectedComponents.mk (⟨g x, hg hx⟩ : M) := by
  rw [ConnectedComponents.coe_eq_coe']
  have ha := (hB.image g g.continuous.continuousOn).subset_connectedComponentIn
    (mem_image_of_mem g hx) hg.image_subset hy
  rw [connectedComponentIn_eq_image (hg hx)] at ha
  obtain ⟨v, hv, hvy⟩ := ha
  exact (Subtype.ext hvy : v = y) ▸ hv

omit [CompactSpace X] [T2Space X] [MetrizableSpace X] in
private theorem covers {M N U V B : Set X} {x : X} (hV : V ∩ connectedComponentIn U x ⊆ B)
    (g : X ≃ₜ X) (hU : MapsTo g.symm M U) (hN : MapsTo g.symm N V)
    (hx : g x ∈ M) (y : M) (hy : y.val ∈ N)
    (hc : ConnectedComponents.mk y = ConnectedComponents.mk (⟨g x, hx⟩ : M)) :
    y.val ∈ g '' B := by
  let p : M := ⟨g x, hx⟩
  let f : M → X := fun z ↦ g.symm z
  have hcont : Continuous f := g.symm.continuous.comp continuous_subtypeVal
  have hpc := isPreconnected_connectedComponent (x := p) |>.image f hcont.continuousOn
  have hef : x ∈ f '' connectedComponent p :=
    ⟨p, mem_connectedComponent, g.symm_apply_apply _⟩
  have hu : f '' connectedComponent p ⊆ U := by
    rintro _ ⟨z, -, rfl⟩
    exact hU z.property
  exact ⟨g.symm y, hV ⟨hN hy, hpc.subset_connectedComponentIn hef hu
    ⟨y, ConnectedComponents.coe_eq_coe'.mp hc, rfl⟩⟩, g.apply_symm_apply _⟩

private theorem chart_translates (h : IsHomogeneousSpace X) {x : X}
    {M N U V B : Set X} (hM : IsCompact M) (hN : IsCompact N) (hB : IsCompact B)
    (hc : IsPreconnected B) (hx : x ∈ B) (hu : IsOpen U) (hv : IsOpen V)
    (hV : V ∩ connectedComponentIn U x ⊆ B) (hMU : M ⊆ U) (hNV : N ⊆ V)
    (hBM : B ⊆ interior M) (hNM : N ⊆ M) (hxn : x ∈ interior N) :
    ∃ (Z : Type) (_ : TopologicalSpace Z) (f : B × Z → X), CompactSpace Z ∧
      ZeroDimensionalSpace Z ∧ T2Space Z ∧ IsEmbedding f ∧ range f ∈ 𝓝 x := by
  have := Banach.isTopologicalGroup_homeomorph X
  have := Banach.polishSpace_homeomorph X
  have := isCompact_iff_compactSpace.mp hM
  have := isCompact_iff_compactSpace.mp hB
  let H := {g : X ≃ₜ X | MapsTo g B (interior M) ∧ MapsTo g.symm M U ∧ MapsTo g.symm N V}
  have hg : Continuous (fun g : X ≃ₜ X ↦ g.toContinuousMap) :=
    Banach.isEmbedding_toContinuousMap.continuous
  have ho : IsOpen H :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo hB isOpen_interior).preimage hg).inter
      (((ContinuousMap.isOpen_setOfPred_mapsTo hM hu).preimage (hg.comp continuous_inv)).inter
        ((ContinuousMap.isOpen_setOfPred_mapsTo hN hv).preimage (hg.comp continuous_inv)))
  have h1 : (1 : X ≃ₜ X) ∈ H := ⟨fun _ hy ↦ hBM hy, fun _ hy ↦ hMU hy, fun _ hy ↦ hNV hy⟩
  have he := (Atlas.orbit_open h x) _ ho
  obtain ⟨D, hD, hd, hDsub⟩ := exists_compact_subset (isOpen_interior.inter he)
    (show x ∈ interior N ∩ (fun g : X ≃ₜ X ↦ g x) '' H from ⟨hxn, 1, h1, rfl⟩)
  have := isCompact_iff_compactSpace.mp hD
  have hdn : D ⊆ N := fun _ hy ↦ interior_subset (hDsub hy).1
  let q : D → ConnectedComponents M :=
    fun y ↦ ConnectedComponents.mk ⟨y.val, hNM (hdn y.property)⟩
  have hq : Continuous q :=
    ConnectedComponents.continuous_coe.comp (continuous_subtypeVal.subtype_mk _)
  let Z := range q
  have hz : CompactSpace Z := isCompact_iff_compactSpace.mp (isCompact_range hq)
  have hquot : IsQuotientMap (rangeFactorization q) :=
    hq.rangeFactorization.isClosedMap.isQuotientMap hq.rangeFactorization
      rangeFactorization_surjective
  have hm (g : H) : MapsTo g.val B M := fun _ hy ↦ interior_subset (g.property.1 hy)
  let p : H → ConnectedComponents M :=
    fun g ↦ ConnectedComponents.mk ⟨g.val x, hm g hx⟩
  have hp : Continuous p := ConnectedComponents.continuous_coe.comp
    (((hg.comp continuous_subtypeVal).eval continuous_const).subtype_mk _)
  let F : Z → Set H := fun z ↦ {g | p g = z.val}
  have hn (z : Z) : (F z).Nonempty := by
    obtain ⟨y, hy⟩ := z.property
    obtain ⟨g, hg', heq⟩ := (hDsub y.property).2
    refine ⟨⟨g, hg'⟩, Eq.trans ?_ hy⟩
    exact congrArg ConnectedComponents.mk (Subtype.ext heq)
  have hl (O : Set H) (hO : IsOpen O) : IsOpen {z | (F z ∩ O).Nonempty} := by
    rw [← hquot.isOpen_preimage]
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro y ⟨g, hgy, hgo⟩
    have hy : y.val ∈ g.val '' B := covers hV g.val g.property.2.1 g.property.2.2
      (hm g hx) ⟨y.val, hNM (hdn y.property)⟩ (hdn y.property) (Eq.symm hgy)
    let R := (fun k : X ≃ₜ X ↦ k * g.val) ⁻¹' (Subtype.val '' O)
    have hr : IsOpen R := (ho.isOpenMap_subtypeVal _ hO).preimage (continuous_mul_const _)
    have h1r : (1 : X ≃ₜ X) ∈ R := ⟨g, hgo, (one_mul _).symm⟩
    have ht := ((Atlas.orbit_open h y.val) R hr).preimage
      (continuous_subtypeVal (p := fun a ↦ a ∈ D))
    filter_upwards [ht.mem_nhds (show y ∈ _ from ⟨1, h1r, rfl⟩)] with v hv
    obtain ⟨k, hk, hkv⟩ := hv
    obtain ⟨g', hg', hkg⟩ := hk
    refine ⟨g', Eq.symm (same_component hc (hm g') hx
      ⟨v.val, hNM (hdn v.property)⟩ ?_), hg'⟩
    obtain ⟨b, hb, heb⟩ := hy
    exact ⟨b, hb, by rw [hkg, Homeomorph.mul_apply, heb]; exact hkv⟩
  have := ho.isCompletelyMetrizableSpace
  let _ := upgradeIsCompletelyMetrizable H
  obtain ⟨s, hs⟩ := Solutions.TbeOp3236.clopen_selection F hl hn
    (fun z ↦ isClosed_eq hp continuous_const)
  let f : B × Z → X := fun w ↦ (s w.2).val w.1
  have hf : Continuous f :=
    (hg.comp (continuous_subtypeVal.comp (s.continuous.comp continuous_snd))).eval
      (continuous_subtypeVal.comp continuous_fst)
  have hinj : Injective f := by
    rintro ⟨a, z⟩ ⟨b, t⟩ hab
    have hpt (c : B) (w : Z) : ConnectedComponents.mk
        (⟨f (c, w), hm (s w) c.property⟩ : M) = w.val :=
      (same_component hc (hm (s w)) hx _ (mem_image_of_mem _ c.property)).trans (hs w)
    have hzt : z = t := Subtype.ext ((hpt a z).symm.trans
      ((congrArg ConnectedComponents.mk (Subtype.ext hab)).trans (hpt b t)))
    subst t
    exact Prod.ext (Subtype.ext ((s z).val.injective hab)) rfl
  refine ⟨Z, inferInstance, f, hz, inferInstance, inferInstance,
    (hf.isClosedEmbedding hinj).isEmbedding,
    Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp hd) ?_⟩
  intro y hy
  let z : Z := rangeFactorization q ⟨y, hy⟩
  obtain ⟨b, hb, hby⟩ := covers hV (s z).val (s z).property.2.1 (s z).property.2.2
    (hm (s z) hx) ⟨y, hNM (hdn hy)⟩ (hdn hy) (Eq.symm (hs z))
  exact ⟨(⟨b, hb⟩, z), hby⟩

omit [CompactSpace X] [T2Space X] [MetrizableSpace X] in
private theorem open_rectangle {n : ℕ} {a : Fin n → ℝ} {r : ℝ} (hr : 0 < r)
    {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [ZeroDimensionalSpace Z] [T2Space Z]
    {f : ↥(closedBall a r) × Z → X} (hf : IsEmbedding f) (hn : (interior (range f)).Nonempty) :
    ∃ (T : Type) (_ : TopologicalSpace T) (g : (Fin n → ℝ) × T → X),
      CompactSpace T ∧ ZeroDimensionalSpace T ∧ T2Space T ∧ Nonempty T ∧ IsOpenEmbedding g := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨⟨u, z⟩, rfl⟩ := interior_subset hx
  obtain ⟨U, hu, V, hv, hs⟩ := mem_nhds_prod_iff.mp
    ((isOpen_interior.preimage hf.continuous).mem_nhds hx)
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := U))
  have hw' : u.val ∈ W := by
    change u ∈ Subtype.val ⁻¹' W
    rw [he]
    exact mem_interior_iff_mem_nhds.mpr hu
  have hcl : u.val ∈ closure (ball a r) := by rw [closure_ball _ hr.ne']; exact u.property
  obtain ⟨b, hbw, hba⟩ := mem_closure_iff.mp hcl W hw hw'
  obtain ⟨d, hd, hdW⟩ := Metric.isOpen_iff.mp (hw.inter isOpen_ball) b ⟨hbw, hba⟩
  obtain ⟨T, ht, hz, hTV⟩ := exists_isClopen_mem_of_isOpen isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hv)
  let β := OpenPartialHomeomorph.univBall b d
  have hβs : β.source = univ := OpenPartialHomeomorph.univBall_source b d
  have hβt : β.target = ball b d := OpenPartialHomeomorph.univBall_target b hd
  have heβ : IsOpenEmbedding β := β.isOpenEmbedding hβs
  have hrβ : range β = ball b d := by rw [← image_univ, ← hβs, β.image_source_eq_target, hβt]
  have hβ (p) : β p ∈ W ∩ ball a r := hdW (hrβ ▸ mem_range_self p)
  let j : (Fin n → ℝ) → ↥(closedBall a r) := fun p ↦
    ⟨β p, ball_subset_closedBall (hβ p).2⟩
  have hj : IsOpenEmbedding j :=
    ⟨heβ.isEmbedding.codRestrict _ _, by
      rw [← image_univ]
      have je (S : Set (Fin n → ℝ)) : j '' S = Subtype.val ⁻¹' (β '' S) := by
        ext v
        exact ⟨fun ⟨p, hp, e⟩ ↦ ⟨p, hp, congrArg Subtype.val e⟩,
          fun ⟨p, hp, e⟩ ↦ ⟨p, hp, Subtype.ext e⟩⟩
      rw [je]
      exact (heβ.isOpenMap _ isOpen_univ).preimage continuous_subtypeVal⟩
  let k := Prod.map j (Subtype.val : T → Z)
  have hk : IsOpenEmbedding k := hj.prodMap ht.isOpen.isOpenEmbedding_subtypeVal
  have hsub : range (f ∘ k) ⊆ interior (range f) := by
    rintro _ ⟨⟨p, v⟩, rfl⟩
    have hu' : j p ∈ Subtype.val ⁻¹' W := (hβ p).1
    rw [he] at hu'
    exact hs ⟨interior_subset hu', interior_subset (hTV v.property)⟩
  have := isCompact_iff_compactSpace.mp ht.isClosed.isCompact
  refine ⟨T, inferInstance, f ∘ k, isCompact_iff_compactSpace.mp ht.isClosed.isCompact,
    inferInstance, inferInstance, ⟨⟨z, hz⟩⟩, hf.comp hk.isEmbedding, ?_⟩
  obtain ⟨L, hl, hle⟩ := hf.isInducing.isOpen_iff.mp hk.isOpen_range
  rw [range_comp, ← hle, image_preimage_eq_inter_range]
  have hle' : L ∩ range f ⊆ interior (range f) := by
    rw [← image_preimage_eq_inter_range, hle, ← range_comp]
    exact hsub
  rw [show L ∩ range f = L ∩ interior (range f) from
    Subset.antisymm (subset_inter inter_subset_left hle')
      (inter_subset_inter_right _ interior_subset)]
  exact hl.inter isOpen_interior

omit [CompactSpace X] [T2Space X] [MetrizableSpace X] in
/-- The local product conclusion of the first step in Prajs's question. The same compact
zero-dimensional transversal works at every point, with a prescribed central coordinate. -/
public theorem local_product {n : ℕ} (hX : IsMetricContinuum X)
    (h : IsHomogeneousSpace X)
    (hc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, IsTopologicalNManifold n ↥(connectedComponentIn U y)) :
    ∃ (T : Type) (_ : TopologicalSpace T) (t : T), CompactSpace T ∧
      ZeroDimensionalSpace T ∧ T2Space T ∧
      ∀ y : X, ∃ g : (Fin n → ℝ) × T → X, IsOpenEmbedding g ∧ g (0, t) = y := by
  obtain ⟨⟨hx, hcomp, -, ht2⟩, hmet⟩ := hX
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨U, hu, hxu, hall⟩ := hc x
  obtain ⟨M, hm, hxm, hmu⟩ := exists_compact_subset hu hxu
  let C := connectedComponentIn U x
  let v : C := ⟨x, mem_connectedComponentIn hxu⟩
  obtain ⟨L, hl, hv, ⟨e⟩⟩ := (hall x hxu).2.2 v
  let a := e ⟨v, hv⟩
  let φ : (Fin n → ℝ) → X := fun z ↦ (e.symm z).val.val
  have hφ : IsEmbedding φ :=
    IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal.comp e.symm.isEmbedding)
  have ha : φ a = x := by simp [φ, a, v]
  obtain ⟨r, hr, hrm⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    ((isOpen_interior.preimage hφ.continuous).mem_nhds
      (show a ∈ φ ⁻¹' interior M from by rw [mem_preimage, ha]; exact hxm))
  let B := φ '' closedBall a r
  have hb : IsCompact B := (isCompact_closedBall _ _).image hφ.continuous
  have hbc : IsPreconnected B := isPreconnected_closedBall.image φ hφ.continuous.continuousOn
  have hxb : x ∈ B := ⟨a, mem_closedBall_self hr.le, ha⟩
  obtain ⟨V, hvo, he⟩ := isOpen_induced_iff.mp
    (hl.isOpenMap_subtypeVal _ (e.symm.isOpenMap _ (isOpen_ball (x := a) (ε := r))))
  have hxv : x ∈ V := by
    change v ∈ Subtype.val ⁻¹' V
    rw [he]
    exact ⟨_, ⟨a, mem_ball_self hr, rfl⟩, by simp [a]⟩
  have hvc : V ∩ C ⊆ B := by
    rintro y ⟨hy, hyc⟩
    have hw : (⟨y, hyc⟩ : C) ∈ Subtype.val ⁻¹' V := hy
    rw [he] at hw
    obtain ⟨_, ⟨p, hp, rfl⟩, heq⟩ := hw
    exact ⟨p, ball_subset_closedBall hp, congrArg Subtype.val heq⟩
  obtain ⟨N, hn, hxn, hn'⟩ := exists_compact_subset (hvo.inter isOpen_interior) ⟨hxv, hxm⟩
  obtain ⟨Z, _, f, hz, hz0, hz2, hf, hxf⟩ :=
    chart_translates h hm hn hb hbc hxb hu hvo hvc hmu
      (hn'.trans inter_subset_left) (image_subset_iff.mpr hrm)
      ((hn'.trans inter_subset_right).trans interior_subset) hxn
  let E := (hφ.homeomorphImage (closedBall a r)).prodCongr (Homeomorph.refl Z)
  obtain ⟨T, _, g, ht, ht0, ht2', ⟨t⟩, hg⟩ := open_rectangle hr (hf.comp E.isEmbedding)
    (by rw [E.surjective.range_comp]; exact ⟨x, mem_interior_iff_mem_nhds.mpr hxf⟩)
  refine ⟨T, inferInstance, t, ht, ht0, ht2', fun y ↦ ?_⟩
  obtain ⟨k, hk⟩ := h (g (0, t)) y
  exact ⟨k ∘ g, k.isOpenEmbedding.comp hg, hk⟩


end TopologyByExample.OpenProblems.Resolved.TbeOp1638
namespace TopologyByExample.OpenProblems.Resolved.TbeOp1638

open Metric Box

private abbrev E (n : ℕ) := Fin n → ℝ

/-- Controlled extension in Euclidean space, with a compact zero-dimensional parameter.
Only the values of the extension on the inner compact set are prescribed. -/
@[expose] public def ControlledExtension (n : ℕ) : Prop :=
  ∀ (T : Type) [MetricSpace T] [CompactSpace T] [ZeroDimensionalSpace T]
    (A N : Set ((Fin n → ℝ) × T)), IsCompact A → IsCompact N → A ⊆ interior N →
    ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∀ f : (Fin n → ℝ) × T → (Fin n → ℝ),
      ContinuousOn f N → (∀ t, InjOn (fun b ↦ f (b,t)) {b | (b,t) ∈ N}) →
      (∀ z ∈ N, dist (f z) z.1 < δ) →
      ∃ g : (Fin n → ℝ) × T → (Fin n → ℝ), Continuous g ∧
        (∀ t, Bijective fun b ↦ g (b,t)) ∧ EqOn g f A ∧ (∀ z, dist (g z) z.1 < ε)

/-! ## Gluing compact families of slices

A family covers a compact set if each point lies on a slice. The whole slice may extend
outside that set. At each induction step we retain just the old slices meeting a smaller
compact set. Their graph remains compact by projection from the space of triples. -/

namespace Glue

variable {X T ι : Type} [MetricSpace X] [MetricSpace T] [Nonempty T] {n : ℕ}

private def graph (P : Set (Set X)) : Set (X × X) :=
  {z | ∃ S ∈ P, z.1 ∈ S ∧ z.2 ∈ S}

private def covers (P : Set (Set X)) (K : Set X) : Prop :=
  ∀ x ∈ K, ∃ S ∈ P, x ∈ S

private def fits (P : Set (Set X)) : Prop :=
  ∀ S ∈ P, ∀ U ∈ P, ∀ x ∈ S, x ∈ U → S = U

private noncomputable def inner (f : E n × T → X) : Set X :=
  f '' (ball 0 (3/4) ×ˢ univ)

private noncomputable def spot (f : E n × T → X) : Set X :=
  f '' (ball 0 (1/4) ×ˢ univ)

private def slice (f : E n × T → X) (r : Setoid T) (S : Set X) (x : X) : Prop :=
  S ⊆ core f ∧ BijOn (coord f) S {t | r.r (coord f x) t}

private def mesh (S : Set X) (ε : ℝ) : Prop := ∀ x ∈ S, ∀ y ∈ S, dist x y < ε

private structure Good (e : ι → E n × T → X) (r : ι → Setoid T) (P : Set (Set X))
    (ε : ℝ) : Prop where
  compact : IsCompact (graph P)
  agree : fits P
  small : ∀ S ∈ P, mesh S ε
  chart : ∀ S ∈ P, ∀ i, ∀ x ∈ S, x ∈ inner (e i) → slice (e i) (r i) S x

private structure Fine (e : ι → E n × T → X) (r : ι → Setoid T) (δ η : ℝ) : Prop where
  clopen : ∀ i t, IsClopen {u | (r i).r t u}
  small : ∀ i t u, (r i).r t u → dist t u < η
  transfer : ∀ i j S x, mesh S δ → x ∈ S → x ∈ inner (e j) →
    slice (e i) (r i) S x → slice (e j) (r j) S x

variable {e : ι → E n × T → X} {r : ι → Setoid T} {P Q : Set (Set X)}
  {ε δ η : ℝ} {K B : Set X}

omit [MetricSpace T] in
private theorem Good.trim [CompactSpace X] (hp : Good e r P ε) (hk : IsCompact K)
    (hc : covers P K) (hle : ε ≤ δ) :
    ∃ Q, Q ⊆ P ∧ Good e r Q δ ∧ covers Q K ∧ ∀ S ∈ Q, ∃ x ∈ S, x ∈ K := by
  let Q := {S | S ∈ P ∧ ∃ x ∈ S, x ∈ K}
  refine ⟨Q, fun _ h ↦ h.1, ⟨?_, fun _ h _ h' ↦ hp.agree _ h.1 _ h'.1,
    fun S h x hx y hy ↦ (hp.small S h.1 x hx y hy).trans_le hle,
    fun S h ↦ hp.chart S h.1⟩, ?_, fun _ h ↦ h.2⟩
  · let L := {z : X × X × X | z.1 ∈ K ∧ (z.1,z.2.1) ∈ graph P ∧ (z.1,z.2.2) ∈ graph P}
    have hl : IsClosed L := (hk.isClosed.preimage continuous_fst).inter
      ((hp.compact.isClosed.preimage (continuous_fst.prodMk continuous_snd.fst)).inter
        (hp.compact.isClosed.preimage (continuous_fst.prodMk continuous_snd.snd)))
    suffices graph Q = Prod.snd '' L by rw [this]; exact hl.isCompact.image continuous_snd
    ext ⟨y,z⟩
    constructor
    · rintro ⟨S, ⟨hs, x, hx, hk'⟩, hy, hz⟩
      exact ⟨(x,y,z), ⟨hk', ⟨S, hs, hx, hy⟩, ⟨S, hs, hx, hz⟩⟩, rfl⟩
    · rintro ⟨⟨x,y,z⟩, ⟨hk', ⟨S, hs, hx, hy⟩, ⟨U, hu, hx', hz⟩⟩, he⟩
      rw [← he]
      obtain rfl := hp.agree S hs U hu x hx hx'
      exact ⟨S, ⟨hs, x, hx, hk'⟩, hy, hz⟩
  · intro x hx
    obtain ⟨S, hs, h⟩ := hc x hx
    exact ⟨S, ⟨hs, x, h, hx⟩, h⟩

omit [MetricSpace T] in
private theorem Good.join (hp : Good e r P ε) (hq : Good e r Q ε)
    (h : ∀ S ∈ P, ∀ U ∈ Q, ∀ x ∈ S, x ∈ U → S = U) :
    Good e r (P ∪ Q) ε := by
  have he : graph (P ∪ Q) = graph P ∪ graph Q := by
    ext z
    simp only [graph, mem_ofPred_eq, mem_union]
    grind
  refine ⟨he.symm ▸ hp.compact.union hq.compact, ?_, ?_, ?_⟩
  · rintro S (hs|hs) U (hu|hu) x hx hx'
    · exact hp.agree S hs U hu x hx hx'
    · exact h S hs U hu x hx hx'
    · exact (h U hu S hs x hx' hx).symm
    · exact hq.agree S hs U hu x hx hx'
  · exact fun S hs ↦ hs.elim (hp.small S) (hq.small S)
  · exact fun S hs ↦ hs.elim (hp.chart S) (hq.chart S)

private theorem buffer (hk : IsCompact K) (hb : IsOpen B) (hs : K ⊆ B) :
    ∃ d > 0, ∀ x ∈ K, ∀ y, dist y x < d → y ∈ B := by
  obtain ⟨d, hd, h⟩ := hk.exists_thickening_subset_open hb hs
  exact ⟨d, hd, fun x hx y hy ↦ h (mem_thickening_iff.mpr ⟨x, hx, hy⟩)⟩

private theorem uniform {Y Z : Type} [MetricSpace Y] [MetricSpace Z]
    {F : Y → Z} {L : Set Y} (hl : IsCompact L) (hf : ContinuousOn F L)
    (hε : 0 < ε) :
    ∃ d > 0, ∀ x ∈ L, ∀ y ∈ L, dist x y < d → dist (F x) (F y) < ε :=
  Metric.uniformContinuousOn_iff.mp (hl.uniformContinuousOn_of_continuous hf) ε hε

omit [Nonempty T] in
private theorem representative (s : Setoid T) (ho : ∀ t, IsClopen {u | s.r t u}) :
    ∃ a : T → T, Continuous a ∧ (∀ t, s.r t (a t)) ∧ ∀ t u, s.r t u → a t = a u := by
  let a : T → T := fun t ↦ (Quotient.mk s t).out
  have he (t u) (h : s.r t u) : a t = a u := congrArg Quotient.out (Quotient.sound h)
  refine ⟨a, continuous_iff_continuousAt.mpr fun t ↦ ?_, fun t ↦
    s.symm (Quotient.exact (Quotient.out_eq _)), he⟩
  exact continuousAt_const.congr (show (fun _ ↦ a t) =ᶠ[𝓝 t] a from
    Filter.mem_of_superset ((ho t).isOpen.mem_nhds (s.refl t)) <| fun u hu ↦ he t u hu)

private theorem graph_choice {Y Z : Type} [MetricSpace Y] [MetricSpace Z] [Nonempty Z]
    {L : Set Y} {R : Set (Y × Z)} (hc : IsCompact R)
    (hu : ∀ x ∈ L, ∃! y, (x, y) ∈ R) (hs : ∀ z ∈ R, z.1 ∈ L) :
    ∃ f : Y → Z, ContinuousOn f L ∧ ∀ x ∈ L, (x,f x) ∈ R := by
  classical
  let f (x : Y) := if h : x ∈ L then (hu x h).choose else Classical.arbitrary Z
  have hf (x) (hx : x ∈ L) : (x, f x) ∈ R := by
    rw [show f x = _ from dite_eq_left hx]
    exact (hu x hx).choose_spec.1
  have := isCompact_iff_compactSpace.mp hc
  let g : R → L := fun z ↦ ⟨z.val.1, hs z.val z.property⟩
  have hg : Continuous g := continuous_subtypeVal.fst.subtype_mk _
  have ho : Surjective g := fun x ↦ ⟨⟨_, hf x.val x.property⟩, rfl⟩
  refine ⟨f, ?_, hf⟩
  rw [continuousOn_iff_continuous_domRestrict,
    (IsQuotientMap.of_surjective_continuous ho hg).continuous_iff]
  exact continuous_subtypeVal.snd.congr fun z ↦
    (hu _ (hs z.val z.property)).unique z.property (hf _ (hs z.val z.property))

variable [CompactSpace T] {i : ι} {N : Set (E n × T)} {a : T → T}

omit [CompactSpace T] in
-- An old slice determines a map from the representative plaque to any other one.
-- Compactness of the graph makes the map continuous in both coordinates.
private theorem previous (hf : IsOpenEmbedding (e i)) (hp : Good e r P ε) (hc : covers P B)
    (ha : Continuous a) (har : ∀ t, (r i).r t (a t))
    (hn : IsCompact N) (hs : ∀ z ∈ N, e i (z.1, a z.2) ∈ B ∩ inner (e i)) :
    ∃ f : E n × T → E n, ContinuousOn f N ∧
      (∀ t, InjOn (fun b ↦ f (b,t)) {b | (b,t) ∈ N}) ∧
      ∀ z ∈ N, (f z, z.2) ∈ closedBall (0 : E n) 1 ×ˢ (univ : Set T) ∧
        (e i (z.1, a z.2), e i (f z, z.2)) ∈ graph P := by
  let R := {z : (E n × T) × E n | (z.1 ∈ N ∧ z.2 ∈ closedBall 0 1) ∧
    (e i (z.1.1, a z.1.2), e i (z.2, z.1.2)) ∈ graph P}
  have hr : IsCompact R :=
    (hn.prod (isCompact_closedBall 0 1)).inter_right
      (hp.compact.isClosed.preimage ((hf.continuous.comp
        (continuous_fst.fst.prodMk (ha.comp continuous_fst.snd))).prodMk
          (hf.continuous.comp (continuous_snd.prodMk continuous_fst.snd))))
  have hu (z) (hz : z ∈ N) : ∃! b, (z,b) ∈ R := by
    obtain ⟨S,hS,hx⟩ := hc _ (hs z hz).1
    obtain ⟨hsub,hbij⟩ := hp.chart S hS i _ hx (hs z hz).2
    obtain ⟨y,hy,he⟩ := hbij.surjOn (show (r i).r (coord (e i) (e i (z.1, a z.2))) z.2 by
      rw [Box.apply _ hf]; exact (r i).symm (har _))
    obtain ⟨⟨b,t⟩,hb,rfl⟩ := hsub hy
    rw [Box.apply _ hf] at he
    subst t
    refine ⟨b, ⟨⟨hz, hb.1⟩, S, hS, hx, hy⟩, ?_⟩
    rintro b' ⟨-, U, hU, hx', hy'⟩
    obtain rfl := hp.agree S hS U hU _ hx hx'
    exact congrArg Prod.fst (hf.injective (hbij.injOn hy' hy (by
      dsimp only; rw [Box.apply _ hf, Box.apply _ hf])))
  obtain ⟨f, hcont, h⟩ := graph_choice hr hu (fun _ hz ↦ hz.1.1)
  refine ⟨f, hcont, ?_, fun z hz ↦ ⟨⟨(h _ hz).1.2, mem_univ _⟩, (h _ hz).2⟩⟩
  intro t b hb c hc' he
  obtain ⟨S, hS, hx, hy⟩ := (h (b,t) hb).2
  obtain ⟨U, hU, hx', hy'⟩ := (h (c,t) hc').2
  dsimp only at hy hy' he
  rw [he] at hy
  obtain rfl := hp.agree S hS U hU _ hy hy'
  exact congrArg Prod.fst (hf.injective ((hp.chart _ hS i _ hx (hs _ hb).2).2.injOn hx hx'
    (by dsimp only; rw [Box.apply _ hf, Box.apply _ hf])))

omit [CompactSpace T] [Nonempty T] in
private theorem closed_rel (s : Setoid T) (ho : ∀ t, IsClopen {u | s.r t u}) :
    IsClosed {z : T × T | s.r z.1 z.2} := by
  obtain ⟨a,ha,hh,he⟩ := representative s ho
  convert isClosed_eq (ha.comp (continuous_fst (Y := T))) (ha.comp continuous_snd) using 1
  ext ⟨t,u⟩
  exact ⟨he t u, fun h ↦ s.trans (hh t) (by change a t = a u at h; rw [h]; exact s.symm (hh u))⟩

private def cell (f : E n × T → X) (s : Setoid T) (b : E n) (t : T) : Set X :=
  (fun u ↦ f (b, u)) '' {u | s.r t u}

private noncomputable def cells (f : E n × T → X) (s : Setoid T) : Set (Set X) :=
  {S | ∃ b ∈ closedBall (0 : E n) (1/2), ∃ t, S = cell f s b t}

omit [Nonempty T] in
private theorem compact_cells {f : E n × T → X} {s : Setoid T} (hf : Continuous f)
    (ho : ∀ t, IsClopen {u | s.r t u}) : IsCompact (graph (cells f s)) := by
  let R := closedBall (0 : E n) (1/2) ×ˢ {z : T × T | s.r z.1 z.2}
  let F := fun z : E n × T × T ↦ (f (z.1, z.2.1), f (z.1, z.2.2))
  suffices graph (cells f s) = F '' R by
    rw [this]
    exact ((isCompact_closedBall _ _).prod (closed_rel s ho).isCompact).image
      ((hf.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk
        (hf.comp (continuous_fst.prodMk continuous_snd.snd)))
  ext z
  constructor
  · rintro ⟨_, ⟨b, hb, t, rfl⟩, ⟨u, hu, he⟩, ⟨v, hv, he'⟩⟩
    exact ⟨(b,u,v), ⟨hb, s.trans (s.symm hu) hv⟩, Prod.ext he he'⟩
  · rintro ⟨⟨b,u,v⟩, ⟨hb, huv⟩, rfl⟩
    exact ⟨_, ⟨b,hb,u,rfl⟩, ⟨u, s.refl u, rfl⟩, ⟨v, huv, rfl⟩⟩

omit [MetricSpace X] [MetricSpace T] [CompactSpace T] [Nonempty T] in
private theorem fits_cells {f : E n × T → X} {s : Setoid T} (hf : Injective f) :
    fits (cells f s) := by
  rintro _ ⟨b,-,t,rfl⟩ _ ⟨c,-,w,rfl⟩ _ ⟨u,hu,rfl⟩ ⟨v,hv,he⟩
  obtain ⟨rfl,rfl⟩ := Prod.mk.inj (hf he)
  have h := s.trans hu (s.symm hv)
  exact congrArg (image _) (Set.ext fun z ↦ ⟨s.trans (s.symm h), s.trans h⟩)

variable {g : E n × T → E n}

private theorem new_cells (hf : IsOpenEmbedding (e i)) (hr : Fine e r δ η)
    (hε : ε ≤ δ) (hg : Continuous g) (hi : ∀ t, Bijective fun b ↦ g (b, t))
    (hd : ∀ z, dist (g z) z.1 < (1 / 4 : ℝ))
    (hm : ∀ b ∈ closedBall (0 : E n) (1 / 2), ∀ t u, (r i).r t u →
      dist (e i (g (b, t), t)) (e i (g (b, u), u)) < ε) :
    let f := fun z : E n × T ↦ e i (g z, z.2)
    Good e r (cells f (r i)) ε ∧ covers (cells f (r i)) (spot (e i)) := by
  intro f
  have hinj : Injective f := by
    rintro ⟨b,t⟩ ⟨c,u⟩ he
    obtain ⟨he',htu⟩ := Prod.mk.inj (hf.injective he)
    change t = u at htu
    subst u
    exact Prod.ext ((hi t).1 he') rfl
  have hmesh : ∀ S ∈ cells f (r i), mesh S ε := by
    rintro _ ⟨b,hb,t,rfl⟩ _ ⟨u,hu,rfl⟩ _ ⟨v,hv,rfl⟩
    exact hm b hb u v ((r i).trans ((r i).symm hu) hv)
  have hc : ∀ b t, Box.coord (e i) (f (b,t)) = t := fun b t ↦ Box.apply _ hf _ _
  refine ⟨⟨compact_cells (hf.continuous.comp (hg.prodMk continuous_snd)) (hr.clopen i),
    fits_cells hinj, hmesh, ?_⟩, ?_⟩
  · rintro S hs j x hx hxi
    refine hr.transfer i j S x (fun y hy z hz ↦ (hmesh S hs y hy z hz).trans_le hε) hx hxi ?_
    obtain ⟨b,hb,t,rfl⟩ := hs
    obtain ⟨u,hu,rfl⟩ := hx
    refine ⟨?_, ?_, ?_, ?_⟩
    · rintro _ ⟨v,_,rfl⟩
      refine mem_image_of_mem _ ⟨mem_closedBall.mpr ?_, mem_univ _⟩
      change dist (g (b,v)) 0 ≤ 1
      linarith [dist_triangle (g (b,v)) b 0, mem_closedBall.mp hb,
        show dist (g (b,v)) b < 1/4 from hd (b,v)]
    · rintro _ ⟨v,hv,rfl⟩
      change (r i).r (coord (e i) (f (b,u))) (coord (e i) (f (b,v)))
      rw [hc, hc]
      exact (r i).trans ((r i).symm hu) hv
    · rintro _ ⟨v,_,rfl⟩ _ ⟨w,_,rfl⟩ he
      dsimp only at he
      rw [hc,hc] at he
      rw [he]
    · intro v hv
      change (r i).r (coord (e i) (f (b,u))) v at hv
      rw [hc] at hv
      exact ⟨_, ⟨v,(r i).trans hu hv,rfl⟩, hc b v⟩
  · rintro _ ⟨⟨b,t⟩,⟨hb,_⟩,rfl⟩
    obtain ⟨c,hc'⟩ := (hi t).2 b
    change g (c,t) = b at hc'
    have hcb : dist b c < 1/4 := hc' ▸ (show dist (g (c,t)) c < 1/4 from hd _)
    have hmem : c ∈ closedBall (0 : E n) (1/2) := by
      rw [mem_closedBall]
      linarith [dist_triangle c b 0, dist_comm b c, show dist b 0 < 1/4 from hb]
    exact ⟨_, ⟨c,hmem,t,rfl⟩, ⟨t,(r i).refl t,congrArg (e i) (Prod.ext hc' rfl)⟩⟩

omit [MetricSpace T] [CompactSpace T] in
private theorem agree_cells {F : E n × T → X}
    (hp : Good e r P ε) (hq : Good e r (cells F (r i)) ε)
    (hs : ∀ b ∈ closedBall (0 : E n) (1 / 2), ∀ t, F (b, t) ∈ inner (e i))
    (h : ∀ S ∈ P, ∀ b ∈ closedBall (0 : E n) (1 / 2), ∀ t, F (b, t) ∈ S →
      ∀ u, (r i).r t u → ∃ x, (x, F (b, t)) ∈ graph P ∧ (x, F (b, u)) ∈ graph P) :
    ∀ S ∈ P, ∀ U ∈ cells F (r i), ∀ x ∈ S, x ∈ U → S = U := by
  rintro S hS _ ⟨b,hb,t,rfl⟩ _ hx ⟨v,hv,rfl⟩
  have hsub : cell F (r i) b t ⊆ S := by
    rintro _ ⟨u, hu, rfl⟩
    obtain ⟨x, ⟨V, hV, hxV, ht⟩, ⟨W, hW, hxW, hu'⟩⟩ :=
      h S hS b hb v hx u ((r i).trans ((r i).symm hv) hu)
    obtain rfl := hp.agree _ hS _ hV _ hx ht
    obtain rfl := hp.agree _ hS _ hW _ hxV hxW
    exact hu'
  have h₁ := (hp.chart S hS i _ hx (hs _ hb v)).2
  have h₂ := (hq.chart _ ⟨b,hb,t,rfl⟩ i _ ⟨v,hv,rfl⟩ (hs _ hb v)).2
  refine Subset.antisymm (fun y hy ↦ ?_) hsub
  obtain ⟨z, hz, he⟩ := h₂.surjOn (h₁.mapsTo hy)
  exact h₁.injOn (hsub hz) hy he ▸ hz


omit [MetricSpace X] [MetricSpace T] [Nonempty T] [CompactSpace T] in
private theorem inner_mem {b : E n} {t : T} (hb : b ∈ closedBall 0 (1 / 2))
    (hd : dist (g (b, t)) b < 1 / 4) : e i (g (b, t),t) ∈ inner (e i) := by
  refine mem_image_of_mem _ ⟨mem_ball.mpr ?_, mem_univ _⟩
  change dist (g (b,t)) 0 < 3/4
  linarith [mem_closedBall.mp hb, dist_triangle (g (b,t)) b 0]

variable [CompactSpace X] [ZeroDimensionalSpace T]

-- The new family extends the maps from the previous lemma on a compact neighbourhood
-- of the overlap. All scales precede the choice of transverse partitions.
private theorem step (hEK : ControlledExtension n) (hf : IsOpenEmbedding (e i))
    (hk : IsCompact K) (hB : K ⊆ interior B) (hε : 0 < ε) (hle : ε ≤ δ) :
    ∃ d > 0, ∃ m > 0, ∀ r : ι → Setoid T, Fine e r δ m →
      ∀ P, Good e r P d → covers P B →
        ∃ Q, Good e r Q ε ∧ covers Q (K ∪ spot (e i)) := by
  let D := closedBall (0 : E n) 1 ×ˢ (univ : Set T)
  have hD : IsCompact D := (isCompact_closedBall _ _).prod isCompact_univ
  let L := closedBall (0 : E n) (1/2) ×ˢ (univ : Set T)
  have hL : IsCompact L := (isCompact_closedBall _ _).prod isCompact_univ
  have hLD : L ⊆ D := Set.prod_mono (closedBall_subset_closedBall (by norm_num)) Subset.rfl
  obtain ⟨C,hC,hKC,hCB⟩ := exists_compact_between hk isOpen_interior hB
  let A := L ∩ e i ⁻¹' C
  have hA : IsCompact A := hL.inter_right (hC.isClosed.preimage hf.continuous)
  let O := (ball (0 : E n) (3/4) ×ˢ (univ : Set T)) ∩ e i ⁻¹' interior B
  have hopen : IsOpen O := (isOpen_ball.prod isOpen_univ).inter
    (isOpen_interior.preimage hf.continuous)
  have hAO : A ⊆ O := fun z hz ↦
    ⟨⟨closedBall_subset_ball (by norm_num) hz.1.1, mem_univ _⟩, hCB hz.2⟩
  obtain ⟨N,hN,hAN,hNO⟩ := exists_compact_between hA hopen hAO
  obtain ⟨m₁,hm₁,h₁⟩ := buffer hN hopen hNO
  obtain ⟨s,hs,h₂⟩ := buffer hk isOpen_interior hKC
  obtain ⟨c,hc,h₃⟩ := uniform hD hf.continuous.continuousOn
    (lt_min (half_pos hε) (half_pos hs))
  let l := min (1/4) (c/2)
  obtain ⟨q,hq,h₄⟩ := hEK T A N hA hN hAN l (lt_min (by norm_num) (half_pos hc))
  have inv : ContinuousOn (invFun (e i)) (core (e i)) := by
    intro x hx
    obtain ⟨z,_,rfl⟩ := hx
    apply ContinuousAt.continuousWithinAt
    rw [ContinuousAt, ← hf.map_nhds_eq, tendsto_map'_iff,
      (leftInverse_invFun hf.injective).id, leftInverse_invFun hf.injective z]
    exact tendsto_id
  obtain ⟨d,hd,h₅⟩ := uniform (hD.image hf.continuous) inv hq
  refine ⟨min d (min ε (s/2)), lt_min hd (lt_min hε (half_pos hs)),
    min m₁ c, lt_min hm₁ hc, fun r hr P hp hcov ↦ ?_⟩
  obtain ⟨a,ha,har,hae⟩ := representative (r i) (hr.clopen i)
  have hn (z) (hz : z ∈ N) : e i (z.1,a z.2) ∈ B ∩ inner (e i) := by
    have hx : (z.1, a z.2) ∈ O := by
      apply h₁ _ hz
      rw [Prod.dist_eq, dist_self, max_lt_iff, dist_comm (a z.2)]
      exact ⟨hm₁, (hr.small i _ _ (har z.2)).trans_le (min_le_left _ _)⟩
    exact ⟨interior_subset hx.2, mem_image_of_mem _ hx.1⟩
  obtain ⟨f,hf',hi,hfG⟩ := previous hf hp hcov ha har hN hn
  have hq' (z) (hz : z ∈ N) : dist (f z) z.1 < q := by
    obtain ⟨hD',S,hS,hx,hy⟩ := hfG z hz
    have hD'' : (z.1,a z.2) ∈ D :=
      ⟨ball_subset_closedBall (ball_subset_ball (by norm_num) (hNO hz).1.1), mem_univ _⟩
    have ht := h₅ _ (mem_image_of_mem _ hD') _ (mem_image_of_mem _ hD'')
      ((hp.small _ hS _ hy _ hx).trans_le (min_le_left _ _))
    rw [leftInverse_invFun hf.injective _, leftInverse_invFun hf.injective _,
      Prod.dist_eq] at ht
    exact (max_lt_iff.mp ht).1
  obtain ⟨g,hg,hgi,hge,hgd⟩ := h₄ f hf' hi hq'
  let F := fun z : E n × T ↦ e i (g z, z.2)
  have hq₁ (z) : dist (g z) z.1 < 1/4 := (lt_min_iff.mp (hgd z)).1
  have hq₂ (z) : dist (g z) z.1 < c/2 := (lt_min_iff.mp (hgd z)).2
  have hF (b) (hb : b ∈ closedBall (0 : E n) (1/2)) (t) : F (b,t) ∈ inner (e i) :=
    inner_mem hb (hq₁ _)
  have hdF (b) (hb : b ∈ closedBall (0 : E n) (1/2)) (t) : (g (b,t), t) ∈ D := by
    refine ⟨mem_closedBall.mpr ?_, mem_univ _⟩
    linarith [mem_closedBall.mp hb, dist_triangle (g (b,t)) b 0,
      show dist (g (b,t)) b < 1/4 from hq₁ _]
  have hclose (b) (hb : b ∈ closedBall (0 : E n) (1/2)) (t u) (htu : (r i).r t u) :
      dist (F (b,t)) (F (b,u)) < ε ∧ dist (e i (b,u)) (F (b,t)) < s/2 := by
    have hu := (hr.small i _ _ htu).trans_le (min_le_right _ _)
    have ht : dist (g (b,t)) b < c/2 := hq₂ _
    have hv : dist (g (b,u)) b < c/2 := hq₂ _
    have ht' : dist (g (b,t)) (g (b,u)) < c := by
      linarith [dist_triangle_right (g (b,t)) (g (b,u)) b]
    refine ⟨((h₃ _ (hdF _ hb t) _ (hdF _ hb u) (by
      rw [Prod.dist_eq]
      exact max_lt ht' hu)).trans_le (min_le_left _ _)).trans (half_lt_self hε), ?_⟩
    rw [dist_comm]
    exact (h₃ _ (hdF _ hb t) _ (hLD ⟨hb,mem_univ u⟩) (by
      rw [Prod.dist_eq]; exact max_lt (ht.trans (half_lt_self hc)) hu)).trans_le
        (min_le_right _ _)
  obtain ⟨hqG,hqC⟩ := new_cells hf hr hle hg hgi hq₁
    (fun b hb t u ht ↦ (hclose b hb t u ht).1)
  obtain ⟨R,hRP,hRG,hRC,hRK⟩ := hp.trim hk (fun x hx ↦ hcov x (interior_subset (hB hx)))
    ((min_le_right _ _).trans (min_le_left _ _))
  refine ⟨R ∪ cells F (r i), hRG.join hqG (agree_cells hRG hqG hF ?_), ?_⟩
  · intro S hS b hb t ht u htu
    obtain ⟨x,hx,hxK⟩ := hRK S hS
    have hA' (v) (hv : (r i).r t v) : (b,v) ∈ A := by
      refine ⟨⟨hb, mem_univ v⟩, mem_preimage.mpr (interior_subset (h₂ x hxK (e i (b,v)) ?_))⟩
      exact (dist_triangle _ (F (b,t)) x).trans_lt (by
        have ht' := (hp.small _ (hRP hS) _ ht _ hx).trans_le
          ((min_le_right _ _).trans (min_le_right _ _))
        linarith [(hclose _ hb t v hv).2])
    have hgraph (v) (hv : (r i).r t v) : (e i (b,a t),F (b,v)) ∈ graph R := by
      have hz := (hfG (b,v) (interior_subset (hAN (hA' v hv)))).2
      dsimp only at hz
      rw [← hae t v hv, ← hge (hA' v hv)] at hz
      obtain ⟨U,hU,hxU,hvU⟩ := hz
      have hz' := (hfG (b,t) (interior_subset (hAN (hA' t ((r i).refl _))))).2
      dsimp only at hz'
      rw [← hge (hA' t ((r i).refl _))] at hz'
      obtain ⟨V,hV,hxV,htV⟩ := hz'
      obtain rfl := hp.agree _ (hRP hS) _ hV _ ht htV
      obtain rfl := hp.agree _ (hRP hS) _ hU _ hxV hxU
      exact ⟨S,hS,hxV,hvU⟩
    exact ⟨_,hgraph _ ((r i).refl t),hgraph _ htu⟩
  · rintro x (hx|hx)
    · obtain ⟨S,hS,hy⟩ := hRC x hx
      exact ⟨S,Or.inl hS,hy⟩
    · obtain ⟨S,hS,hy⟩ := hqC x hx
      exact ⟨S,Or.inr hS,hy⟩

omit [CompactSpace X] [CompactSpace T] [ZeroDimensionalSpace T] [Nonempty T]
  [MetricSpace X] [MetricSpace T] in
private theorem spot_sub (f : E n × T → X) : spot f ⊆ inner f :=
  image_mono (Set.prod_mono (ball_subset_ball (by norm_num)) Subset.rfl)

omit [CompactSpace X] [CompactSpace T] [ZeroDimensionalSpace T] [Nonempty T] in
private theorem spot_open {f : E n × T → X} (hf : IsOpenEmbedding f) : IsOpen (spot f) :=
  hf.isOpenMap _ (isOpen_ball.prod isOpen_univ)

omit [CompactSpace X] [CompactSpace T] [ZeroDimensionalSpace T] in
private theorem Fine.mono (h : Fine e r δ η) (h' : η ≤ ε) : Fine e r δ ε :=
  ⟨h.clopen, fun i t u htu ↦ (h.small i t u htu).trans_le h', h.transfer⟩

omit [CompactSpace X] [CompactSpace T] [ZeroDimensionalSpace T] [MetricSpace T] in
private theorem Good.mono (h : Good e r P ε) (h' : ε ≤ δ) : Good e r P δ :=
  ⟨h.compact, h.agree, fun S hs x hx y hy ↦ (h.small S hs x hx y hy).trans_le h', h.chart⟩

-- Shrink the compact portion covered by the first boxes before attaching the next one.
private theorem build (hEK : ControlledExtension n) (he : ∀ i, IsOpenEmbedding (e i))
    (J : Finset ι) (hk : IsCompact K) (hcover : K ⊆ ⋃ i ∈ J, spot (e i))
    (hε : 0 < ε) (hle : ε ≤ δ) :
    ∃ m > 0, ∀ r : ι → Setoid T, Fine e r δ m → ∃ P, Good e r P ε ∧ covers P K := by
  classical
  induction J using Finset.induction_on generalizing K ε with
  | empty =>
    have hk' : K = ∅ := by simpa using hcover
    subst K
    refine ⟨1, zero_lt_one, fun r _ ↦ ⟨∅, ⟨?_, ?_, ?_, ?_⟩, ?_⟩⟩ <;>
      simp [graph, fits, covers]
  | @insert i J _ ih =>
    have hold : K \ spot (e i) ⊆ ⋃ j ∈ J, spot (e j) := by
      rintro x ⟨hx, hx'⟩
      obtain ⟨j,hj,hxj⟩ := mem_iUnion₂.mp (hcover hx)
      rcases Finset.mem_insert.mp hj with rfl|hj'
      · exact False.elim (hx' hxj)
      · exact mem_iUnion₂.mpr ⟨j,hj',hxj⟩
    have hk' := hk.diff (spot_open (he i))
    obtain ⟨C,hC,hKC,hCB⟩ := exists_compact_between hk'
      (isOpen_biUnion fun j _ ↦ spot_open (he j)) hold
    obtain ⟨d,hd,m,hm,hstep⟩ := step hEK (he i) hk' hKC hε hle
    obtain ⟨q,hq,hprev⟩ := ih hC hCB (lt_min hd hε) ((min_le_right _ _).trans hle)
    refine ⟨min m q, lt_min hm hq, fun r hr ↦ ?_⟩
    obtain ⟨P,hP,hcov⟩ := hprev r (hr.mono (min_le_right _ _))
    obtain ⟨Q,hQ,hcov'⟩ := hstep r (hr.mono (min_le_left _ _)) P
      (hP.mono (min_le_left _ _)) hcov
    exact ⟨Q,hQ,fun x hx ↦ hcov' x (by by_cases h : x ∈ spot (e i) <;> simp [h,hx])⟩

omit [CompactSpace X] [ZeroDimensionalSpace T] [Nonempty T] in
private theorem patches (he : ∀ i, IsOpenEmbedding (e i))
    (U : ∀ i j, ↥(core (e i) ∩ core (e j)) → Set X)
    (hu : ∀ i j x, U i j x ∈ 𝓝 x.val) (i j : ι) :
    ∃ d > 0, ∀ S, mesh S d → S ⊆ core (e i) → ∀ x ∈ S, x ∈ inner (e j) →
      ∃ z, S ⊆ U i j z ∩ (core (e i) ∩ core (e j)) := by
  let C := core (e i) ∩ e j '' (closedBall 0 (3/4) ×ˢ univ)
  have hc : IsCompact C := (Box.compact_core (he i)).inter
    (((isCompact_closedBall _ _).prod isCompact_univ).image (he j).continuous)
  let V := e j '' (ball 0 1 ×ˢ univ)
  have ho : IsOpen V := (he j).isOpenMap _ (isOpen_ball.prod isOpen_univ)
  have hs : V ⊆ core (e j) := image_mono (Set.prod_mono ball_subset_closedBall Subset.rfl)
  have ht : C ⊆ V := inter_subset_right.trans
    (image_mono (Set.prod_mono (closedBall_subset_ball (by norm_num)) Subset.rfl))
  have hcv : C ⊆ ⋃ z, interior (U i j z) ∩ V := fun x hx ↦ mem_iUnion.mpr
    ⟨⟨x,hx.1,hs (ht hx)⟩, mem_interior_iff_mem_nhds.mpr (hu i j ⟨x,hx.1,hs (ht hx)⟩),ht hx⟩
  obtain ⟨d, hd, h⟩ := lebesgue_number_lemma_of_metric hc (fun _ ↦ isOpen_interior.inter ho) hcv
  refine ⟨d,hd,fun S hm hS x hx hx' ↦ ?_⟩
  obtain ⟨z,hz⟩ := h x ⟨hS hx,image_mono (Set.prod_mono ball_subset_closedBall Subset.rfl) hx'⟩
  refine ⟨z,fun y hy ↦ ?_⟩
  have hy' := hz (mem_ball.mpr (hm y hy x hx))
  exact ⟨interior_subset hy'.1,hS hy,hs hy'.2⟩

private theorem fine [Finite ι] (h : IsHomogeneousSpace X)
    (he : ∀ i, IsOpenEmbedding (e i)) :
    ∃ d > 0, ∀ m > 0, ∃ r, Fine e r d m := by
  classical
  obtain ⟨U,hu,hp⟩ := Box.partitions h e he
  choose a ha hpatch using patches he U hu
  have ha' : ∀ᶠ d in 𝓝[>] (0 : ℝ), ∀ i j, d < a i j :=
    eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦
      mem_nhdsWithin_of_mem_nhds (gt_mem_nhds (ha i j))
  have hpos : ∀ᶠ d in 𝓝[>] (0 : ℝ), 0 < d := self_mem_nhdsWithin
  obtain ⟨d,hd,hsmall⟩ := (hpos.and ha').exists
  refine ⟨d,hd,fun m hm ↦ ?_⟩
  choose V hv hv' using fun t : T ↦ (nhds_basis_isClopen t).mem_iff.mp
    (ball_mem_nhds t (half_pos hm))
  obtain ⟨J,hJ⟩ := isCompact_univ.elim_finite_subcover V (fun t ↦ (hv t).1.isOpen)
    (fun t _ ↦ mem_iUnion.mpr ⟨t,(hv t).2⟩)
  obtain ⟨r,hr,hr',hmove⟩ := hp (J.image V) (by
    intro L hL
    obtain ⟨t,-,rfl⟩ := Finset.mem_image.mp hL
    exact (hv t).1)
  refine ⟨r,fun i ↦ (hr i).2, ?_, ?_⟩
  · intro i t u htu
    obtain ⟨v,hv,ht⟩ := mem_iUnion₂.mp (hJ (mem_univ t))
    have hu' := hr' i _ (Finset.mem_image_of_mem V hv) t u htu ht
    linarith [dist_triangle_right t u v, mem_ball.mp (hv' v ht), mem_ball.mp (hv' v hu')]
  · intro i j S x hmesh hx hx' hslice
    obtain ⟨z,hz⟩ := hpatch i j S
      (fun y hy w hw ↦ (hmesh y hy w hw).trans (hsmall i j)) hslice.1 x hx hx'
    exact ⟨fun y hy ↦ (hz hy).2.2,hmove i j z S hz x hx hslice.2⟩

omit [CompactSpace X] [CompactSpace T] [ZeroDimensionalSpace T] [MetricSpace T] in
private theorem rel (hp : Good e r P ε) (hc : covers P univ) :
    ∃ R : Setoid X, IsClosed {z : X × X | R z.1 z.2} ∧
      ∀ x, Quotient.mk R ⁻¹' {Quotient.mk R x} ∈ P := by
  let R : Setoid X :=
    { r := fun x y ↦ (x,y) ∈ graph P
      iseqv :=
        { refl := by
            intro x
            obtain ⟨S,hS,hx⟩ := hc x (mem_univ _)
            exact ⟨S,hS,hx,hx⟩
          symm := by
            rintro _ _ ⟨S,hS,hx,hy⟩
            exact ⟨S,hS,hy,hx⟩
          trans := by
            rintro x y z ⟨S,hS,hx,hy⟩ ⟨U,hU,hy',hz⟩
            obtain rfl := hp.agree _ hS _ hU _ hy hy'
            exact ⟨S,hS,hx,hz⟩ } }
  refine ⟨R,hp.compact.isClosed, fun x ↦ ?_⟩
  obtain ⟨S,hS,hx⟩ := hc x (mem_univ _)
  suffices Quotient.mk R ⁻¹' {Quotient.mk R x} = S by rwa [this]
  ext y
  refine ⟨fun h ↦ ?_,fun hy ↦ Quotient.sound (show R.r y x from ⟨S,hS,hy,hx⟩)⟩
  obtain ⟨U,hU,hy,hx'⟩ := Quotient.exact (show Quotient.mk R y = Quotient.mk R x from h)
  obtain rfl := hp.agree _ hS _ hU _ hx hx'
  exact hy

omit [CompactSpace X] in
-- In a clopen piece of the transversal, the entire fibre is a graph.
private theorem restrict (hf : IsOpenEmbedding (e i)) (hp : Good e r P ε)
    (hr : ∀ t, IsClopen {u | (r i).r t u}) (R : Setoid X)
    (hR : ∀ x, Quotient.mk R ⁻¹' {Quotient.mk R x} ∈ P)
    (x : X) (hx : x ∈ spot (e i)) :
    ∃ (F : Type) (_ : TopologicalSpace F) (_ : CompactSpace F) (_ : Nonempty F)
      (_ : TotallySeparatedSpace F) (f : (Fin n → ℝ) × F → X), IsOpenEmbedding f ∧
        ∀ᶠ y in 𝓝 x, Quotient.mk R ⁻¹' {Quotient.mk R y} ⊆ core f ∧
          BijOn (coord f) (Quotient.mk R ⁻¹' {Quotient.mk R y}) univ := by
  let C := {t | (r i).r (coord (e i) x) t}
  have ho : IsClopen C := hr _
  have := isCompact_iff_compactSpace.mp ho.isClosed.isCompact
  have : Nonempty C := ⟨⟨_,(r i).refl _⟩⟩
  let f : E n × C → X := fun z ↦ e i (z.1,z.2.val)
  have hfo : IsOpenEmbedding f :=
    hf.comp (IsOpenEmbedding.id.prodMap ho.isOpen.isOpenEmbedding_subtypeVal)
  have hx' : x ∈ range f := by
    obtain ⟨⟨b,t⟩,_,he⟩ := hx
    have ht : t ∈ C := by
      change (r i).r (coord (e i) x) t
      rw [← he, Box.apply _ hf]
    exact ⟨(b,⟨t,ht⟩), he⟩
  have heq (y) (hy : y ∈ range f) : (coord f y).val = coord (e i) y := by
    obtain ⟨⟨b,t⟩,rfl⟩ := hy
    rw [Box.apply _ hfo]
    exact (Box.apply _ hf b t.val).symm
  refine ⟨C,inferInstance,inferInstance,inferInstance,inferInstance,f,hfo,?_⟩
  filter_upwards [(spot_open hf).mem_nhds hx,hfo.isOpen_range.mem_nhds hx'] with y hy hy'
  let S := Quotient.mk R ⁻¹' {Quotient.mk R y}
  obtain ⟨hsub,hbij⟩ := hp.chart S (hR y) i y (mem_preimage.mpr rfl) (spot_sub _ hy)
  have hxy : (r i).r (coord (e i) x) (coord (e i) y) :=
    heq y hy' ▸ (coord f y).property
  have hsub' : S ⊆ core f := by
    intro z hz
    obtain ⟨⟨b,t⟩,hb,he⟩ := hsub hz
    have ht : t ∈ C := by
      have ht := hbij.mapsTo hz
      rw [← he, Box.apply _ hf] at ht
      exact (r i).trans hxy ht
    exact ⟨(b,⟨t,ht⟩),⟨hb.1,mem_univ _⟩,he⟩
  have hcoord (z) (hz : z ∈ S) := heq z (image_subset_range _ _ (hsub' hz))
  refine ⟨hsub',mapsTo_univ _ _,fun z hz w hw h ↦ hbij.injOn hz hw ?_, ?_⟩
  · rw [← hcoord z hz, ← hcoord w hw,h]
  · intro t _
    obtain ⟨z,hz,ht⟩ := hbij.surjOn ((r i).trans ((r i).symm hxy) t.property)
    exact ⟨z,hz,Subtype.ext ((hcoord z hz).trans ht)⟩

private theorem glued (hEK : ControlledExtension n) (h : IsHomogeneousSpace X)
    (t : T) (hh : ∀ y : X, ∃ g : (Fin n → ℝ) × T → X, IsOpenEmbedding g ∧ g (0, t) = y) :
    ∃ R : Setoid X, IsClosed {z : X × X | R z.1 z.2} ∧ Transversal.Slices (Quotient.mk R) n := by
  classical
  choose e he hy using hh
  obtain ⟨J,hJ⟩ := isCompact_univ.elim_finite_subcover (fun i ↦ spot (e i))
    (fun i ↦ spot_open (he i)) (fun x _ ↦ mem_iUnion.mpr
      ⟨x,⟨(0,t),⟨mem_ball_self (by norm_num),mem_univ _⟩,hy x⟩⟩)
  let f : ↥J → E n × T → X := fun i ↦ e i.val
  have hf : ∀ i, IsOpenEmbedding (f i) := fun i ↦ he _
  have hcov (x : X) : ∃ i, x ∈ spot (f i) := by
    obtain ⟨i,hi,hx⟩ := mem_iUnion₂.mp (hJ (mem_univ x))
    exact ⟨⟨i,hi⟩,hx⟩
  obtain ⟨d,hd,hd'⟩ := fine h hf
  obtain ⟨m,hm,hm'⟩ := build hEK hf Finset.univ isCompact_univ (fun x _ ↦ by
    obtain ⟨i,hi⟩ := hcov x
    exact mem_iUnion₂.mpr ⟨i,Finset.mem_univ _,hi⟩) hd le_rfl
  obtain ⟨r,hr⟩ := hd' m hm
  obtain ⟨P,hp,hc⟩ := hm' r hr
  obtain ⟨R,hR,hRP⟩ := rel hp hc
  refine ⟨R,hR,fun x ↦ ?_⟩
  obtain ⟨i,hi⟩ := hcov x
  exact restrict (hf i) hp (hr.clopen i) R hRP x hi

end Glue

/-- A Euclidean extension principle suffices for Prajs's inverse-limit representation,
including the case of uncountably many path components. -/
public theorem of_controlled_extension {n : ℕ} (hEK : ControlledExtension n)
    {X : Type} [TopologicalSpace X] (hx : IsMetricContinuum X) (h : IsHomogeneousSpace X)
    (hc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, IsTopologicalNManifold n ↥(connectedComponentIn U y)) :
    ∃ (M : ℕ → Type) (_ : ∀ k, TopologicalSpace (M k)) (b : ∀ k, M (k + 1) → M k),
      (∀ k, CompactSpace (M k) ∧ IsTopologicalNManifold n (M k) ∧
        Opit2Ch18To37.IsCoveringMap (b k)) ∧
      Nonempty (X ≃ₜ {s : ∀ k, M k // ∀ k, b k (s (k + 1)) = s k}) := by
  obtain ⟨T,τ,t,ht,ht₀,ht₂,hh⟩ := local_product hx h hc
  have := hx.1.2.1
  have := hx.1.2.2.1
  have := hx.2
  let _ := metrizableSpaceMetric X
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨g,hg,-⟩ := hh x
  have := (hg.isEmbedding.comp (isEmbedding_prodMkRight (0 : E n))).metrizableSpace
  let _ := metrizableSpaceMetric T
  have : Nonempty T := ⟨t⟩
  obtain ⟨R,hR,hs⟩ := Glue.glued hEK h t hh
  exact of_transversal hx h R hR hs

/-- Small perturbations of a compact Euclidean neighbourhood extend over a prescribed
inner compact set. No continuous dependence of the extensions is assumed. -/
@[expose] public def SingleExtension (n : ℕ) : Prop :=
  ∀ A N : Set (Fin n → ℝ), IsCompact A → IsCompact N → A ⊆ interior N →
    ∀ ε > 0, ∃ δ > 0, ∀ f : (Fin n → ℝ) → (Fin n → ℝ), ContinuousOn f N → InjOn f N →
      (∀ z ∈ N, dist (f z) z < δ) →
      ∃ g : (Fin n → ℝ) ≃ₜ (Fin n → ℝ), EqOn g f A ∧ ∀ z, dist (g z) z < ε

/-! ## Continuous choice of extensions

Require exact agreement on some neighbourhood of the prescribed compact fibre and
allow a strict margin in the displacement estimate. A small correction on this
neighbourhood gives lower semicontinuity. Passing to the closure keeps agreement on
the compact fibre itself, and tracking both directions keeps the maps invertible. -/

namespace Selection

variable {n : ℕ} {T : Type} [MetricSpace T] {A N : Set (E n × T)}
  {f : E n × T → E n} {ε : ℝ}

private abbrev Pair (n : ℕ) := C(E n, E n) × C(E n, E n)

private def pair (h : E n ≃ₜ E n) : Pair n := (h.toContinuousMap, h.symm.toContinuousMap)

private def near (A : Set (E n × T)) (f : E n × T → E n) (ε : ℝ) (t : T) : Set (Pair n) :=
  {z | ∃ h : E n ≃ₜ E n, z = pair h ∧ (∃ q < ε, ∀ x, dist (h x) x ≤ q) ∧
    ∃ V : Set (E n), IsOpen V ∧ (∀ x, (x, t) ∈ A → x ∈ V) ∧ ∀ x ∈ V, h x = f (x, t)}

private theorem control {V : Set C(E n, E n)} (hv : V ∈ 𝓝 (ContinuousMap.id _)) :
    ∃ q > 0, ∀ p : C(E n, E n), (∀ x, dist (p x) x < q) → p ∈ V := by
  obtain ⟨⟨K,q⟩,⟨-,hq⟩,h⟩ :=
    (nhds_basis_uniformity uniformity_basis_dist.compactConvergenceUniformity).mem_iff.mp hv
  exact ⟨q,hq,fun p hp ↦ h (fun x _ ↦ hp x)⟩

private theorem compose (h : E n ≃ₜ E n) {O : Set (Pair n)} (ho : O ∈ 𝓝 (pair h)) :
    ∃ q > 0, ∀ p : E n ≃ₜ E n, (∀ x, dist (p x) x < q) → pair (h.trans p) ∈ O := by
  let F := fun z : Pair n ↦ (z.1.comp h.toContinuousMap, h.symm.toContinuousMap.comp z.2)
  have hc : Continuous F :=
    (ContinuousMap.continuous_comp'.comp (continuous_const.prodMk continuous_fst)).prodMk
      (ContinuousMap.continuous_comp'.comp (continuous_snd.prodMk continuous_const))
  have hs : F ⁻¹' O ∈ 𝓝 (ContinuousMap.id (E n),ContinuousMap.id (E n)) :=
    hc.continuousAt.preimage_mem_nhds ho
  rw [nhds_prod_eq] at hs
  obtain ⟨U,hU,V,hV,hm⟩ := mem_prod_iff.mp hs
  obtain ⟨a,ha,ha'⟩ := control hU
  obtain ⟨b,hb,hb'⟩ := control hV
  refine ⟨min a b,lt_min ha hb,fun p hp ↦ hm (show pair p ∈ U ×ˢ V from
    ⟨ha' _ (fun x ↦ (lt_min_iff.mp (hp x)).1), hb' _ (fun x ↦ ?_)⟩)⟩
  change dist (p.symm x) x < b
  have h' := (lt_min_iff.mp (hp (p.symm x))).2
  rwa [p.apply_symm_apply, dist_comm] at h'

private theorem pads (ha : IsCompact A) (hs : A ⊆ interior N)
    (t : T) {W : Set (E n)} (hw : IsOpen W) (ht : ∀ x, (x, t) ∈ A → x ∈ W) :
    ∃ L K : Set (E n), IsCompact L ∧ IsCompact K ∧ L ⊆ interior K ∧ K ⊆ W ∧
      ∀ᶠ u in 𝓝 t, (∀ x, (x, u) ∈ A → x ∈ interior L) ∧ ∀ x ∈ K, (x, u) ∈ N := by
  let D := {x | (x, t) ∈ A}
  have hd : IsCompact D := (isEmbedding_prodMkLeft t).isInducing.isCompact_preimage
    (by
      rw [show range (fun x : E n ↦ (x,t)) = Prod.snd ⁻¹' ({t} : Set T) by
        ext ⟨x,u⟩
        exact ⟨fun ⟨_,h⟩ ↦ (congrArg Prod.snd h).symm, fun h ↦ ⟨x, Prod.ext rfl (Eq.symm h)⟩⟩]
      exact isClosed_singleton.preimage continuous_snd) ha
  let V := (fun x ↦ (x,t)) ⁻¹' interior N
  have hv : IsOpen V := isOpen_interior.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨K,hK,hDK,hK'⟩ := exists_compact_between hd (hw.inter hv)
    (fun x hx ↦ ⟨ht _ hx,hs hx⟩)
  obtain ⟨L,hL,hDL,hLK⟩ := exists_compact_between hd isOpen_interior hDK
  refine ⟨L,K,hL,hK,hLK,hK'.trans inter_subset_left,Filter.Eventually.and ?_ ?_⟩
  · let B := A ∩ Prod.fst ⁻¹' (interior L)ᶜ
    have hB : IsCompact B := ha.inter_right (isOpen_interior.isClosed_compl.preimage continuous_fst)
    have hn : t ∈ (Prod.snd '' B)ᶜ := by
      rintro ⟨⟨x,u⟩,⟨hx,hx'⟩,he⟩
      change u = t at he
      subst u
      exact hx' (hDL hx)
    filter_upwards [(hB.image continuous_snd).isClosed.isOpen_compl.mem_nhds hn] with u hu x hx
    exact by_contra fun hc ↦ hu ⟨(x,u),⟨hx,hc⟩,rfl⟩
  · exact hK.eventually_forall_of_forall_eventually fun x hx ↦
      continuous_swap.continuousAt.preimage_mem_nhds
        (mem_interior_iff_mem_nhds.mp (hK' hx).2)

private theorem repair (hEK : SingleExtension n) (h : E n ≃ₜ E n)
    {L K : Set (E n)} (hl : IsCompact L) (hk : IsCompact K) (hs : L ⊆ interior K)
    (hε : 0 < ε) :
    ∃ δ > 0, ∀ F : E n → E n, ContinuousOn F K → InjOn F K →
      (∀ x ∈ K, dist (F x) (h x) < δ) →
      ∃ p : E n ≃ₜ E n, EqOn (h.trans p) F L ∧ ∀ x, dist (p x) x < ε := by
  have hsub : h '' L ⊆ interior (h '' K) := by
    rw [← h.image_interior]
    exact image_mono hs
  obtain ⟨δ,hδ,he⟩ := hEK _ _ (hl.image h.continuous) (hk.image h.continuous) hsub ε hε
  refine ⟨δ,hδ,fun F hf hi hd ↦ ?_⟩
  have hm : MapsTo h.symm (h '' K) K := by
    rintro _ ⟨x,hx,rfl⟩
    rwa [h.symm_apply_apply]
  obtain ⟨p,hp,hd'⟩ := he (F ∘ h.symm) (hf.comp h.symm.continuous.continuousOn hm)
    (hi.comp h.symm.injective.injOn hm) (by
      rintro _ ⟨x,hx,rfl⟩
      rw [comp_apply, h.symm_apply_apply]
      exact hd x hx)
  exact ⟨p,fun x hx ↦ (hp (mem_image_of_mem _ hx)).trans (congrArg F (h.symm_apply_apply x)),hd'⟩

private theorem data {K : Set (E n)} {t : T} (hf : ContinuousOn f N)
    (hi : ∀ t, InjOn (fun x ↦ f (x, t)) {x | (x, t) ∈ N})
    (hs : ∀ x ∈ K, (x, t) ∈ N) :
    ContinuousOn (fun x ↦ f (x, t)) K ∧ InjOn (fun x ↦ f (x, t)) K :=
  ⟨hf.comp (continuous_id.prodMk continuous_const).continuousOn (fun x hx ↦ hs x hx),
    (hi t).mono fun x hx ↦ hs x hx⟩

private theorem lower (hEK : SingleExtension n) (ha : IsCompact A) (hcompact : IsCompact N)
    (hs : A ⊆ interior N)
    (hf : ContinuousOn f N) (hi : ∀ t, InjOn (fun x ↦ f (x, t)) {x | (x, t) ∈ N})
    (O : Set (Pair n)) (ho : IsOpen O) :
    IsOpen {t | (closure (near A f ε t) ∩ O).Nonempty} := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro t ⟨z,hz,hzo⟩
  obtain ⟨_,hzo,h,hpair,⟨q,hq,hsmall⟩,W,hw,ht,hagree⟩ := mem_closure_iff.mp hz O ho hzo
  subst_vars
  obtain ⟨a,ha',ha''⟩ := compose h (ho.mem_nhds hzo)
  obtain ⟨L,K,hl,hk,hlk,hkw,hpad⟩ := pads ha hs t hw ht
  let b := min a ((ε-q)/2)
  have hb : 0 < b := lt_min ha' (half_pos (sub_pos.mpr hq))
  obtain ⟨δ,hδ,hp⟩ := repair hEK h hl hk hlk hb
  have hd : ∀ᶠ u in 𝓝 t, ∀ x ∈ K, dist (f (x,u)) (h x) < δ := by
    have hkN := hpad.self_of_nhds.2
    have hc : ∀ᶠ u in 𝓝 t, ∀ x ∈ K, dist (f (x,u)) (f (x,t)) < δ := by
      obtain ⟨s,hs',h⟩ := Metric.uniformContinuousOn_iff.mp
        (hcompact.uniformContinuousOn_of_continuous hf) δ hδ
      filter_upwards [hpad, ball_mem_nhds t hs'] with u hu hut x hx
      exact h _ (hu.2 x hx) _ (hkN x hx) (by rw [Prod.dist_eq,dist_self]; exact max_lt hs' hut)
    filter_upwards [hc] with u hu x hx
    rw [hagree x (hkw hx)]
    exact hu x hx
  filter_upwards [hpad,hd] with u hu hd'
  obtain ⟨hc,hinj⟩ := data hf hi hu.2
  obtain ⟨p,he,hm⟩ := hp (fun x ↦ f (x,u)) hc hinj hd'
  refine ⟨pair (h.trans p),subset_closure ⟨h.trans p,rfl,?_,?_⟩,
    ha'' p (fun x ↦ (hm x).trans_le (min_le_left _ _))⟩
  · refine ⟨q+b,by linarith [show b ≤ (ε-q)/2 from min_le_right _ _],fun x ↦ ?_⟩
    change dist (p (h x)) x ≤ q+b
    linarith [dist_triangle (p (h x)) (h x) x,hsmall x,hm (h x)]
  · exact ⟨interior L,isOpen_interior,hu.1,fun _ hx ↦ he (interior_subset hx)⟩

private theorem start [CompactSpace T] (hEK : SingleExtension n) (ha : IsCompact A)
    (hs : A ⊆ interior N) (hε : 0 < ε) :
    ∃ δ > 0, ∀ f : E n × T → E n, ContinuousOn f N →
      (∀ t, InjOn (fun x ↦ f (x, t)) {x | (x, t) ∈ N}) →
      (∀ z ∈ N, dist (f z) z.1 < δ) → ∀ t, (near A f ε t).Nonempty := by
  classical
  choose L K hl hk hlk _ hp using fun t : T ↦
    pads ha hs t isOpen_univ (fun _ _ ↦ mem_univ _)
  choose δ hδ h using fun t : T ↦ repair hEK (Homeomorph.refl _) (hl t) (hk t) (hlk t)
    (half_pos hε)
  let V := fun t ↦ {u | (∀ x, (x,u) ∈ A → x ∈ interior (L t)) ∧ ∀ x ∈ K t, (x,u) ∈ N}
  obtain ⟨J,hJ⟩ := isCompact_univ.elim_nhds_subcover V (fun t _ ↦ hp t)
  have hc : ∀ᶠ d in 𝓝[>] (0 : ℝ), ∀ t : ↥J, d < δ t := eventually_all.mpr
    (fun t ↦ mem_nhdsWithin_of_mem_nhds (gt_mem_nhds (hδ t.val)))
  have hpos : ∀ᶠ d in 𝓝[>] (0 : ℝ), 0 < d := self_mem_nhdsWithin
  obtain ⟨d,hd,hd'⟩ := (hpos.and hc).exists
  refine ⟨d,hd,fun f hf hi he u ↦ ?_⟩
  obtain ⟨t,ht,hu⟩ := mem_iUnion₂.mp (hJ.2 (mem_univ u))
  obtain ⟨hc',hinj⟩ := data hf hi hu.2
  obtain ⟨p,hp',hsmall⟩ := h t (fun x ↦ f (x,u)) hc' hinj
    (fun x hx ↦ (he _ (hu.2 x hx)).trans (hd' ⟨t,ht⟩))
  exact ⟨pair p,p,rfl,⟨ε/2,half_lt_self hε,fun x ↦ (hsmall x).le⟩,
    interior (L t),isOpen_interior,hu.1,fun _ hx ↦ hp' (interior_subset hx)⟩

omit [MetricSpace T] in
private theorem limits {t : T} {z : Pair n} (hz : z ∈ closure (near A f ε t)) :
    Bijective z.1 ∧ (∀ x, (x, t) ∈ A → z.1 x = f (x, t)) ∧ ∀ x, dist (z.1 x) x ≤ ε := by
  have h₁ (x : E n) : z.2 (z.1 x) = x := by
    apply closure_minimal _ (isClosed_eq
      (continuous_snd.eval (continuous_fst.eval continuous_const)) continuous_const) hz
    rintro _ ⟨h,rfl,-⟩
    exact h.symm_apply_apply x
  have h₂ (x : E n) : z.1 (z.2 x) = x := by
    apply closure_minimal _ (isClosed_eq
      (continuous_fst.eval (continuous_snd.eval continuous_const)) continuous_const) hz
    rintro _ ⟨h,rfl,-⟩
    exact h.apply_symm_apply x
  refine ⟨⟨LeftInverse.injective h₁,RightInverse.surjective h₂⟩,?_,?_⟩
  · intro x hx
    apply closure_minimal _ (isClosed_eq
      (continuous_fst.eval continuous_const) continuous_const) hz
    rintro _ ⟨h,rfl,-,V,-,hs,he⟩
    exact he x (hs x hx)
  · intro x
    apply closure_minimal _ (isClosed_le
      ((continuous_fst.eval continuous_const).dist continuous_const) continuous_const) hz
    rintro _ ⟨h,rfl,⟨q,hq,hd⟩,-⟩
    exact (hd x).trans hq.le

end Selection

open Selection

/-- For zero-dimensional parameters, lower semicontinuity of the set of extendable
germs reduces the controlled extension problem to single embeddings. -/
public theorem SingleExtension.parametric {n : ℕ} (h : SingleExtension n) :
    ControlledExtension n := by
  intro T _ _ _ A N ha hn hs ε hε
  obtain ⟨δ,hδ,hstart⟩ := Selection.start h ha hs (half_pos hε)
  refine ⟨δ,hδ,fun f hf hi hd ↦ ?_⟩
  have : PolishSpace C(E n,E n) := by infer_instance
  let _ := upgradeIsCompletelyMetrizable (Pair n)
  obtain ⟨s,hs'⟩ := Solutions.TbeOp3236.clopen_selection
    (fun t ↦ closure (near A f (ε/2) t)) (Selection.lower h ha hn hs hf hi)
      (fun t ↦ (hstart f hf hi hd t).mono subset_closure) (fun _ ↦ isClosed_closure)
  refine ⟨fun z ↦ (s z.2).1 z.1,
    (s.continuous.fst.comp continuous_snd).eval continuous_fst,
    fun t ↦ (limits (hs' t)).1,fun z hz ↦ (limits (hs' z.2)).2.1 z.1 hz,
    fun z ↦ ((limits (hs' z.2)).2.2 z.1).trans_lt (half_lt_self hε)⟩

/-! ## Controlled extension over a cell

The normal coordinates form a set `J` of axes. The remaining coordinates run along
the cell. Cycle through `J` applying planar bands. Near a straight seam the first
component ceases to depend on the next input, so one circuit suffices. Equality of
outputs then recovers each input in turn by local injectivity of the band. -/

namespace Handle

open Metric Real FixedPointIndex
open FixedPointIndex.TorusTrick (band band_fst band_local band_period
  band_seam turn turn_mem turn_eq)

noncomputable section

variable {n : ℕ} {J : Finset (Fin n)} {σ : Equiv.Perm (Fin n)} {x y : E n} {r s : ℝ}

private def wave (σ : Equiv.Perm (Fin n)) (x : E n) : ℕ → E n
  | 0 => 0
  | k+1 => fun i ↦ (band (x i, wave σ x k (σ i))).1

private def input (J : Finset (Fin n)) (σ : Equiv.Perm (Fin n)) (x : E n) (i : Fin n) :=
  (x i, wave σ x J.card (σ i))

private def roll (J : Finset (Fin n)) (σ : Equiv.Perm (Fin n)) (x : E n) : E n :=
  fun i ↦ if i ∈ J then (band (input J σ x (σ.symm i))).2 else x i

private theorem wave_cont (σ : Equiv.Perm (Fin n)) (k : ℕ) :
    Continuous (fun x ↦ wave σ x k) := by
  induction k with
  | zero => exact continuous_const
  | succ k ih =>
    exact continuous_pi fun i ↦ continuous_fst.comp (band_local.continuous.comp
      ((continuous_apply i).prodMk ((continuous_apply _).comp ih)))

private theorem input_cont (J : Finset (Fin n)) (σ : Equiv.Perm (Fin n)) (i : Fin n) :
    Continuous (fun x ↦ input J σ x i) :=
  (continuous_apply i).prodMk ((continuous_apply _).comp (wave_cont σ _))

private theorem roll_cont (J : Finset (Fin n)) (σ : Equiv.Perm (Fin n)) :
    Continuous (roll J σ) := by
  apply continuous_pi
  intro i
  unfold roll
  exact Continuous.if_const _ (continuous_snd.comp
    (band_local.continuous.comp (input_cont _ _ _))) (continuous_apply _)

private theorem narrow (σ : Equiv.Perm (Fin n)) (x : E n) (k : ℕ) (i : Fin n) :
    |wave σ x k i| < π / 2 := by
  cases k with
  | zero => simp [wave, pi_pos]
  | succ => exact band_fst _

private theorem periodic (t v : ℝ) (a : ℤ) :
    band (t + a • (2 * π), v) = band (t, v) :=
  (show Periodic (fun u ↦ band (u,v)) (2*π) from fun u ↦ band_period u _).zsmul a t

private theorem wave_shift (σ : Equiv.Perm (Fin n)) (x : E n) (a : Fin n → ℤ) (k : ℕ) :
    wave σ (x + fun i ↦ a i • (2*π)) k = wave σ x k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [wave, Pi.add_apply, ih, periodic]

private theorem straight {j : Fin n} (h : |turn (x j)| < π / 3)
    (σ : Equiv.Perm (Fin n)) (k : ℕ) :
    band (x j,wave σ x k (σ j)) = (turn (x j),wave σ x k (σ j)) := by
  have hb : ∀ v, band (turn (x j),v) = band (x j,v) := fun v ↦
    (show Periodic (fun u ↦ band (u,v)) (2*π) from fun u ↦ band_period u _).sub_zsmul_eq
      (x := x j) (toIcoDiv (by positivity : 0 < 2 * π) (-π) (x j))
  rw [← hb]
  exact band_seam h (narrow _ _ _ _)

private theorem stable (hσ : σ.IsCycleOn J) {j : Fin n} (hj : j ∈ J)
    (h : |turn (x j)| < π / 3) (i : Fin n) (hi : i ∈ J) :
    wave σ x J.card i = (band (input J σ x i)).1 := by
  suffices H : ∀ m k : ℕ, ∀ i, (σ ^ m) i = j → m < k →
      wave σ x k i = wave σ x (k+1) i by
    obtain ⟨m,hm,he⟩ := hσ.exists_pow_eq hi hj
    exact H m J.card i he hm
  intro m
  induction m with
  | zero =>
    rintro (_|k) i h' hlt
    · omega
    simp only [pow_zero, Equiv.Perm.one_apply] at h'
    subst i
    simp only [wave,straight h]
    exact (congrArg Prod.fst (straight h σ (k+1))).symm
  | succ m ih =>
    rintro (_|k) i h' hlt
    · omega
    rw [pow_succ, Equiv.Perm.mul_apply] at h'
    change (band (x i,wave σ x k (σ i))).1 = (band (x i,wave σ x (k+1) (σ i))).1
    rw [ih k (σ i) h' (by omega)]

private theorem shift (J : Finset (Fin n)) (σ : Equiv.Perm (Fin n)) (x : E n)
    (a : Fin n → ℤ) (ha : ∀ i, i ∉ J → a i = 0) :
    roll J σ (x + fun i ↦ a i • (2*π)) = roll J σ x := by
  funext i
  by_cases hi : i ∈ J
  · simp only [roll, ite_eq_left hi, input, Pi.add_apply, wave_shift, periodic]
  · simp [roll, hi, ha i hi]

private theorem central (hσ : σ.IsCycleOn J) (hx : ∀ i ∈ J, |x i| < π / 3) :
    roll J σ x = x := by
  funext i
  by_cases hi : i ∈ J
  · obtain ⟨j,hj,rfl⟩ := hσ.1.surjOn hi
    have ht (i) (hi : i ∈ J) : turn (x i) = x i :=
      turn_eq ((hx i hi).trans (by linarith [pi_pos]))
    have h (i) (hi : i ∈ J) : |turn (x i)| < π / 3 := by rw [ht _ hi]; exact hx i hi
    simp only [roll, ite_eq_left hi, Equiv.symm_apply_apply, input]
    rw [straight (h _ hj)]
    dsimp only
    rw [stable hσ hj (h _ hj) _ hi, input, straight (h _ hi), ht _ hi]
  · simp [roll,hi]

private theorem injective_near (hσ : σ.IsCycleOn J) {j : Fin n} (hj : j ∈ J)
    (h : |turn (x j)| < π / 3) :
    ∃ V ∈ 𝓝 x, InjOn (roll J σ) V := by
  have hnear : ∀ᶠ z : E n in 𝓝 x, |turn (z j)| < π / 3 := by
    let m := toIcoDiv (by positivity : 0 < 2 * π) (-π) (x j)
    let v := fun z : E n ↦ z j - m • (2*π)
    have hv : Continuous v := (continuous_apply j).sub continuous_const
    filter_upwards [hv.abs.continuousAt.eventually (gt_mem_nhds
      (show |v x| < π / 3 from h))] with z hz
    have he : turn (z j) = v z := by
      have h' := turn_eq (t := v z) (by linarith [pi_pos])
      unfold v at h'
      rwa [sub_eq_add_neg, ← neg_smul, TorusTrick.turn_add, neg_smul, ← sub_eq_add_neg] at h'
    rwa [he]
  choose e he heq using (fun i ↦ band_local (input J σ x i))
  let V := {z : E n | |turn (z j)| < π / 3 ∧ ∀ i, input J σ z i ∈ (e i).source}
  refine ⟨V, inter_mem hnear (eventually_all.mpr fun i ↦
    (input_cont J σ i).continuousAt.preimage_mem_nhds ((e i).open_source.mem_nhds (he i))), ?_⟩
  intro y hy z hz hyz
  have second (i) (hi : i ∈ J) :
      (band (input J σ y i)).2 = (band (input J σ z i)).2 := by
    have h' : σ i ∈ J := hσ.1.mapsTo hi
    simpa only [roll,ite_eq_left h',Equiv.symm_apply_apply] using congrFun hyz (σ i)
  have start : wave σ y J.card (σ j) = wave σ z J.card (σ j) := by
    have h' := second j hj
    rwa [input,input,straight hy.1,straight hz.1] at h'
  have chain (i) (hi : i ∈ J) (ha : wave σ y J.card i = wave σ z J.card i) :
      y i = z i ∧ wave σ y J.card (σ i) = wave σ z J.card (σ i) := by
    rw [stable hσ hj hy.1 i hi,stable hσ hj hz.1 i hi] at ha
    have he' : band (input J σ y i) = band (input J σ z i) := Prod.ext ha (second i hi)
    rw [heq i] at he'
    exact Prod.mk.inj ((e i).injOn (hy.2 i) (hz.2 i) he')
  have ha (k : ℕ) : wave σ y J.card ((σ^k) (σ j)) = wave σ z J.card ((σ^k) (σ j)) := by
    induction k with
    | zero => exact start
    | succ k ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      have hmem : (σ ^ k) (σ j) ∈ (J : Set (Fin n)) := by
        rw [← hσ.range_pow J.finite_toSet (hσ.1.mapsTo hj)]
        exact mem_range_self k
      exact (chain _ hmem ih).2
  funext i
  by_cases hi : i ∈ J
  · obtain ⟨k,-,he'⟩ := hσ.exists_pow_eq (hσ.1.mapsTo hj) hi
    exact (chain i hi (by rw [← he']; exact ha k)).1
  · simpa only [roll,ite_eq_right hi] using congrFun hyz i

private def ax (J : Finset (Fin n)) (s : ℝ) (x : E n) : Prop :=
  ∀ i, i ∉ J → |x i| ≤ s

private def normal (J : Finset (Fin n)) (s : ℝ) (x : E n) : Prop :=
  ∀ i ∈ J, |x i| ≤ s

private def holes (J : Finset (Fin n)) : Set (E n) :=
  {c | J.Nonempty ∧ ∀ i, (i ∈ J → ∃ k : ℤ, c i = π + k • (2*π)) ∧ (i ∉ J → c i = 0)}

private def safe (J : Finset (Fin n)) (r : ℝ) : Set (E n) :=
  {x | ∀ c ∈ holes J, r ≤ dist x c}

private theorem sep (J : Finset (Fin n)) :
    (holes J).Pairwise fun x y ↦ 2 * π ≤ dist x y := by
  intro x hx y hy hne
  obtain ⟨i,hi⟩ := Function.ne_iff.mp hne
  by_cases h : i ∈ J
  · obtain ⟨k,hk⟩ := (hx.2 i).1 h
    obtain ⟨m,hm⟩ := (hy.2 i).1 h
    have hkm : k ≠ m := by rintro rfl; exact hi (hk.trans hm.symm)
    have h₁ : (1 : ℝ) ≤ |(k : ℝ) - m| := by
      exact_mod_cast Int.one_le_abs (sub_ne_zero.mpr hkm)
    refine le_trans ?_ (dist_le_pi_dist _ _ i)
    rw [hk,hm,dist_add_left,Real.dist_eq,zsmul_eq_mul,zsmul_eq_mul,← sub_mul,abs_mul,
      abs_of_pos (show 0 < 2 * π by positivity)]
    exact le_mul_of_one_le_left (by positivity) h₁
  exact (hi (((hx.2 i).2 h).trans ((hy.2 i).2 h).symm)).elim

private theorem safe_seam (hJ : J.Nonempty) (hx : x ∈ safe J r) (hs : ax J s x) (hsr : s < r)
    (hr : 2 * π / 3 < r) : ∃ j ∈ J, |turn (x j)| < π / 3 := by
  by_contra! h
  let k := fun i ↦ toIcoDiv (by positivity : 0 < 2 * π) (-π) (x i)
  let m := fun i ↦ if turn (x i) < 0 then (-1 : ℤ) else 0
  let c : E n := fun i ↦ if i ∈ J then π + (m i + k i) • (2*π) else 0
  have hc : c ∈ holes J := ⟨hJ,fun i ↦ ⟨fun hi ↦ ⟨_,ite_eq_left hi⟩, fun hi ↦ ite_eq_right hi⟩⟩
  refine (not_lt_of_ge (hx c hc)) ((dist_pi_lt_iff (by linarith [pi_pos] : 0 < r)).mpr ?_)
  intro i
  by_cases hi : i ∈ J
  · have ht : -π ≤ turn (x i) ∧ turn (x i) < π := turn_mem _
    have ho := h i hi
    have he : x i = turn (x i) + k i • (2*π) := (toIcoMod_add_toIcoDiv_zsmul _ _ _).symm
    have hec : c i = π + (m i + k i) • (2*π) := ite_eq_left hi
    rw [hec,add_smul,← add_assoc]
    conv_lhs => lhs; rw [he]
    rw [dist_add_right,Real.dist_eq,abs_lt]
    unfold m
    split_ifs with hh
    · rw [abs_of_neg hh] at ho
      rw [neg_one_zsmul]
      constructor <;> linarith
    · rw [abs_of_nonneg (not_lt.mp hh)] at ho
      rw [zero_smul]
      constructor <;> linarith
  rw [(hc.2 i).2 hi, dist_zero_right, Real.norm_eq_abs]
  exact (hs _ hi).trans_lt hsr

private theorem safe_normal (hx : normal J s x) (h : s + r ≤ π) :
    x ∈ safe J r := by
  intro c hc
  obtain ⟨i,hi⟩ := hc.1
  obtain ⟨k,hk⟩ := (hc.2 i).1 hi
  refine le_trans ?_ (dist_le_pi_dist _ _ i)
  rw [hk,Real.dist_eq,zsmul_eq_mul]
  obtain ⟨h₁,h₂⟩ := abs_le.mp (hx i hi)
  rcases lt_or_ge k 0 with hl|hl
  · have h' : (k : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hl
    exact le_trans (by nlinarith [pi_pos]) (le_abs_self _)
  · have h' : (0 : ℝ) ≤ k := by exact_mod_cast hl
    exact le_trans (by nlinarith [pi_pos]) (neg_le_abs _)

private theorem safe_ax (h : ¬ ax J r x) : x ∈ safe J r := by
  unfold ax at h
  push Not at h
  obtain ⟨i,hi,hx⟩ := h
  intro c hc
  refine le_trans ?_ (dist_le_pi_dist _ _ i)
  rw [(hc.2 i).2 hi, dist_zero_right, Real.norm_eq_abs]
  exact hx.le

private def region (J : Finset (Fin n)) (r s : ℝ) := safe J r ∩ {x | ax J s x}

private def lattice (a : Fin n → ℤ) : E n := fun i ↦ a i • (2*π)

private theorem wrap (hx : x ∈ region J r s) (hs : s ≤ π) :
    ∃ y ∈ closedBall (0 : E n) π ∩ region J r s, ∃ a : Fin n → ℤ,
      (∀ i, i ∉ J → a i = 0) ∧ x = y + lattice a := by
  let a := fun i ↦ if i ∈ J then toIcoDiv (by positivity : 0 < 2 * π) (-π) (x i) else 0
  let y : E n := fun i ↦ if i ∈ J then turn (x i) else x i
  have he : x = y + lattice a := by
    funext i
    by_cases hi : i ∈ J
    · simp only [y,Pi.add_apply,lattice,a,ite_eq_left hi]
      exact (toIcoMod_add_toIcoDiv_zsmul _ _ _).symm
    · simp [y,lattice,a,hi]
  refine ⟨y,⟨?_,?_,?_⟩,a,fun i hi ↦ ite_eq_right hi,he⟩
  · rw [mem_closedBall_zero_iff,pi_norm_le_iff_of_nonneg pi_pos.le]
    intro i
    by_cases hi : i ∈ J
    · rw [Real.norm_eq_abs,show y i = _ from ite_eq_left hi]
      exact abs_le.mpr ⟨(turn_mem _).1,(turn_mem _).2.le⟩
    · rw [Real.norm_eq_abs,show y i = _ from ite_eq_right hi]
      exact (hx.2 i hi).trans hs
  · intro c hc
    have hc' : c + lattice a ∈ holes J := by
      refine ⟨hc.1,fun i ↦ ⟨fun hi ↦ ?_,fun hi ↦ ?_⟩⟩
      · obtain ⟨m,hm⟩ := (hc.2 i).1 hi
        exact ⟨m + a i,by rw [Pi.add_apply,hm,add_smul,add_assoc]; rfl⟩
      · simp [lattice,a,hi,(hc.2 i).2 hi]
    have h := hx.1 _ hc'
    rw [he,dist_add_right] at h
    exact h
  · intro i hi
    rw [show y i = _ from ite_eq_right hi]
    exact hx.2 i hi

private theorem region_compact (J : Finset (Fin n)) (r s : ℝ) :
    IsCompact (closedBall (0 : E n) π ∩ region J r s) := by
  apply (isCompact_closedBall _ _).inter_right
  unfold region safe ax
  simp only [ofPred_forall]
  exact (isClosed_iInter fun c ↦ isClosed_iInter fun _ ↦
    isClosed_le continuous_const (continuous_id.dist continuous_const)).inter
    (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_le (continuous_apply i).abs continuous_const)

private theorem half {a : ℝ} (h : dist x y < a / 2) :
    ball x (a / 2) ⊆ ball y a := by
  intro z hz
  exact mem_ball.mpr (by linarith [mem_ball.mp hz, dist_triangle z x y])

-- Compactness modulo the period lattice gives uniform radii for inverse branches.
private theorem radii (hσ : σ.IsCycleOn J) (hrs : s < r) (hr : 2 * π / 3 < r)
    (hs : s ≤ π) :
    ∃ ρ > 0, (∀ x ∈ region J r s, InjOn (roll J σ) (ball x ρ)) ∧
      ∀ b > 0, ∃ d > 0, ∀ x ∈ region J r s, ball (roll J σ x) d ⊆ roll J σ '' ball x b := by
  let F := roll J σ
  let K := closedBall (0 : E n) π ∩ region J r s
  have hk : IsCompact K := region_compact J r s
  have hl (x) (hx : x ∈ K) : ∃ V ∈ 𝓝 x, InjOn F V := by
    rcases J.eq_empty_or_nonempty with h|h
    · have he : F = id := funext fun y ↦ central hσ (by simp [h])
      rw [he]
      exact ⟨_,univ_mem,injective_id.injOn⟩
    obtain ⟨j,hj,h'⟩ := safe_seam h hx.2.1 hx.2.2 hrs hr
    exact injective_near hσ hj h'
  have hi (x : ↥K) : ∃ V, IsOpen V ∧ x.val ∈ V ∧ InjOn F V := by
    obtain ⟨V,hv,h⟩ := hl _ x.property
    exact ⟨interior V,isOpen_interior,mem_interior_iff_mem_nhds.mpr hv,h.mono interior_subset⟩
  choose V hv hv' hV using hi
  obtain ⟨ρ,hρ,hρ'⟩ := lebesgue_number_lemma_of_metric hk hv
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x,hx⟩,hv' _⟩)
  have shift' (y : E n) (a : Fin n → ℤ) (ha : ∀ i, i ∉ J → a i = 0) :
      F (y + lattice a) = F y := shift J σ y a ha
  refine ⟨ρ,hρ,fun x hx ↦ ?_,fun b hb ↦ ?_⟩
  · obtain ⟨y,hy,a,ha,rfl⟩ := wrap hx hs
    obtain ⟨j,hj⟩ := hρ' y hy
    have ht (u : E n) (hu : u ∈ ball (y + lattice a) ρ) : u - lattice a ∈ ball y ρ := by
      rw [mem_ball, dist_comm, dist_sub_eq_dist_add_right]
      exact mem_ball'.mp hu
    have he (u : E n) : F (u - lattice a) = F u := by
      simpa only [sub_add_cancel] using (shift' (u-lattice a) a ha).symm
    exact fun u hu v hv huv ↦ sub_left_inj.mp (hV j (hj (ht u hu)) (hj (ht v hv))
      (by rw [he,he]; exact huv))
  · have hlocal (x : ↥K) : ∃ d > 0, ∀ᶠ y in 𝓝 x.val, ball (F y) d ⊆ F '' ball y b := by
      let W := V x ∩ ball x.val (b / 2)
      have ho : IsOpen (F '' W) :=
        (hv x |>.inter isOpen_ball).image_of_continuousOn_of_injOn
          (E := E n) (F := E n) (roll_cont _ _).continuousOn
          ((hV x).mono inter_subset_left) rfl
      obtain ⟨d,hd,h⟩ := Metric.mem_nhds_iff.mp
        (ho.mem_nhds (mem_image_of_mem F ⟨hv' x,mem_ball_self (half_pos hb)⟩))
      refine ⟨d/2,half_pos hd,?_⟩
      filter_upwards [ball_mem_nhds x.val (half_pos hb),
        (roll_cont J σ).continuousAt.preimage_mem_nhds (ball_mem_nhds _ (half_pos hd))]
        with y hy hy'
      exact ((half hy').trans h).trans (image_mono (inter_subset_right.trans
        (half (mem_ball'.mp hy))))
    choose d hd hd' using hlocal
    let U := fun x : ↥K ↦ {y | ball (F y) (d x) ⊆ F '' ball y b}
    obtain ⟨I,hI⟩ := hk.elim_finite_subcover (fun x ↦ interior (U x))
      (fun _ ↦ isOpen_interior)
      (fun x hx ↦ mem_iUnion.mpr ⟨⟨x,hx⟩,mem_interior_iff_mem_nhds.mpr (hd' ⟨x,hx⟩)⟩)
    have he : ∀ᶠ a in 𝓝[>] (0 : ℝ), ∀ i : ↥I, a < d i := eventually_all.mpr fun i ↦
      mem_nhdsWithin_of_mem_nhds (gt_mem_nhds (hd i.val))
    have hpos : ∀ᶠ a in 𝓝[>] (0 : ℝ), 0 < a := self_mem_nhdsWithin
    obtain ⟨a,ha,ha'⟩ := (hpos.and he).exists
    refine ⟨a,ha,fun x hx ↦ ?_⟩
    obtain ⟨y,hy,m,hm,rfl⟩ := wrap hx hs
    obtain ⟨i,hi,hy'⟩ := mem_iUnion₂.mp (hI hy)
    change ball (F (y + lattice m)) a ⊆ _
    rw [shift' _ _ hm]
    intro z hz
    obtain ⟨u,hu,rfl⟩ := (show y ∈ U i from interior_subset hy')
      (ball_subset_ball (ha' ⟨i,hi⟩).le hz)
    exact ⟨u+lattice m,by rwa [mem_ball,dist_add_right],shift' _ _ hm⟩

private def box (J : Finset (Fin n)) (s R : ℝ) : Set (E n) :=
  {x | ax J s x ∧ normal J R x}

private theorem in_box {R : ℝ} (hx : x ∈ box J s R) {a : ℝ} (ha : 0 ≤ a)
    (hs : s ≤ a) (hr : R ≤ a) : ‖x‖ ≤ a := by
  rw [pi_norm_le_iff_of_nonneg ha]
  intro i
  by_cases hi : i ∈ J
  · exact (hx.2 i hi).trans hr
  · exact (hx.1 i hi).trans hs

private theorem bound (J : Finset (Fin n)) (σ : Equiv.Perm (Fin n)) :
    ∃ R > 3*π, ∀ x, ax J π x → roll J σ x ∈ box J π R := by
  obtain ⟨R,hR,h⟩ := ((isCompact_closedBall (0 : E n) π).image
    (roll_cont J σ)).isBounded.subset_ball_lt (3*π) 0
  refine ⟨R,hR,fun x hx ↦ ⟨fun i hi ↦ ?_,fun i hi ↦ ?_⟩⟩
  · simpa [roll,hi] using hx i hi
  · have hx' : x ∈ region J 0 π := ⟨fun _ _ ↦ dist_nonneg,hx⟩
    obtain ⟨y,hy,a,ha,rfl⟩ := wrap hx' le_rfl
    unfold lattice
    rw [shift _ _ _ _ ha]
    exact (pi_norm_le_iff_of_nonneg (by linarith [pi_pos] : 0 ≤ R)).mp
      (mem_ball_zero_iff.mp (h (mem_image_of_mem _ hy.1))).le i

private theorem ax_closed (J : Finset (Fin n)) (s : ℝ) : IsClosed {x | ax J s x} := by
  unfold ax
  simp only [ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_le (continuous_apply i).abs continuous_const

private theorem ax_near {b : ℝ} (hx : ax J s x) (hy : dist y x < b) (h : s + b ≤ r) :
    ax J r y := by
  intro i hi
  have h' := (dist_le_pi_dist y x i).trans_lt hy
  rw [Real.dist_eq,abs_lt] at h'
  obtain ⟨h₁,h₂⟩ := abs_le.mp (hx i hi)
  exact abs_le.mpr ⟨by linarith,by linarith⟩

private theorem ax_le (h : ax J s x) (hle : s ≤ r) : ax J r x :=
  fun i hi ↦ (h i hi).trans hle

private theorem collar {a : ℝ} (hx : ax J s x) (h : s < a) :
    {y | ax J a y} ∈ 𝓝 x :=
  mem_of_superset (ball_mem_nhds _ (sub_pos.mpr h))
    (fun y hy ↦ ax_near hx (mem_ball.mp hy) (by linarith))

private theorem lift {F f g : E n → E n} {S : Set (E n)} {b : ℝ}
    (hF : Continuous F) (hf : ContinuousOn (f ∘ F) S) (hi : InjOn f (F '' S))
    (hb : 0 < b) (hr : ∀ x ∈ S, InjOn F (ball x (3 * b)))
    (hg : ∀ x ∈ S, dist (g x) x < b) (he : ∀ x ∈ S, F (g x) = f (F x)) :
    ContinuousOn g S ∧ InjOn g S ∧
    ∀ x ∈ S, ∀ y, dist y x < b → F y = f (F x) → g x = y := by
  have agree (x) (hx : x ∈ S) (y) (hy : dist y x < b) (he' : F y = f (F x)) :
      g x = y :=
    hr x hx (mem_ball.mpr (by linarith [hg x hx])) (mem_ball.mpr (by linarith))
      ((he x hx).trans he'.symm)
  refine ⟨?_,?_,agree⟩
  · intro x hx
    rw [ContinuousWithinAt, Metric.tendsto_nhds]
    intro ε hε
    let W := ball (g x) ε ∩ ball x b
    have hw : IsOpen W := isOpen_ball.inter isOpen_ball
    have ho := hw.image_of_continuousOn_of_injOn (E := E n) (F := E n)
      hF.continuousOn ((hr _ hx).mono (inter_subset_right.trans (ball_subset_ball
        (by linarith : b ≤ 3*b)))) rfl
    have hmem : (f ∘ F) x ∈ F '' W :=
      ⟨g x,⟨mem_ball_self hε,mem_ball.mpr (hg x hx)⟩,he x hx⟩
    filter_upwards [self_mem_nhdsWithin, (hf x hx).preimage_mem_nhdsWithin
      (ho.mem_nhds hmem),mem_nhdsWithin_of_mem_nhds (ball_mem_nhds x hb)]
      with y hy hy' hy''
    obtain ⟨z,⟨hz,hz'⟩,hzy⟩ := hy'
    have eq : g y = z := hr _ hy (mem_ball.mpr (by linarith [hg y hy]))
      (mem_ball.mpr (by linarith [mem_ball.mp hz', mem_ball.mp hy'',
        dist_triangle_right z y x])) ((he y hy).trans hzy.symm)
    rw [eq]
    exact hz
  · intro x hx y hy h
    have he' := hi (mem_image_of_mem F hx) (mem_image_of_mem F hy)
      (by rw [← he _ hx,← he _ hy,h])
    have h' := hg y hy
    rw [← h] at h'
    exact hr x hx (mem_ball_self (by positivity)) (mem_ball.mpr (by
      linarith [hg x hx,dist_triangle_left y x (g x)])) he'

-- The local lift agrees with the identity near the ends of the cell. Extend it by
-- the identity there. The missing sets are now bounded, separated cubes.
private theorem exterior {R a t ε : ℝ} (hσ : σ.IsCycleOn J)
    (hR : ∀ x, ax J π x → roll J σ x ∈ box J π R)
    (ht : t < s) (hs : s < r) (hr : 2 * π / 3 < r) (ha : r < a) (ha' : a < π)
    (hε : 0 < ε) :
    ∃ δ > 0, ∀ f : E n → E n, ContinuousOn f (box J π R) → InjOn f (box J π R) →
      (∀ x ∈ box J π R, dist (f x) x < δ) →
      (∀ x ∈ box J π R, ¬ ax J t x → f x = x) →
      ∃ H : OpenPartialHomeomorph (E n) (E n),
        (∀ x ∈ safe J a, x ∈ H.source ∧ dist (H x) x < ε) ∧
        (∀ x ∈ safe J a, ¬ ax J s x → H x = x) ∧
        (∀ x ∈ safe J a, ax J s x → normal J (π / 8) x → H x = f x) := by
  classical
  obtain ⟨ρ,hρ,hρ',hd⟩ := radii hσ hs hr (by linarith)
  let b := min (min (ρ/3) ε) (s-t)
  have hb : 0 < b := lt_min (lt_min (by positivity) hε) (sub_pos.mpr ht)
  have hb₁ : 3*b ≤ ρ := by
    linarith [show b ≤ ρ/3 from (min_le_left _ _).trans (min_le_left _ _)]
  have hb₂ : b ≤ ε := (min_le_left _ _).trans (min_le_right _ _)
  have hb₃ : b ≤ s-t := min_le_right _ _
  obtain ⟨d,hd,hcover⟩ := hd b hb
  refine ⟨min d (min b (π/8)),lt_min hd (lt_min hb (by positivity)),fun f hf hi hd' hfix ↦ ?_⟩
  let F := roll J σ
  let S := region J r s
  have hmap : MapsTo F S (box J π R) := fun x hx ↦ hR x (ax_le hx.2 (by linarith))
  have chooseg (x : E n) : ∃ y, x ∈ S → dist y x < b ∧ F y = f (F x) := by
    by_cases hx : x ∈ S
    · obtain ⟨y,hy,h'⟩ := hcover x hx (mem_ball.mpr
        (lt_min_iff.mp (hd' _ (hmap hx))).1)
      exact ⟨y, fun _ ↦ ⟨hy,h'⟩⟩
    exact ⟨x,fun h ↦ (hx h).elim⟩
  choose g hg using chooseg
  obtain ⟨hc,hinj,hagree⟩ := lift (roll_cont J σ) (hf.comp (roll_cont J σ).continuousOn hmap)
    (hi.mono hmap.image_subset) hb (fun x hx ↦ (hρ' x hx).mono (ball_subset_ball hb₁))
    (fun x hx ↦ (hg x hx).1) (fun x hx ↦ (hg x hx).2)
  have fixed (x) (hx : x ∈ S) (hx' : ¬ ax J t x) : g x = x := by
    apply hagree x hx x (by simpa using hb)
    refine (hfix _ (hmap hx) fun h ↦ hx' ?_).symm
    exact fun i hi ↦ by simpa [F,roll,hi] using h i hi
  let G := fun x ↦ if ax J s x then g x else x
  let U := interior (safe J r)
  have cont : ContinuousOn G U := by
    refine hc.mono (t := U ∩ closure {x | ax J s x}) ?_ |>.if ?_ continuousOn_id
    · rw [(ax_closed J s).closure_eq]
      exact fun x hx ↦ ⟨interior_subset hx.1,hx.2⟩
    · intro x hx
      rw [frontier, (ax_closed J s).closure_eq] at hx
      exact fixed x ⟨interior_subset hx.1,hx.2.1⟩
        (fun h ↦ hx.2.2 (mem_interior_iff_mem_nhds.mpr (collar h ht)))
  have stays (x) (hx : x ∈ S) : ax J s (g x) := by
    by_cases h : ax J t x
    · exact ax_near h (hg x hx).1 (by linarith)
    rw [fixed x hx h]
    exact hx.2
  have inj : InjOn G U := by
    intro x hx y hy he
    unfold G at he
    split_ifs at he with hx' hy' hy'
    · exact hinj ⟨interior_subset hx,hx'⟩ ⟨interior_subset hy,hy'⟩ he
    · exact (hy' (he ▸ stays x ⟨interior_subset hx,hx'⟩)).elim
    · exact (hx' (he.symm ▸ stays y ⟨interior_subset hy,hy'⟩)).elim
    exact he
  have hsub : safe J a ⊆ U := by
    intro x hx
    apply mem_interior_iff_mem_nhds.mpr
    refine mem_of_superset (ball_mem_nhds x (sub_pos.mpr ha)) ?_
    intro y hy c hcy
    linarith [mem_ball.mp hy,hx c hcy,dist_triangle_left x c y,dist_comm x y]
  let H := OpenPartialHomeomorph.ofContinuousOpenRestrict (inj.toPartialEquiv G U) cont
    (isOpen_interior.isOpenEmbedding_domRestrict_of_continuousOn_of_injOn
      (E := E n) (F := E n) cont inj rfl).isOpenMap isOpen_interior
  refine ⟨H,fun x hx ↦ ⟨hsub hx,?_⟩,fun x _ hx' ↦ ite_eq_right hx',fun x hx hax hn ↦ ?_⟩
  · change dist (G x) x < ε
    unfold G
    split_ifs with h
    · exact (hg x ⟨interior_subset (hsub hx),h⟩).1.trans_le hb₂
    simpa using hε
  · have hx' : x ∈ S := ⟨interior_subset (hsub hx),hax⟩
    have eq : F x = x := central hσ (fun i hi ↦ by linarith [hn i hi,pi_pos])
    have hm := hmap hx'
    rw [eq] at hm
    obtain ⟨hb',hp'⟩ := lt_min_iff.mp (lt_min_iff.mp (hd' x hm)).2
    change G x = f x
    rw [show G x = g x from ite_eq_left hax]
    apply hagree x hx' _ hb'
    change F (f x) = f (F x)
    rw [eq]
    apply central hσ
    intro i hi
    have hv := (dist_le_pi_dist _ _ i).trans_lt hp'
    rw [Real.dist_eq,abs_lt] at hv
    have ha' := abs_le.mp (hn i hi)
    exact abs_lt.mpr ⟨by linarith [pi_pos],by linarith [pi_pos]⟩

-- Filling and radial compactification preserve a fixed neighbourhood of the axial
-- boundary. The support bound and width of the agreement region are uniform in ε.
private theorem handle (J : Finset (Fin n)) :
    ∃ R > 3*π, ∀ t < π, ∃ b < π, ∃ w > 0, ∀ ε > 0, ∃ δ > 0, ∀ f : E n → E n,
      ContinuousOn f (box J π R) → InjOn f (box J π R) →
      (∀ x ∈ box J π R, dist (f x) x < δ) →
      (∀ x ∈ box J π R, ¬ ax J t x → f x = x) →
      ∃ H : E n ≃ₜ E n, EqOn H f (box J π w) ∧
        (∀ x, x ∉ box J b (3*π) → H x = x) ∧ ∀ x, dist (H x) x < ε := by
  obtain ⟨σ,hσ,-⟩ := J.exists_cycleOn
  obtain ⟨R,hR,hbound⟩ := bound J σ
  refine ⟨R,hR,fun t ht ↦ ?_⟩
  obtain ⟨s,hts,hs⟩ := exists_between (max_lt ht (by linarith [pi_pos] : 2*π/3 < π))
  obtain ⟨r,hsr,hr⟩ := exists_between hs
  obtain ⟨a,hra,ha⟩ := exists_between hr
  obtain ⟨b,hab,hb⟩ := exists_between ha
  let w := min (π/8) (π-b)
  have hw : 0 < w := lt_min (by positivity) (sub_pos.mpr hb)
  refine ⟨b,hb,w,hw,fun ε hε ↦ ?_⟩
  obtain ⟨η,hη,hcomp⟩ := TorusTrick.compactify_small (V := E n)
    (by positivity : 0 < 2*π) (by linarith [pi_pos] : 2*π < 3*π) hε
  have hlow := (max_lt_iff.mp hts).2
  obtain ⟨q,hq,hfill⟩ := fill_holes (holes J) (by linarith [pi_pos] : 0 < a) hab
    (fun _ hc _ hd hne ↦ le_trans (by linarith) (sep J hc hd hne)) (lt_min hη pi_pos)
  obtain ⟨δ,hδ,hext⟩ := exterior hσ hbound (max_lt_iff.mp hts).1 hsr
    (hlow.trans hsr) hra ha hq
  refine ⟨δ,hδ,fun f hf hi hd hfix ↦ ?_⟩
  obtain ⟨L,hL,hLf,hLa⟩ := hext f hf hi hd hfix
  obtain ⟨G,-,hG,hGd⟩ := hfill L (fun x hx ↦ hL x (fun c hc ↦ (hx c hc).le))
  obtain ⟨H,hout,hcore,hray,hHd⟩ := hcomp G (fun x ↦ (lt_min_iff.mp (hGd x)).1)
  have outside (x) (hx : ¬ ax J b x) : G x = x :=
    (hG x (safe_ax hx)).trans (hLf x (safe_ax (fun h ↦ hx (ax_le h hab.le)))
      (fun h ↦ hx (ax_le h (by linarith))))
  have hw' : w ≤ π/8 := min_le_left _ _
  have hwb : w+b ≤ π := by linarith [show w ≤ π-b from min_le_right _ _]
  refine ⟨H,fun x hx ↦ ?_,fun x hx ↦ ?_,hHd⟩
  · have hnorm := in_box hx pi_pos.le le_rfl (by linarith [pi_pos])
    have hnorm' : ‖G x‖ ≤ 2*π := by
      have h := dist_triangle (G x) x 0
      rw [dist_zero_right,dist_zero_right] at h
      linarith [(lt_min_iff.mp (hGd x)).2]
    rw [hcore _ (by linarith [pi_pos]) hnorm', hG x (safe_normal hx.2 hwb)]
    have ha' := safe_normal hx.2 (show w+a ≤ π by linarith)
    by_cases hax : ax J s x
    · exact hLa x ha' hax (fun i hi ↦ (hx.2 i hi).trans hw')
    · rw [hLf _ ha' hax,hfix x ⟨hx.1,fun i hi ↦ (hx.2 i hi).trans (by linarith [pi_pos])⟩
        (fun h ↦ hax (ax_le h (max_lt_iff.mp hts).1.le))]
  · by_cases h : 3*π ≤ ‖x‖
    · exact hout x h
    have hnorm := (pi_norm_le_iff_of_nonneg (by positivity : 0 ≤ 3*π)).mp (not_le.mp h).le
    apply hray x
    intro u hu
    apply outside
    intro h'
    refine hx ⟨fun i hi ↦ le_trans ?_ (h' i hi),fun i _ ↦ hnorm i⟩
    rw [Pi.smul_apply,smul_eq_mul,abs_mul,abs_of_nonneg (by linarith : 0 ≤ u)]
    exact le_mul_of_one_le_left (abs_nonneg _) hu


/-! ## Attaching cells and passing to arbitrary compact sets

The open set of agreement in `Ext` is chosen before the displacement tolerance.
When attaching a cell, shrink its normal coordinates until its support avoids the
previous cells. The residual embedding already fixes a collar of the boundary. -/

private def Ext (K N : Set (E n)) : Prop :=
  ∃ W : Set (E n), IsOpen W ∧ K ⊆ W ∧
    ∀ ε > 0, ∃ δ > 0, ∀ f : E n → E n, ContinuousOn f N → InjOn f N →
      (∀ x ∈ N, dist (f x) x < δ) → ∃ H : E n ≃ₜ E n, EqOn H f W ∧
        ∀ x, dist (H x) x < ε

private theorem compact_box (J : Finset (Fin n)) (s R : ℝ) : IsCompact (box J s R) := by
  let a := max (max s R) 0
  have ha : 0 ≤ a := le_max_right _ _
  apply (isCompact_closedBall (0 : E n) a).of_isClosed_subset
  · have hc : IsClosed {x | normal J R x} := by
      unfold normal
      simp only [ofPred_forall]
      exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
        isClosed_le (continuous_apply i).abs continuous_const
    exact (ax_closed J s).inter hc
  · exact fun x hx ↦ mem_closedBall_zero_iff.mpr
      (in_box hx ha ((le_max_left _ _).trans (le_max_left _ _))
        ((le_max_right _ _).trans (le_max_left _ _)))

variable {K N B W : Set (E n)} {F : ℝ → E n → E n}

private theorem placement (hK : IsCompact K) (hB : B ⊆ interior N)
    (hW : IsOpen W) (hw : K ⊆ W)
    (hF : Continuous (fun z : ℝ × E n ↦ F z.1 z.2))
    (hbase : ∀ x, ax J π x → F 0 x ∈ B)
    (hsep : ∀ x, ax J π x → (F 0 x ∉ K ↔ ∃ b < π, ax J b x)) (R : ℝ) :
    ∃ t < π, ∀ b < π, ∃ u > 0, MapsTo (F u) (box J π R) N ∧
      (∀ x ∈ box J π R, ¬ ax J t x → F u x ∈ W) ∧
      ∀ x ∈ box J b (3*π), F u x ∉ K := by
  have ht : ∀ᶠ p : ℝ × ℝ in 𝓝 (0,π), ∀ x ∈ box J π R,
      F p.1 x ∈ N ∧ (¬ ax J p.2 x → F p.1 x ∈ W) := by
    refine (compact_box J π R).eventually_forall_of_forall_eventually ?_
    intro x hx
    have hc : Continuous (fun z : (ℝ × ℝ) × E n ↦ F z.1.1 z.2) :=
      hF.comp (continuous_fst.fst.prodMk continuous_snd)
    refine Filter.Eventually.and
      (hc.continuousAt.preimage_mem_nhds
        (mem_interior_iff_mem_nhds.mp (hB (hbase x hx.1)))) ?_
    by_cases h : F 0 x ∈ K
    · filter_upwards [hc.continuousAt.preimage_mem_nhds (hW.mem_nhds (hw h))]
        with z hz _
      exact hz
    obtain ⟨b,hb,hx'⟩ := (hsep x hx.1).mp h
    obtain ⟨a,hba,ha⟩ := exists_between hb
    filter_upwards [continuous_fst.snd.continuousAt.preimage_mem_nhds
      (lt_mem_nhds ha),continuous_snd.continuousAt.preimage_mem_nhds (collar hx' hba)]
      with z hz hz' hz''
    exact (hz'' (ax_le hz' (le_of_lt hz))).elim
  rw [nhds_prod_eq] at ht
  obtain ⟨U,hU,V,hV,h⟩ := mem_prod_iff.mp ht
  obtain ⟨t,ht',htV⟩ := (show ∀ᶠ t in 𝓝[<] π, t < π ∧ t ∈ V from
    Filter.Eventually.and self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds hV)).exists
  refine ⟨t,ht',fun b hb ↦ ?_⟩
  have hh : ∀ᶠ u in 𝓝 (0 : ℝ), ∀ x ∈ box J b (3*π), F u x ∉ K := by
    refine (compact_box J b (3*π)).eventually_forall_of_forall_eventually fun x hx ↦ ?_
    exact hF.continuousAt.preimage_mem_nhds
      (hK.isClosed.isOpen_compl.mem_nhds ((hsep x (ax_le hx.1 hb.le)).mpr ⟨b,hb,hx.1⟩))
  have hu : ∀ᶠ u in 𝓝[>] (0 : ℝ), 0 < u := self_mem_nhdsWithin
  obtain ⟨u,hu',huU,h'⟩ := (hu.and (mem_nhdsWithin_of_mem_nhds
    (inter_mem hU hh) : ∀ᶠ u in 𝓝[>] (0 : ℝ), u ∈ U ∧
      ∀ x ∈ box J b (3*π), F u x ∉ K)).exists
  have hc := h (show (u,t) ∈ U ×ˢ V from ⟨huU,htV⟩)
  exact ⟨u,hu',fun x hx ↦ (hc x hx).1,fun x hx ↦ (hc x hx).2,h'⟩

private theorem attach (hK : IsCompact K) (hB : B ⊆ interior N) (hprev : Ext K N)
    (hF : Continuous (fun z : ℝ × E n ↦ F z.1 z.2))
    (he : ∀ u > 0, ∃ e : E n ≃ₜ E n, (e : E n → E n) = F u ∧
      UniformContinuous e ∧ UniformContinuous e.symm)
    (hbase : ∀ x, ax J π x → F 0 x ∈ B)
    (hsep : ∀ x, ax J π x → (F 0 x ∉ K ↔ ∃ b < π, ax J b x))
    (hinner : ∀ u > 0, ∀ w > 0, ∀ y ∈ B, y ∉ K →
      y ∈ F u '' interior (box J π w)) : Ext (K ∪ B) N := by
  obtain ⟨W,hW,hw,hprev⟩ := hprev
  obtain ⟨R,-,hh⟩ := handle J
  obtain ⟨t,ht,hplace⟩ := placement hK hB hW hw hF hbase hsep R
  obtain ⟨b,hb,w,hw',hh⟩ := hh t ht
  obtain ⟨u,hu,hmap,hfix,havoid⟩ := hplace b hb
  obtain ⟨e,heq,he,hei⟩ := he u hu
  rw [← heq] at hmap hfix havoid
  let P := e '' box J b (3*π)
  let D := e '' interior (box J π w)
  have hp : IsClosed P := ((compact_box J b _).image e.continuous).isClosed
  have hd : IsOpen D := e.isOpenMap _ isOpen_interior
  have hk : K ⊆ W ∩ Pᶜ := by
    intro y hy
    refine ⟨hw hy,?_⟩
    rintro ⟨x,hx,rfl⟩
    exact havoid x hx hy
  refine ⟨(W ∩ Pᶜ) ∪ D,(hW.inter hp.isOpen_compl).union hd,?_,fun ε hε ↦ ?_⟩
  · rintro y (hy|hy)
    · exact Or.inl (hk hy)
    by_cases h : y ∈ K
    · exact Or.inl (hk h)
    exact Or.inr (by unfold D; rw [heq]; exact hinner u hu w hw' _ hy h)
  obtain ⟨a,ha,hout⟩ := Metric.uniformContinuous_iff.mp he (ε/2) (half_pos hε)
  obtain ⟨d,hd,hhandle⟩ := hh a ha
  obtain ⟨q,hq,hin⟩ := Metric.uniformContinuous_iff.mp hei d hd
  obtain ⟨p,hp,hpre⟩ := hprev _ (lt_min (half_pos hq) (half_pos hε))
  refine ⟨min p (q/2),lt_min hp (half_pos hq),fun f hf hi hdist ↦ ?_⟩
  obtain ⟨H,hH,hHd⟩ := hpre f hf hi (fun x hx ↦ (lt_min_iff.mp (hdist _ hx)).1)
  let G := fun x ↦ e.symm (H.symm (f (e x)))
  have hG : ContinuousOn G (box J π R) :=
    e.symm.continuous.comp_continuousOn (H.symm.continuous.comp_continuousOn
      (hf.comp e.continuous.continuousOn hmap))
  have hGi : InjOn G (box J π R) :=
    e.symm.injective.injOn.comp (H.symm.injective.injOn.comp (hi.comp e.injective.injOn hmap)
      (mapsTo_univ _ _)) (mapsTo_univ _ _)
  have hGd (x) (hx : x ∈ box J π R) : dist (G x) x < d := by
    let y := H.symm (f (e x))
    have hy : dist y (f (e x)) < q/2 := by
      have h := (lt_min_iff.mp (hHd y)).1
      rwa [show H y = f (e x) from H.apply_symm_apply _,dist_comm] at h
    have h := hin (show dist y (e x) < q by
      linarith [dist_triangle y (f (e x)) (e x),(lt_min_iff.mp (hdist _ (hmap hx))).2])
    rwa [e.symm_apply_apply] at h
  obtain ⟨L,hL,hLf,hLd⟩ := hhandle G hG hGi hGd (by
    intro x hx hn
    unfold G
    rw [← hH (hfix x hx hn),H.symm_apply_apply,e.symm_apply_apply])
  let F' := e.symm.trans (L.trans (e.trans H))
  refine ⟨F',?_,fun y ↦ ?_⟩
  · rintro y (⟨hy,hp'⟩|⟨x,hx,rfl⟩)
    · have hn : e.symm y ∉ box J b (3*π) := fun h ↦ hp' ⟨_,h,e.apply_symm_apply y⟩
      change H (e (L (e.symm y))) = f y
      rw [hLf _ hn,e.apply_symm_apply,hH hy]
    · change H (e (L (e.symm (e x)))) = f (e x)
      rw [e.symm_apply_apply,hL (interior_subset hx)]
      unfold G
      rw [e.apply_symm_apply,H.apply_symm_apply]
  · change dist (H (e (L (e.symm y)))) y < ε
    have h := hout (hLd (e.symm y))
    rw [e.apply_symm_apply] at h
    linarith [dist_triangle (H (e (L (e.symm y)))) (e (L (e.symm y))) y,
      (lt_min_iff.mp (hHd (e (L (e.symm y))))).2]

private abbrev Cell (n : ℕ) := (Fin n → ℤ) × Finset (Fin n)

private def lo (d : ℝ) (c : Cell n) (i : Fin n) := (c.1 i : ℝ) * d

private def cube (d : ℝ) (c : Cell n) : Set (E n) :=
  {x | ∀ i, x i ∈ Icc (lo d c i) (lo d c i + d) ∧ (i ∈ c.2 → x i = lo d c i)}

private def middle (d : ℝ) (c : Cell n) (x : E n) : Prop :=
  ∀ i, i ∉ c.2 → x i ∈ Ioo (lo d c i) (lo d c i + d)

private def closedFaces (d : ℝ) (S : Finset (Cell n)) : Prop :=
  ∀ c ∈ S, ∀ x ∈ cube d c, ¬ middle d c x →
    ∃ a ∈ S, c.2.card < a.2.card ∧ x ∈ cube d a

private def carrier (d : ℝ) (S : Finset (Cell n)) : Set (E n) :=
  ⋃ c ∈ S, cube d c

variable {c a : Cell n} {d : ℝ}

private theorem compact_cube (d : ℝ) (c : Cell n) : IsCompact (cube d c) := by
  have hk : IsCompact (Set.pi univ fun i ↦ Icc (lo d c i) (lo d c i + d)) :=
    isCompact_univ_pi (fun _ ↦ isCompact_Icc)
  refine hk.of_isClosed_subset ?_ (fun x hx i _ ↦ (hx i).1)
  unfold cube
  simp only [ofPred_forall, ofPred_and]
  exact isClosed_iInter fun i ↦ (isClosed_Icc.preimage (continuous_apply i)).inter
    (isClosed_iInter fun _ ↦ isClosed_eq (continuous_apply i) continuous_const)

private theorem compact_carrier (d : ℝ) (S : Finset (Cell n)) : IsCompact (carrier d S) :=
  S.finite_toSet.isCompact_biUnion (fun c _ ↦ compact_cube d c)

private theorem unique (hd : 0 < d) (hx : x ∈ cube d c) (ha : x ∈ cube d a)
    (hm : middle d c x) (hc : c.2.card ≤ a.2.card) : c = a := by
  have he (i) (hi : i ∉ c.2) : c.1 i = a.1 i ∧ i ∉ a.2 := by
    have h := hm i hi
    have h₁ := (ha i).1
    have h' : c.1 i = a.1 i := by
      unfold lo at h h₁
      by_contra hn
      rcases lt_or_gt_of_ne hn with hl|hl
      · have hh : (c.1 i : ℝ) + 1 ≤ a.1 i := by exact_mod_cast Int.add_one_le_of_lt hl
        nlinarith [h.2,h₁.1,mul_le_mul_of_nonneg_right hh hd.le]
      · have hh : (a.1 i : ℝ) + 1 ≤ c.1 i := by exact_mod_cast Int.add_one_le_of_lt hl
        nlinarith [h.1,h₁.2,mul_le_mul_of_nonneg_right hh hd.le]
    refine ⟨h',fun ha' ↦ h.1.ne ?_⟩
    rw [(ha i).2 ha',lo,lo,h']
  have hca : a.2 = c.2 := Finset.eq_of_subset_of_card_le (fun i hi ↦
    by_contra fun h ↦ (he i h).2 hi) hc
  refine Prod.ext (funext fun i ↦ ?_) hca.symm
  by_cases hi : i ∈ c.2
  · have h' : lo d c i = lo d a i := ((hx i).2 hi).symm.trans ((ha i).2 (hca.symm ▸ hi))
    exact Int.cast_injective (α := ℝ) (mul_right_cancel₀ hd.ne' h')
  exact (he i hi).1

private theorem face (hd : 0 < d) (hx : x ∈ cube d c) (hm : ¬ middle d c x) :
    ∃ a : Cell n, cube d a ⊆ cube d c ∧ c.2.card < a.2.card ∧ x ∈ cube d a := by
  unfold middle at hm
  push Not at hm
  obtain ⟨i,hi,h⟩ := hm
  have h' : ∃ k : ℤ, x i = k * d := by
    have h₁ := (hx i).1
    rcases (h₁.1.eq_or_lt) with he|hl
    · exact ⟨_,he.symm⟩
    have he := h₁.2.eq_or_lt.resolve_right fun h' ↦ h ⟨hl,h'⟩
    exact ⟨c.1 i + 1,by rw [he,lo,Int.cast_add,Int.cast_one,add_mul,one_mul]⟩
  obtain ⟨k,hk⟩ := h'
  let a : Cell n := (Function.update c.1 i k, insert i c.2)
  have he : x i = lo d a i := by simp [a,lo,hk]
  have hh (j) (hj : j ≠ i) : lo d a j = lo d c j := by simp [a,lo,hj]
  refine ⟨a,?_,by simp [a,Finset.card_insert_of_notMem hi],?_⟩
  · intro y hy j
    by_cases hj : j = i
    · subst j
      rw [(hy i).2 (Finset.mem_insert_self _ _),← he]
      exact hx i
    · simpa [hh j hj,show j ∈ a.2 ↔ j ∈ c.2 by simp [a,hj]] using hy j
  · intro j
    by_cases hj : j = i
    · subst j
      rw [he]
      exact ⟨⟨le_rfl,le_add_of_nonneg_right hd.le⟩,fun _ ↦ rfl⟩
    · rw [hh j hj, show j ∈ a.2 ↔ j ∈ c.2 by simp [a,hj]]
      exact hx j

private theorem finite_grid (hd : 0 < d) (hN : IsCompact N) :
    {c : Cell n | cube d c ⊆ interior N}.Finite := by
  obtain ⟨R,hR,h⟩ := hN.isBounded.subset_ball_lt 0 0
  obtain ⟨m,hm⟩ := exists_int_gt (R/d)
  have hfin := (Set.Finite.pi' fun _ : Fin n ↦ Set.finite_Icc (-m) m).prod
    (Set.finite_univ (α := Finset (Fin n)))
  refine hfin.subset fun c hc ↦ ⟨fun i ↦ ?_,mem_univ _⟩
  have hmem : lo d c ∈ cube d c := fun _ ↦
    ⟨⟨le_rfl,le_add_of_nonneg_right hd.le⟩,fun _ ↦ rfl⟩
  have hh := (pi_norm_lt_iff hR).mp (mem_ball_zero_iff.mp (h (interior_subset (hc hmem)))) i
  rw [lo, Real.norm_eq_abs, abs_mul,abs_of_pos hd] at hh
  have h' := (lt_div_iff₀ hd).mpr hh |>.trans hm
  have h'' : |c.1 i| < m := by exact_mod_cast h'
  exact abs_le.mp h''.le

private theorem grid (hA : IsCompact B) (hN : IsCompact N) (hB : B ⊆ interior N) :
    ∃ d > 0, ∃ S : Finset (Cell n), closedFaces d S ∧ B ⊆ carrier d S ∧
      ∀ c ∈ S, cube d c ⊆ interior N := by
  classical
  obtain ⟨r,hr,hs⟩ := hA.exists_thickening_subset_open isOpen_interior hB
  let d := r/2
  have hd : 0 < d := half_pos hr
  let S := (finite_grid hd hN).toFinset
  have he (c : Cell n) : c ∈ S ↔ cube d c ⊆ interior N := Set.Finite.mem_toFinset _
  refine ⟨d,hd,S,?_,?_,fun c hc ↦ (he c).mp hc⟩
  · intro c hc x hx hm
    obtain ⟨a,ha,hcard,hx'⟩ := face hd hx hm
    exact ⟨a,(he a).mpr (ha.trans ((he c).mp hc)),hcard,hx'⟩
  · intro x hx
    let c : Cell n := (fun i ↦ ⌊x i/d⌋,∅)
    have hxc : x ∈ cube d c := by
      intro i
      refine ⟨⟨(le_div_iff₀ hd).mp (Int.floor_le _),?_⟩,by simp [c]⟩
      have h := (div_lt_iff₀ hd).mp (Int.lt_floor_add_one (x i/d))
      rw [add_mul,one_mul] at h
      exact h.le
    refine mem_iUnion₂.mpr ⟨c,(he c).mpr ?_,hxc⟩
    intro y hy
    refine hs (mem_thickening_iff.mpr ⟨x,hx,?_⟩)
    apply (dist_pi_lt_iff hr).mpr
    intro i
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [(hy i).1.1,(hy i).1.2,(hxc i).1.1,(hxc i).1.2,
      show d < r from half_lt_self hr]

private def scale (d : ℝ) (c : Cell n) (u : ℝ) (i : Fin n) :=
  if i ∈ c.2 then u else d/(2*π)

private def origin (d : ℝ) (c : Cell n) (i : Fin n) :=
  if i ∈ c.2 then lo d c i else lo d c i + d/2

private def affine (d : ℝ) (c : Cell n) (u : ℝ) (x : E n) : E n :=
  fun i ↦ origin d c i + scale d c u i * x i

private theorem affine_cont (d : ℝ) (c : Cell n) :
    Continuous (fun z : ℝ × E n ↦ affine d c z.1 z.2) := by
  apply continuous_pi
  intro i
  unfold affine scale
  split_ifs <;> fun_prop

private theorem affine_equiv (hd : 0 < d) (c : Cell n) (u : ℝ) (hu : 0 < u) :
    ∃ e : E n ≃ₜ E n, (e : E n → E n) = affine d c u ∧
      UniformContinuous e ∧ UniformContinuous e.symm := by
  let k := scale d c u
  let p := origin d c
  have hk (i) : k i ≠ 0 := by unfold k scale; split_ifs <;> positivity
  let G := fun y : E n ↦ fun i ↦ (k i)⁻¹ * (y i - p i)
  have hf : UniformContinuous (affine d c u) := uniformContinuous_pi.mpr fun i ↦
    uniformContinuous_const.add
      (Real.uniformContinuous_const_mul.comp (Pi.uniformContinuous_proj (fun _ : Fin n ↦ ℝ) i))
  have hg : UniformContinuous G := uniformContinuous_pi.mpr fun i ↦
    Real.uniformContinuous_const_mul.comp
      ((Pi.uniformContinuous_proj (fun _ : Fin n ↦ ℝ) i).sub uniformContinuous_const)
  refine ⟨⟨⟨affine d c u,G,?_,?_⟩,hf.continuous,hg.continuous⟩,rfl,hf,hg⟩
  · intro x
    funext i
    change (k i)⁻¹ * (p i + k i * x i - p i) = x i
    rw [add_sub_cancel_left,inv_mul_cancel_left₀ (hk i)]
  · intro x
    funext i
    change p i + k i * ((k i)⁻¹ * (x i - p i)) = x i
    rw [mul_inv_cancel_left₀ (hk i),add_sub_cancel]

private theorem ends (d : ℝ) (c : Cell n) (u : ℝ) (i : Fin n) (hi : i ∉ c.2) :
    origin d c i + scale d c u i * (-π) = lo d c i ∧
    origin d c i + scale d c u i * π = lo d c i + d := by
  simp only [origin,scale,ite_eq_right hi]
  constructor <;> field_simp <;> ring

private theorem base_mem (hd : 0 < d) (hx : ax c.2 π x) : affine d c 0 x ∈ cube d c := by
  intro i
  by_cases hi : i ∈ c.2
  · simp [affine,origin,scale,hi,hd.le]
  have hs : 0 < scale d c 0 i := by rw [scale,ite_eq_right hi]; positivity
  obtain ⟨hl,hu⟩ := ends d c 0 i hi
  obtain ⟨hl',hu'⟩ := abs_le.mp (hx i hi)
  exact ⟨⟨hl.ge.trans (add_le_add_right (mul_le_mul_of_nonneg_left hl' hs.le) _),
    (add_le_add_right (mul_le_mul_of_nonneg_left hu' hs.le) _).trans_eq hu⟩,fun h ↦ (hi h).elim⟩

private theorem affine_middle (hd : 0 < d) (u : ℝ) :
    middle d c (affine d c u x) ↔ ∃ b < π, ax c.2 b x := by
  have hs (i) (hi : i ∉ c.2) : 0 < scale d c u i := by
    rw [scale,ite_eq_right hi]
    positivity
  have he (i) (hi : i ∉ c.2) :
      affine d c u x i ∈ Ioo (lo d c i) (lo d c i+d) ↔ |x i| < π := by
    obtain ⟨hl,hu⟩ := ends d c u i hi
    rw [mem_Ioo,← hu,← hl,affine,add_lt_add_iff_left,add_lt_add_iff_left,
      mul_lt_mul_iff_right₀ (hs i hi),mul_lt_mul_iff_right₀ (hs i hi),abs_lt]
  constructor
  · intro h
    have h' : ∀ᶠ b in 𝓝[<] π, ∀ i, i ∉ c.2 → |x i| ≤ b := by
      refine eventually_all.mpr fun i ↦ ?_
      by_cases hi : i ∈ c.2
      · exact Eventually.of_forall fun _ hi' ↦ (hi' hi).elim
      filter_upwards [mem_nhdsWithin_of_mem_nhds
        (lt_mem_nhds ((he _ hi).mp (h i hi)))] with b hb _
      exact le_of_lt hb
    exact (Filter.Eventually.and (show ∀ᶠ b in 𝓝[<] π, b < π from self_mem_nhdsWithin) h').exists
  · rintro ⟨b,hb,h⟩ i hi
    exact (he _ hi).mpr ((h i hi).trans_lt hb)

private theorem middle_mem (hd : 0 < d) (u : ℝ) (hu : 0 < u) (w : ℝ) (hw : 0 < w)
    (y : E n) (hy : y ∈ cube d c) (hm : middle d c y) :
    y ∈ affine d c u '' interior (box c.2 π w) := by
  obtain ⟨e,he,-⟩ := affine_equiv hd c u hu
  let x := e.symm y
  have he' : affine d c u x = y := by rw [← he]; exact e.apply_symm_apply _
  obtain ⟨b,hb,hx⟩ := (affine_middle (x := x) (c := c) hd u).mp (he' ▸ hm)
  have hz (i) (hi : i ∈ c.2) : x i = 0 := by
    have h := (congrFun he' i).trans ((hy i).2 hi)
    simpa [affine,origin,scale,hi,hu.ne'] using h
  refine ⟨x,mem_interior_iff_mem_nhds.mpr ?_,he'⟩
  filter_upwards [collar hx hb,ball_mem_nhds x hw] with z hax hd'
  refine ⟨hax,fun i hi ↦ ?_⟩
  have h := (dist_le_pi_dist _ _ i).trans_lt (mem_ball.mp hd')
  rw [hz _ hi,dist_zero_right,Real.norm_eq_abs] at h
  exact h.le

-- Remove a cell with the fewest frozen coordinates. Its entire boundary belongs to
-- the smaller complex, and its relative interior misses every remaining cell.
private theorem extend (hd : 0 < d) (S : Finset (Cell n)) (hs : closedFaces d S)
    (hn : ∀ a ∈ S, cube d a ⊆ interior N) : Ext (carrier d S) N := by
  classical
  induction S using Finset.eraseInduction with | _ S ih
  rcases S.eq_empty_or_nonempty with rfl|hne
  · exact ⟨∅,isOpen_empty,by simp [carrier],fun ε hε ↦
      ⟨1,one_pos,fun _ _ _ _ ↦ ⟨Homeomorph.refl _,eqOn_empty _ _,fun x ↦ by simpa using hε⟩⟩⟩
  obtain ⟨a,ha,hmin⟩ := S.exists_min_image (fun a ↦ a.2.card) hne
  let U := S.erase a
  have hU : U ⊆ S := Finset.erase_subset _ _
  have hf (c) (hc : c ∈ S) (x) (hx : x ∈ cube d c) (hm : ¬ middle d c x) :
      ∃ b ∈ U, c.2.card < b.2.card ∧ x ∈ cube d b := by
    obtain ⟨b,hb,hlt,hx'⟩ := hs c hc x hx hm
    have hne' : b ≠ a := by
      rintro rfl
      exact (not_lt_of_ge (hmin c hc)) hlt
    exact ⟨b,Finset.mem_erase.mpr ⟨hne',hb⟩,hlt,hx'⟩
  have prev := ih a ha (fun c hc ↦ hf c (hU hc)) (fun c hc ↦ hn c (hU hc))
  have hmid (x) (hx : x ∈ cube d a) : x ∉ carrier d U ↔ middle d a x := by
    constructor
    · intro hx'
      by_contra hnot
      obtain ⟨b,hb,-,hx''⟩ := hf a ha x hx hnot
      exact hx' (mem_iUnion₂.mpr ⟨b,hb,hx''⟩)
    · intro hm hx'
      obtain ⟨b,hb,hx''⟩ := mem_iUnion₂.mp hx'
      exact (Finset.mem_erase.mp hb).1 (unique hd hx hx'' hm (hmin b (hU hb))).symm
  have he : carrier d S = carrier d U ∪ cube d a := by
    unfold carrier U
    rw [union_comm,← Finset.set_biUnion_insert,Finset.insert_erase ha]
  rw [he]
  exact attach (compact_carrier d U) (hn a ha) prev (affine_cont d a) (affine_equiv hd a)
    (fun _ hx ↦ base_mem hd hx)
    (fun x hx ↦ (hmid _ (base_mem hd hx)).trans (affine_middle hd 0))
    (fun u hu w hw y hy hy' ↦ middle_mem hd u hu w hw y hy ((hmid _ hy).mp hy'))

end

end Handle

/-- Controlled extension of a small perturbation from an arbitrary compact subset
of the interior of a compact Euclidean neighbourhood. -/
public theorem single_extension (n : ℕ) : SingleExtension n := by
  intro A N ha hn hsub ε hε
  obtain ⟨d,hd,S,hf,hA,hN⟩ := Handle.grid ha hn hsub
  obtain ⟨W,-,hw,h⟩ := Handle.extend hd S hf hN
  obtain ⟨δ,hδ,he⟩ := h ε hε
  refine ⟨δ,hδ,fun f hf hi hdist ↦ ?_⟩
  obtain ⟨H,hH,hHd⟩ := he f hf hi hdist
  exact ⟨H,hH.mono (hA.trans hw),hHd⟩

/-- Prajs's inverse-limit representation holds in all positive dimensions. -/
public theorem proved : PrajsHomogeneousLocallyNManifoldComponentsInverseLimitCovering := by
  intro n X _ _ hx hh hc
  exact of_controlled_extension (single_extension n).parametric hx hh hc

assert_standard_axioms proved

end TopologyByExample.OpenProblems.Resolved.TbeOp1638
