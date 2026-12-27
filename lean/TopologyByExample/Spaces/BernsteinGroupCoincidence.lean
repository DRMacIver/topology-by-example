/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupAvoid
public import TopologyByExample.Spaces.BiconnectedGroups.Example

/-!
# Simultaneous injectivity of countably many continuous maps

A map injective along a dense set of a crowded domain cannot be
locally constant anywhere in the closure of its image graph.
Mycielski's theorem avoids all the coincidence relations at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Variation at every point follows from injectivity along a dense set
in a crowded domain. -/
theorem varies [T1Space X] [PerfectSpace X] {S : Set X} (hs : Dense S)
    {f : X → Y} (hf : Continuous f) (hd : DenseRange f)
    {g : Y → Z} (hg : InjOn (g ∘ f) S) (y : Y) :
    ¬∀ᶠ z in 𝓝 y, g z = g y := by
  intro he
  have hu : {z | g z = g y} ∈ 𝓝 y := he
  obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := (hd.dense_image hf hs).inter_nhds_nonempty hu
  have hx' : Dense (S ∩ {x}ᶜ) :=
    hs.inter_of_isOpen_right (dense_compl_singleton x) isOpen_compl_singleton
  obtain ⟨_, ⟨w, ⟨hw, hn⟩, rfl⟩, h'⟩ := (hd.dense_image hf hx').inter_nhds_nonempty hu
  exact hn (hg hw hx (show g (f w) = g (f x) from Eq.trans h' (Eq.symm h)))

omit [TopologicalSpace Y] in
private theorem varying_perfect {f : X → Y} (h : ∀ x, ¬∀ᶠ z in 𝓝 x, f z = f x) :
    PerfectSpace X := by
  refine perfectSpace_iff_forall_not_isolated.mpr fun x ↦ ?_
  by_contra hh
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at hh
  apply h x
  filter_upwards [hh.mem_nhds (mem_singleton x)] with y hy
  exact congrArg f (mem_singleton_iff.mp hy)

omit [TopologicalSpace Y] in
private theorem nowhere {f : X → Y} (hf : ∀ x, ¬∀ᶠ z in 𝓝 x, f z = f x)
    (hc : IsClosed {p : Bool → X | f (p true) = f (p false)}) :
    IsNowhereDense {p : Bool → X | f (p true) = f (p false)} := by
  rw [IsNowhereDense, hc.closure_eq, eq_empty_iff_forall_notMem]
  intro p hp
  have he : f (p true) = f (p false) := interior_subset hp
  let F (x : X) (i : Bool) := if i then x else p false
  have hF : Continuous F := continuous_pi fun i ↦ by
    cases i
    · exact continuous_const
    · exact continuous_id
  have ht : F (p true) = p := by funext i; cases i <;> rfl
  apply hf (p true)
  have hn := (hF.tendsto (p true)).eventually_mem
    (show {q : Bool → X | f (q true) = f (q false)} ∈ 𝓝 (F (p true)) by
      rw [ht]; exact mem_interior_iff_mem_nhds.mp hp)
  exact hn.mono fun x hx ↦ (show f x = f (p false) from hx).trans he.symm

/-- Countably many continuous tests admit a common point avoiding
every specified value from a small set. -/
theorem avoid_tests {I : Type} [Countable I] [Nonempty I] [Nonempty X]
    [IsCompletelyMetrizableSpace X] [T2Space Y] (f : I → X → Y)
    (hc : ∀ i, Continuous (f i)) (hv : ∀ i x, ¬∀ᶠ z in 𝓝 x, f i z = f i x)
    {A : Set Y} (ha : Cardinal.mk A < Cardinal.continuum) : ∃ x, ∀ i, f i x ∉ A := by
  have : PerfectSpace X := varying_perfect (hv (Classical.arbitrary I))
  let R (i : I) := {p : Bool → X | f i (p true) = f i (p false)}
  have hr (i : I) : IsClosed (R i) :=
    isClosed_eq ((hc i).comp (continuous_apply _)) ((hc i).comp (continuous_apply _))
  obtain ⟨g, -, hg⟩ := BiconnectedGroups.mycielski R hr (fun i ↦ nowhere (hv i) (hr i))
  have hi (i : I) : Injective (f i ∘ g) := by
    intro a b he
    by_contra hn
    let t : Bool → CDHBernstein.Bits := fun j ↦ if j then a else b
    have ht : Injective t := by
      intro j k
      cases j <;> cases k <;> simp [t, hn, Ne.symm hn]
    exact hg i t ht he
  have hm : Cardinal.mk (univ : Set CDHBernstein.Bits) = Cardinal.continuum :=
    Cardinal.mk_univ.trans CDHBernstein.card_bits
  obtain ⟨a, -, he⟩ := avoid hm (fun i ↦ f i ∘ g) hi ha
  exact ⟨g a, he⟩

end TopologyByExample.BernsteinGroup
