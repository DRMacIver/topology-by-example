/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Follow
public import TopologyByExample.Forcing.ProperIteration.Frame
import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.ProperIteration.Coordinate
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Unpredictable.Choose
import TopologyByExample.Forcing.Unpredictable.Translate
import TopologyByExample.Forcing.Unpredictable.Trace

/-!
# A name for a generic condition of the iterand which the twin follows

Let `q` be a `K`-generic condition at the stage `γ` such that the twin of a generic filter
containing `q` contains the same conditions of `K`. The generic submodels given by the filter and
by its twin are then isomorphic, and the isomorphism fixes the iterand. If the iterand satisfies
Shelah's isomorphism condition, there is a name for a generic condition of the iterand which moves
the generic filter along the isomorphism.

The argument adapts the coordinate theorem for iterations of posets with the isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit ProperIteration LaverHitting.Successor

/-- A set of triples of a condition and two names gives a name for a relation. -/
theorem exists_relation_name {M : CTM.{u}} (P : ForcingPoset M.carrier) {C Z : ZFSet.{u}}
    (hC : C ∈ M.carrier) (hCn : ∀ σ ∈ C, IsName P.P σ) (hZ : Z ∈ M.carrier)
    (hZs : Z ⊆ ZFSet.prod P.P (ZFSet.prod C C)) :
    ∃ g ∈ M.carrier, IsName P.P g ∧ ∀ G, IsGeneric P G → ∀ x y, ZFSet.pair x y ∈ val G g ↔
      ∃ t ∈ G, ∃ σ ∈ C, ∃ τ ∈ C, ZFSet.pair t (ZFSet.pair σ τ) ∈ Z ∧ x = val G σ ∧
        y = val G τ := by
  have hoM : P.one ∈ M.carrier := P.one_mem
  have hPM := P.P_mem
  let F (z w : ZFSet.{u}) := ∃ t ∈ P.P, ∃ σ ∈ C, ∃ τ ∈ C, z = ZFSet.pair t (ZFSet.pair σ τ) ∧
    w = ZFSet.pair (opairName P.one σ τ) t
  have hF : Definable2 M.carrier F := by
    have ho := definable3_opairName (M := M.carrier) hoM
    have h : Definable2 M.carrier fun z w ↦ ∃ t ∈ P.P, ∃ σ ∈ C, ∃ τ ∈ C,
        z = ZFSet.pair t (ZFSet.pair σ τ) ∧ ∃ o ∈ M.carrier, o = opairName P.one σ τ ∧
          w = ZFSet.pair o t := by zfdef [ho]
    refine h.of_iff fun ρ _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦ exists_congr fun σ ↦
      and_congr_right fun hσ ↦ exists_congr fun τ ↦ and_congr_right fun hτ ↦
        and_congr_right fun _ ↦ ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨o, -, rfl, h⟩
      exact h
    · exact ⟨_, opairName_mem hoM (trans hC hσ) (trans hC hτ), rfl, h⟩
  have hdec {z : ZFSet.{u}} (hz : z ∈ Z) : ∃ t ∈ P.P, ∃ σ ∈ C, ∃ τ ∈ C,
      z = ZFSet.pair t (ZFSet.pair σ τ) := by
    obtain ⟨t, ht, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hZs hz)
    obtain ⟨σ, hσ, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp hw
    exact ⟨t, ht, σ, hσ, τ, hτ, rfl⟩
  have hw {t σ τ : ZFSet.{u}} (ht : t ∈ P.P) (hσ : σ ∈ C) (hτ : τ ∈ C) :
      ZFSet.pair (opairName P.one σ τ) t ∈ M.carrier :=
    pair_mem (opairName_mem hoM (trans hC hσ) (trans hC hτ)) (trans hPM ht)
  obtain ⟨g, hg, hgi⟩ := replacement_of_definable hF hZ fun z hz ↦ by
    obtain ⟨t, ht, σ, hσ, τ, hτ, rfl⟩ := hdec hz
    refine ⟨_, ⟨hw ht hσ hτ, t, ht, σ, hσ, τ, hτ, rfl, rfl⟩, ?_⟩
    rintro w ⟨-, t', -, σ', -, τ', -, he, rfl⟩
    obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp he
    rw [h1, h2, h3]
  have hgi' (w) : w ∈ g ↔ ∃ t ∈ P.P, ∃ σ ∈ C, ∃ τ ∈ C, ZFSet.pair t (ZFSet.pair σ τ) ∈ Z ∧
      w = ZFSet.pair (opairName P.one σ τ) t := by
    rw [hgi]
    constructor
    · rintro ⟨-, z, hz, t, ht, σ, hσ, τ, hτ, rfl, rfl⟩
      exact ⟨t, ht, σ, hσ, τ, hτ, hz, rfl⟩
    · rintro ⟨t, ht, σ, hσ, τ, hτ, hz, rfl⟩
      exact ⟨hw ht hσ hτ, _, hz, t, ht, σ, hσ, τ, hτ, rfl, rfl⟩
  refine ⟨g, hg, isName_iff.mpr fun z hz ↦ ?_, fun G hG x y ↦ ?_⟩
  · obtain ⟨t, ht, σ, hσ, τ, hτ, -, rfl⟩ := (hgi' z).mp hz
    exact ⟨_, _, rfl, ht, isName_opairName P.one_mem_P (hCn σ hσ) (hCn τ hτ)⟩
  · rw [mem_val]
    constructor
    · rintro ⟨n, p, hnp, hp, he⟩
      obtain ⟨t, ht, σ, hσ, τ, hτ, hz, h⟩ := (hgi' _).mp hnp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      rw [val_opairName hG.one_mem] at he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨_, hp, σ, hσ, τ, hτ, hz, rfl, rfl⟩
    · rintro ⟨t, ht, σ, hσ, τ, hτ, hz, rfl, rfl⟩
      exact ⟨_, _, (hgi' _).mpr ⟨t, hG.subset ht, σ, hσ, τ, hτ, hz, rfl⟩, ht,
        val_opairName hG.one_mem⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b x γ θ K q : ZFSet.{u}}

/-- **The coordinate theorem for twins.** Below a generic condition which the twins follow, there
is a name for a generic condition of the iterand which moves its generic filter from the values
given by a filter to the values given by its twin. -/
theorem exists_coord_twin (hI : Invariant S x) (hx : x ∈ insert κ κ) (F : Flip (P S hx))
    (H : Model M.carrier θ K) (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ) (hxγ : x ⊆ γ)
    (hγK : γ ∈ K)
    (hpow : powersetIn M.carrier (twoStepP M (stage S hγ) (csIterStageQ M S hγ)) ∈
      heredCardLtIn M.carrier θ)
    (hP : (stage S hγ).P ∈ K) (hL : (stage S hγ).le ∈ K)
    (h2 : twoStepP M (stage S hγ) (csIterStageQ M S hγ) ∈ K)
    (h2L : twoStepLe M (stage S hγ) (csIterStageQ M S hγ) ∈ K)
    (hpr : IsProperIn M.carrier (stage S hγ))
    (hg : IsNGenericIn M.carrier (stage S hγ) K q)
    (hF : Follows S hx F (ZFSet.mem_insert_of_mem κ hγ) K q) {τ₀ : ZFSet.{u}}
    (hτ₀ : τ₀ ∈ (csIterStageQ M S hγ).B)
    (hτ₀N : ∀ G, IsGeneric (stage S hγ) G → q ∈ G →
      val G τ₀ ∈ genericSubmodel (stage S hγ) K G)
    (hqτ₀ : ForcesMem (stage S hγ) q τ₀ (csIterStageQ M S hγ).qP)
    (hQ : ∀ G (hG : IsGeneric (stage S hγ) G), q ∈ G →
      IsPicIn (M.extend _ hG).carrier ((csIterStageQ M S hγ).eval hG)) :
    ∃ τ ∈ (csIterStageQ M S hγ).B, ForcesMem (stage S hγ) q τ (csIterStageQ M S hγ).qP ∧
      ForcesMem (stage S hγ) q (opairName (stage S hγ).one τ τ₀) (csIterStageQ M S hγ).qLe ∧
      IsNGenericIn M.carrier (twoStepPoset M (stage S hγ) (csIterStageQ M S hγ)) K
        (ZFSet.pair q τ) ∧
      ∀ G (hG : IsGeneric (stage S hγ) G), q ∈ G → ∀ G',
        Twin S hx F (ZFSet.mem_insert_of_mem κ hγ) G G' → ∀ r ∈ K, r ∈ (P S hs).P → γ ∈ dom r →
          restrict r γ ∈ G → ∀ v, ((csIterStageQ M S hγ).eval hG).Le v (val G τ) →
            ((csIterStageQ M S hγ).eval hG).Le v (val G (apply r γ)) →
              ((csIterStageQ M S hγ).eval hG).Le v (val G' (apply r γ)) := by
  have := M.model
  have hγi := ZFSet.mem_insert_of_mem κ hγ
  have hqP := hg.1
  have hγs := ZFSet.mem_insert γ γ
  have hxs : x ⊆ insert γ γ := hxγ.trans subset_succ
  have hγx : γ ∉ x := fun h ↦ ZFSet.mem_irrefl γ (hxγ h)
  have hKM := H.elem.1
  let Q := csIterStageQ M S hγ
  have hpowP := twoStep_powerset_P_mem_heredCardLtIn M _ Q H.mem H.regular H.omega
    (H.elem.2.2.1 hP) hpow
  obtain ⟨i, hi, hia⟩ := IsoPair.refl H.mem H.regular H.large H.elem
  obtain ⟨⟨A, hAK, hAn, hAi, -, hAm, hAv⟩, L, hLK, hLn, -, hLv⟩ :=
    iterand_names M _ Q hi rfl h2 h2L (hia _ h2) (hia _ h2L)
  have hAM := H.trans hAK
  have hτ₀M : τ₀ ∈ M.carrier := trans Q.B_mem hτ₀
  obtain ⟨E, hE, hEs⟩ := exists_twin_relation (S := S) (hx := hx) (F := F) (hb := hs) hxs
    fun c hc _ hxc ↦ exists_twin hI hx F c hc hxc
  have h0P := (stage S hγ).one_mem_P
  replace hEs := hEs γ hγi hγs hxγ _ h0P
  have hB := namesOf_mem (S := S) (hb := hs)
  have hPM := (stage S hγ).P_mem
  have hγM := csIter_mem_M S hγi
  have hn := definable1_isName hPM
  have hoM := (stage S hγ).one_mem
  let C := ZFSet.sep (IsName (stage S hγ).P) (namesOf S hs)
  have hC : C ∈ M.carrier := sep_mem_of_definable hn hB
  have hCm {σ : ZFSet.{u}} : σ ∈ C ↔ σ ∈ namesOf S hs ∧ IsName (stage S hγ).P σ := ZFSet.mem_sep
  let R (z : ZFSet.{u}) := ∃ t ∈ (stage S hγ).P, ∃ σ ∈ C, ∃ τ ∈ C, σ ∈ K ∧
    z = ZFSet.pair t (ZFSet.pair σ τ) ∧
      ZFSet.pair t (ZFSet.pair (ZFSet.pair γ (stage S hγ).one) (ZFSet.pair σ τ)) ∈ E
  let Z := ZFSet.sep R (ZFSet.prod (stage S hγ).P (ZFSet.prod C C))
  have hR : Definable1 M.carrier R := by zfdef
  have hZ : Z ∈ M.carrier := sep_mem_of_definable hR (prod_mem hPM (prod_mem hC hC))
  have hZm {t σ τ : ZFSet.{u}} (ht : t ∈ (stage S hγ).P) (hσ : σ ∈ C) (hτ : τ ∈ C) :
      ZFSet.pair t (ZFSet.pair σ τ) ∈ Z ↔ σ ∈ K ∧
        ZFSet.pair t (ZFSet.pair (ZFSet.pair γ (stage S hγ).one) (ZFSet.pair σ τ)) ∈ E := by
    constructor
    · intro h
      obtain ⟨-, t', -, σ', -, τ', -, hK, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp he
      rw [h1, h2, h3]
      exact ⟨hK, h⟩
    · exact fun ⟨hK, h⟩ ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht,
        ZFSet.pair_mem_prod.mpr ⟨hσ, hτ⟩⟩, t, ht, σ, hσ, τ, hτ, hK, rfl, h⟩
  obtain ⟨g, hgM, hgn, hgv⟩ := exists_relation_name (stage S hγ) hC (fun σ hσ ↦ (hCm.mp hσ).2) hZ
    ZFSet.sep_subset
  -- The value of the name relates the values of a name of `K` given by a filter and its twin.
  have hgr {G G' : Set ZFSet.{u}} (hT : Twin S hx F hγi G G') {a a' : ZFSet.{u}}
      (h : ZFSet.pair a a' ∈ val G g) : ∃ σ ∈ K, IsName (stage S hγ).P σ ∧ a = val G σ ∧
        a' = val G' σ := by
    obtain ⟨t, ht, σ, hσ, τ, hτ, hz, rfl, rfl⟩ := (hgv G hT.left _ _).mp h
    have htP := hT.left.subset ht
    obtain ⟨hσK, hz⟩ := (hZm htP hσ hτ).mp hz
    obtain ⟨V, hV, htV, hVG⟩ := exists_generic_extending (hb := hs) subset_succ hT.left
      (mem_mono hs subset_succ htP) ((res_self (hk := hγi) htP).symm ▸ ht)
    obtain ⟨A', h1, -, h2⟩ := (((hEs σ (hCm.mp hσ).1 τ (hCm.mp hτ).1).1 t).mp hz).2 V hV htV
    rw [hVG] at h1
    obtain rfl := hT.unique hxγ h1
    refine ⟨σ, hσK, (hCm.mp hσ).2, rfl, ?_⟩
    rw [h2, ← val_upTo V (hCm.mp hτ).2, hVG]
  have hgc {G G' : Set ZFSet.{u}} (hT : Twin S hx F hγi G G') {r : ZFSet.{u}} (hrK : r ∈ K)
      (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r)
      (hv : val G' (apply r γ) ∈ (Q.eval hT.left).P) :
      ZFSet.pair (val G (apply r γ)) (val G' (apply r γ)) ∈ val G g := by
    obtain ⟨r', hr', hd', -, -, he⟩ :=
      RandomGuess.exists_realize hs hT.left hT.left.one_mem hv
    have hc {r : ZFSet.{u}} (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r) : apply r γ ∈ C :=
      hCm.mpr ⟨apply_mem_namesOf hγs hr hd, (coord_name hs hγs hr hd hγi).2⟩
    have hrS := (mem_csIterP S hs).mp hr
    have hσK : apply r γ ∈ K := elemSubmodel_apply_mem H.mem H.regular H.elem.2.2 hrK hγK hrS.2.1 hd
    obtain ⟨V, hV, -, hVG⟩ := exists_generic_extending (hb := hs) subset_succ hT.left
      (mem_mono hs subset_succ h0P) ((res_self (hk := hγi) h0P).symm ▸ hT.left.one_mem)
    have hrel : TwinRel S hx F hγi V (stage S hγ).one (apply r γ) (apply r' γ) := by
      refine ⟨G', hVG.symm ▸ hT, hT.right.one_mem, ?_⟩
      rw [← he, ← val_upTo V (hCm.mp (hc hr' hd')).2, hVG]
    obtain ⟨p, hpV, hpE⟩ := ((hEs _ (hCm.mp (hc hr hd)).1 _ (hCm.mp (hc hr' hd')).1).2 V hV).mp hrel
    have hpP := hV.subset hpV
    have hpG := restrict_mem_generic hγi subset_succ hV hpV
    refine (hgv G hT.left _ _).mpr ⟨restrict p γ, hVG ▸ hpG, _, hc hr hd, _, hc hr' hd',
      (hZm hpG.1 (hc hr hd) (hc hr' hd')).mpr ⟨hσK, ?_⟩, rfl, he.symm⟩
    refine ((hEs _ (hCm.mp (hc hr hd)).1 _ (hCm.mp (hc hr' hd')).1).1 _).mpr
      ⟨mem_mono hs subset_succ hpG.1, fun U hU hpU ↦ ?_⟩
    obtain ⟨U', hU', hpU', hUU⟩ := exists_generic_extending (hb := hs) subset_succ
      (upTo_generic hγi subset_succ hU) hpP ⟨hpG.1, hpU⟩
    exact ((((hEs _ (hCm.mp (hc hr hd)).1 _ (hCm.mp (hc hr' hd')).1).1 p).mp hpE).2 U' hU'
      hpU').congr (hCm.mp (hc hr' hd')).2 hUU
  obtain ⟨τ, hτ, hτF, hall⟩ := exists_mixed_good M (stage S hγ) Q hKM hτ₀M
    (Q.B_names _ hτ₀) hgM hgn hqP
    fun G hG hqG ↦ by
      let N := (M.extend _ hG).carrier
      have : TransitiveModel N := (M.extend _ hG).model
      have h1 : aleph1In N ∈ θ := by
        rw [proper_preserves_aleph1 M _ hpr hG]; exact H.large
      obtain ⟨G', hT⟩ := exists_twin hI hx F γ hγi hxγ G hG
      obtain ⟨g', H', hg'⟩ := exists_isoPair H hpowP hP hL hG hT.right hT.carrier.symm
        (fun p hp hpP ↦ hF.iff H hP hL hg hT hqG hp hpP) hqG hg h1
      have hAN : (Q.eval hG).P ∈ genericSubmodel (stage S hγ) K G :=
        (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨A, hAK, hAn, hAv G hG⟩
      have hLN : (Q.eval hG).le ∈ genericSubmodel (stage S hγ) K G :=
        (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨L, hLK, hLn, hLv G hG⟩
      have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M _ Q H.mem H.regular H.omega hpow
        hAM hAn hAi hAm hG H'.regular (H'.left.2.2.1 hAN) (hAv G hG)
      have hτ₀P : val G τ₀ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG hτ₀M Q.Q_P_mem (Q.B_names τ₀ hτ₀) Q.Q_P_name).mpr ⟨q, hqG, hqτ₀⟩
      obtain ⟨hiP, hiL⟩ := hI γ hγ hγx G G' hG hT.right hT.carrier
      obtain ⟨y, hy, hyg, hym⟩ := hQ G hG hqG θ _ _ g' H' hpowQ hAN hLN
        (by rw [← hAv G hG, hg' A hAK hAn, hAv G' hT.right, hAv G hG]; exact hiP.symm)
        (by rw [← hLv G hG, hg' L hLK hLn, hLv G' hT.right, hLv G hG]; exact hiL.symm)
        _ hτ₀P (hτ₀N G hG hqG)
      refine ⟨y, hyg, hy, fun a a' haa haP v _ hvy hva ↦ ?_⟩
      obtain ⟨σ, hσ, hσn, rfl, rfl⟩ := hgr hT haa
      rw [← hg' σ hσ hσn]
      exact hym _ ((mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨σ, hσ, hσn, rfl⟩) haP v hvy hva
  refine ⟨τ, hτ, hτF, ?_, ?_, fun G hG hqG G' hT r hrK hr hd hrG v hvτ hvσ ↦
    (hall G hG hqG).2.2 _ _ (hgc hT hrK hr hd ?_) hvσ.mem_right v hvτ.mem_left hvτ hvσ⟩
  · refine (forcesMem_iff_forall_generic M _ hqP (opairName_mem (stage S hγ).one_mem
      (trans Q.B_mem hτ) hτ₀M) Q.Q_le_mem (isName_opairName (stage S hγ).one_mem_P
        (Q.B_names τ hτ) (Q.B_names τ₀ hτ₀)) Q.Q_le_name).mpr fun G hG hqG ↦ ?_
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    exact (hall G hG hqG).2.1
  · exact twoStep_isNGeneric_of_forced M _ Q H.mem H.regular H.omega hpow H.elem hP hL
      (mem_twoStepP.mpr ⟨hqP, hτ, hτF⟩) hg fun G hG hqG ↦ (hall G hG hqG).1
  · -- The twin contains the restriction, which forces the coordinate into the iterand.
    have hrS := (mem_csIterP S hs).mp hr
    have hrγK : restrict r γ ∈ K := H.restrict_mem hrK hγK
    have hrG' := hF G G' hT hqG _ hrγK hrG
    obtain ⟨hB', hf⟩ := hrS.2.2.2.2 γ hγs hd
    have hiP := (hI γ hγ hγx G G' hG hT.right hT.carrier).1
    change _ ∈ (Q.eval hG).P
    rw [hiP, Q.eval_P hT.right]
    exact (truth_mem hT.right (trans Q.B_mem hB') Q.Q_P_mem (Q.B_names _ hB') Q.Q_P_name).mpr
      ⟨_, hrG', hf⟩

end TopologyByExample.Forcing.Unpredictable
