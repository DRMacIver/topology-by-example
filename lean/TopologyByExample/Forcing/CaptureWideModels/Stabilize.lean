/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.TailRecurrence

/-!
# Soundness, discrepancy, and Borel projection at wide limits

Using the tail-restricted recurrence from `TailRecurrence`, we prove
that at every generic pattern `H` on the tail `κ \ i` there is a
countable rank `α` at which the ground approximation is closed along
`H`. We adapt the monotonicity, soundness, propagation, exclusion, and
completeness arguments of `CaptureBorel/{Invariant,Failure}` to the
fixed tail generic, obtaining the wide limit theorem for Borel
projections.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureTraces CaptureEvents CapturePatterns CaptureRank
open CaptureLocate CaptureRecurrence CaptureProjection CaptureWide CaptureStart
open CaptureIteration CaptureIteration.Plan
open CaptureVertices (smaller sub_stage)

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i j k δ f p q r a b u w s t T E F Z d n m l A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

/-- An element of `M` that is generic for `I.poset` over `M[H]` gives an `M`-generic pair. -/
theorem happens_joint_of_seen (I : C.Iter f i) {hI : Safe I}
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hE : Borel I.augmented X m E)
    (hH : IsGeneric (C.sys.tail I.mem) H) {t : ZFSet.{u}}
    (ht : t ∈ tuples M.carrier X m) :
    ∃ F, Borel I.poset X m F ∧
      ∀ G, IsGeneric (I.poset.lift (subset_genericExtension (C.sys.tail I.mem) hH.one_mem) :
        ForcingPoset (M.extend _ hH).carrier) G →
        (Happens E (joint G H) t ↔ Happens F G t) := by
  obtain ⟨y, hy, F, hF, hreads⟩ := read_borel hI hx hm hE hH
  refine ⟨F, hF, fun G hG ↦ ?_⟩
  have hG' := generic_ground hG
  have hys : y ⊆ System.total hH := System.sub_total hH hy
  have hseen := hreads.seen (hH.subset hy) (System.total_function hH) hys hG'
    (tuples_mem _ hx _ (trans omega_mem hm)) ht hF.toCode
  refine Iff.trans ?_ hseen
  constructor
  · rintro ⟨a, ha, hat⟩
    obtain ⟨a', ha', _, -, hpair⟩ := ZFSet.mem_prod.mp (hE.toCode.sub hat)
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨p, hp', w, hw', rfl⟩ := ZFSet.mem_prod.mp ha'
    obtain ⟨hp, hw⟩ := mem_joint.mp ha
    obtain ⟨v, hv, hvw, -⟩ := hH.directed hw hy
    refine ⟨p, hp, v, hH.subset hv, System.sub_total hH hv, ?_⟩
    exact hE.toCode.forces (hE.toCode.down (prodPoset_le_iff.mpr ⟨.refl (hG'.subset hp), hvw⟩) hat)
  · rintro ⟨p, hp, w, hw, hws, hf⟩
    have hwH : w ∈ H := (System.mem_iff_sub_total hH hw).mpr hws
    obtain ⟨a, ha, hat⟩ := hf.truth hE.mem (trans (tuples_mem _ hx _ (trans omega_mem hm)) ht)
      (swap_joint hH hG) (mem_joint.mpr ⟨hp, hwH⟩)
    exact ⟨a, ha, hat⟩

/-- Pure projection is monotone for implications from a Borel event to any open code
that hold along a fixed tail generic. -/
theorem rho_imp_tail (I₁ : C.Iter f i) (I₂ : C.Iter f j) (hij : i ⊆ j)
    (hsound : C.Sound f j)
    (hI₂ : Safe I₂) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hE : Borel I₂.augmented X m E) (hF : Code I₂.augmented (tuples M.carrier X m) F)
    (hH₁ : IsGeneric (C.sys.tail I₁.mem) H) {t : ZFSet.{u}}
    (ht : t ∈ tuples M.carrier X m)
    (himp : ∀ G, IsGeneric (I₂.poset.lift
      (subset_genericExtension (C.sys.tail I₂.mem) (restrictTail_generic I₁ I₂ hij hH₁).one_mem) :
      ForcingPoset (M.extend _ (restrictTail_generic I₁ I₂ hij hH₁)).carrier) G →
      Happens E (joint G (restrictTail I₁ I₂ H)) t →
      Happens F (joint G (restrictTail I₁ I₂ H)) t) :
    ∀ G, IsGeneric (I₁.poset.lift (subset_genericExtension (C.sys.tail I₁.mem) hH₁.one_mem) :
      ForcingPoset (M.extend _ hH₁).carrier) G →
      Happens (C.rho f i j (tuples M.carrier X m) E) (joint G H) t →
      Happens (C.rho f i j (tuples M.carrier X m) F) (joint G H) t := by
  let H₂ := restrictTail I₁ I₂ H
  have hH₂ := restrictTail_generic I₁ I₂ hij hH₁
  let W₂ := M.extend _ hH₂
  have hfix₂ : FixedCounts M.carrier W₂.carrier := hI₂.prepared.fixed hH₂
  have hv₂ : M.carrier ⊆ W₂.carrier := hfix₂.sub
  let Q := I₂.poset.lift hv₂
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨y₁, hy₁, E₀, hE₀, hrE⟩ := read_borel hI₂ hx hm hE hH₂
  have hsub_s : System.total hH₂ ⊆ System.total hH₁ := by
    have htot : System.total hH₂ = restrict (System.total hH₁) (C.κ \ j) :=
      System.total_project hH₁ (sdiff_mem C.sys.coords I₂.mem) (tail_sub hij)
    rw [htot]
    exact fun _ hz ↦ (mem_restrict.mp hz).1
  have hy₁s : y₁ ⊆ System.total hH₁ := (System.sub_total hH₂ hy₁).trans hsub_s
  let DF := ZFSet.sep (fun q ↦ ∃ w ∈ genericSet (C.sys.tail I₂.mem) H₂,
    CaptureEvents.Forces I₂.augmented F (ZFSet.pair q w) t) I₂.poset.P
  have hDF_mem : DF ∈ W₂.carrier := by
    let gset := genericSet (C.sys.tail I₂.mem) H₂
    have hgn : gset ∈ W₂.carrier := genericSet_mem_genericExtension _ hH₂.toIsFilter
    have hF' := hF.mem
    have hP' := I₂.augmented.P_mem
    have ht' := trans hT ht
    let SF := ZFSet.sep (fun a ↦ CaptureEvents.Forces I₂.augmented F a t) I₂.augmented.P
    have hSF : SF ∈ M.carrier := sep_mem_of_definable (by zfdef [def_forces I₂.augmented]) hP'
    have hSFW : SF ∈ W₂.carrier := hv₂ hSF
    have hDF_eq : DF = ZFSet.sep (fun q ↦ ∃ w ∈ gset, ZFSet.pair q w ∈ SF) I₂.poset.P :=
      ZFSet.ext fun q ↦ by
        simp only [DF, SF, ZFSet.mem_sep]
        exact and_congr_right fun hq ↦ exists_congr fun w ↦ and_congr_right fun hw ↦
          ⟨fun hf ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hH₂.subset ((mem_genericSet hH₂.subset).mp hw)⟩,
            hf⟩, fun h ↦ h.2⟩
    rw [hDF_eq]
    have hDF_def : Definable1 W₂.carrier (fun q ↦ ∃ w ∈ gset, ZFSet.pair q w ∈ SF) :=
      (DefinablePred.ex' (P := fun w ρ ↦ w ∈ gset ∧ ZFSet.pair (ρ 0) w ∈ SF)
        ((DefinablePred.mem_const hgn 0).and
          (DefinablePred.mem' (DefTerm.pair (DefTerm.var 1) (DefTerm.var 0))
            (DefTerm.const hSFW)))).of_iff fun _ _ ↦
        ⟨fun ⟨w, _, hw, h⟩ ↦ ⟨w, hw, h⟩, fun ⟨w, hw, h⟩ ↦ ⟨w, trans hgn hw, hw, h⟩⟩
    exact sep_mem_of_definable hDF_def (hv₂ I₂.poset.P_mem)
  have hDF_sub : DF ⊆ Q.P := ZFSet.sep_subset
  have hDF_down : ∀ q r, Q.Le q r → r ∈ DF → q ∈ DF := by
    intro q r hle hr
    obtain ⟨hrP, w, hw, hf⟩ := ZFSet.mem_sep.mp hr
    have hw' := (mem_genericSet hH₂.subset).mp hw
    refine ZFSet.mem_sep.mpr ⟨hle.mem_left, w, hw, hf.mono ?_⟩
    exact prodPoset_le_iff.mpr ⟨hle, .refl (hH₂.subset hw')⟩
  obtain ⟨B, hB, hBsub, hBmax⟩ := exists_max_antichain_in_subset Q hDF_mem hDF_sub
  obtain ⟨hBm, hBant⟩ := (mem_antichainsIn Q).mp hB
  have hBM : B ∈ M.carrier := hfix₂.old _ I₂.poset.P_mem _ hBm hBant.1 (hI₂.stays hH₂ _ hBm hBant)
  have hsup_imp : ∀ p ∈ I₂.poset.P,
      I₂.Supported (System.total hH₁) E p t → I₂.Supported (System.total hH₁) F p t := by
    intro p hp hsupE
    have hfE := (hrE.support (hH₂.subset hy₁) (System.total_function hH₁) hy₁s hp ht).mp hsupE
    have hBdense : ∀ q ∈ I₂.poset.P, I₂.poset.Le q p →
        ∃ r ∈ I₂.poset.P, I₂.poset.Le r q ∧ ∃ b ∈ B, I₂.poset.Le r b := by
      intro q hq hqp
      obtain ⟨r₀, hr₀, hr₀q, har₀⟩ := hfE q hq hqp
      obtain ⟨G₂, hG₂, hr₀G₂⟩ := exists_generic W₂ Q hr₀
      have hG₂' := generic_ground hG₂
      have hqG₂ : q ∈ G₂ := hG₂'.upward hr₀G₂ hq hr₀q
      have hseenE : I₂.Seen (System.total hH₂) E G₂ t :=
        (hrE.seen (hH₂.subset hy₁) (System.total_function hH₂)
          (System.sub_total hH₂ hy₁) hG₂' hT ht hE₀.toCode).mpr ⟨r₀, hr₀G₂, har₀⟩
      obtain ⟨a, ha, w, hw, hws, hfa⟩ := hseenE
      have hwH : w ∈ H₂ := (System.mem_iff_sub_total hH₂ hw).mpr hws
      have hevE : Happens E (joint G₂ H₂) t :=
        hfa.truth hE.mem (trans hT ht) (swap_joint hH₂ hG₂) (mem_joint.mpr ⟨ha, hwH⟩)
      obtain ⟨z, hz, haz⟩ := himp G₂ hG₂ hevE
      obtain ⟨z', hz', _, -, hpair⟩ := ZFSet.mem_prod.mp (hF.sub haz)
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hpair
      obtain ⟨u, -, v, -, rfl⟩ := ZFSet.mem_prod.mp hz'
      obtain ⟨hu, hv⟩ := mem_joint.mp hz
      obtain ⟨s₀, hs₀, hsu, hsq⟩ := hG₂'.directed hu hqG₂
      have hsDF : s₀ ∈ DF := ZFSet.mem_sep.mpr
        ⟨hG₂'.subset hs₀, v, (mem_genericSet hH₂.subset).mpr hv,
          hF.forces (hF.down (prodPoset_le_iff.mpr ⟨hsu, .refl (hH₂.subset hv)⟩) haz)⟩
      obtain ⟨b, hb, r, hr, hrs, hrb⟩ := hBmax s₀ hsDF
      exact ⟨r, hr, hrs.trans hsq, b, hb, hrb⟩
    refine (I₂.supported_iff hp ((pattern_of_generic hH₁).tail I₁.mem I₂.mem hij)
      hsound (trans hT ht) hF).mpr ?_
    intro K' hK' hpK'
    have hP := I₂.poset.P_mem
    have hdef : Definable1 M.carrier fun r ↦ ∃ b ∈ B, I₂.poset.Le r b := by
      zfdef [le_def I₂.poset]
    obtain ⟨r, hr, ⟨b, hb, hrb⟩, -⟩ := hK'.meets_definable_denseBelow hpK' hdef
      fun q hq hqp ↦ hBdense q hq hqp
    obtain ⟨-, w, hw, hfb⟩ := ZFSet.mem_sep.mp (hBsub hb)
    have hw' := (mem_genericSet hH₂.subset).mp hw
    exact ⟨r, hr, w, hH₂.subset hw', (System.sub_total hH₂ hw').trans hsub_s,
      hfb.mono (prodPoset_le_iff.mpr ⟨hrb, .refl (hH₂.subset hw')⟩)⟩
  intro G₁ hG₁ hrho
  have hG₁' := generic_ground hG₁
  rw [I₁.happens_rho I₂ hij hG₁' hH₁ ht] at hrho ⊢
  obtain ⟨p, hp, hg, hm', hsup⟩ := hrho
  exact ⟨p, hp, hg, hm', hsup_imp p hp hsup⟩

/-- Closure of an array along a fixed tail generic `H`. -/
def StableTail (I : C.Iter f i) (K : C.Iter f δ) (h : Cuts M.carrier i δ x)
    (T : ZFSet.{u}) (R : Step M.carrier) (H : Set ZFSet.{u})
    (hH : IsGeneric (C.sys.tail I.mem) H) (A t : ZFSet.{u}) : Prop :=
  ∀ n, ∀ hn : n ∈ ZFSet.omega,
    ∀ G, IsGeneric ((K.stage (apply x n) (h.inside n hn)).poset.lift
      (subset_genericExtension (C.sys.tail (K.stage (apply x n) (h.inside n hn)).mem)
        (restrictTail_generic I (K.stage (apply x n) (h.inside n hn)) (h.lower hn) hH).one_mem) :
      ForcingPoset (M.extend _
        (restrictTail_generic I (K.stage (apply x n) (h.inside n hn)) (h.lower hn) hH)).carrier) G →
      Happens (R.out A n) (joint G (restrictTail I (K.stage (apply x n) (h.inside n hn)) H)) t →
      Happens ((orders K h).layer T A n)
        (joint G (restrictTail I (K.stage (apply x n) (h.inside n hn)) H)) t

/-- Lower bound of one array by another along a fixed tail generic `H`. -/
def BelowTail (I : C.Iter f i) (K : C.Iter f δ) (h : Cuts M.carrier i δ x)
    (T : ZFSet.{u}) (H : Set ZFSet.{u}) (hH : IsGeneric (C.sys.tail I.mem) H)
    (A B t : ZFSet.{u}) : Prop :=
  ∀ n, ∀ hn : n ∈ ZFSet.omega,
    ∀ G, IsGeneric ((K.stage (apply x n) (h.inside n hn)).poset.lift
      (subset_genericExtension (C.sys.tail (K.stage (apply x n) (h.inside n hn)).mem)
        (restrictTail_generic I (K.stage (apply x n) (h.inside n hn)) (h.lower hn) hH).one_mem) :
      ForcingPoset (M.extend _
        (restrictTail_generic I (K.stage (apply x n) (h.inside n hn)) (h.lower hn) hH)).carrier) G →
      Happens ((orders K h).layer T A n)
        (joint G (restrictTail I (K.stage (apply x n) (h.inside n hn)) H)) t →
      Happens ((orders K h).layer T B n)
        (joint G (restrictTail I (K.stage (apply x n) (h.inside n hn)) H)) t

/-- Along a fixed tail generic, closure is equivalent to inactivity in the ground tables. -/
theorem stableTail_iff (I : C.Iter f i) {h : Cuts M.carrier i δ x} {R : Step M.carrier}
    {Htable poolT incT α : ZFSet.{u}}
    (hreg : Regular (orders K h) X m R Htable)
    (hH : IsGeneric (C.sys.tail I.mem) H)
    (hp : ∀ n ∈ ZFSet.omega, apply poolT n = (orders K h).pool n)
    (hi : ∀ α ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
      apply incT (ZFSet.pair α n) = increment (orders K h) (tuples M.carrier X m) R Htable α n)
    (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m) :
    StableTail I K h (tuples M.carrier X m) R H hH (apply Htable α) t ↔
      ¬ ActiveTab poolT incT (System.total hH) α t := by
  constructor
  · rintro hs ⟨n, hn, hm'⟩
    let J := K.stage (apply x n) (h.inside n hn)
    let Hn := restrictTail I J H
    have hHn := restrictTail_generic I J (h.lower hn) hH
    have hv := subset_genericExtension (C.sys.tail J.mem) hHn.one_mem
    obtain ⟨p, hp', hat⟩ := (movesTab_iff_portion I hH hp hi hα hn ht).mp hm'
    obtain ⟨G, hG, hpG⟩ := exists_generic (M.extend _ hHn) (J.poset.lift hv) hp'
    have hG' := generic_ground hG
    have hinc : Happens (increment (orders K h) (tuples M.carrier X m) R Htable α n)
        (joint G Hn) t :=
      (happens_portion hG'.toIsFilter ht).mp ⟨p, hpG, hat⟩
    obtain ⟨h1, h2⟩ := (hreg.change hα hn (swap_joint hHn hG) ht).mp hinc
    exact h2 (hs n hn G hG h1)
  · intro hn n hi' G hG hh
    by_contra hc
    let J := K.stage (apply x n) (h.inside n hi')
    let Hn := restrictTail I J H
    have hHn := restrictTail_generic I J (h.lower hi') hH
    have hG' := generic_ground hG
    have hinc : Happens (increment (orders K h) (tuples M.carrier X m) R Htable α n)
        (joint G Hn) t :=
      (hreg.change hα hi' (swap_joint hHn hG) ht).mpr ⟨hh, hc⟩
    obtain ⟨p, hpG, hat⟩ := (happens_portion hG'.toIsFilter ht).mpr hinc
    exact hn ⟨n, hi', (movesTab_iff_portion I hH hp hi hα hi' ht).mpr ⟨p, hG'.subset hpG, hat⟩⟩

/-- Once closed along `H`, the approximation bounds all later stages along `H`. -/
theorem boundTail (I : C.Iter f i) {h : Cuts M.carrier i δ x}
    {ht : tuples M.carrier X m ∈ M.carrier} {hd : D ∈ M.carrier} {Htable α : ZFSet.{u}}
    (hsound : C.Sound f δ)
    (hreg : Regular (orders K h) X m (step K h ht hd) Htable)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hSafe : ∀ n, ∀ hn : n ∈ ZFSet.omega, Safe (K.stage (apply x n) (h.inside n hn)))
    (hH : IsGeneric (C.sys.tail I.mem) H)
    (_hA : A ∈ M.carrier) (hAg : Good (orders K h) X m A)
    (ht' : t ∈ tuples M.carrier X m)
    (hs : StableTail I K h (tuples M.carrier X m) (step K h ht hd) H hH A t)
    (hα : α ∈ aleph1In M.carrier) :
    BelowTail I K h (tuples M.carrier X m) H hH (apply Htable α) A t := by
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα n hn G hG hh
    obtain ⟨β, hβ, hb⟩ := (hreg.interpret hα hn).mp hh
    have hv := smaller hα hβ
    apply hs n hn G hG
    rcases happens_step.mp hb with ⟨F, hF, hf⟩ | hback
    · exact happens_step.mpr (.inl ⟨F, hF, hf⟩)
    refine happens_step.mpr (.inr ?_)
    let J₁ := K.stage (apply x n) (h.inside n hn)
    let J₂ := K.stage (apply x (insert n n)) (h.inside _ (next_nat hn))
    have hstep := h.step n hn
    have hH₁ := restrictTail_generic I J₁ (h.lower hn) hH
    have heq_tail : restrictTail J₁ J₂ (restrictTail I J₁ H) = restrictTail I J₂ H :=
      C.sys.project_project (sdiff_mem C.sys.coords J₂.mem) (sdiff_mem C.sys.coords J₁.mem)
        (tail_sub hstep)
    refine rho_imp_tail J₁ J₂ hstep (hsound.cut (K.ord.isTransitive _ (h.inside _ (next_nat hn))))
      (hSafe _ (next_nat hn)) hx hm
      (hreg.good hv _ (next_nat hn)) (hAg _ (next_nat hn)).toCode hH₁ ht' ?_ G hG hback
    intro G₂ hG₂ hh₂
    have hprev := ih β hβ hv (insert n n) (next_nat hn)
    have hG₂' : IsGeneric (J₂.poset.lift (subset_genericExtension (C.sys.tail J₂.mem)
        (restrictTail_generic I J₂ (h.lower (next_nat hn)) hH).one_mem) :
        ForcingPoset (M.extend _ (restrictTail_generic I J₂ (h.lower (next_nat hn)) hH)).carrier)
        G₂ := by
      have hmem : ∀ (H' H'' : Set ZFSet.{u}) (h1 : IsGeneric (C.sys.tail J₂.mem) H')
          (h2 : IsGeneric (C.sys.tail J₂.mem) H''), H' = H'' →
          IsGeneric (J₂.poset.lift (subset_genericExtension (C.sys.tail J₂.mem) h1.one_mem) :
            ForcingPoset (M.extend _ h1).carrier) G₂ →
          IsGeneric (J₂.poset.lift (subset_genericExtension (C.sys.tail J₂.mem) h2.one_mem) :
            ForcingPoset (M.extend _ h2).carrier) G₂ := by
        rintro _ _ _ _ rfl h; exact h
      exact hmem _ _ _ _ heq_tail hG₂
    simpa only [heq_tail] using hprev G₂ hG₂' (by simpa only [heq_tail] using hh₂)

/-- Along a fixed tail generic, activity persists downwards in ordinal rank. -/
theorem persistentTail (I : C.Iter f i) {h : Cuts M.carrier i δ x}
    {ht : tuples M.carrier X m ∈ M.carrier} {hd : D ∈ M.carrier} {Htable poolT incT : ZFSet.{u}}
    (hsound : C.Sound f δ)
    (hreg : Regular (orders K h) X m (step K h ht hd) Htable)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hI : Safe I)
    (hSafe : ∀ n, ∀ hn : n ∈ ZFSet.omega, Safe (K.stage (apply x n) (h.inside n hn)))
    (hH : IsGeneric (C.sys.tail I.mem) H)
    (hp : ∀ n ∈ ZFSet.omega, apply poolT n = (orders K h).pool n)
    (hi : ∀ α ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
      apply incT (ZFSet.pair α n) =
        increment (orders K h) (tuples M.carrier X m) (step K h ht hd) Htable α n) :
    Persistent (M.extend _ hH).carrier X m (ActiveTab poolT incT (System.total hH)) := by
  have hfix := hI.prepared.fixed hH
  intro β hβ α hα t htW hh
  rw [hfix.aleph1] at hβ
  have htM : t ∈ tuples M.carrier X m := by rwa [← tuples_ext hfix.sub hx hm]
  have hα' := smaller hβ hα
  by_contra hna
  have hsα := (stableTail_iff I hreg hH hp hi hα' htM).mpr hna
  have hA := apply_mem hreg.mem (trans aleph1In_mem hα')
  have hbound := boundTail I hsound hreg hx hm hSafe hH hA (hreg.good hα') htM hsα hβ
  refine (stableTail_iff I hreg hH hp hi hβ htM).mp ?_ hh
  intro n hn G hG hout
  have hstep_imp : Happens ((step K h ht hd).out (apply Htable α) n)
      (joint G (restrictTail I (K.stage (apply x n) (h.inside n hn)) H)) t := by
    rcases happens_step.mp hout with ⟨F, hF, hf⟩ | hback
    · exact happens_step.mpr (.inl ⟨F, hF, hf⟩)
    refine happens_step.mpr (.inr ?_)
    let J₁ := K.stage (apply x n) (h.inside n hn)
    let J₂ := K.stage (apply x (insert n n)) (h.inside _ (next_nat hn))
    have hH₁ := restrictTail_generic I J₁ (h.lower hn) hH
    have heq_tail : restrictTail J₁ J₂ (restrictTail I J₁ H) = restrictTail I J₂ H :=
      C.sys.project_project (sdiff_mem C.sys.coords J₂.mem) (sdiff_mem C.sys.coords J₁.mem)
        (tail_sub (h.step n hn))
    refine rho_imp_tail J₁ J₂ (h.step n hn)
      (hsound.cut (K.ord.isTransitive _ (h.inside _ (next_nat hn))))
      (hSafe _ (next_nat hn)) hx hm
      (hreg.good hβ _ (next_nat hn)) (hreg.good hα' _ (next_nat hn)).toCode hH₁ htM ?_ G hG hback
    intro G₂ hG₂ hh₂
    have hb := hbound (insert n n) (next_nat hn)
    have hG₂' : IsGeneric (J₂.poset.lift (subset_genericExtension (C.sys.tail J₂.mem)
        (restrictTail_generic I J₂ (h.lower (next_nat hn)) hH).one_mem) :
        ForcingPoset (M.extend _ (restrictTail_generic I J₂ (h.lower (next_nat hn)) hH)).carrier)
        G₂ := by
      have hmem : ∀ (H' H'' : Set ZFSet.{u}) (h1 : IsGeneric (C.sys.tail J₂.mem) H')
          (h2 : IsGeneric (C.sys.tail J₂.mem) H''), H' = H'' →
          IsGeneric (J₂.poset.lift (subset_genericExtension (C.sys.tail J₂.mem) h1.one_mem) :
            ForcingPoset (M.extend _ h1).carrier) G₂ →
          IsGeneric (J₂.poset.lift (subset_genericExtension (C.sys.tail J₂.mem) h2.one_mem) :
            ForcingPoset (M.extend _ h2).carrier) G₂ := by
        rintro _ _ _ _ rfl h; exact h
      exact hmem _ _ _ _ heq_tail hG₂
    simpa only [heq_tail] using hb G₂ hG₂' (by simpa only [heq_tail] using hh₂)
  have hlay := hsα n hn G hG hstep_imp
  obtain ⟨γ, hγ, hv⟩ := (hreg.interpret hα' hn).mp hlay
  exact (hreg.interpret hβ hn).mpr ⟨γ, sub_stage hβ hα hγ, hv⟩

/-- Simultaneous stabilization at a countable rank along a fixed tail generic. -/
theorem stabilizesTail (I : C.Iter f i) {h : Cuts M.carrier i δ x}
    {ht : tuples M.carrier X m ∈ M.carrier} {hd : D ∈ M.carrier} {Htable : ZFSet.{u}}
    (hsound : C.Sound f δ)
    (hreg : Regular (orders K h) X m (step K h ht hd) Htable)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hI : Safe I)
    (hSafe : ∀ n, ∀ hn : n ∈ ZFSet.omega, Safe (K.stage (apply x n) (h.inside n hn)))
    (htrace : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G,
      ∀ hg : IsGeneric (K.stage (apply x n) (h.inside n hn)).augmented G,
      TraceCCC (M.extend _ hg).carrier X)
    (hH : IsGeneric (C.sys.tail I.mem) H) :
    ∃ α ∈ aleph1In M.carrier, ∀ t ∈ tuples M.carrier X m,
      StableTail I K h (tuples M.carrier X m) (step K h ht hd) H hH (apply Htable α) t := by
  obtain ⟨poolT, hp_mem, incT, hi_mem, hp, hi⟩ := build_tables hreg.toApprox
  have hfix := hI.prepared.fixed hH
  have hdef := def_activeTab (hfix.sub hp_mem) (hfix.sub hi_mem) (System.total_mem hH)
  have hper := persistentTail I hsound hreg hx hm hI hSafe hH hp hi
  obtain ⟨α, hα, hstop⟩ := stop (hfix.sub hx) hm hdef hper fun l hl g hg ↦ by
    obtain ⟨β, hβ, hh⟩ := thin_activeTab (K := K) (h := h) (R := step K h ht hd)
      (Htable := Htable) (poolT := poolT) (incT := incT)
      I hreg hx hm hl hI hH hp hi hp_mem hi_mem hSafe htrace hg
    exact ⟨β, hβ, hh β hβ (fun _ h ↦ h)⟩
  rw [hfix.aleph1] at hα
  exact ⟨α, hα, fun t ht' ↦ (stableTail_iff I hreg hH hp hi hα ht').mpr
    (hstop t (by rwa [tuples_ext hfix.sub hx hm]))⟩

end TopologyByExample.Forcing.CaptureWideModels
