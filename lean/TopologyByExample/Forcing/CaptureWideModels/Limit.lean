/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.Stabilize

/-!
# Borel projections at limit stages of a wide iteration

Fixing a tail generic `H` at a starting cut `i < δ`, we pick a
countable rank `α` from `stabilizesTail` so that the ground
approximation `A = apply Htable α` is closed along `H`. Soundness and
discrepancy arguments adapted from `CaptureBorel/{Invariant,Failure}`
then identify `A` at cut `i` with the projected countable union along
every generic pair `(G, H)`. Induction on ordinary named events yields
the full wide limit projection theorem.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureTraces CaptureEvents CapturePatterns CaptureRank
open CaptureLocate CaptureRecurrence CaptureProjection CaptureWide CaptureStart
open CaptureIteration CaptureIteration.Plan
open CaptureVertices (smaller)

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i j k δ f p q r a b u w s t T E F Z d n m l A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

/-- Monotonicity of `C.rho` for general `M`-generic implications between open codes. -/
theorem rho_mono_wide (I : C.Iter f i) (K : C.Iter f δ) (hi : i ⊆ δ)
    (hT : T ∈ M.carrier) (ht : t ∈ T)
    (he : Code K.augmented T E) (hf : Code K.augmented T F)
    (h : ∀ H', IsGeneric K.augmented H' → Happens E H' t → Happens F H' t)
    (hg : IsGeneric I.augmented G) :
    Happens (C.rho f i δ T E) G t → Happens (C.rho f i δ T F) G t :=
  I.rho_imp K hi hg hT ht he hT ht hf h

