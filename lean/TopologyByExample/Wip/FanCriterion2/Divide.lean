/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FanCriterion2.Branchwise
import TopologyByExample.Wip.FanCriterion2.NameChoice
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Division of an interpretation at an intermediate stage

Let `P` be a projection of `P'`, and `P'` a projection of `Q`. If a table for `P` interprets a table
for `Q` below a condition, then there is a table for `P'` between the two. We work in the extension
by a generic set for `P'`, where we follow the first table as long as possible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PPointLimit PartitionTight CanjarIteration
open RandomGuess (Table Proj Has)
open PartitionPromise (Widths)

variable {M : CTM.{u}} {P P' Q : ForcingPoset M.carrier}
  {A B D E K N W j k k' p θ : ZFSet.{u}}

/-- The property of an interpretation at the intermediate stage, by a formula. -/
private def Between (e G S B QP Rk Ê D c : ZFSet.{u}) : Prop := c ∈ G →
  (∀ u ∈ S, ∃ r ∈ QP, ∃ w ∈ G, ZFSet.pair r w ∈ Rk ∧ ∀ t ∈ S, t ⊆ u → ∃ X ∈ B,
    ZFSet.pair t X ∈ e ∧ ZFSet.pair r (ZFSet.pair t X) ∈ D) ∧
  ∀ u ∈ S, (∃ r ∈ QP, ∃ w ∈ G, ZFSet.pair r w ∈ Rk ∧ ∀ t ∈ S, t ⊆ u → ∃ X ∈ B,
    (∃ w ∈ G, ZFSet.pair w (ZFSet.pair t X) ∈ Ê) ∧ ZFSet.pair r (ZFSet.pair t X) ∈ D) →
      ∀ t ∈ S, t ⊆ u → ∃ X ∈ B, ZFSet.pair t X ∈ e ∧ ∃ w ∈ G, ZFSet.pair w (ZFSet.pair t X) ∈ Ê

private theorem pure_between : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    Between (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8)) := by
  unfold Between
  pure_terms

/-- **Division at an intermediate stage.** -/
theorem exists_divide (hW : Widths M.carrier A B K W) (hj : j ∈ M.carrier) (hkM : k ∈ M.carrier)
    (hkM' : k' ∈ M.carrier) (hkk : k ⊆ k') (h₁ : Proj P P' k) (h₂ : Proj P' Q k')
    (hD : Tab A B W Q j D) (hDM : D ∈ M.carrier) (hE : Tab A B W P j E) (hEM : E ∈ M.carrier)
    (hp : p ∈ Q.P) (hr : Reads A B P Q k E D (restrict p k) p) :
    ∃ E' ∈ M.carrier, Tab A B W P' j E' ∧ Reads A B P' Q k' E' D (restrict p k') p ∧
      Reads A B P P' k E E' (restrict p k) (restrict p k') := by
  have hS := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have hSB := prod_mem hS hB
  have hQM := Q.P_mem
  have hPM' := P'.P_mem
  have hpM := trans hQM hp
  have hrr (r : ZFSet.{u}) : restrict (restrict r k') k = restrict r k :=
    restrict_restrict_of_subset hkk
  -- The table `E` as a table for the intermediate stage.
  let Ê := ZFSet.pairSep (fun w x ↦ ZFSet.pair (restrict w k) x ∈ E) P'.P
    (ZFSet.prod (finSeqs A) B)
  have hÊ : Ê ∈ M.carrier := pairSep_mem (by zfdef) hPM' hSB
  have hÊm {w x : ZFSet.{u}} (hw : w ∈ P'.P) :
      ZFSet.pair w x ∈ Ê ↔ ZFSet.pair (restrict w k) x ∈ E := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr
        ⟨w, hw, x, (ZFSet.pair_mem_prod.mp (hE.sub h)).2, rfl, h⟩
  have hÊt : Tab A B W P' j Ê := by
    have hP {w x : ZFSet.{u}} (h : ZFSet.pair w x ∈ Ê) : w ∈ P'.P := by
      obtain ⟨_, hw, _, -, he, -⟩ := ZFSet.mem_pairSep.mp h
      exact (ZFSet.pair_inj.mp he).1 ▸ hw
    refine ⟨fun z hz ↦ ?_, fun hle h ↦ ?_, fun h h' ↦ ?_, fun h ↦ ?_, fun r hr t ht ↦ ?_⟩
    · obtain ⟨w, hw, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hw, hx⟩
    · exact (hÊm hle.mem_left).mpr (hE.down (h₁.mono hle) ((hÊm (hP h)).mp h))
    · exact hE.unique ((hÊm (hP h)).mp h) ((hÊm (hP h')).mp h')
    · exact hE.small ((hÊm (hP h)).mp h)
    · obtain ⟨v, X, h1, h2⟩ := hE.dense _ (h₁.res hr) t ht
      obtain ⟨r', h3, rfl⟩ := h₁.glue hr h1
      exact ⟨r', X, h3, (hÊm h3.mem_left).mpr h2⟩
  let Rk := ZFSet.pairSep (fun r w ↦ Q.Le r p ∧ w = restrict r k') Q.P P'.P
  have hle := definable_le Q
  have hRk : Rk ∈ M.carrier := pairSep_mem (by zfdef [hle]) hQM hPM'
  have hRkm {r w : ZFSet.{u}} : ZFSet.pair r w ∈ Rk ↔ Q.Le r p ∧ w = restrict r k' := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · rintro ⟨h, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨r, h.mem_left, _, h₂.res h.mem_left, rfl, h, rfl⟩
  have hpk := h₂.res hp
  have hpkM := trans hPM' hpk
  let o := P'.one
  let ν : ℕ → ZFSet.{u} := fun
    | 0 => gDot P'.P o
    | 1 => check o (finSeqs A)
    | 2 => check o B
    | 3 => check o Q.P
    | 4 => check o Rk
    | 5 => check o Ê
    | 6 => check o D
    | _ => check o (restrict p k')
  have hν (i : ℕ) : ν i ∈ M.carrier := by
    have hc {x : ZFSet.{u}} (hx : x ∈ M.carrier) := check_mem P'.one_mem hx
    rcases i with _ | _ | _ | _ | _ | _ | _ | _
    exacts [gDot_mem P', hc hS, hc hB, hc hQM, hc hRk, hc hÊ, hc hDM, hc hpkM]
  have hνn (i : ℕ) : IsName P'.P (ν i) := by
    have hc (x : ZFSet.{u}) := isName_check P'.one_mem_P x
    rcases i with _ | _ | _ | _ | _ | _ | _ | _
    exacts [isName_gDot P'.one_mem_P, hc _, hc _, hc _, hc _, hc _, hc _, hc _]
  have hΦ (G) (hG : IsGeneric P' G) (e : ZFSet.{u}) :
      (fun (_ : Set ZFSet.{u}) ρ ↦ Between (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8))
        (M.extend P' hG).carrier (envCons e (val G ∘ ν)) ↔
          Between e (genericSet P' G) (finSeqs A) B Q.P Rk Ê D (restrict p k') := by
    change Between e (val G (gDot P'.P o)) (val G (check o (finSeqs A))) (val G (check o B))
      (val G (check o Q.P)) (val G (check o Rk)) (val G (check o Ê)) (val G (check o D))
      (val G (check o (restrict p k'))) ↔ _
    have hc (x : ZFSet.{u}) : val G (check o x) = x := val_check hG.one_mem x
    rw [hc, hc, hc, hc, hc, hc, hc, val_gDot hG.toIsFilter]
  obtain ⟨E', hE', hEt, hEv⟩ := exists_table_of_generic (P := P') pure_between hS hB
    (slice_mem hW hj) hν hνn fun G hG ↦ by
      have hGm {x : ZFSet.{u}} : x ∈ genericSet P' G ↔ x ∈ G := mem_genericSet hG.subset
      have hsub {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ (M.extend P' hG).carrier :=
        subset_genericExtension _ hG.one_mem hx
      have hGE : genericSet P' G ∈ (M.extend P' hG).carrier :=
        genericSet_mem_genericExtension P' hG.toIsFilter
      let f := ZFSet.sep (fun x ↦ ∃ w ∈ genericSet P' G, ZFSet.pair w x ∈ Ê)
        (ZFSet.prod (finSeqs A) B)
      have hf : f ∈ (M.extend P' hG).carrier := by
        have h1 := hsub hÊ
        exact sep_mem_of_definable (by zfdef) (hsub hSB)
      have hfm {t X : ZFSet.{u}} : ZFSet.pair t X ∈ f ↔
          ∃ w ∈ genericSet P' G, ZFSet.pair w (ZFSet.pair t X) ∈ Ê :=
        ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun ⟨w, hw, h⟩ ↦ ZFSet.mem_sep.mpr
          ⟨(ZFSet.pair_mem_prod.mp (hÊt.sub h)).2, w, hw, h⟩⟩
      have hfu (t X X' : ZFSet.{u}) (h : ZFSet.pair t X ∈ f) (h' : ZFSet.pair t X' ∈ f) :
          X = X' := by
        obtain ⟨w, hw, h1⟩ := hfm.mp h
        obtain ⟨w', hw', h2⟩ := hfm.mp h'
        exact val_unique hG hÊt (hGm.mp hw) h1 (hGm.mp hw') h2
      have hfv {t : ZFSet.{u}} (ht : t ∈ finSeqs A) : ∃ X ∈ B, ZFSet.pair t X ∈ f := by
        obtain ⟨X, w, hw, h⟩ := exists_val hG hÊt hS hB hÊ ht
        exact ⟨X, (hÊt.mem h).2.2, hfm.mpr ⟨w, hGm.mpr hw, h⟩⟩
      by_cases hpG : restrict p k' ∈ G
      · obtain ⟨e, he, h1, h2, h3⟩ := exists_follow h₂ hS hB hkM' hD hDM hG hp hpG hf hfu
        refine ⟨e, he, fun t ht ↦ ?_, (hΦ G hG e).mpr fun _ ↦ ⟨fun u hu ↦ ?_,
          fun u hu ⟨r, hr, w, hw, h4, h5⟩ t ht htu ↦ ?_⟩⟩
        · obtain ⟨X, hX, h4, h5⟩ := h1 t ht
          obtain ⟨r, -, -, -, h6⟩ := h2 t ht
          obtain ⟨X', -, h7, h8⟩ := h6 t ht fun _ h ↦ h
          obtain rfl := h5 X' h7
          exact ⟨X', hX, h4, hD.small h8, fun a _ ha ↦ by
            rw [h5 a ha]
            exact ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩
        · obtain ⟨r, hr, h4, h5, h6⟩ := h2 u hu
          exact ⟨r, hr, _, hGm.mpr h5, hRkm.mpr ⟨h4, rfl⟩, h6⟩
        · obtain ⟨h6, rfl⟩ := hRkm.mp h4
          obtain ⟨X, hX, h7, h8⟩ := h3 u hu ⟨r, hr, h6, hGm.mp hw, fun t ht htu ↦ by
            obtain ⟨X, hX, h7, h8⟩ := h5 t ht htu
            exact ⟨X, hX, hfm.mpr h7, h8⟩⟩ t ht htu
          exact ⟨X, hX, h7, hfm.mp h8⟩
      · refine ⟨f, hf, fun t ht ↦ ?_, (hΦ G hG f).mpr fun h ↦ (hpG (hGm.mp h)).elim⟩
        obtain ⟨X, hX, h1⟩ := hfv ht
        obtain ⟨w, -, h2⟩ := hfm.mp h1
        exact ⟨X, hX, h1, hÊt.small h2, fun a _ ha ↦ by
          rw [hfu _ _ _ ha h1]
          exact ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩
  -- The property of the table in each generic extension.
  have hspec (G) (hG : IsGeneric P' G) (hpG : restrict p k' ∈ G) :
      (∀ u ∈ finSeqs A, ∃ r ∈ Q.P, Q.Le r p ∧ restrict r k' ∈ G ∧ Follows A B E' D G r u) ∧
      ∀ u ∈ finSeqs A, (∃ r ∈ Q.P, Q.Le r p ∧ restrict r k' ∈ G ∧ Follows A B Ê D G r u) →
        ∀ t ∈ finSeqs A, t ⊆ u → ∃ X ∈ B, (∃ w ∈ G, ZFSet.pair w (ZFSet.pair t X) ∈ E') ∧
          ∃ w ∈ G, ZFSet.pair w (ZFSet.pair t X) ∈ Ê := by
    have hGm {x : ZFSet.{u}} : x ∈ genericSet P' G ↔ x ∈ G := mem_genericSet hG.subset
    obtain ⟨e, -, h1, h2⟩ := hEv G hG
    obtain ⟨h3, h4⟩ := (hΦ G hG e).mp h2 (hGm.mpr hpG)
    refine ⟨fun u hu ↦ ?_, fun u hu ⟨r, hr, h5, h6, h7⟩ t ht htu ↦ ?_⟩
    · obtain ⟨r, hr, w, hw, h5, h6⟩ := h3 u hu
      obtain ⟨h7, rfl⟩ := hRkm.mp h5
      refine ⟨r, hr, h7, hGm.mp hw, fun t ht htu ↦ ?_⟩
      obtain ⟨X, hX, h8, h9⟩ := h6 t ht htu
      exact ⟨X, hX, (h1 t ht X hX).mp h8, h9⟩
    · obtain ⟨X, hX, h8, w, hw, h9⟩ := h4 u hu ⟨r, hr, _, hGm.mpr h6, hRkm.mpr ⟨h5, rfl⟩,
        fun t ht htu ↦ by
          obtain ⟨X, hX, ⟨w, hw, h8⟩, h9⟩ := h7 t ht htu
          exact ⟨X, hX, ⟨w, hGm.mpr hw, h8⟩, h9⟩⟩ t ht htu
      exact ⟨X, hX, (h1 t ht X hX).mp h8, w, hGm.mp hw, h9⟩
  refine ⟨E', hE', hEt, fun u hu s hs hle ↦ ?_, fun u hu s hs hle ↦ ?_⟩
  · obtain ⟨G, hG, hsG⟩ := exists_generic M P' hs
    obtain ⟨w, hw, h1⟩ := exists_reads h₂ hS hB hE' hDM hkM' hEt hD hp hG
      (hspec G hG (hG.upward hsG hpk hle)).1
    obtain ⟨w', hw', h2, h3⟩ := hG.directed hw hsG
    obtain ⟨r, hr, h4, h5, h6⟩ := h1 u hu w' (hG.subset hw') h2
    exact ⟨r, hr, h4, h5.trans h3, h6⟩
  · obtain ⟨r, hr, h1, h2, h3⟩ := hr u hu s hs hle
    obtain ⟨G, hG, hrG⟩ := exists_generic M P' (h₂.res hr)
    have h4 := (hspec G hG (hG.upward hrG hpk (h₂.mono h1))).2 u hu ⟨r, hr, h1, hrG,
      fun t ht htu ↦ by
        obtain ⟨X, hX, h4, h5⟩ := h3 t ht htu
        exact ⟨X, hX, ⟨_, hrG, (hÊm (h₂.res hr)).mpr (by rwa [hrr])⟩, h5⟩⟩
    obtain ⟨w, hw, h5, h6⟩ := exists_common_mem hG (finite_segments hu)
      (R := fun w t ↦ ∃ X ∈ B, ZFSet.pair w (ZFSet.pair t X) ∈ Ê ∧
        ZFSet.pair w (ZFSet.pair t X) ∈ E')
      (fun w w' t hw ⟨X, hX, h1, h2⟩ ↦ ⟨X, hX, hÊt.down hw h1, hEt.down hw h2⟩)
      (fun t ⟨ht, htu⟩ ↦ by
        obtain ⟨X, hX, ⟨w, hw, h7⟩, w', hw', h8⟩ := h4 t ht htu
        obtain ⟨w₁, hw₁, h9, h10⟩ := hG.directed hw hw'
        exact ⟨w₁, hw₁, X, hX, hÊt.down h10 h8, hEt.down h9 h7⟩) hrG
    have h7 := h₁.mono h5
    rw [hrr] at h7
    refine ⟨w, h5.mem_left, h5.trans (h₂.mono h1), h7.trans h2, fun t ht htu ↦ ?_⟩
    obtain ⟨X, hX, h8, h9⟩ := h6 t ⟨ht, htu⟩
    exact ⟨X, hX, (hÊm h5.mem_left).mp h8, h9⟩

/-- **Division at an intermediate stage in the submodel.** -/
theorem exists_divide_mem (hW : Widths M.carrier A B K W) (hm : Model M.carrier θ N)
    (hIn : InN N A B K W) (hP : Has N P) (hP' : Has N P') (hQ : Has N Q)
    (hj : j ∈ N) (hk : k ∈ N) (hk' : k' ∈ N) (hkk : k ⊆ k') (h₁ : Proj P P' k) (h₂ : Proj P' Q k')
    (hD : Tab A B W Q j D) (hDN : D ∈ N) (hE : Tab A B W P j E) (hEN : E ∈ N)
    (hp : p ∈ Q.P) (hpN : p ∈ N) (hs : restrict p k ∈ N) (hs' : restrict p k' ∈ N)
    (hr : Reads A B P Q k E D (restrict p k) p) :
    ∃ E' ∈ N, Tab A B W P' j E' ∧ Reads A B P' Q k' E' D (restrict p k') p ∧
      Reads A B P P' k E E' (restrict p k) (restrict p k') := by
  obtain ⟨E', hE', h1, h2, h3⟩ := exists_divide hW (hm.trans hj) (hm.trans hk) (hm.trans hk') hkk
    h₁ h₂ hD (hm.trans hDN) hE (hm.trans hEN) hp hr
  have hne : ∃ a, a ∈ N := ⟨_, hk⟩
  have hsl := slice_in hm hIn hj
  obtain ⟨-, hS, hB, -, -⟩ := hIn
  have hR₁ := RandomGuess.resSet_in hm hP hP' hk
  have hR₂ := RandomGuess.resSet_in hm hP' hQ hk'
  obtain ⟨hPc, hPo⟩ := hP
  obtain ⟨hPc', hPo'⟩ := hP'
  obtain ⟨hQc, hQo⟩ := hQ
  have hJ := RandomGuess.prod_in hm hPc' (RandomGuess.prod_in hm hS hB)
  obtain ⟨X, hX, h4, h5, h6⟩ := exists_mem_model hm hJ (R := fun X ↦
    RandomGuess.TableB P'.P P'.le (ZFSet.prod P'.P (ZFSet.prod (finSeqs A) B)) (finSeqs A) B
      (slice A B W j) X ∧
    ReadsB (finSeqs A) B P'.P P'.le Q.P Q.le (RandomGuess.resSet P' Q k') X D (restrict p k') p ∧
    ReadsB (finSeqs A) B P.P P.le P'.P P'.le (RandomGuess.resSet P P' k) E X (restrict p k)
      (restrict p k')) (by unfold RandomGuess.TableB ReadsB; bdef hne) hE' h1.sub
    ⟨RandomGuess.tableB_iff.mpr h1, (readsB_iff h₂).mpr h2, (readsB_iff h₁).mpr h3⟩
  exact ⟨X, hX, RandomGuess.tableB_iff.mp h4, (readsB_iff h₂).mp h5, (readsB_iff h₁).mp h6⟩

end TopologyByExample.Forcing.FanIteration
