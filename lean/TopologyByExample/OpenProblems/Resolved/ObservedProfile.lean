/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionCoarse
public import TopologyByExample.OpenProblems.Resolved.MotionProfile
import all TopologyByExample.OpenProblems.Resolved.WideProfile
import TopologyByExample.OpenProblems.Resolved.ContactRigidMarked
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Nonseparable realizations retaining a compact test

A countable set has a disjoint dense open set in the original topology.
This open set survives both the ultrafilter refinement and the optional
hyperconnected coarsening. Both changes also preserve the compact test
that detects each nonidentity homeomorphism.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

variable {G X : Type} [Group G] [MulAction G X]

section

variable [t : TopologicalSpace X]

variable [T2Space X] (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (hm : ∀ g : G, g ≠ 1 → Contact X {x | g • x ≠ x})

include hc hm in
private theorem observed_realize [Infinite X] [PreconnectedSpace X] {c : X → Color}
    (r : Rich G c univ)
    (sep : Separates G c) (ht : t ≤ coarse G c)
    (he : ∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x)
    (hd : Contact X univ) (hu : IsOpen {x | (c x).2 ≠ 2})
    {K : Set X} (hk : IsCompact K)
    (nd : ∀ A : Set X, A.Countable → ∃ U : Set X, IsOpen U ∧ Dense U ∧ Disjoint A U)
    (b : Bool) :
    ∃ (_ : TopologicalSpace X), T1Space X ∧ (if b then T2Space X else ¬ T2Space X) ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      IsCompact K ∧ IsOpen {x | (c x).2 ≠ 2} ∧ ¬ CompactSpace X ∧ ¬ T25Space X ∧
      ¬ StronglyLocallyHomogeneousSpace X ∧
      (∀ A : Set X, A.Countable → ¬ Dense A) ∧ PreconnectedSpace X := by
  obtain ⟨p, hp, sh, den, hs, hu'⟩ := motion_filter r sep ht hc hu
  obtain ⟨z⟩ := (inferInstance : Nonempty X)
  obtain ⟨V, W, hv, hz, hw, hw', hvw⟩ := sh z
  have choose : ∃ u : TopologicalSpace X, t ≤ u ∧ @T1Space X u ∧
      (if b then @T2Space X u else ¬ @T2Space X u) ∧
      (∀ g : G, @Continuous X X u u (fun x ↦ g • x)) ∧
      (∀ e : @Homeomorph X X u u, ∃ g : G, ∀ x, e x = g • x) ∧
      @IsOpen X u {x | (c x).2 ≠ 2} ∧ ¬ @CompactSpace X u ∧ @IsOpen X u W ∧
      (∀ U : Set X, @IsOpen X t U → @Dense X t U → @IsOpen X u U) := by
    cases b with
    | true =>
      refine ⟨t, le_rfl, inferInstance, inferInstanceAs (T2Space X), hc, he, hu, ?_, hw,
        fun _ h _ ↦ h⟩
      intro h
      exact not_t25 hd inferInstance
    | false =>
      refine ⟨trim p, fun _ h ↦ ((open_trim p).mp h).1, trim_t1 den, trim_not_t2 p, hs, ?_,
        hu', trim_noncompact sh hd, (open_trim p).mpr ⟨hw, fun _ ↦ hw'⟩,
        fun U h d ↦ (open_trim p).mpr ⟨h, fun _ ↦ den U h d⟩⟩
      intro e
      obtain ⟨f, h⟩ := lift_trim sh e
      obtain ⟨g, hg⟩ := he f
      exact ⟨g, fun x ↦ (h x).trans (hg x)⟩
  obtain ⟨u, le, one, two, act, all, test, nc, op, keep⟩ := choose
  have compact : @IsCompact X u K := by
    simpa only [image_id] using @IsCompact.image X X t u _ id hk (continuous_id_of_le le)
  let := t
  refine ⟨u, one, two, act, all, compact, test, nc, fun h ↦ not_t25 hd (t25_mono le h),
    ?_, ?_, @PreconnectedSpace.mk X u fun U B hu hb ↦
      @isPreconnected_univ X t _ U B (le _ hu) (le _ hb)⟩
  · intro h
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hw'
    obtain ⟨U, hU, hx', hW, htr⟩ := @StronglyLocallyHomogeneousSpace.out X u h x W op hx
    obtain ⟨y, hy, hn⟩ :=
      (large_open (le _ hU) ⟨x, hx'⟩).exists_notMem_finite (finite_singleton x)
    obtain ⟨e, hey, hfix⟩ := htr x hx' y hy
    obtain ⟨g, hg⟩ := all e
    have hn' : g ≠ 1 := by
      rintro rfl
      exact hn (hey.symm.trans ((hg x).trans (one_smul _ _)))
    obtain ⟨a, ha, ha'⟩ := (moved_dense hc hm hn').inter_open_nonempty _ hv ⟨z, hz⟩
    exact ha' ((hg a).symm.trans (hfix a fun h ↦ Set.disjoint_left.mp hvw ha (hW h)))
  intro A ha h
  obtain ⟨U, ho, d, dis⟩ := nd A ha
  obtain ⟨x, hx⟩ := d.nonempty
  obtain ⟨y, hy, hy'⟩ := (@mem_closure_iff X u x A).mp (h x) _ (keep U ho d) hx
  exact Set.disjoint_left.mp dis hy' hy

end

/-- A choice of Hausdorff or hyperconnected topology on a nonseparable action. -/
public theorem observed_profiles [Infinite X] (b : Bool) {c : X → Color} (r : Rich G c univ)
    (two : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v)
    (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1)
    (x₀ : X) (S : Set X)
    (conv : ∀ U ∈ @nhds X (coarse G c) x₀, (S \ U).Finite)
    (avoid : ∀ g : G, (S \ {x | (c (g • x)).2 = 0}).Finite)
    (safe : ∀ y ∈ insert x₀ S, (c y).2 = 0)
    (sees : ∀ g : G, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2)
    (nd : ∀ A : Set X, A.Countable → ∃ U : Set X,
      @IsOpen X (coarse G c) U ∧ @Dense X (coarse G c) U ∧ Disjoint A U) :
    ∃ (_ : TopologicalSpace X), T1Space X ∧ (if b then T2Space X else ¬ T2Space X) ∧
      PreconnectedSpace X ∧ StronglyTwoHomogeneousSpace X ∧ TorsionHomeomorphismGroup X ∧
      ¬ CompactSpace X ∧ ¬ TopologicalSpace.MetrizableSpace X ∧
      ¬ CountableHomeomorphismGroup X ∧ ¬ StronglyLocallyHomogeneousSpace X ∧
      CountableDenseHomogeneousSpace X ∧ ¬ AdmitsTopologicalGroupStructure X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      CompactOpenHomeoGroup X := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have trans := of_two two
  have sep := separates two r
  obtain ⟨t, fine, dense, ht, hconn, hc, he, hm, hd, hk, hu, _⟩ :=
    decorated_dense r sep trans x₀ S conv avoid
  have nd' : ∀ A : Set X, A.Countable → ∃ U : Set X, IsOpen U ∧ Dense U ∧ Disjoint A U := by
    intro A ha
    obtain ⟨U, ho, d, dis⟩ := nd A ha
    exact ⟨U, fine _ ho, dense U ho d, dis⟩
  obtain ⟨u, h1, h2, act, all, compact, op, nc, nt, ns, nden, conn⟩ :=
    observed_realize hc hm r sep fine he hd hu hk nd' b
  refine ⟨u, h1, h2, conn, @StronglyTwoHomogeneousSpace.mk X u ?_,
    @TorsionHomeomorphismGroup.mk X u ?_, nc, ?_, ?_, ns,
    @CountableDenseHomogeneousSpace.mk X u ?_, ?_, act, all, discrete_test compact op ?_ ?_⟩
  · intro a b c d hab hcd
    obtain ⟨g, ha, hb⟩ := two _ _ _ _ hab hcd
    exact ⟨homeo act g, ha, hb⟩
  · intro e
    obtain ⟨g, hg⟩ := all e
    obtain ⟨n, hn, h⟩ := per g
    refine ⟨n, hn, ?_⟩
    rw [show (e : X → X) = (g • ·) from funext hg, smul_iterate, h, one_smul_eq_id]
  · intro h
    exact nt (by let := u; infer_instance)
  · intro h
    let := u
    have := h.out
    have onto : Function.Surjective (fun e : X ≃ₜ X ↦ e x) := by
      intro y
      obtain ⟨g, hg⟩ := trans x y
      exact ⟨homeo act g, hg⟩
    have : Countable X := onto.countable
    exact nden univ countable_univ dense_univ
  · exact fun A _ ha hd _ _ ↦ (nden A ha hd).elim
  · intro h
    let := u
    obtain ⟨grp, top⟩ := h.out
    let : UniformSpace X := IsTopologicalGroup.rightUniformSpace X
    exact nt inferInstance
  · intro y hy
    change (c y).2 ≠ 2
    rw [safe y hy]
    decide
  intro e he' z
  obtain ⟨g, hg⟩ := all e
  by_cases h : g = 1
  · rw [hg, h, one_smul]
  obtain ⟨y, hy, h2⟩ := sees g h
  have hn : (c (e y)).2 ≠ 2 := he' (.inr hy)
  rw [hg] at hn
  exact (hn h2).elim

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
