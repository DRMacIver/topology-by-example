/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidSlots.Family
public import TopologyByExample.Theorems.TinyBundle055

/-!
# One-point compactifications of slot sums

* If every autohomeomorphism of `OnePoint X` fixes `∞`, every autohomeomorphism of `OnePoint X`
  extends one of `X`, so rigidity, finiteness, countability, commutativity and torsion of the
  homeomorphism group pass from `X` to `OnePoint X`, and `OnePoint X` has the homeomorphism
  fixed-point property.
* The one-point compactification of a second-countable locally compact Hausdorff space is second
  countable (hence metrizable).
* A criterion for the failure of open orbits, strong local homogeneity, finitely many orbits and
  countable dense homogeneity: an open set of non-isolated points that every orbit meets at most
  once.
* For a slot sum `RigidSlots.Space m`, every autohomeomorphism of `OnePoint (Space m)` fixes `∞`,
  and the homeomorphism group of `OnePoint (Space m)` is that of `Space m`; we record the
  resulting properties of `OnePoint (Space m)`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function OnePoint

namespace TopologyByExample

namespace OnePointFix

variable {X : Type*} [TopologicalSpace X]

/-- An autohomeomorphism of `OnePoint X` fixing `∞` extends an autohomeomorphism of `X`. -/
theorem exists_eq_onePointCongr (h : OnePoint X ≃ₜ OnePoint X) (hinf : h ∞ = ∞) :
    ∃ f : X ≃ₜ X, h = f.onePointCongr := by
  have hr : h '' range ((↑) : X → OnePoint X) = range ((↑) : X → OnePoint X) := by
    rw [← compl_compl (range _), compl_range_coe, h.image_compl, image_singleton, hinf]
  let e : X ≃ₜ range ((↑) : X → OnePoint X) := isOpenEmbedding_coe.isEmbedding.toHomeomorph
  let f : X ≃ₜ X := e.trans ((h.image (range _)).trans ((Homeomorph.setCongr hr).trans e.symm))
  have hf : ∀ x, ((f x : X) : OnePoint X) = h x := fun x ↦
    congrArg Subtype.val (e.apply_symm_apply
      (Homeomorph.setCongr hr (h.image (range ((↑) : X → OnePoint X)) (e x))))
  refine ⟨f, Homeomorph.ext fun p ↦ ?_⟩
  induction p using OnePoint.rec with
  | infty => exact hinf
  | coe x => exact (hf x).symm

variable (hfix : ∀ h : OnePoint X ≃ₜ OnePoint X, h ∞ = ∞)
include hfix

theorem onePointCongr_surjective :
    Surjective fun f : X ≃ₜ X ↦ f.onePointCongr := fun h ↦
  let ⟨f, hf⟩ := exists_eq_onePointCongr h (hfix h)
  ⟨f, hf.symm⟩

theorem rigidSpace [RigidSpace X] : RigidSpace (OnePoint X) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, rfl⟩ := exists_eq_onePointCongr h (hfix h)
  rw [RigidSpace.out f]
  refine Homeomorph.ext fun p ↦ ?_
  induction p using OnePoint.rec <;> rfl

theorem finiteHomeomorphismGroup [h : FiniteHomeomorphismGroup X] :
    FiniteHomeomorphismGroup (OnePoint X) :=
  have := h.out
  ⟨Finite.of_surjective _ (onePointCongr_surjective hfix)⟩

theorem countableHomeomorphismGroup [h : CountableHomeomorphismGroup X] :
    CountableHomeomorphismGroup (OnePoint X) :=
  have := h.out
  ⟨(onePointCongr_surjective hfix).countable⟩

theorem abelianHomeomorphismGroup [h : AbelianHomeomorphismGroup X] :
    AbelianHomeomorphismGroup (OnePoint X) := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨f, rfl⟩ := exists_eq_onePointCongr a (hfix a)
  obtain ⟨g, rfl⟩ := exists_eq_onePointCongr b (hfix b)
  have hfg := congrArg (fun e : X ≃ₜ X ↦ (e : X → X)) (h.out f g)
  refine Homeomorph.ext fun p ↦ ?_
  induction p using OnePoint.rec with
  | infty => rfl
  | coe x =>
    change ((g (f x) : X) : OnePoint X) = ((f (g x) : X) : OnePoint X)
    exact congrArg _ (congrFun hfg x)

