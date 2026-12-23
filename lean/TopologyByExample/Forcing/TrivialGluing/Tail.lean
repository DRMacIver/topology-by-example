/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialGluing.Candidates
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
public import TopologyByExample.Forcing.Unpredictable.Twin
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Candidates from the real added by one iterand

Let `ξ` be a stage of a countable support iteration of proper posets which preserve the rows used
for escaping pairs. Let `W` be the model of the stage `ξ`, and let the iterand at `ξ` add a real `x`
with the separation property of `TopologyByExample.Forcing.TrivialGluing.Candidates`. Suppose that a
condition `p` of a later stage forces the following for a family of one-to-one partial functions `X`
in `W`: on the range of `X`, the set named by `y` is almost equal to the image of `x` under `X`, and
on the domain of `X`, the set named by `z` is almost equal to the preimage of `x`. Then countably
many one-to-one partial functions, forming a sequence in `W`, almost contain all members of the
family.

For let `N` be a countable elementary submodel containing `p` and the names. If the pair of the
range and of the image of `x` escaped the extension of `N` by the generic filter of the stage
`ξ + 1`, then it would escape the extension of `N` by a later generic filter containing `p`, but
this extension contains the set named by `y`. So the image of `x` is computed on the range of `X` by
a partial function from a countable set.

* `not_escapes`: a pair which is almost computed by a named set does not escape.
* `exists_candidates_of_tail`: the countably many partial functions.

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

variable {M : CTM.{u}} {κ ξ α β θ N p q y z x L : ZFSet.{u}} {S : CSIterSpec M κ}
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

/-- The sets of natural numbers in a countable set of the model are the rows of one relation in the
model. -/
private theorem exists_rows {V : Set ZFSet.{u}} [TransitiveModel V] {D : ZFSet.{u}} (hD : D ∈ V)
    (hc : IsCountableIn V D) : ∃ E : Set (ℕ × ℕ), Real V E ∧
      ∀ d ∈ D, ∃ i : ℕ, ∀ n : ℕ, (i, n) ∈ E ↔ en n ∈ d := by
  rcases (isCountableIn_iff_empty_or_surj hD).mp hc with rfl | ⟨f, hf, hff, hfs⟩
  · exact ⟨∅, STerm.real ((DefinablePred.prop' False).of_iff fun _ _ ↦ Iff.rfl),
      fun d hd ↦ (ZFSet.notMem_empty d hd).elim⟩
  have hq : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 2)) := .ofDef (.var 2)
  have h1 : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a ∈ (ZFSet.omega : ZFSet.{u}), ∃ d ∈ D,
      de ℕ a = (de (ℕ × ℕ) (ρ 0)).1 ∧ ZFSet.pair a d ∈ f ∧ (de (ℕ × ℕ) (ρ 0)).2 ∈ rd ℕ d) := by
    have h2 : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ f) :=
      ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
    exact .bex_const trans omega_mem (.bex_const trans hD (.and (Term.eq (.ofDef (.var 1)) hq.fst)
      (.and h2 (Term.mem hq.snd (.ofDef (.var 0))))))
  refine ⟨{q | ∃ a ∈ (ZFSet.omega : ZFSet.{u}), ∃ d ∈ D, de ℕ a = q.1 ∧ ZFSet.pair a d ∈ f ∧
    q.2 ∈ rd ℕ d}, STerm.real (.setOf h1), fun d hd ↦ ?_⟩
  obtain ⟨a, ha, had⟩ := hfs d hd
  refine ⟨de ℕ a, fun n ↦ ⟨?_, fun hn ↦ ⟨a, ha, d, hd, rfl, had, hn⟩⟩⟩
  rintro ⟨a', ha', d', -, h2, h3, h4⟩
  obtain rfl : a' = a := by rw [← en_de (α := ℕ) ha', h2, en_de ha]
  rwa [(isFunction_of_isFunc hff).2 _ _ _ had h3]

variable {hξ : ξ ∈ κ} {m : ℕ → ℕ}

