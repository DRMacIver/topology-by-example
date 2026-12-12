/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Topology.MetricSpace.Perfect
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Consequences of van Mill's translation property

When every homeomorphism of a topological group is a translation, evaluation at the
identity identifies its compact-open homeomorphism group with the original space.
The extension property in §3.3 of van Mill's *A topological group having no
homeomorphisms other than translations* also makes each one-point deletion rigid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.VanMillProfile

section Group

variable {G : Type} [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  (bool : ∀ x : G, x + x = 0)
  (translations : ∀ e : G ≃ₜ G, ∃ a : G, ∀ x, e x = x + a)

/-- A compatible additive group gives a compatible multiplicative group. -/
theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure G := by
  let : Group G := inferInstanceAs (Group (Multiplicative G))
  exact ⟨inferInstance, { continuous_mul := continuous_add, continuous_inv := continuous_neg }⟩

include bool in
/-- Translation by the sum of two points interchanges them. -/
theorem bihomogeneous : BihomogeneousSpace G := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addRight (x + y), ?_, ?_⟩⟩
  · change x + (x + y) = y
    rw [← add_assoc, bool, zero_add]
  · change y + (x + y) = x
    rw [add_comm x y, ← add_assoc, bool, zero_add]

include translations

omit [IsTopologicalAddGroup G] in
/-- The image of zero determines a translation. -/
theorem apply_eq_add_zero (e : G ≃ₜ G) (x : G) : e x = x + e 0 := by
  obtain ⟨a, ha⟩ := translations e
  rw [ha x, ha 0, zero_add]

/-- The action on points is sharply transitive. -/
theorem uniquelyHomogeneous : UniquelyHomogeneousSpace G := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), ?_, ?_⟩⟩
  · exact add_sub_cancel x y
  · intro e he
    obtain ⟨a, ha⟩ := translations e
    apply Homeomorph.ext
    intro z
    change e z = z + (y - x)
    rw [ha, ← he, ha x, add_sub_cancel_left]

omit [IsTopologicalAddGroup G] in
/-- All homeomorphisms commute. -/
theorem abelian : AbelianHomeomorphismGroup G := by
  refine ⟨fun e f ↦ Homeomorph.ext fun x ↦ ?_⟩
  change f (e x) = e (f x)
  obtain ⟨a, ha⟩ := translations e
  obtain ⟨b, hb⟩ := translations f
  rw [hb, ha, ha, hb, add_right_comm]

include bool in
omit [IsTopologicalAddGroup G] in
/-- Every homeomorphism squares to the identity. -/
theorem torsion : TorsionHomeomorphismGroup G := by
  refine ⟨fun e ↦ ⟨2, by decide, funext fun x ↦ ?_⟩⟩
  obtain ⟨a, ha⟩ := translations e
  change e (e x) = x
  rw [ha, ha x, add_assoc, bool, add_zero]

/-- Evaluation at zero is a homeomorphism for the compact-open topology. -/
def evalZeroHomeomorph :
    let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
    (G ≃ₜ G) ≃ₜ G := by
  let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
  exact
    { toFun := fun e ↦ e 0
      invFun := Homeomorph.addRight
      left_inv := fun e ↦ Homeomorph.ext fun x ↦ (apply_eq_add_zero translations e x).symm
      right_inv := fun a ↦ zero_add a
      continuous_toFun := by
        have h : Continuous (fun e : G ≃ₜ G ↦ e.toContinuousMap) := continuous_induced_dom
        exact (continuous_eval_const (F := C(G, G)) (0 : G)).comp h
      continuous_invFun := by
        rw [continuous_induced_rng]
        exact ContinuousMap.continuous_of_continuous_uncurry _ (continuous_snd.add continuous_fst) }

omit [IsTopologicalAddGroup G] in
/-- Van Mill §5. A topological automorphism fixes zero and is therefore trivial. -/
theorem automorphism_eq_id (e : G ≃ₜ+ G) (x : G) : e x = x := by
  have h : e x = x + e 0 := apply_eq_add_zero translations e.toHomeomorph x
  rwa [map_zero, add_zero] at h

