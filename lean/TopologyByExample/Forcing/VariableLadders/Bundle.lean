/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Refinement

/-!
# The ground condition assembled from a fusion

Meet the ground requests to fill every strip in the model.
An extension of the generic prefix can then be joined to the
whole fusion, leaving the mark at the model height undecided.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {M : CTM.{u}} {D : Edges.{u}} {B a p q r U θ K e c : ZFSet.{u}}
variable {G : Set ZFSet.{u}}

/-- A fusion over a generic prefix with the parameters needed to fill strips. -/
structure Bundle (h : Run M D B) (hG : IsGeneric h.order G) (a p θ K U : ZFSet.{u}) : Prop where
  /-- The distinguished coordinate. -/
  index : a ∈ aleph2In M.carrier
  /-- The model in the extension. -/
  model : Model (M.extend _ hG).carrier θ K
  /-- The tail belongs to the model. -/
  tail : h.tail G a p ∈ K
  /-- The old table giving the filling requests. -/
  table : fillTable M.carrier (aleph2In M.carrier) h.order.P ∈ K
  /-- The fusion. -/
  run : Fusion D (M.extend _ hG).carrier (h.tail G a p) (aleph2In M.carrier \ a) K p U

namespace Bundle

variable {h : Run M D B} {hG : IsGeneric h.order G}
variable (b : Bundle h hG a p θ K U)

include b

theorem mem (hr : r ∈ U) : r ∈ h.tail G a p := (ZFSet.mem_inter.mp (b.run.sub hr)).1

theorem legal (hr : r ∈ U) : D.Legal M.carrier B (aleph2In M.carrier) r :=
  h.legal.mp ((h.mem_tail hG).mp (b.mem hr)).1

theorem family : D.Family M.carrier B (aleph2In M.carrier) U :=
  let ⟨hm, hc⟩ := h.old hG b.run.mem b.run.count (fun _ hr ↦ h.legal.mpr (b.legal hr))
  ⟨hm, hc, fun _ ↦ b.legal, b.run.directed⟩

theorem height : Model.height (M.extend _ hG).carrier K ∈ aleph1In M.carrier :=
  h.aleph1 hG ▸ b.model.height_mem

theorem below (hr : r ∈ U) : Below r (Model.height (M.extend _ hG).carrier K) := by
  have hk := (ZFSet.mem_inter.mp (b.run.sub hr)).2
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  intro c y v hx
  have hy := (b.model.unpair
    (b.model.unpair (b.model.countable_subset hk ((b.legal hr).count.mono hs) hx)).1).2
  exact ZFSet.mem_inter.mpr ⟨hy, (h.aleph1 hG).symm ▸ ((b.legal hr).mark hx).2.1⟩

theorem strip (hc : c ∈ strips (ZFSet.sUnion U)) : c ∈ aleph2In M.carrier ∧ c ∈ K := by
  obtain ⟨y, v, hv⟩ := mem_strips.mp hc
  obtain ⟨r, hr, hx⟩ := ZFSet.mem_sUnion.mp hv
  have hk := (ZFSet.mem_inter.mp (b.run.sub hr)).2
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  exact ⟨((b.legal hr).mark hx).1, (b.model.unpair
    (b.model.unpair (b.model.countable_subset hk ((b.legal hr).count.mono hs) hx)).1).1⟩

theorem fills (hc : c ∈ strips (ZFSet.sUnion U))
    (he : e ∈ Model.height (M.extend _ hG).carrier K) : ∃ r ∈ U, Filled r c e := by
  obtain ⟨hc', hck⟩ := b.strip hc
  obtain ⟨hek, he'⟩ := ZFSet.mem_inter.mp he
  rw [h.aleph1 hG] at he'
  let T := fillTable M.carrier (aleph2In M.carrier) h.order.P
  let A := ZFSet.sep (fun r ↦ ZFSet.pair (ZFSet.pair c e) r ∈ T) (h.tail G a p)
  have ha : A ∈ K := b.model.section_mem b.tail b.table (b.model.pair hck hek)
  have hd : DenseFor (h.tail G a p) A := by
    refine ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩
    have hcm := trans aleph2In_mem hc'
    have hem := trans aleph1In_mem he'
    obtain ⟨t, ht, hst, hf⟩ := h.refine_tail hG b.index hs (R := fun t ↦ Filled t c e)
      (by unfold Filled; zfdef) fun r hr _ ↦ by
        obtain ⟨u, hu, hw, hf⟩ := (h.legal.mp hr).fill h.valid hcm hc' he'
        exact ⟨u, h.legal.mpr hu, hw, hf⟩
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, mem_fillTable.mpr
      ⟨hc', he', ((h.mem_tail hG).mp ht).1, hf⟩⟩, hst⟩
  obtain ⟨r, hr, hx⟩ := b.run.meets _ ha hd
  exact ⟨r, hr, (mem_fillTable.mp (ZFSet.mem_sep.mp hx).2).2.2.2⟩


theorem finish (hq : q ∈ G) :
    ∃ t ∈ h.order.P, part M.carrier q a ⊆ t ∧ (∀ r ∈ U, r ⊆ t) ∧
      ZFSet.pair a (Model.height (M.extend _ hG).carrier K) ∉ dom t := by
  have ha := b.family
  obtain ⟨s, hs, hf⟩ := h.cover_prefixes hG b.index ha.mem ha.cnt (fun _ hr ↦ b.mem hr)
  obtain ⟨g, hg, hqg, hsg⟩ := h.combine hG hq hs
  have hl := h.prefix_legal b.index (hG.subset hg)
  have hu := ha.splice h.valid (isOrdinal_aleph2In.subset_of_mem b.index) hl
    (fun r hr ↦ section_sub (h.prefix_legal b.index (h.legal.mpr (b.legal hr))).sub
      (fun _ hx ↦ hsg (hf r hr hx))) b.height (fun _ ↦ b.below)
      (fun _ hc _ _ ↦ b.fills hc) (fun he c hc hca ↦ by
        obtain ⟨hc', hck⟩ := b.strip hc
        apply eventually_nat.mpr
        filter_upwards [b.run.high he _ (ZFSet.mem_sdiff.mpr ⟨hc', hca⟩) hck] with i hi v hv hx
        exact .inl (hi v hv ((ZFSet.mem_union.mp hx).resolve_right
          (fun hx' ↦ hca (hl.mark hx').1))))
  refine ⟨_, h.legal.mpr hu, fun _ hx ↦ right_union _ _ (part_mono hqg hx),
    fun _ hr _ hx ↦ left_union _ _ (sub_join hr hx), fun hn ↦ ?_⟩
  obtain ⟨v, hv⟩ := mem_dom.mp hn
  rcases ZFSet.mem_union.mp hv with h | h
  · obtain ⟨r, hr, hx⟩ := ZFSet.mem_sUnion.mp h
    exact ZFSet.mem_irrefl _ (b.below hr _ _ _ hx)
  exact ZFSet.mem_irrefl _ (hl.mark h).1

end Bundle

end TopologyByExample.Forcing.VariableLadders
