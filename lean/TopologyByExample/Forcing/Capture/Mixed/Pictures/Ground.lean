/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Stage

/-!
# Ground data in possible realizations

The valuation of the inner names belongs to the extension of the
outer model. Every individual node, even above the inner model, has
an old binary sequence. Nodes below the inner height in the relevant
trees have sequences belonging to the ground inner model itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C D E F H I K L N Q R T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

/-- The actual valuation, restricted to inner names. -/
def Evaluates (P : ForcingPoset M.carrier) (K : ZFSet.{u}) (G : Set ZFSet.{u}) (e : ZFSet.{u}) :=
  ∀ z, z ∈ e ↔ ∃ x ∈ names P K, z = ZFSet.pair x (val G x)

/-- The entries of the valuation graph. -/
theorem Evaluates.pair (h : Evaluates P K G e) :
    ZFSet.pair x y ∈ e ↔ x ∈ names P K ∧ val G x = y := by
  rw [h]
  refine ⟨fun ⟨_, hx, he⟩ ↦ ?_, fun ⟨hx, he⟩ ↦ ⟨_, hx, by rw [he]⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hx, rfl⟩

/-- A tree node in an extension preserving countable subsets has an old sequence. -/
theorem old_sequence (h : CaptureStart.FixedCounts V W) (ht : T ∈ trees W) (hx : x ∈ T) :
    x ∈ binPairs V := by
  obtain ⟨htv, hst⟩ := mem_trees.mp ht
  obtain ⟨α, hα, hf⟩ := hst.1 x hx
  have hxv := trans htv hx
  have ha : ZFSet.prod (aleph1In V) (zfNat 2) ∈ V :=
    prod_mem aleph1In_mem (TreePoset.zfNat_mem 2)
  have hs : x ⊆ ZFSet.prod (aleph1In V) (zfNat 2) := fun _ hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    refine ZFSet.pair_mem_prod.mpr ⟨?_, hb⟩
    rw [← h.aleph1]
    exact isOrdinal_aleph1In.isTransitive _ hα ha
  refine (mem_powersetIn ha).mpr ⟨h.old _ ha x hxv hs ?_, hs⟩
  have hαc := isCountableIn_of_mem_aleph1In hα
  exact isCountableIn_of_subset hxv (prod_mem (trans aleph1In_mem hα)
    (TreePoset.zfNat_mem 2)) (fun _ hz ↦ hf.1 hz) (isCountableIn_prod
      (trans aleph1In_mem hα) (TreePoset.zfNat_mem 2) hαc
      (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In (zfNat_mem_omega 2))))

namespace Scope

variable (S : Scope P C θ θ' K N g)

include S

/-- The inner submodel of the ground model is contained in the outer one. -/
theorem sub : K ⊆ N := S.outer.model.countable_subset S.included S.inner.model.elem.2.1

/-- The lifted inner submodel is contained in the lifted outer submodel. -/
theorem lifted (hg : Suits P K N g G) :
    genericSubmodel P K G ⊆ genericSubmodel P N G := by
  intro x hx
  obtain ⟨σ, hσ, rfl⟩ := represented hg hx
  exact (mem_genericSubmodel_iff P hg.generic.one_mem).mpr
    ⟨σ, S.sub (mem_names.mp hσ).1, (mem_names.mp hσ).2, rfl⟩

/-- The inner height belongs to the outer model. -/
theorem height_mem : Model.height M.carrier K ∈ N := by
  have ho := S.outer.model.aleph1 S.included
  have hh : ZFSet.sep (fun x ↦ x ∈ aleph1In M.carrier) K ∈ N :=
    S.outer.model.sep S.included (PureDelta0.mem 0 1) [aleph1In M.carrier]
      (by simpa using ho) fun _ _ ↦ Iff.rfl
  convert hh using 1
  ext
  rw [Model.height, ZFSet.mem_inter, ZFSet.mem_sep]

/-- The inner-name valuation is an object of the outer extension. -/
theorem evaluation (hg : Suits P K N g G) :
    ∃ e ∈ genericSubmodel P N G, Evaluates P K G e := by
  obtain ⟨E, he, hn, hv⟩ := NoNewReals.exists_evalName S.outer.model S.outer.one_mem S.name_set
    fun _ h ↦ (mem_names.mp h).2
  exact ⟨_, (mem_genericSubmodel_iff P hg.generic.one_mem).mpr ⟨_, he, hn, rfl⟩, hv _ hg.generic⟩

/-- Sequences of inner model nodes belong to the old inner model. -/
theorem node (hg : Suits P K N g G) (hc : ZFSet.pair T x ∈ nodes (world hg))
    (hk : ZFSet.pair T x ∈ genericSubmodel P K G) :
    T ∈ genericSubmodel P K G ∧ x ∈ K := by
  obtain ⟨ht, hx⟩ := (S.model hg).unpair hk
  obtain ⟨ht', hx'⟩ := pair_mem_nodes.mp hc
  exact ⟨ht, S.inner.ground hg.generic hg.first hx S.inner.pairs
    (old_sequence (S.quiet _ hg.generic) ht' hx')⟩

end Scope

end TopologyByExample.Forcing.CaptureMarks
