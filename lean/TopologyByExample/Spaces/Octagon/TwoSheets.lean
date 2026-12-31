/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Chart

/-!
# Two sheets over a neighbourhood

Use local sections over compact neighbourhoods. The image of each
section is a neighbourhood at the points over the interior, since the
image of the other section is closed and disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

variable {A X : Type} [TopologicalSpace A] [TopologicalSpace X]

/-- Two continuous sections enumerating every fibre over a set. -/
structure TwoSheets (f : C(A, X)) (E : Set X) where
  /-- The two sections. -/
  lift : Bool → C(E, A)
  /-- Section identity. -/
  proj : ∀ b x, f (lift b x) = x.val
  /-- Distinct sections. -/
  apart : ∀ x, lift false x ≠ lift true x
  /-- Every point over the set is on one of the two sheets. -/
  full : ∀ (x : E) a, f a = x.val → ∃ b, lift b x = a

namespace TwoSheets

variable {f : C(A, X)} {E K : Set X} (S : TwoSheets f E)

theorem unique {b c : Bool} {x y : E} (he : S.lift b x = S.lift c y) : b = c ∧ x = y := by
  have h : x = y := Subtype.ext (by rw [← S.proj b, he, S.proj])
  subst y
  refine ⟨?_, rfl⟩
  cases b <;> cases c
  · rfl
  · exact False.elim (S.apart x he)
  · exact False.elim (S.apart x he.symm)
  rfl

/-- Restrict to a smaller neighbourhood. -/
def restrict (h : K ⊆ E) : TwoSheets f K where
  lift b := (S.lift b).comp ⟨inclusion h, continuous_inclusion h⟩
  proj b x := S.proj b (inclusion h x)
  apart x := S.apart (inclusion h x)
  full x a he := S.full (inclusion h x) a he

theorem lift_nhds [T2Space A] [CompactSpace E] (x : E) (hx : E ∈ 𝓝 x.val) :
    range (S.lift false) ∈ 𝓝 (S.lift false x) := by
  have hs : (range (S.lift true))ᶜ ∈ 𝓝 (S.lift false x) := by
    apply (isCompact_range (S.lift true).continuous).isClosed.isOpen_compl.mem_nhds
    rintro ⟨y, hy⟩
    exact Bool.false_ne_true (S.unique hy.symm).1
  have ht : f ⁻¹' E ∈ 𝓝 (S.lift false x) := f.continuous.continuousAt.preimage_mem_nhds
    (by rw [S.proj]; exact hx)
  filter_upwards [hs, ht] with a ha h
  obtain ⟨b, hb⟩ := S.full ⟨f a, h⟩ a rfl
  cases b
  · exact ⟨_, hb⟩
  exact False.elim (ha ⟨_, hb⟩)

theorem compact_chart [T2Space A] [T2Space X] [CompactSpace E] {n : ℕ} (x : E)
    (hx : E ∈ 𝓝 x.val) (ha : Chart n (S.lift false x)) : Chart n x.val := by
  let v : C(E, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hr : range v = E := Subtype.range_val
  exact Chart.transport (S.lift false) v
    (fun _ _ ↦ ⟨fun h ↦ congrArg Subtype.val (S.unique h).2, fun h ↦
      congrArg _ (Subtype.ext h)⟩) x (S.lift_nhds x hx) (by rw [hr]; exact hx) ha

theorem chart [T2Space A] [T2Space X] [LocallyCompactSpace X] {n : ℕ} (x : E)
    (hx : E ∈ 𝓝 x.val) (ha : Chart n (S.lift false x)) : Chart n x.val := by
  obtain ⟨K, hK, hKE, hc⟩ := LocallyCompactSpace.local_compact_nhds x.val E hx
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  exact (S.restrict hKE).compact_chart ⟨_, mem_of_mem_nhds hK⟩ hK ha

end TwoSheets

end TopologyByExample.CWOctagon
