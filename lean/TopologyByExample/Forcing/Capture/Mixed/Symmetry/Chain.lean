/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Split
public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Guided
public import TopologyByExample.Forcing.Capture.Mixed.Final.Transfer
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Projection

/-!
# Constructing a guided horizontal chain from a symmetric preparation generic

For any ground model `M` satisfying `PowerBase M` and any generic `G` on
`symPrep M.carrier (aleph2In M.carrier) aleph2In_mem`:

1. Factoring `G` into `G_tok`, `G_odd`, and `G_even` (transported along `evenBij`)
   produces a `CaptureIteration.Plan.Source` over `M_tok[G_odd]`.
2. Running `CaptureModels.idle_runs` yields a `CaptureHorizontal.ChainData` in
   `M.extend _ hG` whose `Layout` is `Guided` (by `CaptureHorizontal.ChainData.guided`).
3. Every horizontal and pattern condition is a `CaptureSymmetry.Simple` code.
4. Under a ground involution `π` fixing `a` pointwise and moving `C ⊆ κ \ a` into
   `oddSet κ \ oddSet a`, the token-indexed pattern orders through `a` are literally
   invariant and `Discrete` holds via `pack ∅ (relabel π (relabel (inv tok) t))`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureMixed CaptureStages

variable {M : CTM.{u}} {D E : ZFSet.{u}} {G G' : Set ZFSet.{u}}

/-- `Bij.relabelSet f` is definable in its second argument. -/
private theorem definable_relabelSet {V : Set ZFSet.{u}} [TransitiveModel V]
    {D E f : ZFSet.{u}} (hf : Bij V D E f) :
    Definable2 V (fun a b ↦ b = Bij.relabelSet f a) := by
  have hr := hf.definable_relabel
  have h : Definable2 V fun a b ↦
      (∀ t ∈ b, ∃ s ∈ a, t = Bij.relabel f s) ∧
      (∀ s ∈ a, ∃ t ∈ b, t = Bij.relabel f s) := by zfdef [hr]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ by
    ext t; rw [Bij.mem_relabelSet]
    exact ⟨fun ht ↦ let ⟨s, hs, he⟩ := h1 t ht; ⟨s, hs, he.symm⟩,
      fun ⟨s, hs, he⟩ ↦ let ⟨t', ht', he'⟩ := h2 s hs; (he'.trans he).symm ▸ ht'⟩,
    fun he ↦ by rw [he]; exact ⟨fun t ht ↦ by
      obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp ht; exact ⟨s, hs, rfl⟩,
      fun s hs ↦ ⟨Bij.relabel f s, Bij.mem_relabelSet.mpr ⟨s, hs, rfl⟩, rfl⟩⟩⟩

