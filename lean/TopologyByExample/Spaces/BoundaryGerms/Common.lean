/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Shells
public import TopologyByExample.Spaces.BoundaryGerms.Accumulation
import Mathlib.Data.Nat.Pairing

/-!
# Simultaneous accumulation for countably many subsets

If the ordinary Cantor closures of countably many subsets
have uncountable intersection, then continuum many points
of the finer topology are common accumulation points. Read
the colours of the marks in the order of an enumeration
that returns to each set infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

open PiNat
open scoped Filter

variable (D : Assignment)

/-- If a predecessor has its own shell among the requested
points, it must occur in the patch. -/
theorem forced (a : Request) (h : ∀ n, D.rank (a.1.val n) < a.2.1)
    {y : Bits} (hy : y ∈ range a.1.val)
    (he : ∀ z ∈ range a.1.val, firstDiff z (D.site a) = firstDiff y (D.site a) → z = y) :
    y ∈ D.patch (D.site a) := by
  have hn : y ≠ D.site a := fun e ↦ (D.fresh a).2 (e ▸ hy)
  have hl : D.rank y < D.rank (D.site a) := by
    obtain ⟨k, rfl⟩ := hy
    exact (h k).trans_eq (D.rank_site a).symm
  have hf : D.candidate (D.site a) (firstDiff y (D.site a)) y :=
    ⟨hl, hn, rfl, a, rfl, hy⟩
  obtain ⟨z, ⟨-, -, hd, b, hb, hz⟩, hp⟩ := D.pick ⟨_, hf⟩
  obtain rfl := D.unique hb
  rw [he z hz hd] at hp
  rw [D.mem, ite_eq_right hn, hp]
  exact D.own _

/-- Every colour occurs arbitrarily close in the topology of the patches. -/
theorem all_colours (C : Colours) (p : C.Node) (a : Request)
    (hs : range a.1.val = p.marks 0) (h : ∀ n, D.rank (a.1.val n) < a.2.1)
    (i : ℕ) (U : Set D.Layer) (hu : U ∈ 𝓝 (D.put (D.site a))) :
    ∃ j y, y ≠ D.site a ∧ D.put y ∈ U ∧ y ∈ C.sets (Nat.pair i j) := by
  let t : D.patch (D.site a) := ⟨D.site a, D.own _⟩
  obtain ⟨V, hv, hsub⟩ := (mem_nhds_subtype _ t _).mp ((D.continuous_chart _).tendsto t hu)
  obtain ⟨_, ⟨z, j, rfl⟩, hz, ht⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.mp hv
  rw [← mem_cylinder_iff_eq.mp hz] at ht
  have hf := D.fresh a
  rw [hs] at hf
  obtain ⟨y, hy, hc, hd, he⟩ := p.at_level hf (Nat.pair i j)
  rw [Nat.zero_add] at hc
  have hn : y ≠ D.site a := fun e ↦ hf.2 (e ▸ hy)
  have hp := D.forced a h (hs.symm ▸ hy) (by rwa [hs])
  have hm : y ∈ V := ht ((mem_cylinder_iff_le_firstDiff hn j).mpr
    ((Nat.right_le_pair i j).trans ((Nat.le_add_left _ _).trans hd)))
  exact ⟨j, y, hn, hsub (show (⟨y, hp⟩ : D.patch (D.site a)) ∈ Subtype.val ⁻¹' V from hm), hc⟩

theorem simultaneous (F : ℕ → Set D.Layer)
    (hu : ¬ (⋂ i, closure (D.forget '' F i)).Countable) :
    ∃ g : Bits → D.Layer, Injective g ∧ ∀ x i, AccPt (g x) (𝓟 (F i)) := by
  obtain ⟨K, hK, ⟨z, hz⟩, hs⟩ := exists_perfect_nonempty_of_isClosed_of_not_countable
    (isClosed_iInter fun _ ↦ isClosed_closure) hu
  let C : Colours := ⟨fun n ↦ D.forget '' F n.unpair.1, K, hK,
    fun n _ hy ↦ mem_iInter.mp (hs hy) _⟩
  let p : C.Node := ⟨z, hz, 0⟩
  obtain ⟨s, h⟩ := (countable_range (p.read 0)).exists_eq_range ⟨_, p.marked 0⟩
  have ht : ¬ (closure (range s)).Countable := by rw [← h]; exact p.uncountable
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range (D.rank ∘ s))
  obtain ⟨α, hα⟩ := exists_gt β
  let a (x : Bits) : Request := (⟨s, ht⟩, α, x)
  refine ⟨D.put ∘ D.site ∘ a, D.put_injective.comp (D.unique.comp ?_), fun x i ↦ ?_⟩
  · exact fun _ _ he ↦ congrArg (fun r : Request ↦ r.2.2) he
  refine accPt_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨j, y, hn, hy, hc⟩ := D.all_colours C p (a x) h.symm
    (fun n ↦ lt_of_le_of_lt (hβ (mem_range_self n)) hα) i U hu
  change y ∈ D.forget '' F (Nat.pair i j).unpair.1 at hc
  rw [Nat.unpair_pair] at hc
  obtain ⟨q, hq, rfl⟩ := hc
  exact ⟨q, ⟨hy, hq⟩, D.put_injective.ne hn⟩

end Assignment

end TopologyByExample.BoundaryGerms
