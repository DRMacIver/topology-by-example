/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Extend
import TopologyByExample.Forcing.Unpredictable.Choose
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TestSystems.LastValue

/-!
# Membership in a generic filter at a limit stage

A generic filter for a limit stage of a countable support iteration contains every condition all of
whose restrictions to earlier stages it contains. There is no assumption on the cofinality of the
stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit LaverHitting.Successor

variable {M : CTM.{u}} {κ b c γ : ZFSet.{u}} {S : CSIterSpec M κ} {q r w : ZFSet.{u}}

/-- A generic filter which omits a condition contains a condition incompatible with it. -/
theorem exists_incompat {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {G : Set ZFSet.{u}} {p : ZFSet.{u}} (hG : IsGeneric Q G) (hp : p ∈ Q.P) (h : p ∉ G) :
    ∃ r ∈ G, Q.Incompat r p := by
  have hpM : p ∈ V := trans Q.P_mem hp
  have h1 : Definable1 V fun r ↦ Q.Le r p := ((Q.delta0_le 1 0).spec hpM).toDefinable
  have h2 : Definable1 V fun r ↦ Q.Incompat r p := ((Q.delta0_incompat 1 0).spec hpM).toDefinable
  obtain ⟨r, hr, hr', -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun r ↦ Q.Le r p ∨ Q.Incompat r p) (h1.or h2) fun q hq _ ↦ by
    by_cases hc : Q.Compat q p
    · obtain ⟨r, hr, hrq, hrp⟩ := hc
      exact ⟨r, hr, hrq, .inl hrp⟩
    · exact ⟨q, hq, .refl hq, .inr hc⟩
  exact ⟨r, hr, hr'.resolve_left fun h' ↦ h (hG.upward hr hp h')⟩

/-- **A name for a value read off the generic filter.** Let `X` be a set of conditions of the stage
after `γ`. If for each generic filter `K` some member of `X` has its restriction in `K`, then one
name has in each case the value of the last coordinate of such a member. -/
theorem exists_mixed (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ) {X : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXP : ∀ s ∈ X, s ∈ (P S hs).P) (h : ∀ K, IsGeneric (stage S hγ) K →
      ∃ s ∈ X, γ ∈ dom s ∧ restrict s γ ∈ K) :
    ∃ σ ∈ (csIterStageQ M S hγ).B, ForcesMem (stage S hγ) ∅ σ (csIterStageQ M S hγ).qP ∧
      ∀ K, IsGeneric (stage S hγ) K →
        ∃ s ∈ X, γ ∈ dom s ∧ restrict s γ ∈ K ∧ val K (apply s γ) = val K σ := by
  obtain ⟨σ, h1, h2⟩ := RandomGuess.exists_last_name (hγ := hγ) (hs := hs)
    (e := (stage S hγ).one) (stage S hγ).one_mem_P hX hXP fun K hK _ ↦ h K hK
  obtain ⟨-, h3, h4⟩ := mem_twoStepP.mp h1
  exact ⟨σ, h3, h4, fun K hK ↦ h2 K hK hK.one_mem⟩

/-- The order at a coordinate, from the order at the next stage. -/
theorem coord_of_le (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ) (hb : b ∈ insert κ κ)
    (hwP : w ∈ (P S hb).P) (hqP : q ∈ (P S hb).P) (hd : γ ∈ dom q)
    (h : (P S hs).Le (restrict w (insert γ γ)) (restrict q (insert γ γ))) :
    γ ∈ dom w ∧ ForcesMem (stage S hγ) (restrict w γ) (opairName ∅ (apply w γ) (apply q γ))
      (csIterStageQ M S hγ).qLe := by
  have hw := ((mem_csIterP S hb).mp hwP).2.1
  have hq := ((mem_csIterP S hb).mp hqP).2.1
  have hsub : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hi := ZFSet.mem_insert γ γ
  obtain ⟨-, -, h1, h2⟩ := (csIterPoset_le_iff S hs).mp h
  have hdq : γ ∈ dom (restrict q (insert γ γ)) := by
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hd, hi⟩
  have hdw : γ ∈ dom w := by
    have := h1 hdq
    rw [dom_restrict] at this
    exact (ZFSet.mem_inter.mp this).1
  have h3 := h2 γ hi hdq
  rw [restrict_restrict_of_subset hsub, apply_restrict hw hdw hi, apply_restrict hq hd hi] at h3
  exact ⟨hdw, h3⟩

/-- **Compatibility at limit stages.** -/
theorem compat_of_restrict (hb : b ∈ insert κ κ) (hlim : ∀ c ∈ b, insert c c ∈ b)
    (hq : q ∈ (P S hb).P) (hr : r ∈ (P S hb).P)
    (h : ∀ c ∈ b, ∀ q', (P S hb).Le q' q → (P S hb).Compat q' (restrict r c)) :
    (P S hb).Compat q r := by
  have hbo := csIter_isOrdinal S hb
  have hbκ {c : ZFSet.{u}} (hc : c ∈ b) : c ∈ κ := csIter_subset_kappa S hb hc
  have hbi {c : ZFSet.{u}} (hc : c ∈ b) : c ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (hbκ hc)
  have hPb := (P S hb).P_mem
  have hle := definable_le (P S hb)
  have hqM := trans hPb hq
  have hrM := trans hPb hr
  have hq' := (mem_csIterP S hb).mp hq
  have hr' := (mem_csIterP S hb).mp hr
  let R (c τ : ZFSet.{u}) : Prop := ∀ w ∈ (P S hb).P, ZFSet.pair c τ ∈ w →
    (P S hb).Le (restrict w c) (restrict q c) → (P S hb).Le (restrict w c) (restrict r c) →
    (P S hb).Le (restrict w (insert c c)) (restrict q (insert c c)) ∧
      (P S hb).Le (restrict w (insert c c)) (restrict r (insert c c))
  have hR : Definable2 M.carrier R := by zfdef [hle]
  have hdM := dom_mem hqM
  have hdM' := dom_mem hrM
  -- A generic filter with `q` contains the restrictions of `r`.
  have hmem {L : Set ZFSet.{u}} (hL : IsGeneric (P S hb) L) (hqL : q ∈ L) {c : ZFSet.{u}}
      (hc : c ∈ b) : restrict r c ∈ L := by
    by_contra hn
    have h1 := mem_mono (S := S) (hc := hbi hc) hb (hbo.isTransitive c hc) (res_mem (hbi hc) hr)
    obtain ⟨a, ha, hinc⟩ := exists_incompat hL h1 hn
    obtain ⟨q', -, h2, h3⟩ := hL.directed hqL ha
    obtain ⟨v, hv, h4, h5⟩ := h c hc q' h2
    exact hinc ⟨v, hv, h4.trans h3, h5⟩
  have h0 := zero_mem S
  obtain ⟨w, hw, -, hwR⟩ := exists_condition_of_definable (S := S) h0 hb (ZFSet.empty_subset _)
    (t := ∅) (D := dom q ∪ dom r) (P S h0).one_mem_P (union_mem hdM hdM')
    (fun i hi ↦ (ZFSet.mem_union.mp hi).elim (fun h ↦ hq'.2.2.1 h) (fun h ↦ hr'.2.2.1 h))
    (fun c _ ↦ ZFSet.notMem_empty c) (isCountableIn_union hdM hdM' hq'.2.2.2.1 hr'.2.2.2.1) hR
    fun c hcκ hcD ↦ by
      have hcb : c ∈ b := (ZFSet.mem_union.mp hcD).elim (fun h ↦ hq'.2.2.1 h) (fun h ↦ hr'.2.2.1 h)
      have hs := hbi (hlim c hcb)
      have hci := hbi hcb
      have hsb := hbo.isTransitive _ (hlim c hcb)
      have hcs : c ⊆ insert c c := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
      have hcb' := hbo.isTransitive _ hcb
      have hsP := (P S hs).P_mem
      have hcM := csIter_mem_M S hci
      have hle1 := definable_le (P S hs)
      have hle2 := definable_le (P S hci)
      have hPc := (P S hci).P_mem
      let X := ZFSet.sep (fun s ↦ c ∈ dom s ∧
        (((P S hs).Le s (restrict q (insert c c)) ∧ (P S hs).Le s (restrict r (insert c c))) ∨
        (¬ ∃ v ∈ (P S hci).P, (P S hci).Le v (restrict s c) ∧ (P S hci).Le v (restrict q c)) ∨
        ¬ ∃ v ∈ (P S hci).P, (P S hci).Le v (restrict s c) ∧ (P S hci).Le v (restrict r c)))
        (P S hs).P
      have hX : X ∈ M.carrier := sep_mem_of_definable (by zfdef [hle1, hle2]) hsP
      obtain ⟨σ, h1, h2, h3⟩ := exists_mixed hcκ hs hX (fun s hs ↦ (ZFSet.mem_sep.mp hs).1)
        fun K hK ↦ by
          have hout {p : ZFSet.{u}} (hp : p ∈ (P S hci).P) (hpK : p ∉ K) :
              ∃ s ∈ (P S hs).P, c ∈ dom s ∧ restrict s c ∈ K ∧
              ¬ ∃ v ∈ (P S hci).P, (P S hci).Le v (restrict s c) ∧ (P S hci).Le v p := by
            obtain ⟨a, ha, hinc⟩ := exists_incompat hK hp hpK
            obtain ⟨s, h1, h2, h3, h4, -⟩ := RandomGuess.exists_realize hs hK ha
              ((csIterStageQ M S hcκ).eval hK).one_mem_P
            exact ⟨s, h1, h2, h3, fun ⟨v, hv, h5, h6⟩ ↦ hinc ⟨v, hv, h5.trans h4, h6⟩⟩
          by_cases hqK : restrict q c ∈ K
          swap
          · obtain ⟨s, h1, h2, h3, h4⟩ := hout (res_mem hci hq) hqK
            exact ⟨s, ZFSet.mem_sep.mpr ⟨h1, h2, .inr (.inl h4)⟩, h2, h3⟩
          by_cases hrK : restrict r c ∈ K
          swap
          · obtain ⟨s, h1, h2, h3, h4⟩ := hout (res_mem hci hr) hrK
            exact ⟨s, ZFSet.mem_sep.mpr ⟨h1, h2, .inr (.inr h4)⟩, h2, h3⟩
          obtain ⟨L, hL, hqL, rfl⟩ := exists_generic_extending hcb' hK hq hqK
          have hLs := upTo_generic hs hsb hL
          have h1 := restrict_mem_generic hs hsb hL hqL
          have h2 : restrict r (insert c c) ∈ upTo S hs L :=
            ⟨res_mem hs hr, hmem hL hqL (hlim c hcb)⟩
          obtain ⟨s, hsL, h3, h4⟩ := hLs.directed h1 h2
          have hdc : c ∈ dom s := by
            have hdom {p : ZFSet.{u}} (hp : c ∈ dom p)
                (hle : (P S hs).Le s (restrict p (insert c c))) : c ∈ dom s := by
              refine ((csIterPoset_le_iff S hs).mp hle).2.2.1 ?_
              rw [dom_restrict]
              exact ZFSet.mem_inter.mpr ⟨hp, ZFSet.mem_insert _ _⟩
            exact (ZFSet.mem_union.mp hcD).elim (fun h ↦ hdom h h3) (fun h ↦ hdom h h4)
          refine ⟨s, ZFSet.mem_sep.mpr ⟨hLs.subset hsL, hdc, .inl ⟨h3, h4⟩⟩, hdc, ?_⟩
          have h5 := restrict_mem_generic hci hcs hLs hsL
          rwa [upTo_upTo hcs] at h5
      refine ⟨σ, h1, h2, fun w hw hpw hwq hwr ↦ ?_⟩
      have hwf := ((mem_csIterP S hb).mp hw).2.1
      have hwc : apply w c = σ := apply_eq_of_mem hwf hpw
      have hwd : c ∈ dom w := mem_dom.mpr ⟨_, hpw⟩
      have hwi := res_mem hci hw
      have hwq' := (csIter_le_iff_of_mem S hci hb hcb' hwi (res_mem hci hq)).mp hwq
      have hwr' := (csIter_le_iff_of_mem S hci hb hcb' hwi (res_mem hci hr)).mp hwr
      have hval (K : Set ZFSet.{u}) (hK : IsGeneric (stage S hcκ) K) (hwK : restrict w c ∈ K) :
          ∃ s, (P S hs).Le s (restrict q (insert c c)) ∧ (P S hs).Le s (restrict r (insert c c)) ∧
            restrict s c ∈ K ∧ val K (apply s c) = val K σ := by
        obtain ⟨s, hsX, -, hsK, hv⟩ := h3 K hK
        rcases (ZFSet.mem_sep.mp hsX).2.2 with ⟨h1, h2⟩ | h1 | h1
        · exact ⟨s, h1, h2, hsK, hv⟩
        · exact (h1 (hK.compat hsK (hK.upward hwK hwq'.mem_right hwq'))).elim
        · exact (h1 (hK.compat hsK (hK.upward hwK hwr'.mem_right hwr'))).elim
      have key {p : ZFSet.{u}} (hp : p ∈ (P S hb).P)
          (hwp : (P S hci).Le (restrict w c) (restrict p c))
          (hX : ∀ s, (P S hs).Le s (restrict q (insert c c)) →
            (P S hs).Le s (restrict r (insert c c)) → (P S hs).Le s (restrict p (insert c c))) :
          (P S hb).Le (restrict w (insert c c)) (restrict p (insert c c)) := by
        refine lift_le hb hsb (le_of_tail (hk := hci) (res_mem hs hw) (res_mem hs hp) ?_ ?_)
        · rwa [restrict_restrict_of_subset hcs, restrict_restrict_of_subset hcs]
        · intro δ hδ hn hd _ K hK hwK
          obtain rfl := (ZFSet.mem_insert_iff.mp hδ).resolve_right hn
          rw [restrict_restrict_of_subset hcs] at hwK
          obtain ⟨s, h1, h2, hsK, hv⟩ := hval K hK hwK
          refine ⟨?_, ?_⟩
          · rw [dom_restrict]
            exact ZFSet.mem_inter.mpr ⟨hwd, ZFSet.mem_insert _ _⟩
          rw [apply_restrict hwf hwd (ZFSet.mem_insert _ _), hwc, ← hv]
          exact (eval_le (hX s h1 h2) (ZFSet.mem_insert _ _) hd hK hsK).2
      exact ⟨key hq hwq' fun _ h _ ↦ h, key hr hwr' fun _ _ h ↦ h⟩
  have hwf := ((mem_csIterP S hb).mp hw).2.1
  have hdw : dom q ∪ dom r ⊆ dom w := fun c hc ↦ (hwR c hc).1
  have key : ∀ c (hc : c ∈ insert κ κ), c ⊆ b → (P S hc).Le (restrict w c) (restrict q c) ∧
      (P S hc).Le (restrict w c) (restrict r c) := by
    intro c
    induction hrk : c.rank using WellFoundedLT.induction generalizing c with
    | ind ρ ih =>
      intro hc hcb
      have hstep {d : ZFSet.{u}} (hd : d ∈ c) (hdd : d ∈ dom q ∪ dom r) :
          (P S (hbi (hlim d (hcb hd)))).Le (restrict w (insert d d)) (restrict q (insert d d)) ∧
          (P S (hbi (hlim d (hcb hd)))).Le (restrict w (insert d d)) (restrict r (insert d d)) := by
        have hdb := hcb hd
        have hdb' := hbo.isTransitive _ hdb
        have hsb := hbo.isTransitive _ (hlim d hdb)
        obtain ⟨h1, h2⟩ := ih d.rank (hrk ▸ ZFSet.rank_lt_of_mem hd) d rfl (hbi hdb) hdb'
        obtain ⟨h3, h4⟩ := hwR d hdd
        obtain ⟨h5, h6⟩ := h4 w hw (pair_apply_mem hwf h3) (lift_le hb hdb' h1) (lift_le hb hdb' h2)
        have hwi := res_mem (hbi (hlim d hdb)) hw
        exact ⟨(csIter_le_iff_of_mem S _ hb hsb hwi (res_mem _ hq)).mp h5,
          (csIter_le_iff_of_mem S _ hb hsb hwi (res_mem _ hr)).mp h6⟩
      have hgen {p : ZFSet.{u}} (hp : p ∈ (P S hb).P) (hpd : dom p ⊆ dom q ∪ dom r)
          (hst : ∀ d (hd : d ∈ c), d ∈ dom p → (P S (hbi (hlim d (hcb hd)))).Le
            (restrict w (insert d d)) (restrict p (insert d d))) :
          (P S hc).Le (restrict w c) (restrict p c) := by
        have hpf := ((mem_csIterP S hb).mp hp).2.1
        refine (csIterPoset_le_iff S hc).mpr ⟨res_mem hc hw, res_mem hc hp, ?_, fun d hd hdp ↦ ?_⟩
        · rw [dom_restrict, dom_restrict]
          exact fun i hi ↦ ZFSet.mem_inter.mpr
            ⟨hdw (hpd (ZFSet.mem_inter.mp hi).1), (ZFSet.mem_inter.mp hi).2⟩
        · rw [dom_restrict] at hdp
          have hdp := (ZFSet.mem_inter.mp hdp).1
          obtain ⟨h1, h2⟩ := coord_of_le (hbκ (hcb hd)) _ hb hw hp hdp (hst d hd hdp)
          rw [restrict_restrict_of_subset ((csIter_isOrdinal S hc).isTransitive d hd),
            apply_restrict hwf h1 hd, apply_restrict hpf hdp hd]
          exact h2
      exact ⟨hgen hq (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) fun d hd hdq ↦
          (hstep hd (ZFSet.mem_union.mpr (.inl hdq))).1,
        hgen hr (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) fun d hd hdr ↦
          (hstep hd (ZFSet.mem_union.mpr (.inr hdr))).2⟩
  obtain ⟨h1, h2⟩ := key b hb fun _ h ↦ h
  rw [res_self hw, res_self hq] at h1
  rw [res_self hw, res_self hr] at h2
  exact ⟨w, hw, h1, h2⟩

/-- **Membership at limit stages.** -/
theorem mem_of_restrict {G : Set ZFSet.{u}} (hb : b ∈ insert κ κ)
    (hlim : ∀ c ∈ b, insert c c ∈ b) (hG : IsGeneric (P S hb) G) (hr : r ∈ (P S hb).P)
    (h : ∀ c ∈ b, restrict r c ∈ G) : r ∈ G := by
  have hPb := (P S hb).P_mem
  have hle := definable_le (P S hb)
  have hrM := trans hPb hr
  have hbM := csIter_mem_M S hb
  obtain ⟨a, ha, h1, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun a ↦ (P S hb).Le a r ∨ ∃ c ∈ b, ¬ ∃ v ∈ (P S hb).P, (P S hb).Le v a ∧
      (P S hb).Le v (restrict r c)) (by zfdef [hle]) fun q hq _ ↦ by
      by_cases hc : ∀ c ∈ b, ∀ q', (P S hb).Le q' q → (P S hb).Compat q' (restrict r c)
      · obtain ⟨v, hv, h1, h2⟩ := compat_of_restrict hb hlim hq hr hc
        exact ⟨v, hv, h1, .inl h2⟩
      · push Not at hc
        obtain ⟨c, hc, q', h1, h2⟩ := hc
        exact ⟨q', h1.mem_left, h1, .inr ⟨c, hc, h2⟩⟩
  rcases h1 with h1 | ⟨c, hc, h1⟩
  · exact hG.upward ha hr h1
  · exact (h1 (hG.compat ha (h c hc))).elim

end TopologyByExample.Forcing.Unpredictable