/-- Transporting a `prep` generic along an internal bijection `Bij V D E f`. -/
theorem relabel_prep_generic {hD : D ∈ M.carrier} {hE : E ∈ M.carrier} {f : ZFSet.{u}}
    (hf : Bij M.carrier D E f) (hG : IsGeneric (prep hD false) G) :
    let G' := Bij.relabelSet f '' G
    ∃ hG' : IsGeneric (prep hE false) G',
      (M.extend (prep hE false) hG').carrier = (M.extend (prep hD false) hG).carrier := by
  let P₁ := prep hD false
  let P₂ := prep hE false
  have hmem : ∀ a ∈ P₁.P, Bij.relabelSet f a ∈ P₂.P := fun a ha ↦ by
    obtain ⟨hm, hp, hc, hcoh⟩ := mem_prep.mp ha
    refine mem_prep.mpr ⟨Bij.relabelSet_mem hf hm, ?_, ?_, ?_⟩
    · intro t ht
      obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp ht
      have hre := hf.relabel_assignment (hp hs)
      exact hre
    · refine SouslinPair.countable_of_relation (Bij.relabelSet_mem hf hm) hm hc
        (R := fun t s ↦ t = Bij.relabel f s) (by
          have hd := hf.definable_relabel
          exact hd.reindex (fun | 0 => 1 | 1 => 0 | _ => 0))
        (fun t ht ↦ let ⟨s, hs, he⟩ := Bij.mem_relabelSet.mp ht; ⟨s, hs, he.symm⟩) ?_
      intro t₁ _ t₂ _ s hs h₁ h₂
      exact h₁.trans h₂.symm
    · intro t₁ ht₁ t₂ ht₂
      obtain ⟨s₁, hs₁, rfl⟩ := Bij.mem_relabelSet.mp ht₁
      obtain ⟨s₂, hs₂, rfl⟩ := Bij.mem_relabelSet.mp ht₂
      exact hf.relabel_coherent (hcoh s₁ hs₁ s₂ hs₂)
  have hinv_mem : ∀ b ∈ P₂.P, Bij.relabelSet (Bij.inv f) b ∈ P₁.P := fun b hb ↦ by
    obtain ⟨hm, hp, hc, hcoh⟩ := mem_prep.mp hb
    refine mem_prep.mpr ⟨Bij.relabelSet_mem hf.symm hm, ?_, ?_, ?_⟩
    · intro t ht
      obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp ht
      exact hf.symm.relabel_assignment (hp hs)
    · refine SouslinPair.countable_of_relation (Bij.relabelSet_mem hf.symm hm) hm hc
        (R := fun t s ↦ t = Bij.relabel (Bij.inv f) s) (by
          have hd := hf.symm.definable_relabel
          exact hd.reindex (fun | 0 => 1 | 1 => 0 | _ => 0))
        (fun t ht ↦ let ⟨s, hs, he⟩ := Bij.mem_relabelSet.mp ht; ⟨s, hs, he.symm⟩) ?_
      intro t₁ _ t₂ _ s hs h₁ h₂
      exact h₁.trans h₂.symm
    · intro t₁ ht₁ t₂ ht₂
      obtain ⟨s₁, hs₁, rfl⟩ := Bij.mem_relabelSet.mp ht₁
      obtain ⟨s₂, hs₂, rfl⟩ := Bij.mem_relabelSet.mp ht₂
      exact hf.symm.relabel_coherent (hcoh s₁ hs₁ s₂ hs₂)
  have hcancel₁ : ∀ a ∈ P₁.P, Bij.relabelSet (Bij.inv f) (Bij.relabelSet f a) = a := fun a ha ↦ by
    ext s
    rw [Bij.mem_relabelSet]
    constructor
    · rintro ⟨t, ht, rfl⟩
      obtain ⟨u, hu, rfl⟩ := Bij.mem_relabelSet.mp ht
      have hp := (mem_assignments hD).mp ((mem_prep.mp ha).2.1 hu)
      have heq := hf.relabel_inv_relabel
        (fun x hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hp.2.1 hy)).1)
        (fun z hz ↦ hp.2.2.1.1 z hz)
      rwa [heq]
    · intro hs
      have hp := (mem_assignments hD).mp ((mem_prep.mp ha).2.1 hs)
      refine ⟨Bij.relabel f s, Bij.mem_relabelSet.mpr ⟨s, hs, rfl⟩, ?_⟩
      exact hf.relabel_inv_relabel
        (fun x hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hp.2.1 hy)).1)
        (fun z hz ↦ hp.2.2.1.1 z hz)
  have hcancel₂ : ∀ b ∈ P₂.P, Bij.relabelSet f (Bij.relabelSet (Bij.inv f) b) = b := fun b hb ↦ by
    ext s
    rw [Bij.mem_relabelSet]
    constructor
    · rintro ⟨t, ht, rfl⟩
      obtain ⟨u, hu, rfl⟩ := Bij.mem_relabelSet.mp ht
      have hp := (mem_assignments hE).mp ((mem_prep.mp hb).2.1 hu)
      have heq := hf.symm.relabel_inv_relabel
        (fun x hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hp.2.1 hy)).1)
        (fun z hz ↦ hp.2.2.1.1 z hz)
      rw [inv_inv hf] at heq
      rwa [heq]
    · intro hs
      have hp := (mem_assignments hE).mp ((mem_prep.mp hb).2.1 hs)
      refine ⟨Bij.relabel (Bij.inv f) s, Bij.mem_relabelSet.mpr ⟨s, hs, rfl⟩, ?_⟩
      have heq := hf.symm.relabel_inv_relabel
        (fun x hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hp.2.1 hy)).1)
        (fun z hz ↦ hp.2.2.1.1 z hz)
      rwa [inv_inv hf] at heq
  have hle_iff : ∀ a ∈ P₁.P, ∀ b ∈ P₁.P,
      P₂.Le (Bij.relabelSet f a) (Bij.relabelSet f b) ↔ P₁.Le a b := fun a ha b hb ↦ by
    rw [prep_le, prep_le]
    constructor
    · rintro ⟨-, -, hsub⟩
      refine ⟨ha, hb, fun s hs ↦ ?_⟩
      have h1 := hsub (Bij.mem_relabelSet.mpr ⟨s, hs, rfl⟩)
      obtain ⟨u, hu, he⟩ := Bij.mem_relabelSet.mp h1
      have hps := (mem_assignments hD).mp ((mem_prep.mp hb).2.1 hs)
      have hpu := (mem_assignments hD).mp ((mem_prep.mp ha).2.1 hu)
      have heq : u = s := by
        have h' := congrArg (Bij.relabel (Bij.inv f)) he
        rw [hf.relabel_inv_relabel
            (fun x hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpu.2.1 hy)).1)
            (fun z hz ↦ hpu.2.2.1.1 z hz),
          hf.relabel_inv_relabel
            (fun x hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hps.2.1 hy)).1)
            (fun z hz ↦ hps.2.2.1.1 z hz)] at h'
        exact h'
      exact heq ▸ hu
    · rintro ⟨-, -, hsub⟩
      exact ⟨hmem a ha, hmem b hb, fun t ht ↦ by
        obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp ht
        exact Bij.mem_relabelSet.mpr ⟨s, hsub hs, rfl⟩⟩
  have h1_eq : Bij.relabelSet f P₁.one = P₂.one := by
    change Bij.relabelSet f ∅ = ∅
    ext t; simp [Bij.mem_relabelSet]
  let G' := Bij.relabelSet f '' G
  have hG' : IsGeneric P₂ G' := by
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · rintro _ ⟨a, ha, rfl⟩; exact hmem a (hG.subset ha)
    · exact ⟨P₁.one, hG.one_mem, h1_eq⟩
    · rintro _ b ⟨a, ha, rfl⟩ hb hle
      refine ⟨Bij.relabelSet (Bij.inv f) b, hG.upward ha (hinv_mem b hb) ?_, hcancel₂ b hb⟩
      have hle' : P₂.Le (Bij.relabelSet f a) (Bij.relabelSet f (Bij.relabelSet (Bij.inv f) b)) := by
        rwa [hcancel₂ b hb]
      exact (hle_iff a (hG.subset ha) _ (hinv_mem b hb)).mp hle'
    · rintro _ _ ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
      obtain ⟨c, hc, hca, hcb⟩ := hG.directed ha hb
      exact ⟨Bij.relabelSet f c, ⟨c, hc, rfl⟩,
        (hle_iff c (hG.subset hc) a (hG.subset ha)).mpr hca,
        (hle_iff c (hG.subset hc) b (hG.subset hb)).mpr hcb⟩
    · intro F hFm hFd
      let F' := ZFSet.sep (fun a ↦ Bij.relabelSet f a ∈ F) P₁.P
      have hF'm : F' ∈ M.carrier := by
        have hd := definable_relabelSet hf
        have hdef : Definable1 M.carrier fun a ↦ Bij.relabelSet f a ∈ F :=
          (DefinablePred.bex_const TransitiveModel.trans hFm
            (hd.reindex (fun | 0 => 1 | 1 => 0 | _ => 0))).of_iff fun _ _ ↦ by
              simp only [envCons_zero, envCons_succ, Function.comp_apply]
              exact ⟨fun ⟨_, hb, he⟩ ↦ he ▸ hb, fun h ↦ ⟨_, h, rfl⟩⟩
        exact sep_mem_of_definable hdef P₁.P_mem
      have hF'd : P₁.IsDense F' := fun a ha ↦ by
        obtain ⟨b, hbF, hba⟩ := hFd (Bij.relabelSet f a) (hmem a ha)
        have hbP := hba.mem_left
        refine ⟨Bij.relabelSet (Bij.inv f) b,
          ZFSet.mem_sep.mpr ⟨hinv_mem b hbP, by rwa [hcancel₂ b hbP]⟩,
          (hle_iff _ (hinv_mem b hbP) a ha).mp (by rwa [hcancel₂ b hbP])⟩
      obtain ⟨a, haG, haF'⟩ := hG.meets_dense F' hF'm hF'd
      exact ⟨Bij.relabelSet f a, ⟨a, haG, rfl⟩, (ZFSet.mem_sep.mp haF').2⟩
  refine ⟨hG', Set.Subset.antisymm ?_ ?_⟩
  · let W := (M.extend P₁ hG).carrier
    let : TransitiveModel W := (M.extend P₁ hG).model
    have hMW : M.carrier ⊆ W := subset_genericExtension P₁ hG.one_mem
    have hGset := genericSet_mem_genericExtension P₁ hG.toIsFilter
    have hhfW : Bij W D E f := ⟨hMW hf.mem, hf.inj, hf.onto⟩
    have hS : genericSet P₂ G' ∈ W := by
      have hd : Definable1 W fun b ↦ ∃ a ∈ genericSet P₁ G, b = Bij.relabelSet f a :=
        (DefinablePred.bex_const (M := W) TransitiveModel.trans hGset
          ((definable_relabelSet hhfW).reindex (fun | 0 => 0 | 1 => 1 | _ => 0))).of_iff
          fun _ _ ↦ by simp only [envCons_zero, envCons_succ, Function.comp_apply]
      have heq : genericSet P₂ G' =
          ZFSet.sep (fun b ↦ ∃ a ∈ genericSet P₁ G, b = Bij.relabelSet f a) P₂.P := by
        ext b; rw [mem_genericSet hG'.subset, ZFSet.mem_sep]
        constructor
        · rintro ⟨a, ha, rfl⟩
          exact ⟨hmem a (hG.subset ha), a, (mem_genericSet hG.subset).mpr ha, rfl⟩
        · rintro ⟨-, a, ha, rfl⟩
          exact ⟨a, (mem_genericSet hG.subset).mp ha, rfl⟩
      rw [heq]
      exact sep_mem_of_definable hd (hMW P₂.P_mem)
    exact genericExtension_subset_of_mem P₂ hG'.subset hMW hS
  · let W := (M.extend P₂ hG').carrier
    let : TransitiveModel W := (M.extend P₂ hG').model
    have hMW : M.carrier ⊆ W := subset_genericExtension P₂ hG'.one_mem
    have hGset := genericSet_mem_genericExtension P₂ hG'.toIsFilter
    have hhfW : Bij W E D (Bij.inv f) := ⟨hMW hf.symm.mem, hf.symm.inj, hf.symm.onto⟩
    have hS : genericSet P₁ G ∈ W := by
      have hd : Definable1 W fun a ↦
          ∃ b ∈ genericSet P₂ G', a = Bij.relabelSet (Bij.inv f) b :=
        (DefinablePred.bex_const (M := W) TransitiveModel.trans hGset
          ((definable_relabelSet hhfW).reindex (fun | 0 => 0 | 1 => 1 | _ => 0))).of_iff
          fun _ _ ↦ by simp only [envCons_zero, envCons_succ, Function.comp_apply]
      have heq : genericSet P₁ G =
          ZFSet.sep (fun a ↦ ∃ b ∈ genericSet P₂ G', a = Bij.relabelSet (Bij.inv f) b) P₁.P := by
        ext a; rw [mem_genericSet hG.subset, ZFSet.mem_sep]
        constructor
        · intro ha
          exact ⟨hG.subset ha, Bij.relabelSet f a,
            (mem_genericSet hG'.subset).mpr ⟨a, ha, rfl⟩, (hcancel₁ a (hG.subset ha)).symm⟩
        · rintro ⟨-, b, hb, rfl⟩
          obtain ⟨a, ha, rfl⟩ := (mem_genericSet hG'.subset).mp hb
          rwa [hcancel₁ a (hG.subset ha)]
      rw [heq]
      exact sep_mem_of_definable hd (hMW P₁.P_mem)
    exact genericExtension_subset_of_mem P₁ hG.subset hMW hS

/-- Relabelling a `prep` generic relabels its anchor family. -/
theorem anchors_relabel_prep {hD : D ∈ M.carrier} {hE : E ∈ M.carrier} {f : ZFSet.{u}}
    (_hf : Bij M.carrier D E f) (hG : IsGeneric (prep hD false) G)
    (hG' : IsGeneric (prep hE false) (Bij.relabelSet f '' G)) :
    anchors hG' = Bij.relabelSet f (anchors hG) := by
  ext t
  rw [mem_anchors, Bij.mem_relabelSet]
  constructor
  · rintro ⟨b, ⟨a, ha, rfl⟩, ht⟩
    obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp ht
    exact ⟨s, mem_anchors.mpr ⟨a, ha, hs⟩, rfl⟩
  · rintro ⟨s, hs, rfl⟩
    obtain ⟨a, ha, hsa⟩ := mem_anchors.mp hs
    exact ⟨Bij.relabelSet f a, ⟨a, ha, rfl⟩, Bij.mem_relabelSet.mpr ⟨s, hsa, rfl⟩⟩

/-- Projecting a `prep` generic onto a subset restricts its anchor family. -/
theorem anchors_sub_prep {hD : D ∈ M.carrier} {hE : E ∈ M.carrier} (hED : E ⊆ D)
    (hG : IsGeneric (prep hD false) G) :
    anchors (prep_project_generic hG hE hED) = restrictFamily (anchors hG) E := by
  refine ZFSet.ext fun t ↦ ?_
  rw [mem_anchors_project hG hE hED, mem_restrictFamily]
  constructor
  · rintro ⟨ht, hte⟩
    have ht_eq : restrict t E = t := by
      ext z; rw [mem_restrict]
      constructor
      · exact And.left
      · intro hz
        obtain ⟨x, y, rfl⟩ := ((mem_assignments hE).mp hte).2.2.1.1 z hz
        exact ⟨hz, x, dom_sub hE hte (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩
    exact ⟨t, ht, ht_eq⟩
  · rintro ⟨s, hs, rfl⟩
    obtain ⟨c, hcG, hsc⟩ := mem_anchors.mp hs
    have hsa := (mem_prep.mp (hG.subset hcG)).2.1 hsc
    have hre : restrict s E ∈ assignments M.carrier E false := restrict_assignment hD hE hsa
    refine ⟨mem_anchors_of_coherent (assignments_mono hE hD hED hre) fun u hu ↦ ?_, hre⟩
    exact ((generic_system hG).coh s hs u hu).mono (fun _ h ↦ (mem_restrict.mp h).1) (fun _ h ↦ h)

/-- Helper: `prep` generic projection equals intersection with the smaller poset. -/
theorem prep_project_eq_inter {hD : D ∈ M.carrier} {hE : E ∈ M.carrier}
    (_hED : E ⊆ D) (_hG : IsGeneric (prep hD false) G) :
    prep_project hE G false = G ∩ (prep hE false).P := by
  ext a
  change a ∈ (prep hE false).P ∧ a ∈ G ↔ a ∈ G ∧ a ∈ (prep hE false).P
  exact and_comm

/-- Lift a `CaptureHorizontal.Bij` into a larger transitive model. -/
theorem bij_lift {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {D E f : ZFSet.{u}} (hsub : V ⊆ W) (hb : Bij V D E f) : Bij W D E f :=
  ⟨hsub hb.mem, hb.inj, hb.onto⟩

/-- Every `d : ChainData M` satisfies `Simple` for all horizontal conditions below `ω₂`. -/
theorem simple_hor_cond (d : ChainData M)
    {i p : ZFSet.{u}} (hi : i ∈ aleph2In M.carrier) (hiδ : i ∈ d.δ)
    (hp : p ∈ (d.horPoset hiδ).P) : Simple M.carrier p := by
  obtain ⟨r, hr, q, hq, rfl⟩ := CaptureJoint.mem_points.mp hp
  have hrv := (d.realIter hiδ).mem_iff.mp hr
  have hqp := (System.mem_poset.mp hq).1
  have h_r_sub : r ⊆ ZFSet.prod (aleph2In M.carrier)
      (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := fun z hz ↦ by
    have hz' := hrv.sub hz
    obtain ⟨α, hα, e, he, rfl⟩ := ZFSet.mem_prod.mp hz'
    have hα2 : α ∈ aleph2In M.carrier := isOrdinal_aleph2In.mem_trans (hrv.bound
      (mem_dom.mpr ⟨e, hz⟩)) hi
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    exact ZFSet.pair_mem_prod.mpr ⟨hα2, ZFSet.pair_mem_prod.mpr
      ⟨omega_subset_aleph1In hn, hξ⟩⟩
  have h_r_cnt : IsCountableIn M.carrier r := by
    have hfn := hrv.fn
    let g := ZFSet.pairSep (fun z α ↦ ∃ e ∈ M.carrier, z = ZFSet.pair α e) r (dom r)
    have hgm : g ∈ M.carrier := pairSep_mem (by
      have hdom := dom_mem hrv.mem
      have h : Definable2 M.carrier (fun z α ↦ ∃ e ∈ M.carrier, z = ZFSet.pair α e) := by zfdef
      exact h) hrv.mem (dom_mem hrv.mem)
    refine isCountableIn_of_hasInjectionIn hrv.mem (dom_mem hrv.mem) ⟨g, hgm, ?_⟩ hrv.countable
    refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ α _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨α, e, rfl⟩ := hfn.1 z hz
      have hem : e ∈ M.carrier := snd_pair α e ▸ snd_mem (TransitiveModel.trans hrv.mem hz)
      exact ⟨α, Filling.pair_mem_pairSep.mpr ⟨hz, mem_dom.mpr ⟨e, hz⟩, e, hem, rfl⟩,
        fun α' hα' ↦ by
          obtain ⟨e', -, he'⟩ := (Filling.pair_mem_pairSep.mp hα').2.2
          exact (ZFSet.pair_inj.mp he').1.symm⟩
    · obtain ⟨e₁, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨e₂, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      exact congrArg (ZFSet.pair α) (hfn.2 α e₁ e₂ hz₁ hz₂)
  have h_q_sub : q ⊆ ZFSet.prod (aleph2In M.carrier) (aleph1In M.carrier) := fun z hz ↦ by
    have hqa := (d.S.mem_patterns.mp hqp).1
    have hz' := ((mem_assignments d.κ_mem).mp hqa).2.1 hz
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz'
    have hα_od := (System.mem_poset.mp hq).2 (mem_dom.mpr ⟨n, hz⟩)
    obtain ⟨β, hβ, rfl⟩ := mem_oddSet.mp hα_od
    have hβ2 := isOrdinal_aleph2In.mem_trans hβ hi
    have hα2 : oddIdx β ∈ aleph2In M.carrier :=
      oddIdx_mem_limit isLimitOrdinal_aleph2In hβ2
    exact ZFSet.pair_mem_prod.mpr ⟨hα2, omega_subset_aleph1In hn⟩
  have h_q_cnt : IsCountableIn M.carrier q :=
    assignment_countable d.κ_mem (d.S.mem_patterns.mp hqp).1
  have hsr := simple_real_cond hrv.mem h_r_sub h_r_cnt
  have hsq := simple_disc_cond (d.S.internal hqp) h_q_sub h_q_cnt
  unfold CaptureJoint.pack
  split_ifs
  · exact .ordinal (isOrdinal_aleph2In.mem_trans ZFSet.omega_zero
      (isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In))
  · exact hsr.pair hsq

/-- Every pattern condition in `d.patPoset` is `Simple`. -/
theorem simple_pat_cond_of_tok (d : ChainData M)
    (htok_sub : d.tokSet ⊆ powersetIn M.carrier (aleph1In M.carrier))
    {i t : ZFSet.{u}} (hiδ : i ∈ d.δ) (ht : t ∈ (d.patPoset hiδ).P) :
    Simple M.carrier t := by
  have htp := (System.mem_poset.mp ht).1
  have hta := (d.tokSys.mem_patterns.mp htp).1
  have hsub : t ⊆ ZFSet.prod (powersetIn M.carrier (aleph1In M.carrier)) (aleph1In M.carrier) :=
    fun z hz ↦ by
      obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp
        (((mem_assignments d.tokSys.coords).mp hta).2.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨htok_sub hx, omega_subset_aleph1In hn⟩
  exact simple_pat_cond (d.tokSys.internal htp) hsub
    (assignment_countable d.tokSys.coords hta)

end TopologyByExample.Forcing.CaptureSymmetry
