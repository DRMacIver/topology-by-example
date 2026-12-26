/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Sequence
public import TopologyByExample.Forcing.TightnessModels.FamilyPoset
public import TopologyByExample.Forcing.TightnessModels.LateSlaloms
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.PointKept.Keeps
import TopologyByExample.Forcing.PointKept.OneStep
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.Examples.PFADefs
import all TopologyByExample.Forcing.MeasuredQSet.Keeps

/-!
# The posets for codes keep tests with values and points

The posets which code relations on the differences of a tower are posets of trees for families of
functions which depend on the code. They have the one-step property for the tests with values of the
ground model, and for all points and all sequences of lengths. The code need not belong to the
submodel. But the set of conditions does, and by elementarity it is the set of conditions for
another code in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight ProperIteration
open BoundedQSet (target target_mem)
open CreatureQSet.Params PointKept MeasuredModel MeasuredQSet Filter
open CreatureQSet hiding Avoiding part part_mem
open RandomGuess hiding Table Le

/-! ### Codes in the submodel -/

section Codes

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {θ N C h H : ZFSet.{u}}

/-- The parameters for the family given by a set of indices and a relation. -/
@[expose] noncomputable def ClubData.codeParams (K : ClubData M) (hMV : M ⊆ V)
    (h1 : aleph1In V = aleph1In M) (hC : C ∈ V) (hCI : C ⊆ aleph1In M) (hh : h ∈ V)
    (hav : CreatureQSet.Avoiding V Num.s (clubFamily (aleph1In M) C h K.B K.f K.y)) : Params V :=
  K.params hMV h1 (K.tower.isFamily hMV h1 hC hCI hh) hav

/-- All families given by codes avoid slaloms. -/
@[expose] def ClubData.Avoids (K : ClubData M) (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ C ∈ V, C ⊆ aleph1In M → ∀ h ∈ V,
    CreatureQSet.Avoiding V Num.s (clubFamily (aleph1In M) C h K.B K.f K.y)

/-- All families given by codes avoid slaloms in the models in which functions are localized. -/
theorem ClubData.avoids (K : ClubData M) (hMV : M ⊆ V) (h1 : aleph1In V = aleph1In M)
    (hL : LocalizesIn (widths M) (CreatureQSet.Bound M) M V) : K.Avoids V := by
  intro C hC hCI h hh
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := M) Num.primrec_P
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M) Num.primrec_s
  obtain ⟨s, hs⟩ := exists_width_of_primrec (V := M) Num.primrec_s'
  exact K.tower.avoiding K.slaloms hMV h1 hC hCI hh hL (fun _ hb ↦ hb.pow) bound_P hπ hs grows_s'
    (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) wide_s' hσ fun _ ↦ le_rfl

