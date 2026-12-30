/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Points
public import TopologyByExample.Theorems.StarUltrafilters.Columns
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# The topology induced by small Boolean patterns

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

variable {t : Scale}

variable {K : Type} [TopologicalSpace K] (M : Matrix t K)

/-- The copy of the good ultrafilters with its coordinate topology. -/
def Space (_ : Matrix t K) := Point t

/-- The underlying bijection remembers the ultrafilter. -/
def forget : Space M ≃ Point t := Equiv.refl _

/-- The coordinates of a single atom. -/
def atomMap (a : t.Atom) : K × (t.Column → Bool) := (M.first a, M.bit a)

/-- Evaluation at all the columns, together with the compact factor. -/
def eval (x : Space M) : K × (t.Column → Bool) :=
  Ultrafilter.extend (atomMap M) ((forget M x).val)

/-- The topology induced by evaluation. -/
instance : TopologicalSpace (Space M) := induced (eval M) inferInstance

theorem inducing : IsInducing (eval M) := ⟨rfl⟩

theorem eval_continuous : Continuous (eval M) := (inducing M).continuous

variable [T2Space K]

theorem eval_principal (a : t.Atom) :
    eval M ((forget M).symm (Point.principal a)) = atomMap M a :=
  ultrafilter_extend_pure _ _

theorem realize (k : K) (F : Set t.Column) (hf : #F ≤ t.bound) (b : t.Column → Bool) :
    ∃ x : Space M, (eval M x).1 = k ∧ ∀ j ∈ F, (eval M x).2 j = b j := by
  obtain ⟨a, ha, hb⟩ := M.realize k F hf b
  exact ⟨(forget M).symm (Point.principal a), by rw [eval_principal]; exact ha,
    by rw [eval_principal]; exact hb⟩

variable [CompactSpace K]

/-- The bit seen at the limit is the value seen almost everywhere. -/
theorem bit_iff (x : Space M) (j : t.Column) :
    (eval M x).2 j = true ↔ {a | M.bit a j = true} ∈ (forget M x).val := by
  have h : Tendsto (atomMap M) ((forget M x).val : Filter t.Atom) (𝓝 (eval M x)) := by
    rw [Tendsto, ← Ultrafilter.coe_map, ← ultrafilter_extend_eq_iff]
    rfl
  have ht : Tendsto (fun a ↦ M.bit a j) ((forget M x).val : Filter t.Atom)
      (𝓝 ((eval M x).2 j)) :=
    ((continuous_apply j).continuousAt.comp (continuous_snd.continuousAt)).tendsto.comp h
  have hm : {a | M.bit a j = (eval M x).2 j} ∈ (forget M x).val :=
    ht ((isOpen_discrete _).mem_nhds (mem_singleton _))
  constructor
  · intro he
    rwa [he] at hm
  intro hh
  obtain ⟨a, ha, hb⟩ := Filter.nonempty_of_mem
    (inter_mem (f := ((forget M x).val : Filter t.Atom)) hm hh)
  exact (show M.bit a j = _ from ha).symm.trans hb

/-- The coordinate topology preserves limits of ultrafilter sums. -/
theorem tendsto {p : Ultrafilter t.Stage} {q : t.Stage → Space M} {x : Space M}
    (hx : (forget M x).val = p.bind (fun i ↦ (forget M (q i)).val)) :
    Tendsto q (p : Filter t.Stage) (𝓝 x) := by
  have ht : Tendsto (fun i ↦ (forget M (q i)).val) (p : Filter t.Stage)
      (𝓝 (forget M x).val) := by
    rw [hx, Tendsto, ← Ultrafilter.coe_map, ultrafilter_converges_iff]
    exact Ultrafilter.ext fun _ ↦ Iff.rfl
  exact (inducing M).tendsto_nhds_iff.mpr
    ((continuous_ultrafilter_extend (atomMap M)).continuousAt.tendsto.comp ht)

end

end TopologyByExample.StarUltrafilters
