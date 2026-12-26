/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Preparation
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Permutation action on the symmetric preparation

An internal bijection `π` of `κ` acts on `symPrep V κ hκ` by relabelling assignment
domains in the first factor and the first coordinate of pairs in the second factor
`Add(ω₁, κ)`. Every generic pushes forward to a generic with the same extension
carrier, and conditions whose support is fixed pointwise by `π` do not change
membership.

Moreover, the generic `Add(ω₁, κ)` tokens yield an internal bijection from `κ` onto
a family of distinct subsets of `ω₁` which is equivariant under the action, so the
token-indexed pattern families remain literally equal after permuting unused slots.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal
open CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {D E F K X Y Z a b c d e f g h i j k p q r s t u v w x y z α β γ κ π : ZFSet.{u}}
  {G G' : Set ZFSet.{u}}

/-! ### Helper for double inverse of a bijection -/

/-- The inverse of the inverse of a bijection is itself. -/
theorem inv_inv {D E f : ZFSet.{u}} (h : Bij V D E f) : Bij.inv (Bij.inv f) = f := by
  ext z
  constructor
  · intro hz
    obtain ⟨a, -, b, -, rfl, hba⟩ := ZFSet.mem_pairSep.mp hz
    exact h.mem_inv.mp hba
  · intro hz
    obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (h.inj.1.1 hz)
    exact h.symm.mem_inv.mpr (h.mem_inv.mpr hz)

/-! ### Pair bijection on `κ × ω₁` -/

/-- Lift a bijection `π` on `κ` to the bijection `(x, γ) ↦ (π(x), γ)` on `κ × ω₁`. -/
def permPair (V : Set ZFSet.{u}) [TransitiveModel V] (κ π : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep
    (fun z w ↦ ∃ x ∈ κ, ∃ γ ∈ aleph1In V,
      ZFSet.pair x (fst w) ∈ π ∧ z = ZFSet.pair x γ ∧ w = ZFSet.pair (fst w) γ)
    (ZFSet.prod κ (aleph1In V)) (ZFSet.prod κ (aleph1In V))

/-- `permPair` belongs to `V`. -/
theorem permPair_mem (hκ : κ ∈ V) (hπ : π ∈ V) : permPair V κ π ∈ V := by
  have hp := prod_mem hκ aleph1In_mem
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hf : Definable2 V (fun y w ↦ y = fst w) :=
    definable_fst.reindex (fun | 0 => 1 | 1 => 0 | _ => 0)
  have hd : Definable2 V (fun z w ↦ ∃ x ∈ κ, ∃ γ ∈ aleph1In V,
      ∃ y ∈ V, y = fst w ∧ ZFSet.pair x y ∈ π ∧ z = ZFSet.pair x γ ∧ w = ZFSet.pair y γ) := by
    zfdef [hf]
  refine pairSep_mem (hd.of_iff fun ρ hρ ↦ ?_) hp hp
  constructor
  · rintro ⟨x, hx, γ, hγ, y, -, rfl, hxy, hz, hw⟩
    exact ⟨x, hx, γ, hγ, hxy, hz, hw⟩
  · rintro ⟨x, hx, γ, hγ, hxy, hz, hw⟩
    exact ⟨x, hx, γ, hγ, fst (ρ 1), fst_mem (hρ 1), rfl, hxy, hz, hw⟩

/-- Membership characterization of `permPair`. -/
theorem pair_mem_permPair :
    ZFSet.pair z w ∈ permPair V κ π ↔
      z ∈ ZFSet.prod κ (aleph1In V) ∧ w ∈ ZFSet.prod κ (aleph1In V) ∧
      ∃ x ∈ κ, ∃ γ ∈ aleph1In V,
        ZFSet.pair x (fst w) ∈ π ∧ z = ZFSet.pair x γ ∧ w = ZFSet.pair (fst w) γ :=
  Filling.pair_mem_pairSep

/-- `permPair` is a `Bij` from `κ × ω₁` to `κ × ω₁`. -/
theorem permPair_bij (hκ : κ ∈ V) (h : Bij V κ κ π) :
    Bij V (ZFSet.prod κ (aleph1In V)) (ZFSet.prod κ (aleph1In V)) (permPair V κ π) := by
  refine ⟨permPair_mem hκ h.mem, ?_, ?_⟩
  · refine ⟨⟨Filling.pairSep_subset, ?_⟩, ?_⟩
    · intro z hz
      obtain ⟨x, hx, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨y, hy, huniq⟩ := h.inj.1.2 x hx
      have hyκ := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hy)).2
      refine ⟨ZFSet.pair y γ, pair_mem_permPair.mpr ⟨hz, ZFSet.pair_mem_prod.mpr ⟨hyκ, hγ⟩,
        x, hx, γ, hγ, by rwa [fst_pair], rfl, by rw [fst_pair]⟩, fun w hw ↦ ?_⟩
      obtain ⟨-, -, x', _, γ', _, hp', hz', hw'⟩ := pair_mem_permPair.mp hw
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz'
      rw [hw', huniq _ hp']
    · intro z₁ _ z₂ _ w _ hw₁ hw₂
      obtain ⟨-, -, x₁, hx₁, γ₁, _, hp₁, hz₁', hw₁'⟩ := pair_mem_permPair.mp hw₁
      obtain ⟨-, -, x₂, hx₂, γ₂, _, hp₂, hz₂', hw₂'⟩ := pair_mem_permPair.mp hw₂
      have hy := ZFSet.pair_inj.mp (hw₁'.symm.trans hw₂')
      have hyκ := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hp₂)).2
      have hx := h.inj.2 x₁ hx₁ x₂ hx₂ (fst w) hyκ (hy.1 ▸ hp₁) hp₂
      rw [hz₁', hz₂', hx, hy.2]
  · intro w hw
    obtain ⟨y, hy, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp hw
    obtain ⟨x, hx, hxy⟩ := h.onto y hy
    refine ⟨ZFSet.pair x γ, ZFSet.pair_mem_prod.mpr ⟨hx, hγ⟩,
      pair_mem_permPair.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hγ⟩, hw, x, hx, γ, hγ,
        by rwa [fst_pair], rfl, by rw [fst_pair]⟩⟩