/-- The parameters are valid. -/
private theorem valid_codeParams (K : ClubData M) (hMV : M ⊆ V) (h1 : aleph1In V = aleph1In M)
    (hC : C ∈ V) (hCI : C ⊆ aleph1In M) (hh : h ∈ V)
    (hav : CreatureQSet.Avoiding V Num.s (clubFamily (aleph1In M) C h K.B K.f K.y)) :
    (K.codeParams hMV h1 hC hCI hh hav).Valid V := by
  refine ⟨rfl, hav.mono fun n ↦ ?_⟩
  rw [← Num.s'_mul]
  exact Nat.le_mul_of_pos_left _ ((Nat.succ_pos n).trans_le (Num.lt_s' n))

/-- The set `E` contains the labels of the family given by a code. -/
private def IsEdges (I C h B f y U E : ZFSet.{u}) : Prop :=
  (∀ z ∈ E, z ∈ ZFSet.prod (ZFSet.prod I ZFSet.omega) ZFSet.omega) ∧
    ∀ q ∈ ZFSet.prod I ZFSet.omega.{u}, ∀ d ∈ ZFSet.omega.{u}, ∀ l ∈ I, ∀ j ∈ ZFSet.omega.{u},
      q = ZFSet.pair l j → (ZFSet.pair q d ∈ E → ∃ a ∈ ZFSet.omega.{u}, Value C h B f y l j a ∧
        ZFSet.pair j (ZFSet.pair d a) ∈ U) ∧ ((∃ a ∈ ZFSet.omega.{u}, Value C h B f y l j a ∧
          ZFSet.pair j (ZFSet.pair d a) ∈ U) → ZFSet.pair q d ∈ E)

private theorem isEdges_iff {I C h B f y U E : ZFSet.{u}} :
    IsEdges I C h B f y U E ↔ E = edges I (clubFamily I C h B f y) U := by
  have key {l j d : ZFSet.{u}} : ZFSet.pair (ZFSet.pair l j) d ∈
      edges I (clubFamily I C h B f y) U ↔ (l ∈ I ∧ j ∈ ZFSet.omega ∧ d ∈ ZFSet.omega) ∧
        ∃ a ∈ ZFSet.omega.{u}, Value C h B f y l j a ∧ ZFSet.pair j (ZFSet.pair d a) ∈ U := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨⟨hl, hj, hd⟩, a, ha, h₁, h₂⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hl, hj⟩, hd⟩, l, hl, j, hj, d, hd, a, ha,
        mem_clubFamily.mpr ⟨hl, hj, ha, h₁⟩, h₂, rfl⟩⟩
    rintro ⟨-, l', hl, j', hj, d', hd, a, ha, h₁, h₂, he⟩
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨⟨hl, hj, hd⟩, a, ha, (mem_clubFamily.mp h₁).2.2.2, h₂⟩
  constructor
  · rintro ⟨h₁, h₂⟩
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨q, hq, d, hd, rfl⟩ := ZFSet.mem_prod.mp (h₁ z hz)
      obtain ⟨l, hl, j, hj, rfl⟩ := ZFSet.mem_prod.mp hq
      exact key.mpr ⟨⟨hl, hj, hd⟩, (h₂ _ hq d hd l hl j hj rfl).1 hz⟩
    · obtain ⟨q, hq, d, hd, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      obtain ⟨l, hl, j, hj, rfl⟩ := ZFSet.mem_prod.mp hq
      exact (h₂ _ hq d hd l hl j hj rfl).2 (key.mp hz).2
  · rintro rfl
    refine ⟨fun z hz ↦ (ZFSet.mem_sep.mp hz).1, ?_⟩
    rintro _ - d hd l hl j hj rfl
    exact ⟨fun h ↦ (key.mp h).2, fun h ↦ key.mpr ⟨⟨hl, hj, hd⟩, h⟩⟩

/-- The set `P` is the set of conditions for the code. -/
private def Gives (K : ClubData M) (P H C h : ZFSet.{u}) : Prop :=
  (∀ z ∈ h, z ∈ triples M) ∧ ∃ E ∈ H, IsEdges (aleph1In M) C h K.B K.f K.y K.U E ∧
    (∀ p ∈ P, (⟨P, H, K.D.full, K.D.β, E, aleph1In M, ZFSet.omega, C⟩ : Env.{u}).Cond p) ∧
      ∀ p ∈ H, (⟨P, H, K.D.full, K.D.β, E, aleph1In M, ZFSet.omega, C⟩ : Env.{u}).Cond p → p ∈ P

/-- The sets used in the formula belong to the submodel. -/
private structure Has (K : ClubData M) (N : ZFSet.{u}) : Prop where
  full : K.D.full ∈ N
  β : K.D.β ∈ N
  U : K.U ∈ N
  B : K.B ∈ N
  f : K.f ∈ N
  y : K.y ∈ N
  I : aleph1In M ∈ N
  lengths : lengths.{u} ∈ N
  extensions : extensions.{u} ∈ N
  code : PointKept.codeSet.{u} ∈ N

private theorem gives_iff (K : ClubData M) (hMV : M ⊆ V) (h1 : aleph1In V = aleph1In M)
    (hC : C ∈ V) (hCI : C ⊆ aleph1In M) (hh : h ∈ V) (hhZ : h ⊆ triples M)
    (hav : CreatureQSet.Avoiding V Num.s (clubFamily (aleph1In M) C h K.B K.f K.y)) {P : ZFSet.{u}}
    (hL : Large V P H) (hI : aleph1In M ∈ H) (hF : K.D.full ∈ H) :
    Gives K P H C h ↔ (K.codeParams hMV h1 hC hCI hh hav).conds V ZFSet.omega C = P := by
  let D := K.codeParams hMV h1 hC hCI hh hav
  have hv : D.Valid V := valid_codeParams K hMV h1 hC hCI hh hav
  have hE : D.E ∈ H := hL.sub D.E_mem (hL.prod (hL.prod hI hL.omega) hL.omega)
    (show edges _ _ _ ⊆ _ from ZFSet.sep_subset)
  have hcond {p : ZFSet.{u}} (hp : p ∈ V) :
      (⟨P, H, K.D.full, K.D.β, D.E, aleph1In M, ZFSet.omega, C⟩ : Env.{u}).Cond p ↔
        D.IsCond ZFSet.omega C p := by
    have := cond_iff (D := D) (T := ZFSet.omega) (Y := C) (H := H) hp fun O hO hs ↦
      hL.sub hO hL.omega hs
    rw [← this]
    unfold PointKept.env
    rw [h1]
    exact Iff.rfl
  have hPV {p : ZFSet.{u}} (hp : p ∈ P) : p ∈ H := hL.trans.mem_trans hp hL.poset
  constructor
  · rintro ⟨-, E, -, hE', h₁, h₂⟩
    obtain rfl : E = D.E := isEdges_iff.mp hE'
    refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
    · obtain ⟨hpV, hp⟩ := (mem_conds_of_valid subset_rfl hv).mp hp
      exact h₂ p (hL.sub hpV hF hp.sub) ((hcond hpV).mpr hp)
    · have hpV := trans hL.mem (hPV hp)
      exact (mem_conds_of_valid subset_rfl hv).mpr ⟨hpV, (hcond hpV).mp (h₁ p hp)⟩
  · rintro rfl
    refine ⟨fun _ h ↦ hhZ h, D.E, hE, isEdges_iff.mpr rfl, fun p hp ↦ ?_, fun p hp hc ↦ ?_⟩
    · obtain ⟨hpV, hp⟩ := (mem_conds_of_valid subset_rfl hv).mp hp
      exact (hcond hpV).mpr hp
    · have hpV := trans hL.mem hp
      exact (mem_conds_of_valid subset_rfl hv).mpr ⟨hpV, (hcond hpV).mp hc⟩

private theorem bdef_gives (K : ClubData M) (hN : ArithModel V θ N) (hK : Has K N) {P : ZFSet.{u}}
    (hP : P ∈ N) (hH : H ∈ N) (hC : C ∈ N) : BDef N fun ρ ↦ Gives K P H C (ρ 0) := by
  have hne := hN.nonempty
  have hω := hN.omega
  have h0 : (∅ : ZFSet.{u}) ∈ N := hN.nat 0
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ := hK
  have hIω := prod_mem_submodel hN.model h7 hω
  have hIωω := prod_mem_submodel hN.model hIω hω
  have hZ := prod_mem_submodel hN.model h7 (prod_mem_submodel hN.model hω hω)
  unfold Gives IsEdges Value Coded Env.Cond Env.BigFrom Env.Snoc Env.Right
  dsimp only
  bdef hne

private theorem bdef_gives' (K : ClubData M) (hN : ArithModel V θ N) (hK : Has K N) {P : ZFSet.{u}}
    (hP : P ∈ N) (hH : H ∈ N) :
    BDef N fun ρ ↦ (∀ z ∈ ρ 0, z ∈ aleph1In M) ∧ ∃ h ∈ H, Gives K P H (ρ 0) h := by
  have hne := hN.nonempty
  have hω := hN.omega
  have h0 : (∅ : ZFSet.{u}) ∈ N := hN.nat 0
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ := hK
  have hIω := prod_mem_submodel hN.model h7 hω
  have hIωω := prod_mem_submodel hN.model hIω hω
  have hZ := prod_mem_submodel hN.model h7 (prod_mem_submodel hN.model hω hω)
  unfold Gives IsEdges Value Coded Env.Cond Env.BigFrom Env.Snoc Env.Right
  dsimp only
  bdef hne

/-- **The set of conditions is given by a code in the submodel.** -/
private theorem exists_code_mem (K : ClubData M) (hN : ArithModel V θ N) (hK : Has K N)
    (hMV : M ⊆ V) (h1 : aleph1In V = aleph1In M) (hav : K.Avoids V) (hC : C ∈ V)
    (hCI : C ⊆ aleph1In M) (hh : h ∈ V) (hhZ : h ⊆ triples M) {P : ZFSet.{u}} (hL : Large V P H)
    (hI : aleph1In M ∈ H) (hF : K.D.full ∈ H) (hP : P ∈ N) (hH : H ∈ N)
    (he : (K.codeParams hMV h1 hC hCI hh (hav C hC hCI h hh)).conds V ZFSet.omega C = P) :
    ∃ C' ∈ N, ∃ h' ∈ N, ∃ (hC' : C' ∈ V) (hCI' : C' ⊆ aleph1In M) (hh' : h' ∈ V),
      (K.codeParams hMV h1 hC' hCI' hh' (hav C' hC' hCI' h' hh')).conds V ZFSet.omega C' = P := by
  have hZH : triples M ∈ H := hL.prod hI (hL.prod hL.omega hL.omega)
  have hZN := prod_mem_submodel hN.model hK.I (prod_mem_submodel hN.model hN.omega hN.omega)
  obtain ⟨C', hC', hCI', h₁, hh₁, hg⟩ := exists_mem_model hN.model hK.I (R := fun C ↦
    (∀ z ∈ C, z ∈ aleph1In M) ∧ ∃ h ∈ H, Gives K P H C h) (bdef_gives' K hN hK hP hH) hC hCI
    ⟨fun _ h ↦ hCI h, h, hL.sub hh hZH hhZ, (gives_iff K hMV h1 hC hCI hh hhZ _ hL hI hF).mpr he⟩
  obtain ⟨h', hh', hg'⟩ := exists_mem_model hN.model hZN (R := fun h ↦ Gives K P H C' h)
    (bdef_gives K hN hK hP hH hC') (trans hL.mem hh₁) (fun _ h ↦ hg.1 _ h) hg
  have hC'V := hN.model.trans hC'
  have hh'V := hN.model.trans hh'
  exact ⟨C', hC', h', hh', hC'V, fun _ h ↦ hCI' _ h, hh'V,
    (gives_iff K hMV h1 hC'V _ hh'V (fun _ h ↦ hg'.1 _ h) _ hL hI hF).mp hg'⟩

end Codes

/-! ### The one-step properties -/

section Steps

variable {M W : CTM.{u}} {U : ZFSet.{u} → Set ℕ} {c g O J : ZFSet.{u}}

/-- The parameter for the one-step properties. -/
private noncomputable def param (K : ClubData M.carrier) (O J : ZFSet.{u}) : ZFSet.{u} :=
  pack [primSet, K.D.full, K.D.β, K.U, K.B, K.f, K.y, aleph1In M.carrier, lengths, extensions,
    PointKept.codeSet, O, J]

private theorem param_mem (K : ClubData M.carrier) (hO : O ∈ M.carrier) (hJ : J ∈ M.carrier) :
    param K O J ∈ M.carrier :=
  pack_mem (by simp [primSet_mem, Params.full_mem, K.D.β_mem, K.U_mem, K.tower.memB, K.tower.memf,
    K.tower.family.mem, aleph1In_mem, lengths_mem, extensions_mem, PointKept.codeSet_mem, hO, hJ])

private theorem has_of_param (K : ClubData M.carrier) {θ N H : ZFSet.{u}}
    (hm : PPointLimit.Model W.carrier θ N) (h : ZFSet.pair (param K O J) H ∈ N) :
    Has K N ∧ H ∈ N ∧ primSet ∈ N ∧ O ∈ N ∧ J ∈ N := by
  obtain ⟨h0, hH⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  have hpk := mem_of_pack_mem hm h0
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hpk
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩ := hpk
  exact ⟨⟨h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩, hH, h1, h12, h13⟩

/-- **The poset for a code is given by parameters in the submodel.** -/
private theorem exists_setting (K : ClubData M.carrier) (hM : IsMeasured M U K.D)
    (hMW : M.carrier ⊆ W.carrier) (h1 : aleph1In W.carrier = aleph1In M.carrier)
    (hav : K.Avoids W.carrier) {κ : ZFSet.{u}} (hκ : κ ∈ W.carrier)
    (hκr : IsRegularCardinalIn W.carrier κ) (hκ1 : aleph1In W.carrier ∈ κ) (hc : c ∈ W.carrier)
    (hg : g ∈ W.carrier) (hpow : powersetIn W.carrier (powersetIn W.carrier
      (K.clubPoset W.carrier hMW hc hg).P) ∈ heredCardLtIn W.carrier κ) {θ N : ZFSet.{u}}
    (hA : ArithModel W.carrier θ N) (hP : (K.clubPoset W.carrier hMW hc hg).P ∈ N)
    (hz : ZFSet.pair (param K O J) (heredCardLtIn W.carrier κ) ∈ N) {l : ℕ → ℕ}
    (hl : Ar (reals N) fun p : ℕ × ℕ ↦ l p.1 = p.2) :
    ∃ (C h : ZFSet.{u}) (hC : C ∈ W.carrier) (hCI : C ⊆ aleph1In M.carrier) (hh : h ∈ W.carrier)
      (hS : Setting (K.codeParams hMW h1 hC hCI hh (hav C hC hCI h hh)) W.carrier ZFSet.omega C
        (heredCardLtIn W.carrier κ) θ N l),
      (K.codeParams hMW h1 hC hCI hh (hav C hC hCI h hh)).poset hS.sub hS.T_mem hS.Y_mem =
        K.clubPoset W.carrier hMW hc hg := by
  have hm := hA.model
  obtain ⟨hK, hHN, -⟩ := has_of_param K hm hz
  have hω := omega_mem (M := W.carrier)
  let C₀ := target (aleph1In M.carrier) c g
  let h₀ := TowerCoding.part (triples M.carrier) (zfNat 1) c g
  have hC₀ : C₀ ∈ W.carrier := target_mem (hMW aleph1In_mem) hc hg
  have hh₀ : h₀ ∈ W.carrier := TowerCoding.part_mem
    (hMW (prod_mem aleph1In_mem (prod_mem omega_mem omega_mem))) (TowerCoding.nat_mem 1) hc hg
  have hCI₀ : C₀ ⊆ aleph1In M.carrier := ZFSet.sep_subset
  have hgood : K.Good W.carrier c g := ⟨h1, hav C₀ hC₀ hCI₀ h₀ hh₀⟩
  let D₀ := K.codeParams hMW h1 hC₀ hCI₀ hh₀ hgood.2
  have hQ₀ : K.clubPoset W.carrier hMW hc hg = D₀.poset subset_rfl hω hC₀ := by
    unfold ClubData.clubPoset
    rw [dite_eq_left hgood]
    rfl
  rw [hQ₀] at hpow hP ⊢
  change powersetIn W.carrier (powersetIn W.carrier (D₀.conds W.carrier ZFSet.omega C₀)) ∈ _ at hpow
  change D₀.conds W.carrier ZFSet.omega C₀ ∈ N at hP
  have hCW : D₀.conds W.carrier ZFSet.omega C₀ ∈ W.carrier := conds_mem subset_rfl hω hC₀
  have hpC := powersetIn_mem hCW
  have htr := heredCardLtIn_isTransitive hκ hκr.1
  have hCH : D₀.conds W.carrier ZFSet.omega C₀ ∈ heredCardLtIn W.carrier κ :=
    htr.mem_trans ((mem_powersetIn hCW).mpr ⟨hCW, fun _ h ↦ h⟩)
      (htr.mem_trans ((mem_powersetIn hpC).mpr ⟨hpC, fun _ h ↦ h⟩) hpow)
  have hL := large_heredCardLtIn hκr hκ
    (hκr.1.1.isTransitive.mem_trans omega_mem_aleph1In hκ1) hCH
  have hI : aleph1In M.carrier ∈ heredCardLtIn W.carrier κ :=
    ordinal_mem_heredCardLtIn hκ hκr.1 (h1 ▸ hκ1)
  have hF : K.D.full ∈ heredCardLtIn W.carrier κ :=
    htr.mem_trans ((mem_conds subset_rfl).mpr ⟨D₀.full_mem, .inl rfl⟩) hCH
  obtain ⟨C, hC, h, hh, hCW', hCI, hhW, he⟩ := exists_code_mem K hA hK hMW h1 hav hC₀ hCI₀ hh₀
    ZFSet.sep_subset hL hI hF hP hHN rfl
  let D := K.codeParams hMW h1 hCW' hCI hhW (hav C hCW' hCI h hhW)
  have hne := hA.nonempty
  have hωN := hA.omega
  obtain ⟨hK1, hK2, hK3, hK4, hK5, hK6, hK7, hK8, hK9, hK10⟩ := hK
  have hωω := prod_mem_submodel hm hωN hωN
  have hIω := prod_mem_submodel hm hK7 hωN
  have hxN : clubFamily (aleph1In M.carrier) C h K.B K.f K.y ∈ N := by
    refine sep_mem_model hm (prod_mem_submodel hm hK7 hωω) ?_
    refine BDef.of_iff (P := fun ρ ↦ ∃ l ∈ aleph1In M.carrier, ∃ j ∈ ZFSet.omega.{u},
      ∃ a ∈ ZFSet.omega.{u}, (∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, q = ZFSet.pair j a ∧
        ρ 0 = ZFSet.pair l q) ∧ Value C h K.B K.f K.y l j a)
          (by unfold Value Coded; bdef hne) fun ρ ↦ ?_
    refine exists_congr fun l ↦ and_congr_right fun hl ↦ exists_congr fun j ↦ and_congr_right
      fun hj ↦ exists_congr fun a ↦ and_congr_right fun ha ↦ and_congr_left fun _ ↦ ?_
    exact ⟨fun ⟨q, _, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩, rfl, h⟩⟩
  have hEN : D.E ∈ N := by
    refine sep_mem_model hm (prod_mem_submodel hm hIω hωN) (R := fun z ↦
      ∃ l ∈ aleph1In M.carrier, ∃ j ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
        ZFSet.pair l (ZFSet.pair j a) ∈ clubFamily (aleph1In M.carrier) C h K.B K.f K.y ∧
          ZFSet.pair j (ZFSet.pair d a) ∈ K.U ∧ z = ZFSet.pair (ZFSet.pair l j) d) ?_
    refine BDef.of_iff (P := fun ρ ↦ ∃ l ∈ aleph1In M.carrier, ∃ j ∈ ZFSet.omega.{u},
      ∃ d ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
        ZFSet.pair l (ZFSet.pair j a) ∈ clubFamily (aleph1In M.carrier) C h K.B K.f K.y ∧
          ZFSet.pair j (ZFSet.pair d a) ∈ K.U ∧ ∃ q ∈ ZFSet.prod (aleph1In M.carrier) ZFSet.omega,
            q = ZFSet.pair l j ∧ ρ 0 = ZFSet.pair q d) (by bdef hne) fun ρ ↦ ?_
    refine exists_congr fun l ↦ and_congr_right fun hl ↦ exists_congr fun j ↦ and_congr_right
      fun hj ↦ exists_congr fun d ↦ and_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right
        fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    exact ⟨fun ⟨q, _, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hl, hj⟩, rfl, h⟩⟩
  have hΩ : aleph1In W.carrier ∈ N := h1 ▸ hK7
  have hP' : D.conds W.carrier ZFSet.omega C ∈ N := he.symm ▸ hP
  have hnar : Narrow K.D.sys.fix := narrow_fix hM
  refine ⟨C, h, hCW', hCI, hhW, ⟨subset_rfl, hω, hCW', hA, valid_codeParams K hMW h1 hCW' hCI hhW _,
    he.symm ▸ hL, ⟨hP', hHN, hK1, hK2, hEN, hΩ, hωN, hC, hωN, hA.nat 0, hK8, hK9, hK10,
      hωω, prod_mem_submodel hm hΩ hωN, prod_mem_submodel hm hP' hHN⟩, hxN, hl,
      hM.labels, hM.thins, hnar⟩, ?_⟩
  unfold CreatureQSet.Params.poset
  congr 1
  rw [he]

/-- **The posets for codes have the one-step property for all points and all sequences of
lengths.** The parameter is a pair of a set in the ground model and a set `H(κ)`. -/
theorem ClubData.exists_points_step (K : ClubData M.carrier) (hM : IsMeasured M U K.D) :
    ∃ z₀ ∈ M.carrier, ∀ (W : CTM.{u}) (hMW : M.carrier ⊆ W.carrier),
      aleph1In W.carrier = aleph1In M.carrier → K.Avoids W.carrier → ∀ κ ∈ W.carrier,
        IsRegularCardinalIn W.carrier κ → aleph1In W.carrier ∈ κ →
          ∀ {c g : ZFSet.{u}} (hc : c ∈ W.carrier) (hg : g ∈ W.carrier),
            powersetIn W.carrier (powersetIn W.carrier (K.clubPoset W.carrier hMW hc hg).P) ∈
              heredCardLtIn W.carrier κ → ∀ (l : ℕ → ℕ) (x : ℕ → Bool),
                {i | x i = true} ∈ reals W.carrier →
                  OneStepR W (pointSystem x) (PointKept.rates l) (K.clubPoset W.carrier hMW hc hg)
                    (ZFSet.pair z₀ (heredCardLtIn W.carrier κ)) := by
  refine ⟨param K ∅ ∅, param_mem K (empty_mem _) (empty_mem _), ?_⟩
  intro W hMW h1 hav κ hκ hκr hκ1 c g hc hg hpow l x hx
  refine oneStepR_points_of_settings hx (fun θ N hm hz ↦ (has_of_param K hm hz).2.2.1)
    fun θ N hA hP hz hR ↦ ?_
  obtain ⟨C, h, _, _, _, hS, he⟩ := exists_setting K hM hMW h1 hav hκ hκr hκ1 hc hg hpow hA hP hz
    (ar_of_rates hA hR)
  exact ⟨_, _, _, _, _, hS, he⟩

/-- **The posets for codes have the one-step property for the tests with values of the ground
model.** The parameter is a pair of a set in the ground model and a set `H(κ)`. -/
theorem ClubData.exists_values_step (K : ClubData M.carrier) (hM : IsMeasured M U K.D)
    (hU : K.Shuns U) :
    ∃ z₀ ∈ M.carrier, ∀ (W : CTM.{u}) (hMW : M.carrier ⊆ W.carrier),
      aleph1In W.carrier = aleph1In M.carrier → K.Avoids W.carrier → ∀ δ ∈ aleph1In M.carrier,
        ∀ κ ∈ W.carrier, IsRegularCardinalIn W.carrier κ → aleph1In W.carrier ∈ κ →
          ∀ {c g : ZFSet.{u}} (hc : c ∈ W.carrier) (hg : g ∈ W.carrier),
            powersetIn W.carrier (powersetIn W.carrier (K.clubPoset W.carrier hMW hc hg).P) ∈
              heredCardLtIn W.carrier κ →
                OneStepR W (baseSystem M.carrier U δ) MeasuredQSet.rates
                  (K.clubPoset W.carrier hMW hc hg)
                    (ZFSet.pair z₀ (heredCardLtIn W.carrier κ)) := by
  obtain ⟨ι, r₀, hb⟩ := hM.base
  obtain ⟨O, hO, J, hJ, hOJ⟩ := exists_mergesR M.carrier
  refine ⟨param K O J, param_mem K hO hJ, ?_⟩
  intro W hMW h1 hav δ hδ κ hκ hκr hκ1 c g hc hg hpow
  refine oneStepR_values_of_settings hb hMW h1 hδ hOJ (fun θ N hm hz ↦ (has_of_param K hm hz).2.2)
    fun θ N hA hP hz ↦ ?_
  have h𝒩 := hA.arithClosed
  obtain ⟨C, h, hC, hCI, hh, hS, he⟩ := exists_setting K hM hMW h1 hav hκ hκr hκ1 hc hg hpow hA hP
    hz (l := id) (by simp only [id]; arith h𝒩)
  refine ⟨_, _, _, _, _, hS, he, fun i ↦ (congrFun (fix_eq hM) i).le, fun α hα hαδ ↦ ?_⟩
  have hα' : α ∈ aleph1In M.carrier := h1 ▸ hα
  filter_upwards [hU C h hCI δ hδ α hα' hαδ] with j hj hm
  exact hj _ hm ((pair_mem_x (D := K.codeParams hMW h1 hC hCI hh (hav C hC hCI h hh)) hα).mpr rfl)

end Steps

end TopologyByExample.Forcing.LevelCoding
