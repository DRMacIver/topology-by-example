/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense
public import TopologyByExample.Forcing.Unpredictable.Translate
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.PartitionForcing.Iterate

/-!
# Twin generic filters at limit stages

Let `x` be a stage of a countable support iteration with a definable involution of its generic
filters, and suppose that every iterand from `x` on is determined by the model over which it is
taken. Then every generic filter for every stage from `x` on has a unique twin: a generic filter for
the same stage which gives the same model, has the same coordinates from `x` on, and whose
restriction to `x` is the image under the involution.

At a limit stage the twin consists of the conditions all of whose earlier restrictions lie in the
earlier twins. Its genericity is proved by translating conditions, for limit stages of every
cofinality at once.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit LaverHitting.Successor

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b c d x : ZFSet.{u}}
  {hb : b ∈ insert κ κ} {hc : c ∈ insert κ κ} {hx : x ∈ insert κ κ} {F : Flip (P S hx)}
  {A A' L : Set ZFSet.{u}}

/-- The conditions all of whose restrictions lie in the twins of the restrictions of `L`. -/
def limitTwin (hx : x ∈ insert κ κ) (F : Flip (P S hx)) (hb : b ∈ insert κ κ)
    (L : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {r | r ∈ (P S hb).P ∧ ∀ c (hc : c ∈ insert κ κ), c ∈ b → x ⊆ c → ∀ A',
    Twin S hx F hc (upTo S hc L) A' → restrict r c ∈ A'}

/-- The limit of the twins meets every dense set of the ground model. -/
private theorem meets (hI : Invariant S x) (hlim : ∀ c ∈ b, insert c c ∈ b) (hxb : x ∈ b)
    (htw : HasTwins S hx F b) (hL : IsGeneric (P S hb) L) {D : ZFSet.{u}} (hD : D ∈ M.carrier)
    (hd : (P S hb).IsDense D) : ∃ p ∈ limitTwin hx F hb L, p ∈ D := by
  have hbo := csIter_isOrdinal S hb
  have hbi {c : ZFSet.{u}} (hc : c ∈ b) : c ∈ insert κ κ :=
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hc)
  have hxb' := hbo.isTransitive x hxb
  obtain ⟨E, hE, hEs⟩ := exists_twin_relation (S := S) (hx := hx) (F := F) (hb := hb) hxb' htw
  have hPb := (P S hb).P_mem
  have hbM := csIter_mem_M S hb
  have hxM := csIter_mem_M S hx
  have h0M := empty_mem M.carrier
  have h0 := empty_mem_namesOf (S := S) (hb := hb)
  obtain ⟨w, hwL, ⟨s, hsD, hs, hsE⟩, -⟩ := hL.meets_definable_denseBelow hL.one_mem
    (Q := fun w ↦ ∃ s ∈ D, s ∈ (P S hb).P ∧ ∀ c ∈ b, c ∉ x →
      ZFSet.pair w (ZFSet.pair (ZFSet.pair c (restrict s c)) (ZFSet.pair ∅ ∅)) ∈ E)
    (by zfdef) fun p hp _ ↦ by
      -- Translate `p`, extend the translation into `D`, and translate back.
      obtain ⟨t, ht, htp⟩ := exists_forces_map F (res_mem hx hp)
      obtain ⟨p', hp', hpt, hpT⟩ := exists_translate hI hlim hxb' htw hp ht
      obtain ⟨s, hsD, hsp⟩ := hd p' hp'
      have hs := hsp.mem_left
      obtain ⟨t', ht', hts⟩ := exists_forces_map F (res_mem hx hs)
      obtain ⟨s', hs', hst, hsT⟩ := exists_translate hI hlim hxb' htw hs ht'
      obtain ⟨K, hK, hsK⟩ := exists_generic M (P S hb) hs'
      have hsm := translate_mem htw hs hsT (hst.symm ▸ hts)
      have hpm := translate_mem htw hp hpT (hpt.symm ▸ htp)
      have hpc {c : ZFSet.{u}} (hcb : c ∈ b) (hxc : x ⊆ c) : restrict p c ∈ upTo S (hbi hcb) K := by
        have hcb' := hbo.isTransitive c hcb
        obtain ⟨B, hB⟩ := htw c (hbi hcb) hcb hxc _ (upTo_generic (hbi hcb) hcb' hK)
        have h1 := hsm c (hbi hcb) hcb hxc K hK hsK B hB
        have h2 := csIter_le_restrict S (hbi hcb) hb hsp
        have h3 := hB.right.upward h1 h2.mem_right h2
        obtain ⟨J, hJ, hpJ, hJB⟩ := exists_generic_extending (hb := hb) hcb' hB.right hp' h3
        exact hpm c (hbi hcb) hcb hxc J hJ hpJ _ (hJB.symm ▸ hB.symm hxc)
      have hpK : p ∈ K := by
        refine mem_of_restrict hb hlim hK hp fun c hcb ↦ ?_
        by_cases hcx : c ∈ x
        · have h1 := (restrict_mem_generic (hbi hcb) (hbo.isTransitive c hcb) hK
            (hpc hxb fun _ h ↦ h).2).2
          rwa [restrict_restrict_of_subset ((csIter_isOrdinal S hx).isTransitive c hcx)] at h1
        · exact (hpc hcb (subset_of_notMem hx (hbi hcb) S hcx)).2
      obtain ⟨w, -, hwp, hws⟩ := hK.directed hpK hsK
      refine ⟨w, hwp.mem_left, hwp, s, hsD, hs, fun c hcb hcx ↦ ?_⟩
      have hxc := subset_of_notMem hx (hbi hcb) S hcx
      refine ((hEs c (hbi hcb) hcb hxc _ (res_mem _ hs) ∅ h0 ∅ h0).1 w).mpr
        ⟨hwp.mem_left, fun J hJ hwJ ↦ ?_⟩
      obtain ⟨B, hB⟩ := htw c (hbi hcb) hcb hxc _
        (upTo_generic (hbi hcb) (hbo.isTransitive c hcb) hJ)
      exact (inTwin_iff hxc hB).mpr
        (hsm c (hbi hcb) hcb hxc J hJ (hJ.upward hwJ hs' hws) B hB)
  refine ⟨s, ⟨hs, fun c hc hcb hxc A' hA' ↦ ?_⟩, hsD⟩
  have hcx : c ∉ x := fun h ↦ ZFSet.mem_irrefl c (hxc h)
  exact (inTwin_iff hxc hA').mp (((hEs c hc hcb hxc _ (res_mem _ hs) ∅ h0 ∅ h0).2 L hL).mpr
    ⟨w, hwL, hsE c hcb hcx⟩)

/-- **The limit of the twins is generic.** -/
theorem limitTwin_generic (hI : Invariant S x) (hlim : ∀ c ∈ b, insert c c ∈ b) (hxb : x ∈ b)
    (htw : HasTwins S hx F b) (hL : IsGeneric (P S hb) L) :
    IsGeneric (P S hb) (limitTwin hx F hb L) := by
  have hbo := csIter_isOrdinal S hb
  have hbi {c : ZFSet.{u}} (hc : c ∈ b) : c ∈ insert κ κ :=
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hc)
  have hPb := (P S hb).P_mem
  have hbM := csIter_mem_M S hb
  have hle := definable_le (P S hb)
  -- A member of the limit is compatible with the restrictions of the other members.
  have hcompat {r p : ZFSet.{u}} (hr : r ∈ limitTwin hx F hb L) (hp : p ∈ limitTwin hx F hb L)
      {c : ZFSet.{u}} (hcb : c ∈ b) :
      ∃ v ∈ (P S hb).P, (P S hb).Le v p ∧ (P S hb).Le v (restrict r c) := by
    obtain ⟨e, heb, hxe, hce⟩ : ∃ e ∈ b, x ⊆ e ∧ c ⊆ e := by
      by_cases hcx : c ∈ x
      · exact ⟨x, hxb, fun _ h ↦ h, (csIter_isOrdinal S hx).isTransitive c hcx⟩
      · exact ⟨c, hcb, subset_of_notMem hx (hbi hcb) S hcx, fun _ h ↦ h⟩
    have heb' := hbo.isTransitive e heb
    obtain ⟨B, hB⟩ := htw e (hbi heb) heb hxe _ (upTo_generic (hbi heb) heb' hL)
    obtain ⟨v, hv, h1, h2⟩ := hB.right.directed (hr.2 e _ heb hxe B hB) (hp.2 e _ heb hxe B hB)
    obtain ⟨h3, -, h4, h5⟩ := csIterConcat_props S (hbi heb) hb heb' h2.mem_left hp.1 h2
    refine ⟨_, h3, h4, (h5.trans (lift_le hb heb' h1)).trans ?_⟩
    have h6 := csIter_le_restrict_self S (hbi hcb) (hbi heb) hce h1.mem_right
    rw [restrict_restrict_of_subset hce] at h6
    exact lift_le hb heb' h6
  refine ⟨⟨fun r hr ↦ hr.1, ⟨(P S hb).one_mem_P, fun c hc hcb hxc A' hA' ↦ ?_⟩,
    fun r p hr hp hle ↦ ⟨hp, fun c hc hcb hxc A' hA' ↦ ?_⟩, fun r p hr hp ↦ ?_⟩,
    fun D hD hd ↦ meets hI hlim hxb htw hL hD hd⟩
  · have : restrict (P S hb).one c = (P S hc).one :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
    rw [this]
    exact hA'.right.one_mem
  · have h1 := csIter_le_restrict S hc hb hle
    exact hA'.right.upward (hr.2 c hc hcb hxc A' hA') h1.mem_right h1
  · have hrM := trans hPb hr.1
    have hpM := trans hPb hp.1
    let D := ZFSet.sep (fun t ↦ ((P S hb).Le t r ∧ (P S hb).Le t p) ∨ ∃ c ∈ b,
      (¬ ∃ v ∈ (P S hb).P, (P S hb).Le v t ∧ (P S hb).Le v (restrict r c)) ∨
      ¬ ∃ v ∈ (P S hb).P, (P S hb).Le v t ∧ (P S hb).Le v (restrict p c)) (P S hb).P
    have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hle]) hPb
    have hsplit {t q : ZFSet.{u}} (ht : t ∈ (P S hb).P) (hq : q ∈ (P S hb).P) :
        (∃ t', (P S hb).Le t' t ∧ (P S hb).Le t' q) ∨ ∃ c ∈ b, ∃ t', (P S hb).Le t' t ∧
          ¬ ∃ v ∈ (P S hb).P, (P S hb).Le v t' ∧ (P S hb).Le v (restrict q c) := by
      by_cases h : ∀ c ∈ b, ∀ q', (P S hb).Le q' t → (P S hb).Compat q' (restrict q c)
      · obtain ⟨v, -, h1, h2⟩ := compat_of_restrict hb hlim ht hq h
        exact .inl ⟨v, h1, h2⟩
      · push Not at h
        obtain ⟨c, hc, q', h1, h2⟩ := h
        exact .inr ⟨c, hc, q', h1, h2⟩
    obtain ⟨t, ht, htD⟩ := meets hI hlim hxb htw hL hD fun t ht ↦ by
      rcases hsplit ht hr.1 with ⟨t₁, h1, h2⟩ | ⟨c, hc, t₁, h1, h2⟩
      · rcases hsplit h1.mem_left hp.1 with ⟨t₂, h3, h4⟩ | ⟨c, hc, t₂, h3, h4⟩
        · exact ⟨t₂, ZFSet.mem_sep.mpr ⟨h3.mem_left, .inl ⟨h3.trans h2, h4⟩⟩, h3.trans h1⟩
        · exact ⟨t₂, ZFSet.mem_sep.mpr ⟨h3.mem_left, .inr ⟨c, hc, .inr h4⟩⟩, h3.trans h1⟩
      · exact ⟨t₁, ZFSet.mem_sep.mpr ⟨h1.mem_left, .inr ⟨c, hc, .inl h2⟩⟩, h1⟩
    rcases (ZFSet.mem_sep.mp htD).2 with ⟨h1, h2⟩ | ⟨c, hc, h1 | h1⟩
    · exact ⟨t, ht, h1, h2⟩
    · exact (h1 (hcompat hr ht hc)).elim
    · exact (h1 (hcompat hp ht hc)).elim

/-- The restrictions of the limit of the twins are the twins. -/
theorem upTo_limitTwin (hI : Invariant S x) (hlim : ∀ c ∈ b, insert c c ∈ b) (hxb : x ∈ b)
    (htw : HasTwins S hx F b) (hL : IsGeneric (P S hb) L) (hc : c ∈ insert κ κ) (hcb : c ∈ b)
    (hxc : x ⊆ c) (hA' : Twin S hx F hc (upTo S hc L) A') :
    upTo S hc (limitTwin hx F hb L) = A' := by
  have hbo := csIter_isOrdinal S hb
  have hcb' := hbo.isTransitive c hcb
  have hg := upTo_generic hc hcb' (limitTwin_generic hI hlim hxb htw hL)
  refine (IsGeneric.eq_of_subset_filter hA'.right hg.toIsFilter fun r hr ↦ ?_).symm
  have hrP := hA'.right.subset hr
  refine ⟨hrP, mem_mono hb hcb' hrP, fun e he heb hxe B hB ↦ ?_⟩
  by_cases hec : e ∈ c
  · have hec' := (csIter_isOrdinal S hc).isTransitive e hec
    have hBe : B = upTo S he A' := hA'.restrict_eq hxe hec' (by rwa [upTo_upTo hec'])
    exact hBe ▸ restrict_mem_generic he hec' hA'.right hr
  · have hce := subset_of_notMem hc he S hec
    have hAe : A' = upTo S hc B := hB.restrict_eq hxc hce (by rwa [upTo_upTo hce])
    have hre : restrict r e = r := res_self (mem_mono he hce hrP)
    rw [hre]
    exact (hAe ▸ hr : r ∈ upTo S hc B).2

/-- **Twins at limit stages.** -/
theorem twin_limit (hI : Invariant S x) (hlim : ∀ c ∈ b, insert c c ∈ b) (hxb : x ∈ b)
    (htw : HasTwins S hx F b) (hL : IsGeneric (P S hb) L) :
    Twin S hx F hb L (limitTwin hx F hb L) := by
  have hbo := csIter_isOrdinal S hb
  have hbi {c : ZFSet.{u}} (hc : c ∈ b) : c ∈ insert κ κ :=
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hc)
  have hxb' := hbo.isTransitive x hxb
  have hgen {L : Set ZFSet.{u}} (hL : IsGeneric (P S hb) L) :=
    limitTwin_generic hI hlim hxb htw hL
  -- The limit of the twins belongs to the model of the original filter.
  have hsub {L : Set ZFSet.{u}} (hL : IsGeneric (P S hb) L) :
      carrier S hb (limitTwin hx F hb L) ⊆ carrier S hb L := by
    have := transitiveModel_genericExtension hL
    have hin := subset_genericExtension (P S hb) hL.one_mem
    obtain ⟨E, hE, hEs⟩ := exists_twin_relation (S := S) (hx := hx) (F := F) (hb := hb) hxb' htw
    have h0 := empty_mem_namesOf (S := S) (hb := hb)
    refine genericExtension_subset_of_mem _ (hgen hL).subset hin ?_
    have hG := genericSet_mem_genericExtension (P S hb) hL.toIsFilter
    have hEV := hin hE
    have hbV := hin (csIter_mem_M S hb)
    have hxV := hin (csIter_mem_M S hx)
    have h0V := hin (empty_mem M.carrier)
    have he : genericSet (P S hb) (limitTwin hx F hb L) = ZFSet.sep (fun r ↦ ∀ c ∈ b, c ∉ x →
        ∃ p ∈ genericSet (P S hb) L,
          ZFSet.pair p (ZFSet.pair (ZFSet.pair c (restrict r c)) (ZFSet.pair ∅ ∅)) ∈ E)
        (P S hb).P := by
      ext r
      rw [mem_genericSet (hgen hL).subset, ZFSet.mem_sep]
      refine and_congr_right fun hr ↦ ⟨fun h c hcb hcx ↦ ?_, fun h c hc hcb hxc A' hA' ↦ ?_⟩
      · have hxc := subset_of_notMem hx (hbi hcb) S hcx
        obtain ⟨B, hB⟩ := htw c (hbi hcb) hcb hxc _
          (upTo_generic (hbi hcb) (hbo.isTransitive c hcb) hL)
        obtain ⟨p, hp, h'⟩ := ((hEs c (hbi hcb) hcb hxc _ (res_mem _ hr) ∅ h0 ∅ h0).2 L hL).mp
          ((inTwin_iff hxc hB).mpr (h c _ hcb hxc B hB))
        exact ⟨p, (mem_genericSet hL.subset).mpr hp, h'⟩
      · obtain ⟨p, hp, h'⟩ := h c hcb fun h ↦ ZFSet.mem_irrefl c (hxc h)
        exact (inTwin_iff hxc hA').mp (((hEs c hc hcb hxc _ (res_mem _ hr) ∅ h0 ∅ h0).2 L hL).mpr
          ⟨p, (mem_genericSet hL.subset).mp hp, h'⟩)
    rw [he]
    exact sep_mem_of_definable (by zfdef) (hin (P S hb).P_mem)
  have hbase {L : Set ZFSet.{u}} (hL : IsGeneric (P S hb) L) :
      upTo S hx (limitTwin hx F hb L) = F.map (upTo S hx L) := by
    obtain ⟨B, hB⟩ := htw x hx hxb (fun _ h ↦ h) _ (upTo_generic hx hxb' hL)
    have h1 := hB.base
    rw [upTo_self hB.right, upTo_upTo fun _ h ↦ h] at h1
    rw [upTo_limitTwin hI hlim hxb htw hL hx hxb (fun _ h ↦ h) hB, h1]
  have hcoord {L : Set ZFSet.{u}} (hL : IsGeneric (P S hb) L) (d : ZFSet.{u}) (hd : d ∈ b)
      (hdx : d ∉ x) : coord L d = coord (limitTwin hx F hb L) d := by
    have hdb := hlim d hd
    have hdb' := hbo.isTransitive _ hdb
    have hxd := (subset_of_notMem hx (hbi hd) S hdx).trans subset_succ
    have hi := ZFSet.mem_insert d d
    obtain ⟨B, hB⟩ := htw _ (hbi hdb) hdb hxd _ (upTo_generic (hbi hdb) hdb' hL)
    rw [← coord_upTo (hc := hbi hdb) hdb' hL hi, hB.coord d hi hdx,
      ← upTo_limitTwin hI hlim hxb htw hL (hbi hdb) hdb hxd hB, coord_upTo hdb' (hgen hL) hi]
  refine ⟨hL, hgen hL, hbase hL, hcoord hL, (hsub hL).antisymm' ?_⟩
  -- The construction is an involution.
  have hinv : limitTwin hx F hb (limitTwin hx F hb L) = L := by
    refine generic_unique hx b hb hxb' _ _ (hgen (hgen hL)) hL ?_ fun d hd hdx ↦ ?_
    · rw [hbase (hgen hL), hbase hL]
      exact F.invol _ (upTo_generic hx hxb' hL)
    · rw [← hcoord (hgen hL) d hd hdx, hcoord hL d hd hdx]
  have h1 := hsub (hgen hL)
  rwa [hinv] at h1

/-- **Every generic filter for a stage from `x` on has a twin.** -/
theorem exists_twin (hI : Invariant S x) (hx : x ∈ insert κ κ) (F : Flip (P S hx)) :
    ∀ c (hc : c ∈ insert κ κ), x ⊆ c → ∀ A, IsGeneric (P S hc) A →
      ∃ A', Twin S hx F hc A A' := by
  have hself {c : ZFSet.{u}} (hc : c ∈ insert κ κ) (he : x = c) {A : Set ZFSet.{u}}
      (hA : IsGeneric (P S hc) A) : ∃ A', Twin S hx F hc A A' := by
    subst he
    exact ⟨_, twin_base hx F hA⟩
  refine PartitionForcing.stage_induction ?_ ?_ ?_ S
  · intro h hxc A hA
    exact hself h ((ZFSet.eq_empty x).mpr fun z hz ↦ ZFSet.notMem_empty z (hxc hz)) hA
  · intro γ hγ hs ih hxc A hA
    have hγi := ZFSet.mem_insert_of_mem κ hγ
    by_cases hγx : γ ∈ x
    · refine hself hs (ZFSet.ext fun z ↦ ⟨fun hz ↦ hxc hz, fun hz ↦ ?_⟩) hA
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hγx
      · exact (csIter_isOrdinal S hx).isTransitive γ hγx hz
    have hxγ := subset_of_notMem hx hγi S hγx
    obtain ⟨B, hB⟩ := ih hxγ _ (upTo_generic hγi subset_succ hA)
    exact twin_succ hI hγ hs hxγ hA hB
  · intro c hc _ hlim ih hxc A hA
    by_cases he : x = c
    · exact hself hc he hA
    have hxc' : x ∈ c := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S hx) (csIter_isOrdinal S hc)
        with h | h | h
      · exact h
      · exact (he h).elim
      · exact (ZFSet.mem_irrefl c (hxc h)).elim
    exact ⟨_, twin_limit hI hlim hxc' (fun e he hec hxe K hK ↦ ih e hec he hxe K hK) hA⟩

/-- **Every generic filter for a stage from `x` on has exactly one twin.** -/
theorem existsUnique_twin (hI : Invariant S x) (F : Flip (P S hx)) (hxc : x ⊆ c)
    (hA : IsGeneric (P S hc) A) : ∃! A', Twin S hx F hc A A' := by
  obtain ⟨A', h⟩ := exists_twin hI hx F c hc hxc A hA
  exact ⟨A', h, fun B hB ↦ (h.unique hxc hB).symm⟩

end TopologyByExample.Forcing.Unpredictable
