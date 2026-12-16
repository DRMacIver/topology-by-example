/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.OrderExtra

/-!
# Subspaces of full cardinality in Toronto spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

private theorem full {s : Set X} (h : #X ≤ #s) : Nonempty (X ≃ₜ s) :=
  out s (Cardinal.eq.mp (le_antisymm h (mk_set_le _)))

private theorem discrete {s : Set X} (h : #X ≤ #s) (hd : IsDiscrete s) :
    DiscreteTopology X := by
  obtain ⟨e⟩ := full h
  exact e.discreteTopology_iff.mpr (isDiscrete_iff_discreteTopology.mp hd)

/-- Deleting a point preserves the homeomorphism type of an infinite Toronto space. -/
theorem no_cut_point (hn : ¬ Finite X) : ¬ HasCutPoint X := by
  have := not_finite_iff_infinite.mp hn
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  obtain ⟨e⟩ := full (mk_compl_of_infinite ({p} : Set X) (by
    rw [mk_singleton]
    exact one_lt_aleph0.trans_le (aleph0_le_mk X))).ge
  exact hp (isPreconnected_iff_preconnectedSpace.mpr
    ((Homeomorph.preconnectedSpace_iff e).mp inferInstance))

/-- A discrete subset of size continuum suffices when the ambient size is continuum. -/
theorem discrete_of_continuum (hd : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s)
    (hc : #X = 𝔠) : DiscreteTopology X := by
  obtain ⟨s, -, h, hs⟩ := hd
  exact discrete (hc.le.trans hs) h

/-- At size ℵ₁ any uncountable discrete subspace has full size. -/
theorem discrete_of_uncountable_spread (hn : ¬ CountableSpread X) (hc : #X = ℵ₁) :
    DiscreteTopology X := by
  have he : ∃ s : Set X, IsDiscrete s ∧ ¬ s.Countable := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨s, hd, hs⟩ := he
  exact discrete (hc.le.trans (aleph_one_le_iff.mpr
    (aleph0_lt_mk_iff.mpr (not_countable_iff.mp (mt countable_coe_iff.mp hs))))) hd

private theorem isolated {s : Set X} (h : #X ≤ #s) {U : Set X} (ho : IsOpen U)
    {x : X} (hx : x ∈ U) (hd : Disjoint s U) : HasIsolatedPoint X := by
  obtain ⟨e⟩ := full (h.trans (mk_le_mk_of_subset (subset_insert x s)))
  apply (Homeomorph.hasIsolatedPoint_iff e).mpr
  let p : ↥(insert x s) := ⟨x, mem_insert _ _⟩
  refine ⟨p, ?_⟩
  have he : ({p} : Set ↥(insert x s)) = Subtype.val ⁻¹' U := by
    ext y
    refine ⟨fun h ↦ (mem_singleton_iff.mp h).symm ▸ hx, fun hy ↦ ?_⟩
    exact Subtype.ext (y.property.resolve_right fun hs ↦ disjoint_left.mp hd hs hy)
  rw [he]
  exact ho.preimage continuous_subtypeVal

/-- Adjoin one isolated point to a large set missing an open set. -/
theorem isolated_of_not_hyperconnected (hh : ¬ PreirreducibleSpace X) (hn : ¬ Finite X) :
    HasIsolatedPoint X := by
  have := not_finite_iff_infinite.mp hn
  by_contra hi
  refine hh ⟨?_⟩
  rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
  rcases lt_or_ge (#U) (#X) with h | h
  · exact (hi (isolated (mk_compl_of_infinite U h).ge hu hx disjoint_compl_left)).elim
  by_contra hd
  exact hi (isolated h hv hy (disjoint_left.mpr fun z hz hz' ↦ hd ⟨z, mem_univ _, hz, hz'⟩))

/-- Immediate successors yield a discrete subset of full cardinality in an infinite well-order. -/
theorem discrete_of_ordinal [OrdinalTopologySpace X] : DiscreteTopology X := by
  obtain ⟨o, hw, ht⟩ := OrdinalTopologySpace.out (X := X)
  cases finite_or_infinite X with
  | inl hf => infer_instance
  | inr hi =>
    let := SuccOrder.ofLinearWellFoundedLT X
    let M : Set X := {x | IsMax x}
    have hm : M.Subsingleton := by
      intro x hx y hy
      exact (le_total x y).elim (fun h ↦ le_antisymm h (hx h)) fun h ↦ le_antisymm (hy h) h
    have he := mk_compl_of_infinite M ((mk_le_one_iff_set_subsingleton.mpr hm).trans_lt
      (one_lt_aleph0.trans_le (aleph0_le_mk X)))
    let f (x : ↥Mᶜ) := Order.succ x.val
    have hf : Function.Injective f := fun x y h ↦ Subtype.ext
      ((Order.succ_eq_succ_iff_of_not_isMax x.property y.property).mp h)
    refine discrete ((mk_range_eq f hf).trans he).ge ?_
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨x, rfl⟩
    have ho : IsOpen ({f x} : Set X) := SuccOrder.isOpen_singleton_of_not_isSuccLimit
      (Order.not_isSuccLimit_iff.mpr (Or.inr (Order.not_isSuccPrelimit_iff.mpr
        ⟨x.val, Order.covBy_succ_of_not_isMax x.property⟩)))
    exact ⟨_, ho, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self _))⟩

/-- A symmetric relation invariant under embeddings either has no edges or has no
isolated vertices in any subspace of full size. -/
private theorem neighbour [Infinite X] (R : X → X → Prop)
    (hs : ∀ x y, R x y → R y x)
    (he : ∀ f : X → X, IsEmbedding f → ∀ x y, R (f x) (f y) ↔ R x y)
    (hn : ∃ x y, R x y) {s : Set X} (h : #X ≤ #s) (x : X) (hx : x ∈ s) :
    ∃ y ∈ s, R x y := by
  have transfer {A : Set X} (e : X ≃ₜ A) (a b : X) :
      R (e a).val (e b).val ↔ R a b :=
    he (Subtype.val ∘ e) (IsEmbedding.subtypeVal.comp e.isEmbedding) a b
  let D := {x | ∃ y, R x y}
  have hall (a : X) : ∃ b, R a b := by
    rcases lt_or_ge (#D) (#X) with hd | hd
    · obtain ⟨e⟩ := full (mk_compl_of_infinite D hd).ge
      obtain ⟨u, v, huv⟩ := hn
      exact ((e u).property ⟨_, (transfer e u v).mpr huv⟩).elim
    obtain ⟨e⟩ := full hd
    obtain ⟨b, hb⟩ := (e a).property
    obtain ⟨c, hc⟩ := e.surjective ⟨b, _, hs _ _ hb⟩
    exact ⟨c, (transfer e a c).mp (by rw [hc]; exact hb)⟩
  obtain ⟨e⟩ := full h
  obtain ⟨a, ha⟩ := e.surjective ⟨x, hx⟩
  obtain ⟨b, hb⟩ := hall a
  refine ⟨_, (e b).property, ?_⟩
  have hr := (transfer e a b).mpr hb
  rw [ha] at hr
  exact hr

/-- In an infinite Toronto space the specialization preorder is either equality or total. -/
theorem hereditarilyConnected_of_not_t1 (ht : ¬ T1Space X) (hn : ¬ Finite X) :
    HereditarilyConnectedSpace X := by
  have := not_finite_iff_infinite.mp hn
  let R (x y : X) := x ≠ y ∧ (x ⤳ y ∨ y ⤳ x)
  have hR : ∃ x y, R x y := by
    by_contra! h
    refine ht (t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦ ?_)
    exact by_contra fun he ↦ h x y ⟨he, Or.inl hxy⟩
  have large (x : X) : #X ≤ #{y | x ⤳ y ∨ y ⤳ x} := by
    by_contra! hl
    have hm := (mk_compl_of_infinite _ hl).ge
    have hx : x ∈ {y | R x y}ᶜ := fun h ↦ h.1 rfl
    obtain ⟨y, hy, hxy⟩ := neighbour R (fun _ _ h ↦ ⟨h.1.symm, h.2.symm⟩)
      (fun f hf a b ↦ by simp only [R, hf.injective.ne_iff, hf.isInducing.specializes_iff])
      hR (s := {y | R x y}ᶜ)
        (hm.trans (mk_le_mk_of_subset (compl_subset_compl.mpr fun _ h ↦ h.2))) x hx
    exact hy hxy
  have total (x y : X) : x ⤳ y ∨ y ⤳ x := by
    by_contra h
    obtain ⟨z, hz, hxz⟩ := neighbour (fun a b ↦ ¬ (a ⤳ b ∨ b ⤳ a))
      (fun _ _ h h' ↦ h h'.symm) (fun f hf a b ↦ by simp only [hf.isInducing.specializes_iff])
      ⟨x, y, h⟩ (large x) x (Or.inl (specializes_refl _))
    exact hxz hz
  refine hereditarilyConnectedSpace_iff_isChain_isOpen.mpr ?_
  intro U hu V hv _
  by_cases h : U ⊆ V
  · exact Or.inl h
  obtain ⟨x, hx, hn⟩ := not_subset.mp h
  refine Or.inr fun y hy ↦ ?_
  exact ((total x y).resolve_left fun hxy ↦ hn (hxy.mem_open hv hy)).mem_open hu hx

end TopologyByExample.TorontoSpace
