/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.LayerProfile

/-!
# Large discrete levels in the Cantor refinement

Every patch has a unique point of highest rank. For any
sequence with uncountable ordinary closure, every rank
above its terms contains continuum many distinct points
of its closure in the finer topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

open Cardinal

variable (D : Assignment)

theorem highest (x : Bits) {y : Bits} (hy : y ∈ D.patch x) (hn : y ≠ x) :
    D.rank y < D.rank x := by
  induction x using D.wf.induction
  rename_i x ih
  rw [D.mem, ite_eq_right hn] at hy
  by_cases he : ∃ z, D.candidate x (PiNat.firstDiff y x) z
  · obtain ⟨z, hz, hb⟩ := D.pick he
    rw [hb] at hy
    rcases eq_or_ne y z with rfl | h
    · exact hz.1
    exact (ih z hz.1 hy h).trans hz.1
  rw [D.empty he] at hy
  exact hy.elim

theorem discrete_level {E : Set D.Layer} {α : OmegaOne}
    (h : ∀ x ∈ E, D.rank (D.forget x) = α) : IsDiscrete E := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨_, (D.opened (D.forget x)).isOpen_range, eq_singleton_iff_unique_mem.mpr
    ⟨⟨D.member _, hx⟩, ?_⟩⟩
  rintro _ ⟨⟨y, rfl⟩, hy⟩
  by_contra hn
  have hlt : D.rank (D.forget (D.chart (D.forget x) y)) < D.rank (D.forget x) :=
    D.highest _ y.property (fun e ↦ hn (congrArg D.put e))
  rw [h _ hy, h _ hx] at hlt
  exact hlt.false

theorem discrete_limits (s : Test) {α : OmegaOne} (h : ∀ n, D.rank (s.val n) < α) :
    ∃ E : Set D.Layer, IsDiscrete E ∧ E ⊆ closure (range (D.put ∘ s.val)) ∧ 𝔠 ≤ #E := by
  let a (x : Bits) : Request := (s, α, x)
  let g := D.put ∘ D.site ∘ a
  have hi : Injective g :=
    D.put_injective.comp (D.unique.comp fun _ _ he ↦ congrArg (fun r : Request ↦ r.2.2) he)
  refine ⟨range g, D.discrete_level (α := α) ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact D.rank_site (a x)
  · rintro _ ⟨x, rfl⟩
    apply mem_closure_iff_nhds.mpr
    intro U hu
    let q := D.site (a x)
    let t : D.patch q := ⟨q, D.own _⟩
    obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype _ t _).mp ((D.continuous_chart _).tendsto t hu)
    obtain ⟨y, ⟨k, rfl⟩, -, hy, hm⟩ := D.capture (a x) h V hv
    exact ⟨_, hs (show (⟨_, hy⟩ : D.patch q) ∈ Subtype.val ⁻¹' V from hm), k, rfl⟩
  rw [mk_range_eq _ hi, size]

end Assignment

end TopologyByExample.BoundaryGerms