/-- The inverse of `permPair V κ π` is `permPair V κ (Bij.inv π)`. -/
theorem inv_permPair (hκ : κ ∈ V) {h : Bij V κ κ π} :
    Bij.inv (permPair V κ π) = permPair V κ (Bij.inv π) := by
  have hp := permPair_bij hκ h
  ext z
  constructor
  · intro hz
    obtain ⟨w, -, z', -, rfl, hwz⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨hz', hw, x, hx, γ, hγ, hxy, rfl, hw'⟩ := pair_mem_permPair.mp hwz
    have hyκ := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hxy)).2
    refine pair_mem_permPair.mpr ⟨hw, hz', fst w, hyκ, γ, hγ, ?_, hw', ?_⟩
    · rw [fst_pair]
      exact Filling.pair_mem_pairSep.mpr ⟨by rwa [h.ran_eq], by rwa [h.dom_eq], hxy⟩
    · rw [fst_pair]
  · intro hz
    obtain ⟨w, hw, z', hz', rfl, y, hy, γ, hγ, hpyx, hw', hz'_eq⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨-, -, hxy⟩ := ZFSet.mem_pairSep.mp hpyx
    have hfst_w : fst w = y := by rw [hw', fst_pair]
    refine Filling.pair_mem_pairSep.mpr ⟨by rwa [hp.ran_eq], by rwa [hp.dom_eq], ?_⟩
    exact pair_mem_permPair.mpr ⟨hz', hw, fst z',
      (ZFSet.pair_mem_prod.mp (hz'_eq ▸ hz')).1, γ, hγ,
      by rw [hfst_w]; exact h.mem_inv.mp hpyx, hz'_eq, by rw [hfst_w, hw']⟩

/-! ### Action on `symPrep` -/

/-- Action of a bijection `π` on the first factor `prep hκ false`. -/
def actPrep (π a : ZFSet.{u}) : ZFSet.{u} := Bij.relabelSet π a

/-- Action of a bijection `π` on the second factor `Add(ω₁, κ)`. -/
def actTok (V : Set ZFSet.{u}) [TransitiveModel V] (κ π q : ZFSet.{u}) : ZFSet.{u} :=
  Bij.relabel (permPair V κ π) q