theorem torsionHomeomorphismGroup [h : TorsionHomeomorphismGroup X] :
    TorsionHomeomorphismGroup (OnePoint X) := by
  refine ⟨fun a ↦ ?_⟩
  obtain ⟨f, rfl⟩ := exists_eq_onePointCongr a (hfix a)
  obtain ⟨n, hn, hf⟩ := h.out f
  refine ⟨n, hn, funext fun p ↦ ?_⟩
  induction p using OnePoint.rec with
  | infty => exact Function.iterate_fixed (hfix _) n
  | coe x =>
    have key : ∀ k, (⇑f.onePointCongr)^[k] (x : OnePoint X) = ((f^[k] x : X) : OnePoint X) := by
      intro k
      induction k with
      | zero => rfl
      | succ k ih => rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']; rfl
    rw [key, hf]
    rfl

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty (OnePoint X) :=
  ⟨fun h ↦ ⟨∞, hfix h⟩⟩

end OnePointFix

/-- The one-point compactification of a second-countable locally compact Hausdorff space is
second countable. -/
theorem OnePoint.secondCountableTopology_of {X' : Type*} [TopologicalSpace X']
    [SecondCountableTopology X'] [LocallyCompactSpace X'] [T2Space X'] :
    SecondCountableTopology (OnePoint X') := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis X'
  let K := CompactExhaustion.choice X'
  let B' : Set (Set (OnePoint X')) :=
    ((fun b ↦ ((↑) '' b : Set (OnePoint X'))) '' B) ∪ range fun n ↦ ((↑) '' K n)ᶜ
  refine (isTopologicalBasis_of_isOpen_of_nhds (s := B') ?_ ?_).secondCountableTopology
    ((hBc.image _).union (countable_range _))
  · rintro u (⟨b, hb, rfl⟩ | ⟨n, rfl⟩)
    · exact isOpenEmbedding_coe.isOpenMap _ (hB.isOpen hb)
    · exact (isClosed_image_coe.2 ⟨(K.isCompact n).isClosed, K.isCompact n⟩).isOpen_compl
  · intro a u ha hu
    induction a using OnePoint.rec with
    | infty =>
      obtain ⟨n, hn⟩ := K.exists_superset_of_isCompact ((isOpen_iff_of_mem ha).1 hu).2
      refine ⟨((↑) '' K n)ᶜ, Or.inr ⟨n, rfl⟩, infty_notMem_image_coe, fun p hp ↦ ?_⟩
      induction p using OnePoint.rec with
      | infty => exact ha
      | coe y =>
        by_contra hy
        exact hp (mem_image_of_mem _ (hn hy))
    | coe x =>
      obtain ⟨b, hb, hxb, hbu⟩ := hB.exists_subset_of_mem_open (a := x) ha
        (hu.preimage continuous_coe)
      exact ⟨(↑) '' b, Or.inl ⟨b, hb, rfl⟩, mem_image_of_mem _ hxb, image_subset_iff.2 hbu⟩

namespace OrbitSlot

variable {X : Type*} [TopologicalSpace X] {U : Set X} (hUo : IsOpen U)
  (hiso : ∀ u ∈ U, ¬IsOpen ({u} : Set X))
  (horb : ∀ (h : X ≃ₜ X) (x : X), x ∈ U → h x ∈ U → h x = x)

include horb in
theorem orbit_inter_subsingleton (s : X) :
    ({y | ∃ h : X ≃ₜ X, h s = y} ∩ U).Subsingleton := by
  rintro _ ⟨⟨a, rfl⟩, ha⟩ _ ⟨⟨b, rfl⟩, hb⟩
  have := horb (a.symm.trans b) (a s) ha (by simpa using hb)
  simpa using this.symm

include hUo hiso horb

/-- An open set of non-isolated points meeting every orbit at most once rules out open orbits. -/
theorem not_openOrbitsSpace (hU : U.Nonempty) : ¬OpenOrbitsSpace X := by
  rintro ⟨ho⟩
  obtain ⟨u, hu⟩ := hU
  have heq : {y | ∃ h : X ≃ₜ X, h u = y} ∩ U = {u} :=
    Subset.antisymm (fun y hy ↦ orbit_inter_subsingleton horb u hy ⟨⟨Homeomorph.refl X, rfl⟩, hu⟩)
      (singleton_subset_iff.2 ⟨⟨Homeomorph.refl X, rfl⟩, hu⟩)
  exact hiso u hu (heq ▸ (ho u).inter hUo)

/-- An open set of non-isolated points meeting every orbit at most once rules out strong local
homogeneity. -/
theorem not_stronglyLocallyHomogeneousSpace (hU : U.Nonempty) :
    ¬StronglyLocallyHomogeneousSpace X := by
  rintro ⟨h⟩
  obtain ⟨u, hu⟩ := hU
  obtain ⟨V, hVo, huV, hVU, htr⟩ := h u U hUo hu
  have : ∃ v ∈ V, v ≠ u := by
    by_contra! hall
    have : V = {u} := Subset.antisymm (fun v hv ↦ hall v hv) (singleton_subset_iff.2 huV)
    exact hiso u hu (this ▸ hVo)
  obtain ⟨v, hv, hvu⟩ := this
  obtain ⟨g, hg, -⟩ := htr u huV v hv
  exact hvu (hg ▸ horb g u hu (hg ▸ hVU hv))

omit hUo hiso in
/-- An infinite set meeting every orbit at most once rules out finitely many orbits. -/
theorem not_finitelyManyOrbitsSpace (hU : U.Infinite) : ¬FinitelyManyOrbitsSpace X := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  rintro ⟨S, hS, hcov⟩
  refine hU ((hS.biUnion fun s _ ↦ (orbit_inter_subsingleton horb s).finite).subset fun u hu ↦ ?_)
  obtain ⟨s, hs, h, rfl⟩ := hcov u
  exact mem_iUnion₂.2 ⟨s, hs, ⟨h, rfl⟩, hu⟩

omit hUo hiso in
/-- In a separable space, an uncountable set meeting every orbit at most once rules out countable
dense homogeneity. -/
theorem not_countableDenseHomogeneousSpace [SeparableSpace X] (hU : ¬U.Countable) :
    ¬CountableDenseHomogeneousSpace X := by
  rintro ⟨hcdh⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have hO : (⋃ d ∈ D, {y | ∃ h : X ≃ₜ X, h d = y} ∩ U).Countable :=
    hDc.biUnion fun d _ ↦ (orbit_inter_subsingleton horb d).countable
  obtain ⟨x, hxU, hxO⟩ : ∃ x ∈ U, x ∉ ⋃ d ∈ D, {y | ∃ h : X ≃ₜ X, h d = y} ∩ U := by
    by_contra! hall
    exact hU (hO.mono hall)
  obtain ⟨h, hh⟩ := hcdh D (insert x D) hDc hDd (hDc.insert _) (hDd.mono (subset_insert _ _))
  obtain ⟨d, hd, hde⟩ : x ∈ h '' D := hh ▸ mem_insert _ _
  exact hxO (mem_iUnion₂.2 ⟨d, hd, ⟨h, hde⟩, hxU⟩)

end OrbitSlot

namespace RigidSlots

variable {m : ℕ → ℕ}

theorem isClosed_range_mk (s : Slot m) : IsClosed (range (mk s)) :=
  (isCompact_range (continuous_mk s)).isClosed

instance weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace (Space m) :=
  ⟨fun p ↦ ⟨range (mk p.1), isCompact_range (continuous_mk _),
    (isOpen_range_mk _).mem_nhds (mem_range_mk_iff.2 rfl)⟩⟩

instance locallyCompactSpace : LocallyCompactSpace (Space m) := inferInstance

/-- The image of a slot in the one-point compactification. -/
abbrev slotIn (s : Slot m) : Set (OnePoint (Space m)) := (↑) '' range (mk s)

theorem isClopen_slotIn (s : Slot m) : IsClopen (slotIn s) :=
  ⟨isClosed_image_coe.2 ⟨isClosed_range_mk s, isCompact_range (continuous_mk s)⟩,
    isOpenEmbedding_coe.isOpenMap _ (isOpen_range_mk s)⟩

/-- Every autohomeomorphism of the one-point compactification of a slot sum fixes `∞`: the
component of `∞` is `{∞}`, while every other point lies in a nondegenerate open connected slot. -/
theorem onePoint_fix (h : OnePoint (Space m) ≃ₜ OnePoint (Space m)) : h ∞ = ∞ := by
  by_contra hne
  obtain ⟨y, hy⟩ := ne_infty_iff_exists.1 hne
  have hSc : IsPreconnected (slotIn y.1) :=
    (isPreconnected_range (continuous_mk _)).image _ continuous_coe.continuousOn
  have hP : IsPreconnected (h.symm '' slotIn y.1) := hSc.image _ h.symm.continuous.continuousOn
  have hinf : ∞ ∈ h.symm '' slotIn y.1 :=
    ⟨h ∞, hy ▸ mem_image_of_mem _ (mem_range_mk_iff.2 rfl), h.symm_apply_apply ∞⟩
  obtain ⟨z, hz⟩ := exists_ne y.2
  have hqP : h.symm ((mk y.1 z : Space m) : OnePoint (Space m)) ∈ h.symm '' slotIn y.1 :=
    mem_image_of_mem _ (mem_image_of_mem _ (mem_range_self z))
  have hq : h.symm ((mk y.1 z : Space m) : OnePoint (Space m)) ≠ ∞ := fun e ↦ by
    rw [← h.symm_apply_apply ∞, ← hy] at e
    have := congrArg val (coe_injective (h.symm.injective e))
    exact hz (Subtype.ext this)
  obtain ⟨x, hx⟩ := ne_infty_iff_exists.1 hq
  have := hP.subset_isClopen (isClopen_slotIn x.1)
    ⟨_, hqP, hx ▸ mem_image_of_mem _ (mem_range_mk_iff.2 rfl)⟩
  exact infty_notMem_image_coe (this hinf)

theorem onePoint_iso (s : Slot m) : ∀ u ∈ slotIn s, ¬IsOpen ({u} : Set (OnePoint (Space m))) := by
  rintro _ ⟨_, ⟨z, rfl⟩, rfl⟩ ho
  have hc : Continuous fun w ↦ ((mk s w : Space m) : OnePoint (Space m)) :=
    continuous_coe.comp (continuous_mk s)
  have heq : (fun w ↦ ((mk s w : Space m) : OnePoint (Space m))) ⁻¹'
      {((mk s z : Space m) : OnePoint (Space m))} = {z} := by
    ext w
    simp [mk]
  exact RigidSubtree.not_isOpen_singleton _ z (heq ▸ ho.preimage hc)

theorem onePoint_orb (s : Slot m) (h : OnePoint (Space m) ≃ₜ OnePoint (Space m))
    (x : OnePoint (Space m)) (hx : x ∈ slotIn s) (hhx : h x ∈ slotIn s) : h x = x := by
  obtain ⟨_, ⟨z, rfl⟩, rfl⟩ := hx
  obtain ⟨f, rfl⟩ := OnePointFix.exists_eq_onePointCongr h (onePoint_fix h)
  obtain ⟨y, hy, hyx⟩ := hhx
  change ((f (mk s z) : Space m) : OnePoint (Space m)) = ((mk s z : Space m) : OnePoint (Space m))
  have hyx' : y = f (mk s z) := coe_injective hyx
  refine congrArg _ (ext_of_fst ?_ (val_apply f _))
  rw [← hyx']
  exact mem_range_mk_iff.1 hy

theorem onePoint_not_countable_slotIn (s : Slot m) : ¬(slotIn s).Countable := fun hc ↦ by
  have hinj : Injective fun w ↦ ((mk s w : Space m) : OnePoint (Space m)) :=
    coe_injective.comp sigma_mk_injective
  exact not_countable_univ ((hc.preimage hinj).mono fun w _ ↦ mem_image_of_mem _ (mem_range_self w))

section Occupied

variable (hocc : ∃ n, 0 < m n)
include hocc

theorem slotIn_nonempty : ∃ s : Slot m, (slotIn s).Nonempty :=
  let ⟨n, hn⟩ := hocc
  ⟨⟨n, ⟨0, hn⟩⟩, _, mem_image_of_mem _ (mem_range_self (RigidSubtree.root _))⟩

theorem onePoint_not_openOrbitsSpace : ¬OpenOrbitsSpace (OnePoint (Space m)) :=
  let ⟨s, hs⟩ := slotIn_nonempty hocc
  OrbitSlot.not_openOrbitsSpace (isClopen_slotIn s).isOpen (onePoint_iso s) (onePoint_orb s) hs

theorem onePoint_not_stronglyLocallyHomogeneousSpace :
    ¬StronglyLocallyHomogeneousSpace (OnePoint (Space m)) :=
  let ⟨s, hs⟩ := slotIn_nonempty hocc
  OrbitSlot.not_stronglyLocallyHomogeneousSpace (isClopen_slotIn s).isOpen (onePoint_iso s)
    (onePoint_orb s) hs

theorem onePoint_not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace (OnePoint (Space m)) :=
  let ⟨s, _⟩ := slotIn_nonempty hocc
  OrbitSlot.not_finitelyManyOrbitsSpace (onePoint_orb s)
    fun hfin ↦ onePoint_not_countable_slotIn s hfin.countable

theorem onePoint_not_homogeneousSpace : ¬HomogeneousSpace (OnePoint (Space m)) := fun _ ↦
  onePoint_not_finitelyManyOrbitsSpace hocc HomeoGroups.homogeneous_finitelyManyOrbits

theorem onePoint_not_bihomogeneousSpace : ¬BihomogeneousSpace (OnePoint (Space m)) := fun _ ↦
  onePoint_not_homogeneousSpace hocc PolishSpaces.bihomogeneous_homogeneous

theorem onePoint_not_stronglyTwoHomogeneousSpace :
    ¬StronglyTwoHomogeneousSpace (OnePoint (Space m)) := fun _ ↦
  onePoint_not_bihomogeneousSpace hocc HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

theorem onePoint_not_uniquelyHomogeneousSpace :
    ¬UniquelyHomogeneousSpace (OnePoint (Space m)) := fun _ ↦
  onePoint_not_homogeneousSpace hocc HomeoGroups.uniquelyHomogeneous_homogeneous

theorem onePoint_not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure (OnePoint (Space m)) := fun _ ↦
  onePoint_not_bihomogeneousSpace hocc PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

theorem onePoint_not_discreteTopology : ¬DiscreteTopology (OnePoint (Space m)) := fun _ ↦
  let ⟨s, u, hu⟩ := slotIn_nonempty hocc
  onePoint_iso s u hu (isOpen_discrete _)

theorem onePoint_not_finite : ¬Finite (OnePoint (Space m)) := fun _ ↦
  let ⟨s, _⟩ := slotIn_nonempty hocc
  onePoint_not_countable_slotIn s (Set.toFinite _).countable

theorem onePoint_not_preconnectedSpace : ¬PreconnectedSpace (OnePoint (Space m)) := fun _ ↦
  let ⟨s, hs⟩ := slotIn_nonempty hocc
  infty_notMem_image_coe (((isClopen_slotIn s).eq_univ hs).symm ▸ mem_univ ∞ :
    ∞ ∈ slotIn s)

end Occupied

theorem onePoint_secondCountableTopology : SecondCountableTopology (OnePoint (Space m)) :=
  OnePoint.secondCountableTopology_of

theorem onePoint_not_countableDenseHomogeneousSpace (hocc : ∃ n, 0 < m n) :
    ¬CountableDenseHomogeneousSpace (OnePoint (Space m)) :=
  have := onePoint_secondCountableTopology (m := m)
  let ⟨s, _⟩ := slotIn_nonempty hocc
  OrbitSlot.not_countableDenseHomogeneousSpace (onePoint_orb s) (onePoint_not_countable_slotIn s)

theorem onePoint_metrizableSpace : MetrizableSpace (OnePoint (Space m)) :=
  have := onePoint_secondCountableTopology (m := m)
  inferInstance

theorem onePoint_separableSpace : SeparableSpace (OnePoint (Space m)) :=
  have := onePoint_secondCountableTopology (m := m)
  inferInstance

theorem onePoint_compactSpace : CompactSpace (OnePoint (Space m)) := inferInstance

theorem onePoint_compactOpenHomeoGroup : CompactOpenHomeoGroup (OnePoint (Space m)) :=
  HomeoGroups.compact_t2_compactOpenHomeoGroup

theorem onePoint_homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty (OnePoint (Space m)) :=
  OnePointFix.homeomorphismFixedPointProperty onePoint_fix

theorem onePoint_rigidSpace (hm : ∀ n, m n ≤ 1) : RigidSpace (OnePoint (Space m)) :=
  have := rigidSpace hm
  OnePointFix.rigidSpace onePoint_fix

theorem onePoint_not_rigidSpace_of (h : ∃ n, 2 ≤ m n) : ¬RigidSpace (OnePoint (Space m)) :=
  fun hr ↦ not_rigidSpace_of h ((HomeoGroups.onePointExtension _).rigid hr)

theorem onePoint_finiteHomeomorphismGroup_of (h : ∃ N, ∀ n, N ≤ n → m n ≤ 1) :
    FiniteHomeomorphismGroup (OnePoint (Space m)) :=
  have := finiteHomeomorphismGroup_of h
  OnePointFix.finiteHomeomorphismGroup onePoint_fix

theorem onePoint_not_countableHomeomorphismGroup (h : Set.Infinite {n | 2 ≤ m n}) :
    ¬CountableHomeomorphismGroup (OnePoint (Space m)) := fun hc ↦
  not_countableHomeomorphismGroup h ((HomeoGroups.onePointExtension _).countableGroup hc)

theorem onePoint_abelianHomeomorphismGroup (hm : ∀ n, m n ≤ 2) :
    AbelianHomeomorphismGroup (OnePoint (Space m)) :=
  have := abelianHomeomorphismGroup hm
  OnePointFix.abelianHomeomorphismGroup onePoint_fix

theorem onePoint_not_abelianHomeomorphismGroup_of (h : ∃ n, 3 ≤ m n) :
    ¬AbelianHomeomorphismGroup (OnePoint (Space m)) := fun ha ↦
  not_abelianHomeomorphismGroup_of h ((HomeoGroups.onePointExtension _).abelian ha)

theorem onePoint_torsionHomeomorphismGroup_of (h : ∃ K, ∀ n, m n ≤ K) :
    TorsionHomeomorphismGroup (OnePoint (Space m)) :=
  have := torsionHomeomorphismGroup_of h
  OnePointFix.torsionHomeomorphismGroup onePoint_fix

theorem onePoint_not_torsionHomeomorphismGroup (h : ∀ K, ∃ n, K ≤ m n) :
    ¬TorsionHomeomorphismGroup (OnePoint (Space m)) := fun ht ↦
  not_torsionHomeomorphismGroup h ((HomeoGroups.onePointExtension _).torsion ht)

/-- The one-point compactification of a slot sum with infinitely many slots has no isolated
point. -/
theorem onePoint_not_hasIsolatedPoint (h : ∀ n, 0 < m n) :
    ¬HasIsolatedPoint (OnePoint (Space m)) := by
  rintro ⟨x, hx⟩
  induction x using OnePoint.rec with
  | infty =>
    have := infinite_slot h
    refine not_compactSpace (m := m) ⟨?_⟩
    rw [OnePoint.isOpen_iff_of_mem (mem_singleton _)] at hx
    have heq : (((↑) : Space m → OnePoint (Space m)) ⁻¹' {∞})ᶜ = univ := by
      ext
      simp
    exact heq ▸ hx.2
  | coe x =>
    have := hx.preimage OnePoint.continuous_coe
    have heq : ((↑) : Space m → OnePoint (Space m)) ⁻¹' {(x : OnePoint (Space m))} = {x} := by
      ext
      simp
    exact not_hasIsolatedPoint ⟨⟨x, heq ▸ this⟩⟩

end RigidSlots

end TopologyByExample
