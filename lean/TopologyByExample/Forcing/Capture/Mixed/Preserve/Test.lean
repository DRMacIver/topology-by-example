/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Truth
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Reflection
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Commute
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Hits

/-!
# The countable chain condition from product masters

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration
open LaverHitting (definable2_positive)

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages CaptureMarks

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- A model master can be found below a prescribed condition and
with any one extra parameter in the model. -/
def JointMasters (P Q : ForcingPoset V) :=
  ∀ A ∈ V, ∀ p ∈ P.P, ∃ θ K, Model V θ K ∧ P.P ∈ K ∧ P.le ∈ K ∧ Q.P ∈ K ∧ Q.le ∈ K ∧
    A ∈ K ∧ ∃ q, P.Le q p ∧ Master P Q K q

/-- A countable cover of an antichain name below a condition. Each
possible member remains compatible with a member of the restricted name. -/
def Covers (P Q : ForcingPoset V) (E p K : ZFSet.{u}) :=
  ∀ a ∈ P.P, ∀ t ∈ Q.P, ZFSet.pair a t ∈ E → ∀ u ∈ P.P, P.Le u p → P.Le u a →
    ∃ b ∈ P.P, ∃ y ∈ K, ZFSet.pair b y ∈ E ∧ P.Compat u b ∧ Q.Compat t y

/-- The cover test is internal. -/
theorem covers_def (P Q : ForcingPoset V) (he : E ∈ V) :
    Definable2 V (Covers P Q E) := by
  have hp := P.P_mem
  have hq := Q.P_mem
  unfold Covers
  zfdef [definable_le P, def_compat P, def_compat Q]

variable {P Q : ForcingPoset M.carrier}

