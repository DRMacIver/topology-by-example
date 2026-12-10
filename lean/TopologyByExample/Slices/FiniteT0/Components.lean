/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Piecewise
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Components of finite spaces

Path components of Alexandrov spaces are clopen. An H-space structure restricts
to the path component containing its unit and extends from any clopen subspace.
The connected case of Stong's theorem follows by minimizing the image of a map
homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FiniteT0

variable {X : Type*} [TopologicalSpace X]

/-- In an Alexandrov space, path components are clopen. -/
theorem isClopen_pathComponent [AlexandrovDiscrete X] (x : X) :
    IsClopen (pathComponent x) := by
  have step {a b : X} (h : a ⤳ b) : Joined a b :=
    (h.joinedIn (F := univ) (mem_univ _) (mem_univ _)).joined
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_iff_forall_specializes.mpr ?_⟩
  · exact isOpen_iff_forall_specializes.mpr fun a b hab hb ha ↦
      hb (Joined.trans ha (step hab))
  · exact fun a b hab hb ↦ Joined.trans hb (step hab).symm

/-- Connected and path components coincide in an Alexandrov space. -/
theorem pathComponent_eq_connectedComponent [AlexandrovDiscrete X] (x : X) :
    pathComponent x = connectedComponent x :=
  (pathComponent_subset_component x).antisymm
    ((isClopen_pathComponent x).connectedComponent_subset (mem_pathComponent_self x))

/-- A function defined by continuous restrictions on either side of a clopen split is
continuous. -/
theorem continuous_clopen_ite {Y : Type*} [TopologicalSpace Y]
    {s : Set X} [DecidablePred (· ∈ s)] (hs : IsClopen s) {f g : X → Y}
    (hf : ContinuousOn f s) (hg : ContinuousOn g sᶜ) :
    Continuous (fun x ↦ if x ∈ s then f x else g x) := by
  refine continuous_piecewise ?_ ?_ ?_
  · simp [hs.frontier_eq]
  · simpa only [hs.isClosed.closure_eq] using hf
  · simpa only [hs.compl.isClosed.closure_eq] using hg

/-- A nonempty clopen subspace is a retract. The retraction fixes its points and sends
the complement to the designated point. -/
noncomputable def clopenRetraction {s : Set X} (hs : IsClopen s) (e : s) : C(X, s) := by
  classical
  refine ⟨fun x ↦ if h : x ∈ s then ⟨x, h⟩ else e, ?_⟩
  have hcont : ContinuousOn (fun x ↦ if h : x ∈ s then (⟨x, h⟩ : s) else e) s := by
    rw [continuousOn_iff_continuous_domRestrict]
    apply continuous_id.congr
    intro x
    change x = (if h : (x : X) ∈ s then ⟨x, h⟩ else e)
    rw [dite_eq_left x.property]
  have hconst : ContinuousOn (fun x ↦ if h : x ∈ s then (⟨x, h⟩ : s) else e) sᶜ :=
    continuousOn_const.congr fun _ hx ↦ dite_eq_right hx
  have h := continuous_clopen_ite hs hcont hconst
  simpa only [ite_self] using h

@[simp] theorem clopenRetraction_apply_subtype {s : Set X} (hs : IsClopen s) (e x : s) :
    clopenRetraction hs e x = x := by
  classical
  exact dite_eq_left x.property

