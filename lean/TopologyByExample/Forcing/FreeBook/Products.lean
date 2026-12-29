/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Prepares
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Boolean.Over
import TopologyByExample.Forcing.Boolean.Trace
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.FreeBranches.ClosedProduct
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.Preservation.ClosedCCC

/-!
# Common thin relations through a closed tail

The ccc forcing can be applied over the model before preparation, over
the prepared model and over the subsequent countably closed extension.
Thinness descends to the first model for every relation read from an old
table. For the common relation thinness is preserved from the second model
to the third by the closed product theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The conditions on an embedding depend only on the first uncountable ordinal.
In particular all finite sets used in the last condition are absolute. -/
theorem FreeBranches.Embeds.of_aleph1_eq {V Z : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel Z] {S e U : ZFSet.{u}} (h : FreeBranches.Embeds V S e U)
    (hw : aleph1In Z = aleph1In V) : FreeBranches.Embeds Z S e U := by
  refine ⟨hw.symm ▸ h.sub, h.func, h.step, by rw [hw]; exact h.pull, fun t ht hf ↦ ?_⟩
  rw [hw] at hf ⊢
  obtain ⟨hs, hfin⟩ := (finitePartIn_iff ht).mp hf
  have hm := mem_of_mem_finSubsetsIn aleph1In_mem
    (mem_finSubsetsIn_of_finite aleph1In_mem hfin hs)
  exact h.above t hm ((finitePartIn_iff hm).mpr ⟨hs, hfin⟩)

namespace FreeBook

open FreeBranches FreePoset

/-- A common thin relation in the larger model for tables belonging to the smaller one. -/
def Receives (V Z : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel Z]
    (K : Set ZFSet.{u}) : Prop :=
  ∃ U, Thin Z U ∧ ∀ x ∈ V, ∀ S,
    (∀ a ∈ aleph1In V, ∀ b ∈ aleph1In V,
      ZFSet.pair a b ∈ S ↔ ∃ p ∈ K, ZFSet.pair p (ZFSet.pair a b) ∈ x) →
    Thin Z S → ∃ e ∈ Z, Embeds Z S e U

/-- The embeddings and their common target already occur over the intermediate
model `M`, after the given ccc forcing. The test of thinness takes place in
the final model `Z`. -/
def ReceivesEarly (M : CTM.{u}) (Z : Set ZFSet.{u}) [TransitiveModel Z]
    (K d : Set ZFSet.{u}) : Prop :=
  ∃ R : ForcingPoset M.carrier, HasCCC M.carrier R ∧ ∃ hk : IsGeneric R K,
    let Y := (M.extend _ hk).carrier
    Y ⊆ Z ∧ aleph1In Y = aleph1In Z ∧ ∃ U, Thin Z U ∧ U ∈ Y ∧
      ∀ x ∈ d, ∀ S,
        (∀ a ∈ aleph1In Z, ∀ b ∈ aleph1In Z,
          ZFSet.pair a b ∈ S ↔ ∃ p ∈ K, ZFSet.pair p (ZFSet.pair a b) ∈ x) →
        Thin Z S → S ∈ Y ∧ ∃ e ∈ Y, Embeds Z S e U

theorem ReceivesEarly.receives {M : CTM.{u}} {V Z : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel Z] {K : Set ZFSet.{u}}
    (h : ReceivesEarly M Z K V) (hw : aleph1In Z = aleph1In V) :
    Receives V Z K := by
  obtain ⟨R, -, hk, hs, -, U, hu, -, h⟩ := h
  refine ⟨U, hu, fun x hx S hr ht ↦ ?_⟩
  rw [← hw] at hr
  obtain ⟨-, e, he, he'⟩ := h x hx S hr ht
  exact ⟨_, hs he, he'⟩

theorem ReceivesEarly.mono {M : CTM.{u}} {Z : Set ZFSet.{u}} [TransitiveModel Z]
    {K d d' : Set ZFSet.{u}} (h : ReceivesEarly M Z K d) (hs : d' ⊆ d) :
    ReceivesEarly M Z K d' := by
  obtain ⟨R, hc, hk, h₁, h₂, U, hu, hm, h⟩ := h
  exact ⟨R, hc, hk, h₁, h₂, U, hu, hm, fun x hx ↦ h x (hs hx)⟩

variable {N : CTM.{u}} {Q P : ForcingPoset N.carrier} {G K H : Set ZFSet.{u}}
  {α : ZFSet.{u}}

