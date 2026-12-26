/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Cones

/-!
# Pasting closed tests on a level

On positive cones use the sequential closure. Elsewhere on the
level use the finite intersection selected for that cone.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {F H J C d e v w : ZFSet.{u}}

/-- Ground binary relation cut out by a predicate. -/
def relation (X Y : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) :=
  ZFSet.sep (fun z ↦ ∃ t ∈ X, ∃ x ∈ Y, z = ZFSet.pair t x ∧ P t x) (ZFSet.prod X Y)

/-- Membership in a binary relation. -/
theorem mem_relation {P : ZFSet.{u} → ZFSet.{u} → Prop} :
    ZFSet.pair t x ∈ relation X Y P ↔ t ∈ X ∧ x ∈ Y ∧ P t x := by
  constructor
  · intro h
    obtain ⟨-, _, ht, _, hx, he, hp⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ht, hx, hp⟩
  exact fun ⟨ht, hx, hp⟩ ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hx⟩, _, ht, _, hx, rfl, hp⟩

/-- The relation belongs to the model for a definable predicate. -/
theorem relation_mem (hx : X ∈ V) (hy : Y ∈ V) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V P) : relation X Y P ∈ V :=
  sep_mem_of_definable (by zfdef [hd]) (prod_mem hx hy)

/-- Uniqueness of the node at a level below an extension. -/
theorem same_cut (ht : t ∈ D.T) (hs : s ∈ level D.T δ) (hst : s ⊆ t)
    (hr : r ∈ level D.T δ) (hrt : r ⊆ t) : s = r := by
  have h := TreePoset.tree_isFunction D.souslin ht
  have he := (ZFSet.mem_sep.mp hs).2.trans (ZFSet.mem_sep.mp hr).2.symm
  have hl := TreePoset.subset_of_dom h hst hrt (by rw [he])
  have hu := TreePoset.subset_of_dom h hrt hst (by rw [he])
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ hl h, fun h ↦ hu h⟩

/-- The pasted predicate. There is no answer before level δ. -/
def Patch (W H A δ f t x : ZFSet.{u}) :=
  ∃ s ∈ level D.T δ, s ⊆ t ∧
    (D.Positive W H A s → D.Reached W A t x) ∧
    (¬ D.Positive W H A s → Passes (apply f s) t x)

/-- The pasted relation. -/
def patch (W H A δ f : ZFSet.{u}) :=
  relation D.T (D.tuples W) (D.Patch W H A δ f)

/-- A pasted relation is a ground set. -/
theorem patch_mem (hw : W ∈ V) (hh : H ∈ V) (ha : A ∈ V) (hδ : δ ∈ aleph1In V)
    (hf : f ∈ V) : D.patch W H A δ f ∈ V := by
  have hl := level_mem D.tree hδ
  apply relation_mem D.tree (funsIn_mem hw D.names)
  unfold Patch Passes
  zfdef [D.positive_def hw hh, D.reached_def hw, Deck.def_apply (V := V)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- All positive answers persist. -/
theorem patch_up (hh : D.Full W b H) (hi : D.Increasing W b A)
    (hF : ZFSet.IsFunc (level D.T δ) (b3FinSubsetsIn V H) f) :
    D.Increasing W b (D.patch W H A δ f) := by
  intro t ht hbt r hr htr x hx h
  obtain ⟨-, -, s, hs, hst, hp, hn⟩ := mem_relation.mp h
  refine mem_relation.mpr ⟨hr, hx, s, hs, fun _ h ↦ htr (hst h), fun h ↦ ?_, fun h ↦ ?_⟩
  · exact D.hull_mono (fun _ h ↦ h) (D.fibre_up hi ht hbt hr htr) (hp h)
  have hj := ((mem_finSubsetsIn_iff hh.mem).mp (apply_mem_codomain hF hs)).1
  exact D.passes_up (fun _ h ↦ hh.sub (hj h)) ht hbt hr htr hx (hn h)

/-- The pasted predicate at a fixed node is closed under joint limits. -/
theorem patch_sealed (hh : D.Full W b H)
    (hF : ZFSet.IsFunc (level D.T δ) (b3FinSubsetsIn V H) f) :
    D.Sealed W b (D.patch W H A δ f) := by
  rintro t ht hbt g hg B hb z hz h ⟨n, hn, he⟩
  obtain ⟨k, hk, hnk⟩ := (Indices.mem_pool.mp hb).2.2 n hn
  obtain ⟨-, -, s, hs, hst, -⟩ := mem_relation.mp (ZFSet.mem_sep.mp (he k hk hnk)).2
  have hu (i) (hi : i ∈ B) (hni : n ∈ i) :
      apply g i ∈ D.tuples W ∧
      (D.Positive W H A s → D.Reached W A t (apply g i)) ∧
      (¬ D.Positive W H A s → Passes (apply f s) t (apply g i)) := by
    obtain ⟨-, hy, r, hr, hrt, h'⟩ := mem_relation.mp (ZFSet.mem_sep.mp (he i hi hni)).2
    obtain rfl := D.same_cut ht hs hst hr hrt
    exact ⟨hy, h'⟩
  refine ZFSet.mem_sep.mpr ⟨hz, mem_relation.mpr
    ⟨ht, hz, s, hs, hst, fun hp ↦ ?_, fun hn' F hF' ↦ ?_⟩⟩
  · exact D.hull_closed g hg B hb z hz h ⟨n, hn, fun i hi hni ↦ (hu i hi hni).2.1 hp⟩
  have hj := ((mem_finSubsetsIn_iff hh.mem).mp (apply_mem_codomain hF hs)).1
  have hc := (ZFSet.mem_sep.mp (hh.sub (hj hF'))).2.2 t ht hbt
  exact (ZFSet.mem_sep.mp (hc g hg B hb z hz h ⟨n, hn, fun i hi hni ↦
    ZFSet.mem_sep.mpr ⟨(hu i hi hni).1, (hu i hi hni).2.2 hn' F hF'⟩⟩)).2

end Chart

end TopologyByExample.Forcing.LevelSelection
