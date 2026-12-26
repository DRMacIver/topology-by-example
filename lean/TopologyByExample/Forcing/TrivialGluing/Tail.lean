/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingTrees.Catching
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
public import TopologyByExample.Forcing.Unpredictable.Twin
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.Unpredictable.Relation
import TopologyByExample.Forcing.Unpredictable.Values
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Names

/-!
# Candidates from the real added by one iterand

Let `ξ` be a stage of a countable support iteration of proper posets which preserve the rows used
for escaping pairs. Let `W` be the model of the stage `ξ`, and let the iterand at `ξ` add a real `x`
which catches the partial functions copying it. Suppose that a condition `p` of a later stage forces
the following for a family of one-to-one partial functions `X` in `W`: on the range of `X`, the set
named by `y` is almost equal to the image of `x` under `X`, and on the domain of `X`, the set named
by `z` is almost equal to the preimage of `x`. Then countably many one-to-one partial functions,
forming a sequence in `W`, almost contain all members of the family.

First we take a countable elementary submodel `N` containing `p` and the names, and a condition `c`
of the iterand which forces that the filter of the stage `ξ + 1` contains an `N`-generic condition.
One name over the iterand gives all sets of numbers in the extension of `N`. The candidates belong
to this name and to `c`. If a member `X` of the family is not contained in one of them, then we
choose a generic filter of the iterand which contains `c` and depends on `X`. If the pair of the
range of `X` and of the image of `x` escaped the extension of `N`, then it would escape the
extension of `N` by a later generic filter containing `p`, but there `y` names a set which agrees
with the image up to a finite set. So the pairs for `y` and `z` do not escape, against the choice of
the filter.

* `not_escapes`: the pair of the range and of the image does not escape.
* `exists_candidates_of_tail`: the candidates.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.PPointLimit Forcing.Unpredictable
open Forcing.TrivialInPowerRows Forcing.RowHitting OpenProblems.Solutions.OcaTrivial
open Forcing.LaverHitting.Successor (stage)

variable {M : CTM.{u}} {κ ξ α β θ N p q y z x : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hα : α ∈ insert κ κ} {G J K : Set ZFSet.{u}}

