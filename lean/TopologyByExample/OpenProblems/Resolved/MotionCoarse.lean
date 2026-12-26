/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionFilter
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Hyperconnected realizations of prescribed groups

The coarsening keeps the full homeomorphism group, the marked compact set
and the open set used to test it. Whenever we start with only finite compact
sets we still have only finite compact sets after the coarsening.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {G X : Type} [Group G] [MulAction G X]

section

variable [t : TopologicalSpace X] {p : Filter X}

private theorem preconnected_trim {A : Set X} (p : Filter X) (h : IsPreconnected A) :
    @IsPreconnected X (trim p) A :=
  fun U V hu hv ↦ h U V ((open_trim p).mp hu).1 ((open_trim p).mp hv).1

private theorem moved_preconnected [T2Space X] (g : G)
    (hc : Continuous (fun x : X ↦ g • x)) (hm : Contact X {x | g • x ≠ x}) :
    IsPreconnected {x : X | g • x ≠ x} := by
  have ho := isOpen_ne_fun hc continuous_id
  intro U V hu hv h hn hm'
  obtain ⟨x, hx, hu', hv'⟩ := (hm _ _ (ho.inter hu) (ho.inter hv) hn hm').nonempty
  rcases h hx with hU | hV
  · obtain ⟨y, hyu, hy, hyv⟩ := mem_closure_iff.mp hv' U hu hU
    exact ⟨y, hy, hyu, hyv⟩
  · obtain ⟨y, hyv, hy, hyu⟩ := mem_closure_iff.mp hu' V hv hV
    exact ⟨y, hy, hyu, hyv⟩

private theorem trim_t1 [Infinite X] [T1Space X] [PreconnectedSpace X]
    (dense : ∀ U : Set X, IsOpen U → Dense U → U ∈ p) : @T1Space X (trim p) := by
  refine @T1Space.mk X (trim p) fun x ↦ @IsClosed.mk X (trim p) {x} ((open_trim p).mpr
    ⟨isClosed_singleton.isOpen_compl, fun _ ↦ dense _ isClosed_singleton.isOpen_compl ?_⟩)
  exact dense_compl_singleton_iff_not_open.mpr fun h ↦
    large_open h (singleton_nonempty x) (finite_singleton x)

private theorem trim_not_t2 [Nontrivial X] (p : Filter X) [p.NeBot] :
    ¬ @T2Space X (trim p) := by
  intro h
  obtain ⟨x, y, hn⟩ := exists_pair_ne X
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := @T2Space.t2 X (trim p) h x y hn
  obtain ⟨z, hu', hv'⟩ := Filter.nonempty_of_mem
    (inter_mem (((open_trim p).mp hu).2 ⟨x, hx⟩) (((open_trim p).mp hv).2 ⟨y, hy⟩))
  exact Set.disjoint_left.mp hd hu' hv'

private theorem trim_no_local [Infinite X] [T2Space X] [PreconnectedSpace X] [p.NeBot]
    (sh : Shield p) (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (he : ∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x)
    (hm : ∀ g : G, g ≠ 1 → Contact X {x | g • x ≠ x}) :
    ¬ @StronglyLocallyHomogeneousSpace X (trim p) := by
  intro h
  obtain ⟨z⟩ := (inferInstance : Nonempty X)
  obtain ⟨V, W, hv, hz, hw, hp, hd⟩ := sh z
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hp
  obtain ⟨U, hu, hx', hs, ht⟩ := @StronglyLocallyHomogeneousSpace.out X (trim p) h x W
    ((open_trim p).mpr ⟨hw, fun _ ↦ hp⟩) hx
  obtain ⟨y, hy, hne⟩ :=
    (large_open ((open_trim p).mp hu).1 ⟨x, hx'⟩).exists_notMem_finite (finite_singleton x)
  obtain ⟨e, hey, hfix⟩ := ht x hx' y hy
  obtain ⟨e', eq⟩ := lift_trim sh e
  obtain ⟨g, hg⟩ := he e'
  have eg (a : X) : e a = g • a := (eq a).trans (hg a)
  have hn : g ≠ 1 := by
    rintro rfl
    exact hne (hey.symm.trans ((eg x).trans (one_smul _ _)))
  have hf : V ⊆ {a | g • a = a} := fun a ha ↦ (eg a).symm.trans
    (hfix a fun hu' ↦ Set.disjoint_left.mp hd ha (hs hu'))
  obtain ⟨a, ha, hV, _⟩ := (hm g hn _ _ hv hv ⟨z, hz⟩ ⟨z, hz⟩).nonempty
  exact ha (closure_minimal hf (isClosed_eq (hc g) continuous_id) hV)

end

/-- A coarser hyperconnected T₁ version of the contact construction. -/
public theorem hyper_rich [Countable X] [Infinite X]
    {D : Set X} {c : X → Color} (r : Rich G c D) (sep : Separates G c)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (x₀ : X) (S : Set X)
    (conv : ∀ U ∈ @nhds X (coarse G c) x₀, (S \ U).Finite)
    (avoid : ∀ g : G, (S \ {x | (c (g • x)).2 = 0}).Finite) :
    ∃ (_ : TopologicalSpace X), T1Space X ∧ ¬ T2Space X ∧ ¬ CompactSpace X ∧
      PreconnectedSpace X ∧ (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      (∀ g : G, g ≠ 1 → IsPreconnected {x : X | g • x ≠ x}) ∧
      ¬ StronglyLocallyHomogeneousSpace X ∧
      IsCompact (insert x₀ S) ∧ IsOpen {x | (c x).2 ≠ 2} ∧
      (S = ∅ → ∀ K : Set X, IsCompact K → K.Finite) := by
  obtain ⟨t, fine, ht, hconn, hc, he, hm, hd, hk, hu, hf⟩ :=
    decorated_coarse r sep trans x₀ S conv avoid
  obtain ⟨p, hp, sh, den, hs, hu'⟩ := motion_filter r sep fine hc hu
  refine ⟨trim p, trim_t1 den, trim_not_t2 p, trim_noncompact sh hd,
    @PreconnectedSpace.mk X (trim p) (preconnected_trim p isPreconnected_univ), hs, ?_,
    fun g h ↦ preconnected_trim p (moved_preconnected g (hc g) (hm g h)),
    trim_no_local sh hc he hm, ?_, hu', fun e _ h ↦ trim_finite sh den (hf e) h⟩
  · intro e
    obtain ⟨f, h⟩ := lift_trim sh e
    obtain ⟨g, hg⟩ := he f
    exact ⟨g, fun x ↦ (h x).trans (hg x)⟩
  simpa only [image_id] using @IsCompact.image X X t (trim p) _ id hk (to_trim p)

end TopologyByExample.OpenProblems.Resolved.ContactRigid
