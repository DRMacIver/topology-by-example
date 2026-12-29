/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitCardinals.Projection
public import TopologyByExample.Forcing.OrbitList.Schedule
public import TopologyByExample.Forcing.OrbitReals.Positive
public import TopologyByExample.Forcing.OrbitTarget.Trace
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreeQSet.Separation
import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Scheduling all traces on the moving list

Every relation name occurs at a separation stage after its support. Project
the filter to the distinguished factor there and use its generic promises
to produce the required countable family in the final extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTarget

open TransitiveModel OrbitTree

/-- The distinguished factor separates a set with the prescribed trace on the branch. -/
@[expose] def Separates (V : Set ZFSet.{u}) [TransitiveModel V] (R S b z e : ZFSet.{u}) : Prop :=
  ∃ A, R = OrbitProduct.order (aleph1In V) (finSubsetsIn V (aleph1In V)) e A ∧
    (∀ d ∈ finSubsetsIn V (aleph1In V), Hechler.IsPre (aleph1In V) (apply A d)) ∧
    ∃ Y ∈ V, Y ⊆ cantorRealsIn V ∧ (∃ f ∈ V, FreeQSet.Copy V Y (apply A ∅) f) ∧
      ∀ ξ ∈ aleph1In V, apply z (node b ξ) ∈ cantorRealsIn V ∧
        (ZFSet.pair ξ ξ ∈ S ↔ apply z (node b ξ) ∈ Y)

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R S b z e N A C F : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

/-- In particular the shared promise set serves when the tests agree on coincident nodes. -/
theorem separates_of_target (hi : IsInjection N (cantorRealsIn V) z)
    (hn : ∀ g ∈ Γ, ∀ ξ ∈ W, node (Orbit.add b g) ξ ∈ N)
    (ha : ∀ g ∈ Γ, g ⊆ C → ∀ ξ ∈ W, node (Orbit.add b g) ξ = node b ξ →
      (ZFSet.pair ξ ξ ∈ apply S g ↔ ZFSet.pair ξ ξ ∈ apply S ∅))
    (ht : target V b C z S ∈ V)
    (hr : R = OrbitProduct.order W Γ e A)
    (hp : ∀ d ∈ Γ, Hechler.IsPre W (apply A d))
    (hc : ∃ f ∈ V, FreeQSet.Copy V (target V b C z S) (apply A ∅) f)
    (hf : apply S ∅ = F) : Separates V R F b z e := by
  refine ⟨A, hr, hp, _, ht, fun _ hx ↦ ran_subset_of_isFunc hi.1 (target_subset hx), hc,
    fun ξ hξ ↦ ⟨apply_mem_codomain hi.1 ?_, by rw [← hf]; exact (mem_target hi hn ha hξ).symm⟩⟩
  have hh := hn ∅ (empty_mem_finSubsetsIn aleph1In_mem) ξ hξ
  rwa [Orbit.add_empty] at hh

end

variable {M : CTM.{u}} {B : Book M} {F U k c e R D π N z j : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier

/-- The separation stages make the moving list into an uncountable Q-set. -/
theorem movingQSet (h : OrbitList.Lists M F U k c) (he : OrbitProduct.Codes M.carrier e)
    (hs : Start M.carrier R D π N z j)
    (hgood : ∀ α ∈ κ, B.Good α)
    (hfirst : ∀ h₀ : ∅ ∈ κ, ∀ K, IsGeneric (B.poset (B.index_lt h₀)) K → B.rel h₀ K = R)
    (hf : ∀ α, ∀ hα : α ∈ κ, α ≠ ∅ → apply k α = zfNat 2 →
      ∀ H, ∀ hh : IsGeneric (B.poset (B.index_lt hα)) H,
        Separates (M.extend _ hh).carrier (B.rel hα H) (B.listed (B.index_lt hα) (apply F α) H)
          (branch (aleph1In M.carrier) D (B.coord H ∅)) z e)
    (hg : IsGeneric (B.poset B.index_top) G) :
    OrbitReals.MovingQSet (M.extend _ hg).carrier (aleph1In M.carrier)
      (branch (aleph1In M.carrier) D (B.coord G ∅)) z := by
  have h₀ : ∅ ∈ κ := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hc := coord_generic (hgood ∅ h₀) hfirst hg h₀
  refine OrbitReals.movingQSet hg hs.table hs.labels hs.label (fun ξ hξ ↦ ?_) ?_
  · have hn := hs.node_mem hc (empty_mem_finSubsetsIn aleph1In_mem) hξ
    simpa only [Orbit.add_empty] using (show node (Orbit.add
      (branch (aleph1In M.carrier) D (B.coord G ∅)) ∅) ξ ∈ N from hn)
  intro f hname
  obtain ⟨β, hβ, hb⟩ := fsNicePreorder_support_bound hname
  obtain ⟨α, hα, hβα, heq, hk⟩ := h.separate hname hβ
  have hn : α ≠ ∅ := fun h ↦ ZFSet.notMem_empty _ (h ▸ hβα)
  have hi := B.index_lt hα
  have hr := Book.res_generic B.index_top hi (B.index_subset hi) hg
  have hm := Book.extend_mono B.index_top hi (B.index_subset hi) hg hr
  obtain ⟨A, hR, hp, Y, hy, hsub, ⟨a, ha, hcopy⟩, ht⟩ := hf α hα hn hk _ hr
  have hl : B.listed hi f (B.res G α) = B.listed B.index_top f G :=
    FilteredBook.evalRel_eq B.mem B.func hα hβ ((isOrdinal_aleph2In.mem hα).isTransitive _ hβα)
      hb hg hr rfl
  rw [B.aleph1_stage hi hr, heq, hl, Book.coord_res B.index_top hi (B.index_subset hi) hg
    (empty_mem_of_isOrdinal (isOrdinal_aleph2In.mem hα) hn)] at ht
  obtain ⟨H, hH, hgen⟩ := OrbitCardinals.first_generic he hg hα (hgood α hα) hr hR hp
  obtain ⟨ℱ, hℱ, hc, hh⟩ := hcopy.closedSets ha hy hsub hm hH hgen.sub hgen.zero hgen.dir
    fun D hd hD ↦ hgen.meets D hd fun i hi ↦ by
      obtain ⟨j, hj, -, hji⟩ := hD i hi
      exact ⟨j, hj, hji⟩
  exact ⟨_, hℱ, hc, fun ξ hξ ↦ (ht ξ hξ).2.trans (hh _ (ht ξ hξ).1)⟩

assert_standard_axioms movingQSet

end TopologyByExample.Forcing.OrbitTarget
