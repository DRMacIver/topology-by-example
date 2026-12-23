/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.Pane
public import TopologyByExample.Forcing.CaptureFinal.Transfer
public import TopologyByExample.Forcing.CaptureTransition.Marking
public import TopologyByExample.Forcing.CaptureMarks.Destruction
public import TopologyByExample.Forcing.CaptureTransfer.Commute
public import TopologyByExample.Forcing.CaptureSingle.Preservation
public import TopologyByExample.Forcing.CaptureAlignLimit.Last

/-!
# Invariance and elimination helpers for the final cut

Provides the core invariance lemmas used to eliminate any putative binary Souslin tree in the
final model `M[G][H][J]`:

1. `simple_up`: upward absoluteness of `CaptureSymmetry.Simple` across extensions preserving
   `ω₁` and `ω₂`.
2. `order_eq_of_same`: under `s.Same hg hg' a` and `recipe = markAll`, the vertical forcing
   orders `order hi` and `order hi'` are literally equal for every cut `i ⊆ a`.
3. `same_promises_equiv`: replacing promises in a `CaptureMarks.Condition` by
   `CaptureEvents.Same` promises yields a forcing-equivalent condition in `CaptureMarks.poset`.
4. `promise_same_of_bridge`: a `CaptureHull.Bridge` fixing a ccc forcing `Q`, its model part
   `Q.P ∩ K`, and the target set `A` maps every promise `Z ∈ K` to a `CaptureEvents.Same` promise.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {θ K : ZFSet.{u}}

/-- `CaptureSymmetry.Simple` is upward absolute across extensions preserving `ω₁` and `ω₂`. -/
theorem simple_up (hsub : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) (h2 : aleph2In W = aleph2In V)
    {x : ZFSet.{u}} (hx : Simple V x) : Simple W x := by
  induction hx with
  | ordinal h => exact .ordinal (h2 ▸ h)
  | small hm hsz _ ih =>
    exact .small (hsub hm) (h1 ▸ HasInjectionIn.in_larger_model hsz hsub) ih

