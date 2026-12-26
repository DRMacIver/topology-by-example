/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.PaneBridge
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Interface
public import TopologyByExample.Forcing.Capture.Mixed.Context.Sources
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Marking
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Destruction
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Commute
public import TopologyByExample.Forcing.Capture.Mixed.Single.Preservation
public import TopologyByExample.Forcing.Capture.Mixed.AlignLimit.Last

/-!
# Orders and promises which depend only on earlier data

* `simple_up`: a simple code stays simple in an extension which preserves `ω₁` and `ω₂`.
* `order_eq_of_same`: if two generic filters of the preparation give the same horizontal and pattern
  orders up to a cut, then they give the same vertical orders up to this cut.
* `same_promises_compat_iff`: replacing the promises of a condition by equivalent ones gives an
  equivalent condition.
* `promise_same_of_bridge`: an elementary map which fixes the finite sets of nodes and the pattern
  order in the submodel maps each promise to an equivalent one.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset FormulaMeta

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {θ K : ZFSet.{u}}

/-- `CaptureSymmetry.Simple` is upward absolute across extensions preserving `ω₁` and `ω₂`. -/
theorem simple_up (hsub : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) (h2 : aleph2In W = aleph2In V)
    {x : ZFSet.{u}} (hx : Simple V x) : Simple W x := by
  induction hx with
  | ordinal h => exact .ordinal (h2 ▸ h)
  | small hm hsz _ ih => exact .small (hsub hm) (h1 ▸ HasInjectionIn.in_larger_model hsz hsub) ih