/-- Van Mill §7. Evaluation at zero identifies the entire homeomorphism group,
with its compact-open topology, with the original topological group. -/
def evalZeroIso :
    let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
    (G ≃ₜ G) ≃ₜ* Multiplicative G := by
  let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
  exact
    { (evalZeroHomeomorph translations : (G ≃ₜ G) ≃ₜ Multiplicative G) with
      map_mul' := fun e f ↦ by
        change e (f 0) = e 0 + f 0
        exact (apply_eq_add_zero translations e (f 0)).trans (add_comm _ _) }

/-- Composition and inversion are continuous even without local compactness. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup G := by
  let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
  let e := evalZeroHomeomorph translations
  have h : Continuous (fun f : G ≃ₜ G ↦ f 0) := e.continuous
  refine ⟨?_, ?_⟩
  · apply (e.symm.continuous.comp ((h.comp continuous_fst).add (h.comp continuous_snd))).congr
    intro p
    apply e.injective
    rw [comp_apply, e.apply_symm_apply]
    exact (apply_eq_add_zero translations p.2 (p.1 0)).symm
  · apply (e.symm.continuous.comp h.neg).congr
    intro f
    apply e.injective
    rw [comp_apply, e.apply_symm_apply]
    change -(f 0) = f.symm 0
    apply f.injective
    rw [apply_eq_add_zero translations f, neg_add_cancel, f.apply_symm_apply]

omit translations [IsTopologicalAddGroup G]

omit [TopologicalSpace G] in
private theorem punctured_eq_id (p : G)
    (e : ({p}ᶜ : Set G) → ({p}ᶜ : Set G)) (a : G)
    (ha : ∀ x, (e x).val = x.val + a) : ∀ x, e x = x := by
  have hzero : a = 0 := by
    by_contra hn
    have hx : p - a ∈ ({p}ᶜ : Set G) := by
      change p - a ≠ p
      exact fun h ↦ hn (by simpa [h] using (sub_add_cancel p a))
    exact (e ⟨p - a, hx⟩).property ((ha _).trans (sub_add_cancel p a))
  exact fun x ↦ Subtype.ext <| (ha x).trans (by rw [hzero, add_zero])

omit [AddCommGroup G] in
private theorem extend_punctured (p : G)
    (e : ({p}ᶜ : Set G) → ({p}ᶜ : Set G)) (hc : Continuous e) :
    ∃ f : G → G, ContinuousOn f {p}ᶜ ∧ ∀ x, f x.val = (e x).val := by
  classical
  let D : Set G := {p}ᶜ
  let f : G → G := fun x ↦ if h : x ∈ D then e ⟨x, h⟩ else p
  have he : ∀ x : D, f x = e x := fun x ↦ dite_eq_left x.property
  refine ⟨f, ?_, he⟩
  rw [continuousOn_iff_continuous_domRestrict]
  exact (continuous_subtypeVal.comp hc).congr fun x ↦ (he x).symm

/-- Van Mill's Theorem 6.1. A translation preserving the complement of one point must
fix the missing point. -/
theorem punctured_rigid
    (extend : ∀ A : Set G, A.Countable → ∀ f : G → G, ContinuousOn f Aᶜ →
      Set.InjOn f Aᶜ → ∃ a : G, ∀ x ∈ Aᶜ, f x = x + a)
    (p : G) : RigidSpace ({p}ᶜ : Set G) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨f, hc, he⟩ := extend_punctured p e e.continuous
  have hi : Set.InjOn f {p}ᶜ := by
    intro x hx y hy h
    exact congrArg Subtype.val <| e.injective <| Subtype.ext <|
      (he ⟨x, hx⟩).symm.trans (h.trans (he ⟨y, hy⟩))
  obtain ⟨a, ha⟩ := extend {p} (countable_singleton p) f hc hi
  exact Homeomorph.ext (punctured_eq_id p e a fun x ↦ (he x).symm.trans (ha x x.property))