private theorem table_mem {Z : Set ZFSet.{u}} [TransitiveModel Z] {x S : ZFSet.{u}}
    (hk : IsGeneric P K) (hw : aleph1In Z = aleph1In N.carrier) (hx : x ∈ N.carrier)
    (hr : ∀ a ∈ aleph1In N.carrier, ∀ b ∈ aleph1In N.carrier,
      ZFSet.pair a b ∈ S ↔ ∃ p ∈ K, ZFSet.pair p (ZFSet.pair a b) ∈ x)
    (hs : Thin Z S) : S ∈ (N.extend _ hk).carrier := by
  have hw' := aleph1In_mem (M := N.carrier)
  let O := aleph1In N.carrier
  have he : S = P.readRelation K (ZFSet.prod O O) x := by
    ext z
    rw [ForcingPoset.mem_readRelation hk.subset]
    constructor
    · intro hz
      obtain ⟨a, ha, b, hb, rfl, -⟩ := hs.sub _ hz
      rw [hw] at ha hb
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, (hr a ha b hb).mp hz⟩
    · rintro ⟨hz, hp⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact (hr a ha b hb).mpr hp
  rw [he]
  exact ForcingPoset.readRelation_mem hk (prod_mem hw' hw') hx

/-- A preparation and a subsequent closed forcing can both precede the ccc order.
Every thin relation read from an original table embeds into the same thin relation. -/
theorem Prepares.with_tail_early (hp : Prepares N Q) (hc : IsCountablyClosedIn N.carrier Q)
    (hg : IsGeneric Q G) {R : ForcingPoset (N.extend _ hg).carrier}
    (ht : IsCountablyClosedIn (N.extend _ hg).carrier R) (hh : IsGeneric R H)
    (hα : α ∈ aleph2In N.carrier) (hP : P.P = fsDomain N.carrier α)
    (hcc : HasCCC N.carrier P) (hk : IsGeneric ((P.after hg).after hh) K) :
    ReceivesEarly (N.extend _ hg) (((N.extend _ hg).extend _ hh).extend _ hk).carrier
      K N.carrier := by
  have hk' : IsGeneric (P.after hg) K := hk.of_lift
  have hk₀ : IsGeneric P K := hk'.of_lift
  have hc' := ((isCountablyClosedIn_iff_isSigmaClosed _).mp hc).lift_hasCCC hcc hg
  have hc'' := ((isCountablyClosedIn_iff_isSigmaClosed _).mp ht).lift_hasCCC hc' hh
  have hw₀ := ccc_aleph1In_eq _ _ hcc hk₀
  have hw₁ := (ccc_aleph1In_eq _ _ hc' hk').trans (countablyClosed_aleph1In_eq _ _ hc hg)
  have hw₂ := (ccc_aleph1In_eq _ _ hc'' hk).trans
    ((countablyClosed_aleph1In_eq _ _ ht hh).trans (countablyClosed_aleph1In_eq _ _ hc hg))
  have hsub₀ : (N.extend _ hk₀).carrier ⊆ ((N.extend _ hg).extend _ hk').carrier :=
    genericExtension_subset_over hg.base_subset P K
  have hsub₁ : ((N.extend _ hg).extend _ hk').carrier ⊆
      (((N.extend _ hg).extend _ hh).extend _ hk).carrier :=
    genericExtension_subset_over hh.base_subset (P.after hg) K
  obtain ⟨U, hu, hmap⟩ := hp α hα P hP hcc G hg K hk'
  refine ⟨P.after hg, hc', hk', hsub₁, hw₁.trans hw₂.symm, U,
    thin_ccc_preserved ht hh hc' hk hu, hu.mem, fun x hx S hr hs ↦ ?_⟩
  rw [hw₂] at hr
  have hm := table_mem hk₀ hw₂ hx hr hs
  obtain ⟨e, he, h⟩ := hmap S (Thin.anti (hsub₀.trans hsub₁) (hw₂.trans hw₀.symm) hm hs)
  exact ⟨hsub₀ hm, e, he, h.of_aleph1_eq (hw₂.trans hw₁.symm)⟩

/-- A preparation and a subsequent closed forcing can both precede the ccc order.
Every thin relation read from an original table embeds into the same thin relation. -/
theorem Prepares.with_tail (hp : Prepares N Q) (hc : IsCountablyClosedIn N.carrier Q)
    (hg : IsGeneric Q G) {R : ForcingPoset (N.extend _ hg).carrier}
    (ht : IsCountablyClosedIn (N.extend _ hg).carrier R) (hh : IsGeneric R H)
    (hα : α ∈ aleph2In N.carrier) (hP : P.P = fsDomain N.carrier α)
    (hcc : HasCCC N.carrier P) (hk : IsGeneric ((P.after hg).after hh) K) :
    Receives N.carrier (((N.extend _ hg).extend _ hh).extend _ hk).carrier K := by
  have hc' := ((isCountablyClosedIn_iff_isSigmaClosed _).mp hc).lift_hasCCC hcc hg
  have hc'' := ((isCountablyClosedIn_iff_isSigmaClosed _).mp ht).lift_hasCCC hc' hh
  exact (hp.with_tail_early hc hg ht hh hα hP hcc hk).receives
    ((ccc_aleph1In_eq _ _ hc'' hk).trans
      ((countablyClosed_aleph1In_eq _ _ ht hh).trans (countablyClosed_aleph1In_eq _ _ hc hg)))

end FreeBook

end TopologyByExample.Forcing