/-- Restrict an H-space structure to a clopen subspace containing its homotopy unit. -/
@[instance_reducible]
noncomputable def hSpaceClopenSubtype {s : Set X} (hs : IsClopen s) (h : HSpace X) (he : h.e ∈ s) :
    HSpace s := by
  let e : s := ⟨h.e, he⟩
  let r := clopenRetraction hs e
  let i : C(s, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let m : C(s × s, s) := r.comp (h.hmul.comp (i.prodMap i))
  have hr (x : s) : r x = x := clopenRetraction_apply_subtype hs e x
  refine ⟨m, e, ?_, ?_, ?_⟩
  · change r (h.hmul (h.e, h.e)) = e
    rw [h.hmul_e_e]
    exact hr e
  · let F : I × s → s := fun p ↦ r (h.eHmul (p.1, p.2))
    refine ⟨⟨⟨F, ?_⟩, ?_, ?_⟩, ?_⟩
    · exact r.continuous.comp ((map_continuous h.eHmul).comp (continuous_fst.prodMk
        (continuous_subtypeVal.comp continuous_snd)))
    · intro x
      change r (h.eHmul (0, x)) = _
      rw [h.eHmul.apply_zero]
      rfl
    · intro x
      change r (h.eHmul (1, x)) = x
      rw [h.eHmul.apply_one]
      exact hr x
    · intro t x hx
      obtain rfl : x = e := mem_singleton_iff.1 hx
      change r (h.eHmul (t, h.e)) = _
      have hrel : h.eHmul (t, h.e) = h.hmul (h.e, h.e) :=
        h.eHmul.prop' t h.e (mem_singleton _)
      rw [hrel]
      rfl
  · let F : I × s → s := fun p ↦ r (h.hmulE (p.1, p.2))
    refine ⟨⟨⟨F, ?_⟩, ?_, ?_⟩, ?_⟩
    · exact r.continuous.comp ((map_continuous h.hmulE).comp (continuous_fst.prodMk
        (continuous_subtypeVal.comp continuous_snd)))
    · intro x
      change r (h.hmulE (0, x)) = _
      rw [h.hmulE.apply_zero]
      rfl
    · intro x
      change r (h.hmulE (1, x)) = x
      rw [h.hmulE.apply_one]
      exact hr x
    · intro t x hx
      obtain rfl : x = e := mem_singleton_iff.1 hx
      change r (h.hmulE (t, h.e)) = _
      have hrel : h.hmulE (t, h.e) = h.hmul (h.e, h.e) :=
        h.hmulE.prop' t h.e (mem_singleton _)
      rw [hrel]
      rfl

/-- Extend an H-space structure from a clopen subspace, using the identity translations off
the subspace. -/
@[instance_reducible]
noncomputable def hSpaceOfClopenSubtype {s : Set X} (hs : IsClopen s) (h : HSpace s) :
    HSpace X := by
  classical
  let e : X := h.e
  let r := clopenRetraction hs h.e
  let μ : X × X → X := fun p ↦ if p.1 ∈ s then
    if p.2 ∈ s then (h.hmul (r p.1, r p.2) : X) else p.2
    else p.1
  have hprod : Continuous (fun p : X × X ↦ (h.hmul (r p.1, r p.2) : X)) :=
    continuous_subtypeVal.comp (h.hmul.continuous.comp ((r.continuous.comp continuous_fst).prodMk
      (r.continuous.comp continuous_snd)))
  have hμ : Continuous μ := by
    unfold μ
    refine continuous_clopen_ite (hs.preimage continuous_fst) ?_ continuous_fst.continuousOn
    exact (continuous_clopen_ite (hs.preimage continuous_snd) hprod.continuousOn
      continuous_snd.continuousOn).continuousOn
  have he : e ∈ s := h.e.property
  have hre : r e = h.e := clopenRetraction_apply_subtype hs h.e h.e
  refine ⟨⟨μ, hμ⟩, e, ?_, ?_, ?_⟩
  · change μ (e, e) = e
    simp [μ, he, hre, h.hmul_e_e, e]
  · let F : I × X → X := fun p ↦ if p.2 ∈ s then (h.eHmul (p.1, r p.2) : X) else p.2
    have hF : Continuous F := continuous_clopen_ite (hs.preimage continuous_snd)
      (continuous_subtypeVal.comp ((map_continuous h.eHmul).comp
        (continuous_fst.prodMk (r.continuous.comp continuous_snd)))).continuousOn
      continuous_snd.continuousOn
    refine ⟨⟨⟨F, hF⟩, ?_, ?_⟩, ?_⟩
    · intro x
      change F (0, x) = μ (e, x)
      simp [F, μ, he, hre]
    · intro x
      change F (1, x) = x
      by_cases hx : x ∈ s
      · have hrx : r x = ⟨x, hx⟩ := clopenRetraction_apply_subtype hs h.e ⟨x, hx⟩
        simp [F, hx, hrx]
      · simp [F, hx]
    · intro t x hx
      obtain rfl : x = e := mem_singleton_iff.1 hx
      change F (t, e) = μ (e, e)
      rw [show μ (e, e) = e by simp [μ, he, hre, h.hmul_e_e, e]]
      have hrel : h.eHmul (t, h.e) = h.hmul (h.e, h.e) :=
        h.eHmul.prop' t h.e (mem_singleton _)
      simp [F, he, hre, hrel, h.hmul_e_e, e]
  · let F : I × X → X := fun p ↦ if p.2 ∈ s then (h.hmulE (p.1, r p.2) : X) else p.2
    have hF : Continuous F := continuous_clopen_ite (hs.preimage continuous_snd)
      (continuous_subtypeVal.comp ((map_continuous h.hmulE).comp
        (continuous_fst.prodMk (r.continuous.comp continuous_snd)))).continuousOn
      continuous_snd.continuousOn
    refine ⟨⟨⟨F, hF⟩, ?_, ?_⟩, ?_⟩
    · intro x
      change F (0, x) = μ (x, e)
      simp [F, μ, he, hre]
    · intro x
      change F (1, x) = x
      by_cases hx : x ∈ s
      · have hrx : r x = ⟨x, hx⟩ := clopenRetraction_apply_subtype hs h.e ⟨x, hx⟩
        simp [F, hx, hrx]
      · simp [F, hx]
    · intro t x hx
      obtain rfl : x = e := mem_singleton_iff.1 hx
      change F (t, e) = μ (e, e)
      rw [show μ (e, e) = e by simp [μ, he, hre, h.hmul_e_e, e]]
      have hrel : h.hmulE (t, h.e) = h.hmul (h.e, h.e) :=
        h.hmulE.prop' t h.e (mem_singleton _)
      simp [F, he, hre, hrel, h.hmul_e_e, e]

/-- An Alexandrov space admits an H-space structure exactly when some path component does. -/
theorem admitsHSpaceStructure_iff_pathComponent [AlexandrovDiscrete X] :
    AdmitsHSpaceStructure X ↔ ∃ x : X, AdmitsHSpaceStructure (pathComponent x) := by
  constructor
  · rintro ⟨⟨h⟩⟩
    exact ⟨h.e, ⟨⟨hSpaceClopenSubtype (isClopen_pathComponent h.e) h
      (mem_pathComponent_self _)⟩⟩⟩
  · rintro ⟨x, ⟨⟨h⟩⟩⟩
    exact ⟨⟨hSpaceOfClopenSubtype (isClopen_pathComponent x) h⟩⟩

/-- A surjective continuous self-map of a finite space is a homeomorphism. -/
noncomputable def finiteHomeomorphOfSurjective [Finite X] (f : C(X, X))
    (hf : Function.Surjective f) : X ≃ₜ X := by
  let e : Equiv.Perm X := Equiv.ofBijective f ⟨Finite.injective_iff_surjective.mpr hf, hf⟩
  have he : Continuous e := f.continuous
  refine ⟨e, he, ?_⟩
  obtain ⟨n, hn, hp⟩ := (isOfFinOrder_of_finite e).exists_pow_eq_one
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  rw [pow_succ] at hp
  have hi : e ^ k = e⁻¹ := eq_inv_of_mul_eq_one_left hp
  change Continuous (⇑(e⁻¹))
  rw [← hi, Equiv.Perm.coe_pow]
  exact he.iterate _

open ContinuousMap in
/-- Every connected finite T₀ H-space is contractible. This is Stong's H-space
theorem in the connected case. -/
theorem contractibleSpace_of_admitsHSpaceStructure [Finite X] [T0Space X] [PreconnectedSpace X]
    (h : AdmitsHSpaceStructure X) : ContractibleSpace X := by
  classical
  obtain ⟨⟨h⟩⟩ := h
  let : Nonempty X := ⟨h.e⟩
  let : ConnectedSpace X := ⟨inferInstance⟩
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let : PathPreconnectedSpace X := pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  let : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  -- Rather than construct a minimal core, use a smallest image of a self-map
  -- homotopic to the identity. Translations induce permutations of that image.
  let P (n : ℕ) := ∃ f : C(X, X), f.Homotopic (ContinuousMap.id X) ∧ (range f).ncard = n
  have hex : ∃ n, P n :=
    ⟨_, ContinuousMap.id X, Homotopic.refl _, rfl⟩
  obtain ⟨f, hf, hcard⟩ := Nat.find_spec hex
  have hleast (g : C(X, X)) (hg : g.Homotopic (ContinuousMap.id X)) :
      (range f).ncard ≤ (range g).ncard := hcard.symm ▸ Nat.find_min' hex ⟨g, hg, rfl⟩
  let A := range f
  let r : C(X, A) := ⟨fun x ↦ ⟨f x, mem_range_self x⟩,
    f.continuous.subtype_mk fun x ↦ mem_range_self x⟩
  let i : C(A, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hsurj (g : C(X, X)) (hg : g.Homotopic (ContinuousMap.id X)) :
      Function.Surjective (r.comp (g.comp i)) := by
    let q := f.comp (g.comp f)
    have hq : q.Homotopic (ContinuousMap.id X) := by
      simpa only [id_comp] using hf.comp (hg.comp hf)
    have hrange : range q = range f :=
      eq_of_subset_of_ncard_le (fun _ ⟨x, hx⟩ ↦ ⟨g (f x), hx⟩) (hleast q hq)
    intro y
    have hy : (y : X) ∈ range q := hrange.symm ▸ y.property
    obtain ⟨x, hx⟩ := hy
    exact ⟨r x, Subtype.ext hx⟩
  have hconst (a : X) : (const X h.e).Homotopic (const X a) := by
    let p := (PathPreconnectedSpace.joined h.e a).somePath
    exact ⟨⟨⟨fun t ↦ p t.1, p.continuous.comp continuous_fst⟩,
      fun _ ↦ p.source, fun _ ↦ p.target⟩⟩
  let L (a : X) := h.hmul.comp ((const X a).prodMk (ContinuousMap.id X))
  let R (a : X) := h.hmul.comp ((ContinuousMap.id X).prodMk (const X a))
  have hL (a : X) : (L a).Homotopic (ContinuousMap.id X) :=
    ((Homotopic.refl h.hmul).comp ((hconst a).prodMk (.refl _))).symm.trans
      ⟨h.eHmul.toHomotopy⟩
  have hR (a : X) : (R a).Homotopic (ContinuousMap.id X) :=
    ((Homotopic.refl h.hmul).comp ((Homotopic.refl _).prodMk (hconst a))).symm.trans
      ⟨h.hmulE.toHomotopy⟩
  let : HomogeneousSpace A := ⟨fun x y ↦ by
    obtain ⟨a, ha⟩ := hsurj (R x) (hR x) y
    exact ⟨finiteHomeomorphOfSurjective _ (hsurj (L a) (hL a)), ha⟩⟩
  have : ConnectedSpace A := isConnected_iff_connectedSpace.mp (isConnected_range f.continuous)
  have : DiscreteTopology A := homogeneousSpace_iff_discreteTopology.mp inferInstance
  have hsub : Subsingleton A := ⟨fun a b ↦ by
    have hcl : IsClopen ({b} : Set A) := ⟨isClosed_discrete _, isOpen_discrete _⟩
    have hU : ({b} : Set A) = univ := hcl.eq_univ (singleton_nonempty _)
    exact mem_singleton_iff.mp (hU.symm ▸ mem_univ a)⟩
  exact (contractible_iff_id_nullhomotopic X).mpr ⟨f h.e, hf.symm.trans
    (show f.Homotopic (const X (f h.e)) by
      have heq : f = const X (f h.e) :=
        ContinuousMap.ext fun x ↦ congrArg Subtype.val (hsub.elim (r x) (r h.e))
      rw [← heq])⟩

/-- In a finite T₀ space admitting an H-space structure, some path component is
contractible. -/
theorem exists_contractible_pathComponent [Finite X] [T0Space X]
    (h : AdmitsHSpaceStructure X) : ∃ x : X, ContractibleSpace (pathComponent x) := by
  obtain ⟨x, hx⟩ := admitsHSpaceStructure_iff_pathComponent.mp h
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  exact ⟨x, contractibleSpace_of_admitsHSpaceStructure hx⟩

/-- The finite aspherical Euler comparison, stated as a deferred literature input.
A component of the finite order complex with abelian fundamental group is a torus
up to homotopy. It contributes one for trivial fundamental group and zero otherwise.
This statement uses the rational Euler sum and counts the corresponding path
components of the original finite space. -/
def AsphericalAbelianEulerFormula (X : Type*) [TopologicalSpace X] : Prop :=
  AsphericalSpace X → AbelianFundamentalGroupSpace X →
    ∀ N : ℕ, (∀ n, N ≤ n → Subsingleton (SingularHomology ℚ X n)) →
      (∀ n, Module.Finite ℚ (SingularHomology ℚ X n)) →
      (∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)) =
        (Nat.card {c : ZerothHomotopy X // ∃ x : X, ZerothHomotopy.mk x = c ∧
          Subsingleton (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩)} : ℤ)

/-- Given the finite aspherical Euler comparison, an H-space with abelian fundamental groups
and no higher homotopy has positive Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace_of_hSpace [Finite X] [T0Space X]
    (formula : AsphericalAbelianEulerFormula X) (ha : AsphericalSpace X)
    (hab : AbelianFundamentalGroupSpace X) (hh : AdmitsHSpaceStructure X) :
    ¬ EulerCharacteristicZeroSpace X := by
  obtain ⟨x, hx⟩ := exists_contractible_pathComponent hh
  have : ContractibleSpace (pathComponent x) := hx
  have : SimplyConnectedSpace (pathComponent x) := inferInstance
  let Q := {c : ZerothHomotopy X // ∃ x : X, ZerothHomotopy.mk x = c ∧
    Subsingleton (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩)}
  have : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  have : Nonempty Q := ⟨⟨ZerothHomotopy.mk x, x, rfl, inferInstance⟩⟩
  have hpos : 0 < Nat.card Q := Nat.card_pos
  rintro ⟨N, hn, hf, hz⟩
  have hcount : _ = (Nat.card Q : ℤ) := formula ha hab N hn hf
  rw [hz] at hcount
  exact hpos.ne' (Int.ofNat_eq_zero.mp hcount.symm)

end TopologyByExample.FiniteT0