/-- The strengthening following Theorem 6.1. A constant-or-translation dichotomy
on cocountable domains makes each punctured space rigid even for nonconstant
continuous self-maps. -/
theorem punctured_constant_or_id
    (extend : ∀ A : Set G, A.Countable → ∀ f : G → G, ContinuousOn f Aᶜ →
      (∃ a : G, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a : G, ∀ x ∈ Aᶜ, f x = x + a)
    (p : G) (e : ({p}ᶜ : Set G) → ({p}ᶜ : Set G)) (hc : Continuous e) :
    (∀ x y, e x = e y) ∨ e = id := by
  obtain ⟨f, hf, he⟩ := extend_punctured p e hc
  rcases extend {p} (countable_singleton p) f hf with ⟨a, ha⟩ | ⟨a, ha⟩
  · have h : ∀ x, (e x).val = a := fun x ↦ (he x).symm.trans (ha x x.property)
    exact Or.inl fun x y ↦ Subtype.ext ((h x).trans (h y).symm)
  · exact Or.inr (funext (punctured_eq_id p e a fun x ↦ (he x).symm.trans (ha x x.property)))

end Group

/-- A proper subgroup meeting every uncountable closed set has only countable compacta.
Translate a putative uncountable compactum into another coset. -/
theorem compact_countable {X : Type} [TopologicalSpace X] [AddCommGroup X]
    [IsTopologicalAddGroup X] [T2Space X] (H : AddSubgroup X)
    (hproper : (H : Set X) ≠ Set.univ)
    (hhit : ∀ K : Set X, IsClosed K → ¬K.Countable → (K ∩ (H : Set X)).Nonempty) :
    ∀ K : Set H, IsCompact K → K.Countable := by
  intro K hk
  by_contra hu
  apply hproper
  refine eq_univ_of_forall fun x ↦ ?_
  let f : H → X := fun y ↦ y.val + x
  have hf : Continuous f := continuous_subtypeVal.add continuous_const
  have hi : Injective f := fun _ _ h ↦ Subtype.ext (add_right_cancel h)
  have huc : ¬(f '' K).Countable :=
    fun hc ↦ hu (countable_of_injective_of_countable_image hi.injOn hc)
  obtain ⟨_, ⟨y, _, rfl⟩, hy⟩ := hhit _ (hk.image hf).isClosed huc
  simpa [f] using H.sub_mem hy y.property

section Compacta

variable {G : Type} [TopologicalSpace G] [MetrizableSpace G]
  (hcompact : ∀ K : Set G, IsCompact K → K.Countable)

include hcompact

/-- Countability of compacta excludes nondegenerate subcontinua. -/
theorem punctiform : PunctiformSpace G :=
  ⟨fun K hk hp ↦ (hcompact K hk).isTotallyDisconnected K (Subset.refl K) hp⟩

/-- In particular no two distinct points are joined by a path. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace G := by
  let := punctiform hcompact
  exact PolishSpaces.punctiform_totallyPathDisconnected

variable [ConnectedSpace G] [Nontrivial G]

omit hcompact in
/-- A connected metrizable space with two distinct points is uncountable. -/
theorem not_countable : ¬Countable G := by
  intro h
  exact not_subsingleton G ⟨fun x y ↦ isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

/-- Countably many compacta cannot cover the space. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace G := by
  intro h
  apply not_countable (G := G)
  rw [← countable_univ_iff, ← iUnion_compactCovering G]
  exact countable_iUnion fun n ↦ hcompact _ (isCompact_compactCovering G n)

/-- The whole space cannot be compact. -/
theorem not_compact : ¬CompactSpace G := by
  intro h
  exact not_sigmaCompact hcompact inferInstance

/-- A Polish space with these properties would contain a compact Cantor copy. -/
theorem not_polish : ¬PolishSpace G := by
  intro h
  have hu : ¬(univ : Set G).Countable := fun hc ↦ not_countable (countable_univ_iff.mp hc)
  obtain ⟨f, _, hc, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
  have hr := hcompact _ (isCompact_range hc)
  have hcard : #(ℕ → Bool) = 𝔠 := by simp
  have : Countable (ℕ → Bool) := countable_univ_iff.mp (by simpa using hr.preimage hi)
  have hle := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
  rw [hcard] at hle
  exact aleph0_lt_continuum.not_ge hle

/-- A second-countable such space has no compatible complete metric. -/
theorem not_completelyMetrizable [SecondCountableTopology G] :
    ¬IsCompletelyMetrizableSpace G := by
  intro h
  exact not_polish hcompact inferInstance

end Compacta

section Negatives

variable {G : Type} [TopologicalSpace G] [Nontrivial G] [ConnectedSpace G]

/-- A connected nontrivial space is not discrete. -/
theorem not_discrete : ¬DiscreteTopology G := by
  intro h
  exact not_subsingleton G ⟨fun x y ↦ isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

variable [AddCommGroup G] [IsTopologicalAddGroup G]
  (bool : ∀ x : G, x + x = 0)
  (translations : ∀ e : G ≃ₜ G, ∃ a : G, ∀ x, e x = x + a)

omit [ConnectedSpace G] in
/-- Nonzero translations have no fixed points. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty G := by
  intro h
  let := admitsTopologicalGroupStructure (G := G)
  exact not_subsingleton G HomeoGroups.admitsGroup_hfpp_subsingleton

/-- Distinct points give distinct translations. -/
theorem not_countableHomeomorphismGroup [MetrizableSpace G] :
    ¬CountableHomeomorphismGroup G := by
  intro h
  have hc := CountableHomeomorphismGroup.out (X := G)
  have hr := countable_range (fun e : G ≃ₜ G ↦ e 0)
  apply not_countable (G := G)
  refine countable_univ_iff.mp (hr.mono fun x _ ↦ ?_)
  exact ⟨Homeomorph.addRight x, zero_add x⟩

omit [IsTopologicalAddGroup G]

variable [T2Space G]

include translations

/-- Sharp transitivity rules out strong local homogeneity here. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace G := by
  intro h
  let := abelian translations
  exact not_discrete (G := G) HomeoGroups.slh_abelian_t0_discrete

/-- The action cannot be doubly transitive. -/
theorem not_stronglyTwoHomogeneous : ¬StronglyTwoHomogeneousSpace G := by
  intro h
  let := abelian translations
  exact not_discrete (G := G) HomeoGroups.stronglyTwoHomogeneous_abelian_t0_discrete

omit [T2Space G] in
include bool in
/-- An involution cannot carry a countable dense set onto a proper superset. -/
theorem not_cdh [MetrizableSpace G] [SecondCountableTopology G] :
    ¬CountableDenseHomogeneousSpace G := by
  intro h
  obtain ⟨D, hc, hd⟩ := SeparableSpace.exists_countable_dense (α := G)
  obtain ⟨p, hp⟩ : ∃ p, p ∉ D := by
    by_contra! hn
    exact not_countable (G := G) (countable_univ_iff.mp (hc.mono fun x _ ↦ hn x))
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out D (insert p D) hc hd (hc.insert p)
    (hd.mono (subset_insert p D))
  obtain ⟨a, ha⟩ := translations e
  obtain ⟨x, hx, hxp⟩ := show p ∈ e '' D by rw [he]; exact mem_insert p D
  obtain ⟨y, hy, hyx⟩ := show x ∈ e '' D by
    rw [he]
    exact mem_insert_of_mem p hx
  have hpy : p = y := by rw [← hxp, ← hyx, ha, ha y, add_assoc, bool, add_zero]
  exact hp (hpy.symm ▸ hy)

end Negatives

end TopologyByExample.VanMillProfile
