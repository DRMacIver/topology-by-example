/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Transport
public import TopologyByExample.Forcing.Capture.Mixed.Joint.Cuts
public import TopologyByExample.Forcing.Capture.Mixed.Joint.Decompose
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Guides
public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Small
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Size
public import TopologyByExample.Forcing.Capture.Frame.Patterns.NoNew

/-!
# The guided horizontal chain

At each cut `i ≤ κ`, the horizontal forcing is the normalized product
of the prediction iteration `P_i` (whose guides live on the even slots
below `i`) and the discrete pattern order on the odd slots below `i`.
The remaining pattern order `pat i` is the token-relabelled pattern order
on the complement `κ \ (evenSet i ∪ oddSet i)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureHorizontal

open TransitiveModel CapturePatterns CaptureIteration CaptureCuts CaptureJoint
open CaptureMixed CaptureMarks CaptureStages

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}}
variable {B E F T f i j k p q r s t u v x y z κ : ZFSet.{u}}
variable {G : Set ZFSet.{u}}

/-- The internal graph of `evenIdx` on an ordinal `κ`. -/
def evenBijGraph (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun α z ↦ z = evenIdx α) κ (evenSet κ)

/-- `evenIdx` gives an internal bijection `κ ↔ evenSet κ`. -/
theorem evenBij (hκ : κ ∈ V) (ho : ZFSet.IsOrdinal κ) :
    Bij V κ (evenSet κ) (evenBijGraph κ) where
  mem := pairSep_mem definable_evenIdx hκ (evenSet_mem hκ)
  inj := by
    refine ⟨⟨Filling.pairSep_subset, fun α hα ↦ ?_⟩, fun a ha b hb z _ h₁ h₂ ↦ ?_⟩
    · exact ⟨evenIdx α, Filling.pair_mem_pairSep.mpr
        ⟨hα, mem_evenSet.mpr ⟨α, hα, rfl⟩, rfl⟩, fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩
    · exact evenIdx_inj (ho.mem ha) (ho.mem hb)
        ((Filling.pair_mem_pairSep.mp h₁).2.2.symm.trans (Filling.pair_mem_pairSep.mp h₂).2.2)
  onto := by
    intro y hy
    obtain ⟨α, hα, rfl⟩ := mem_evenSet.mp hy
    exact ⟨α, hα, Filling.pair_mem_pairSep.mpr ⟨hα, hy, rfl⟩⟩

/-- Image of a subset `A ⊆ κ` under `evenBijGraph κ` equals `evenSet A`. -/
theorem img_evenBij (hκ : κ ∈ V) (ho : ZFSet.IsOrdinal κ) {A : ZFSet.{u}} (hA : A ⊆ κ) :
    Bij.img (evenBijGraph κ) A = evenSet A := by
  ext y
  rw [(evenBij hκ ho).mem_img, mem_evenSet]
  constructor
  · rintro ⟨α, hα, hy⟩
    exact ⟨α, hα, (Filling.pair_mem_pairSep.mp hy).2.2.symm⟩
  · rintro ⟨α, hα, rfl⟩
    exact ⟨α, hα, Filling.pair_mem_pairSep.mpr ⟨hA hα, mem_evenSet.mpr ⟨α, hA hα, rfl⟩, rfl⟩⟩

/-- The set of coordinates used up to cut `i`: `evenSet i ∪ oddSet i`. -/
def usedSet (i : ZFSet.{u}) : ZFSet.{u} := evenSet i ∪ oddSet i

/-- The remaining coordinates strictly outside `usedSet i`. -/
def tailSet (κ i : ZFSet.{u}) : ZFSet.{u} := κ \ usedSet i

/-- `usedSet` preserves membership. -/
theorem usedSet_mem (hi : i ∈ V) : usedSet i ∈ V :=
  union_mem (evenSet_mem hi) (oddSet_mem hi)

/-- `tailSet` preserves membership. -/
theorem tailSet_mem (hκ : κ ∈ V) (hi : i ∈ V) : tailSet κ i ∈ V :=
  sdiff_mem hκ (usedSet_mem hi)

/-- `usedSet` is monotone. -/
theorem usedSet_mono (h : i ⊆ j) : usedSet i ⊆ usedSet j := fun _ hx ↦
  (ZFSet.mem_union.mp hx).elim
    (fun h' ↦ ZFSet.mem_union.mpr (.inl (evenSet_mono h h')))
    (fun h' ↦ ZFSet.mem_union.mpr (.inr (oddSet_mono h h')))

/-- `usedSet i ⊆ κ` for any `i ⊆ κ` when `κ` is a limit ordinal. -/
theorem usedSet_sub (hl : IsLimitOrdinal κ) (hi : i ⊆ κ) : usedSet i ⊆ κ := fun _ hx ↦ by
  rw [← evenSet_union_oddSet hl]
  exact usedSet_mono hi hx

/-- At a limit ordinal `a`, `usedSet a = a`. -/
theorem usedSet_limit {a : ZFSet.{u}} (hl : IsLimitOrdinal a) : usedSet a = a :=
  evenSet_union_oddSet hl

/-- `OrderMatch` between pattern posets induced by a ground bijection `f` reflects compatibility
in any larger universe `W`. -/
theorem relabel_reflects_lift {D A : ZFSet.{u}} {f : ZFSet.{u}} (hf : Bij V D E f)
    (H : System V D B false) (hA : A ∈ V) (hAD : A ⊆ D) (hVW : V ⊆ W) :
    ReflectsCompat (((hf.map_system H).poset (Bij.img_mem hf.mem hA)).lift hVW)
      ((H.poset hA).lift hVW) (fun t s ↦ s = Bij.relabel (Bij.inv f) t) := by
  have e := (hf.map_orderMatch H hA hAD).symm
  have hbijW : Bij W E D (Bij.inv f) :=
    ⟨hVW hf.symm.mem, hf.symm.inj, hf.symm.onto⟩
  refine ⟨hbijW.definable_relabel, fun t ht ↦ ?_,
    fun t₁ t₂ s₁ s₂ ht₁ ht₂ hs₁ hs₂ hc ↦ ?_⟩
  · obtain ⟨s, ⟨hs, he⟩, -⟩ := e.forward t ht
    refine ⟨s, hs, ?_⟩
    subst he
    exact (hf.relabel_inv_relabel (H.dom_subset (System.mem_poset.mp hs).1)
      (fun z hz ↦ (H.function (System.mem_poset.mp hs).1).1 z hz)).symm
  · obtain ⟨s₁', ⟨hs₁', he₁⟩, -⟩ := e.forward t₁ ht₁
    obtain ⟨s₂', ⟨hs₂', he₂⟩, -⟩ := e.forward t₂ ht₂
    have he₁' : s₁' = s₁ := by
      rw [hs₁, he₁]
      exact (hf.relabel_inv_relabel (H.dom_subset (System.mem_poset.mp hs₁').1)
        (fun z hz ↦ (H.function (System.mem_poset.mp hs₁').1).1 z hz)).symm
    have he₂' : s₂' = s₂ := by
      rw [hs₂, he₂]
      exact (hf.relabel_inv_relabel (H.dom_subset (System.mem_poset.mp hs₂').1)
        (fun z hz ↦ (H.function (System.mem_poset.mp hs₂').1).1 z hz)).symm
    obtain ⟨r, hr, h₁, h₂⟩ := hc
    obtain ⟨u, ⟨hu, huR⟩, -⟩ := e.backward r hr
    exact ⟨u, hu, (e.order u hu t₁ ht₁ r hr s₁' hs₁' huR he₁).mpr (he₁'.symm ▸ h₁),
      (e.order u hu t₂ ht₂ r hr s₂' hs₂' huR he₂).mpr (he₂'.symm ▸ h₂)⟩

/-- Apply `ReflectsCompat` to both factors of a product poset. -/
theorem reflect_prod_both {P₁ P₂ Q₁ Q₂ : ForcingPoset V}
    {R₁ R₂ : ZFSet.{u} → ZFSet.{u} → Prop}
    (h₁ : ReflectsCompat P₁ Q₁ R₁) (h₂ : ReflectsCompat P₂ Q₂ R₂)
    (hc : HasCCC V (prodPoset Q₁ Q₂)) : HasCCC V (prodPoset P₁ P₂) :=
  (h₁.prod P₂).ccc (CoherentTree.prod_hasCCC_comm
    ((h₂.prod Q₁).ccc (CoherentTree.prod_hasCCC_comm hc)))

/-- Data specifying a guided horizontal chain from a prediction iteration
and a token-indexed pattern system on `κ`. -/
structure ChainData (M : CTM.{u}) where
  /-- The length ordinal (a limit ordinal, typically `ω₂`). -/
  κ : ZFSet.{u}
  /-- `κ` belongs to `M`. -/
  κ_mem : κ ∈ M.carrier
  /-- `κ` is a limit ordinal. -/
  κ_limit : IsLimitOrdinal κ
  /-- Anchors of the full coherent system on `κ`. -/
  B : ZFSet.{u}
  /-- Full coherent pattern system on `κ`. -/
  S : System M.carrier κ B false
  /-- Full pattern order is ccc. -/
  S_ccc : HasCCC M.carrier (S.poset κ_mem)
  /-- Prediction plan indexed by `κ`. -/
  C : Plan M.carrier false
  /-- The plan's length equals `κ`. -/
  C_len : C.κ = κ
  /-- Anchors of `C` are the `evenSet`-restrictions of `B` pulled back along `evenBijGraph κ`. -/
  C_B : C.B = Bij.relabelSet (Bij.inv (evenBijGraph κ))
    (CaptureHorizontal.restrictFamily B (evenSet κ))
  /-- Comparison book for the iteration. -/
  f : ZFSet.{u}
  /-- The complete iteration through `κ`. -/
  I : C.Iter f κ
  /-- Token target set. -/
  tokSet : ZFSet.{u}
  /-- Internal token bijection `κ ↔ tokSet`. -/
  tok : ZFSet.{u}
  /-- Token bijection proof. -/
  tok_bij : Bij M.carrier κ tokSet tok

namespace ChainData

variable (d : ChainData M)

/-- The index ordinal `δ = κ + 1`. -/
abbrev δ : ZFSet.{u} := insert d.κ d.κ

/-- `d.δ` belongs to `M`. -/
theorem δ_mem : d.δ ∈ M.carrier := insert_mem d.κ_mem d.κ_mem

/-- `d.δ` is an ordinal. -/
theorem δ_ord : d.δ.IsOrdinal := ZFSet.isOrdinal_succ d.κ_limit.1

/-- Any `i ∈ d.δ` is a subset of `d.κ`. -/
theorem sub_κ {i : ZFSet.{u}} (hi : i ∈ d.δ) : i ⊆ d.κ := by
  rcases ZFSet.mem_insert_iff.mp hi with rfl | h
  · exact fun _ hx ↦ hx
  · exact d.κ_limit.1.isTransitive i h

/-- The real iteration cut at `i ∈ d.δ`. -/
theorem realIter {i : ZFSet.{u}} (hi : i ∈ d.δ) : d.C.Iter d.f i :=
  d.I.initial (TransitiveModel.trans d.δ_mem hi) (d.δ_ord.mem hi) (d.sub_κ hi)

/-- The discrete pattern order at cut `i ∈ d.δ`. -/
def discPoset {i : ZFSet.{u}} (hi : i ∈ d.δ) : ForcingPoset M.carrier :=
  d.S.poset (oddSet_mem (TransitiveModel.trans d.δ_mem hi))

/-- The horizontal product forcing at cut `i ∈ d.δ`. -/
def horPoset {i : ZFSet.{u}} (hi : i ∈ d.δ) : ForcingPoset M.carrier :=
  CaptureJoint.product (d.realIter hi).poset (d.discPoset hi)

/-- The token-indexed pattern system. -/
theorem tokSys : System M.carrier d.tokSet (Bij.relabelSet d.tok d.B) false :=
  d.tok_bij.map_system d.S

/-- The remaining pattern order at cut `i ∈ d.δ`, indexed by tokens. -/
def patPoset {i : ZFSet.{u}} (hi : i ∈ d.δ) : ForcingPoset M.carrier :=
  d.tokSys.poset
    (Bij.img_mem d.tok_bij.mem (tailSet_mem d.κ_mem (TransitiveModel.trans d.δ_mem hi)))

/-- Every horizontal forcing has empty top condition. -/
theorem hor_top {i : ZFSet.{u}} (hi : i ∈ d.δ) : (d.horPoset hi).one = ∅ :=
  CaptureJoint.unit

/-- Horizontal cuts are literal complete suborders. -/
theorem hor_cut {i j : ZFSet.{u}} (hi : i ∈ d.δ) (hj : j ∈ d.δ) (hij : i ⊆ j) :
    Cut (d.horPoset hi) (d.horPoset hj) :=
  CaptureJoint.cuts (CaptureJoint.real_cut (d.realIter hi) (d.realIter hj) hij)
    (CaptureJoint.discrete_cut d.S
      (oddSet_mem (TransitiveModel.trans d.δ_mem hi))
      (oddSet_mem (TransitiveModel.trans d.δ_mem hj)) (oddSet_mono hij))

/-- Relabelling a pattern from `C.sys` on `i` to `S` on `evenSet i`. -/
theorem guide_mem_even {i p : ZFSet.{u}} (hi : i ∈ d.δ) (hp : d.C.Valid i p) :
    Bij.relabel (evenBijGraph d.κ) (CaptureIteration.guide p d.C.indices) ∈
      (d.S.poset (evenSet_mem (TransitiveModel.trans d.δ_mem hi))).P := by
  have he := evenBij d.κ_mem d.κ_limit.1
  have hgp : CaptureIteration.guide p d.C.indices ∈ patterns M.carrier d.C.κ d.C.B false :=
    hp.pattern
  obtain ⟨hga, hgc⟩ := d.C.sys.mem_patterns.mp hgp
  rw [d.C_len] at hga
  refine System.mem_poset.mpr ⟨d.S.mem_patterns.mpr ⟨?_, ?_⟩, ?_⟩
  · have hre := he.relabel_assignment hga
    exact (mem_assignments d.κ_mem).mpr
      ⟨((mem_assignments (evenSet_mem d.κ_mem)).mp hre).1,
        fun z hz ↦ by
          have hz' := ((mem_assignments (evenSet_mem d.κ_mem)).mp hre).2.1 hz
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz'
          obtain ⟨α, hα, rfl⟩ := mem_evenSet.mp hx
          exact ZFSet.pair_mem_prod.mpr ⟨evenIdx_mem_limit d.κ_limit hα, hy⟩,
        ((mem_assignments (evenSet_mem d.κ_mem)).mp hre).2.2.1,
        ((mem_assignments (evenSet_mem d.κ_mem)).mp hre).2.2.2⟩
  · intro u hu
    let u₀ := restrict u (evenSet d.κ)
    have hu₀ : u₀ ∈ restrictFamily d.B (evenSet d.κ) := mem_restrictFamily.mpr ⟨u, hu, rfl⟩
    let u₁ := Bij.relabel (Bij.inv (evenBijGraph d.κ)) u₀
    have hu₁ : u₁ ∈ d.C.B := by rw [d.C_B]; exact Bij.mem_relabelSet.mpr ⟨u₀, hu₀, rfl⟩
    have hc := he.relabel_coherent (hgc u₁ hu₁)
    have heq : Bij.relabel (evenBijGraph d.κ) u₁ = u₀ := by
      have hsub := he.symm.relabel_inv_relabel (s := u₀)
        (fun x hx ↦ by obtain ⟨y, hy⟩ := mem_dom.mp hx; exact (ZFSet.pair_mem_prod.mp
          (((mem_assignments (evenSet_mem d.κ_mem)).mp
            (restrict_assignment d.κ_mem (evenSet_mem d.κ_mem) (d.S.sub hu))).2.1 hy)).1)
        (fun z hz ↦ ((mem_assignments (evenSet_mem d.κ_mem)).mp
          (restrict_assignment d.κ_mem (evenSet_mem d.κ_mem) (d.S.sub hu))).2.2.1.1 z hz)
      have hinv : Bij.inv (Bij.inv (evenBijGraph d.κ)) = evenBijGraph d.κ := by
        ext z
        constructor
        · intro hz
          obtain ⟨x, _, y, _, rfl, hp'⟩ := ZFSet.mem_pairSep.mp hz
          exact he.mem_inv.mp hp'
        · intro hz
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (he.inj.1.1 hz)
          exact Filling.pair_mem_pairSep.mpr
            ⟨he.symm.ran_eq.symm ▸ hx, he.symm.dom_eq.symm ▸ hy, he.mem_inv.mpr hz⟩
      rwa [hinv] at hsub
    rw [heq] at hc
    refine hc.subset ?_
    rintro x ⟨y₁, y₂, h₁, h₂, hne⟩
    have hx_ev : x ∈ evenSet d.κ := by
      obtain ⟨α, hαx, _⟩ := he.pair_mem_relabel.mp h₁
      exact (ZFSet.pair_mem_prod.mp (he.inj.1.1 hαx)).2
    exact ⟨y₁, y₂, h₁, pair_mem_restrict.mpr ⟨h₂, hx_ev⟩, hne⟩
  · have hdom_g : dom (CaptureIteration.guide p d.C.indices) ⊆ d.κ := fun x hx ↦ by
      have hx' : x ∈ dom p := by rw [← hp.dom_eq]; exact hx
      exact d.sub_κ hi (hp.bound hx')
    rw [he.dom_relabel hdom_g]
    intro y hy
    obtain ⟨α, hα, hαy⟩ := he.mem_img.mp hy
    exact mem_evenSet.mpr
      ⟨α, hp.bound (by rw [← hp.dom_eq]; exact hα), (Filling.pair_mem_pairSep.mp hαy).2.2.symm⟩

/-- Order isomorphism between `d.S` on `tailSet d.κ i` and `d.patPoset hi`. -/
theorem pat_orderMatch {i : ZFSet.{u}} (hi : i ∈ d.δ) :
    OrderMatch (d.S.poset (tailSet_mem d.κ_mem (TransitiveModel.trans d.δ_mem hi)))
      (d.patPoset hi) (fun s t ↦ t = Bij.relabel d.tok s) :=
  d.tok_bij.map_orderMatch d.S (tailSet_mem d.κ_mem (TransitiveModel.trans d.δ_mem hi))
    (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)

/-- The remaining pattern order is ccc before the horizontal iteration. -/
theorem pat_ccc_before {i : ZFSet.{u}} (hi : i ∈ d.δ) : HasCCC M.carrier (d.patPoset hi) := by
  have hiM := TransitiveModel.trans d.δ_mem hi
  have hS : HasCCC M.carrier (d.S.poset (tailSet_mem d.κ_mem hiM)) :=
    (reflect_subset d.S (tailSet_mem d.κ_mem hiM) d.κ_mem
      (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)).ccc d.S_ccc
  exact (relabel_reflects_lift d.tok_bij d.S (tailSet_mem d.κ_mem hiM)
    (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) (Set.Subset.refl M.carrier)).ccc hS

/-- The remaining pattern order adds no countable subsets of ground sets. -/
theorem pat_quiet_before {i : ZFSet.{u}} (hi : i ∈ d.δ) :
    NoNewReals.NoNew (d.patPoset hi) :=
  System.noNew (d.pat_ccc_before hi)

/-- Compatibility reflection from `horPoset hi` to `d.S.poset (usedSet i)`. -/
theorem hor_reflect_used {i : ZFSet.{u}} (hi : i ∈ d.δ) :
    ReflectsCompat (d.horPoset hi) (d.S.poset (usedSet_mem (TransitiveModel.trans d.δ_mem hi)))
      (fun x y ↦ ∃ p ∈ (d.realIter hi).poset.P, ∃ q ∈ (d.discPoset hi).P,
        x = CaptureJoint.pack p q ∧
        y = Bij.relabel (evenBijGraph d.κ) (CaptureIteration.guide p d.C.indices) ∪ q) := by
  have he := evenBij d.κ_mem d.κ_limit.1
  have hiM := TransitiveModel.trans d.δ_mem hi
  have hu := usedSet_mem hiM
  have hdisj := evenSet_disjoint_oddSet (d.δ_ord.mem hi)
  refine ⟨?_, ?_, ?_⟩
  · have hP := (d.realIter hi).poset.P_mem
    have hQ := (d.discPoset hi).P_mem
    have hI := d.C.indices_mem
    have hdef_rel := he.definable_relabel
    have h : Definable2 M.carrier (fun x y ↦ ∃ p ∈ (d.realIter hi).poset.P,
        ∃ q ∈ (d.discPoset hi).P, x = CaptureJoint.pack p q ∧
        ∃ g ∈ M.carrier, g = CaptureIteration.guide p d.C.indices ∧
        ∃ r ∈ M.carrier, r = Bij.relabel (evenBijGraph d.κ) g ∧ y = r ∪ q) := by
      have hguide : Definable2 M.carrier (fun g p ↦ g = CaptureIteration.guide p d.C.indices) :=
        guideOn_def hI
      zfdef [pack_def (V := M.carrier), pack_internal (V := M.carrier),
        hguide, hdef_rel, union_def (V := M.carrier),
        union_internal (V := M.carrier)]
    refine h.of_iff fun ρ _ ↦ ?_
    constructor
    · rintro ⟨p, hp, q, hq, hx, g, -, rfl, r, -, rfl, hy⟩
      exact ⟨p, hp, q, hq, hx, hy⟩
    · rintro ⟨p, hp, q, hq, hx, hy⟩
      have hpm := TransitiveModel.trans hP hp
      have hg := guideOn_mem hI hpm
      exact ⟨p, hp, q, hq, hx, _, hg, rfl, _, he.relabel_mem hg, rfl, hy⟩
  · intro x hx
    obtain ⟨p, hp, q, hq, rfl⟩ := mem_points.mp hx
    have hgp := d.guide_mem_even hi ((d.realIter hi).mem_iff.mp hp)
    exact ⟨_, System.join hu rfl hdisj hgp hq, p, hp, q, hq, rfl, rfl⟩
  · rintro _ _ _ _ _ _ ⟨p₁, hp₁, q₁, hq₁, rfl, rfl⟩ ⟨p₂, hp₂, q₂, hq₂, rfl, rfl⟩ hc
    have hgp₁ := d.guide_mem_even hi ((d.realIter hi).mem_iff.mp hp₁)
    have hgp₂ := d.guide_mem_even hi ((d.realIter hi).mem_iff.mp hp₂)
    have ha := (System.compat_iff (System.join hu rfl hdisj hgp₁ hq₁)
      (System.join hu rfl hdisj hgp₂ hq₂)).mp hc
    have ha_ev : Agree (CaptureIteration.guide p₁ d.C.indices)
        (CaptureIteration.guide p₂ d.C.indices) := by
      intro α v₁ v₂ h₁ h₂
      have hα := ((d.realIter hi).mem_iff.mp hp₁).dom_eq ▸ mem_dom.mpr ⟨v₁, h₁⟩
      have hακ := d.sub_κ hi (((d.realIter hi).mem_iff.mp hp₁).bound hα)
      have hpair : ZFSet.pair α (evenIdx α) ∈ evenBijGraph d.κ :=
        Filling.pair_mem_pairSep.mpr ⟨hακ, mem_evenSet.mpr ⟨α, hακ, rfl⟩, rfl⟩
      exact ha (evenIdx α) v₁ v₂
        (ZFSet.mem_union.mpr (.inl (he.pair_mem_relabel.mpr ⟨α, hpair, h₁⟩)))
        (ZFSet.mem_union.mpr (.inl (he.pair_mem_relabel.mpr ⟨α, hpair, h₂⟩)))
    have ha_od : Agree q₁ q₂ := fun x v₁ v₂ h₁ h₂ ↦
      ha x v₁ v₂ (ZFSet.mem_union.mpr (.inr h₁)) (ZFSet.mem_union.mpr (.inr h₂))
    exact product_compat.mpr ⟨(d.realIter hi).compat_of_agree
      ((d.realIter hi).mem_iff.mp hp₁) ((d.realIter hi).mem_iff.mp hp₂) ha_ev,
      (System.compat_iff hq₁ hq₂).mpr ha_od⟩

/-- The product `horPoset hi × patPoset hi` is ccc in `M`. -/
theorem hor_prod_pat_ccc {i : ZFSet.{u}} (hi : i ∈ d.δ) :
    HasCCC M.carrier (prodPoset (d.horPoset hi) (d.patPoset hi)) := by
  have hiM := TransitiveModel.trans d.δ_mem hi
  have hjoin := reflect_join d.S (Set.Subset.refl M.carrier) (usedSet_mem hiM)
    (tailSet_mem d.κ_mem hiM) d.κ_mem (split_eq (usedSet_sub d.κ_limit (d.sub_κ hi)))
    (fun _ hx hh ↦ (ZFSet.mem_sdiff.mp hh).2 hx)
  exact reflect_prod_both (d.hor_reflect_used hi)
    (relabel_reflects_lift d.tok_bij d.S (tailSet_mem d.κ_mem hiM)
      (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) (Set.Subset.refl M.carrier))
    (hjoin.ccc d.S_ccc)

/-- Every horizontal cut is ccc. -/
theorem hor_ccc {i : ZFSet.{u}} (hi : i ∈ d.δ) : HasCCC M.carrier (d.horPoset hi) :=
  (ReflectsCompat.left _ _).ccc (d.hor_prod_pat_ccc hi)

/-- The remaining patterns stay ccc after forcing with `horPoset hi`. -/
theorem pat_ccc_at {i : ZFSet.{u}} (hi : i ∈ d.δ) (hg : IsGeneric (d.horPoset hi) G) :
    HasCCC (M.extend _ hg).carrier
      ((d.patPoset hi).lift (N := (M.extend _ hg).carrier)
        (subset_genericExtension _ hg.one_mem)) :=
  fun A hA ha ↦ thinIn_of_prod_hasCCC (d.hor_ccc hi)
    (CoherentTree.prod_hasCCC_comm (d.hor_prod_pat_ccc hi)) hg A hA ha.1 ha.2

/-- The remaining patterns still add no countable subsets after forcing with `horPoset hi`. -/
theorem pat_quiet_at {i : ZFSet.{u}} (hi : i ∈ d.δ) (hg : IsGeneric (d.horPoset hi) G) :
    NoNewReals.NoNew (M := M.extend _ hg)
      ((d.patPoset hi).lift (N := (M.extend _ hg).carrier)
        (subset_genericExtension _ hg.one_mem)) :=
  noNew_after_ccc (d.pat_quiet_before hi) (d.pat_ccc_before hi)
    (CoherentTree.prod_hasCCC_comm (d.hor_prod_pat_ccc hi)) hg

/-- Countable supports give direct unions at long limits. -/
theorem continuous : ∀ i, ∀ hi : i ∈ d.δ, CaptureStages.Limit i → ¬CaptureStages.Short M.carrier i →
    ∀ p ∈ (d.horPoset hi).P, ∃ j, ∃ hj : j ∈ i,
      p ∈ (d.horPoset (d.δ_ord.mem_trans hj hi)).P := by
  intro i hi hl hn x hx
  have hiM := TransitiveModel.trans d.δ_mem hi
  obtain ⟨p, hp, q, hq, rfl⟩ := mem_points.mp hx
  have hpv := (d.realIter hi).mem_iff.mp hp
  have hqp := (System.mem_poset.mp hq).1
  have hqd := (System.mem_poset.mp hq).2
  let D₂ := ZFSet.sep (fun α ↦ oddIdx α ∈ dom q) i
  have hdef_od : Definable1 M.carrier (fun α ↦ oddIdx α ∈ dom q) := by
    have hdq := dom_mem (d.S.internal hqp)
    have h : Definable1 M.carrier (fun α ↦ ∃ y ∈ dom q, y = oddIdx α) := by
      have hod : Definable2 M.carrier (fun y α ↦ y = oddIdx α) :=
        (definable_oddIdx (V := M.carrier)).reindex (fun | 0 => 1 | 1 => 0 | _ => 0)
      exact DefinablePred.bex_const TransitiveModel.trans hdq hod
    exact h.of_iff fun ρ _ ↦ ⟨fun ⟨_, hy, he⟩ ↦ by simpa [he] using hy,
      fun hy ↦ ⟨_, hy, rfl⟩⟩
  have hD₂_mem : D₂ ∈ M.carrier := sep_mem_of_definable hdef_od hiM
  have hD₂_cnt : IsCountableIn M.carrier D₂ := by
    have hod : Definable2 M.carrier (fun α y ↦ y = oddIdx α) := definable_oddIdx (V := M.carrier)
    refine SouslinPair.countable_of_relation hD₂_mem (dom_mem (d.S.internal hqp))
      (d.S.countable hqp) (R := fun α y ↦ y = oddIdx α) hod
      (fun _ hα ↦ ⟨_, (ZFSet.mem_sep.mp hα).2, rfl⟩)
      (fun a ha b hb _ _ h₁ h₂ ↦ oddIdx_inj
        ((d.δ_ord.mem hi).mem (ZFSet.mem_sep.mp ha).1)
        ((d.δ_ord.mem hi).mem (ZFSet.mem_sep.mp hb).1) (h₁.symm.trans h₂))
  let D := dom p ∪ D₂
  have hD_mem : D ∈ M.carrier := union_mem (dom_mem hpv.mem) hD₂_mem
  have hD_sub : D ⊆ i := fun _ hx' ↦
    (ZFSet.mem_union.mp hx').elim (fun h ↦ hpv.bound h) (fun h ↦ (ZFSet.mem_sep.mp h).1)
  have hD_cnt : IsCountableIn M.carrier D :=
    isCountableIn_union (dom_mem hpv.mem) hD₂_mem hpv.countable hD₂_cnt
  have hU_ord : (ZFSet.sUnion D).IsOrdinal :=
    isOrdinal_sUnion fun α hα ↦ (d.δ_ord.mem hi).mem (hD_sub hα)
  have hU_sub : ZFSet.sUnion D ⊆ i := fun z hz ↦ by
    obtain ⟨α, hα, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact (d.δ_ord.mem hi).isTransitive α (hD_sub hα) hz
  have hU_mem : ZFSet.sUnion D ∈ i := by
    rcases (hU_ord.subset_iff_eq_or_mem (d.δ_ord.mem hi)).mp hU_sub with he | hm
    · exact (hn ⟨D, hD_mem, hD_sub, hD_cnt, he.symm⟩).elim
    · exact hm
  have hj : insert (ZFSet.sUnion D) (ZFSet.sUnion D) ∈ i := hl.succ (d.δ_ord.mem hi) hU_mem
  have hb : D ⊆ insert (ZFSet.sUnion D) (ZFSet.sUnion D) := fun α hα ↦ by
    have hα_sub : α ⊆ ZFSet.sUnion D := fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨α, hα, hz⟩
    rcases (((d.δ_ord.mem hi).mem (hD_sub hα)).subset_iff_eq_or_mem hU_ord).mp hα_sub with he | hm
    · exact he ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ hm
  have hjδ := d.δ_ord.mem_trans hj hi
  have hpj : p ∈ (d.realIter hjδ).poset.P :=
    (d.realIter hjδ).mem_iff.mpr
      ⟨hpv.mem, hpv.sub, hpv.fn, fun α hα ↦ hb (ZFSet.mem_union.mpr (.inl hα)), hpv.pattern⟩
  have hqj : q ∈ (d.discPoset hjδ).P := by
    refine System.mem_poset.mpr ⟨hqp, fun y hy ↦ ?_⟩
    obtain ⟨α, hα, rfl⟩ := mem_oddSet.mp (hqd hy)
    exact mem_oddSet.mpr ⟨α, hb (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hα, hy⟩))), rfl⟩
  exact ⟨_, hj, mem_product.mpr ⟨hpj, hqj⟩⟩

/-- At a long limit the horizontal order is the union of the earlier ones. -/
theorem mem_le_limit {a z : ZFSet.{u}} (ha : a ∈ d.δ) (hl : CaptureStages.Limit a)
    (hs : ¬ CaptureStages.Short M.carrier a) :
    z ∈ (d.horPoset ha).le ↔ ∃ j, ∃ hj : j ∈ a, z ∈ (d.horPoset (d.δ_ord.mem_trans hj ha)).le := by
  have ho := d.δ_ord.mem ha
  have hc {j} (hj : j ∈ a) := d.hor_cut (d.δ_ord.mem_trans hj ha) ha (ho.subset_of_mem hj)
  constructor
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((d.horPoset ha).le_subset hz)
    obtain ⟨i, hi, hxi⟩ := d.continuous a ha hl hs x hx
    obtain ⟨k, hk, hyk⟩ := d.continuous a ha hl hs y hy
    obtain ⟨j, hj, hij, hkj⟩ : ∃ j ∈ a, i ⊆ j ∧ k ⊆ j := by
      rcases (ho.mem hi).mem_trichotomous (ho.mem hk) with h | rfl | h
      · exact ⟨k, hk, (ho.mem hk).subset_of_mem h, subset_rfl⟩
      · exact ⟨i, hi, subset_rfl, subset_rfl⟩
      · exact ⟨i, hi, subset_rfl, (ho.mem hi).subset_of_mem h⟩
    have hjδ := d.δ_ord.mem_trans hj ha
    exact ⟨j, hj, ((hc hj).le ((d.hor_cut (d.δ_ord.mem_trans hi ha) hjδ hij).sub hxi)
      ((d.hor_cut (d.δ_ord.mem_trans hk ha) hjδ hkj).sub hyk)).mp hz⟩
  · rintro ⟨j, hj, hz⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((d.horPoset _).le_subset hz)
    exact ((hc hj).le hx hy).mpr hz

/-- Under CH every proper cut of the horizontal chain has size at most `ℵ₁`. -/
theorem small (hCH : CHIn M.carrier) (_hκ : d.κ = aleph2In M.carrier) :
    ∀ i ∈ aleph2In M.carrier, ∀ hi : i ∈ d.δ,
      HasInjectionIn M.carrier (d.horPoset hi).P (aleph1In M.carrier) := by
  intro i hi hiδ
  have hiM := TransitiveModel.trans d.δ_mem hiδ
  have h₁ := aleph1In_mem (M := M.carrier)
  have h_real : HasInjectionIn M.carrier (d.realIter hiδ).poset.P (aleph1In M.carrier) :=
    d.C.size_stage hCH hi
  have h_disc : HasInjectionIn M.carrier (d.discPoset hiδ).P (aleph1In M.carrier) := by
    have hodd_sz : HasInjectionIn M.carrier (oddSet i) (aleph1In M.carrier) := by
      have hi_sz : HasInjectionIn M.carrier i (aleph1In M.carrier) :=
        hasInjectionIn_of_mem_cardSuccIn h₁ hi
      refine hasInjectionIn_trans (oddSet_mem hiM) hiM h₁ ?_ hi_sz
      have hod : Definable2 M.carrier (fun y α ↦ y = oddIdx α) :=
        (definable_oddIdx (V := M.carrier)).reindex (fun | 0 => 1 | 1 => 0 | _ => 0)
      let inv_o := ZFSet.pairSep (fun y α ↦ y = oddIdx α) (oddSet i) i
      have hinv_m : inv_o ∈ M.carrier := pairSep_mem hod (oddSet_mem hiM) hiM
      refine ⟨inv_o, hinv_m, ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩, ?_⟩
      · obtain ⟨α, hα, rfl⟩ := mem_oddSet.mp hy
        refine ⟨α, Filling.pair_mem_pairSep.mpr ⟨hy, hα, rfl⟩, fun β hβ ↦ ?_⟩
        exact oddIdx_inj ((d.δ_ord.mem hiδ).mem (Filling.pair_mem_pairSep.mp hβ).2.1)
          ((d.δ_ord.mem hiδ).mem hα) (Filling.pair_mem_pairSep.mp hβ).2.2.symm
      · intro _ _ _ _ _ _ h₁' h₂'
        exact (Filling.pair_mem_pairSep.mp h₁').2.2.trans (Filling.pair_mem_pairSep.mp h₂').2.2.symm
    have hlet_sz : HasInjectionIn M.carrier (letters M.carrier false) (aleph1In M.carrier) :=
      hasInjectionIn_of_subset omega_mem omega_subset_aleph1In
    have hprod_sz := size_product 1 (oddSet_mem hiM) (letters_mem (V := M.carrier) (wide := false))
      hodd_sz hlet_sz
    have hctbl_sz := size_countable_subsets 0 hCH
      (prod_mem (oddSet_mem hiM) (letters_mem (V := M.carrier) (wide := false))) hprod_sz
    have hprod_mem := prod_mem (oddSet_mem hiM) (letters_mem (V := M.carrier) (wide := false))
    refine hasInjectionIn_trans (d.discPoset hiδ).P_mem
      (TreePoset.ctbl_mem hprod_mem)
      h₁ (hasInjectionIn_of_subset (d.discPoset hiδ).P_mem ?_) hctbl_sz
    intro q hq
    obtain ⟨hqp, hqd⟩ := System.mem_poset.mp hq
    obtain ⟨hqa, -⟩ := d.S.mem_patterns.mp hqp
    obtain ⟨hqm, hqs, -, -⟩ := (mem_assignments d.κ_mem).mp hqa
    refine (TreePoset.mem_ctbl (prod_mem (oddSet_mem hiM)
      (letters_mem (V := M.carrier) (wide := false)))).mpr ⟨hqm, ?_, ?_⟩
    · intro z hz
      obtain ⟨x, _, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hqs hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hqd (mem_dom.mpr ⟨v, hz⟩), hv⟩
    · exact assignment_countable d.κ_mem hqa
  have hprod_sz := size_product 1 (d.realIter hiδ).poset.P_mem (d.discPoset hiδ).P_mem
    h_real h_disc
  refine hasInjectionIn_trans (d.horPoset hiδ).P_mem
    (prod_mem (d.realIter hiδ).poset.P_mem (d.discPoset hiδ).P_mem) h₁ ?_ hprod_sz
  let unpack := ZFSet.pairSep (fun x y ↦ ∃ p ∈ (d.realIter hiδ).poset.P,
    ∃ q ∈ (d.discPoset hiδ).P, x = CaptureJoint.pack p q ∧ y = ZFSet.pair p q)
    (d.horPoset hiδ).P (ZFSet.prod (d.realIter hiδ).poset.P (d.discPoset hiδ).P)
  have hdef : Definable2 M.carrier (fun x y ↦ ∃ p ∈ (d.realIter hiδ).poset.P,
      ∃ q ∈ (d.discPoset hiδ).P, x = CaptureJoint.pack p q ∧ y = ZFSet.pair p q) := by
    have hP := (d.realIter hiδ).poset.P_mem
    have hQ := (d.discPoset hiδ).P_mem
    zfdef [pack_def (V := M.carrier), pack_internal (V := M.carrier)]
  refine ⟨unpack, pairSep_mem hdef (d.horPoset hiδ).P_mem
    (prod_mem (d.realIter hiδ).poset.P_mem (d.discPoset hiδ).P_mem),
    ⟨Filling.pairSep_subset, ?_⟩, ?_⟩
  · intro x hx
    obtain ⟨p, hp, q, hq, rfl⟩ := mem_points.mp hx
    refine ⟨ZFSet.pair p q, Filling.pair_mem_pairSep.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, p, hp, q, hq, rfl, rfl⟩, ?_⟩
    intro y hy
    obtain ⟨p', -, q', -, he, rfl⟩ := (Filling.pair_mem_pairSep.mp hy).2.2
    obtain ⟨rfl, rfl⟩ := pack_eq.mp he
    rfl
  · intro _ _ _ _ _ _ h₁' h₂'
    obtain ⟨_, -, _, -, rfl, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁').2.2
    obtain ⟨_, -, _, -, rfl, he⟩ := (Filling.pair_mem_pairSep.mp h₂').2.2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl

/-- The table of horizontal orders. -/
@[nolint defsWithUnderscore]
def E_table : ZFSet.{u} :=
  ZFSet.pairSep (fun i r ↦ ∃ hi : i ∈ d.δ, r = CaptureStages.record (d.horPoset hi)) d.δ
    (ZFSet.range fun i : d.δ ↦ CaptureStages.record (d.horPoset i.property))

/-- The table of remaining pattern orders. -/
@[nolint defsWithUnderscore]
def T_table : ZFSet.{u} :=
  ZFSet.pairSep (fun i r ↦ ∃ hi : i ∈ d.δ, r = CaptureStages.record (d.patPoset hi)) d.δ
    (ZFSet.range fun i : d.δ ↦ CaptureStages.record (d.patPoset i.property))

/-- The full `CaptureMixed.Layout` built from `ChainData`. -/
def layout (hE : d.E_table ∈ M.carrier) (hT : d.T_table ∈ M.carrier) : Layout M where
  δ := d.δ
  mem := d.δ_mem
  ord := d.δ_ord
  hor := d.horPoset
  pat := d.patPoset
  top := d.hor_top
  cut := d.hor_cut
  E := d.E_table
  T := d.T_table
  horizontal := hE
  patterns := hT
  read := fun hi ↦ by
    apply apply_eq_of_mem
    · refine ⟨fun z hz ↦ ?_, fun a b c hb hc ↦ ?_⟩
      · obtain ⟨i, -, r, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ⟨i, r, rfl⟩
      · obtain ⟨i₁, -, r₁, -, he₁, _, hr₁⟩ := ZFSet.mem_pairSep.mp hb
        obtain ⟨i₂, -, r₂, -, he₂, _, hr₂⟩ := ZFSet.mem_pairSep.mp hc
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
        exact hr₁.trans hr₂.symm
    · exact Filling.pair_mem_pairSep.mpr
        ⟨hi, ZFSet.mem_range.mpr ⟨⟨_, hi⟩, rfl⟩, hi, rfl⟩
  tail := fun hi ↦ by
    apply apply_eq_of_mem
    · refine ⟨fun z hz ↦ ?_, fun a b c hb hc ↦ ?_⟩
      · obtain ⟨i, -, r, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ⟨i, r, rfl⟩
      · obtain ⟨i₁, -, r₁, -, he₁, _, hr₁⟩ := ZFSet.mem_pairSep.mp hb
        obtain ⟨i₂, -, r₂, -, he₂, _, hr₂⟩ := ZFSet.mem_pairSep.mp hc
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
        exact hr₁.trans hr₂.symm
    · exact Filling.pair_mem_pairSep.mpr
        ⟨hi, ZFSet.mem_range.mpr ⟨⟨_, hi⟩, rfl⟩, hi, rfl⟩
  recipe := markAll
  total := markAll_total

end ChainData

end TopologyByExample.Forcing.CaptureHorizontal
