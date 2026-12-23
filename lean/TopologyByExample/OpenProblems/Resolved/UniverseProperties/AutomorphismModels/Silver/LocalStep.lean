/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Names
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.LocallyInduced
import TopologyByExample.Forcing.TrivialGluing.Tail
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.Unpredictable.Relation

/-!
# The local step for Silver forcing

Let `W` be the model of a stage `ξ` of a countable support iteration of proper posets which preserve
the rows used for escaping pairs, and let the iterand at `ξ` be Silver forcing. Let `Φ` be an
automorphism in `W` of the sets of natural numbers in `W` modulo finite sets, and suppose that a
condition `p` forces over `W` that the name `f` over a later stage gives a function which extends
`Φ`, modulo finite sets, and lifts an automorphism.

* `exists_inducedOn_of_silver`: each infinite set in `W` has an infinite subset in `W` on whose
  subsets a relation in `W` with finite rows induces `Φ`.

Let `N` be a countable elementary submodel containing the names, and let `f₀` be a Silver condition
which forces that the filter of the stage `ξ + 1` contains an `N`-generic condition. Let the set `x`
be given by a Silver generic filter containing `f₀`, and let the trace of `x` on a set `a` in `W` be
a set `b` in `W`. The image of `x` in a later model agrees with `Φ b` on `Φ a`, up to a finite set.
Since the later iterands preserve rows, a set in the extension of `N` by the filter of the stage
`ξ + 1` agrees with `Φ b` on `Φ a`. So the names in `N` satisfy the assumption of
`exists_inducedOn_of_names`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel PPointLimit TrivialAutomorphisms Silver RowHitting
open TrivialGluing (mapOf mapOf_spec)
open OpenProblems.Solutions.OcaTrivial
open FilterMiller hiding Ext
open LaverHitting.Successor (stage)

variable {M : CTM.{u}} {κ ξ α p f : ZFSet.{u}} {S : CSIterSpec M κ} {hα : α ∈ insert κ κ}
  {hξ : ξ ∈ κ} {K : Set ZFSet.{u}} {Φ : Set ℕ → Set ℕ} {c : Set ℕ}