/-- Action of a bijection `π` on `symPrep V κ hκ`. -/
def actSym (V : Set ZFSet.{u}) [TransitiveModel V] (κ π r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (actPrep π (fst r)) (actTok V κ π (snd r))

/-- `actPrep` preserves membership in `prep hκ false`. -/
theorem actPrep_mem {hκ : κ ∈ V} (h : Bij V κ κ π) (ha : a ∈ (prep hκ false).P) :
    actPrep π a ∈ (prep hκ false).P := by
  obtain ⟨ham, has, hac, hcoh⟩ := mem_prep.mp ha
  have hrm : actPrep π a ∈ V := Bij.relabelSet_mem h ham
  refine mem_prep.mpr ⟨hrm, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp ht
    exact h.relabel_assignment (has hs)
  · exact SouslinPair.countable_of_relation hrm ham hac
      (R := fun t s ↦ t = Bij.relabel π s)
      (h.definable_relabel.reindex (fun | 0 => 1 | 1 => 0 | _ => 0) |>.of_iff fun _ _ ↦ Iff.rfl)
      (fun _ ht ↦ Bij.mem_relabelSet.mp ht |> fun ⟨s, hs, he⟩ ↦ ⟨s, hs, he.symm⟩)
      (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂.symm)
  · intro t₁ ht₁ t₂ ht₂
    obtain ⟨s₁, hs₁, rfl⟩ := Bij.mem_relabelSet.mp ht₁
    obtain ⟨s₂, hs₂, rfl⟩ := Bij.mem_relabelSet.mp ht₂
    exact h.relabel_coherent (hcoh s₁ hs₁ s₂ hs₂)

/-- `actPrep` is involutive with `Bij.inv π` on `prep hκ false`. -/
theorem actPrep_inv {hκ : κ ∈ V} (h : Bij V κ κ π) (ha : a ∈ (prep hκ false).P) :
    actPrep (Bij.inv π) (actPrep π a) = a := by
  ext s
  constructor
  · intro hs
    obtain ⟨t, ht, rfl⟩ := Bij.mem_relabelSet.mp hs
    obtain ⟨s', hs', rfl⟩ := Bij.mem_relabelSet.mp ht
    have hss := (mem_assignments hκ).mp ((mem_prep.mp ha).2.1 hs')
    have he := h.relabel_inv_relabel (s := s') (fun x hx ↦
        (ZFSet.pair_mem_prod.mp (hss.2.1 (pair_apply_mem hss.2.2.1 hx))).1)
      (fun z hz ↦ hss.2.2.1.1 z hz)
    rwa [he]
  · intro hs
    have hss := (mem_assignments hκ).mp ((mem_prep.mp ha).2.1 hs)
    have he := h.relabel_inv_relabel (s := s) (fun x hx ↦
        (ZFSet.pair_mem_prod.mp (hss.2.1 (pair_apply_mem hss.2.2.1 hx))).1)
      (fun z hz ↦ hss.2.2.1.1 z hz)
    exact Bij.mem_relabelSet.mpr ⟨Bij.relabel π s, Bij.mem_relabelSet.mpr ⟨s, hs, rfl⟩, he⟩

/-- `actPrep` preserves monotonicity of `prep`. -/
theorem actPrep_le {hκ : κ ∈ V} (h : Bij V κ κ π) (hle : (prep hκ false).Le a b) :
    (prep hκ false).Le (actPrep π a) (actPrep π b) := by
  obtain ⟨ha, hb, hsub⟩ := prep_le.mp hle
  exact prep_le.mpr ⟨actPrep_mem h ha, actPrep_mem h hb, fun _ ht ↦ by
    obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp ht
    exact Bij.mem_relabelSet.mpr ⟨s, hsub hs, rfl⟩⟩

/-- `actTok` preserves membership in `tokPoset V κ hκ`. -/
theorem actTok_mem {hκ : κ ∈ V} (h : Bij V κ κ π) (hq : q ∈ (tokPoset V κ hκ).P) :
    actTok V κ π q ∈ (tokPoset V κ hκ).P := by
  have hp := permPair_bij hκ h
  obtain ⟨hqm, hqsub, hqfn, hqcnt⟩ := (mem_addOmega1Poset_P hκ).mp hq
  refine (mem_addOmega1Poset_P hκ).mpr ⟨hp.relabel_mem hqm, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨x, w, v, hxw, hxv, hez⟩ := hp.mem_relabel.mp hz
    rw [hez]
    exact ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp (hp.inj.1.1 hxw)).2,
       (ZFSet.pair_mem_prod.mp (hqsub hxv)).2⟩
  · constructor
    · intro z hz
      obtain ⟨_, w, v, -, -, hez⟩ := hp.mem_relabel.mp hz
      exact ⟨w, v, hez⟩
    · intro w v₁ v₂ h₁ h₂
      obtain ⟨x₁, hx₁, hv₁⟩ := hp.pair_mem_relabel.mp h₁
      obtain ⟨x₂, hx₂, hv₂⟩ := hp.pair_mem_relabel.mp h₂
      have he := hp.inj.2 x₁ (ZFSet.pair_mem_prod.mp (hp.inj.1.1 hx₁)).1
        x₂ (ZFSet.pair_mem_prod.mp (hp.inj.1.1 hx₂)).1 w
        (ZFSet.pair_mem_prod.mp (hp.inj.1.1 hx₁)).2 hx₁ hx₂
      rw [he] at hv₁
      exact hqfn.2 x₂ v₁ v₂ hv₁ hv₂
  · have hpm := hp.mem
    refine SouslinPair.countable_of_relation (dom_mem (hp.relabel_mem hqm)) (dom_mem hqm) hqcnt
      (R := fun y x ↦ ZFSet.pair x y ∈ permPair V κ π)
      (by zfdef)
      (fun y hy ↦ by
        obtain ⟨v, hv⟩ := mem_dom.mp hy
        obtain ⟨x, hx, hxv⟩ := hp.pair_mem_relabel.mp hv
        exact ⟨x, mem_dom.mpr ⟨v, hxv⟩, hx⟩)
      (fun y₁ _ y₂ _ x _ h₁ h₂ ↦
        (hp.inj.1.2 x (ZFSet.pair_mem_prod.mp (hp.inj.1.1 h₁)).1).choose_spec.2 y₁ h₁ |>.trans
          ((hp.inj.1.2 x (ZFSet.pair_mem_prod.mp (hp.inj.1.1 h₁)).1).choose_spec.2 y₂ h₂).symm)

/-- `actTok` is involutive with `Bij.inv π` on `tokPoset V κ hκ`. -/
theorem actTok_inv {hκ : κ ∈ V} (h : Bij V κ κ π) (hq : q ∈ (tokPoset V κ hκ).P) :
    actTok V κ (Bij.inv π) (actTok V κ π q) = q := by
  have hp := permPair_bij hκ h
  obtain ⟨-, hqsub, hqfn, -⟩ := (mem_addOmega1Poset_P hκ).mp hq
  unfold actTok
  rw [← inv_permPair hκ (h := h)]
  exact hp.relabel_inv_relabel (fun x hx ↦ by
    obtain ⟨v, hv⟩ := mem_dom.mp hx
    exact (ZFSet.pair_mem_prod.mp (hqsub hv)).1) hqfn.1

/-- `actTok` preserves monotonicity of `tokPoset V κ hκ`. -/
theorem actTok_le {hκ : κ ∈ V} (h : Bij V κ κ π) (hle : (tokPoset V κ hκ).Le p q) :
    (tokPoset V κ hκ).Le (actTok V κ π p) (actTok V κ π q) := by
  obtain ⟨hp, hq, hsub⟩ := (addOmega1Poset_le_iff hκ).mp hle
  exact (addOmega1Poset_le_iff hκ).mpr
    ⟨actTok_mem h hp, actTok_mem h hq, (permPair_bij hκ h).relabel_mono hsub⟩

/-- `actSym` preserves membership in `symPrep V κ hκ`. -/
theorem actSym_mem {hκ : κ ∈ V} (h : Bij V κ κ π) (hr : r ∈ (symPrep V κ hκ).P) :
    actSym V κ π r ∈ (symPrep V κ hκ).P := by
  obtain ⟨a, ha, q, hq, rfl⟩ := ZFSet.mem_prod.mp hr
  rw [actSym, fst_pair, snd_pair]
  exact ZFSet.pair_mem_prod.mpr ⟨actPrep_mem h ha, actTok_mem h hq⟩

/-- `actSym` is involutive with `Bij.inv π` on `symPrep V κ hκ`. -/
theorem actSym_inv {hκ : κ ∈ V} (h : Bij V κ κ π) (hr : r ∈ (symPrep V κ hκ).P) :
    actSym V κ (Bij.inv π) (actSym V κ π r) = r := by
  obtain ⟨a, ha, q, hq, rfl⟩ := ZFSet.mem_prod.mp hr
  simp only [actSym, fst_pair, snd_pair, actPrep_inv h ha, actTok_inv h hq]

/-- `actSym` preserves order in `symPrep V κ hκ`. -/
theorem actSym_le {hκ : κ ∈ V} (h : Bij V κ κ π) (hle : (symPrep V κ hκ).Le p q) :
    (symPrep V κ hκ).Le (actSym V κ π p) (actSym V κ π q) := by
  obtain ⟨a₁, ha₁, q₁, hq₁, rfl⟩ := ZFSet.mem_prod.mp hle.mem_left
  obtain ⟨a₂, ha₂, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp hle.mem_right
  obtain ⟨h1, h2⟩ := prodPoset_le_iff.mp hle
  simp only [actSym, fst_pair, snd_pair]
  exact prodPoset_le_iff.mpr ⟨actPrep_le h h1, actTok_le h h2⟩

/-- `actSym` preserves order in both directions. -/
theorem actSym_le_iff {hκ : κ ∈ V} (h : Bij V κ κ π)
    (hp : p ∈ (symPrep V κ hκ).P) (hq : q ∈ (symPrep V κ hκ).P) :
    (symPrep V κ hκ).Le (actSym V κ π p) (actSym V κ π q) ↔ (symPrep V κ hκ).Le p q := by
  refine ⟨fun hle ↦ ?_, actSym_le h⟩
  have := actSym_le h.symm hle
  rwa [actSym_inv h hp, actSym_inv h hq] at this

/-- `actSym` is definable in `V`. -/
theorem definable_actSym (hκ : κ ∈ V) (h : Bij V κ κ π) :
    Definable2 V (fun r s ↦ s = actSym V κ π r) := by
  have hp := permPair_bij hκ h
  have hdef_prep : Definable2 V (fun a b ↦ b = actPrep π a) := by
    have hd : Definable2 V (fun a b ↦ ∀ t ∈ V, t ∈ b ↔ ∃ s ∈ a, t = Bij.relabel π s) := by
      zfdef [h.definable_relabel]
    refine hd.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = actPrep π (ρ 0)
    constructor
    · intro heq; ext t
      by_cases ht : t ∈ V
      · rw [heq t ht, actPrep, Bij.mem_relabelSet]
        exact exists_congr fun s ↦ and_congr_right fun _ ↦ eq_comm
      · exact ⟨fun h' ↦ (ht (TransitiveModel.trans (hρ 1) h')).elim,
          fun h' ↦ (ht (TransitiveModel.trans (Bij.relabelSet_mem h (hρ 0)) h')).elim⟩
    · intro heq t _; rw [heq, actPrep, Bij.mem_relabelSet]
      exact exists_congr fun s ↦ and_congr_right fun _ ↦ eq_comm
  have hd : Definable2 V (fun r s ↦ ∃ a ∈ V, a = fst r ∧ ∃ q ∈ V, q = snd r ∧
      ∃ a' ∈ V, a' = actPrep π a ∧ ∃ q' ∈ V, q' = Bij.relabel (permPair V κ π) q ∧
      s = ZFSet.pair a' q') := by
    zfdef [definable_fst (V := V), definable_snd (V := V), hdef_prep, hp.definable_relabel]
  refine hd.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = actSym V κ π (ρ 0)
  constructor
  · rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, hs⟩
    exact hs
  · intro hs
    exact ⟨fst (ρ 0), fst_mem (hρ 0), rfl, snd (ρ 0), snd_mem (hρ 0), rfl,
      actPrep π (fst (ρ 0)), Bij.relabelSet_mem h (fst_mem (hρ 0)), rfl,
      Bij.relabel (permPair V κ π) (snd (ρ 0)), hp.relabel_mem (snd_mem (hρ 0)), rfl, hs⟩