/-- Let `y` be a name in the countable elementary submodel `N`. If all generic filters of the later
stage which contain `p` and extend `J` give a value of `y` which is equal to `B` on `A` up to a
finite set, then the pair of `A` and `B` does not escape the extension of `N` by `J`. -/
theorem not_escapes (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    {c₀ c₁ : ZFSet.{u}} (hc : HasDigits N c₀ c₁) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S hα).P ∈ heredCardLtIn M.carrier θ)
    (hPN : (P S hα).P ∈ N) (hLN : (P S hα).le ∈ N) (hβα : β ⊆ α) (hβN : β ∈ N)
    (hJ : IsGeneric (P S hβ) J) (hqJ : q ∈ J) (hq : IsNGenericIn M.carrier (P S hβ) N q)
    (hpN : p ∈ N) (hp : p ∈ (P S hα).P) (hpJ : restrict p β ∈ J)
    (hyN : y ∈ N) (hyn : IsName (P S hα).P y) {A B : Set ℕ}
    (hA : Real (M.extend _ hJ).carrier A) (hB : Real (M.extend _ hJ).carrier B)
    (h : ∀ H, IsGeneric (P S hα) H → p ∈ H → Unpredictable.upTo S hβ H = J →
      {j ∈ A | ¬(j ∈ rd ℕ (val H y) ↔ j ∈ B)}.Finite) :
    ¬ Escapes (genericSubmodel (P S hβ) N J) (st A) (st B) := by
  intro hesc
  obtain ⟨H, hH, hpH, hHJ, ⟨r, hr, hrN⟩, he⟩ := exists_generic_escapes hproper hlim hrow hc hm hpow
    hPN hLN hβα hβN hJ hqJ hq hA (st_subset A) hB hesc hpN hp hpJ
  obtain ⟨b, hb⟩ := (h H hH hpH hHJ).bddAbove
  -- the extension of the submodel is an elementary submodel
  have hθ : θ ∈ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem hm.mem
  have hreg := isRegularCardinalIn_of_mem_heredCardLtIn M _ hm.mem hm.regular hm.omega
    (hm.elem.2.2.1 hPN) hH
  have hel := elemSubmodel_generic_extension M _ hm.mem hm.regular hm.omega hpow hm.elem hPN hLN hrN
    hH hr
  have hyH : val H y ∈ genericSubmodel (P S hα) N H :=
    (mem_genericSubmodel_iff _ hH.one_mem).mpr ⟨y, hyN, hyn, rfl⟩
  have hωH := elemSubmodel_omega_mem hθ hreg hm.omega hel.2.2 ⟨_, hyH⟩
  have hnH (n : ℕ) : zfNat.{u} n ∈ genericSubmodel (P S hα) N H :=
    elemSubmodel_omega_subset hθ hreg hm.omega hel.2.2 ⟨_, hyH⟩ (zfNat_mem_omega n)
  have hs : ∃ s ∈ genericSubmodel (P S hα) N H, ∀ w, w ∈ s ↔ ∃ n ∈ B ∩ Iic b, w = zfNat n := by
    induction B ∩ Iic b, (finite_Iic b).inter_of_right B using Set.Finite.induction_on with
    | empty => exact ⟨∅, elemSubmodel_empty_mem hθ hreg hm.omega hel.2.2 ⟨_, hyH⟩, fun w ↦ by simp⟩
    | @insert a _ _ _ ih =>
      obtain ⟨s, hs, hsm⟩ := ih
      exact ⟨_, elemSubmodel_insert_mem hθ hreg hm.omega hel.2.2 (hnH a) hs, fun w ↦ by
        rw [ZFSet.mem_insert_iff, hsm]; simp⟩
  obtain ⟨s, hs, hsm⟩ := hs
  -- the set named by `y`, corrected up to the bound
  have hd : ZFSet.sep (fun n ↦ (zfNat b ∈ n ∧ n ∈ val H y) ∨ n ∈ s) ZFSet.omega ∈
      genericSubmodel (P S hα) N H :=
    elemSubmodel_sep_mem_of_pureDelta0 hθ hreg hm.omega hel hωH
      (((PureDelta0.mem 1 0).and (.mem 0 2)).or (.mem 0 3)) [zfNat b, val H y, s]
        (by simp [hnH, hyH, hs]) fun _ _ ↦ Iff.rfl
  obtain ⟨j, hj, hjd⟩ := he _ hωH _ hd (fun _ h ↦ h) ZFSet.sep_subset
  obtain ⟨n, hn, rfl⟩ := mem_st.mp hj
  refine hjd (en_mem_omega n) ?_
  have hns : en n ∈ s ↔ n ∈ B ∧ n ≤ b := by
    rw [hsm]
    exact ⟨fun ⟨k, hk, h⟩ ↦ (zfNat_injective h : n = k) ▸ hk, fun h ↦ ⟨n, h, rfl⟩⟩
  rw [ZFSet.mem_sep, and_iff_right (en_mem_omega n), en_mem_st, hns]
  have hbn : zfNat b ∈ en.{u} n ↔ b < n := zfNat_mem_iff
  rw [hbn]
  by_cases h3 : b < n
  · have h4 : n ∈ rd ℕ (val H y) ↔ n ∈ B := by
      by_contra h4
      exact (hb ⟨hn, h4⟩).not_gt h3
    have h5 : en n ∈ val H y ↔ n ∈ B := h4
    rw [h5]
    exact ⟨fun h ↦ h.elim (·.2) (·.1), fun h ↦ .inl ⟨h3, h⟩⟩
  · exact ⟨fun h ↦ h.elim (fun h ↦ (h3 h.1).elim) (·.1), fun h ↦ .inr ⟨h, not_lt.mp h3⟩⟩

variable {hξ : ξ ∈ κ}

