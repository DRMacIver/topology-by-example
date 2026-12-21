/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.UpperLabels
import TopologyByExample.Theorems.SparseTwin001

/-!
# Open point stabilizers for upper label spaces

Split the blanks of a labelling into two infinite pieces. For each piece,
extend the labelling in two conflicting ways. A nearby homeomorphism taking
each of these extensions and the original point to generalizations of
themselves must fix the original point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.UpperLabels

attribute [local instance] compactOpenHomeoTopology

section Alexandrov

variable {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X]

private theorem eventually_above (f : X ≃ₜ X) (x : X) :
    ∀ᶠ g in 𝓝 f, g (f.symm x) ⤳ x := by
  have he : Continuous fun g : X ≃ₜ X ↦ g (f.symm x) :=
    (continuous_eval_const (f.symm x) (F := C(X, X))).comp
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  have hx : f (f.symm x) ∈ nhdsKer {x} := subset_nhdsKer (f.apply_symm_apply x)
  filter_upwards [(isOpen_nhdsKer.preimage he).mem_nhds hx] with g hg
  exact mem_nhdsKer_singleton.mp hg

private theorem of_open_stabilizers
    (hs : ∀ (f : X ≃ₜ X) (x : X), ∀ᶠ g in 𝓝 f, g (f.symm x) = x) :
    CompactOpenHomeoGroup X := by
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2)
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr ?_
  rintro ⟨f, x⟩ hx
  have hV : nhdsKer {x} ∈ 𝓝 x := isOpen_nhdsKer.mem_nhds (subset_nhdsKer rfl)
  filter_upwards [prod_mem_nhds (hs f x) hV] with p hp
  obtain ⟨g, y⟩ := p
  have he : g (f.symm x) = x := hp.1
  have hy := (mem_nhdsKer_singleton.mp (show y ∈ nhdsKer {x} from hp.2)).map g.symm.continuous
  rw [← he, g.symm_apply_apply] at hy
  exact hy.mem_open hu hx

end Alexandrov

variable {G : Type*} [Group G]

private theorem lift_extension {x : Total G} {p : Space G} (h : p ⤳ project x) :
    ∃ z : Total G, Restricts x z ∧ project z = p := by
  obtain ⟨y, rfl⟩ := quotient_covering.surjective p
  obtain ⟨g, hg⟩ := project_specializes_iff.mp h
  exact ⟨g • y, hg, project_smul g y⟩

private theorem agree {x y z : Total G} {p : Space G}
    (hy : Restricts x y) (hz : Restricts x z) (hpy : p ⤳ project y) (hpz : p ⤳ project z)
    {n : ℕ} {a b : G} (ha : y.val n = some a) (hb : z.val n = some b) : a = b := by
  obtain ⟨t, rfl⟩ := quotient_covering.surjective p
  obtain ⟨g, hg⟩ := project_specializes_iff.mp hpy
  obtain ⟨k, hk⟩ := project_specializes_iff.mp hpz
  obtain ⟨i, c, hc⟩ := x.nonblank
  have h₁ := hg i c (hy i c hc)
  have h₂ := hk i c (hz i c hc)
  have he : g = k := by
    cases h : t.val i with
    | none => simp [smul_val, h] at h₁
    | some d =>
      have hgd : g * d = c := by simpa [smul_val, h] using h₁
      have hkd : k * d = c := by simpa [smul_val, h] using h₂
      exact mul_right_cancel (hgd.trans hkd.symm)
  subst k
  exact Option.some.inj ((hg n a ha).symm.trans (hk n b hb))

omit [Group G] in
private theorem fill (x : Total G) (S : Set ℕ) (hs : S ⊆ {n | x.val n = none})
    (hb : ({n | x.val n = none} \ S).Infinite) (a : G) :
    ∃ y : Total G, Restricts x y ∧ ∀ n ∈ S, y.val n = some a := by
  classical
  let y : Total G := {
    val := fun n ↦ if n ∈ S then some a else x.val n
    blanks := by
      refine hb.mono ?_
      intro n hn
      change (if n ∈ S then some a else x.val n) = none
      rw [ite_eq_right hn.2]
      exact hn.1
    labels := x.labels.mono fun n hn ↦ by
      change (if n ∈ S then some a else x.val n) ≠ none
      rwa [ite_eq_right (show n ∉ S from fun h ↦ hn (hs h))] }
  refine ⟨y, ?_, fun n hn ↦ ite_eq_left hn⟩
  intro n b he
  have hn : n ∉ S := fun h ↦ Option.some_ne_none b (he.symm.trans (hs h))
  exact (ite_eq_right hn).trans he

variable [Nontrivial G]

private theorem eventually_blank (f : Space G ≃ₜ Space G) (x : Total G) (S : Set ℕ)
    (hs : S ⊆ {n | x.val n = none}) (hb : ({n | x.val n = none} \ S).Infinite) :
    ∀ᶠ g in 𝓝 f, ∀ z : Total G, Restricts x z → project z = g (f.symm (project x)) →
      ∀ n ∈ S, z.val n = none := by
  obtain ⟨a, ha⟩ := exists_ne (1 : G)
  obtain ⟨u, hu, hu'⟩ := fill x S hs hb a
  obtain ⟨v, hv, hv'⟩ := fill x S hs hb 1
  filter_upwards [eventually_above f (project u), eventually_above f (project v)] with g gu gv
  intro z hz he n hn
  have hgen (y : Total G) (hy : Restricts x y) : g (f.symm (project y)) ⤳ project z := by
    rw [he]
    exact (((specializes_iff.mpr hy).map quotient_covering.continuous).map
      f.symm.continuous).map g.continuous
  cases h : z.val n with
  | none => rfl
  | some b =>
    have hab := agree hu hz gu (hgen u hu) (hu' n hn) h
    have h1b := agree hv hz gv (hgen v hv) (hv' n hn) h
    exact (ha (hab.trans h1b.symm)).elim

private theorem eventually_fixed (f : Space G ≃ₜ Space G) (p : Space G) :
    ∀ᶠ g in 𝓝 f, g (f.symm p) = p := by
  obtain ⟨x, rfl⟩ := quotient_covering.surjective p
  obtain ⟨E, he, B, hb, hi, hj, hd⟩ :=
    InfiniteThinning.exists_disjoint_infinite_subsets x.blanks
  let F := {n | x.val n = none} \ E
  have hf : F.Infinite :=
    hj.mono fun _ hn ↦ ⟨hb hn, fun h ↦ disjoint_left.mp hd h hn⟩
  have hei : ({n | x.val n = none} \ F).Infinite :=
    hi.mono fun _ hn ↦ ⟨he hn, fun h ↦ h.2 hn⟩
  filter_upwards [eventually_above f (project x), eventually_blank f x E he hf,
    eventually_blank f x F sdiff_subset hei] with g hg hE hF
  obtain ⟨z, hz, heq⟩ := lift_extension hg
  have hxz : x = z := by
    apply Total.ext
    funext n
    cases hn : x.val n with
    | some a => exact (hz n a hn).symm
    | none =>
      by_cases h : n ∈ E
      · exact (hE z hz heq n h).symm
      exact (hF z hz heq n ⟨hn, h⟩).symm
  exact heq.symm.trans (congrArg project hxz.symm)

/-- The compact-open topology makes the homeomorphisms of the upper
labelling space a topological group whenever two labels are available. -/
theorem compactOpen : CompactOpenHomeoGroup (Space G) :=
  of_open_stabilizers eventually_fixed

end TopologyByExample.UpperLabels
