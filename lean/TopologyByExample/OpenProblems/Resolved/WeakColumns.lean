/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.WeakPair
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Compactness.Compact

/-!
# The weak column topology and compact row tests

The topology observes the row and central bit discretely. Each pairing
against a fixed test row observes one coordinate of the weak column.
The unit vector columns in each direction converge to the identity, so
together with the identity they form a compact set detecting every row.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.WeakPair

/-- Embedding the column into the space of functions on the discrete rows. -/
def weak (e : D) : D → B := fun d ↦ pair d e

theorem weak_add (x y : D) : weak (x + y) = weak x + weak y :=
  funext fun _ ↦ pair_add_right _ x y

theorem weak_neg (x : D) : weak (-x) = -weak x := funext fun _ ↦ pair_neg_right _ x

theorem weak_zero : weak 0 = 0 := funext pair_zero

/-- Coordinates specifying the topology. -/
def coord (g : G) : D × (D → B) × B := (g.d, weak g.e, g.z)

instance : TopologicalSpace G := .induced coord inferInstance

theorem emb : IsEmbedding coord := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro ⟨a, b, c⟩ ⟨x, y, z⟩ h
  have he := (Prod.mk.inj h).2
  exact G.mk.injEq .. |>.mpr ⟨(Prod.mk.inj h).1,
    separates (congrFun (Prod.mk.inj he).1), (Prod.mk.inj he).2⟩

instance : T2Space G := emb.t2Space

theorem cont_d : Continuous G.d := continuous_fst.comp emb.continuous

theorem cont_e : Continuous (fun g : G ↦ weak g.e) :=
  continuous_fst.comp (continuous_snd.comp emb.continuous)

theorem cont_z : Continuous G.z := continuous_snd.comp (continuous_snd.comp emb.continuous)

private theorem cont_pair {X : Type} [TopologicalSpace X] {d e : X → D}
    (hd : Continuous d) (he : Continuous fun x ↦ weak (e x)) :
    Continuous fun x ↦ pair (d x) (e x) := by
  have hc : Continuous (fun p : D × (D → B) ↦ p.2 p.1) :=
    continuous_prod_of_discrete_left.mpr fun d ↦ continuous_apply d
  exact hc.comp (hd.prodMk he)

instance : IsTopologicalGroup G where
  continuous_mul := by
    apply emb.continuous_iff.mpr
    simp only [comp_def, coord, mul_mk, weak_add]
    exact ((cont_d.comp continuous_fst).add (cont_d.comp continuous_snd)).prodMk
      (((cont_e.comp continuous_fst).add (cont_e.comp continuous_snd)).prodMk
        (((cont_z.comp continuous_fst).add (cont_z.comp continuous_snd)).add
          (cont_pair (e := fun p : G × G ↦ p.2.e)
            (cont_d.comp continuous_fst) (cont_e.comp continuous_snd))))
  continuous_inv := by
    apply emb.continuous_iff.mpr
    simp only [comp_def, coord, inv_mk, weak_neg]
    exact cont_d.neg.prodMk (cont_e.neg.prodMk
      (cont_z.neg.add (cont_pair (e := G.e) cont_d cont_e)))

theorem tendsto_axis {X : Type} {l : Filter X} {e : X → D}
    (h : ∀ d, Tendsto (fun x ↦ pair d (e x)) l (𝓝 0)) :
    Tendsto (fun x ↦ axis (e x)) l (𝓝 1) := by
  apply emb.tendsto_nhds_iff.mpr
  have he : Tendsto (fun x ↦ weak (e x)) l (𝓝 (weak 0)) := by
    rw [weak_zero]
    exact tendsto_pi_nhds.mpr h
  exact tendsto_const_nhds.prodMk_nhds (he.prodMk_nhds tendsto_const_nhds)

theorem tendsto_left : Tendsto (fun n ↦ axis (spike n, 0)) cofinite (𝓝 1) := by
  apply tendsto_axis
  intro d
  apply tendsto_const_nhds.congr'
  filter_upwards [d.1.support.finite_toSet.compl_mem_cofinite] with n hn
  rw [pair_comm, test_left]
  exact (Finsupp.notMem_support_iff.mp hn).symm

theorem tendsto_right : Tendsto (fun n ↦ axis (0, spike n)) cofinite (𝓝 1) := by
  apply tendsto_axis
  intro d
  apply tendsto_const_nhds.congr'
  filter_upwards [d.2.support.finite_toSet.compl_mem_cofinite] with n hn
  rw [pair_comm, test_right]
  exact (Finsupp.notMem_support_iff.mp hn).symm

/-- One convergent sequence for each half of a row. -/
def tests : Set G :=
  insert 1 (range fun n ↦ axis (spike n, 0)) ∪ insert 1 (range fun n ↦ axis (0, spike n))

theorem tests_compact : IsCompact tests :=
  tendsto_left.isCompact_insert_range_of_cofinite.union
    tendsto_right.isCompact_insert_range_of_cofinite

end TopologyByExample.OpenProblems.Resolved.WeakPair