/-- Meeting a subset of the product in the model gives the cover. -/
theorem covers_of_master (hk : Model M.carrier θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (hq : Q.P ∈ K) (hr : Q.le ∈ K) (he : E ∈ K) (hm : Master P Q K p) :
    Covers P Q E p K := by
  intro a ha t ht hat u _ hup hua
  obtain ⟨J, hj, hj'⟩ := exists_generic M (prodPoset P Q)
    (ZFSet.pair_mem_prod.mpr ⟨hup.mem_left, ht⟩)
  have hv := hj.upward hj' (ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩)
    (prodPoset_le_iff.mpr ⟨hua, Q.le_refl _ ht⟩)
  obtain ⟨z, hz, hz'⟩ := master_hit hk (model_prod_mem hk hp hq)
    (product_relation_mem hk hp hl hq hr) hj ((hm.mono hup).product _ ht) hj' he ⟨_, hv, hat⟩
  obtain ⟨b, hb, y, _, rfl⟩ := ZFSet.mem_prod.mp (hj.subset hz)
  obtain ⟨hbe, hbk⟩ := ZFSet.mem_inter.mp hz'
  obtain ⟨w, hw, hwu, hwb⟩ := hj.directed hj' hz
  obtain ⟨c, hc, d, hd, rfl⟩ := ZFSet.mem_prod.mp (hj.subset hw)
  obtain ⟨hcu, hdt⟩ := prodPoset_le_iff.mp hwu
  obtain ⟨hcb, hdy⟩ := prodPoset_le_iff.mp hwb
  exact ⟨_, hb, _, (hk.unpair hbk).2, hbe, ⟨_, hc, hcu, hcb⟩, _, hd, hdt, hdy⟩

/-- Every generic reaches a countable cover. -/
theorem JointMasters.cover (h : JointMasters P Q) (hg : IsGeneric P G) (he : E ∈ M.carrier) :
    ∃ p ∈ G, ∃ K ∈ M.carrier, IsCountableIn M.carrier K ∧ Covers P Q E p K := by
  have hd : Definable1 M.carrier fun p ↦
      ∃ K ∈ M.carrier, IsCountableIn M.carrier K ∧ Covers P Q E p K := by
    zfdef [definable1_isCountableIn, covers_def P Q he]
  refine generic_hit hg hd fun p hp ↦ ?_
  obtain ⟨θ, K, hk, ha, hP, hb, hQ, he', q, hl, hm⟩ := h E he p (hg.subset hp)
  exact ⟨_, hl, _, hk.elem.1, hk.elem.2.1, covers_of_master hk ha hP hb hQ he' hm⟩

/-- In an actual generic filter each named member is compatible
with a named member inside the countable set. -/
theorem Covers.hit (h : Covers P Q E p K) (hg : IsGeneric P G) (hp : p ∈ G)
    (he : E ∈ M.carrier) (hk : K ∈ M.carrier) (ha : a ∈ G)
    (ht : t ∈ Q.P) (hat : ZFSet.pair a t ∈ E) :
    ∃ b ∈ G, ∃ y ∈ K, ZFSet.pair b y ∈ E ∧ Q.Compat t y := by
  let R u := ∃ b ∈ P.P, ∃ y ∈ K, ZFSet.pair b y ∈ E ∧ P.Le u b ∧ Q.Compat t y
  have hP := P.P_mem
  have hv := trans Q.P_mem ht
  have hr : Definable1 M.carrier R := by unfold R; zfdef [definable_le P, def_compat Q]
  obtain ⟨u, hu, b, hb, y, hy, hby, hub, hty⟩ := generic_hit hg hr fun v hv ↦ by
    obtain ⟨r, hrg, hrv, hrp⟩ := hg.directed hv hp
    obtain ⟨s, hsg, hsr, hsa⟩ := hg.directed hrg ha
    obtain ⟨b, hb, y, hy, hby, ⟨w, -, hws, hwb⟩, hty⟩ :=
      h _ (hg.subset ha) _ ht hat _ (hg.subset hsg) (hsr.trans hrp) hsa
    exact ⟨_, hws.trans (hsr.trans hrv), _, hb, _, hy, hby, hwb, hty⟩
  exact ⟨_, hg.upward hu hb hub, _, hy, hby, hty⟩

/-- Product masters preserve the countable chain condition. -/
theorem JointMasters.keeps (h : JointMasters P Q) : Keeps P Q := by
  intro G hg A hA ha
  obtain ⟨τ, hτ, hn, rfl⟩ := hA
  let E := ZFSet.pairSep (fun p t ↦ ForcesMem P p (check P.one t) τ) P.P Q.P
  have he : E ∈ M.carrier :=
    pairSep_mem (definable2_positive P hτ) P.P_mem Q.P_mem
  have hv (t) (ht : t ∈ Q.P) : t ∈ val G τ ↔ ∃ a ∈ G, ZFSet.pair a t ∈ E := by
    have hh := truth_mem hg (check_mem P.one_mem (trans Q.P_mem ht)) hτ
      (isName_check P.one_mem_P t) hn
    rw [val_check hg.one_mem] at hh
    refine hh.trans (exists_congr fun a ↦ and_congr_right fun hag ↦ ?_)
    exact ⟨fun ha ↦ pair_mem_pairSep.mpr ⟨hg.subset hag, ht, ha⟩,
      fun he ↦ (pair_mem_pairSep.mp he).2.2⟩
  obtain ⟨p, hp, K, hk, hc, hh⟩ := h.cover hg he
  have hw : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  refine isCountableIn_of_subset (show val G τ ∈ (M.extend P hg).carrier from
    ⟨_, hτ, hn, rfl⟩) (hw hk) ?_ (count_later hw hc)
  intro t ht
  obtain ⟨a, hag, hat⟩ := (hv _ (ha.1 ht)).mp ht
  obtain ⟨b, hb, y, hy, hby, hty⟩ := hh.hit hg hp he hk hag (ha.1 ht) hat
  have hym := (hv _ (pair_mem_pairSep.mp hby).2.1).mpr ⟨_, hb, hby⟩
  have hty' : t = y := Classical.byContradiction fun hne ↦ ha.2 t ht y hym hne hty
  exact hty'.symm ▸ hy

end TopologyByExample.Forcing.CaptureMixed