/-- Pushing a `symPrep`-generic forward along an internal bijection `π : κ ↔ κ`
gives another `symPrep`-generic with the exact same extension carrier. -/
theorem actSym_generic {hκ : κ ∈ M.carrier} (h : Bij M.carrier κ κ π)
    (hG : IsGeneric (symPrep M.carrier κ hκ) G) :
    ∃ hG' : IsGeneric (symPrep M.carrier κ hκ) (actSym M.carrier κ π '' G),
      (M.extend _ hG').carrier = (M.extend _ hG).carrier := by
  let P := symPrep M.carrier κ hκ
  let G' := actSym M.carrier κ π '' G
  have hdef := definable_actSym hκ h
  have hG' : IsGeneric P G' := by
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · rintro _ ⟨r, hr, rfl⟩; exact actSym_mem h (hG.subset hr)
    · refine ⟨P.one, hG.one_mem, ?_⟩
      change actSym M.carrier κ π (ZFSet.pair ∅ ∅) = ZFSet.pair ∅ ∅
      rw [actSym, fst_pair, snd_pair]
      have h1 : actPrep π ∅ = ∅ := by ext t; simp [actPrep, Bij.mem_relabelSet]
      have h2 : actTok M.carrier κ π ∅ = ∅ := (permPair_bij hκ h).relabel_empty
      rw [h1, h2]
    · rintro _ s ⟨r, hr, rfl⟩ hs hle
      refine ⟨actSym M.carrier κ (Bij.inv π) s, hG.upward hr (actSym_mem h.symm hs) ?_, ?_⟩
      · have := actSym_le h.symm hle
        rwa [actSym_inv h (hG.subset hr)] at this
      · have he := actSym_inv h.symm hs
        rwa [inv_inv h] at he
    · rintro _ _ ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
      exact ⟨actSym M.carrier κ π r, ⟨r, hr, rfl⟩, actSym_le h hrp, actSym_le h hrq⟩
    · intro D hD hdense
      let D' := ZFSet.sep (fun p ↦ actSym M.carrier κ π p ∈ D) P.P
      have hD'm : D' ∈ M.carrier := by
        have hp : Definable1 M.carrier (fun p ↦ ∃ q ∈ D, q = actSym M.carrier κ π p) := by
          zfdef [hdef]
        have heq : D' = ZFSet.sep (fun p ↦ ∃ q ∈ D, q = actSym M.carrier κ π p) P.P := by
          ext p; rw [ZFSet.mem_sep, ZFSet.mem_sep]
          exact and_congr_right fun _ ↦
            ⟨fun h ↦ ⟨_, h, rfl⟩, fun ⟨_, hq, he⟩ ↦ he ▸ hq⟩
        rw [heq]
        exact sep_mem_of_definable hp P.P_mem
      have hD'd : P.IsDense D' := fun p hp ↦ by
        obtain ⟨q, hqD, hqp⟩ := hdense (actSym M.carrier κ π p) (actSym_mem h hp)
        have hqP := hqp.mem_left
        refine ⟨actSym M.carrier κ (Bij.inv π) q,
          ZFSet.mem_sep.mpr ⟨actSym_mem h.symm hqP, ?_⟩, ?_⟩
        · have he := actSym_inv h.symm hqP
          rw [inv_inv h] at he
          rwa [he]
        · have := actSym_le h.symm hqp
          rwa [actSym_inv h hp] at this
      obtain ⟨r, hrG, hrD'⟩ := hG.meets_dense D' hD'm hD'd
      exact ⟨actSym M.carrier κ π r, ⟨r, hrG, rfl⟩, (ZFSet.mem_sep.mp hrD').2⟩
  -- Extension carriers agree because the generic sets are definable from each other in `M`.
  have hsub_ext {H₁ H₂ : Set ZFSet.{u}} {σ : ZFSet.{u}}
      (h₁ : IsGeneric P H₁) (h₂ : IsGeneric P H₂)
      (hb : Bij M.carrier κ κ σ)
      (hH : H₁ = actSym M.carrier κ σ '' H₂) :
      (M.extend P h₁).carrier ⊆ (M.extend P h₂).carrier := by
    let W := (M.extend P h₂).carrier
    have hW : TransitiveModel W := (M.extend P h₂).model
    have hMW : M.carrier ⊆ W := subset_genericExtension P h₂.one_mem
    have hG₂_mem : genericSet P H₂ ∈ W := genericSet_mem_genericExtension P h₂.toIsFilter
    have hpp_bij : Bij W (ZFSet.prod κ (aleph1In M.carrier)) (ZFSet.prod κ (aleph1In M.carrier))
        (permPair M.carrier κ σ) :=
      ⟨hMW (permPair_bij hκ hb).mem, (permPair_bij hκ hb).inj, (permPair_bij hκ hb).onto⟩
    have hb_W : Bij W κ κ σ := ⟨hMW hb.mem, hb.inj, hb.onto⟩
    have hdef_prep : Definable2 W (fun a b ↦ b = actPrep σ a) := by
      have hd : Definable2 W (fun a b ↦ ∀ t ∈ W, t ∈ b ↔ ∃ s ∈ a, t = Bij.relabel σ s) := by
        zfdef [hb_W.definable_relabel]
      refine hd.of_iff fun ρ hρ ↦ ?_
      change _ ↔ ρ 1 = actPrep σ (ρ 0)
      constructor
      · intro heq; ext t
        by_cases ht : t ∈ W
        · rw [heq t ht, actPrep, Bij.mem_relabelSet]
          exact exists_congr fun s ↦ and_congr_right fun _ ↦ eq_comm
        · exact ⟨fun h' ↦ (ht (TransitiveModel.trans (hρ 1) h')).elim,
            fun h' ↦ (ht (TransitiveModel.trans (Bij.relabelSet_mem hb_W (hρ 0)) h')).elim⟩
      · intro heq t _; rw [heq, actPrep, Bij.mem_relabelSet]
        exact exists_congr fun s ↦ and_congr_right fun _ ↦ eq_comm
    have hdef_act : Definable2 W (fun r s ↦ s = actSym M.carrier κ σ r) := by
      have hd : Definable2 W (fun r s ↦ ∃ a ∈ W, a = fst r ∧ ∃ q ∈ W, q = snd r ∧
          ∃ a' ∈ W, a' = actPrep σ a ∧ ∃ q' ∈ W, q' = Bij.relabel (permPair M.carrier κ σ) q ∧
          s = ZFSet.pair a' q') := by
        zfdef [definable_fst (V := W), definable_snd (V := W), hdef_prep,
          hpp_bij.definable_relabel]
      refine hd.of_iff fun ρ hρ ↦ ?_
      change _ ↔ ρ 1 = actSym M.carrier κ σ (ρ 0)
      constructor
      · rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, hs⟩
        exact hs
      · intro hs
        exact ⟨fst (ρ 0), fst_mem (hρ 0), rfl, snd (ρ 0), snd_mem (hρ 0), rfl,
          actPrep σ (fst (ρ 0)), Bij.relabelSet_mem hb_W (fst_mem (hρ 0)), rfl,
          Bij.relabel (permPair M.carrier κ σ) (snd (ρ 0)),
          hpp_bij.relabel_mem (snd_mem (hρ 0)), rfl, hs⟩
    have hdef_img : Definable1 W (fun q ↦ ∃ p ∈ genericSet P H₂, q = actSym M.carrier κ σ p) := by
      zfdef [hdef_act]
    have hG₁_mem : genericSet P H₁ ∈ W := by
      have heq : genericSet P H₁ =
          ZFSet.sep (fun q ↦ ∃ p ∈ genericSet P H₂, q = actSym M.carrier κ σ p) P.P := by
        ext q
        rw [ZFSet.mem_sep, mem_genericSet h₁.subset, hH]
        constructor
        · rintro ⟨p, hp, rfl⟩
          exact ⟨actSym_mem hb (h₂.subset hp), p, (mem_genericSet h₂.subset).mpr hp, rfl⟩
        · rintro ⟨-, p, hp, rfl⟩
          exact ⟨p, (mem_genericSet h₂.subset).mp hp, rfl⟩
      rw [heq]
      exact sep_mem_of_definable hdef_img (hMW P.P_mem)
    exact genericExtension_subset_of_mem P h₁.subset hMW hG₁_mem
  refine ⟨hG', Set.Subset.antisymm (hsub_ext hG' hG h rfl) ?_⟩
  have hinv_eq : G = actSym M.carrier κ (Bij.inv π) '' G' := by
    ext r
    constructor
    · intro hr
      exact ⟨actSym M.carrier κ π r, ⟨r, hr, rfl⟩, actSym_inv h (hG.subset hr)⟩
    · rintro ⟨_, ⟨s, hs, rfl⟩, rfl⟩
      rwa [actSym_inv h (hG.subset hs)]
  exact hsub_ext hG hG' h.symm hinv_eq