/-- Negation preserves Borel names. -/
theorem borel_not {P : ForcingPoset M.carrier} (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel P X m E) : Borel P X m (opposite P (tuples M.carrier X m) E) := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hv
  refine Borel.of_happens (opposite_code P ht he.mem) hx hm fun G hg ↦ ?_
  have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  exact ((he.happens hx hm hg).not (hs hx) (hs hv)).of_iff fun t ht' ↦ by
    rw [tuples_ext hs hx hm] at ht'
    exact (happens_opposite ht he.toCode hg ht').symm

/-- Soundness of the ground approximation along a fixed tail generic `H`. -/
theorem sound_tail (I : C.Iter f i) (K : C.Iter f δ)
    {h : Cuts M.carrier i δ x} {ht : tuples M.carrier X m ∈ M.carrier}
    {hd : D ∈ M.carrier} {Htable α : ZFSet.{u}}
    (hsound : C.Sound f δ) (hmix : Mixing K)
    (hreg : Regular (orders K h) X m (step K h ht hd) Htable)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hSafe : ∀ n, ∀ hn : n ∈ ZFSet.omega, Safe (K.stage (apply x n) (h.inside n hn)))
    (he : ∀ F ∈ D, Code K.poset (tuples M.carrier X m) F)
    (hH : IsGeneric (C.sys.tail I.mem) H)
    (hα : α ∈ aleph1In M.carrier) :
    ∀ n, ∀ hn : n ∈ ZFSet.omega,
      ∀ G, IsGeneric ((K.stage (apply x n) (h.inside n hn)).poset.lift
        (subset_genericExtension (C.sys.tail (K.stage (apply x n) (h.inside n hn)).mem)
          (restrictTail_generic I (K.stage (apply x n) (h.inside n hn)) (h.lower hn) hH).one_mem) :
        ForcingPoset (M.extend _
          (restrictTail_generic I (K.stage (apply x n) (h.inside n hn)) (h.lower hn) hH)).carrier) G
        →
        ∀ t ∈ tuples M.carrier X m,
          Happens ((orders K h).layer (tuples M.carrier X m) (apply Htable α) n)
            (joint G (restrictTail I (K.stage (apply x n) (h.inside n hn)) H)) t →
          Happens (projected K (apply x n) (tuples M.carrier X m) (ZFSet.sUnion D))
            (joint G (restrictTail I (K.stage (apply x n) (h.inside n hn)) H)) t := by
  have hu := Code.union hd he
  have hplain := plain_code (C.sys.tail K.mem) ht hu
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα n hn G hG t ht' hh
    obtain ⟨β, hβ, hb⟩ := (hreg.interpret hα hn).mp hh
    have hv := smaller hα hβ
    let J₁ := K.stage (apply x n) (h.inside n hn)
    have hH₁ := restrictTail_generic I J₁ (h.lower hn) hH
    have hG₁ := swap_joint hH₁ hG
    rcases happens_step.mp hb with ⟨F, hF, hf⟩ | hback
    · exact rho_mono_wide J₁ K (K.ord.isTransitive _ (h.inside n hn)) ht ht'
        (plain_code (C.sys.tail K.mem) ht (he F hF)) hplain
        (fun H' _ hp ↦ by
          obtain ⟨a, ha, hat⟩ := hp
          obtain ⟨u, _, w, hw', heqa⟩ := (by
            obtain ⟨z', hz', _, -, heq⟩ := ZFSet.mem_prod.mp
              ((plain_code (C.sys.tail K.mem) ht (he F hF)).sub hat)
            obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp heq
            obtain ⟨p', hp', w', hw', rfl⟩ := ZFSet.mem_prod.mp hz'
            exact ⟨p', hp', w', hw', rfl⟩ : ∃ u ∈ K.poset.P,
              ∃ w ∈ (C.sys.tail K.mem).P, a = ZFSet.pair u w)
          subst a
          have hp' := (at_plain (he F hF) hw').mp hat
          exact ⟨ZFSet.pair u w, ha, (at_plain hu hw').mpr (ZFSet.mem_sUnion.mpr ⟨F, hF, hp'⟩)⟩)
        hG₁ hf
    let J₂ := K.stage (apply x (insert n n)) (h.inside _ (next_nat hn))
    have hstep := h.step n hn
    have hjk := K.ord.isTransitive _ (h.inside _ (next_nat hn))
    have hproj_code : Code J₂.augmented (tuples M.carrier X m)
        (projected K (apply x (insert n n)) (tuples M.carrier X m) (ZFSet.sUnion D)) :=
      J₂.rho_code K ht hplain.mem
    have heq_tail : restrictTail J₁ J₂ (restrictTail I J₁ H) = restrictTail I J₂ H :=
      C.sys.project_project (sdiff_mem C.sys.coords J₂.mem) (sdiff_mem C.sys.coords J₁.mem)
        (tail_sub hstep)
    have hnext : Happens (C.rho f (apply x n) (apply x (insert n n)) (tuples M.carrier X m)
        (projected K (apply x (insert n n)) (tuples M.carrier X m) (ZFSet.sUnion D)))
        (joint G (restrictTail I J₁ H)) t := by
      refine rho_imp_tail J₁ J₂ hstep (hsound.cut hjk) (hSafe _ (next_nat hn)) hx hm
        (hreg.good hv _ (next_nat hn)) hproj_code hH₁ ht' ?_ G hG hback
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
      simpa only [heq_tail] using hprev G₂ hG₂' t ht' (by simpa only [heq_tail] using hh₂)
    exact (hmix.rho_compose J₁ J₂ hstep hjk hsound ht ht' hplain hG₁).mp hnext

/-- Failure of the wide approximation at one cut. -/
def failsWide (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (T A n : ZFSet.{u}) :=
  C.neg f (apply x n) T ((orders K h).layer T A n)

/-- Wide failure is read by taking a complement. -/
theorem failsWide_eq (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (hn : n ∈ ZFSet.omega) :
    failsWide K h T A n =
      opposite (K.stage _ (h.inside _ hn)).augmented T ((orders K h).layer T A n) :=
  (K.stage _ (h.inside _ hn)).neg_eq

/-- Wide failure forms a thread suitable for fusion. -/
theorem failuresWide (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (ht : T ∈ M.carrier)
    (ha : A ∈ M.carrier) : Thread K i x T (failsWide K h T A) where
  cuts := h
  event_mem := fun _ hn ↦ C.neg_mem K.book (apply_mem h.mem hn) ht
    ((orders K h).layer_mem ht _ ha _ hn)
  event_def := by
    have hx := h.mem
    unfold Definable2 failsWide
    refine Def4.app (C.neg_def K.book) (.var 0) ?_ ?_ ?_ <;>
      zfdef [apply_def (V := M.carrier), apply_internal (V := M.carrier),
        (orders K h).def_layer ht, (orders K h).layer_mem ht]
  code := by
    intro n hn
    rw [failsWide_eq _ _ hn]
    exact opposite_code _ ht ((orders K h).layer_mem ht _ ha _ (trans omega_mem hn))

/-- Failure propagates forward along the fixed tail pattern `System.total hH`. -/
theorem propagate_tail (I : C.Iter f i) (K : C.Iter f δ)
    {h : Cuts M.carrier i δ x} {ht : tuples M.carrier X m ∈ M.carrier}
    {hd : D ∈ M.carrier} {A : ZFSet.{u}}
    (hsound : C.Sound f δ) (hans : ∀ n, ∀ hn : n ∈ ZFSet.omega,
      Answers (K.stage (apply x n) (h.inside n hn))
        (K.stage (apply x (insert n n)) (h.inside _ (next_nat hn))))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hSafe : ∀ n, ∀ hn : n ∈ ZFSet.omega, Safe (K.stage (apply x n) (h.inside n hn)))
    (hA : A ∈ M.carrier) (hAg : Good (orders K h) X m A)
    (hH : IsGeneric (C.sys.tail I.mem) H)
    {t : ZFSet.{u}} (ht' : t ∈ tuples M.carrier X m)
    (hs : StableTail I K h (tuples M.carrier X m) (step K h ht hd) H hH A t) :
    (failuresWide K h ht hA).Propagates (System.total hH) t := by
  intro n hn G hG hseen
  let J₁ := K.stage (apply x n) (h.inside n hn)
  let J₂ := K.stage (apply x (insert n n)) (h.inside _ (next_nat hn))
  have hstep := h.step n hn
  have hH₁ := restrictTail_generic I J₁ (h.lower hn) hH
  have hsub_s : System.total hH₁ ⊆ System.total hH := by
    have htot : System.total hH₁ = restrict (System.total hH) (C.κ \ apply x n) :=
      System.total_project hH (sdiff_mem C.sys.coords J₁.mem) (tail_sub (h.lower hn))
    rw [htot]
    exact fun _ hz ↦ (mem_restrict.mp hz).1
  have hfail₁ : Borel J₁.augmented X m (failsWide K h (tuples M.carrier X m) A n) := by
    rw [failsWide_eq K h hn]
    exact borel_not hx hm (hAg n hn)
  have hfail₂ : Code J₂.augmented (tuples M.carrier X m)
      (failsWide K h (tuples M.carrier X m) A (insert n n)) := by
    rw [failsWide_eq K h (next_nat hn)]
    exact opposite_code _ ht (hAg _ (next_nat hn)).mem
  have hrho_code := J₁.rho_code J₂ ht hfail₂.mem
  obtain ⟨y₁, hy₁, F₀, hF₀, hrF⟩ := read_borel (hSafe n hn) hx hm hfail₁ hH₁
  have hy₁s : y₁ ⊆ System.total hH := (System.sub_total hH₁ hy₁).trans hsub_s
  obtain ⟨p, hpG, hsup⟩ := hseen
  refine ⟨p, hpG, ?_⟩
  let W₁ := M.extend _ hH₁
  have hfix₁ : FixedCounts M.carrier W₁.carrier := (hSafe n hn).prepared.fixed hH₁
  have hv₁ : M.carrier ⊆ W₁.carrier := hfix₁.sub
  let Q := J₁.poset.lift hv₁
  let E := C.rho f (apply x n) (apply x (insert n n)) (tuples M.carrier X m)
    (failsWide K h (tuples M.carrier X m) A (insert n n))
  let H₁ := restrictTail I J₁ H
  let DF := ZFSet.sep (fun q ↦ ∃ w ∈ genericSet (C.sys.tail J₁.mem) H₁,
    CaptureEvents.Forces J₁.augmented E (ZFSet.pair q w) t) J₁.poset.P
  have hDF_mem : DF ∈ W₁.carrier := by
    let gset := genericSet (C.sys.tail J₁.mem) H₁
    have hgn : gset ∈ W₁.carrier := genericSet_mem_genericExtension _ hH₁.toIsFilter
    have hE' := hrho_code.mem
    have hP' := J₁.augmented.P_mem
    have ht'' := trans ht ht'
    let SF := ZFSet.sep (fun a ↦ CaptureEvents.Forces J₁.augmented E a t) J₁.augmented.P
    have hSF : SF ∈ M.carrier := sep_mem_of_definable (by zfdef [def_forces J₁.augmented]) hP'
    have hSFW : SF ∈ W₁.carrier := hv₁ hSF
    have hDF_eq : DF = ZFSet.sep (fun q ↦ ∃ w ∈ gset, ZFSet.pair q w ∈ SF) J₁.poset.P :=
      ZFSet.ext fun q ↦ by
        simp only [DF, SF, ZFSet.mem_sep]
        exact and_congr_right fun hq ↦ exists_congr fun w ↦ and_congr_right fun hw ↦
          ⟨fun hf ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hH₁.subset ((mem_genericSet hH₁.subset).mp hw)⟩,
            hf⟩, fun h ↦ h.2⟩
    rw [hDF_eq]
    have hDF_def : Definable1 W₁.carrier (fun q ↦ ∃ w ∈ gset, ZFSet.pair q w ∈ SF) :=
      (DefinablePred.ex' (P := fun w ρ ↦ w ∈ gset ∧ ZFSet.pair (ρ 0) w ∈ SF)
        ((DefinablePred.mem_const hgn 0).and
          (DefinablePred.mem' (DefTerm.pair (DefTerm.var 1) (DefTerm.var 0))
            (DefTerm.const hSFW)))).of_iff fun _ _ ↦
        ⟨fun ⟨w, _, hw, h⟩ ↦ ⟨w, hw, h⟩, fun ⟨w, hw, h⟩ ↦ ⟨w, trans hgn hw, hw, h⟩⟩
    exact sep_mem_of_definable hDF_def (hv₁ J₁.poset.P_mem)
  obtain ⟨B, hB, hBsub, hBmax⟩ := exists_max_antichain_in_subset Q hDF_mem ZFSet.sep_subset
  obtain ⟨hBm, hBant⟩ := (mem_antichainsIn Q).mp hB
  have hBM : B ∈ M.carrier := hfix₁.old _ J₁.poset.P_mem _ hBm hBant.1
    ((hSafe n hn).stays hH₁ _ hBm hBant)
  have hfF := (hrF.support (hH₁.subset hy₁) (System.total_function hH) hy₁s
    (hG.subset hpG) ht').mp hsup
  refine (J₁.supported_iff (hG.subset hpG) ((pattern_of_generic hH).tail I.mem J₁.mem (h.lower hn))
    (hsound.cut (K.ord.isTransitive _ (h.inside n hn))) (trans ht ht') hrho_code).mpr ?_
  intro K' hK' hpK'
  have hdef : Definable1 M.carrier fun r ↦ ∃ b ∈ B, J₁.poset.Le r b := by zfdef [le_def J₁.poset]
  obtain ⟨r, hr, ⟨b, hb, hrb⟩, -⟩ := hK'.meets_definable_denseBelow hpK' hdef fun q hq hqp ↦ by
    obtain ⟨r₀, hr₀, hr₀q, har₀⟩ := hfF q hq hqp
    obtain ⟨G₁, hG₁, hr₀G₁⟩ := exists_generic W₁ Q hr₀
    have hG₁' := generic_ground hG₁
    have hqG₁ : q ∈ G₁ := hG₁'.upward hr₀G₁ hq hr₀q
    have hseenF : J₁.Seen (System.total hH₁) (failsWide K h (tuples M.carrier X m) A n) G₁ t :=
      (hrF.seen (hH₁.subset hy₁) (System.total_function hH₁)
        (System.sub_total hH₁ hy₁) hG₁' ht ht' hF₀.toCode).mpr ⟨r₀, hr₀G₁, har₀⟩
    obtain ⟨a, ha, w, hw, hws, hfa⟩ := hseenF
    have hwH : w ∈ H₁ := (System.mem_iff_sub_total hH₁ hw).mpr hws
    have hevF : Happens (failsWide K h (tuples M.carrier X m) A n) (joint G₁ H₁) t :=
      hfa.truth hfail₁.mem (trans ht ht') (swap_joint hH₁ hG₁) (mem_joint.mpr ⟨ha, hwH⟩)
    have hnot : ¬ Happens ((orders K h).layer (tuples M.carrier X m) A n) (joint G₁ H₁) t := by
      rw [failsWide_eq K h hn] at hevF
      exact (happens_opposite ht (hAg n hn).toCode (swap_joint hH₁ hG₁) ht').mp hevF
    have hevE : Happens E (joint G₁ H₁) t := by
      dsimp only [E]
      rw [failsWide_eq K h (next_nat hn)]
      refine ((hans n hn).rho_opposite hstep ht ht' (hAg _ (next_nat hn)).toCode
        (swap_joint hH₁ hG₁)).mpr ?_
      exact fun hback ↦ hnot (hs n hn G₁ hG₁ (happens_step.mpr (.inr hback)))
    obtain ⟨z, hz, haz⟩ := hevE
    obtain ⟨z', hz', _, -, hpair⟩ := ZFSet.mem_prod.mp (hrho_code.sub haz)
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨u, -, v, -, rfl⟩ := ZFSet.mem_prod.mp hz'
    obtain ⟨hu, hv⟩ := mem_joint.mp hz
    obtain ⟨s₀, hs₀, hsu, hsq⟩ := hG₁'.directed hu hqG₁
    have hsDF : s₀ ∈ DF := ZFSet.mem_sep.mpr
      ⟨hG₁'.subset hs₀, v, (mem_genericSet hH₁.subset).mpr hv,
        hrho_code.forces (hrho_code.down (prodPoset_le_iff.mpr ⟨hsu, .refl (hH₁.subset hv)⟩) haz)⟩
    obtain ⟨b, hb, r, hr, hrs, hrb⟩ := hBmax s₀ hsDF
    exact ⟨r, hr, hrs.trans hsq, b, hb, hrb⟩
  obtain ⟨-, w, hw, hfb⟩ := ZFSet.mem_sep.mp (hBsub hb)
  have hw' := (mem_genericSet hH₁.subset).mp hw
  exact ⟨r, hr, w, hH₁.subset hw', (System.sub_total hH₁ hw').trans hsub_s,
    hfb.mono (prodPoset_le_iff.mpr ⟨hrb, .refl (hH₁.subset hw')⟩)⟩

/-- A filter seeing wide failure everywhere cannot see the union. -/
theorem excludes_tail (I : C.Iter f i) (K : C.Iter f δ)
    {h : Cuts M.carrier i δ x} {ht : tuples M.carrier X m ∈ M.carrier}
    {hd : D ∈ M.carrier} {A : ZFSet.{u}}
    (hsound : C.Sound f δ)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hSafe : ∀ n, ∀ hn : n ∈ ZFSet.omega, Safe (K.stage (apply x n) (h.inside n hn)))
    (he : ∀ F ∈ D, Code K.poset (tuples M.carrier X m) F)
    (he_proj : ∀ F ∈ D, ∀ j, ∀ hj : j ∈ δ,
      Borel (K.stage _ hj).augmented X m (projected K j (tuples M.carrier X m) F))
    (hA : A ∈ M.carrier) (hAg : Good (orders K h) X m A)
    (hH : IsGeneric (C.sys.tail I.mem) H)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hsup : ∀ F ∈ D, Depends K (tuples M.carrier X m) F U)
    (ht' : t ∈ tuples M.carrier X m)
    (hs : StableTail I K h (tuples M.carrier X m) (step K h ht hd) H hH A t)
    (hg : IsGeneric K.poset G)
    (hf : (failuresWide K h ht hA).Along (System.total hH) t G) :
    ¬ K.Seen (System.total hH) (plain K.poset (C.sys.tail K.mem) (tuples M.carrier X m)
      (ZFSet.sUnion D)) G t := by
  intro hh
  have h₀ := h.inside _ (zfNat_mem_omega 0)
  change apply x ∅ ∈ δ at h₀
  rw [h.first] at h₀
  have hpat := pattern_of_generic hH
  have hδ := hpat.tail I.mem K.mem (K.ord.isTransitive _ h₀)
  have hpl := plain_code (C.sys.tail K.mem) ht (Code.union hd he)
  obtain ⟨p, hp, b, hb, hbs, hpf⟩ := hh.direct hg hδ hsound (trans ht ht') hpl.mem
  have ⟨F, hF, hFp⟩ := ZFSet.mem_sUnion.mp ((at_plain (Code.union hd he) hb).mp hpf)
  obtain ⟨n, hn, hw⟩ := CaptureProjection.later h hpat hu (hsup F hF) ht' hg (he F hF)
    ⟨p, hp, hFp⟩
  have hi := h.inside n hn
  let J := K.stage (apply x n) hi
  let Hn := restrictTail I J H
  have hHn := restrictTail_generic I J (h.lower hn) hH
  have hsub_s : System.total hHn ⊆ System.total hH := by
    have htot : System.total hHn = restrict (System.total hH) (C.κ \ apply x n) :=
      System.total_project hH (sdiff_mem C.sys.coords J.mem) (tail_sub (h.lower hn))
    rw [htot]
    exact fun _ hz ↦ (mem_restrict.mp hz).1
  have hij := K.ord.isTransitive _ hi
  have hGn := K.project_generic J hij hg
  have hpat_n := hpat.tail I.mem J.mem (h.lower hn)
  obtain ⟨q, hq, hq'⟩ := (J.seen_rho K hij hGn hpat_n (hsound.cut hij) ht ht'
    (plain_code (C.sys.tail K.mem) ht (he F hF)).mem).mpr hw
  have hf' : J.Seen (System.total hH) (failsWide K h (tuples M.carrier X m) A n)
      (C.project (apply x n) G) t := hf n hn
  rw [failsWide_eq K h hn] at hf'
  have hfailB : Borel J.augmented X m (opposite J.augmented (tuples M.carrier X m)
      ((orders K h).layer (tuples M.carrier X m) A n)) :=
    borel_not hx hm (hAg n hn)
  obtain ⟨y₁, hy₁, P₀, hP₀, hrP⟩ := read_borel (hSafe n hn) hx hm (he_proj F hF _ hi) hHn
  obtain ⟨y₂, hy₂, N₀, hN₀, hrN⟩ := read_borel (hSafe n hn) hx hm hfailB hHn
  have hP := (hrP.support (hHn.subset hy₁) (System.total_function hH)
    ((System.sub_total hHn hy₁).trans hsub_s) (hGn.subset hq) ht').mp hq'
  obtain ⟨r, hr, hsupN⟩ := hf'
  have hN := (hrN.support (hHn.subset hy₂) (System.total_function hH)
    ((System.sub_total hHn hy₂).trans hsub_s) (hGn.subset hr) ht').mp hsupN
  obtain ⟨u, huG, huq, hur⟩ := hGn.directed hq hr
  let Wn := M.extend _ hHn
  have hv := subset_genericExtension (C.sys.tail J.mem) hHn.one_mem
  obtain ⟨G₁, hG₁, huG₁⟩ := exists_generic Wn (J.poset.lift hv) (hGn.subset huG)
  have hG₁' := generic_ground hG₁
  have hseenP : J.Seen (System.total hHn) (projected K (apply x n) (tuples M.carrier X m) F)
      G₁ t :=
    (hrP.seen (hHn.subset hy₁) (System.total_function hHn) (System.sub_total hHn hy₁)
      hG₁' ht ht' hP₀.toCode).mpr
      ((hP.mono huq).truth hP₀.mem (trans ht ht') hG₁' huG₁)
  have hseenN : J.Seen (System.total hHn) (opposite J.augmented (tuples M.carrier X m)
      ((orders K h).layer (tuples M.carrier X m) A n)) G₁ t :=
    (hrN.seen (hHn.subset hy₂) (System.total_function hHn) (System.sub_total hHn hy₂)
      hG₁' ht ht' hN₀.toCode).mpr
      ((hN.mono hur).truth hN₀.mem (trans ht ht') hG₁' huG₁)
  obtain ⟨a₁, ha₁, w₁, hw₁, hws₁, hf₁⟩ := hseenP
  obtain ⟨a₂, ha₂, w₂, hw₂, hws₂, hf₂⟩ := hseenN
  have hevP := hf₁.truth (he_proj F hF _ hi).mem (trans ht ht') (swap_joint hHn hG₁)
    (mem_joint.mpr ⟨ha₁, (System.mem_iff_sub_total hHn hw₁).mpr hws₁⟩)
  have hevN := hf₂.truth hfailB.mem (trans ht ht') (swap_joint hHn hG₁)
    (mem_joint.mpr ⟨ha₂, (System.mem_iff_sub_total hHn hw₂).mpr hws₂⟩)
  exact (happens_opposite ht (hAg n hn).toCode (swap_joint hHn hG₁) ht').mp hevN
    (hs n hn G₁ hG₁ (happens_step.mpr (.inl ⟨F, hF, hevP⟩)))

/-- A pure answer to the union implies the initial layer of the stabilized approximation. -/
theorem complete_tail (I : C.Iter f i) (K : C.Iter f δ) (hi : i ⊆ δ)
    {h : Cuts M.carrier i δ x} {ht : tuples M.carrier X m ∈ M.carrier}
    {hd : D ∈ M.carrier} {A : ZFSet.{u}}
    (hsound : C.Sound f δ) (hmix : Mixing K)
    (hans : ∀ n, ∀ hn : n ∈ ZFSet.omega,
      Answers (K.stage (apply x n) (h.inside n hn))
        (K.stage (apply x (insert n n)) (h.inside _ (next_nat hn))))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hSafe : ∀ n, ∀ hn : n ∈ ZFSet.omega, Safe (K.stage (apply x n) (h.inside n hn)))
    (he : ∀ F ∈ D, Code K.poset (tuples M.carrier X m) F)
    (he_proj : ∀ F ∈ D, ∀ j, ∀ hj : j ∈ δ,
      Borel (K.stage _ hj).augmented X m (projected K j (tuples M.carrier X m) F))
    (hA : A ∈ M.carrier) (hAg : Good (orders K h) X m A)
    (hH : IsGeneric (C.sys.tail I.mem) H)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hsup : ∀ F ∈ D, Depends K (tuples M.carrier X m) F U)
    (ht' : t ∈ tuples M.carrier X m)
    (hs : StableTail I K h (tuples M.carrier X m) (step K h ht hd) H hH A t)
    {G : Set ZFSet.{u}} (hg : IsGeneric (I.poset.lift (subset_genericExtension
      (C.sys.tail I.mem) hH.one_mem) : ForcingPoset (M.extend _ hH).carrier) G)
    (hv : Happens (projected K i (tuples M.carrier X m) (ZFSet.sUnion D)) (joint G H) t) :
    Happens ((orders K h).layer (tuples M.carrier X m) A ∅) (joint G H) t := by
  by_contra hn
  have hG' := generic_ground hg
  have hjoint := swap_joint hH hg
  have hpat := pattern_of_generic hH
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have hfirst : (orders K h).poset ∅ h₀ = I.augmented := by
    have h' := h.first
    subst i
    rfl
  have ha' := (hAg _ h₀).toCode
  rw [hfirst] at ha'
  have hf : I.Seen (System.total hH) (failsWide K h (tuples M.carrier X m) A ∅) G t := by
    have hf' : failsWide K h (tuples M.carrier X m) A ∅ =
        opposite ((orders K h).poset ∅ h₀) (tuples M.carrier X m)
          ((orders K h).layer (tuples M.carrier X m) A ∅) :=
      failsWide_eq _ _ h₀
    rw [hf', hfirst, I.seen_opposite hG' hpat (hsound.cut hi) ht ht' ha',
      I.seen_generic hH hjoint (trans ht ht') ha']
    exact hn
  obtain ⟨q, hq, hqf⟩ := hf
  obtain ⟨p, hp, heq, hm', -, hp'⟩ := hmix.follow I hi (failuresWide K h ht hA) hsound ht ht'
    hpat (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty (hG'.subset hq) hqf
    (propagate_tail I K hsound hans hx hm hSafe hA hAg hH ht' hs)
  have hw := (I.happens_rho K hi hG' hH ht').mp hv
  have hE := plain_code (C.sys.tail K.mem) ht (Code.union hd he)
  refine I.witness_excludes K hi hG' hpat.fn hE hw
    ⟨p, hp, heq.symm ▸ hq, hm', (K.supported_iff hp (hpat.tail I.mem K.mem hi)
      hsound (trans ht ht') (opposite_code _ ht hE.mem)).mpr ?_⟩
  intro P hP hpP
  exact (K.seen_opposite hP (hpat.tail I.mem K.mem hi) hsound ht ht' hE).mpr
    (excludes_tail I K hsound hx hm hSafe he he_proj hA hAg hH hu hsup ht' hs hP (hp' _ hP hpP))

/-- Countable joins of plain events at a wide limit have Borel projections at every earlier cut. -/
theorem join_tail (K : C.Iter f δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hKccc : HasCCC M.carrier K.poset)
    (hsound : C.Sound f δ) (hmix : Mixing K)
    (hans : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
      Answers (K.stage _ hk) (K.stage _ hj))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hSafe : ∀ j, ∀ hj : j ∈ δ, Safe (K.stage _ hj))
    (htrace : ∀ j, ∀ hj : j ∈ δ, ∀ G, ∀ hg : IsGeneric (K.stage _ hj).augmented G,
      TraceCCC (M.extend _ hg).carrier X)
    (hproj : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
      Projects (K.stage _ hk) (K.stage _ hj) X m)
    (hd : D ∈ M.carrier) (hcnt : IsCountableIn M.carrier D)
    (he : ∀ F ∈ D, Borel K.poset X m F)
    (he_proj : ∀ F ∈ D, ∀ j, ∀ hj : j ∈ δ,
      Borel (K.stage _ hj).augmented X m (projected K j (tuples M.carrier X m) F))
    (hi : i ∈ δ) :
    Borel (K.stage i hi).augmented X m
      (projected K i (tuples M.carrier X m) (ZFSet.sUnion D)) := by
  let I := K.stage i hi
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hF (F) (h : F ∈ D) := (he F h).toCode
  obtain ⟨U, hu, hUs, hUcnt, hsup⟩ := CaptureProjection.common_support ht hd hcnt fun F h ↦
    CaptureProjection.bounded hKccc (cylinders_basis hx (trans omega_mem hm)) (he F h)
  obtain ⟨x, h, hUcov⟩ := exists_cuts K.mem K.ord hlim hi hu hUs hUcnt
  have hpres := CaptureProjection.preserves K h hx hm hd hcnt hproj he_proj
  obtain ⟨Htable, happrox⟩ := approximate (orders K h) ht (step K h ht hd)
  have hreg : Regular (orders K h) X m (step K h ht hd) Htable := ⟨happrox, hx, hm, hpres⟩
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have hfirst : (orders K h).poset ∅ h₀ = I.augmented := by
    have h' := h.first
    subst i
    rfl
  refine Borel.of_happens (I.rho_code K ht (plain_code (C.sys.tail K.mem) ht
    (Code.union hd hF)).mem) hx hm fun J hJ ↦ ?_
  obtain ⟨G, H, hG, hH, rfl⟩ := split_generic hJ
  have hI_safe := hSafe i hi
  obtain ⟨α, hα, hstab⟩ := stabilizesTail I hsound hreg hx hm hI_safe
    (fun n hn ↦ hSafe _ (h.inside n hn))
    (fun n hn ↦ htrace _ (h.inside n hn)) hH
  have hA := apply_mem hreg.mem (trans aleph1In_mem hα)
  have hAg := hreg.good hα
  have hB : Borel I.augmented X m
      ((orders K h).layer (tuples M.carrier X m) (apply Htable α) ∅) := by
    have := hAg ∅ h₀
    rwa [hfirst] at this
  have hsub_M : M.carrier ⊆ (M.extend _ hJ).carrier := subset_genericExtension _ hJ.one_mem
  have hG_lift : IsGeneric (I.poset.lift (subset_genericExtension (C.sys.tail I.mem) hH.one_mem) :
      ForcingPoset (M.extend _ hH).carrier) G := by
    have hH_lift := second_generic hG hH hJ
    obtain ⟨_, hcomm⟩ := prod_generic_comm M I.poset (C.sys.tail I.mem) hG _ rfl rfl rfl hH_lift
    obtain ⟨hG', -⟩ := hcomm
      (I.poset.lift (subset_genericExtension (C.sys.tail I.mem) hH.one_mem)) rfl rfl rfl
    exact hG'
  refine (hB.happens hx hm hJ).of_iff fun t ht' ↦ ?_
  rw [tuples_ext hsub_M hx hm] at ht'
  refine ⟨fun hlay ↦ ?_, fun hv ↦ complete_tail I K (K.ord.isTransitive _ hi) hsound hmix
    (fun n hn ↦ hans _ (h.inside _ (next_nat hn)) _ (h.inside n hn) (h.step n hn))
    hx hm (fun n hn ↦ hSafe _ (h.inside n hn)) hF he_proj hA hAg hH hUcov hsup ht'
    (hstab t ht') hG_lift hv⟩
  have hmem_eq : restrictTail I (K.stage (apply x ∅) (h.inside ∅ h₀)) H = H := by
    have heq_t : apply x ∅ = i := h.first
    ext w
    constructor
    · exact fun hw ↦ hw.2
    · intro hw
      refine ⟨?_, hw⟩
      have hsub := hH.subset hw
      have hpos : (C.sys.tail (trans K.mem (h.inside ∅ h₀))).P = (C.sys.tail I.mem).P := by
        simp only [System.tail, heq_t]
      exact hpos.symm ▸ hsub
  have hfirst_eq : apply x ∅ = i := h.first
  have hsd := sound_tail I K hsound hmix hreg hx hm (fun n hn ↦ hSafe _ (h.inside n hn)) hF hH hα
    ∅ h₀
  have hcast : ∀ {i' : ZFSet.{u}} (hi' : i' = i) (hi_mem : i' ∈ δ)
      (H' : Set ZFSet.{u}) (hH' : IsGeneric (C.sys.tail (trans K.mem hi_mem)) H'),
      H' = H →
      (∀ G', IsGeneric ((K.stage i' hi_mem).poset.lift
          (subset_genericExtension (C.sys.tail (K.stage i' hi_mem).mem) hH'.one_mem) :
          ForcingPoset (M.extend _ hH').carrier) G' →
        Happens ((orders K h).layer (tuples M.carrier X m) (apply Htable α) ∅) (joint G' H') t →
        Happens (projected K i' (tuples M.carrier X m) (ZFSet.sUnion D)) (joint G' H') t) →
      Happens ((orders K h).layer (tuples M.carrier X m) (apply Htable α) ∅) (joint G H) t →
      Happens (projected K i (tuples M.carrier X m) (ZFSet.sUnion D)) (joint G H) t := by
    rintro _ rfl _ _ _ rfl f' hl
    exact f' G hG_lift hl
  exact hcast hfirst_eq (h.inside ∅ h₀) _
    (restrictTail_generic I (K.stage (apply x ∅) (h.inside ∅ h₀)) (h.lower h₀) hH)
    hmem_eq (fun G' hG' hl ↦ hsd G' hG' t ht' hl) hlay

/-- Induction on ordinary named events yields Borel projections at all earlier cuts
of a wide limit stage. -/
theorem allCuts_tail (K : C.Iter f δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hKccc : HasCCC M.carrier K.poset)
    (hsound : C.Sound f δ) (hmix : Mixing K)
    (hans_top : ∀ j, ∀ hj : j ∈ δ, Answers (K.stage j hj) K)
    (hans : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
      Answers (K.stage _ hk) (K.stage _ hj))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hSafe : ∀ j, ∀ hj : j ∈ δ, Safe (K.stage _ hj))
    (htrace : ∀ j, ∀ hj : j ∈ δ, ∀ G, ∀ hg : IsGeneric (K.stage _ hj).augmented G,
      TraceCCC (M.extend _ hg).carrier X)
    (hproj : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
      Projects (K.stage _ hk) (K.stage _ hj) X m)
    (he : Borel K.poset X m E) :
    ∀ j, ∀ hj : j ∈ δ,
      Borel (K.stage j hj).augmented X m (projected K j (tuples M.carrier X m) E) := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hv
  refine he.induction (Q := fun E ↦ ∀ j, ∀ hj : j ∈ δ,
    Borel (K.stage j hj).augmented X m (projected K j (tuples M.carrier X m) E))
    hKccc (cylinders_basis hx hv) ?_ ?_ ?_ ?_ ?_
  · intro A ha j hj
    let I := K.stage j hj
    have ha' := trans (cylinders_mem _ hx _ hv) ha
    have hc := const_code K.poset ha' ((cylinders_basis hx hv).sub _ ha)
    refine Borel.of_happens (I.rho_code K ht (plain_code (C.sys.tail K.mem) ht hc).mem)
      hx hm fun G hg ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    have ha'' : A ∈ cylinders (M.extend _ hg).carrier X m := by rwa [cylinders_ext hs hx hm]
    refine (Test.of_borel (hs hx) (hs hv) (cylinder_borel (hs hx) (hs hv) ha'')).of_iff
      fun t ht' ↦ ?_
    rw [tuples_ext hs hx hm] at ht'
    have heq : plain K.poset (C.sys.tail K.mem) (tuples M.carrier X m)
        (ZFSet.prod K.poset.P A) = ZFSet.prod K.augmented.P A := by
      ext z
      constructor
      · intro hz
        obtain ⟨a, ha, t, ht', rfl⟩ := ZFSet.mem_prod.mp
          ((plain_code (C.sys.tail K.mem) ht hc).sub hz)
        obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp ha
        have h := (at_plain hc hw).mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hw⟩,
          (ZFSet.pair_mem_prod.mp h).2⟩
      · intro hz
        obtain ⟨a, ha, t, ht', rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp ha
        exact (at_plain hc hw).mpr (ZFSet.pair_mem_prod.mpr ⟨hp, ht'⟩)
    exact (I.rho_const K hg ht').symm.trans (by rw [projected, heq])
  · intro D hd F hf ih j hj
    let I := K.stage j hj
    have hplain_m := plain_code (C.sys.tail K.mem) ht (mask_code ht hd hf.toCode)
    refine Borel.of_happens (I.rho_code K ht hplain_m.mem) hx hm fun G hg ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    have hD_aug : Region K.augmented (ZFSet.prod D (C.sys.tail K.mem).P) := by
      refine ⟨prod_mem hd.mem (C.sys.tail K.mem).P_mem, fun z hz ↦ ?_, fun a b hl hz ↦ ?_⟩
      · obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hd.sub hp, hw⟩
      · obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨a₁, ha₁, a₂, ha₂, rfl⟩ := ZFSet.mem_prod.mp hl.mem_left
        obtain ⟨h1, h2⟩ := prodPoset_le_iff.mp hl
        exact ZFSet.pair_mem_prod.mpr ⟨hd.down h1 hp, h2.mem_left⟩
    refine ((Test.const (hs hx) (hs hv)
      (Happens (C.region f j δ (ZFSet.prod D (C.sys.tail K.mem).P)) G ∅)).and
      ((ih j hj).happens hx hm hg) (hs hx) (hs hv)).of_iff fun t ht' ↦ ?_
    rw [tuples_ext hs hx hm] at ht'
    refine Iff.trans (I.rho_mask K (K.ord.isTransitive _ hj) hg ht ht' hD_aug
      (plain_code (C.sys.tail K.mem) ht hf.toCode)).symm ?_
    exact (I.rho_iff K (K.ord.isTransitive _ hj) hg ht ht' hplain_m
      ht ht' (mask_code ht hD_aug (plain_code (C.sys.tail K.mem) ht hf.toCode)) fun H' hH' ↦ by
        rw [happens_mask hH'.toIsFilter hD_aug (plain_code (C.sys.tail K.mem) ht hf.toCode)]
        constructor
        · rintro ⟨a, ha, hat⟩
          obtain ⟨p, hp', w, hw', rfl⟩ := (by
            obtain ⟨z', hz', _, -, heq⟩ := ZFSet.mem_prod.mp (hplain_m.sub hat)
            obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp heq
            obtain ⟨p', hp', w', hw', rfl⟩ := ZFSet.mem_prod.mp hz'
            exact ⟨p', hp', w', hw', rfl⟩ : ∃ p ∈ K.poset.P,
              ∃ w ∈ (C.sys.tail K.mem).P, a = ZFSet.pair p w)
          obtain ⟨hpD, hF⟩ := (at_mask hf.toCode).mp
            ((at_plain (mask_code ht hd hf.toCode) hw').mp hat)
          exact ⟨⟨ZFSet.pair p w, ha, ZFSet.pair_mem_prod.mpr ⟨hpD, hw'⟩⟩,
            ⟨ZFSet.pair p w, ha, (at_plain hf.toCode hw').mpr hF⟩⟩
        · rintro ⟨⟨a₁, ha₁, hD₁⟩, ⟨a₂, ha₂, hF₂⟩⟩
          obtain ⟨a, ha, haa₁, haa₂⟩ := hH'.directed ha₁ ha₂
          obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hH'.subset ha)
          have h1 := (at_plain hf.toCode hw).mp
            ((plain_code (C.sys.tail K.mem) ht hf.toCode).down haa₂ hF₂)
          have h2 := (ZFSet.pair_mem_prod.mp (hD_aug.down haa₁ hD₁)).1
          exact ⟨ZFSet.pair p w, ha, (at_plain (mask_code ht hd hf.toCode) hw).mpr
            ((at_mask hf.toCode).mpr ⟨h2, h1⟩)⟩).symm
  · intro F hf ih j hj
    let I := K.stage j hj
    have hplain_o := plain_code (C.sys.tail K.mem) ht (opposite_code K.poset ht hf.mem)
    refine Borel.of_happens (I.rho_code K ht hplain_o.mem) hx hm fun G hg ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    refine (((ih j hj).happens hx hm hg).not (hs hx) (hs hv)).of_iff fun t ht' ↦ ?_
    rw [tuples_ext hs hx hm] at ht'
    refine Iff.trans ((hans_top j hj).rho_opposite
      (K.ord.isTransitive _ hj) ht ht' (plain_code (C.sys.tail K.mem) ht hf.toCode) hg).symm ?_
    exact (I.rho_iff K (K.ord.isTransitive _ hj) hg ht ht' hplain_o ht ht'
      (opposite_code K.augmented ht (plain_code (C.sys.tail K.mem) ht hf.toCode).mem)
      fun H' hH' ↦ by
        obtain ⟨G', H'', hG', hH'', rfl⟩ := split_generic hH'
        rw [happens_opposite ht (plain_code (C.sys.tail K.mem) ht hf.toCode) hH' ht']
        rw [happens_plain (opposite_code K.poset ht hf.mem) hH'',
          happens_plain hf.toCode hH'', happens_opposite ht hf.toCode hG' ht']).symm
  · intro D hd hcnt hf ih j hj
    exact join_tail K hlim hKccc hsound hmix hans hx hm hSafe htrace hproj hd hcnt hf ih hj
  · intro F hf hEF ih j hj
    let I := K.stage j hj
    have hplain_E := plain_code (C.sys.tail K.mem) ht he.toCode
    have hplain_F := plain_code (C.sys.tail K.mem) ht hf.toCode
    refine CaptureBorel.borel_congr hx hm (ih j hj) (I.rho_code K ht hplain_E.mem)
      fun G hg t ht' ↦ (I.rho_iff K (K.ord.isTransitive _ hj) hg ht ht' hplain_E
        ht ht' hplain_F fun H' hH' ↦ ?_).symm
    obtain ⟨G', H'', hG', hH'', rfl⟩ := split_generic hH'
    rw [happens_plain he.toCode hH'', happens_plain hf.toCode hH'']
    exact (same_happens ht he.toCode hf.toCode).mp hEF G' hG' t ht'

/-- Wide limit projection theorem: at a limit stage `δ`, every Borel test on
`K.augmented` projects to a Borel test at every earlier cut `j < δ`. -/
theorem limit_projects (K : C.Iter f δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hKccc : HasCCC M.carrier K.poset)
    (hsound : C.Sound f δ) (hmix : Mixing K)
    (hans : ∀ j, ∀ hj : j ∈ δ, Answers (K.stage j hj) K)
    (hans_seg : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
      Answers (K.stage _ hk) (K.stage _ hj))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hSafeK : Safe K)
    (hSafe : ∀ j, ∀ hj : j ∈ δ, Safe (K.stage _ hj))
    (htrace : ∀ j, ∀ hj : j ∈ δ, ∀ G, ∀ hg : IsGeneric (K.stage _ hj).augmented G,
      TraceCCC (M.extend _ hg).carrier X)
    (hproj : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
      Projects (K.stage _ hk) (K.stage _ hj) X m)
    (hj : j ∈ δ) :
    Projects (K.stage j hj) K X m :=
  CaptureLocate.of_plain (K.ord.isTransitive _ hj) hSafeK hx hm fun _ hE ↦
    allCuts_tail K hlim hKccc hsound hmix hans hans_seg hx hm hSafe htrace hproj hE j hj

end TopologyByExample.Forcing.CaptureWideModels
