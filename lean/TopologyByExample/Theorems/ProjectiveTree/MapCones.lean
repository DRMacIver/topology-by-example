/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Space
public import TopologyByExample.Theorems.ProjectiveTree.Factor
import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Continuous injections send high cones into prescribed levels

Every continuous injection between spaces with marker coordinates,
with connected second-countable source colours, sends sufficiently
high cones into cones at any given target level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

namespace Data

variable {Y Z : Type} {D : Data Y} {E : Data Z}

/-- All but countably many source nodes map above any prescribed height. -/
theorem above {f : D.Space → E.Space} (hi : Injective f) (a : OmegaOne) :
    ∃ b, ∀ x, b ≤ D.tree.height x → a ≤ E.tree.height (f x) := by
  have hc : {y : E.Space | E.tree.height y ≤ a}.Countable :=
    (SouslinDowker.ofBinary E.tree).countable_below a
  have hd := (hc.preimage hi).image (fun x ↦ D.tree.height x)
  obtain ⟨c,hc⟩ := OmegaOne.bddAbove_of_countable hd
  refine ⟨Order.succ c,fun x hx ↦ le_of_not_gt fun h ↦ ?_⟩
  exact (Order.lt_succ c).not_ge (hx.trans (hc (mem_image_of_mem _ h.le)))

/-- Equal bits up to the height of a given predecessor imply that
it is a common predecessor. -/
theorem common_prefix {s x y : D.Space} (hs : D.tree.Prefix s x)
    (hy : D.tree.height s ≤ D.tree.height y)
    (he : ∀ i < D.tree.height s, D.code x i = D.code y i) : D.tree.Prefix s y := by
  refine ⟨hy,fun i hi ↦ ?_⟩
  rw [hs.2 _ hi]
  have hx := hi.trans_le hs.1
  have hy' := hi.trans_le hy
  have h : D.bit x i = D.bit y i := he i hi
  rcases D.tree.binary x i hx with h₁ | h₁ <;>
    rcases D.tree.binary y i hy' with h₂ | h₂
  · exact h₁.trans h₂.symm
  · norm_num [bit,hx,hy',h₁,h₂] at h
  · norm_num [bit,hx,hy',h₁,h₂] at h
  exact h₁.trans h₂.symm

variable [TopologicalSpace Y] [SecondCountableTopology Y] [PreconnectedSpace Y]
  [TopologicalSpace Z]

/-- On all sufficiently high cones the images of the nodes share a
common prefix of the prescribed height. -/
theorem map_cones {f : D.Space → E.Space} (hf : Continuous f) (hi : Injective f)
    (a : OmegaOne) :
    ∃ b, ∀ s, b ≤ D.tree.height s → ∃ t, E.tree.height t = a ∧
      ∀ x, D.tree.Prefix s x → E.tree.Prefix t (f x) := by
  have := (OmegaOne.countable_Iio a).to_subtype
  let g (x : D.Space) (i : Iio a) := E.code (f x) i.val
  have hg : Continuous g :=
    continuous_pi fun i ↦ (continuous_apply i.val).comp (E.continuous_code.comp hf)
  obtain ⟨b,hb⟩ := D.presentation.factor hg
  obtain ⟨c,hc⟩ := above hi a
  refine ⟨max b c,fun s hs ↦ ?_⟩
  obtain ⟨hb',hc'⟩ := max_le_iff.mp hs
  obtain ⟨t,ht,hp⟩ := E.tree.initial (f s) a (hc s hc')
  obtain ⟨F,hF,he⟩ := hb s hb'
  have he' (x : D.Space) (hx : D.tree.Prefix s x) : g x = F (D.colour x) := he x hx
  refine ⟨t,ht,fun x hx ↦ common_prefix (D := E) hp
    (ht.trans_le (hc x (hc'.trans hx.1))) fun i h ↦ ?_⟩
  have eq : g s = g x := by
    rw [he' s (D.tree.prefix_refl _),he' x hx]
    exact (isPreconnected_range hF).subsingleton (mem_range_self _) (mem_range_self _)
  exact congrFun eq ⟨i,h.trans_eq ht⟩

end Data

end TopologyByExample.ProjectiveTree