/-! ### Fixing conditions with support in `a` -/

/-- If `π` fixes every element of `a` and `symSupport r ⊆ a`, then `actSym V κ π r = r`. -/
theorem actSym_fix {hκ : κ ∈ V} (h : Bij V κ κ π)
    (hfix : ∀ α ∈ a, ZFSet.pair α α ∈ π)
    (hr : r ∈ (symPrep V κ hκ).P) (hsub : symSupport r ⊆ a) :
    actSym V κ π r = r := by
  obtain ⟨s₀, hs₀, q, hq, rfl⟩ := ZFSet.mem_prod.mp hr
  rw [actSym, fst_pair, snd_pair]
  have hs_eq : actPrep π s₀ = s₀ := by
    ext t
    rw [actPrep, Bij.mem_relabelSet]
    have hre (t' : ZFSet.{u}) (ht' : t' ∈ s₀) : Bij.relabel π t' = t' := by
      have ha' := (mem_assignments hκ).mp ((mem_prep.mp hs₀).2.1 ht')
      ext z
      constructor
      · intro hz
        obtain ⟨_, y, v, -, -, rfl⟩ := h.mem_relabel.mp hz
        obtain ⟨x, hpx, hxv⟩ := h.pair_mem_relabel.mp hz
        have hxa : x ∈ a := hsub (mem_symSupport.mpr (.inl (by
          rw [fst_pair]
          exact mem_support.mpr ⟨t', ht', mem_dom.mpr ⟨v, hxv⟩⟩)))
        have he := (h.inj.1.2 x (ZFSet.pair_mem_prod.mp (h.inj.1.1 hpx)).1).choose_spec.2
        have hxy : y = x := (he y hpx).trans (he x (hfix x hxa)).symm
        rwa [hxy]
      · intro hz
        obtain ⟨x, v, rfl⟩ := ha'.2.2.1.1 z hz
        have hxa : x ∈ a := hsub (mem_symSupport.mpr (.inl (by
          rw [fst_pair]
          exact mem_support.mpr ⟨t', ht', mem_dom.mpr ⟨v, hz⟩⟩)))
        exact h.pair_mem_relabel.mpr ⟨x, hfix x hxa, hz⟩
    constructor
    · rintro ⟨t', ht', rfl⟩; rwa [hre t' ht']
    · intro ht; exact ⟨t, ht, hre t ht⟩
  have hq_eq : actTok V κ π q = q := by
    have hp := permPair_bij hκ h
    obtain ⟨-, hqsub, hqfn, -⟩ := (mem_addOmega1Poset_P hκ).mp hq
    ext z
    constructor
    · intro hz
      obtain ⟨_, w, v, -, -, rfl⟩ := hp.mem_relabel.mp hz
      obtain ⟨u, hpu, huv⟩ := hp.pair_mem_relabel.mp hz
      obtain ⟨-, -, x, hxκ, γ, hγ, hxy, rfl, hw'⟩ := pair_mem_permPair.mp hpu
      have hxa : x ∈ a := hsub (mem_symSupport.mpr (.inr
        ⟨ZFSet.pair x γ, by rw [snd_pair]; exact mem_dom.mpr ⟨v, huv⟩, fst_pair x γ⟩))
      have he := (h.inj.1.2 x hxκ).choose_spec.2
      have hxy' : fst w = x := (he (fst w) hxy).trans (he x (hfix x hxa)).symm
      rw [hw', hxy']
      exact huv
    · intro hz
      obtain ⟨w, v, rfl⟩ := hqfn.1 z hz
      obtain ⟨x, hxκ, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hqsub hz)).1
      have hxa : x ∈ a := hsub (mem_symSupport.mpr (.inr
        ⟨ZFSet.pair x γ, by rw [snd_pair]; exact mem_dom.mpr ⟨v, hz⟩, fst_pair x γ⟩))
      exact hp.pair_mem_relabel.mpr ⟨ZFSet.pair x γ,
        pair_mem_permPair.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxκ, hγ⟩,
          ZFSet.pair_mem_prod.mpr ⟨hxκ, hγ⟩, x, hxκ, γ, hγ,
          by rw [fst_pair]; exact hfix x hxa, rfl, by rw [fst_pair]⟩, hz⟩
  rw [hs_eq, hq_eq]

end TopologyByExample.Forcing.CaptureSymmetry
