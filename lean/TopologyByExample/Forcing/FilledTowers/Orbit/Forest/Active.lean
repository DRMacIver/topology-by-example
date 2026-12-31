/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Trim
public import TopologyByExample.Forcing.PnRows.SouslinCode
import TopologyByExample.Forcing.CoveredNodes.Delta

/-!
# Families of translated tree orders

A stage specialises the orders only when each translate presents a
tree order without uncountable branches or the full relation. The latter presents the empty
forest. This convention allows the use of names which default to the
full relation outside a given cone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel

open PnRows CoherentTree

variable {O C R g i j k D : ZFSet.{u}} {V : Set ZFSet.{u}}

/-- An acceptable value of a relation name. -/
def Admissible (V : Set ZFSet.{u}) (O D : ZFSet.{u}) :=
  D = ZFSet.prod O O ∨ IndexTree V O D

/-- All the relations in a table, including those read from other translates
of the incoming filter, have acceptable values. -/
def Active (V : Set ZFSet.{u}) (O C R : ZFSet.{u}) :=
  ∀ g ∈ C, ∃ D ∈ V, Admissible V O D ∧ ∀ z ∈ ZFSet.prod O O,
    z ∈ D ↔ ZFSet.pair g z ∈ R

private theorem smaller (hs : IndexTree V O D) (he : ZFSet.pair i j ∈ D) : i ∈ j := by
  obtain ⟨a, -, b, -, h, hab⟩ := hs.lt _ he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact hab

theorem edge_iff (h₀ : ∅ ∈ O) (hs : IndexTree V O D)
    (hr : ∀ z ∈ ZFSet.prod O O, z ∈ D ↔ ZFSet.pair g z ∈ R)
    (hi : i ∈ O) (hj : j ∈ O) : Edge R g i j ↔ ZFSet.pair i j ∈ D := by
  have hn : ZFSet.pair g (ZFSet.pair ∅ ∅) ∉ R := fun h ↦
    ZFSet.mem_irrefl _ (smaller hs ((hr _ (ZFSet.pair_mem_prod.mpr ⟨h₀, h₀⟩)).mpr h))
  exact (and_iff_left hn).trans (hr _ (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩)).symm

namespace Active

variable (ha : Active V O C R) (h₀ : ∅ ∈ O)
include ha h₀

private theorem at_edge (hg : g ∈ C) (he : Edge R g i j) :
    ∃ D, IndexTree V O D ∧ ∀ x ∈ O, ∀ y ∈ O,
      Edge R g x y ↔ ZFSet.pair x y ∈ D := by
  obtain ⟨D, -, h, hr⟩ := ha g hg
  rcases h with rfl | h
  · have hp := ZFSet.pair_mem_prod.mpr ⟨h₀, h₀⟩
    exact (he.2 ((hr _ hp).mp hp)).elim
  exact ⟨D, h, fun _ hx _ hy ↦ edge_iff h₀ h hr hx hy⟩

theorem lt (hg : g ∈ C) (hi : i ∈ O) (hj : j ∈ O) (he : Edge R g i j) : i ∈ j := by
  obtain ⟨_, hs, hr⟩ := ha.at_edge h₀ hg he
  exact smaller hs ((hr _ hi _ hj).mp he)

theorem trans (hg : g ∈ C) (hi : i ∈ O) (hj : j ∈ O) (hk : k ∈ O)
    (h : Edge R g i j) (h' : Edge R g j k) : Edge R g i k := by
  obtain ⟨_, hs, hr⟩ := ha.at_edge h₀ hg h
  exact (hr _ hi _ hk).mpr
    (hs.trans i hi j hj k hk ((hr _ hi _ hj).mp h) ((hr _ hj _ hk).mp h'))

theorem pred (hg : g ∈ C) (hi : i ∈ O) (hj : j ∈ O) (hk : k ∈ O)
    (h : Edge R g i k) (h' : Edge R g j k) (hij : i ∈ j) : Edge R g i j := by
  obtain ⟨_, hs, hr⟩ := ha.at_edge h₀ hg h
  rcases hs.tree i hi j hj k hk ((hr _ hi _ hk).mp h) ((hr _ hj _ hk).mp h') with
    rfl | he | he
  · exact (ZFSet.mem_irrefl _ hij).elim
  · exact (hr _ hi _ hj).mpr he
  exact (ZFSet.mem_asymm hij (smaller hs he)).elim

theorem chain [TransitiveModel V] (hO : O = aleph1In V) (hg : g ∈ C)
    {A : ZFSet.{u}} (hm : A ∈ V) (hs : A ⊆ O)
    (h : ∀ i ∈ A, ∀ j ∈ A, i ∈ j → Edge R g i j) : IsCountableIn V A := by
  subst O
  by_contra hn
  have hu := isCofinal_of_uncountable hm hs hn
  obtain ⟨i, hi, -⟩ := hu _ h₀
  obtain ⟨j, hj, hij⟩ := hu _ (hs hi)
  obtain ⟨D, hd, hr⟩ := ha.at_edge h₀ hg (h i hi j hj hij)
  exact hn (hd.chain _ hm (fun _ hx ↦ hs hx) fun x hx y hy hxy ↦
    (hr x (hs hx) y (hs hy)).mp (h x hx y hy hxy))

end Active

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
