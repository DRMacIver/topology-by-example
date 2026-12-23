/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Relation
import TopologyByExample.Forcing.Unpredictable.Choose
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Iterate

/-!
# Translating conditions along twins

Let `b` be a limit stage such that generic filters for the stages before `b` have twins. For each
condition `s` of the stage `b` there is a condition `s'` such that the restrictions of `s` lie in
the twins of the restrictions of every generic filter which contains `s'`. The coordinates of `s'`
are chosen one at a time, without recursion: the coordinate at `c` is a name for the value of
`s(c)` by the twin of the restriction to `c`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit LaverHitting.Successor

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b c d e x : ZFSet.{u}}
  {hb : b ∈ insert κ κ} {hc : c ∈ insert κ κ} {hx : x ∈ insert κ κ} {F : Flip (P S hx)}
  {A A' B L L' : Set ZFSet.{u}} {s s' t v σ τ : ZFSet.{u}}

theorem subset_of_notMem (hx : x ∈ insert κ κ) (hc : c ∈ insert κ κ) (S : CSIterSpec M κ)
    (h : c ∉ x) : x ⊆ c := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S hx) (csIter_isOrdinal S hc)
    with h' | h' | h'
  · exact (csIter_isOrdinal S hc).isTransitive x h'
  · exact h' ▸ fun _ h ↦ h
  · exact (h h').elim

theorem Twin.restrict_eq (hxe : x ⊆ e) (hec : e ⊆ c) {he : e ∈ insert κ κ}
    (h : Twin S hx F hc A A') (h' : Twin S hx F he (upTo S he A) B) : B = upTo S he A' := by
  refine generic_unique hx e he hxe _ _ h'.right (upTo_generic he hec h.right) ?_ fun d hd hdx ↦ ?_
  · rw [h'.base, upTo_upTo hxe, upTo_upTo hxe, h.base]
  · rw [← h'.coord d hd hdx, coord_upTo hec h.left hd, coord_upTo hec h.right hd,
      h.coord d (hec hd) hdx]

/-- Below some condition a given condition lies in the image under the involution. -/
theorem exists_forces_map (F : Flip (P S hx)) (hv : v ∈ (P S hx).P) :
    ∃ t ∈ (P S hx).P, ∀ A, IsGeneric (P S hx) A → t ∈ A → v ∈ F.map A := by
  obtain ⟨A, hA, hvA⟩ := exists_generic M (P S hx) hv
  have hvM := trans (P S hx).P_mem hv
  have hch := check_mem (P S hx).one_mem hvM
  have hn := isName_check (P S hx).one_mem_P v
  have hg := F.generic A hA
  have h1 : v ∈ F.map (F.map A) := (Set.ext_iff.mp (F.invol A hA) v).mpr hvA
  obtain ⟨t, ht, hf⟩ := (truth_mem hg hch F.mem hn F.name).mp (by
    rw [val_check hg.one_mem]
    exact h1)
  refine ⟨t, hg.subset ht, fun K hK htK ↦ ?_⟩
  have h2 := (truth_mem hK hch F.mem hn F.name).mpr ⟨t, htK, hf⟩
  rwa [val_check hK.one_mem] at h2

/-- Statements about the twin at `c` depend on the restriction to `c` only. -/
theorem TwinRel.congr (hτ : IsName (P S hc).P τ) (h : upTo S hc L = upTo S hc L')
    (hr : TwinRel S hx F hc L v σ τ) : TwinRel S hx F hc L' v σ τ := by
  obtain ⟨A', h1, h2, h3⟩ := hr
  refine ⟨A', h ▸ h1, h2, h3.trans ?_⟩
  rw [← val_upTo L hτ, h, val_upTo L' hτ]

/-- With empty names the statement says that `v` lies in the twin. -/
theorem inTwin_iff (hxc : x ⊆ c) (h : Twin S hx F hc (upTo S hc L) A') :
    TwinRel S hx F hc L v ∅ ∅ ↔ v ∈ A' := by
  constructor
  · rintro ⟨A'', h1, h2, -⟩
    exact h.unique hxc h1 ▸ h2
  · exact fun hv ↦ ⟨A', h, hv, by rw [val_empty, val_empty]⟩

/-- Generic filters for the stages from `x` on and before `b` have twins. -/
@[expose] def HasTwins (S : CSIterSpec M κ) (hx : x ∈ insert κ κ) (F : Flip (P S hx))
    (b : ZFSet.{u}) : Prop :=
  ∀ c (hc : c ∈ insert κ κ), c ∈ b → x ⊆ c → ∀ A, IsGeneric (P S hc) A →
    ∃ A', Twin S hx F hc A A'

/-- The condition `s'` translates the coordinates of `s` from `x` on. -/
@[expose] def Translates (S : CSIterSpec M κ) (hx : x ∈ insert κ κ) (F : Flip (P S hx))
    (hb : b ∈ insert κ κ) (s s' : ZFSet.{u}) : Prop :=
  ∀ c (hc : c ∈ insert κ κ), c ∈ b → x ⊆ c → c ∈ dom s → c ∈ dom s' ∧
    ∀ L, IsGeneric (P S hb) L → ∀ A', Twin S hx F hc (upTo S hc L) A' → restrict s c ∈ A' →
      val A' (apply s c) = val L (apply s' c)

/-- **Translation of conditions.** -/
theorem exists_translate (hI : Invariant S x) (hlim : ∀ c ∈ b, insert c c ∈ b) (hxb : x ⊆ b)
    (htw : HasTwins S hx F b) (hs : s ∈ (P S hb).P) (ht : t ∈ (P S hx).P) :
    ∃ s' ∈ (P S hb).P, restrict s' x = t ∧ Translates S hx F hb s s' := by
  have hbo := csIter_isOrdinal S hb
  have hbi {c : ZFSet.{u}} (hc : c ∈ b) : c ∈ insert κ κ :=
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hc)
  obtain ⟨E, hE, hEs⟩ := exists_twin_relation (S := S) (hx := hx) (F := F) (hb := hb) hxb htw
  have hPb := (P S hb).P_mem
  have hle := definable_le (P S hb)
  have hsM := trans hPb hs
  have hs' := (mem_csIterP S hb).mp hs
  have hxM := csIter_mem_M S hx
  have hBM := namesOf_mem (S := S) (hb := hb)
  have h0M := empty_mem M.carrier
  have h0 := empty_mem_namesOf (S := S) (hb := hb)
  let D := ZFSet.sep (fun c ↦ c ∉ x) (dom s)
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef) (dom_mem hsM)
  let R (c τ : ZFSet.{u}) : Prop := ∀ p ∈ (P S hb).P, ∀ σ ∈ namesOf S hb, ZFSet.pair c σ ∈ s →
    ZFSet.pair p (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair ∅ ∅)) ∈ E →
    ZFSet.pair p (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair σ τ)) ∈ E
  have hR : Definable2 M.carrier R := by zfdef
  obtain ⟨s', h1, h2, h3⟩ := exists_condition_of_definable (S := S) hx hb hxb ht hD
    (fun c hc ↦ hs'.2.2.1 (ZFSet.mem_sep.mp hc).1) (fun c hc ↦ (ZFSet.mem_sep.mp hc).2)
    (isCountableIn_of_subset hD (dom_mem hsM) (fun c hc ↦ (ZFSet.mem_sep.mp hc).1) hs'.2.2.2.1)
    hR fun c hcκ hcD ↦ by
      obtain ⟨hcs, hcx⟩ := ZFSet.mem_sep.mp hcD
      have hcb := hs'.2.2.1 hcs
      have hci := hbi hcb
      have hcb' := hbo.isTransitive c hcb
      have hsi := hbi (hlim c hcb)
      have hxc := subset_of_notMem hx hci S hcx
      have hvP := res_mem hci hs
      have hσ0 := apply_mem_namesOf (hb := hb) hcb hs hcs
      have hpair := pair_apply_mem hs'.2.1 hcs
      have hsig {σ : ZFSet.{u}} (h : ZFSet.pair c σ ∈ s) : σ = apply s c :=
        (apply_eq_of_mem hs'.2.1 h).symm
      have hz (τ : ZFSet.{u}) (hτ : τ ∈ namesOf S hb) := hEs c hci hcb hxc _ hvP _ hσ0 τ hτ
      have hz0 := hEs c hci hcb hxc _ hvP ∅ h0 ∅ h0
      -- Extending restrictions without changing the statements.
      have hext {L : Set ZFSet.{u}} (hL : IsGeneric (P S hb) L) {p : ZFSet.{u}}
          (hp : p ∈ (P S hb).P) (hpL : restrict p c ∈ upTo S hci L) :
          ∃ L', IsGeneric (P S hb) L' ∧ p ∈ L' ∧ upTo S hci L' = upTo S hci L :=
        exists_generic_extending hcb' (upTo_generic hci hcb' hL) hp hpL
      have hdown {p q : ZFSet.{u}} (hle : (P S hb).Le q p)
          (h : ZFSet.pair p (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair ∅ ∅)) ∈ E) :
          ZFSet.pair q (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair ∅ ∅)) ∈ E :=
        (hz0.1 q).mpr ⟨hle.mem_left, fun L hL hq ↦
          ((hz0.1 p).mp h).2 L hL (hL.upward hq hle.mem_right hle)⟩
      let X := ZFSet.sep (fun w ↦ c ∈ dom w ∧ ∀ τ ∈ namesOf S hb, ZFSet.pair c τ ∈ w →
        ∀ p ∈ (P S hb).P, (P S hb).Le p (restrict w c) → ∀ σ ∈ namesOf S hb, ZFSet.pair c σ ∈ s →
          ZFSet.pair p (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair ∅ ∅)) ∈ E →
          ZFSet.pair p (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair σ τ)) ∈ E)
        (P S hsi).P
      have hcM := csIter_mem_M S hci
      have hX : X ∈ M.carrier := sep_mem_of_definable (by zfdef [hle]) (P S hsi).P_mem
      have hsb := hbo.isTransitive _ (hlim c hcb)
      have hname {w : ZFSet.{u}} (hw : w ∈ (P S hsi).P) (hd : c ∈ dom w) :
          apply w c ∈ namesOf S hb := apply_mem_namesOf hcb (mem_mono hb hsb hw) hd
      have hnameP {w : ZFSet.{u}} (hw : w ∈ (P S hsi).P) (hd : c ∈ dom w) :
          IsName (P S hci).P (apply w c) :=
        (coord_name hsi (ZFSet.mem_insert c c) hw hd hci).2
      obtain ⟨τ, h1, h2, h3⟩ := exists_mixed hcκ hsi hX (fun w hw ↦ (ZFSet.mem_sep.mp hw).1)
        fun K hK ↦ by
          obtain ⟨A', hA'⟩ := htw c hci hcb hxc K hK
          obtain ⟨L, hL, -, hLK⟩ := exists_generic_extending (hb := hb) hcb' hK (P S hb).one_mem_P
            (by
              have : restrict (P S hb).one c = (P S hci).one :=
                (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
              rw [this]
              exact hK.one_mem)
          have hA'L : Twin S hx F hci (upTo S hci L) A' := hLK.symm ▸ hA'
          -- The value of the last coordinate and a condition deciding the statement.
          have hdec : ∃ w ∈ (P S hsi).P, c ∈ dom w ∧ restrict w c ∈ K ∧ ∃ p ∈ L,
              (ZFSet.pair p (ZFSet.pair (ZFSet.pair c (restrict s c))
                (ZFSet.pair (apply s c) (apply w c))) ∈ E ∨
              ∀ q, (P S hb).Le q p →
                ZFSet.pair q (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair ∅ ∅)) ∉ E) := by
            by_cases hsA : restrict s c ∈ A'
            · have hy : val A' (apply s c) ∈ ((csIterStageQ M S hcκ).eval hK).P := by
                rw [(hI c hcκ hcx K A' hK hA'.right hA'.carrier).1,
                  (csIterStageQ M S hcκ).eval_P hA'.right]
                have h := hs'.2.2.2.2 c hcb hcs
                exact (truth_mem hA'.right (trans (csIterStageQ M S hcκ).B_mem h.1)
                  (csIterStageQ M S hcκ).Q_P_mem ((csIterStageQ M S hcκ).B_names _ h.1)
                  (csIterStageQ M S hcκ).Q_P_name).mpr ⟨_, hsA, h.2⟩
              obtain ⟨w, hw, hd, hwK, -, hwv⟩ := RandomGuess.exists_realize hsi hK hK.one_mem hy
              obtain ⟨p, hp, h⟩ := ((hz _ (hname hw hd)).2 L hL).mp ⟨A', hA'L, hsA, by
                rw [← hwv, ← hLK, val_upTo L (hnameP hw hd)]⟩
              exact ⟨w, hw, hd, hwK, p, hp, .inl h⟩
            · obtain ⟨w, hw, hd, hwK, -, -⟩ := RandomGuess.exists_realize hsi hK hK.one_mem
                ((csIterStageQ M S hcκ).eval hK).one_mem_P
              obtain ⟨p, hp, h, -⟩ := hL.meets_definable_denseBelow hL.one_mem
                (Q := fun p ↦ ZFSet.pair p (ZFSet.pair (ZFSet.pair c (restrict s c))
                  (ZFSet.pair ∅ ∅)) ∈ E ∨ ∀ q ∈ (P S hb).P, (P S hb).Le q p → ZFSet.pair q
                    (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair ∅ ∅)) ∉ E)
                (by zfdef [hle]) fun q hq _ ↦ by
                  by_cases h : ∃ q' ∈ (P S hb).P, (P S hb).Le q' q ∧ ZFSet.pair q'
                    (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair ∅ ∅)) ∈ E
                  · obtain ⟨q', h1, h2, h3⟩ := h
                    exact ⟨q', h1, h2, .inl h3⟩
                  · exact ⟨q, hq, .refl hq, .inr fun q' h1 h2 h3 ↦ h ⟨q', h1, h2, h3⟩⟩
              refine ⟨w, hw, hd, hwK, p, hp, .inr fun q hq ↦ ?_⟩
              refine (h.resolve_left fun h ↦ hsA ?_) q hq.mem_left hq
              exact (inTwin_iff hxc hA'L).mp ((hz0.2 L hL).mpr ⟨p, hp, h⟩)
          obtain ⟨w₁, hw₁, hd₁, hwK, p, hpL, hp⟩ := hdec
          have hpK : restrict p c ∈ K := hLK ▸ restrict_mem_generic hci hcb' hL hpL
          obtain ⟨v, hvK, hvp, hvw⟩ := hK.directed hpK hwK
          have hw₁' := ((mem_csIterP S hsi).mp hw₁).2.2.2.2 c (ZFSet.mem_insert c c) hd₁
          obtain ⟨h4, h5, h6⟩ := csIter_succ_insert S hcκ hsi (mem_twoStepP.mpr
            ⟨hvw.mem_left, hw₁'.1, hw₁'.2.mono hvw⟩)
          have hd : c ∈ dom (insert (ZFSet.pair c (apply w₁ c)) v) :=
            mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩
          refine ⟨_, ZFSet.mem_sep.mpr ⟨h4, hd, fun τ hτ hcτ q hq hqv σ _ hσ h ↦ ?_⟩, hd,
            h5.symm ▸ hvK⟩
          obtain rfl := hsig hσ
          obtain rfl : τ = apply w₁ c :=
            (apply_eq_of_mem ((mem_csIterP S hsi).mp h4).2.1 hcτ).symm.trans h6
          rw [h5] at hqv
          have hin {L₂ : Set ZFSet.{u}} (hL₂ : IsGeneric (P S hb) L₂) (hqL : q ∈ L₂) :
              restrict p c ∈ upTo S hci L₂ := by
            have h7 : v ∈ upTo S hci L₂ :=
              ⟨hvp.mem_left, hL₂.upward hqL hqv.mem_right hqv⟩
            exact (upTo_generic hci hcb' hL₂).upward h7 hvp.mem_right hvp
          have hpP := hL.subset hpL
          rcases hp with hp | hp
          · refine ((hz _ hτ).1 q).mpr ⟨hq, fun L₂ hL₂ hqL ↦ ?_⟩
            obtain ⟨L₃, hL₃, hpL₃, he⟩ := hext hL₂ hpP (hin hL₂ hqL)
            exact (((hz _ hτ).1 p).mp hp |>.2 L₃ hL₃ hpL₃).congr (hnameP hw₁ hd₁) he
          · obtain ⟨L₂, hL₂, hqL⟩ := exists_generic M (P S hb) hq
            obtain ⟨L₃, hL₃, hpL₃, he⟩ := hext hL₂ hpP (hin hL₂ hqL)
            have h7 := (((hz0.1 q).mp h).2 L₂ hL₂ hqL).congr (isName_empty _) he.symm
            obtain ⟨p', hp', h8⟩ := (hz0.2 L₃ hL₃).mp h7
            obtain ⟨r, -, h9, h10⟩ := hL₃.directed hp' hpL₃
            exact (hp r h10 (hdown h9 h8)).elim
      have hτP := (singleton_mem_iff hb hcκ hcb).mpr ⟨h1, h2⟩
      have hτN : τ ∈ namesOf S hb := by
        have h4 : ZFSet.pair c τ ∈ ({ZFSet.pair c τ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        have h5 := apply_mem_namesOf (hb := hb) hcb hτP (mem_dom.mpr ⟨_, h4⟩)
        rwa [apply_eq_of_mem ((mem_csIterP S hb).mp hτP).2.1 h4] at h5
      refine ⟨τ, h1, h2, fun p hp σ _ hσ h ↦ ?_⟩
      obtain rfl := hsig hσ
      refine ((hz τ hτN).1 p).mpr ⟨hp, fun L hL hpL ↦ ?_⟩
      have hK := upTo_generic hci hcb' hL
      obtain ⟨w, hwX, hd, hwK, hv⟩ := h3 _ hK
      obtain ⟨hw, -, hwE⟩ := ZFSet.mem_sep.mp hwX
      obtain ⟨q, hqL, hqp, hqw⟩ := hL.directed hpL hwK.2
      have h4 := hwE _ (hname hw hd) (pair_apply_mem ((mem_csIterP S hsi).mp hw).2.1 hd) q
        hqp.mem_left hqw _ hσ0 hpair (hdown hqp h)
      obtain ⟨A', hA', h5, h6⟩ := ((hz _ (hname hw hd)).1 q).mp h4 |>.2 L hL hqL
      refine ⟨A', hA', h5, h6.trans ?_⟩
      rw [← val_upTo L (hnameP hw hd), hv, val_upTo L ((csIterStageQ M S hcκ).B_names _ h1)]
  refine ⟨s', h1, h2, fun c hc hcb hxc hcs ↦ ?_⟩
  have hcD : c ∈ D := ZFSet.mem_sep.mpr ⟨hcs, fun h ↦ ZFSet.mem_irrefl c (hxc h)⟩
  obtain ⟨hd, hr⟩ := h3 c hcD
  refine ⟨hd, fun L hL A' hA' hsA ↦ ?_⟩
  have hσ0 := apply_mem_namesOf (hb := hb) hcb hs hcs
  have hvP := res_mem hc hs
  obtain ⟨p, hp, h⟩ := ((hEs c hc hcb hxc _ hvP ∅ h0 ∅ h0).2 L hL).mp
    ((inTwin_iff hxc hA').mpr hsA)
  have h4 := hr p (hL.subset hp) _ hσ0 (pair_apply_mem hs'.2.1 hcs) h
  obtain ⟨A'', h5, -, h6⟩ := ((hEs c hc hcb hxc _ hvP _ hσ0 _
    (apply_mem_namesOf hcb h1 hd)).2 L hL).mpr ⟨p, hp, h4⟩
  exact hA'.unique hxc h5 ▸ h6

/-- **Restrictions of a translated condition lie in the twins.** -/
theorem translate_mem (htw : HasTwins S hx F b) (hs : s ∈ (P S hb).P)
    (hT : Translates S hx F hb s s')
    (h0 : ∀ A, IsGeneric (P S hx) A → restrict s' x ∈ A → restrict s x ∈ F.map A) :
    ∀ c (hc : c ∈ insert κ κ), c ∈ b → x ⊆ c → ∀ L, IsGeneric (P S hb) L → s' ∈ L →
      ∀ A', Twin S hx F hc (upTo S hc L) A' → restrict s c ∈ A' := by
  have hbo := csIter_isOrdinal S hb
  have hbase : ∀ c (hc : c ∈ insert κ κ), c ∈ b → x = c → ∀ L, IsGeneric (P S hb) L → s' ∈ L →
      ∀ A', Twin S hx F hc (upTo S hc L) A' → restrict s c ∈ A' := by
    rintro c hc hcb rfl L hL hsL A' hA'
    have hxb := hbo.isTransitive _ hcb
    have h1 := h0 _ (upTo_generic hx hxb hL) (restrict_mem_generic hx hxb hL hsL)
    have h2 := hA'.base
    rw [upTo_upTo (fun _ h ↦ h), upTo_self hA'.right] at h2
    exact h2 ▸ h1
  refine PartitionForcing.stage_induction ?_ ?_ ?_ S
  · intro h hcb hxc
    exact hbase _ h hcb ((ZFSet.eq_empty x).mpr fun z hz ↦ ZFSet.notMem_empty z (hxc hz))
  · intro γ hγ hsi ih hcb hxc L hL hsL A' hA'
    have hγi := ZFSet.mem_insert_of_mem κ hγ
    by_cases hγx : γ ∈ x
    · refine hbase _ hsi hcb (ZFSet.ext fun z ↦ ⟨fun hz ↦ hxc hz, fun hz ↦ ?_⟩) L hL hsL A' hA'
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hγx
      · exact (csIter_isOrdinal S hx).isTransitive γ hγx hz
    have hxγ := subset_of_notMem hx hγi S hγx
    have hi := ZFSet.mem_insert γ γ
    have hsb := hbo.isTransitive _ hcb
    have hγb := hsb hi
    have hγb' := hbo.isTransitive _ hγb
    obtain ⟨B, hB⟩ := htw γ hγi hγb hxγ _ (upTo_generic hγi hγb' hL)
    have h1 := ih hγb hxγ L hL hsL B hB
    have hBe : B = upTo S hγi A' := hA'.restrict_eq hxγ subset_succ (by rwa [upTo_upTo subset_succ])
    have hsf := ((mem_csIterP S hb).mp hs).2.1
    have hsP := res_mem hsi hs
    refine (mem_succ_iff hγ hA'.right hsP).mpr ⟨?_, fun hd ↦ ?_⟩
    · rw [restrict_restrict_of_subset subset_succ]
      exact hBe ▸ h1
    · have hds : γ ∈ dom s := by
        rw [dom_restrict] at hd
        exact (ZFSet.mem_inter.mp hd).1
      obtain ⟨h2, h3⟩ := hT γ hγi hγb hxγ hds
      rw [apply_restrict hsf hds hi, ← hA'.coord γ hi hγx, coord_upTo hsb hL hi,
        ← val_upTo A' (coord_name hb hγb hs hds hγi).2, ← hBe, h3 L hL B hB h1]
      exact ⟨s', hsL, h2, rfl⟩
  · intro c hc _ hlimc ih hcb hxc L hL hsL A' hA'
    by_cases he : x = c
    · exact hbase c hc hcb he L hL hsL A' hA'
    have hco := csIter_isOrdinal S hc
    have hxc' : x ∈ c := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S hx) hco with h | h | h
      · exact h
      · exact (he h).elim
      · exact (ZFSet.mem_irrefl c (hxc h)).elim
    have hcb' := hbo.isTransitive c hcb
    have hstep {e : ZFSet.{u}} (hec : e ∈ c) (hxe : x ⊆ e) : restrict s e ∈ A' := by
      have hei := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hc hec)
      have hec' := hco.isTransitive e hec
      obtain ⟨B, hB⟩ := htw e hei (hcb' hec) hxe _ (upTo_generic hei (hec'.trans hcb') hL)
      have hBe : B = upTo S hei A' := hA'.restrict_eq hxe hec' (by rwa [upTo_upTo hec'])
      have h1 := ih e hec hei (hcb' hec) hxe L hL hsL B hB
      exact (hBe ▸ h1 : _ ∈ upTo S hei A').2
    refine mem_of_restrict hc hlimc hA'.right (res_mem hc hs) fun e hec ↦ ?_
    have hei := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hc hec)
    have hec' := hco.isTransitive e hec
    rw [restrict_restrict_of_subset hec']
    by_cases hex : e ∈ x
    · have h1 := hstep hxc' fun _ h ↦ h
      have hex' := (csIter_isOrdinal S hx).isTransitive e hex
      have h2 := (restrict_mem_generic hei hec' hA'.right h1).2
      rwa [restrict_restrict_of_subset hex'] at h2
    · exact hstep hec (subset_of_notMem hx hei S hex)

end TopologyByExample.Forcing.Unpredictable
