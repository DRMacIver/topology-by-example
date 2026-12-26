/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Conclusion
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Reflection

/-!
# Pairs and product traces at the bounding cut

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- A model of names remains closed under pairs after evaluation even
if the forcing itself is not in the model. -/
theorem pair_in_view (hk : Model V θ K) (hg : IsGeneric P G) (ht : P.one ∈ K)
    (hx : x ∈ genericSubmodel P K G) (hy : y ∈ genericSubmodel P K G) :
    ZFSet.pair x y ∈ genericSubmodel P K G := by
  have hu {a b} (ha : a ∈ K) (hb : b ∈ K) : upairName P.one a b ∈ K := by
    unfold upairName
    refine hk.finite_mem ht ?_ (by simp [hk.pair ha ht, hk.pair hb ht])
    exact (Set.finite_singleton (ZFSet.pair b P.one)).insert (ZFSet.pair a P.one)
      |>.subset fun z hz ↦ by simpa using hz
  obtain ⟨a, ha, hn, rfl⟩ := (mem_genericSubmodel_iff _ hg.one_mem).mp hx
  obtain ⟨b, hb, hm, rfl⟩ := (mem_genericSubmodel_iff _ hg.one_mem).mp hy
  exact (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, hu (hu ha ha) (hu ha hb),
    isName_opairName P.one_mem_P hn hm, val_opairName hg.one_mem⟩

/-- The model part of a product is the product of the model parts. -/
theorem model_product (hk : Model V θ K) (A B : ZFSet.{u}) :
    ZFSet.prod A B ∩ K = ZFSet.prod (A ∩ K) (B ∩ K) := by
  ext z
  rw [ZFSet.mem_inter]
  constructor
  · rintro ⟨hz, hzk⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨hx, (hk.unpair hzk).1⟩,
      ZFSet.mem_inter.mpr ⟨hy, (hk.unpair hzk).2⟩⟩
  intro hz
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨hx, hxk⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨hy, hyk⟩ := ZFSet.mem_inter.mp hy
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, hk.pair hxk hyk⟩

/-- Products with a ground order at the full cut admit the same trace bound. -/
theorem Supports.product {P Q : ForcingPoset M.carrier} (s : Supports P Q θ K)
    (hg : IsGeneric Q G) (ht : P.one ∈ K) (B : ForcingPoset M.carrier)
    (hb : B.P ∈ K) (hb' : B.le ∈ K)
    {R : ForcingPoset (M.extend Q hg).carrier}
    (U : ForcingPoset (M.extend P (s.cut.generic hg)).carrier)
    (hp : R.P ∈ genericSubmodel Q K G) (hl : R.le ∈ genericSubmodel Q K G)
    (hc : Cut (later U (W := (M.extend Q hg).carrier) (s.cut.extension G)) R)
    (hi : R.P ∩ genericSubmodel Q K G =
      U.P ∩ genericSubmodel P K (part P G)) :
    Traced (M.extend P (s.cut.generic hg)).carrier
      (prodPoset R (later B (subset_genericExtension _ hg.one_mem))) (genericSubmodel Q K G) := by
  let W := M.extend P (s.cut.generic hg)
  let N := genericSubmodel Q K G
  let N' := genericSubmodel P K (part P G)
  have hk := s.knows.lift s.ccc hg
  have hsub : M.carrier ⊆ W.carrier := subset_genericExtension _ (s.cut.generic hg).one_mem
  have he : ZFSet.prod R.P B.P ∩ N = ZFSet.prod (U.P ∩ N') (B.P ∩ K) := by
    rw [model_product hk, hi]
    congr 1
    ext x
    rw [ZFSet.mem_inter, ZFSet.mem_inter]
    exact and_congr_right fun hx ↦ ⟨fun hv ↦ s.knows.old s.ccc hg hb hv hx,
      fun hv ↦ s.knows.sub hg hv⟩
  have hn := genericSubmodel_mem _ s.knows.elem.1 (s.cut.generic hg)
  have hm := prod_mem (inter_mem U.P_mem hn) (hsub (inter_mem B.P_mem s.knows.elem.1))
  let T := later B (W := (M.extend Q hg).carrier) (subset_genericExtension _ hg.one_mem)
  refine s.traced hg (prodPoset R T) (prodPoset U (later B hsub))
    (model_prod_mem hk hp (s.knows.sub hg hb))
    (CaptureMarks.product_relation_mem (P := T) hk hp hl (s.knows.sub hg hb) (s.knows.sub hg hb'))
    (he.symm ▸ hm) ?_ ?_
  · change ZFSet.prod R.P B.P ∩ N ⊆ N'
    rw [he]
    intro z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    have hy' := (ZFSet.mem_inter.mp hy).2
    exact pair_in_view s.knows.toModel (s.cut.generic hg) ht (ZFSet.mem_inter.mp hx).2
      ((mem_genericSubmodel_iff _ (s.cut.generic hg).one_mem).mpr
        ⟨_, s.knows.toModel.check_mem ht hy', isName_check P.one_mem_P _,
          val_check (s.cut.generic hg).one_mem _⟩)
  intro p hp q hq
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (he ▸ hp : p ∈ ZFSet.prod (U.P ∩ N') (B.P ∩ K))
  obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp (he ▸ hq : q ∈ ZFSet.prod (U.P ∩ N') (B.P ∩ K))
  rw [prodPoset_le_iff, prodPoset_le_iff, hc.le (ZFSet.mem_inter.mp hx).1 (ZFSet.mem_inter.mp ha).1]
  rfl

end TopologyByExample.Forcing.CaptureMixed