/-- **The local step for Silver forcing.** -/
theorem exists_inducedOn_of_silver (hproper : CSIterAllProper M S)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hξα : insert ξ ξ ⊆ α) (hK : IsGeneric (stage S hξ) K)
    (hQ : ∃ h : M.carrier ⊆ (M.extend _ hK).carrier, (csIterStageQ M S hξ).eval hK = silver h)
    (hp : p ∈ K) (hf : f ∈ M.carrier) (hfn : IsName (P S hα).P f)
    (hΦ : PartialAut Φ {A | Real (M.extend _ hK).carrier A})
    (hr : ∀ A, Real (M.extend _ hK).carrier A → Real (M.extend _ hK).carrier (Φ A))
    (hdef : ∀ T : (ℕ → ZFSet.{u}) → Set ℕ, STerm (M.extend _ hK).carrier T →
      STerm (M.extend _ hK).carrier (fun ρ ↦ Φ (T ρ)))
    (hforce : ∀ H (hH : IsGeneric (P S hα) H), p ∈ H →
      Unpredictable.upTo S (ZFSet.mem_insert_of_mem κ hξ) H = K →
        ZFSet.IsFunc (powersetIn (M.extend _ hH).carrier ZFSet.omega)
          (powersetIn (M.extend _ hH).carrier ZFSet.omega) (val H f) ∧
        LiftsAut (powersetIn (M.extend _ hH).carrier ZFSet.omega) ZFSet.omega (val H f) ∧
        ∀ A, Real (M.extend _ hK).carrier A → mapOf (val H f) A =* Φ A)
    (hc : Real (M.extend _ hK).carrier c) (hci : c.Infinite) :
    ∃ B ⊆ c, Real (M.extend _ hK).carrier B ∧ B.Infinite ∧
      ∃ g, Real (M.extend _ hK).carrier g ∧ InducedOn (M.extend _ hK).carrier Φ B g := by
  have := M.model
  have := (M.extend _ hK).model
  have hξi := ZFSet.mem_insert_of_mem κ hξ
  have hs : insert ξ ξ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (hlim ξ hξ)
  have hξs : ξ ⊆ insert ξ ξ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hξm : ξ ∈ α := hξα (ZFSet.mem_insert ξ ξ)
  obtain ⟨hMW, hQ⟩ := hQ
  -- a condition whose free places form the set `c`
  let f₁ := graph.{u} cᶜ ∅
  have hf₁ : f₁ ∈ (silver hMW).P := (mem_silver hMW).mpr
    ⟨graph_mem (STerm.const hc).compl.real
      (STerm.real ((DefinablePred.prop' False).of_iff fun _ _ ↦ Iff.rfl)),
      isSilver_graph (by rwa [compl_compl])⟩
  obtain ⟨r₁, hr₁, hd₁, hr₁K, -, he₁⟩ := RandomGuess.exists_realize hs hK hK.one_mem
    (show f₁ ∈ ((csIterStageQ M S hξ).eval hK).P from hQ ▸ hf₁)
  obtain ⟨y, hy, hyn, hyv⟩ := exists_imageName (S := S) (hα := hα) hξ hξm hf hfn
  -- a countable elementary submodel
  obtain ⟨c₀, hc₀, c₁, hc₁, hcd⟩ := exists_digits M.carrier
  have hPα := (P S hα).P_mem
  obtain ⟨θ, N, hm, hxs, -, q, hq, hqN⟩ := MeasuredModel.exists_model_generic
    (csIter_isProper_of_shelahIH S hξi (csIter_shelah_extension S hproper hξi)) hK
    (xs := [c₀, c₁, constTable (c₀ ∪ c₁), (P S hα).P, (P S hα).le, powersetIn M.carrier (P S hα).P,
      insert ξ ξ, ξ, p, y, r₁]) fun w hw ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        exacts [hc₀, hc₁, prod_mem (singleton_mem (empty_mem _)) (union_mem hc₀ hc₁), hPα,
          (P S hα).le_mem, powersetIn_mem hPα, csIter_mem_M S hs, csIter_mem_M S hξi,
          trans (stage S hξ).P_mem (hK.subset hp), hy, trans (P S hs).P_mem hr₁]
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
  obtain ⟨hdv, hv₁⟩ := eval_le hvr (ZFSet.mem_insert ξ ξ) hd₁ hK hvK
  let f₀ := val K (apply v ξ)
  rw [he₁, hQ] at hv₁
  have hf₀ : f₀ ∈ (silver hMW).P := hv₁.mem_left
  -- the table of the names
  obtain ⟨T, hT, hTv⟩ := exists_nameRel hs hK hm.elem.1 hm.elem.2.1
  obtain ⟨B, hB, hBi, hBd, h⟩ := exists_inducedOn_of_names hMW hT hΦ hr hdef hf₀
    fun a b ha hb hba _ H hH hfH hHb ↦ by
      have hH' : IsGeneric ((csIterStageQ M S hξ).eval hK) H := hQ ▸ hH
      let J := RandomGuess.join S hs K H
      have hJ : IsGeneric (P S hs) J := Unpredictable.join_generic hs hK hH'
      have hJK : Unpredictable.upTo S hξi J = K := Unpredictable.upTo_join hs hK hH'
      have hJH : Unpredictable.coord J ξ = H := coord_join hK hH'
      have hvJ : v ∈ J := ⟨hve.mem_left, hvK, fun _ ↦ hfH⟩
      have hpP := hK.subset hp
      have hps : p ∈ (P S hs).P := Unpredictable.mem_mono hs hξs hpP
      have hpJ : p ∈ J := ⟨hps, (congrArg (· ∈ K) (res_self hpP)).mpr hp, fun h ↦
        (ZFSet.mem_irrefl ξ (((mem_csIterP S hξi).mp hpP).2.2.1 h)).elim⟩
      have hWJ : (M.extend _ hK).carrier ⊆ (M.extend _ hJ).carrier := by
        have h1 := Unpredictable.carrier_upTo (hc := hξi) hξs hJ
        rwa [hJK] at h1
      have hne := TrivialGluing.not_escapes (A := Φ a) (B := Φ b) hproper hlim hrow hcN hm hpow
        hPN hLN hξα hsN hJ (hJ.upward hvJ he hve) heN (hxs p (by simp)).1
        (Unpredictable.mem_mono hα hξα hps) ((congrArg (· ∈ J) (res_self hps)).mpr hpJ)
        (hxs y (by simp)).1 hyn (hWJ (hr a ha)) (hWJ (hr b hb)) fun G hG hpG hGJ ↦ by
          have := (M.extend _ hG).model
          have hGK : Unpredictable.upTo S hξi G = K := by
            rw [← hJK, ← hGJ]
            exact (Unpredictable.upTo_upTo hξs).symm
          have hGH : Unpredictable.coord G ξ = H := by
            rw [← hJH, ← hGJ]
            exact (Unpredictable.coord_upTo hξα hG (ZFSet.mem_insert ξ ξ)).symm
          obtain ⟨hF, hL, hag⟩ := hforce G hG hpG hGK
          have hWG : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier := by
            have h1 := Unpredictable.carrier_upTo (hc := hξi) (hξs.trans hξα) hG
            rwa [hGK] at h1
          have hx : Real (M.extend _ hG).carrier (real H) := hGH ▸ real_coord_mem hξ hξm hG
          have hxa : real H ∩ a = b := by
            ext n
            exact ⟨fun h ↦ (hHb n h.2).mp h.1, fun h ↦ ⟨(hHb n (hba h)).mpr h, hba h⟩⟩
          have hyx (j : ℕ) : j ∈ rd ℕ (val G y) ↔ j ∈ mapOf (val G f) (real H) := by
            rw [hyv G hG j, hGH]
            have hxp : st (real H) ∈ powersetIn (M.extend _ hG).carrier ZFSet.omega :=
              (mem_powersetIn omega_mem).mpr ⟨hx, st_subset _⟩
            constructor
            · rintro ⟨w, hw, hj⟩
              rwa [mapOf, ← (OCAZFC.pair_mem_iff_apply hF hxp).mp hw]
            · exact fun hj ↦ ⟨_, (OCAZFC.pair_mem_iff_apply hF hxp).mpr rfl, hj⟩
          have h1 := (mapOf_spec hF hL).2.1 _ hx a (hWG ha)
          rw [hxa] at h1
          have h2 := almostEq_iff_eventually.mp h1
          have h3 := almostEq_iff_eventually.mp (hag a ha)
          have h4 := almostEq_iff_eventually.mp (hag b hb)
          have h5 : ∀ᶠ j in atTop, ¬(j ∈ Φ a ∧ ¬(j ∈ rd ℕ (val G y) ↔ j ∈ Φ b)) := by
            filter_upwards [h2, h3, h4] with j h2 h3 h4
            rw [hyx, ← h3, ← h4, h2, mem_inter_iff]
            tauto
          rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at h5
          simpa only [not_not] using h5
      unfold Escapes at hne
      push Not at hne
      obtain ⟨d, -, d', hd', -, -, h1⟩ := hne
      obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff _ hJ.one_mem).mp hd'
      obtain ⟨k, hk⟩ := hTv τ hτ hτn
      refine ⟨k, .of_forall fun j hj ↦ (hk H hH' j).trans ?_⟩
      exact (h1 _ (en_mem_st.mpr hj)).2.trans en_mem_st
  refine ⟨B, fun n hn ↦ ?_, hB, hBi, h⟩
  by_contra hnc
  refine disjoint_left.mp hBd hn ?_
  have h1 := ((silver_le hMW).mp hv₁)
  refine ((subset_iff h1.2.1.2 h1.1.2).mp h1.2.2 n ?_).1
  rw [places_graph]
  exact hnc

end TopologyByExample.Forcing.TrivialInPowerRows