/-- Equal horizontal records and equal pattern records through cut `a` imply literally equal
vertical forcing orders through cut `a` (for the simultaneous marking recipe `markAll`). -/
theorem order_eq_of_same {R : ForcingPoset M.carrier} (s : Source M R)
    {G G' : Set ZFSet.{u}} (hg : IsGeneric R G) (hg' : IsGeneric R G')
    {a : ZFSet.{u}} (hsame : s.Same hg hg' a)
    (hrec : (s.layout hg).recipe = markAll) (hrec' : (s.layout hg').recipe = markAll)
    {i : ZFSet.{u}} (hia : i ⊆ a)
    (hi : i ∈ (s.layout hg).δ) (hi' : i ∈ (s.layout hg').δ)
    {H : Set ZFSet.{u}}
    (hH : IsGeneric ((s.layout hg).hor hi) H)
    (hH' : IsGeneric ((s.layout hg').hor hi') H) :
    record ((s.layout hg).order hH) = record ((s.layout hg').order hH') := by
  have hcast_ctm : M.extend R hg = M.extend R hg' := by
    cases h₁ : M.extend R hg
    cases h₂ : M.extend R hg'
    have hw := hsame.world
    simp only [h₁, h₂] at hw; subst hw; rfl
  have hstep : ∀ (N₁ N₂ : CTM.{u}) (hN : N₁ = N₂)
      (L₁ : Layout N₁) (L₂ : Layout N₂)
      (hLrec₁ : L₁.recipe = markAll) (hLrec₂ : L₂.recipe = markAll)
      (hLrec : ∀ j, j ⊆ a → ∀ hj₁ : j ∈ L₁.δ, ∀ hj₂ : j ∈ L₂.δ,
        record (L₁.hor hj₁) = record (L₂.hor hj₂) ∧
        record (L₁.pat hj₁) = record (L₂.pat hj₂))
      (j : ZFSet.{u}) (hja : j ⊆ a) (hj₁ : j ∈ L₁.δ) (hj₂ : j ∈ L₂.δ)
      (H : Set ZFSet.{u}) (hH₁ : IsGeneric (L₁.hor hj₁) H) (hH₂ : IsGeneric (L₂.hor hj₂) H),
      record (L₁.order hH₁) = record (L₂.order hH₂) := by
    intro N₁ N₂ hN L₁ L₂ hLrec₁ hLrec₂ hLrec j
    subst hN
    induction j using ZFSet.inductionOn with
    | h j ih =>
      intro hja hj₁ hj₂ H hH₁ hH₂
      rcases CaptureStages.split (L₁.ord.mem hj₁) with rfl | ⟨k, rfl, hko⟩ | hl
      · have he₁ : L₁.order hH₁ = start (L₁.world hH₁).carrier :=
          record_inj ((L₁.live hH₁).code.symm.trans (L₁.at_zero (L₁.empty hH₁)).code)
        have he₂ : L₂.order hH₂ = start (L₂.world hH₂).carrier :=
          record_inj ((L₂.live hH₂).code.symm.trans (L₂.at_zero (L₂.empty hH₂)).code)
        have hhor : L₁.hor hj₁ = L₂.hor hj₂ := record_inj (hLrec ∅ hja hj₁ hj₂).1
        have hweq : (L₁.world hH₁).carrier = (L₂.world hH₂).carrier := by
          change genericExtension N₁.carrier (L₁.hor hj₁).P H =
            genericExtension N₁.carrier (L₂.hor hj₂).P H
          rw [hhor]
        have hst : ∀ {U₁ U₂ : Set ZFSet.{u}} [t₁ : TransitiveModel U₁] [t₂ : TransitiveModel U₂],
            U₁ = U₂ → record (start U₁) = record (start U₂) := by
          intro U₁ U₂ t₁ t₂ h; subst h; cases Subsingleton.elim t₁ t₂; rfl
        rw [he₁, he₂]
        exact hst hweq
      · have hkj : k ∈ insert k k := ZFSet.mem_insert k k
        have hka : k ⊆ a := fun x hx ↦ hja (ZFSet.mem_insert_of_mem _ hx)
        have hk₁ : k ∈ L₁.δ := L₁.ord.mem_trans hkj hj₁
        have hk₂ : k ∈ L₂.δ := L₂.ord.mem_trans hkj hj₂
        have hsk : k ⊆ insert k k := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
        have hhor_k : L₁.hor hk₁ = L₂.hor hk₂ := record_inj (hLrec k hka hk₁ hk₂).1
        have hpat_k : L₁.pat hk₁ = L₂.pat hk₂ := record_inj (hLrec k hka hk₁ hk₂).2
        have hHk₁ : IsGeneric (L₁.hor hk₁) (part (L₁.hor hk₁) H) :=
          (L₁.cut hk₁ hj₁ hsk).generic hH₁
        have hHk₂ : IsGeneric (L₂.hor hk₂) (part (L₂.hor hk₂) H) :=
          (L₂.cut hk₂ hj₂ hsk).generic hH₂
        have hpart_eq : part (L₁.hor hk₁) H = part (L₂.hor hk₂) H := by
          unfold part; rw [hhor_k]
        have hHk₂' : IsGeneric (L₂.hor hk₂) (part (L₁.hor hk₁) H) := hpart_eq ▸ hHk₂
        have hord_k : record (L₁.order hHk₁) = record (L₂.order hHk₂') := by
          have h := ih k hkj hka hk₁ hk₂ (part (L₁.hor hk₁) H) hHk₁ (hpart_eq.symm ▸ hHk₂)
          simpa using h
        have hord_k2 : record (L₁.order hHk₁) = record (L₂.order hHk₂) := by
          have heq_g : ∀ {G₁ G₂ : Set ZFSet.{u}} (he : G₁ = G₂)
              (g₁ : IsGeneric (L₂.hor hk₂) G₁) (g₂ : IsGeneric (L₂.hor hk₂) G₂),
              record (L₂.order g₁) = record (L₂.order g₂) := by
            intro G₁ G₂ he g₁ g₂; subst he; rfl
          exact hord_k.trans (heq_g hpart_eq hHk₂' hHk₂)
        obtain ⟨R₁, hr₁⟩ :=
          L₁.total.uses (P := L₁.order hHk₁) (L₁.live hHk₁).top (L₁.patternsAt hHk₁)
        obtain ⟨R₂, hr₂⟩ :=
          L₂.total.uses (P := L₂.order hHk₂) (L₂.live hHk₂).top (L₂.patternsAt hHk₂)
        have hrec_ord₁ : record (L₁.order hH₁) =
            record (L₁.presentAt (L₁.live hHk₁) R₁).poset := by
          rw [CaptureNoNew.next_eq hH₁ hk₁ hsk hHk₁ hr₁]; rfl
        have hrec_ord₂ : record (L₂.order hH₂) =
            record (L₂.presentAt (L₂.live hHk₂) R₂).poset := by
          rw [CaptureNoNew.next_eq hH₂ hk₂ hsk hHk₂ hr₂]; rfl
        rw [hrec_ord₁, hrec_ord₂]
        have hwk : L₁.world hHk₁ = L₂.world hHk₂ := by
          cases h₁ : L₁.world hHk₁
          cases h₂ : L₂.world hHk₂
          have hw : (L₁.world hHk₁).carrier = (L₂.world hHk₂).carrier := by
            change genericExtension N₁.carrier (L₁.hor hk₁).P _ =
              genericExtension N₁.carrier (L₂.hor hk₂).P _
            rw [hpart_eq, hhor_k]
          simp only [h₁, h₂] at hw; subst hw; rfl
        have hnext_uniq : ∀ (W₁ W₂ : CTM.{u}) (hW : W₁ = W₂)
            (P₁ : ForcingPoset W₁.carrier) (P₂ : ForcingPoset W₂.carrier)
            (hP : record P₁ = record P₂)
            (Q₁ : ForcingPoset W₁.carrier) (Q₂ : ForcingPoset W₂.carrier)
            (hQ : record Q₁ = record Q₂)
            (d₁ : ForcedPosetData W₁ P₁) (d₂ : ForcedPosetData W₂ P₂)
            (hd₁ : Uses markAll Q₁ d₁) (hd₂ : Uses markAll Q₂ d₂)
            (hkm₁ : k ∈ W₁.carrier) (hkm₂ : k ∈ W₂.carrier)
            (hf₁ : Fresh P₁.P (insert k k)) (hf₂ : Fresh P₂.P (insert k k)),
            record (CaptureStages.present d₁ (insert_mem hkm₁ hkm₁) hf₁).poset =
              record (CaptureStages.present d₂ (insert_mem hkm₂ hkm₂) hf₂).poset := by
          intro W₁ W₂ hW P₁ P₂ hP Q₁ Q₂ hQ d₁ d₂ hd₁ hd₂ hkm₁ hkm₂ hf₁ hf₂
          subst hW
          have hP' : P₁ = P₂ := record_inj hP
          have hQ' : Q₁ = Q₂ := record_inj hQ
          subst hP'; subst hQ'
          have h1 := (CaptureStages.next_iff hd₁ (insert_mem hkm₁ hkm₁) hf₁).mpr rfl
          exact (CaptureStages.next_iff hd₂ (insert_mem hkm₁ hkm₁) hf₁).mp h1
        have hkm₁ : k ∈ (L₁.world hHk₁).carrier :=
          subset_genericExtension _ hHk₁.one_mem
            (TransitiveModel.trans L₁.mem (L₁.ord.mem_trans hkj hj₁))
        have hkm₂ : k ∈ (L₂.world hHk₂).carrier :=
          subset_genericExtension _ hHk₂.one_mem
            (TransitiveModel.trans L₂.mem (L₂.ord.mem_trans hkj hj₂))
        exact hnext_uniq _ _ hwk _ _ hord_k2 _ _
          (by change record (later (L₁.pat hk₁) _) = record (later (L₂.pat hk₂) _)
              simp [record, later, hpat_k])
          R₁ R₂ (hLrec₁ ▸ hr₁) (hLrec₂ ▸ hr₂)
          hkm₁ hkm₂ ((L₁.live hHk₁).fresh (L₁.ord.mem hj₁) (ZFSet.mem_insert k k))
            ((L₂.live hHk₂).fresh (L₂.ord.mem hj₂) (ZFSet.mem_insert k k))
      · have hhor : L₁.hor hj₁ = L₂.hor hj₂ := record_inj (hLrec j hja hj₁ hj₂).1
        have hweq : (L₁.world hH₁).carrier = (L₂.world hH₂).carrier := by
          change genericExtension N₁.carrier (L₁.hor hj₁).P H =
            genericExtension N₁.carrier (L₂.hor hj₂).P H
          rw [hhor]
        let s₁ := L₁.earlier hH₁ fun _ _ ↦ L₁.valid _
        let s₂ := L₂.earlier hH₂ fun _ _ ↦ L₂.valid _
        have hjm₁ : j ∈ (L₁.world hH₁).carrier :=
          subset_genericExtension _ hH₁.one_mem (TransitiveModel.trans L₁.mem hj₁)
        have hjm₂ : j ∈ (L₂.world hH₂).carrier :=
          subset_genericExtension _ hH₂.one_mem (TransitiveModel.trans L₂.mem hj₂)
        have he₁ : L₁.order hH₁ = s₁.result hl.1 hjm₁ :=
          record_inj ((L₁.live hH₁).code.symm.trans
            (L₁.at_limit hH₁ hl fun _ _ ↦ L₁.valid _).code)
        have he₂ : L₂.order hH₂ = s₂.result hl.1 hjm₂ :=
          record_inj ((L₂.live hH₂).code.symm.trans
            (L₂.at_limit hH₂ hl fun _ _ ↦ L₂.valid _).code)
        have hprev_eq : ∀ k (hk : k ∈ j),
            apply (val H (L₁.previousNames j)) k = apply (val H (L₂.previousNames j)) k := by
          intro k hk
          have hka : k ⊆ a := fun x hx ↦ hja ((L₁.ord.mem hj₁).mem_trans hx hk)
          have hk₁ := L₁.ord.mem_trans hk hj₁
          have hk₂ := L₂.ord.mem_trans hk hj₂
          have hsk := (L₁.ord.mem hj₁).subset_of_mem hk
          have hHk₁ := (L₁.cut hk₁ hj₁ hsk).generic hH₁
          have hHk₂ := (L₂.cut hk₂ hj₂ hsk).generic hH₂
          have hhor_k : L₁.hor hk₁ = L₂.hor hk₂ := record_inj (hLrec k hka hk₁ hk₂).1
          have hpart_eq : part (L₁.hor hk₁) H = part (L₂.hor hk₂) H := by
            unfold part; rw [hhor_k]
          rw [L₁.previous_value (L₁.empty hH₁) hk, L₂.previous_value (L₂.empty hH₂) hk,
            (L₁.old_live hH₁ hk₁ hsk).code, (L₂.old_live hH₂ hk₂ hsk).code,
            L₁.old_eq hH₁ hk₁ hsk, L₂.old_eq hH₂ hk₂ hsk]
          have heq_g : ∀ {G₁ G₂ : Set ZFSet.{u}} (he : G₁ = G₂)
              (g₁ : IsGeneric (L₂.hor hk₂) G₁) (g₂ : IsGeneric (L₂.hor hk₂) G₂),
              record (L₂.order g₁) = record (L₂.order g₂) := by
            intro G₁ G₂ he g₁ g₂; subst he; rfl
          have h := ih k hk hka hk₁ hk₂ (part (L₁.hor hk₁) H) hHk₁ (hpart_eq.symm ▸ hHk₂)
          exact h.trans (heq_g hpart_eq _ hHk₂)
        have htab_eq : val H (L₁.previousNames j) = val H (L₂.previousNames j) := by
          ext z
          rw [Layout.previousNames, mem_values (L₁.empty hH₁),
            Layout.previousNames, mem_values (L₂.empty hH₂)]
          refine exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
          have h1 := L₁.previous_value (L₁.empty hH₁) hk
          have h2 := L₂.previous_value (L₂.empty hH₂) hk
          rw [table_apply _ _ _ hk, table_apply _ _ _ hk]
          change z = ZFSet.pair k (val H (L₁.code k)) ↔ z = ZFSet.pair k (val H (L₂.code k))
          rw [← h1, ← h2, hprev_eq k hk]
        rw [he₁, he₂]
        have hres_eq : ∀ {U₁ U₂ : Set ZFSet.{u}} [t₁ : TransitiveModel U₁] [t₂ : TransitiveModel U₂]
            (hU : U₁ = U₂) {t₁' t₂' : ZFSet.{u}} (ht : t₁' = t₂')
            (s₁' : Line U₁ j t₁') (s₂' : Line U₂ j t₂')
            (h1 : ∅ ∈ j) (h2₁ : j ∈ U₁) (h2₂ : j ∈ U₂),
            record (s₁'.result h1 h2₁) = record (s₂'.result h1 h2₂) := by
          intro U₁ U₂ t₁ t₂ hU t₁' t₂' ht s₁' s₂' h1 h2₁ h2₂
          subst hU; subst ht; cases Subsingleton.elim t₁ t₂; rfl
        exact hres_eq hweq htab_eq s₁ s₂ hl.1 hjm₁ hjm₂
  exact hstep _ _ hcast_ctm (s.layout hg) (s.layout hg') hrec hrec' hsame.records
    i hia hi hi' H hH hH'

/-- Replacing promises in a `CaptureMarks.Condition` by pointwise `CaptureEvents.Same` promises
preserves `Condition` and produces a forcing-equivalent condition in `CaptureMarks.poset`. -/
theorem same_promises_compat_iff {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {A a F F' : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hF : Condition P A a F) (hF' : Condition P A a F')
    (hmatch₁ : ∀ Z ∈ F, ∃ Z' ∈ F', CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one)
    (hmatch₂ : ∀ Z' ∈ F', ∃ Z ∈ F, CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one) :
    ∀ r ∈ (CaptureMarks.poset P hA).P,
      (CaptureMarks.poset P hA).Compat r (pack P A a F) ↔
        (CaptureMarks.poset P hA).Compat r (pack P A a F') := by
  have hsame_eval {Z Z' : ZFSet.{u}}
      (hZ : Code P (CaptureMarks.space M.carrier) Z)
      (hZ' : Code P (CaptureMarks.space M.carrier) Z')
      (hs : CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one)
      {G : Set ZFSet.{u}} (hg : IsGeneric P G) :
      eval (CaptureMarks.space M.carrier) Z G = eval (CaptureMarks.space M.carrier) Z' G :=
    (same_iff CaptureMarks.space_mem hZ hZ').mp hs G hg
  have hwatch_of_same {Z Z' c : ZFSet.{u}}
      (hZ : Promise P A Z) (hZ' : Promise P A Z')
      (hs : CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one)
      (hw : WatchesTree P Z c) : WatchesTree P Z' c := by
    intro p hp α hα t ht hg'
    obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    have hev : ZFSet.pair α t ∈ eval (CaptureMarks.space M.carrier) Z G := by
      rw [hsame_eval hZ.toCode hZ'.toCode hs hG]
      exact hZ'.toCode.eval_iff.mpr ⟨p, hpG, hg'⟩
    obtain ⟨q, -, hq⟩ := hZ.toCode.eval_iff.mp hev
    exact hw q (hZ.parts hq).1 α hα t ht hq
  have hroom_of_same {Z Z' b α : ZFSet.{u}}
      (hZ : Promise P A Z) (hZ' : Promise P A Z')
      (hb : b ∈ M.carrier) (hα : α ∈ aleph1In M.carrier)
      (hs : CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one)
      (hr : Room P Z b α) : Room P Z' b α :=
    room_of_read hZ' fun G hG ↦ by
      rw [← hsame_eval hZ.toCode hZ'.toCode hs hG]
      obtain ⟨s, -, hs', hf⟩ := hr.read hZ hb hα hG
      exact ⟨s, hs', hf⟩
  have hdir {G₁ G₂ : ZFSet.{u}} (h₁ : Condition P A a G₁) (h₂ : Condition P A a G₂)
      (hm : ∀ Z ∈ G₁, ∃ Z' ∈ G₂,
        CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one)
      (hm' : ∀ Z' ∈ G₂, ∃ Z ∈ G₁,
        CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one)
      {r : ZFSet.{u}} (hc : (CaptureMarks.poset P hA).Compat r (pack P A a G₁)) :
      (CaptureMarks.poset P hA).Compat r (pack P A a G₂) := by
    obtain ⟨w, hw, hwr, hw₁⟩ := hc
    obtain ⟨b, H, rfl⟩ := unpack hw
    obtain ⟨hcond, -, hba, hG₁H⟩ := pack_le.mp hw₁
    have hunion_cond : Condition P A b (H ∪ G₂) := by
      refine ⟨⟨hcond.within, hcond.apart, fun c hc' ↦ ?_, ?_⟩,
        hcond.marks, hcond.nodes, hcond.small,
        union_mem hcond.family h₂.family,
        fun Z hZ ↦ (ZFSet.mem_union.mp hZ).elim (fun h ↦ hcond.promises h) (fun h ↦ h₂.promises h),
        isCountableIn_union hcond.family h₂.family hcond.countable h₂.countable⟩
      · obtain ⟨Z, hZ, hwZ⟩ := hcond.watches c hc'
        exact ⟨Z, ZFSet.mem_union.mpr (.inl hZ), hwZ⟩
      · obtain ⟨α, hα, hbd, hrm⟩ := hcond.room
        refine ⟨α, hα, hbd, fun Z hZ ↦ ?_⟩
        rcases ZFSet.mem_union.mp hZ with hZH | hZG₂
        · exact hrm Z hZH
        · obtain ⟨Z₀, hZ₀, hs⟩ := hm' Z hZG₂
          exact hroom_of_same (h₁.promise hZ₀) (h₂.promise hZG₂) hcond.marks hα hs
            (hrm Z₀ (hG₁H hZ₀))
    have hwU : pack P A b (H ∪ G₂) ∈ (CaptureMarks.poset P hA).P :=
      (CaptureMarks.pack_mem hA).mpr hunion_cond
    refine ⟨pack P A b (H ∪ G₂), hwU, ?_,
      pack_le.mpr ⟨hunion_cond, h₂, hba, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
    obtain ⟨d, K, rfl⟩ := unpack hwr.mem_right
    obtain ⟨-, hd, hdb, hKH⟩ := pack_le.mp hwr
    exact pack_le.mpr ⟨hunion_cond, hd, hdb, fun _ h ↦ ZFSet.mem_union.mpr (.inl (hKH h))⟩
  intro r _
  exact ⟨hdir hF hF' hmatch₁ hmatch₂,
    hdir hF' hF (fun Z' hZ' ↦ let ⟨Z, hZ, hs⟩ := hmatch₂ Z' hZ'; ⟨Z, hZ, by
        exact (same_iff CaptureMarks.space_mem (hF'.promise hZ').toCode
          (hF.promise hZ).toCode).mpr fun G hg ↦
          ((same_iff CaptureMarks.space_mem (hF.promise hZ).toCode
            (hF'.promise hZ').toCode).mp hs G hg).symm⟩)
      (fun Z hZ ↦ let ⟨Z', hZ', hs⟩ := hmatch₁ Z hZ; ⟨Z', hZ',
        (same_iff CaptureMarks.space_mem (hF'.promise hZ').toCode
          (hF.promise hZ).toCode).mpr fun G hg ↦
          ((same_iff CaptureMarks.space_mem (hF.promise hZ).toCode
            (hF'.promise hZ').toCode).mp hs G hg).symm⟩)⟩

private theorem bridge_space_fixed {M : CTM.{u}}
    (b : Bridge M.carrier M.carrier θ K)
    (hfinK : fins M.carrier ∈ K) (hmap_fin : b.map (fins M.carrier) = fins M.carrier) :
    CaptureMarks.space M.carrier ∈ K ∧
      b.map (CaptureMarks.space M.carrier) = CaptureMarks.space M.carrier := by
  have hprod_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ z ∈ ρ 0, ∃ α ∈ ρ 1, ∃ s ∈ ρ 2, z = ZFSet.pair α s) ∧
      (∀ α ∈ ρ 1, ∀ s ∈ ρ 2, ∃ w ∈ ρ 0, w = ZFSet.pair α s) :=
    (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4
      (PureDelta0.isPair 1 0 2)))).and
    (PureDelta0.ball 1 (PureDelta0.ball 3 (PureDelta0.bex 2
      (PureDelta0.isPair 2 1 0))))
  have hspace_K : CaptureMarks.space M.carrier ∈ K := by
    obtain ⟨S, hSK, he⟩ := b.source.find hprod_pd [aleph1In M.carrier, fins M.carrier]
      (by simp [b.source.first, hfinK])
      (P := fun S ↦ S = CaptureMarks.space M.carrier)
      (fun S _ ↦ by
        constructor
        · rintro ⟨hs1, hs2⟩; ext z; rw [CaptureMarks.space, ZFSet.mem_prod]
          constructor
          · intro hz; obtain ⟨α, hα, s, hs, he⟩ := hs1 z hz; exact ⟨α, hα, s, hs, he⟩
          · rintro ⟨α, hα, s, hs, rfl⟩
            obtain ⟨w, hw, he⟩ := hs2 α hα s hs; exact he ▸ hw
        · rintro rfl
          exact ⟨fun z hz ↦ by
            obtain ⟨α, hα, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
            exact ⟨α, hα, s, hs, rfl⟩,
            fun α hα s hs ↦ ⟨ZFSet.pair α s, ZFSet.pair_mem_prod.mpr ⟨hα, hs⟩, rfl⟩⟩)
      ⟨CaptureMarks.space M.carrier,
        b.source.prod (b.source.member b.source.first) (b.source.member hfinK), rfl⟩
    exact he ▸ hSK
  have hmap_space : b.map (CaptureMarks.space M.carrier) = CaptureMarks.space M.carrier := by
    have h1 := (b.test hprod_pd [CaptureMarks.space M.carrier, aleph1In M.carrier, fins M.carrier]
      (by simp [hspace_K, b.source.first, hfinK])).mp ⟨
        fun z hz ↦ by
          obtain ⟨α, hα, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ⟨α, hα, s, hs, rfl⟩,
        fun α hα s hs ↦ ⟨ZFSet.pair α s, ZFSet.pair_mem_prod.mpr ⟨hα, hs⟩, rfl⟩⟩
    rw [List.map_cons, List.map_cons, List.map_cons, List.map_nil,
      b.first_fix, hmap_fin] at h1
    ext z; rw [CaptureMarks.space, ZFSet.mem_prod]
    exact ⟨fun hz ↦ let ⟨α, hα, s, hs, he⟩ := h1.1 z hz; ⟨α, hα, s, hs, he⟩,
      fun ⟨α, hα, s, hs, he⟩ ↦ let ⟨w, hw, he'⟩ := h1.2 α hα s hs; he ▸ he' ▸ hw⟩
  exact ⟨hspace_K, hmap_space⟩

private theorem fin_size_aleph1 {M : CTM.{u}} {u : ZFSet.{u}} (hu : u ∈ fins M.carrier) :
    HasInjectionIn M.carrier u (aleph1In M.carrier) := by
  have hum : u ∈ M.carrier := TransitiveModel.trans fins_mem hu
  have hfin_u : Set.Finite {x | x ∈ u} := (mem_fins.mp hu).2
  have hcnt : IsCountableIn M.carrier u := by
    classical
    let t := hfin_u.toFinset
    let l := t.toList
    let f := ZFSet.range (fun i : Fin l.length ↦ ZFSet.pair l[i] (zfNat i.val))
    have hfm : f ∈ M.carrier := by
      have hf_in : ∀ (m : List ZFSet.{u}), (∀ p ∈ m, p ∈ M.carrier) →
          (m.foldr insert ∅) ∈ M.carrier := fun m hm ↦ by
        induction m with
        | nil => exact empty_mem M.carrier
        | cons a m ihm =>
          exact insert_mem (hm a (List.mem_cons_self))
            (ihm fun p hp ↦ hm p (List.mem_cons_of_mem a hp))
      have hfeq : (List.ofFn fun i : Fin l.length ↦ ZFSet.pair l[i] (zfNat i.val)).foldr
          insert ∅ = f := by
        ext p
        have hfr' : ∀ (m : List ZFSet.{u}), p ∈ m.foldr insert ∅ ↔ p ∈ m := fun m ↦ by
          induction m with
          | nil => exact ⟨fun h ↦ (ZFSet.notMem_empty p h).elim, fun h ↦ nomatch h⟩
          | cons a m ihm =>
            change p ∈ insert a (m.foldr insert ∅) ↔ p ∈ a :: m
            rw [ZFSet.mem_insert_iff, ihm, List.mem_cons]
        rw [hfr', List.mem_ofFn, ZFSet.mem_range]
      rw [← hfeq]
      refine hf_in _ fun p hp ↦ ?_
      obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
      have hli : l[i] ∈ u := (Set.Finite.mem_toFinset hfin_u).mp
        (Finset.mem_toList.mp (List.getElem_mem i.isLt))
      exact pair_mem (TransitiveModel.trans hum hli)
        (TransitiveModel.trans omega_mem (zfNat_mem_omega i.val))
    refine ⟨f, hfm, ⟨fun p hp ↦ ?_, fun x hx ↦ ?_⟩, fun x₁ _ x₂ _ n _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
      exact ZFSet.pair_mem_prod.mpr
        ⟨(Set.Finite.mem_toFinset hfin_u).mp
          (Finset.mem_toList.mp (List.getElem_mem i.isLt)), zfNat_mem_omega i.val⟩
    · have hxl : x ∈ l := Finset.mem_toList.mpr ((Set.Finite.mem_toFinset hfin_u).mpr hx)
      obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hxl
      refine ⟨zfNat i, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, fun y hy ↦ ?_⟩
      obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
      obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp hj
      have hij : j = ⟨i, hi⟩ :=
        (List.nodup_iff_injective_getElem.mp (Finset.nodup_toList t)) he1
      rw [← he2, hij]
    · obtain ⟨i, hi⟩ := ZFSet.mem_range.mp h₁
      obtain ⟨j, hj⟩ := ZFSet.mem_range.mp h₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
      obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp hj
      have hij : j.val = i.val := zfNat_injective he
      exact congrArg (fun k : Fin l.length ↦ l[k]) (Fin.ext hij.symm)
  exact hasInjectionIn_trans hum omega_mem aleph1In_mem hcnt
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

private theorem souslin_tree_size_aleph1 {M : CTM.{u}} {T : ZFSet.{u}}
    (hT : IsBinarySouslinTreeIn M.carrier T) (hTM : T ∈ M.carrier) :
    HasInjectionIn M.carrier T (aleph1In M.carrier) := by
  have hdom_def : Definable2 M.carrier (fun t α ↦ dom t = α) := by zfdef
  let lvl (α : ZFSet.{u}) := ZFSet.sep (fun t ↦ dom t = α) T
  have hldef : Definable2 M.carrier (fun α L ↦ L = lvl α) := by
    have hd : Definable2 M.carrier (fun α L ↦ ∀ t ∈ M.carrier, t ∈ L ↔ t ∈ T ∧ dom t = α) := by
      zfdef [hdom_def]
    refine hd.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = lvl (ρ 0)
    constructor
    · intro hiff; ext t; by_cases ht : t ∈ M.carrier
      · rw [hiff t ht, ZFSet.mem_sep]
      · exact ⟨fun h ↦ (ht (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (ht (TransitiveModel.trans hTM (ZFSet.mem_sep.mp h).1)).elim⟩
    · intro he t _; rw [he, ZFSet.mem_sep]
  have hlvlM : ∀ α ∈ M.carrier, lvl α ∈ M.carrier := fun α _ ↦
    sep_mem_of_definable (by zfdef [hdom_def]) hTM
  obtain ⟨R, hRm, hRiff⟩ := replacement_of_definable hldef aleph1In_mem fun α hα ↦
    ⟨lvl α, ⟨hlvlM α (TransitiveModel.trans aleph1In_mem hα), rfl⟩, fun _ h ↦ h.2⟩
  let G := ZFSet.pairSep (fun α L ↦ L = lvl α) (aleph1In M.carrier) R
  have hGm : G ∈ M.carrier := pairSep_mem hldef aleph1In_mem hRm
  have hGfn : IsFunction G :=
    ⟨fun z hz ↦ by obtain ⟨a, -, c, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨a, c, rfl⟩,
     fun _ _ _ h₁ h₂ ↦ (Filling.pair_mem_pairSep.mp h₁).2.2.trans
       (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
  have hGd : dom G = aleph1In M.carrier := by
    ext α; rw [mem_dom]; constructor
    · rintro ⟨L, h⟩; exact (Filling.pair_mem_pairSep.mp h).1
    · intro hα
      exact ⟨lvl α, Filling.pair_mem_pairSep.mpr
        ⟨hα, (hRiff _).mpr ⟨hlvlM α (TransitiveModel.trans aleph1In_mem hα),
          α, hα, rfl⟩, rfl⟩⟩
  have hTeq : T = ZFSet.sUnion (ran G) := by
    ext t; rw [ZFSet.mem_sUnion]; constructor
    · intro ht
      obtain ⟨α, hα, hfn⟩ := hT.1 t ht
      refine ⟨lvl α, mem_ran.mpr ⟨α, Filling.pair_mem_pairSep.mpr
        ⟨hα, (hRiff _).mpr ⟨hlvlM α (TransitiveModel.trans aleph1In_mem hα),
          α, hα, rfl⟩, rfl⟩⟩, ZFSet.mem_sep.mpr ⟨ht, dom_eq_of_isFunc hfn⟩⟩
    · rintro ⟨L, hL, htL⟩
      obtain ⟨α, hα⟩ := mem_ran.mp hL
      rw [(Filling.pair_mem_pairSep.mp hα).2.2] at htL
      exact (ZFSet.mem_sep.mp htL).1
  rw [hTeq]
  refine hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In aleph1In_mem (hasInjectionIn_refl aleph1In_mem) hGm hGfn hGd
    fun α hα ↦ ?_
  have hαV := TransitiveModel.trans aleph1In_mem hα
  rw [apply_eq_of_mem hGfn (Filling.pair_mem_pairSep.mpr
    ⟨hα, (hRiff _).mpr ⟨hlvlM α hαV, α, hα, rfl⟩, rfl⟩)]
  refine hasInjectionIn_trans (hlvlM α hαV) omega_mem aleph1In_mem
    (hT.2.2.2.2.2 (lvl α) (hlvlM α hαV) ZFSet.sep_subset fun s hs t ht hne hst ↦ ?_)
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨hsT, hsd⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨htT, htd⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨_, _, hfs⟩ := hT.1 s hsT
  obtain ⟨_, _, hft⟩ := hT.1 t htT
  exact hne (ZFSet.ext fun p ↦ ⟨fun hp ↦ hst hp, fun hp ↦ by
    obtain ⟨β, hβ, i, -, rfl⟩ := ZFSet.mem_prod.mp (hft.1 hp)
    have hβs : β ∈ dom s := (hsd.trans htd.symm).symm ▸ (dom_eq_of_isFunc hft).symm ▸ hβ
    obtain ⟨j, hj⟩ := mem_dom.mp hβs
    exact ((hft.2 β hβ).choose_spec.2 j (hst hj) |>.trans
      ((hft.2 β hβ).choose_spec.2 i hp).symm) ▸ hj⟩)

private theorem bridge_fixes_above_fin {M : CTM.{u}}
    (b : Bridge M.carrier M.carrier θ K) {A r : ZFSet.{u}}
    (hATrees : A ⊆ TreePoset.trees M.carrier)
    (hrK : r ∈ K) (hrf : r ∈ fins M.carrier) (hrw : Within A r) :
    b.map r = r ∧ ∀ s ∈ fins M.carrier, Above s r → s ∈ K ∧ b.map s = s := by
  have hr_sub : r ⊆ K := b.source.small hrK (fin_size_aleph1 hrf)
  have hfix_elem {d : ZFSet.{u}} (hd : Above {d} r) (hdn : d ∈ nodes M.carrier) :
      d ∈ K ∧ b.map d = d := by
    obtain ⟨c, hc, hcd⟩ := hd d (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨T, hTA, y, hyT, rfl⟩ := hrw c hc
    obtain ⟨hTK, -⟩ := b.source.unpair (hr_sub hc)
    obtain ⟨S, -, x, hxS, rfl⟩ := mem_nodes.mp hdn
    obtain ⟨rfl, -⟩ := nodeLe_pair.mp hcd
    have hTT := (mem_trees.mp (hATrees hTA)).2
    have hTM := (mem_trees.mp (hATrees hTA)).1
    have hTsub : T ⊆ K := b.source.small hTK (souslin_tree_size_aleph1 hTT hTM)
    have hxK : x ∈ K := hTsub hxS
    refine ⟨b.source.pair hTK hxK, ?_⟩
    rw [b.pair hTK hxK, bridge_fixes_binary_souslin_tree b hTK hTT,
      bridge_fixes_node b hxK (hTT.1 x hxS)]
  have hmr : b.map r = r := b.fixed_set hrK (fin_size_aleph1 hrf) fun c hc ↦
    (hfix_elem (fun d hd ↦ ⟨c, hc, by
      obtain rfl := ZFSet.mem_singleton.mp hd
      obtain ⟨T, -, y, -, rfl⟩ := hrw d hc
      exact nodeLe_pair.mpr ⟨rfl, subset_rfl⟩⟩) ((mem_fins.mp hrf).1 hc)).2
  refine ⟨hmr, fun s hsf hsa ↦ ?_⟩
  have hsf' : ∀ d ∈ s, d ∈ K ∧ b.map d = d := fun d hd ↦
    hfix_elem (fun e he ↦ hsa e (ZFSet.mem_singleton.mp he ▸ hd)) ((mem_fins.mp hsf).1 hd)
  have hfin_set : Set.Finite {d | d ∈ s} := (mem_fins.mp hsf).2
  have hfr : ∀ (l : List ZFSet.{u}) x, x ∈ l.foldr insert (∅ : ZFSet.{u}) ↔ x ∈ l := fun l x ↦ by
    induction l with
    | nil => exact ⟨fun h ↦ (ZFSet.notMem_empty x h).elim, fun h ↦ nomatch h⟩
    | cons c l ihl =>
      change x ∈ insert c (l.foldr insert (∅ : ZFSet.{u})) ↔ x ∈ c :: l
      rw [ZFSet.mem_insert_iff, ihl, List.mem_cons]
  have hsK : s ∈ K := by
    classical
    have hfin_in : ∀ (t : Finset ZFSet.{u}), (∀ d ∈ t, d ∈ K) →
        (t.toList.foldr insert (∅ : ZFSet.{u})) ∈ K := fun t ht ↦ by
      induction t using Finset.induction_on with
      | empty => simpa using b.source.empty
      | insert a t ha ih =>
        have haK := ht a (Finset.mem_insert_self a t)
        have htK := ih fun d hd ↦ ht d (Finset.mem_insert_of_mem hd)
        have heq : (insert a t).toList.foldr insert (∅ : ZFSet.{u}) =
            insert a (t.toList.foldr insert (∅ : ZFSet.{u})) := by
          ext x
          rw [hfr, Finset.mem_toList, Finset.mem_insert, ZFSet.mem_insert_iff, hfr,
            Finset.mem_toList]
        rw [heq]
        exact elemSubmodel_insert_mem b.source.mem b.source.regular b.source.omega
          b.source.elem haK htK
    let t := hfin_set.toFinset
    have hseq : t.toList.foldr insert (∅ : ZFSet.{u}) = s := by
      ext x
      rw [hfr, Finset.mem_toList, Set.Finite.mem_toFinset]; rfl
    exact hseq ▸ hfin_in t fun d hd ↦ (hsf' d ((Set.Finite.mem_toFinset _).mp hd)).1
  exact ⟨hsK, b.fixed_set hsK (fin_size_aleph1 hsf) fun d hd ↦ (hsf' d hd).2⟩

private theorem bridge_maps_promise {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (b : Bridge M.carrier M.carrier θ K)
    (hQP : Q.P ∈ K) (hQL : Q.le ∈ K)
    (hmapP : b.map Q.P = Q.P) (hmapL : b.map Q.le = Q.le)
    {A Z : ZFSet.{u}} (hAK : A ∈ K)
    (hATrees : A ⊆ TreePoset.trees M.carrier)
    (hfinK : fins M.carrier ∈ K) (hmap_fin : b.map (fins M.carrier) = fins M.carrier)
    (hZK : Z ∈ K) (hZ : Promise Q A Z) :
    ∃ r₀ ∈ K, r₀ ∈ fins M.carrier ∧ Within A r₀ ∧
      b.map r₀ = r₀ ∧
      (∀ s ∈ fins M.carrier, Above s r₀ → s ∈ K ∧ b.map s = s) ∧
      (∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
        Gives Z p α t → Above t r₀) ∧
      (∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
        Gives (b.map Z) p α t → Above t r₀) ∧
      Promise Q A (b.map Z) := by
  obtain ⟨hspace_K, hmap_space⟩ := bridge_space_fixed b hfinK hmap_fin
  have hcode' : CaptureEvents.Code Q (CaptureMarks.space M.carrier) (b.map Z) := by
    have hsub_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ z ∈ ρ 0, ∃ p ∈ ρ 1, ∃ y ∈ ρ 2, z = ZFSet.pair p y :=
      PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))
    have hdown_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ p ∈ ρ 1, ∀ q ∈ ρ 1, ∀ t ∈ ρ 2,
          ZFSet.pair q p ∈ ρ 3 → ZFSet.pair p t ∈ ρ 0 → ZFSet.pair q t ∈ ρ 0 :=
      PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 2 6).imp
          ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.pair_mem 1 0 3)))))
    have hsub1 := (b.test hsub_pd [Z, Q.P, CaptureMarks.space M.carrier]
      (by simp [hZK, hQP, hspace_K])).mp fun z hz ↦ by
        obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hZ.sub hz)
        exact ⟨p, hp, y, hy, rfl⟩
    have hdown1 := (b.test hdown_pd [Z, Q.P, CaptureMarks.space M.carrier, Q.le]
      (by simp [hZK, hQP, hspace_K, hQL])).mp fun p _ q _ t _ hqp hpt ↦ hZ.down hqp hpt
    rw [List.map_cons, List.map_cons, List.map_cons, List.map_nil, hmapP, hmap_space] at hsub1
    rw [List.map_cons, List.map_cons, List.map_cons, List.map_cons, List.map_nil,
      hmapP, hmap_space, hmapL] at hdown1
    refine ⟨b.target.sub (b.image hZK),
      fun z hz ↦ let ⟨p, hp, y, hy, he⟩ := hsub1 z hz; he ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hy⟩,
      fun p q t hqp hpt ↦ ?_⟩
    have hsub' : b.map Z ⊆ ZFSet.prod Q.P (CaptureMarks.space M.carrier) :=
      fun z hz ↦ let ⟨p', hp', y', hy', he⟩ := hsub1 z hz; he ▸ ZFSet.pair_mem_prod.mpr ⟨hp', hy'⟩
    obtain ⟨hp, ht⟩ := ZFSet.pair_mem_prod.mp (hsub' hpt)
    exact hdown1 p hp q hqp.mem_left t ht hqp hpt
  have hroots_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ p ∈ ρ 1, ∀ α ∈ ρ 2, ∀ t ∈ ρ 3, Gives (ρ 4) p α t → Above t (ρ 0) :=
    (PureDelta0.ball 1 (PureDelta0.ball 3 (PureDelta0.ball 5
      ((pure_gives 7 2 1 0).imp (pureDelta0_above 0 3))))).of_iff fun _ ↦ by
      simp only [envCons_zero, envCons_succ]
  obtain ⟨r₀_raw, hr₀_raw_f, hr₀_raw_w, hr₀_raw_a⟩ := hZ.roots
  have hr₀_pack : ∃ r ∈ K, r ∈ fins M.carrier ∧ Within A r ∧
      ∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
        Gives Z p α t → Above t r := by
    have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ρ 0 ∈ ρ 1 ∧ Within (ρ 2) (ρ 0) ∧
        ∀ p ∈ ρ 3, ∀ α ∈ ρ 4, ∀ t ∈ ρ 5, Gives (ρ 6) p α t → Above t (ρ 0) :=
      ((PureDelta0.mem 0 1).and
        ((PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.bex 0
          (PureDelta0.isPair 1 0 2)))).and
        (PureDelta0.ball 3 (PureDelta0.ball 5 (PureDelta0.ball 7
          ((pure_gives 9 2 1 0).imp (pureDelta0_above 0 3))))))).of_iff fun _ ↦ by
        simp only [envCons_zero, envCons_succ]; rfl
    exact b.source.find hpd
      [fins M.carrier, A, Q.P, aleph1In M.carrier, fins M.carrier, Z]
      (by simp [hfinK, hAK, hQP, b.source.first, hZK])
      (P := fun r ↦ r ∈ fins M.carrier ∧ Within A r ∧
        ∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
          Gives Z p α t → Above t r)
      (fun _ _ ↦ Iff.rfl)
      ⟨r₀_raw, b.source.down (b.source.member hfinK) hr₀_raw_f,
        hr₀_raw_f, hr₀_raw_w, hr₀_raw_a⟩
  obtain ⟨r₀, hr₀K, hr₀f, hr₀w, hr₀a⟩ := hr₀_pack
  obtain ⟨hmap_r₀, hfix_above⟩ := bridge_fixes_above_fin b hATrees hr₀K hr₀f hr₀w
  have hr₀a' : ∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
      Gives (b.map Z) p α t → Above t r₀ := by
    have h1 := (b.test hroots_pd [r₀, Q.P, aleph1In M.carrier, fins M.carrier, Z]
      (by simp [hr₀K, hQP, b.source.first, hfinK, hZK])).mp hr₀a
    simpa [hmap_r₀, hmapP, b.first_fix, hmap_fin] using h1
  have hlevel' : ∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
      Gives (b.map Z) p α t → Level t α := by
    have hlv_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ p ∈ ρ 0, ∀ α ∈ ρ 1, ∀ t ∈ ρ 2, Gives (ρ 3) p α t → Level t α :=
      (PureDelta0.ball 0 (PureDelta0.ball 2 (PureDelta0.ball 4
        ((pure_gives 6 2 1 0).imp (pure_level 0 1))))).of_iff fun _ ↦ by
        simp only [envCons_zero, envCons_succ]
    have h1 := (b.test hlv_pd [Q.P, aleph1In M.carrier, fins M.carrier, Z]
      (by simp [hQP, b.source.first, hfinK, hZK])).mp hZ.level
    simpa [hmapP, b.first_fix, hmap_fin] using h1
  have hprune' : ∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
      Gives (b.map Z) p α t → ∀ β ∈ aleph1In M.carrier, α ⊆ β →
      ∃ q ∈ Q.P, Q.Le q p ∧ ∃ u ∈ fins M.carrier, Gives (b.map Z) q β u ∧ Above u t := by
    have hpr_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ p ∈ ρ 0, ∀ α ∈ ρ 1, ∀ t ∈ ρ 2, Gives (ρ 3) p α t →
          ∀ β ∈ ρ 1, α ⊆ β → ∃ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 4 ∧
            ∃ u ∈ ρ 2, Gives (ρ 3) q β u ∧ Above u t :=
      (PureDelta0.ball 0 (PureDelta0.ball 2 (PureDelta0.ball 4
        ((pure_gives 6 2 1 0).imp (PureDelta0.ball 4
          ((PureDelta0.subset 2 0).imp (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 4 9).and (PureDelta0.bex 7
              ((pure_gives 9 1 2 0).and (pureDelta0_above 0 3))))))))))).of_iff fun _ ↦ by
        simp only [envCons_zero, envCons_succ]
    have h1 := (b.test hpr_pd [Q.P, aleph1In M.carrier, fins M.carrier, Z, Q.le]
      (by simp [hQP, b.source.first, hfinK, hZK, hQL])).mp hZ.prune
    simpa [hmapP, b.first_fix, hmap_fin, hmapL, ForcingPoset.Le] using h1
  exact ⟨r₀, hr₀K, hr₀f, hr₀w, hmap_r₀, hfix_above, hr₀a, hr₀a',
    ⟨hcode', ⟨r₀, hr₀f, hr₀w, hr₀a'⟩, hlevel', hprune'⟩⟩

/-- A `CaptureHull.Bridge` fixing `fins`, a ccc forcing `Q`, its model part `Q.P ∩ K`, and `A`
maps every promise `Z ∈ K` to a `CaptureEvents.Same` promise. -/
theorem promise_same_of_bridge {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (b : Bridge M.carrier M.carrier θ K)
    (hQP : Q.P ∈ K) (hQL : Q.le ∈ K) (_hQ1 : Q.one ∈ K)
    (hQcc : HasCCC M.carrier Q)
    (hmapP : b.map Q.P = Q.P) (hmapL : b.map Q.le = Q.le) (_hmap1 : b.map Q.one = Q.one)
    (hfix_Q : ∀ t ∈ Q.P, t ∈ K → b.map t = t)
    {A Z : ZFSet.{u}} (hAK : A ∈ K)
    (hATrees : A ⊆ TreePoset.trees M.carrier)
    (hfinK : fins M.carrier ∈ K) (hmap_fin : b.map (fins M.carrier) = fins M.carrier)
    (hZK : Z ∈ K) (hZ : Promise Q A Z) :
    Promise Q A (b.map Z) ∧
      CaptureEvents.Same Q (CaptureMarks.space M.carrier) Z (b.map Z) Q.one := by
  obtain ⟨r₀, -, -, -, -, hfix_above, hr₀a, hr₀a', hZ'_prom⟩ :=
    bridge_maps_promise b hQP hQL hmapP hmapL hAK hATrees hfinK hmap_fin hZK hZ
  refine ⟨hZ'_prom, (same_iff CaptureMarks.space_mem hZ.toCode hZ'_prom.toCode).mpr fun G hG ↦ ?_⟩
  ext z
  by_cases hz : z ∈ CaptureMarks.space M.carrier
  · obtain ⟨α, hα, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [hZ.toCode.eval_iff, hZ'_prom.toCode.eval_iff]
    by_cases hAb : Above s r₀
    · obtain ⟨hsK, hms⟩ := hfix_above s hs hAb
      have hmα : b.map α = α := b.fixed hα
      have hmpair : b.map (ZFSet.pair α s) = ZFSet.pair α s := by
        rw [b.pair (b.source.all hα) hsK, hmα, hms]
      let S := ZFSet.sep (fun p ↦ Gives Z p α s) Q.P
      have hS_sub : S ⊆ Q.P := ZFSet.sep_subset
      have hS_m : S ∈ M.carrier := by
        have hpsM : ∀ z ∈ [Z, α, s], z ∈ M.carrier := fun z hz ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          exacts [hZ.mem, b.source.inside (b.source.all hα), b.source.inside hsK]
        exact sep_mem_of_definable
          ((pure_gives 1 0 2 3).toDefinable1 (M := M.carrier) [Z, α, s] hpsM
            |>.of_iff fun _ _ ↦ Iff.rfl) Q.P_mem
      have hSK : S ∈ K := by
        obtain ⟨φg, -, hφg⟩ := pure_gives 1 0 2 3
        have hpsK : ∀ z ∈ [Z, α, s], z ∈ K := fun z hz ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          exacts [hZK, b.source.all hα, hsK]
        exact elemSubmodel_sep_mem b.source.elem
          (heredCardLtIn_isTransitive b.source.mem b.source.regular.1)
          (φ := φg)
          (b.source.listed hpsK)
          hQP (b.source.subset hS_m (b.source.member hQP) hS_sub) hS_sub fun p hp ↦ by
            rw [ZFSet.mem_sep, and_iff_right hp]
            exact (hφg (space M.carrier θ) (fun _ _ ha hb ↦ b.source.down ha hb)
              (envCons p (envOfList [Z, α, s]))
              (fun i ↦ by
                cases i with
                | zero => exact b.source.down (b.source.member hQP) hp
                | succ k => exact b.source.member (b.source.listed hpsK k))).symm
      obtain ⟨A₀, hA₀ant, hA₀S, hA₀max⟩ := exists_max_antichain_in_subset Q hS_m hS_sub
      have hmax_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ⊆ ρ 3 ∧
          (∀ x ∈ ρ 0, ∀ y ∈ ρ 0, x ≠ y →
            ¬ ∃ w ∈ ρ 1, ZFSet.pair w x ∈ ρ 2 ∧ ZFSet.pair w y ∈ ρ 2) ∧
          ∀ p ∈ ρ 3, ∃ q ∈ ρ 0, ∃ w ∈ ρ 1, ZFSet.pair w p ∈ ρ 2 ∧ ZFSet.pair w q ∈ ρ 2 :=
        (PureDelta0.subset 0 3).and
          ((PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
            (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 2 5).and
              (PureDelta0.pair_mem 0 1 5))).not))).and
          (PureDelta0.ball 3 (PureDelta0.bex 1 (PureDelta0.bex 3
            ((PureDelta0.pair_mem 0 2 5).and (PureDelta0.pair_mem 0 1 5))))))
      obtain ⟨B, hBK, hBsub, hBanti, hBmax⟩ := b.source.find hmax_pd [Q.P, Q.le, S]
        (by simp [hQP, hQL, hSK])
        (P := fun B ↦ B ⊆ S ∧
          (∀ x ∈ B, ∀ y ∈ B, x ≠ y → ¬ ∃ w ∈ Q.P, Q.Le w x ∧ Q.Le w y) ∧
          ∀ p ∈ S, ∃ q ∈ B, Q.Compat p q)
        (fun _ _ ↦ by simp [ForcingPoset.Le, ForcingPoset.Compat])
        ⟨A₀, b.source.subset ((mem_antichainsIn Q).mp hA₀ant).1 (b.source.member hSK) hA₀S,
          hA₀S, ((mem_antichainsIn Q).mp hA₀ant).2.2, hA₀max⟩
      have hBcnt : IsCountableIn M.carrier B :=
        hQcc B (b.source.inside hBK) ⟨fun x hx ↦ hS_sub (hBsub hx), hBanti⟩
      have hBsz : HasInjectionIn M.carrier B (aleph1In M.carrier) :=
        hasInjectionIn_trans (b.source.inside hBK) omega_mem aleph1In_mem hBcnt
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
      have hBKsub : B ⊆ K := b.source.small hBK hBsz
      have hmapB : b.map B = B := b.fixed_set hBK hBsz fun t ht ↦
        hfix_Q t (hS_sub (hBsub ht)) (hBKsub ht)
      have hBmax_raw : ∀ p ∈ Q.P, Gives Z p α s → ∃ q ∈ B, Q.Compat p q :=
        fun p hp hZ' ↦ hBmax p (ZFSet.mem_sep.mpr ⟨hp, hZ'⟩)
      have hBmax' : ∀ p ∈ Q.P, Gives (b.map Z) p α s → ∃ q ∈ B, Q.Compat p q := by
        have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
            ∀ p ∈ ρ 0, Gives (ρ 1) p (ρ 2) (ρ 3) →
              ∃ q ∈ ρ 4, ∃ w ∈ ρ 0, ZFSet.pair w p ∈ ρ 5 ∧ ZFSet.pair w q ∈ ρ 5 :=
          (PureDelta0.ball 0 ((pure_gives 2 0 3 4).imp (PureDelta0.bex 5
            (PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 8).and
              (PureDelta0.pair_mem 0 1 8)))))).of_iff fun _ ↦ by
            simp only [envCons_zero, envCons_succ]
        have h1 := (b.test hpd [Q.P, Z, α, s, B, Q.le]
          (by simp [hQP, hZK, b.source.all hα, hsK, hBK, hQL])).mp hBmax_raw
        simpa [hmapP, hmα, hms, hmapB, hmapL, ForcingPoset.Compat, ForcingPoset.Le] using h1
      have hleft : (∃ p ∈ G, Gives Z p α s) ↔ ∃ q ∈ B, q ∈ G := by
        constructor
        · rintro ⟨p, hpG, hpZ⟩
          have hd : Definable1 M.carrier fun w ↦ ∃ q ∈ B, Q.Le w q := by
            have := b.source.inside hBK; have := Q.le_mem
            unfold ForcingPoset.Le; zfdef
          obtain ⟨w, hwG, ⟨q, hqB, hwq⟩, -⟩ := hG.meets_definable_denseBelow hpG hd
            fun r hr hrp ↦ by
              obtain ⟨q, hqB, w, hw, hwr, hwq⟩ := hBmax_raw r hr (hZ.down hrp hpZ)
              exact ⟨w, hw, hwr, q, hqB, hwq⟩
          exact ⟨q, hqB, hG.upward hwG (hS_sub (hBsub hqB)) hwq⟩
        · rintro ⟨q, hqB, hqG⟩; exact ⟨q, hqG, (ZFSet.mem_sep.mp (hBsub hqB)).2⟩
      have hright : (∃ p ∈ G, Gives (b.map Z) p α s) ↔ ∃ q ∈ B, q ∈ G := by
        have hBsub' : ∀ q ∈ B, Gives (b.map Z) q α s := fun q hqB ↦ by
          have hqZ := (ZFSet.mem_sep.mp (hBsub hqB)).2
          have hqP := hS_sub (hBsub hqB)
          have h := (b.mem (b.source.pair (hBKsub hqB)
            (b.source.pair (b.source.all hα) hsK)) hZK).mp hqZ
          rw [b.pair (hBKsub hqB) (b.source.pair (b.source.all hα) hsK),
            hfix_Q q hqP (hBKsub hqB), hmpair] at h
          exact h
        constructor
        · rintro ⟨p, hpG, hpZ⟩
          have hd : Definable1 M.carrier fun w ↦ ∃ q ∈ B, Q.Le w q := by
            have := b.source.inside hBK; have := Q.le_mem
            unfold ForcingPoset.Le; zfdef
          obtain ⟨w, hwG, ⟨q, hqB, hwq⟩, -⟩ := hG.meets_definable_denseBelow hpG hd
            fun r hr hrp ↦ by
              obtain ⟨q, hqB, w, hw, hwr, hwq⟩ := hBmax' r hr (hZ'_prom.down hrp hpZ)
              exact ⟨w, hw, hwr, q, hqB, hwq⟩
          exact ⟨q, hqB, hG.upward hwG (hS_sub (hBsub hqB)) hwq⟩
        · rintro ⟨q, hqB, hqG⟩; exact ⟨q, hqG, hBsub' q hqB⟩
      exact hleft.trans hright.symm
    · constructor
      · rintro ⟨p, hpG, hpZ⟩; exact (hAb (hr₀a p (hG.subset hpG) α hα s hs hpZ)).elim
      · rintro ⟨p, hpG, hpZ⟩; exact (hAb (hr₀a' p (hG.subset hpG) α hα s hs hpZ)).elim
  · exact ⟨fun h ↦ (hz (ZFSet.sep_subset h)).elim,
      fun h ↦ (hz (ZFSet.sep_subset h)).elim⟩

end TopologyByExample.Forcing.CaptureFinal
