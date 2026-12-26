/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.ProperIteration.AddTop
import TopologyByExample.Forcing.DiamondModels.SamePart
import TopologyByExample.Forcing.FarRelationRows.Components
import TopologyByExample.Forcing.ProperIteration.Coordinate
import TopologyByExample.Forcing.ProperTreeAxiom.TwoStep
import TopologyByExample.Forcing.Iteration.ValuationGraph
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.NoNewReals.Base
import TopologyByExample.Forcing.NoNewReals.Chain

/-!
# Two steps with the isomorphism condition and total properness

Let `P` be a poset with largest condition `∅` and `Q` a name for a poset.

* `twoStep_isPicIn`: if `P` and the values of `Q` satisfy Shelah's isomorphism condition, then so
  does the two-step iteration.
* `twoStep_totallyProper`: if `P` and the values of `Q` are totally proper and the two-step
  iteration is proper, then it is totally proper.

For the second result let `H` be a generic filter containing a generic condition for a countable
elementary submodel `K`. The members of `H` in `K` are countably many. Some member `y` of the second
part of `H` is below the second coordinates of all of them, and some member of the first part of `H`
is below the first coordinates and forces this about a name for `y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset ProperIteration RowHitting NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}

/-! ### The isomorphism condition -/

private theorem image_pair {V : Set ZFSet.{u}} [TransitiveModel V] {θ K₁ K₂ h a b : ZFSet.{u}}
    (H : IsoPair V θ K₁ K₂ h) (ha : a ∈ K₁) (hb : b ∈ K₁) (hab : ZFSet.pair a b ∈ K₁) :
    apply h (ZFSet.pair a b) = ZFSet.pair (apply h a) (apply h b) :=
  (H.transfer (PureDelta0.isPair 0 1 2) (ρ := fun | 0 => a | 1 => b | _ => ZFSet.pair a b)
    (by rintro (_ | _ | _) <;> assumption)).mp rfl

/-- **Two steps with the isomorphism condition.** -/
theorem twoStep_isPicIn (ho : P.one = ∅) (hP : IsPicIn M.carrier P)
    (hQ : ∀ G (hG : IsGeneric P G), IsPicIn (M.extend P hG).carrier (Q.eval hG)) :
    IsPicIn M.carrier (twoStepPoset M P Q) := by
  intro θ K₁ K₂ h H hpow h2 h2L hh2 hh2L x₀ hx₀ hx₀K
  have h2H := H.left.2.2.1 h2
  have h1P {p} (hp : p ∈ P.P) : ZFSet.pair p Q.qOne ∈ twoStepP M P Q := pair_one_mem_twoStepP hp
  -- the first poset
  have hPH : P.P ∈ heredCardLtIn M.carrier θ := by
    refine subset_mem_heredCardLtIn_of_mem H.mem H.regular.1 P.P_mem
      (sUnion_mem_heredCardLtIn H.mem H.regular H.omega
        (sUnion_mem_heredCardLtIn H.mem H.regular H.omega h2H)) fun p hp ↦ ?_
    refine ZFSet.mem_sUnion.mpr ⟨{p}, ZFSet.mem_sUnion.mpr ⟨_, h1P hp, ?_⟩,
      ZFSet.mem_singleton.mpr rfl⟩
    exact ZFSet.mem_pair.mpr (.inl rfl)
  obtain ⟨hPK, hhP⟩ : P.P ∈ K₁ ∧ apply h P.P = P.P := by
    refine IsoPair.fixed H (R := fun ρ ↦ (∀ a ∈ ρ 0, ∃ x b, ZFSet.pair x b ∈ ρ 1 ∧ a = x) ∧
      ∀ x b, ZFSet.pair x b ∈ ρ 1 → x ∈ ρ 0) ((PureDelta0.ball 0 (PureDelta0.bex_pair_mem 2
        (PureDelta0.eq 2 1))).and (PureDelta0.ball_pair_mem 1 (PureDelta0.mem 1 2))) h2 hh2 hPH
      ⟨fun a ha ↦ ⟨a, _, h1P ha, rfl⟩, fun x b hx ↦ (mem_twoStepP.mp hx).1⟩ fun y hy ↦ ?_
    ext a
    constructor
    · intro ha
      obtain ⟨x, b, hx, rfl⟩ := hy.1 a ha
      exact (mem_twoStepP.mp hx).1
    · exact fun ha ↦ hy.2 _ _ (h1P ha)
  have hl {p' τ' p τ} (hx : ZFSet.pair (ZFSet.pair p' τ') (ZFSet.pair p τ) ∈ twoStepLe M P Q) :
      ZFSet.pair p' p ∈ P.le := (twoStepPoset_le_iff.mp hx).2.2.1
  have hl' {p' p} (hx : ZFSet.pair p' p ∈ P.le) :
      ZFSet.pair (ZFSet.pair p' Q.qOne) (ZFSet.pair p Q.qOne) ∈ twoStepLe M P Q := by
    have := (twoStepFstEmbedding M P Q).mono _ (ForcingPoset.Le.mem_left hx) _
      (ForcingPoset.Le.mem_right hx) hx
    rwa [twoStepFstEmbedding_apply (ForcingPoset.Le.mem_left hx),
      twoStepFstEmbedding_apply (ForcingPoset.Le.mem_right hx)] at this
  obtain ⟨hLK, hhL⟩ : P.le ∈ K₁ ∧ apply h P.le = P.le := by
    refine IsoPair.fixed H (R := fun ρ ↦ (∀ z ∈ ρ 0, ∃ x y, ZFSet.pair x y ∈ ρ 1 ∧
        ∃ a b, x = ZFSet.pair a b ∧ ∃ c d, y = ZFSet.pair c d ∧ z = ZFSet.pair a c) ∧
      ∀ x y, ZFSet.pair x y ∈ ρ 1 → ∀ a b, x = ZFSet.pair a b → ∀ c d, y = ZFSet.pair c d →
        ZFSet.pair a c ∈ ρ 0) ((PureDelta0.ball 0 (PureDelta0.bex_pair_mem 2
          (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2 (PureDelta0.isPair 3 1 6))))).and
            (PureDelta0.ball_pair_mem 1 (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
              (PureDelta0.pair_mem 3 1 6))))) h2L hh2L
      (subset_mem_heredCardLtIn_of_mem H.mem H.regular.1 P.le_mem
        (prod_mem_heredCardLtIn H.mem H.regular H.omega hPH hPH) P.le_subset) ⟨fun z hz ↦ ?_,
          fun x y hxy a b hx c d hy ↦ ?_⟩ fun y hy ↦ ?_
    · obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hz)
      exact ⟨_, _, hl' hz, _, _, rfl, _, _, rfl, rfl⟩
    · subst hx hy
      exact hl hxy
    · ext z
      constructor
      · intro hz
        obtain ⟨_, _, hxy, a, b, rfl, c, d, rfl, rfl⟩ := hy.1 z hz
        exact hl hxy
      · intro hz
        obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hz)
        exact hy.2 _ _ (hl' hz) _ _ rfl _ _ rfl
  -- the condition
  obtain ⟨p₀, τ₀, rfl⟩ : ∃ p₀ τ₀, x₀ = ZFSet.pair p₀ τ₀ :=
    let ⟨p, _, τ, _, h⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset (show x₀ ∈ twoStepP M P Q from hx₀))
    ⟨p, τ, h⟩
  obtain ⟨hp₀, hτ₀, hpτ₀⟩ := mem_twoStepP.mp hx₀
  obtain ⟨hp₀K, hτ₀K⟩ := elemSubmodel_pair_proj_mem H.mem H.regular H.left.2.2 hx₀K
  obtain ⟨q, hq, hqg, hqm⟩ := hP θ K₁ K₂ h H (twoStep_powerset_P_mem_heredCardLtIn M P Q H.mem
    H.regular H.omega hPH hpow) hPK hLK hhP hhL p₀ hp₀ hp₀K
  have hqτ₀ := hpτ₀.mono hq
  obtain ⟨τ, hτ, hτF, hle, hgen, hmv⟩ := exists_coord M P Q H ho hpow hPK hLK hhP hhL h2 h2L hh2
    hh2L hP.proper hqg hqm hτ₀ (fun G hG _ ↦ (mem_genericSubmodel_iff P hG.one_mem).mpr
      ⟨τ₀, hτ₀K, Q.B_names _ hτ₀, rfl⟩) hqτ₀ fun G hG _ g' H' _ ↦ hQ G hG θ _ _ g' H'
  refine ⟨ZFSet.pair q τ, twoStepPoset_le_iff.mpr ⟨mem_twoStepP.mpr ⟨hq.mem_left, hτ, hτF⟩, hx₀,
    hq, hle⟩, hgen, fun a haK ha v hv hva ↦ ?_⟩
  obtain ⟨a, -, σ, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
    (show a ∈ twoStepP M P Q from ha))
  obtain ⟨v, -, ν, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
    (show v ∈ twoStepP M P Q from hv.mem_left))
  obtain ⟨haP, hσ, haσ⟩ := mem_twoStepP.mp ha
  obtain ⟨haK', hσK⟩ := elemSubmodel_pair_proj_mem H.mem H.regular H.left.2.2 haK
  have himg : apply h (ZFSet.pair a σ) ∈ twoStepP M P Q := by
    have := (H.transfer (PureDelta0.mem 0 1) (ρ := fun | 0 => ZFSet.pair a σ | _ => twoStepP M P Q)
      (by rintro (_ | _) <;> assumption)).mp ha
    exact (show apply h (twoStepP M P Q) = twoStepP M P Q from hh2) ▸ this
  rw [image_pair H haK' hσK haK] at himg ⊢
  obtain ⟨-, hσ', -⟩ := mem_twoStepP.mp himg
  obtain ⟨hvP, -, hvq, hvτ⟩ := twoStepPoset_le_iff.mp hv
  obtain ⟨-, -, hva₁, hvσ⟩ := twoStepPoset_le_iff.mp hva
  obtain ⟨hv₁, hν, -⟩ := mem_twoStepP.mp hvP
  refine twoStepPoset_le_iff.mpr ⟨hvP, himg, hqm a haK' haP v hvq hva₁, ?_⟩
  have hBM {τ} (h : τ ∈ Q.B) := trans Q.B_mem h
  have hval {τ₁ τ₂ G} (h₁ : τ₁ ∈ Q.B) (h₂ : τ₂ ∈ Q.B) (hG : IsGeneric P G) (hvG : v ∈ G)
      (hf : ForcesMem P v (opairName P.one τ₁ τ₂) Q.qLe) :
      (Q.eval hG).Le (val G τ₁) (val G τ₂) := by
    change ZFSet.pair _ _ ∈ (Q.eval hG).le
    rw [Q.eval_le hG, ← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (hBM h₁) (hBM h₂)) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names _ h₁) (Q.B_names _ h₂)) Q.Q_le_name).mpr ⟨v, hvG, hf⟩
  refine (forcesMem_iff_forall_generic M P hv₁ (opairName_mem P.one_mem (hBM hν) (hBM hσ'))
    Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names _ hν) (Q.B_names _ hσ'))
      Q.Q_le_name).mpr fun G hG hvG ↦ ?_
  rw [val_opairName hG.one_mem, ← Q.eval_le hG]
  have hvσ' := hval hν hσ hG hvG hvσ
  exact hmv G hG (hG.upward hvG hq.mem_left hvq) σ hσK (Q.B_names _ hσ) hvσ'.mem_right _
    (hval hν hτ hG hvG hvτ) hvσ'

/-! ### Total properness -/

/-- A generic filter contains a condition settling a given table. -/
private theorem exists_settling {V : Set ZFSet.{u}} [TransitiveModel V] {S : ForcingPoset V}
    (hS : TotallyProper V S) {D : ZFSet.{u}} (hD : D ∈ V) {G : Set ZFSet.{u}}
    (hG : IsGeneric S G) : ∃ y ∈ G, RowHitting.Settles S D y := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hd : Definable1 V (RowHitting.Settles S D) := by
    have h1 := S.P_mem
    have h2 := S.le_mem
    unfold RowHitting.Settles ForcingPoset.Le
    zfdef
  obtain ⟨y, hy, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun p hp _ ↦ by
    obtain ⟨r, hr, h⟩ := hS.exists_settles hD hp
    exact ⟨r, hr.mem_left, hr, h⟩
  exact ⟨y, hy, h⟩

/-- **Total properness of two steps.** -/
theorem twoStep_totallyProper (hP : TotallyProper M.carrier P)
    (hQ : ∀ G (hG : IsGeneric P G), TotallyProper (M.extend P hG).carrier (Q.eval hG))
    (hT : IsProperIn M.carrier (twoStepPoset M P Q)) :
    TotallyProper M.carrier (twoStepPoset M P Q) := by
  intro θ hθ hr h1 hpow K hK hPK hLK x₀ hx₀ hx₀K
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨s, hs, hsx, hgen⟩ := hT θ hθ hr h1 hpow K hK hPK hLK x₀ hx₀ hx₀K
  obtain ⟨H, hH, hsH⟩ := exists_generic M _ hs
  obtain ⟨hG, hG₂⟩ := twoStep_generic_split M P Q hH
  -- the conditions of the submodel
  let X := insert s (K ∩ twoStepP M P Q)
  have hTM := twoStepP_mem M P Q
  have hsM := trans hTM hs
  have hKM := inter_mem hK.1 hTM
  have hX : X ∈ M.carrier := insert_mem hsM hKM
  have hXc : IsCountableIn M.carrier X := isCountableIn_insert hsM hKM
    (isCountableIn_of_subset hKM hK.1 (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hK.2.1)
  have hXT {x} (hx : x ∈ X) : x ∈ twoStepP M P Q := by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hs, (ZFSet.mem_inter.mp hx).2]
  obtain ⟨f, hf, hfX⟩ := hasSurjectionIn_of_hasInjectionIn hX hω (ZFSet.mem_insert s _) hXc
  have hfF := isFunction_of_isFunc hfX.1
  -- a condition of the second poset
  let N := M.extend P hG
  have hsub : M.carrier ⊆ N.carrier := subset_genericExtension _ hG.one_mem
  have hfN := hsub hf
  have hgN : genericSet P (fstFilter P Q H) ∈ N.carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  obtain ⟨E, hE, hEv⟩ := CSIter.valuation_graph (M := N.carrier) hgN
    (fun p ↦ mem_genericSet hG.subset) (hsub Q.B_mem)
  have hA := (Q.eval hG).P_mem
  have hL := (Q.eval hG).le_mem
  let D₂ := ZFSet.pairSep (fun v i ↦ ∃ y ∈ (Q.eval hG).P, ZFSet.pair (snd (apply f i)) y ∈ E ∧
    ZFSet.pair v y ∈ (Q.eval hG).le) (Q.eval hG).P ZFSet.omega
  have hD₂ : D₂ ∈ N.carrier := by
    refine pairSep_mem ?_ hA omega_mem
    exact .bex' (.const hA) (.and
      (.mem' (.pair (defTerm_snd (defTerm_apply hfN (.var 2))) (.var 0)) (.const hE))
      (.mem' (.pair (.var 1) (.var 0)) (.const hL)))
  obtain ⟨y, hy, hyD⟩ := exists_settling (hQ _ hG) hD₂ hG₂
  obtain ⟨r₀, hr₀, τ, hr₀τ, rfl⟩ := hy
  obtain ⟨hr₀P, hτ, hr₀F⟩ := mem_twoStepP.mp (hH.subset hr₀τ)
  have hyG : val (fstFilter P Q H) τ ∈ sndFilter P Q H := ⟨r₀, hr₀, τ, hr₀τ, rfl⟩
  have hBM {τ} (h : τ ∈ Q.B) := trans Q.B_mem h
  -- a condition of the first poset
  let D₁ := ZFSet.pairSep (fun b i ↦ ZFSet.pair b r₀ ∈ P.le ∧
    ZFSet.pair b (fst (apply f i)) ∈ P.le ∧ ∃ o ∈ M.carrier,
      o = opairName P.one τ (snd (apply f i)) ∧ ForcesMem P b o Q.qLe) P.P ZFSet.omega
  have hD₁ : D₁ ∈ M.carrier := by
    refine pairSep_mem ?_ P.P_mem hω
    exact .and (.mem' (.pair (.var 0) (.const (trans P.P_mem hr₀P))) (.const P.le_mem)) (.and
      (.mem' (.pair (.var 0) (defTerm_fst (defTerm_apply hf (.var 1)))) (.const P.le_mem))
      (.ex' (.and ((definable3_opairName (M := M.carrier) P.one_mem).app (.const (hBM hτ))
        (defTerm_snd (defTerm_apply hf (.var 2))) (.var 0))
        ((definable3_forcesMem P).app (.var 1) (.var 0) (.const Q.Q_le_mem)))))
  obtain ⟨r, hrG, hrD⟩ := exists_settling hP hD₁ hG
  have hmain {x} (hx : x ∈ X) (hxH : x ∈ H) : P.Le r r₀ ∧ ∃ a σ, x = ZFSet.pair a σ ∧
      P.Le r a ∧ ForcesMem P r (opairName P.one τ σ) Q.qLe := by
    obtain ⟨i, hi, hix⟩ := hfX.2 x hx
    have hix := apply_eq_of_mem hfF hix
    obtain ⟨a, -, σ, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset (hXT hx))
    obtain ⟨haP, hσ, -⟩ := mem_twoStepP.mp (hXT hx)
    obtain ⟨haG, hσG⟩ := (pair_mem_twoStep_filter_iff hH (hXT hx)).mp hxH
    have hyσ : (Q.eval hG).Le (val (fstFilter P Q H) τ) (val (fstFilter P Q H) σ) := by
      obtain ⟨v, hv, hvy, hvσ⟩ := hG₂.directed hyG hσG
      rcases hyD i hi with ⟨c, -, hyc, hc⟩ | hn
      · obtain ⟨-, -, y', -, hy', hcy⟩ := pair_mem_pairSep.mp hc
        rw [hix, snd_pair] at hy'
        obtain rfl := (hEv σ hσ y').mp hy'
        exact hyc.trans hcy
      · refine (hn v (hG₂.subset hv) hvy (pair_mem_pairSep.mpr ⟨hvy.mem_left, hi, _, hvσ.mem_right,
          ?_, hvσ⟩)).elim
        rw [hix, snd_pair]
        exact (hEv σ hσ _).mpr rfl
    obtain ⟨b, hb, hbF⟩ := (truth_mem hG (opairName_mem P.one_mem (hBM hτ) (hBM hσ)) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names _ hτ) (Q.B_names _ hσ)) Q.Q_le_name).mp (by
        rw [val_opairName hG.one_mem, ← Q.eval_le hG]
        exact hyσ)
    obtain ⟨e, he, her, hea⟩ := hG.directed hrG haG
    obtain ⟨e', he', he'e, he'b⟩ := hG.directed he hb
    obtain ⟨d, hd, hde, hd₀⟩ := hG.directed he' hr₀
    have hdi : ZFSet.pair d i ∈ D₁ := by
      refine pair_mem_pairSep.mpr ⟨hG.subset hd, hi, hd₀, ?_, _, ?_, rfl, ?_⟩
      · rw [hix, fst_pair]
        exact (hde.trans he'e).trans hea
      · rw [hix, snd_pair]
        exact opairName_mem P.one_mem (hBM hτ) (hBM hσ)
      · rw [hix, snd_pair]
        exact hbF.mono (hde.trans he'b)
    rcases hrD i hi with ⟨c, -, hrc, hc⟩ | hn
    · obtain ⟨-, -, hc₀, hca, _, -, rfl, hcF⟩ := pair_mem_pairSep.mp hc
      rw [hix] at hca hcF
      rw [fst_pair] at hca
      rw [snd_pair] at hcF
      exact ⟨hrc.trans hc₀, a, σ, rfl, hrc.trans hca, hcF.mono hrc⟩
    · exact (hn d (hG.subset hd) ((hde.trans he'e).trans her) hdi).elim
  have hrr := (hmain (ZFSet.mem_insert s _) hsH).1
  have hS : ZFSet.pair r τ ∈ twoStepP M P Q :=
    mem_twoStepP.mpr ⟨hG.subset hrG, hτ, hr₀F.mono hrr⟩
  have hle {x} (hx : x ∈ X) (hxH : x ∈ H) : (twoStepPoset M P Q).Le (ZFSet.pair r τ) x := by
    obtain ⟨-, a, σ, rfl, h1, h2⟩ := hmain hx hxH
    exact twoStepPoset_le_iff.mpr ⟨hS, hXT hx, h1, h2⟩
  refine ⟨_, (hle (ZFSet.mem_insert s _) hsH).trans hsx, fun D hD hDT hd ↦ ?_⟩
  obtain ⟨d, hdH, hdD⟩ := LaverHitting.generic_meets hH hsH
    (inter_mem (trans (heredCardLtIn_mem hθ) (hK.2.2.1 hD)) hK.1)
    (fun x hx ↦ hDT (ZFSet.mem_inter.mp hx).1) (hgen.2 D hD hDT hd)
  obtain ⟨hdD, hdK⟩ := ZFSet.mem_inter.mp hdD
  exact ⟨d, hdD, hdK, hle (ZFSet.mem_insert_of_mem _ (ZFSet.mem_inter.mpr ⟨hdK, hDT hdD⟩)) hdH⟩

end TopologyByExample.Forcing.FarRelationRows.Joint