/-- **Candidates from the real added at one stage.** Let `W` be the model of the stage `ξ`, and let
the iterand at `ξ` add a real, named by `x`, which catches the partial functions copying it. Let
`F` be a family of one-to-one partial functions in `W`, let `G` be a generic filter for a later
stage which extends the filter `K` of the stage `ξ`, and let `p ∈ G`. Suppose that, for all generic
filters which contain `p` and extend `K` and for all `X` in the family, the set named by `y` agrees
on the range of `X` with the image of the real up to a finite set, and the set named by `z` agrees
on the domain of `X` with the preimage of the real. Then there is a sequence in `W` of one-to-one
partial functions such that each member of the family is contained in one of them up to a finite
set. -/
theorem exists_candidates_of_tail (hproper : CSIterAllProper M S)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hξα : insert ξ ξ ⊆ α) (hK : IsGeneric (stage S hξ) K)
    (hS : Catches ((csIterStageQ M S hξ).eval hK) x)
    (hG : IsGeneric (P S hα) G) (hGK : Unpredictable.upTo S (ZFSet.mem_insert_of_mem κ hξ) G = K)
    (hp : p ∈ G) (hy : y ∈ M.carrier) (hyn : IsName (P S hα).P y)
    (hz : z ∈ M.carrier) (hzn : IsName (P S hα).P z) {F : Set (Set (ℕ × ℕ))}
    (hF : ∀ X ∈ F, Real (M.extend _ hK).carrier X ∧ PartialInj X)
    (hforce : ∀ H, IsGeneric (P S hα) H → p ∈ H →
      Unpredictable.upTo S (ZFSet.mem_insert_of_mem κ hξ) H = K → ∀ X ∈ F,
        {q ∈ X | ¬(q.2 ∈ rd ℕ (val H y) ↔ q.1 ∈ rd ℕ (val (Unpredictable.coord H ξ) x))}.Finite ∧
        {q ∈ X | ¬(q.1 ∈ rd ℕ (val H z) ↔ q.2 ∈ rd ℕ (val (Unpredictable.coord H ξ) x))}.Finite) :
    ∃ h : ℕ → Set (ℕ × ℕ), Real (M.extend _ hK).carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} ∧
      (∀ k, PartialInj (h k)) ∧ ∀ X ∈ F, ∃ k, (X \ h k).Finite := by
  have := M.model
  have := (M.extend _ hK).model
  have hξi := ZFSet.mem_insert_of_mem κ hξ
  have hs : insert ξ ξ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (hlim ξ hξ)
  have hξs : ξ ⊆ insert ξ ξ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  let W := M.extend _ hK
  let Q := (csIterStageQ M S hξ).eval hK
  have hxJ {J : Set ZFSet.{u}} (hJ : IsGeneric (P S hs) J) (hJK : Unpredictable.upTo S hξi J = K) :
      val (Unpredictable.coord J ξ) x ∈ (M.extend _ hJ).carrier := by
    subst hJK
    have h1 : (M.extend _ hJ).carrier =
      ((M.extend _ hK).extend _ (coord_generic hξ hJ)).carrier := carrier_succ hξ hJ
    rw [h1]
    exact ⟨x, hS.name_mem, hS.isName, rfl⟩
  -- the restriction of the condition to the next stage
  let r₁ := restrict p (insert ξ ξ)
  have hJ₀ := upTo_generic hs hξα hG
  have hr₁J : r₁ ∈ Unpredictable.upTo S hs G := restrict_mem_generic hs hξα hG hp
  have hr₁ : r₁ ∈ (P S hs).P := hJ₀.subset hr₁J
  have hr₁K : restrict r₁ ξ ∈ K := by
    rw [← hGK, ← upTo_upTo (hc := hξi) (hb := hs) (G := G) hξs]
    exact restrict_mem_generic hξi hξs hJ₀ hr₁J
  -- a countable elementary submodel
  obtain ⟨c₀, hc₀, c₁, hc₁, hcd⟩ := exists_digits M.carrier
  have hPα := (P S hα).P_mem
  obtain ⟨θ, N, hm, hxs, -, q, hq, hqN⟩ := MeasuredModel.exists_model_generic
    (csIter_isProper_of_shelahIH S hξi (csIter_shelah_extension S hproper hξi)) hK
    (xs := [c₀, c₁, constTable (c₀ ∪ c₁), (P S hα).P, (P S hα).le, powersetIn M.carrier (P S hα).P,
      insert ξ ξ, ξ, p, y, z, r₁]) fun w hw ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        exacts [hc₀, hc₁, prod_mem (singleton_mem (empty_mem _)) (union_mem hc₀ hc₁), hPα,
          (P S hα).le_mem, powersetIn_mem hPα, csIter_mem_M S hs, csIter_mem_M S hξi,
          trans hPα (hG.subset hp), hy, hz, trans (P S hs).P_mem hr₁]
  have hcN : HasDigits N c₀ c₁ :=
    ⟨hcd, (hxs _ (by simp)).1, (hxs _ (by simp)).1, (hxs _ (by simp)).1⟩
  have hPN : (P S hα).P ∈ N := (hxs _ (by simp)).1
  have hLN : (P S hα).le ∈ N := (hxs _ (by simp)).1
  have hpow : powersetIn M.carrier (P S hα).P ∈ heredCardLtIn M.carrier θ := (hxs _ (by simp)).2
  have hsN : insert ξ ξ ∈ N := (hxs _ (by simp)).1
  obtain ⟨hPs, hLs, hpows⟩ :=
    csIter_reflect_stage S hm.mem hm.regular hα hpow hm.elem hPN hLN hs hξα hsN
  -- a master condition for the next stage
  obtain ⟨e, he, heq, heN, hem⟩ := exists_master (hk := hξi) hproper hm hpows hPs hLs hξs
    (hxs ξ (by simp)).1 hqN hr₁ (hxs r₁ (by simp)).1
  obtain ⟨u, hu, huq, hur⟩ := hK.directed hq hr₁K
  obtain ⟨v, hve, hvu⟩ := (RandomGuess.proj_stage S hξi hs hξs).glue he
    (show (stage S hξ).Le u (restrict e ξ) from heq.symm ▸ huq)
  have hvK : restrict v ξ ∈ K := hvu.symm ▸ hu
  have hvr : (P S hs).Le v r₁ := hem v hve.mem_left hve (by
    have h1 := csIter_le_restrict_self S hξi hs hξs hve.mem_left
    exact h1.trans (lift_le hs hξs (hvu.symm ▸ hur)))
  -- the condition of the iterand
  obtain ⟨f₀, hf₀, hfv⟩ : ∃ f₀ ∈ Q.P, ξ ∈ dom v → val K (apply v ξ) = f₀ := by
    by_cases hd : ξ ∈ dom v
    · exact ⟨_, (eval_le (.refl hve.mem_left) (ZFSet.mem_insert ξ ξ) hd hK hvK).2.mem_left,
        fun _ ↦ rfl⟩
    · exact ⟨_, Q.one_mem_P, fun h ↦ (hd h).elim⟩
  -- a name for the sequence of the sets of numbers in the extension of the submodel
  obtain ⟨T, hT, hTv⟩ := exists_nameRel hs hK hm.elem.1 hm.elem.2.1
  obtain ⟨E, hE, hEn, hEv⟩ := Unpredictable.exists_set_name Q (W := ZFSet.omega)
    (Z := ZFSet.pairSep (fun n r ↦ T (de (ℕ × ℕ) n).1 (de (ℕ × ℕ) n).2 r) ZFSet.omega Q.P)
    omega_mem (pairSep_mem (by
      have hq : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
      exact hT.subst hq.fst hq.snd 1) omega_mem Q.P_mem) fun w hw ↦ by
        obtain ⟨l, hl, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
        exact ZFSet.pair_mem_prod.mpr ⟨hl, hc⟩
  have hEr {H : Set ZFSet.{u}} (hH : IsGeneric Q H) (k j : ℕ) :
      (k, j) ∈ rd (ℕ × ℕ) (val H E) ↔ ∃ r ∈ H, T k j r := by
    refine (hEv H hH _).trans (exists_congr fun r ↦ and_congr_right fun hr ↦ ?_)
    constructor
    · intro hw
      obtain ⟨n, -, r', -, he, h⟩ := ZFSet.mem_pairSep.mp hw
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [de_en] at h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, en_mem_omega _, r, hH.subset hr, rfl, by
        rwa [de_en]⟩
  obtain ⟨h, h1, h2, h3⟩ := hS.catches E hE hEn f₀ hf₀
  refine ⟨h, h1, h2, fun X hX ↦ ?_⟩
  obtain ⟨hXW, hXi⟩ := hF X hX
  by_contra hno
  push Not at hno
  -- a generic filter depending on the partial function
  obtain ⟨H, hH, hfH, hno⟩ := h3 X hXW hXi hno
  let J := RandomGuess.join S hs K H
  have hJ : IsGeneric (P S hs) J := Unpredictable.join_generic hs hK hH
  have hJK : Unpredictable.upTo S hξi J = K := Unpredictable.upTo_join hs hK hH
  have hJH : Unpredictable.coord J ξ = H := coord_join hK hH
  have hvJ : v ∈ J := ⟨hve.mem_left, hvK, fun hd ↦ (hfv hd).symm ▸ hfH⟩
  have hWJ : W.carrier ⊆ (M.extend _ hJ).carrier := by
    have h1 := Unpredictable.carrier_upTo (hc := hξi) hξs hJ
    rwa [hJK] at h1
  have hXV : Real (M.extend _ hJ).carrier X := hWJ hXW
  let x' := rd ℕ (val H x)
  have hxV : Real (M.extend _ hJ).carrier x' := by
    refine real_rd (?_ : _ ∈ (M.extend _ hJ).carrier)
    exact hJH ▸ hxJ hJ hJK
  have hcH {G' : Set ZFSet.{u}} (hG' : IsGeneric (P S hα) G')
      (hGJ : Unpredictable.upTo S hs G' = J) :
      Unpredictable.coord G' ξ = H ∧ Unpredictable.upTo S hξi G' = K := by
    rw [← hJH, ← hJK, ← hGJ]
    exact ⟨(coord_upTo hξα hG' (ZFSet.mem_insert ξ ξ)).symm, (upTo_upTo hξs).symm⟩
  -- the rows of the named sequence
  have hrows {w : ZFSet.{u}} (hw : w ∈ N) (hwn : IsName (P S hα).P w) {A B : Set ℕ}
      (hA : Real (M.extend _ hJ).carrier A) (hB : Real (M.extend _ hJ).carrier B)
      (h : ∀ G', IsGeneric (P S hα) G' → p ∈ G' → Unpredictable.upTo S hs G' = J →
        {j ∈ A | ¬(j ∈ rd ℕ (val G' w) ↔ j ∈ B)}.Finite) :
      ∃ i i' : ℕ, ∀ j ∈ A, (i, j) ∈ rd (ℕ × ℕ) (val H E) ∧
        ((i', j) ∈ rd (ℕ × ℕ) (val H E) ↔ j ∈ B) := by
    have hne := not_escapes hproper hlim hrow hcN hm hpow hPN hLN hξα hsN hJ
      (hJ.upward hvJ he hve) heN (hxs p (by simp)).1 (hG.subset hp) (hJ.upward hvJ hr₁ hvr)
      hw hwn hA hB h
    unfold Escapes at hne
    push Not at hne
    obtain ⟨d, hd, d', hd', -, -, h⟩ := hne
    obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff _ hJ.one_mem).mp hd
    obtain ⟨τ', hτ', hτn', rfl⟩ := (mem_genericSubmodel_iff _ hJ.one_mem).mp hd'
    obtain ⟨i, hi⟩ := hTv τ hτ hτn
    obtain ⟨i', hi'⟩ := hTv τ' hτ' hτn'
    refine ⟨i, i', fun j hj ↦ ?_⟩
    obtain ⟨h1, h2⟩ := h _ (en_mem_st.mpr hj)
    exact ⟨((hEr hH i j).trans (hi H hH j)).mpr h1,
      ((hEr hH i' j).trans (hi' H hH j)).trans (h2.trans en_mem_st)⟩
  have hq2 : Term (M.extend _ hJ).carrier (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have hq1 : Term (M.extend _ hJ).carrier (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 1)) := .ofDef (.var 1)
  refine hno ⟨?_, ?_⟩
  · obtain ⟨i, i', h4⟩ := hrows (w := y) (hxs _ (by simp)).1 hyn
      (A := {j | ∃ l, (l, j) ∈ X}) (B := {j | ∃ l, l ∈ x' ∧ (l, j) ∈ X})
      (STerm.real (.setOf (ex_coded (Term.mem (.prodMk hq2 hq1) (.const hXV)))))
      (STerm.real (.setOf (ex_coded (.and (Term.mem hq2 (.const hxV))
        (Term.mem (.prodMk hq2 hq1) (.const hXV))))))
      fun G' hG' hpG hGJ ↦ by
        obtain ⟨h5, h6⟩ := hcH hG' hGJ
        refine ((hforce G' hG' hpG h6 X hX).1.image Prod.snd).subset ?_
        rintro j ⟨⟨l, hl⟩, h7⟩
        refine ⟨(l, j), ⟨hl, fun h8 ↦ h7 (h8.trans ?_)⟩, rfl⟩
        rw [h5]
        exact ⟨fun h9 ↦ ⟨l, h9, hl⟩, fun ⟨l', h9, h10⟩ ↦
          (show l' = l from (hXi _ h10 _ hl).mpr rfl) ▸ h9⟩
    refine ⟨i, i', fun q hq ↦ ?_⟩
    obtain ⟨h5, h6⟩ := h4 q.2 ⟨q.1, hq⟩
    exact ⟨h5, h6.trans ⟨fun ⟨l', h9, h10⟩ ↦
      (show l' = q.1 from (hXi _ h10 _ hq).mpr rfl) ▸ h9, fun h9 ↦ ⟨q.1, h9, hq⟩⟩⟩
  · obtain ⟨i, i', h4⟩ := hrows (w := z) (hxs _ (by simp)).1 hzn
      (A := {l | ∃ j, (l, j) ∈ X}) (B := {l | ∃ j, j ∈ x' ∧ (l, j) ∈ X})
      (STerm.real (.setOf (ex_coded (Term.mem (.prodMk hq1 hq2) (.const hXV)))))
      (STerm.real (.setOf (ex_coded (.and (Term.mem hq2 (.const hxV))
        (Term.mem (.prodMk hq1 hq2) (.const hXV))))))
      fun G' hG' hpG hGJ ↦ by
        obtain ⟨h5, h6⟩ := hcH hG' hGJ
        refine ((hforce G' hG' hpG h6 X hX).2.image Prod.fst).subset ?_
        rintro l ⟨⟨j, hl⟩, h7⟩
        refine ⟨(l, j), ⟨hl, fun h8 ↦ h7 (h8.trans ?_)⟩, rfl⟩
        rw [h5]
        exact ⟨fun h9 ↦ ⟨j, h9, hl⟩, fun ⟨j', h9, h10⟩ ↦
          (show j' = j from (hXi _ h10 _ hl).mp rfl) ▸ h9⟩
    refine ⟨i, i', fun q hq ↦ ?_⟩
    obtain ⟨h5, h6⟩ := h4 q.2 ⟨q.1, hq⟩
    exact ⟨h5, h6.trans ⟨fun ⟨j', h9, h10⟩ ↦
      (show j' = q.1 from (hXi _ h10 _ hq).mp rfl) ▸ h9, fun h9 ↦ ⟨q.1, h9, hq⟩⟩⟩

end TopologyByExample.TrivialGluing