/-- Equal horizontal and pattern records through cut `a` imply equal vertical forcing orders. -/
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
  have hcast : M.extend R hg = M.extend R hg' := by
    cases h₁ : M.extend R hg; cases h₂ : M.extend R hg'
    have hw := hsame.world; simp only [h₁, h₂] at hw; subst hw; rfl
  have hstep : ∀ (N₁ N₂ : CTM.{u}) (_ : N₁ = N₂)
      (L₁ : Layout N₁) (L₂ : Layout N₂),
      L₁.recipe = markAll → L₂.recipe = markAll →
      (∀ j, j ⊆ a → ∀ hj₁ : j ∈ L₁.δ, ∀ hj₂ : j ∈ L₂.δ,
        record (L₁.hor hj₁) = record (L₂.hor hj₂) ∧
        record (L₁.pat hj₁) = record (L₂.pat hj₂)) →
      ∀ j, j ⊆ a → ∀ (hj₁ : j ∈ L₁.δ) (hj₂ : j ∈ L₂.δ)
        H (hH₁ : IsGeneric (L₁.hor hj₁) H) (hH₂ : IsGeneric (L₂.hor hj₂) H),
        record (L₁.order hH₁) = record (L₂.order hH₂) := by
    intro N₁ N₂ hN L₁ L₂ hLrec₁ hLrec₂ hLrec j
    subst hN
    induction j using ZFSet.inductionOn with
    | h j ih =>
      intro hja hj₁ hj₂ H hH₁ hH₂
      have hhor : L₁.hor hj₁ = L₂.hor hj₂ := record_inj (hLrec j hja hj₁ hj₂).1
      have hweq : (L₁.world hH₁).carrier = (L₂.world hH₂).carrier := by
        change genericExtension N₁.carrier (L₁.hor hj₁).P H =
          genericExtension N₁.carrier (L₂.hor hj₂).P H; rw [hhor]
      rcases CaptureStages.split (L₁.ord.mem hj₁) with rfl | ⟨k, rfl, -⟩ | hl
      · rw [record_inj ((L₁.live hH₁).code.symm.trans (L₁.at_zero (L₁.empty hH₁)).code),
            record_inj ((L₂.live hH₂).code.symm.trans (L₂.at_zero (L₂.empty hH₂)).code)]
        exact (fun {U₁ U₂ : Set ZFSet.{u}} [t₁ : TransitiveModel U₁] [t₂ : TransitiveModel U₂]
            (h : U₁ = U₂) ↦ by subst h; cases Subsingleton.elim t₁ t₂; rfl) hweq
      · have hkj := ZFSet.mem_insert k k
        have hka : k ⊆ a := fun _ hx ↦ hja (ZFSet.mem_insert_of_mem _ hx)
        have hk₁ := L₁.ord.mem_trans hkj hj₁; have hk₂ := L₂.ord.mem_trans hkj hj₂
        have hsk : k ⊆ insert k k := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
        have hhor_k : L₁.hor hk₁ = L₂.hor hk₂ := record_inj (hLrec k hka hk₁ hk₂).1
        have hpat_k : L₁.pat hk₁ = L₂.pat hk₂ := record_inj (hLrec k hka hk₁ hk₂).2
        have hHk₁ := (L₁.cut hk₁ hj₁ hsk).generic hH₁
        have hHk₂ := (L₂.cut hk₂ hj₂ hsk).generic hH₂
        have hpart : part (L₁.hor hk₁) H = part (L₂.hor hk₂) H := by unfold part; rw [hhor_k]
        have hord_k : record (L₁.order hHk₁) = record (L₂.order hHk₂) := by
          have heq_g : ∀ {G₁ G₂ : Set ZFSet.{u}} (_ : G₁ = G₂)
              (g₁ : IsGeneric (L₂.hor hk₂) G₁) (g₂ : IsGeneric (L₂.hor hk₂) G₂),
              record (L₂.order g₁) = record (L₂.order g₂) := by
            intro _ _ he _ _; subst he; rfl
          exact (ih k hkj hka hk₁ hk₂ (part (L₁.hor hk₁) H) hHk₁ (hpart ▸ hHk₂)).trans
            (heq_g hpart (hpart ▸ hHk₂) hHk₂)
        obtain ⟨R₁, hr₁⟩ :=
          L₁.total.uses (P := L₁.order hHk₁) (L₁.live hHk₁).top (L₁.patternsAt hHk₁)
        obtain ⟨R₂, hr₂⟩ :=
          L₂.total.uses (P := L₂.order hHk₂) (L₂.live hHk₂).top (L₂.patternsAt hHk₂)
        rw [show record (L₁.order hH₁) = record (L₁.presentAt (L₁.live hHk₁) R₁).poset by
              rw [CaptureNoNew.next_eq hH₁ hk₁ hsk hHk₁ hr₁]; rfl,
            show record (L₂.order hH₂) = record (L₂.presentAt (L₂.live hHk₂) R₂).poset by
              rw [CaptureNoNew.next_eq hH₂ hk₂ hsk hHk₂ hr₂]; rfl]
        have hwk : L₁.world hHk₁ = L₂.world hHk₂ := by
          cases h₁ : L₁.world hHk₁; cases h₂ : L₂.world hHk₂
          have hw : (L₁.world hHk₁).carrier = (L₂.world hHk₂).carrier := by
            change genericExtension N₁.carrier (L₁.hor hk₁).P _ =
              genericExtension N₁.carrier (L₂.hor hk₂).P _
            rw [hpart, hhor_k]
          simp only [h₁, h₂] at hw; subst hw; rfl
        have hnext_uniq : ∀ (W₁ W₂ : CTM.{u}) (_ : W₁ = W₂)
            (P₁ : ForcingPoset W₁.carrier) (P₂ : ForcingPoset W₂.carrier)
            (_ : record P₁ = record P₂)
            (Q₁ : ForcingPoset W₁.carrier) (Q₂ : ForcingPoset W₂.carrier)
            (_ : record Q₁ = record Q₂)
            (d₁ : ForcedPosetData W₁ P₁) (d₂ : ForcedPosetData W₂ P₂)
            (_ : Uses markAll Q₁ d₁) (_ : Uses markAll Q₂ d₂)
            (hm₁ : k ∈ W₁.carrier) (hm₂ : k ∈ W₂.carrier)
            (hf₁ : Fresh P₁.P (insert k k)) (hf₂ : Fresh P₂.P (insert k k)),
            record (CaptureStages.present d₁ (insert_mem hm₁ hm₁) hf₁).poset =
              record (CaptureStages.present d₂ (insert_mem hm₂ hm₂) hf₂).poset := by
          intro W₁ W₂ hW P₁ P₂ hP Q₁ Q₂ hQ d₁ d₂ hd₁ hd₂ hm₁ hm₂ hf₁ hf₂
          subst hW; obtain rfl := record_inj hP; obtain rfl := record_inj hQ
          exact (CaptureStages.next_iff hd₂ (insert_mem hm₁ hm₁) hf₁).mp
            ((CaptureStages.next_iff hd₁ (insert_mem hm₁ hm₁) hf₁).mpr rfl)
        have hkm₁ : k ∈ (L₁.world hHk₁).carrier :=
          subset_genericExtension _ hHk₁.one_mem (trans L₁.mem hk₁)
        have hkm₂ : k ∈ (L₂.world hHk₂).carrier :=
          subset_genericExtension _ hHk₂.one_mem (trans L₂.mem hk₂)
        exact hnext_uniq _ _ hwk _ _ hord_k _ _
          (by exact record_lift_congr hpat_k _ _)
          R₁ R₂ (hLrec₁ ▸ hr₁) (hLrec₂ ▸ hr₂) hkm₁ hkm₂
          ((L₁.live hHk₁).fresh (L₁.ord.mem hj₁) hkj)
          ((L₂.live hHk₂).fresh (L₂.ord.mem hj₂) hkj)
      · let s₁ := L₁.earlier hH₁ fun _ _ ↦ L₁.valid _
        let s₂ := L₂.earlier hH₂ fun _ _ ↦ L₂.valid _
        have hjm₁ : j ∈ (L₁.world hH₁).carrier :=
          subset_genericExtension _ hH₁.one_mem (trans L₁.mem hj₁)
        have hjm₂ : j ∈ (L₂.world hH₂).carrier :=
          subset_genericExtension _ hH₂.one_mem (trans L₂.mem hj₂)
        have htab : val H (L₁.previousNames j) = val H (L₂.previousNames j) := by
          ext z
          rw [Layout.previousNames, mem_values (L₁.empty hH₁),
              Layout.previousNames, mem_values (L₂.empty hH₂)]
          refine exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
          rw [table_apply _ _ _ hk, table_apply _ _ _ hk]
          change z = ZFSet.pair k (val H (L₁.code k)) ↔ z = ZFSet.pair k (val H (L₂.code k))
          have hka : k ⊆ a := fun _ hx ↦ hja ((L₁.ord.mem hj₁).mem_trans hx hk)
          have hk₁ := L₁.ord.mem_trans hk hj₁; have hk₂ := L₂.ord.mem_trans hk hj₂
          have hsk := (L₁.ord.mem hj₁).subset_of_mem hk
          have hHk₁ := (L₁.cut hk₁ hj₁ hsk).generic hH₁
          have hHk₂ := (L₂.cut hk₂ hj₂ hsk).generic hH₂
          have hpart : part (L₁.hor hk₁) H = part (L₂.hor hk₂) H := by
            unfold part; rw [record_inj (hLrec k hka hk₁ hk₂).1]
          rw [(L₁.old_live hH₁ hk₁ hsk).code, (L₂.old_live hH₂ hk₂ hsk).code]
          have heq_g : ∀ {G₁ G₂ : Set ZFSet.{u}} (_ : G₁ = G₂)
              (g₁ : IsGeneric (L₂.hor hk₂) G₁) (g₂ : IsGeneric (L₂.hor hk₂) G₂),
              record (L₂.order g₁) = record (L₂.order g₂) := by
            intro _ _ he _ _; subst he; rfl
          have hord_k : record (L₁.order hHk₁) = record (L₂.order hHk₂) :=
            (ih k hk hka hk₁ hk₂ (part (L₁.hor hk₁) H) hHk₁ (hpart ▸ hHk₂)).trans
              (heq_g hpart (hpart ▸ hHk₂) hHk₂)
          rw [L₁.old_eq hH₁ hk₁ hsk, L₂.old_eq hH₂ hk₂ hsk]
          exact iff_of_eq (congrArg (fun r ↦ z = ZFSet.pair k r) hord_k)
        rw [record_inj ((L₁.live hH₁).code.symm.trans
              (L₁.at_limit hH₁ hl fun _ _ ↦ L₁.valid _).code),
            record_inj ((L₂.live hH₂).code.symm.trans
              (L₂.at_limit hH₂ hl fun _ _ ↦ L₂.valid _).code)]
        have hres_eq : ∀ {U₁ U₂ : Set ZFSet.{u}} [t₁ : TransitiveModel U₁] [t₂ : TransitiveModel U₂]
            (_ : U₁ = U₂) {a₁ a₂ : ZFSet.{u}} (_ : a₁ = a₂)
            (r₁ : Line U₁ j a₁) (r₂ : Line U₂ j a₂) h1 h2₁ h2₂,
            record (r₁.result h1 h2₁) = record (r₂.result h1 h2₂) := by
          intro U₁ U₂ t₁ t₂ hU a₁ a₂ ht r₁ r₂ h1 h2₁ h2₂
          subst hU; subst ht; cases Subsingleton.elim t₁ t₂; rfl
        exact hres_eq hweq htab s₁ s₂ hl.1 hjm₁ hjm₂
  exact hstep _ _ hcast (s.layout hg) (s.layout hg') hrec hrec' hsame.records
    i hia hi hi' H hH hH'

/-- Replacing promises by `CaptureEvents.Same` promises yields an equivalent condition. -/
theorem same_promises_compat_iff {P : ForcingPoset M.carrier}
    {A a F F' : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hF : Condition P A a F) (hF' : Condition P A a F')
    (hmatch₁ : ∀ Z ∈ F, ∃ Z' ∈ F', CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one)
    (hmatch₂ : ∀ Z' ∈ F', ∃ Z ∈ F, CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one) :
    ∀ r ∈ (CaptureMarks.poset P hA).P,
      (CaptureMarks.poset P hA).Compat r (pack P A a F) ↔
        (CaptureMarks.poset P hA).Compat r (pack P A a F') := by
  have hsymm {Z Z'} (hZ : Code P (CaptureMarks.space M.carrier) Z)
      (hZ' : Code P (CaptureMarks.space M.carrier) Z')
      (hs : CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one) :
      CaptureEvents.Same P (CaptureMarks.space M.carrier) Z' Z P.one :=
    (same_iff CaptureMarks.space_mem hZ' hZ).mpr fun G hg ↦
      ((same_iff CaptureMarks.space_mem hZ hZ').mp hs G hg).symm
  have hdir {G₁ G₂ : ZFSet.{u}} (h₁ : Condition P A a G₁) (h₂ : Condition P A a G₂)
      (hm' : ∀ Z' ∈ G₂, ∃ Z ∈ G₁,
        CaptureEvents.Same P (CaptureMarks.space M.carrier) Z Z' P.one)
      {r : ZFSet.{u}} (hc : (CaptureMarks.poset P hA).Compat r (pack P A a G₁)) :
      (CaptureMarks.poset P hA).Compat r (pack P A a G₂) := by
    obtain ⟨w, hw, hwr, hw₁⟩ := hc
    obtain ⟨b, H, rfl⟩ := unpack hw
    obtain ⟨hcond, -, hba, hG₁H⟩ := pack_le.mp hw₁
    have hU : Condition P A b (H ∪ G₂) :=
      ⟨⟨hcond.within, hcond.apart,
        fun c hc' ↦ let ⟨Z, hZ, hwZ⟩ := hcond.watches c hc'
          ⟨Z, ZFSet.mem_union.mpr (.inl hZ), hwZ⟩,
        let ⟨α, hα, hbd, hrm⟩ := hcond.room
        ⟨α, hα, hbd, fun Z hZ ↦ (ZFSet.mem_union.mp hZ).elim (hrm Z) fun hZG₂ ↦ by
          obtain ⟨Z₀, hZ₀, hs⟩ := hm' Z hZG₂
          refine room_of_read (h₂.promise hZG₂) fun G hG ↦ ?_
          rw [← (same_iff CaptureMarks.space_mem (h₁.promise hZ₀).toCode
              (h₂.promise hZG₂).toCode).mp hs G hG]
          obtain ⟨s, -, hs', hf⟩ := (hrm Z₀ (hG₁H hZ₀)).read (h₁.promise hZ₀) hcond.marks hα hG
          exact ⟨s, hs', hf⟩⟩⟩,
       hcond.marks, hcond.nodes, hcond.small, union_mem hcond.family h₂.family,
       fun Z hZ ↦ (ZFSet.mem_union.mp hZ).elim (fun h ↦ hcond.promises h) fun h ↦ h₂.promises h,
       isCountableIn_union hcond.family h₂.family hcond.countable h₂.countable⟩
    obtain ⟨d, K', rfl⟩ := unpack hwr.mem_right
    obtain ⟨-, hd, hdb, hKH⟩ := pack_le.mp hwr
    exact ⟨pack P A b (H ∪ G₂), (CaptureMarks.pack_mem hA).mpr hU,
      pack_le.mpr ⟨hU, hd, hdb, fun _ h ↦ ZFSet.mem_union.mpr (.inl (hKH h))⟩,
      pack_le.mpr ⟨hU, h₂, hba, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
  intro r _
  exact ⟨hdir hF hF' hmatch₂,
    hdir hF' hF fun Z hZ ↦ let ⟨Z', hZ', hs⟩ := hmatch₁ Z hZ
      ⟨Z', hZ', hsymm (hF.promise hZ).toCode (hF'.promise hZ').toCode hs⟩⟩

private theorem fin_size_aleph1 {u : ZFSet.{u}} (hu : u ∈ fins M.carrier) :
    HasInjectionIn M.carrier u (aleph1In M.carrier) := by
  have hum := trans fins_mem hu; have hfin := (mem_fins.mp hu).2
  classical
  let l := hfin.toFinset.toList
  let f := ZFSet.range fun i : Fin l.length ↦ ZFSet.pair l[i] (zfNat i.val)
  have hfm : f ∈ M.carrier := by
    have hfold : ∀ (m : List ZFSet.{u}), (∀ p ∈ m, p ∈ M.carrier) →
        m.foldr insert ∅ ∈ M.carrier := by
      intro m; induction m with
      | nil => intro _; exact empty_mem M.carrier
      | cons a m ih =>
        intro hm
        change insert a (m.foldr insert (∅ : ZFSet.{u})) ∈ M.carrier
        exact insert_mem (hm a (by simp))
          (ih fun p hp ↦ hm p (List.mem_cons_of_mem a hp))
    have hfr : ∀ (m : List ZFSet.{u}) p, p ∈ m.foldr insert (∅ : ZFSet.{u}) ↔ p ∈ m := by
      intro m; induction m with
      | nil => intro p; simp [ZFSet.notMem_empty]
      | cons a m ih =>
        intro p
        change p ∈ insert a (m.foldr insert (∅ : ZFSet.{u})) ↔ p ∈ a :: m
        rw [ZFSet.mem_insert_iff, ih p, List.mem_cons]
    have : (List.ofFn fun i : Fin l.length ↦ ZFSet.pair l[i] (zfNat i.val)).foldr
        insert ∅ = f := ZFSet.ext fun p ↦ by rw [hfr, List.mem_ofFn, ZFSet.mem_range]
    exact this ▸ hfold _ fun _ hp ↦ by
      obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
      exact pair_mem (trans hum ((Set.Finite.mem_toFinset hfin).mp
        (Finset.mem_toList.mp (List.getElem_mem i.isLt))))
        (trans omega_mem (zfNat_mem_omega i.val))
  refine hasInjectionIn_trans hum omega_mem aleph1In_mem
    ⟨f, hfm, ⟨fun _ hp ↦ let ⟨i, he⟩ := ZFSet.mem_range.mp hp
        he ▸ ZFSet.pair_mem_prod.mpr ⟨(Set.Finite.mem_toFinset hfin).mp
          (Finset.mem_toList.mp (List.getElem_mem i.isLt)), zfNat_mem_omega i.val⟩,
      fun x hx ↦ by
        have hxl : x ∈ l := Finset.mem_toList.mpr ((Set.Finite.mem_toFinset hfin).mpr hx)
        obtain ⟨i, hi, e⟩ := List.mem_iff_getElem.mp hxl
        exact ⟨zfNat i, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, congrArg (fun a ↦ ZFSet.pair a _) e⟩,
          fun _ hy ↦ by
            obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
            obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
            have hji : j = ⟨i, hi⟩ :=
              (List.nodup_iff_injective_getElem.mp (Finset.nodup_toList hfin.toFinset))
                (show l[j.val] = l[i] from h1.trans e.symm)
            rw [← h2, hji]⟩⟩,
      fun _ _ _ _ _ _ h1 h2 ↦ by
        obtain ⟨i, hi⟩ := ZFSet.mem_range.mp h1; obtain ⟨j, hj⟩ := ZFSet.mem_range.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi; obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp hj
        exact congrArg (fun k : Fin l.length ↦ l[k]) (Fin.ext (zfNat_injective he).symm)⟩
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

private theorem bridge_fixes_above_fin (b : PaneBridge M.carrier M.carrier θ K)
    {A r : ZFSet.{u}} (hATrees : A ⊆ TreePoset.trees M.carrier)
    (hrK : r ∈ K) (hrf : r ∈ fins M.carrier) (hrw : Within A r) :
    b.map r = r ∧ ∀ s ∈ fins M.carrier, Above s r → s ∈ K ∧ b.map s = s := by
  have hr_sub := b.pane.small hrK (fin_size_aleph1 hrf)
  have hfix_elem {d : ZFSet.{u}} (hd : Above {d} r) (hdn : d ∈ nodes M.carrier) :
      d ∈ K ∧ b.map d = d := by
    obtain ⟨c, hc, hcd⟩ := hd d (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨T, hTA, _, _, rfl⟩ := hrw c hc
    obtain ⟨hTK, -⟩ := b.source.unpair (hr_sub hc)
    obtain ⟨_, -, x, hxS, rfl⟩ := mem_nodes.mp hdn
    obtain ⟨rfl, -⟩ := nodeLe_pair.mp hcd
    have hTT := (mem_trees.mp (hATrees hTA)).2
    have hxK := b.pane.small hTK
      (souslin_tree_size_aleph1 hTT (mem_trees.mp (hATrees hTA)).1) hxS
    exact ⟨b.source.pair hTK hxK, by
      rw [b.pair hTK hxK, b.fixes_binary_souslin_tree hTK hTT, b.fixes_node hxK (hTT.1 x hxS)]⟩
  refine ⟨b.fixed_set hrK (fin_size_aleph1 hrf) fun c hc ↦
      (hfix_elem (fun d hd ↦ ⟨c, hc, by
        obtain rfl := ZFSet.mem_singleton.mp hd
        obtain ⟨_, -, _, -, rfl⟩ := hrw d hc; exact nodeLe_pair.mpr ⟨rfl, subset_rfl⟩⟩)
        ((mem_fins.mp hrf).1 hc)).2, fun s hsf hsa ↦ ?_⟩
  have hsf' : ∀ d ∈ s, d ∈ K ∧ b.map d = d := fun d hd ↦
    hfix_elem (fun _ he ↦ hsa _ (ZFSet.mem_singleton.mp he ▸ hd)) ((mem_fins.mp hsf).1 hd)
  have hfr : ∀ (l : List ZFSet.{u}) x, x ∈ l.foldr insert (∅ : ZFSet.{u}) ↔ x ∈ l := by
    intro l; induction l with
    | nil => intro x; exact iff_of_false (ZFSet.notMem_empty x) (by simp)
    | cons c l ih =>
      intro x
      change x ∈ insert c (l.foldr insert (∅ : ZFSet.{u})) ↔ x ∈ c :: l
      rw [ZFSet.mem_insert_iff, ih x, List.mem_cons]
  classical
  have hsK : s ∈ K := by
    have hfin_in : ∀ (t : Finset ZFSet.{u}), (∀ d ∈ t, d ∈ K) →
        t.toList.foldr insert ∅ ∈ K := fun t ht ↦ by
      induction t using Finset.induction_on with
      | empty => simpa using b.source.empty
      | insert a t _ ih =>
        have : (insert a t).toList.foldr insert ∅ = insert a (t.toList.foldr insert ∅) :=
          ZFSet.ext fun x ↦ by
            rw [hfr, Finset.mem_toList, Finset.mem_insert, ZFSet.mem_insert_iff, hfr,
              Finset.mem_toList]
        exact this ▸ b.source.insert (ht a (Finset.mem_insert_self a t))
          (ih fun d hd ↦ ht d (Finset.mem_insert_of_mem hd))
    exact (ZFSet.ext fun x ↦ by rw [hfr, Finset.mem_toList, Set.Finite.mem_toFinset]; rfl :
      (mem_fins.mp hsf).2.toFinset.toList.foldr insert ∅ = s) ▸
      hfin_in _ fun d hd ↦ (hsf' d ((Set.Finite.mem_toFinset _).mp hd)).1
  exact ⟨hsK, b.fixed_set hsK (fin_size_aleph1 hsf) fun d hd ↦ (hsf' d hd).2⟩

/-- A `PaneBridge` fixing `fins`, a ccc forcing `Q`, its `K`-part, and `A` maps every
promise `Z ∈ K` to a `CaptureEvents.Same` promise. -/
theorem promise_same_of_bridge {Q : ForcingPoset M.carrier}
    (b : PaneBridge M.carrier M.carrier θ K)
    (hQP : Q.P ∈ K) (hQL : Q.le ∈ K) (hQcc : HasCCC M.carrier Q)
    (hmapP : b.map Q.P = Q.P) (hmapL : b.map Q.le = Q.le)
    (hfix_Q : ∀ t ∈ Q.P, t ∈ K → b.map t = t)
    {A Z : ZFSet.{u}} (hAK : A ∈ K) (hATrees : A ⊆ TreePoset.trees M.carrier)
    (hfinK : fins M.carrier ∈ K) (hmap_fin : b.map (fins M.carrier) = fins M.carrier)
    (hZK : Z ∈ K) (hZ : Promise Q A Z) :
    Promise Q A (b.map Z) ∧
      CaptureEvents.Same Q (CaptureMarks.space M.carrier) Z (b.map Z) Q.one := by
  have h1K := b.pane.first
  have hprod_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ z ∈ ρ 0, ∃ α ∈ ρ 1, ∃ s ∈ ρ 2, z = ZFSet.pair α s) ∧
      (∀ α ∈ ρ 1, ∀ s ∈ ρ 2, ∃ w ∈ ρ 0, w = ZFSet.pair α s) := by pure_delta0
  have hspace_K : CaptureMarks.space M.carrier ∈ K := by
    have hp : ∀ S ∈ HThetaSpace M.carrier θ,
        (∀ z ∈ S, ∃ α ∈ aleph1In M.carrier, ∃ s ∈ fins M.carrier, z = ZFSet.pair α s) ∧
        (∀ α ∈ aleph1In M.carrier, ∀ s ∈ fins M.carrier, ∃ w ∈ S, w = ZFSet.pair α s) ↔
        S = CaptureMarks.space M.carrier := fun S _ ↦
      ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun z ↦ by
          rw [CaptureMarks.space, ZFSet.mem_prod]
          exact ⟨h1 z, fun ⟨α, hα, s, hs, he⟩ ↦ let ⟨_, hw, e⟩ := h2 α hα s hs
            he ▸ e ▸ hw⟩,
       fun he ↦ he ▸ ⟨fun _ hz ↦ ZFSet.mem_prod.mp hz,
          fun α hα s hs ↦ ⟨ZFSet.pair α s, ZFSet.pair_mem_prod.mpr ⟨hα, hs⟩, rfl⟩⟩⟩
    obtain ⟨S, hSK, hS⟩ := b.source.find hprod_pd [aleph1In M.carrier, fins M.carrier]
      (by simp [h1K, hfinK]) hp ⟨CaptureMarks.space M.carrier,
        b.source.prod (b.source.member h1K) (b.source.member hfinK), rfl⟩
    exact hS ▸ hSK
  have hmap_space : b.map (CaptureMarks.space M.carrier) = CaptureMarks.space M.carrier := by
    have h1 := (b.test hprod_pd [CaptureMarks.space M.carrier, aleph1In M.carrier, fins M.carrier]
      (by simp [hspace_K, h1K, hfinK])).mp
      ⟨fun _ hz ↦ ZFSet.mem_prod.mp hz,
       fun α hα s hs ↦ ⟨ZFSet.pair α s, ZFSet.pair_mem_prod.mpr ⟨hα, hs⟩, rfl⟩⟩
    simp only [List.map_cons, List.map_nil, b.first_fix, hmap_fin, envOfList] at h1
    exact ZFSet.ext fun z ↦ by
      rw [CaptureMarks.space, ZFSet.mem_prod]
      exact ⟨h1.1 z, fun ⟨α, hα, s, hs, he⟩ ↦ let ⟨_, hw, e⟩ := h1.2 α hα s hs
        he ▸ e ▸ hw⟩
  have hsub_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ z ∈ ρ 0, ∃ p ∈ ρ 1, ∃ y ∈ ρ 2, z = ZFSet.pair p y := by pure_delta0
  have hdown_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ p ∈ ρ 1, ∀ q ∈ ρ 1, ∀ t ∈ ρ 2,
        ZFSet.pair q p ∈ ρ 3 → ZFSet.pair p t ∈ ρ 0 → ZFSet.pair q t ∈ ρ 0 := by pure_delta0
  have hsub1 := (b.test hsub_pd [Z, Q.P, CaptureMarks.space M.carrier]
    (by simp [hZK, hQP, hspace_K])).mp fun _ hz ↦ ZFSet.mem_prod.mp (hZ.sub hz)
  have hdown1 := (b.test hdown_pd [Z, Q.P, CaptureMarks.space M.carrier, Q.le]
    (by simp [hZK, hQP, hspace_K, hQL])).mp fun _ _ _ _ _ _ hqp hpt ↦ hZ.down hqp hpt
  simp only [List.map_cons, List.map_nil, hmapP, hmap_space, hmapL, envOfList] at hsub1 hdown1
  have hsub' : b.map Z ⊆ ZFSet.prod Q.P (CaptureMarks.space M.carrier) :=
    fun _ hz ↦ let ⟨p, hp, y, hy, e⟩ := hsub1 _ hz; e ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hy⟩
  have hcode' : CaptureEvents.Code Q (CaptureMarks.space M.carrier) (b.map Z) :=
    ⟨b.target.sub (b.image hZK), hsub', fun p q t hqp hpt ↦
      let ⟨hp, ht⟩ := ZFSet.pair_mem_prod.mp (hsub' hpt)
      hdown1 p hp q hqp.mem_left t ht hqp hpt⟩
  obtain ⟨r₀_raw, hr₀_f, hr₀_w, hr₀_a⟩ := hZ.roots
  have hroots_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ p ∈ ρ 1, ∀ α ∈ ρ 2, ∀ t ∈ ρ 3, Gives (ρ 4) p α t → Above t (ρ 0) := by
    pure_delta0 [pure_gives, pureDelta0_above]
  obtain ⟨r₀, hr₀K, hr₀f, hr₀w, hr₀a⟩ := b.source.find
    (by unfold Within; pure_delta0 [pure_gives, pureDelta0_above] :
      PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 0 ∈ ρ 1 ∧ Within (ρ 2) (ρ 0) ∧
      ∀ p ∈ ρ 3, ∀ α ∈ ρ 4, ∀ t ∈ ρ 5, Gives (ρ 6) p α t → Above t (ρ 0))
    [fins M.carrier, A, Q.P, aleph1In M.carrier, fins M.carrier, Z]
    (by simp [hfinK, hAK, hQP, h1K, hZK])
    (P := fun r ↦ r ∈ fins M.carrier ∧ Within A r ∧
      ∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
        Gives Z p α t → Above t r)
    (fun _ _ ↦ Iff.rfl)
    ⟨r₀_raw, b.source.down (b.source.member hfinK) hr₀_f, hr₀_f, hr₀_w, hr₀_a⟩
  obtain ⟨hmap_r₀, hfix_above⟩ := bridge_fixes_above_fin b hATrees hr₀K hr₀f hr₀w
  have hr₀a' : ∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
      Gives (b.map Z) p α t → Above t r₀ := by
    simpa [hmap_r₀, hmapP, b.first_fix, hmap_fin] using
      (b.test hroots_pd [r₀, Q.P, aleph1In M.carrier, fins M.carrier, Z]
        (by simp [hr₀K, hQP, h1K, hfinK, hZK])).mp hr₀a
  have hlevel' : ∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
      Gives (b.map Z) p α t → Level t α := by
    have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ p ∈ ρ 0, ∀ α ∈ ρ 1, ∀ t ∈ ρ 2, Gives (ρ 3) p α t → Level t α := by
      pure_delta0 [pure_gives, pure_level]
    simpa [hmapP, b.first_fix, hmap_fin] using
      (b.test hpd [Q.P, aleph1In M.carrier, fins M.carrier, Z]
        (by simp [hQP, h1K, hfinK, hZK])).mp hZ.level
  have hprune' : ∀ p ∈ Q.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier,
      Gives (b.map Z) p α t → ∀ β ∈ aleph1In M.carrier, α ⊆ β →
      ∃ q ∈ Q.P, Q.Le q p ∧ ∃ u ∈ fins M.carrier, Gives (b.map Z) q β u ∧ Above u t := by
    have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ p ∈ ρ 0, ∀ α ∈ ρ 1, ∀ t ∈ ρ 2, Gives (ρ 3) p α t →
          ∀ β ∈ ρ 1, α ⊆ β → ∃ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 4 ∧
            ∃ u ∈ ρ 2, Gives (ρ 3) q β u ∧ Above u t := by
      pure_delta0 [pure_gives, pureDelta0_above]
    simpa [hmapP, b.first_fix, hmap_fin, hmapL, ForcingPoset.Le] using
      (b.test hpd [Q.P, aleph1In M.carrier, fins M.carrier, Z, Q.le]
        (by simp [hQP, h1K, hfinK, hZK, hQL])).mp hZ.prune
  have hZ'_prom : Promise Q A (b.map Z) := ⟨hcode', ⟨r₀, hr₀f, hr₀w, hr₀a'⟩, hlevel', hprune'⟩
  refine ⟨hZ'_prom, (same_iff CaptureMarks.space_mem hZ.toCode hZ'_prom.toCode).mpr fun G hG ↦ ?_⟩
  ext z
  by_cases hz : z ∈ CaptureMarks.space M.carrier
  · obtain ⟨α, hα, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [hZ.toCode.eval_iff, hZ'_prom.toCode.eval_iff]
    by_cases hAb : Above s r₀
    · obtain ⟨hsK, hms⟩ := hfix_above s hs hAb
      have hmα := b.fixed hα
      have hmpair : b.map (ZFSet.pair α s) = ZFSet.pair α s := by
        rw [b.pair (b.pane.all hα) hsK, hmα, hms]
      let S := ZFSet.sep (fun p ↦ Gives Z p α s) Q.P
      have hS_m : S ∈ M.carrier := by
        have hpsM : ∀ x ∈ [Z, α, s], x ∈ M.carrier := by
          simp [hZ.mem, b.source.inside (b.pane.all hα), b.source.inside hsK]
        exact sep_mem_of_definable
          ((pure_gives 1 0 2 3).toDefinable1 (M := M.carrier) [Z, α, s] hpsM) Q.P_mem
      have hSK : S ∈ K := by
        obtain ⟨φg, -, hφg⟩ := pure_gives 1 0 2 3
        have hpsK : ∀ x ∈ [Z, α, s], x ∈ K := by simp [hZK, b.pane.all hα, hsK]
        exact elemSubmodel_sep_mem b.source.elem
          (heredCardLtIn_isTransitive b.source.mem b.source.regular.1)
          (φ := φg) (b.source.listed hpsK) hQP
          (b.source.subset hS_m (b.source.member hQP) ZFSet.sep_subset) ZFSet.sep_subset
          fun p hp ↦ by
            rw [ZFSet.mem_sep, and_iff_right hp]
            exact (hφg _ (fun _ _ ha hb ↦ b.source.down ha hb) (envCons p (envOfList [Z, α, s]))
              fun i ↦ by cases i <;> [exact b.source.down (b.source.member hQP) hp;
                exact b.source.member (b.source.listed hpsK _)]).symm
      obtain ⟨A₀, hA₀ant, hA₀S, hA₀max⟩ := exists_max_antichain_in_subset Q hS_m ZFSet.sep_subset
      have hmax_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ⊆ ρ 3 ∧ (∀ x ∈ ρ 0, ∀ y ∈ ρ 0, x ≠ y →
            ¬ ∃ w ∈ ρ 1, ZFSet.pair w x ∈ ρ 2 ∧ ZFSet.pair w y ∈ ρ 2) ∧
          ∀ p ∈ ρ 3, ∃ q ∈ ρ 0, ∃ w ∈ ρ 1, ZFSet.pair w p ∈ ρ 2 ∧ ZFSet.pair w q ∈ ρ 2 := by
        pure_delta0
      obtain ⟨B, hBK, hBsub, hBanti, hBmax⟩ := b.source.find hmax_pd [Q.P, Q.le, S]
        (by simp [hQP, hQL, hSK])
        (P := fun B ↦ B ⊆ S ∧
          (∀ x ∈ B, ∀ y ∈ B, x ≠ y → ¬ ∃ w ∈ Q.P, Q.Le w x ∧ Q.Le w y) ∧
          ∀ p ∈ S, ∃ q ∈ B, Q.Compat p q)
        (fun _ _ ↦ by simp [ForcingPoset.Le, ForcingPoset.Compat])
        ⟨A₀, b.source.subset ((mem_antichainsIn Q).mp hA₀ant).1 (b.source.member hSK) hA₀S,
          hA₀S, ((mem_antichainsIn Q).mp hA₀ant).2.2, hA₀max⟩
      have hBsz := hasInjectionIn_trans (b.source.inside hBK) omega_mem aleph1In_mem
        (hQcc B (b.source.inside hBK) ⟨fun _ hx ↦ ZFSet.sep_subset (hBsub hx), hBanti⟩)
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
      have hBKsub := b.pane.small hBK hBsz
      have hmapB := b.fixed_set hBK hBsz fun t ht ↦
        hfix_Q t (ZFSet.sep_subset (hBsub ht)) (hBKsub ht)
      have hBmax' : ∀ p ∈ Q.P, Gives (b.map Z) p α s → ∃ q ∈ B, Q.Compat p q := by
        have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
            ∀ p ∈ ρ 0, Gives (ρ 1) p (ρ 2) (ρ 3) →
              ∃ q ∈ ρ 4, ∃ w ∈ ρ 0, ZFSet.pair w p ∈ ρ 5 ∧ ZFSet.pair w q ∈ ρ 5 := by
          pure_delta0 [pure_gives]
        simpa [hmapP, hmα, hms, hmapB, hmapL, ForcingPoset.Compat, ForcingPoset.Le] using
          (b.test hpd [Q.P, Z, α, s, B, Q.le]
            (by simp [hQP, hZK, b.pane.all hα, hsK, hBK, hQL])).mp
            fun p hp hZp ↦ hBmax p (ZFSet.mem_sep.mpr ⟨hp, hZp⟩)
      have hside {Z₁ : ZFSet.{u}} (hZ₁ : Promise Q A Z₁)
          (hbm : ∀ p ∈ Q.P, Gives Z₁ p α s → ∃ q ∈ B, Q.Compat p q)
          (hbs : ∀ q ∈ B, Gives Z₁ q α s) :
          (∃ p ∈ G, Gives Z₁ p α s) ↔ ∃ q ∈ B, q ∈ G :=
        ⟨fun ⟨p, hpG, hpZ⟩ ↦ by
            have hd : Definable1 M.carrier fun w ↦ ∃ q ∈ B, Q.Le w q := by
              have := b.source.inside hBK; have := Q.le_mem; unfold ForcingPoset.Le; zfdef
            obtain ⟨w, hwG, ⟨q, hqB, hwq⟩, -⟩ := hG.meets_definable_denseBelow hpG hd
              fun r hr hrp ↦ let ⟨q, hqB, w, hw, hwr, hwq⟩ := hbm r hr (hZ₁.down hrp hpZ)
                ⟨w, hw, hwr, q, hqB, hwq⟩
            exact ⟨q, hqB, hG.upward hwG (ZFSet.sep_subset (hBsub hqB)) hwq⟩,
         fun ⟨q, hqB, hqG⟩ ↦ ⟨q, hqG, hbs q hqB⟩⟩
      exact (hside hZ (fun p hp hZp ↦ hBmax p (ZFSet.mem_sep.mpr ⟨hp, hZp⟩))
          fun _ hqB ↦ (ZFSet.mem_sep.mp (hBsub hqB)).2).trans
        (hside hZ'_prom hBmax' fun q hqB ↦ by
          have h := (b.mem (b.source.pair (hBKsub hqB)
            (b.source.pair (b.pane.all hα) hsK)) hZK).mp (ZFSet.mem_sep.mp (hBsub hqB)).2
          rwa [b.pair (hBKsub hqB) (b.source.pair (b.pane.all hα) hsK),
            hfix_Q q (ZFSet.sep_subset (hBsub hqB)) (hBKsub hqB), hmpair] at h).symm
    · exact ⟨fun ⟨p, hpG, hpZ⟩ ↦ (hAb (hr₀a p (hG.subset hpG) α hα s hs hpZ)).elim,
        fun ⟨p, hpG, hpZ⟩ ↦ (hAb (hr₀a' p (hG.subset hpG) α hα s hs hpZ)).elim⟩
  · exact ⟨fun h ↦ (hz (ZFSet.sep_subset h)).elim, fun h ↦ (hz (ZFSet.sep_subset h)).elim⟩

end TopologyByExample.Forcing.CaptureFinal
