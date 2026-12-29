/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A compact space of countable words

Work in countably many copies of the one-point compactification of a
discrete space of cardinality continuum. A convergent sequence gives a
new point with its own tag, chosen from this discrete alphabet. We keep
a spare parameter so that every such sequence has uncountably many tags.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open Cardinal
open scoped _root_.OnePoint

/-- The alphabet with the discrete topology. -/
def D := ℝ

instance : TopologicalSpace D := ⊥
instance : DiscreteTopology D := ⟨rfl⟩

/-- Compact alphabet. -/
abbrev A := OnePoint D

/-- Ambient compact space. -/
abbrev W := ℕ → A

theorem mk_d : #D = Cardinal.continuum := mk_real

instance : Uncountable D :=
  Cardinal.aleph0_lt_mk_iff.mp (mk_d.symm ▸ aleph0_lt_continuum)

theorem open_letter (d : D) : IsOpen ({↑d} : Set A) := by
  simpa using OnePoint.isOpenMap_coe _ (isOpen_discrete {d})

theorem mk_a : #A = Cardinal.continuum := by
  change #(Option D) = _
  rw [mk_option, mk_d, add_eq_left aleph0_lt_continuum.le
    (one_le_aleph0.trans aleph0_lt_continuum.le)]

theorem mk_w : #W = Cardinal.continuum := by
  rw [mk_arrow, mk_nat, lift_id, lift_id, mk_a, continuum_power_aleph0]

/-- All possible parameters for a tag. -/
abbrev Data := W × (ℕ → W) × (ℕ → ℕ) × D

theorem mk_data : #Data = Cardinal.continuum := by
  simp only [Data, mk_prod, lift_id, mk_d, mk_arrow, mk_nat, mk_a,
    continuum_power_aleph0, aleph0_power_aleph0, continuum_mul_self]

/-- All tags are distinct. -/
def code : Data ↪ D := (show Nonempty (Data ↪ D) from (mk_data.trans mk_d.symm).le).some

/-- A countable sequence of distinct heights. -/
def height : ℕ × ℕ ↪ D := (Encodable.encode' _).trans (Infinite.natEmbedding _)

theorem tends_letter : Tendsto (fun d : D ↦ (d : A)) cofinite (𝓝 ∞) := by
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using
    (OnePoint.tendsto_coe_infty (X := D))

theorem tends_injective {s : ℕ → D} (hs : Injective s) :
    Tendsto (fun n ↦ (s n : A)) atTop (𝓝 ∞) :=
  tends_letter.comp (hs.tendsto_cofinite.mono_left atTop_le_cofinite)

/-- Replace the two fresh positions at stage n. -/
def node (n : ℕ) (x : W) (t k : A) : W :=
  update (update x (2*n + 1) t) (2*n + 2) k

@[simp] theorem node_tag (n : ℕ) (x : W) (t k : A) : node n x t k (2*n + 1) = t := by
  simp [node]

@[simp] theorem node_height (n : ℕ) (x : W) (t k : A) : node n x t k (2*n + 2) = k := by
  simp [node]

@[simp] theorem node_node (n : ℕ) (x : W) (t k u v : A) :
    node n (node n x t k) u v = node n x u v := by
  funext i
  by_cases h : i = 2*n + 1
  · simp [h]
  by_cases h' : i = 2*n + 2
  · simp [h']
  simp [node, h, h']

theorem continuous_node (n : ℕ) : Continuous (fun p : W × A × A ↦ node n p.1 p.2.1 p.2.2) :=
  (continuous_update _).comp
    (((continuous_update _).comp (continuous_fst.prodMk continuous_snd.fst)).prodMk
      continuous_snd.snd)

/-- The ambient closed support bound at a finite stage. -/
def support (n : ℕ) : Set W := {x | ∀ j > 2*n, x j = ∞}

theorem closed_support (n : ℕ) : IsClosed (support n) := by
  simp only [support, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ isClosed_eq (continuous_apply j)
    continuous_const

theorem node_support {n : ℕ} {x : W} (hx : x ∈ support n) (t k : A) :
    node n x t k ∈ support (n+1) := by
  intro j hj
  rw [node, update_of_ne (by omega : j ≠ 2*n + 2), update_of_ne (by omega : j ≠ 2*n + 1)]
  exact hx j (by omega)

theorem node_restore {n : ℕ} {x : W} (hx : x ∈ support n) :
    node n x ∞ ∞ = x := by
  rw [node, ← hx (2*n + 1) (by omega), update_eq_self, hx _ (by omega),
    ← hx (2*n + 2) (by omega), update_eq_self]

end

end TopologyByExample.OpenProblems.Resolved.Visitors