/-- **Candidates from the real added at one stage.** Let `W` be the model of the stage `ξ`, and let
the iterand at `ξ` add a real, named by `x`, with a separating sequence of sets of conditions. Let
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
    (hS : Separates ((csIterStageQ M S hξ).eval hK) x L m)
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
  have hs : insert ξ ξ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (hlim ξ hξ)
  have hξs : ξ ⊆ insert ξ ξ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  -- the generic filter of the next stage
  let J := Unpredictable.upTo S hs G
  have hJ : IsGeneric (P S hs) J := upTo_generic hs hξα hG
  obtain rfl : Unpredictable.upTo S (ZFSet.mem_insert_of_mem κ hξ) J = K :=
    (upTo_upTo (hc := ZFSet.mem_insert_of_mem κ hξ) hξs).trans hGK
  have hC := coord_generic hξ hJ
  have hVW : (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hC).carrier := carrier_succ hξ hJ
  let W := M.extend _ hK
  let V := (M.extend _ hJ).carrier
  have hWV : W.carrier ⊆ V := by
    intro w hw
    change w ∈ (M.extend _ hJ).carrier
    rw [hVW]
    exact subset_genericExtension _ hC.one_mem hw
  have hxV : Real V (rd ℕ (val (Unpredictable.coord J ξ) x)) := by
    refine real_rd (?_ : _ ∈ (M.extend _ hJ).carrier)
    rw [hVW]
    exact ⟨x, hS.name_mem, hS.isName, rfl⟩
  have hcH {H : Set ZFSet.{u}} (hH : IsGeneric (P S hα) H) (hHJ : Unpredictable.upTo S hs H = J) :
      Unpredictable.coord H ξ = Unpredictable.coord J ξ ∧
        Unpredictable.upTo S (ZFSet.mem_insert_of_mem κ hξ) H =
          Unpredictable.upTo S (ZFSet.mem_insert_of_mem κ hξ) J := by
    rw [← hHJ]
    exact ⟨(coord_upTo hξα hH (ZFSet.mem_insert ξ ξ)).symm, (upTo_upTo hξs).symm⟩
  -- a countable elementary submodel
  obtain ⟨c₀, hc₀, c₁, hc₁, hc⟩ := exists_digits M.carrier
  have hPα := (P S hα).P_mem
  obtain ⟨θ, N, hm, hxs, -, q, hq, hqN⟩ := MeasuredModel.exists_model_generic
    (csIter_isProper_of_shelahIH S hs (csIter_shelah_extension S hproper hs)) hJ
    (xs := [c₀, c₁, constTable (c₀ ∪ c₁), (P S hα).P, (P S hα).le, powersetIn M.carrier (P S hα).P,
      insert ξ ξ, p, y, z]) fun w hw ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        exacts [hc₀, hc₁, prod_mem (singleton_mem (empty_mem _)) (union_mem hc₀ hc₁), hPα,
          (P S hα).le_mem, powersetIn_mem hPα, csIter_mem_M S hs, trans hPα (hG.subset hp), hy, hz]
  have hcN : HasDigits N c₀ c₁ :=
    ⟨hc, (hxs _ (by simp)).1, (hxs _ (by simp)).1, (hxs _ (by simp)).1⟩
  have hne {w : ZFSet.{u}} (hw : w ∈ N) (hwn : IsName (P S hα).P w) {A B : Set ℕ}
      (hA : Real V A) (hB : Real V B)
      (h : ∀ H, IsGeneric (P S hα) H → p ∈ H → Unpredictable.upTo S hs H = J →
        {j ∈ A | ¬(j ∈ rd ℕ (val H w) ↔ j ∈ B)}.Finite) :=
    not_escapes hproper hlim hrow hcN hm (hxs _ (by simp)).2 (hxs _ (by simp)).1
      (hxs _ (by simp)).1 hξα (hxs _ (by simp)).1 hJ hq hqN (hxs p (by simp)).1 (hG.subset hp)
      (restrict_mem_generic hs hξα hG hp) hw hwn hA hB h
  -- the sets of numbers in its extension
  obtain ⟨E, hE, hEr⟩ := exists_rows (V := V) (genericSubmodel_mem _ hm.elem.1 hJ)
    (genericSubmodel_isCountableIn _ hm.elem.1 hm.elem.2.1 hJ)
  have hE' : st E ∈ ((M.extend _ hK).extend _ hC).carrier := hVW ▸ hE
  obtain ⟨e, he, hen, hev⟩ := hE'
  have hrows {A B : Set ℕ} (h : ¬ Escapes (genericSubmodel (P S hs) N J) (st A) (st B)) :
      ∃ i i' : ℕ, ∀ j ∈ A, (i, j) ∈ E ∧ ((i', j) ∈ E ↔ j ∈ B) := by
    unfold Escapes at h
    push Not at h
    obtain ⟨d, hd, d', hd', -, -, h⟩ := h
    obtain ⟨i, hi⟩ := hEr d hd
    obtain ⟨i', hi'⟩ := hEr d' hd'
    refine ⟨i, i', fun j hj ↦ ?_⟩
    obtain ⟨h1, h2⟩ := h _ (en_mem_st.mpr hj)
    exact ⟨(hi j).mpr h1, (hi' j).trans (h2.trans en_mem_st)⟩
  obtain ⟨h, h1, h2, h3⟩ := exists_candidates hS he hen
  refine ⟨h, h1, h2, fun X hX ↦ ?_⟩
  obtain ⟨hXW, hXi⟩ := hF X hX
  have hXV : Real V X := hWV hXW
  have hq2 : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have hq1 : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 1)) := .ofDef (.var 1)
  have hE2 : rd (ℕ × ℕ) (val (Unpredictable.coord J ξ) e) = E := by rw [hev, rd_st]
  refine h3 _ hC X hXW hXi ?_ ?_
  · obtain ⟨i, i', h4⟩ := hrows (hne (w := y) (hxs _ (by simp)).1 hyn
      (A := {j | ∃ l, (l, j) ∈ X})
      (B := {j | ∃ l, l ∈ rd ℕ (val (Unpredictable.coord J ξ) x) ∧ (l, j) ∈ X})
      (STerm.real (.setOf (ex_coded (Term.mem (.prodMk hq2 hq1) (.const hXV)))))
      (STerm.real (.setOf (ex_coded (.and (Term.mem hq2 (.const hxV))
        (Term.mem (.prodMk hq2 hq1) (.const hXV))))))
      fun H hH hpH hHJ ↦ by
        obtain ⟨h5, h6⟩ := hcH hH hHJ
        refine ((hforce H hH hpH h6 X hX).1.image Prod.snd).subset ?_
        rintro j ⟨⟨l, hl⟩, h7⟩
        refine ⟨(l, j), ⟨hl, fun h8 ↦ h7 (h8.trans ?_)⟩, rfl⟩
        rw [h5]
        exact ⟨fun h9 ↦ ⟨l, h9, hl⟩, fun ⟨l', h9, h10⟩ ↦
          (show l' = l from (hXi _ h10 _ hl).mpr rfl) ▸ h9⟩)
    refine ⟨i, i', fun q hq ↦ ?_⟩
    obtain ⟨h5, h6⟩ := h4 q.2 ⟨q.1, hq⟩
    rw [hE2]
    exact ⟨h5, h6.trans ⟨fun ⟨l', h9, h10⟩ ↦
      (show l' = q.1 from (hXi _ h10 _ hq).mpr rfl) ▸ h9, fun h9 ↦ ⟨q.1, h9, hq⟩⟩⟩
  · obtain ⟨i, i', h4⟩ := hrows (hne (w := z) (hxs _ (by simp)).1 hzn
      (A := {l | ∃ j, (l, j) ∈ X})
      (B := {l | ∃ j, j ∈ rd ℕ (val (Unpredictable.coord J ξ) x) ∧ (l, j) ∈ X})
      (STerm.real (.setOf (ex_coded (Term.mem (.prodMk hq1 hq2) (.const hXV)))))
      (STerm.real (.setOf (ex_coded (.and (Term.mem hq2 (.const hxV))
        (Term.mem (.prodMk hq1 hq2) (.const hXV))))))
      fun H hH hpH hHJ ↦ by
        obtain ⟨h5, h6⟩ := hcH hH hHJ
        refine ((hforce H hH hpH h6 X hX).2.image Prod.fst).subset ?_
        rintro l ⟨⟨j, hl⟩, h7⟩
        refine ⟨(l, j), ⟨hl, fun h8 ↦ h7 (h8.trans ?_)⟩, rfl⟩
        rw [h5]
        exact ⟨fun h9 ↦ ⟨j, h9, hl⟩, fun ⟨j', h9, h10⟩ ↦
          (show j' = j from (hXi _ h10 _ hl).mp rfl) ▸ h9⟩)
    refine ⟨i, i', fun q hq ↦ ?_⟩
    obtain ⟨h5, h6⟩ := h4 q.1 ⟨q.2, hq⟩
    rw [hE2]
    exact ⟨h5, h6.trans ⟨fun ⟨j', h9, h10⟩ ↦
      (show j' = q.2 from (hXi _ h10 _ hq).mp rfl) ▸ h9, fun h9 ↦ ⟨q.2, h9, hq⟩⟩⟩

end TopologyByExample.TrivialGluing
