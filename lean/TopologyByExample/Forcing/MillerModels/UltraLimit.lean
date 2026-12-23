/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.UltraFound
public import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.LimitPairs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.Succ
import all TopologyByExample.Forcing.ProperPreservation.Iterate

/-!
# The Laver property modulo a P-point at limit stages

Let `U` be a P-point of the ground model which generates an ultrafilter at all stages of a proper
countable support iteration. We show that the Laver property modulo `U` passes from the stages
below a limit to the limit, and hence that it holds in the whole iteration if it holds for the
iterands. The proofs adapt those for the Laver property in
`TopologyByExample.Forcing.ProperPreservation.Limit` and
`TopologyByExample.Forcing.ProperPreservation.Iterate`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UltraLaver

open TransitiveModel PPointLimit.Setup PartitionForcing ProperPreservation
open PPointLimit hiding Covers

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {U β d k l s p q X D B Z ρ σ θ N g w : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hl : l ∈ insert κ κ} {hd : d ∈ insert κ κ} {G : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- An approximation in `N` at stage `k` by a name covered by `g` extends to one at stage `l`
which puts the values below `i` into `g`. -/
theorem next_namedMod (hu : IsPPointIn M.carrier U) (hprop : IsProperIn M.carrier (P S hk))
    (hgen : ∀ K (hK : IsGeneric (P S hk) K), Generates (M.extend _ hK).carrier U)
    (hdk : d ⊆ k) (hkl : k ⊆ l) (hD : Table (P S hβ) p X D)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hDB : Bounded (P S hβ) D B)
    (hc : Width M.carrier c ρ) (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ)
    (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n) (hLk : BetweenMod U S hd hk hdk)
    (hLl : BetweenMod U S hd hl fun _ hx ↦ hkl (hdk hx))
    (hm : Model M.carrier θ N) (hcl : UNClosed U N (P S hd) (P S hβ) β D ρ σ X B)
    (hgc : CapturesMod U (P S hd) N X σ g)
    (hkN : k ∈ N) (hkβ : k ∈ β) (hlN : l ∈ N) (hlβ : l ∈ β) (hsN : s ∈ N) (hs : (P S hβ).Le s p)
    (hZN : Z ∈ N) (hZ : NamedMod U (P S hd) X ρ B Z)
    (hZg : ∀ n ∈ ZFSet.omega, Covers (P S hβ) X s Z g n) (ha : AppName (P S hβ) X D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (hqG : q ∈ G)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (i : ℕ) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ (∃ Z' ∈ N, NamedMod U (P S hd) X ρ B Z' ∧
      (∀ n ∈ ZFSet.omega, Covers (P S hβ) X r Z' g n) ∧ AppName (P S hβ) X D l r Z') ∧
        ∀ n ∈ zfNat i, HitName (P S hβ) X D r g n := by
  have ho := csIter_isOrdinal S hβ
  have hkb : k ⊆ β := ho.isTransitive _ hkβ
  have hlb : l ⊆ β := ho.isTransitive _ hlβ
  have hX := hD.set
  have hpre {t} := prefix_iff (S := S) (hβ := hβ) (t := t) hk hkb
  have hZY := hZ.1.mem_names hX
  -- a good condition in the submodel
  have hF := hcl.first [k, l, s, Z] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hlN, hlβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ .nil))))
  obtain ⟨u, huG, hu⟩ := exists_unfound hu hdk hkl hlb hD hB hc hσ hcg h1 hLk hprop hgen hs.mem_left
    (csIter_mem_M S hl) hZ.1.mem hG
    (exists_uncand hdk hkl hlb hD hB hDB hc hcg h1 hu.mem
      (fun _ h _ h' ↦ hu.inter h h') hLl hs hZ ha hG hg)
  have hdown {t v} (h : UNFound U (P S hd) (P S hβ) D ρ σ X B k l s Z t)
      (hv : (P S hβ).Le v t) : UNFound U (P S hd) (P S hβ) D ρ σ X B k l s Z v := by
    obtain ⟨T, hT, hTs, h⟩ := h
    exact ⟨T, hT, hTs, fun j hj x hx hxk hxv ↦ h j hj x hx hxk (hxv.trans hv)⟩
  obtain ⟨t, htG, ht⟩ := generic_meets_dense_inter_submodel _ hm.elem.1 (hm.trans hF) hF
    (fun t ht ↦ hpre.mpr ⟨(ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2.1⟩) (fun v hv ↦ by
      by_cases h : ∃ t, (P S hk).Le t v ∧ UNFound U (P S hd) (P S hβ) D ρ σ X B k l s Z t
      · obtain ⟨t, ht, h⟩ := h
        have h' := hpre.mp ht.mem_left
        exact ⟨t, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inl h⟩, ht⟩
      · have h' := hpre.mp hv
        refine ⟨v, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inr fun t ht htk htv hf ↦ h ⟨t, ?_, hf⟩⟩,
          .refl hv⟩
        exact (csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨ht, htk⟩) hv).mp htv) hq hG hqG
  obtain ⟨ht, htN⟩ := ZFSet.mem_inter.mp ht
  obtain ⟨htP, htk, ht⟩ := ZFSet.mem_sep.mp ht
  have htf : UNFound U (P S hd) (P S hβ) D ρ σ X B k l s Z t := by
    refine ht.resolve_right fun h ↦ ?_
    obtain ⟨v, hv, hvt, hvu⟩ := hG.directed htG huG
    have h' := hpre.mp (hG.subset hv)
    exact h v h'.1 h'.2 (lift_le hβ hkb hvt)
      (hdown hu (lift_le hβ hkb hvu))
  -- the slalom
  obtain ⟨T, hTN, hT⟩ := hm.pick (hcl.slalom [k, l, s, Z, t] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hlN, hlβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ (.cons ⟨htN, htP⟩ .nil)))))) (by
      obtain ⟨T, hT, h⟩ := htf
      exact ⟨T, ZFSet.mem_sep.mpr ⟨hT, h⟩⟩)
  obtain ⟨hTY, hTs, hTg⟩ := ZFSet.mem_sep.mp hT
  replace hTg : UNGood U (P S hd) (P S hβ) D ρ X B k l s Z T t := hTg
  -- the index
  obtain ⟨n₀, hn₀⟩ := hgc T hTN hTs
  let j := (Finset.range (max n₀ i)).sup c
  have hj (n : ℕ) (h : Thr ρ (zfNat j) (zfNat n)) : max n₀ i ≤ n := by
    by_contra hlt
    exact absurd ((hc.thr_iff j n).mp h n le_rfl)
      (not_lt.mpr (Finset.le_sup (f := c) (Finset.mem_range.mpr (not_le.mp hlt))))
  have hjN : zfNat.{u} j ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hkN⟩ (zfNat_mem_omega j)
  -- a condition below a candidate of that index
  have hF₂ := hcl.second [k, l, s, Z, T, zfNat j, t] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hlN, hlβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ (.cons ⟨hTN, hTY⟩
      (.cons ⟨hjN, zfNat_mem_omega j⟩ (.cons ⟨htN, htP⟩ .nil)))))))
  obtain ⟨v, hvG, hv⟩ := generic_meets_dense_inter_submodel _ hm.elem.1 (hm.trans hF₂) hF₂
    (fun t ht ↦ hpre.mpr ⟨(ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2.1⟩) (fun v hv ↦ by
      by_cases h : ∃ x ∈ (P S hβ).P, (P S hβ).Le x v ∧ (P S hβ).Le x t
      · obtain ⟨x, -, hxv, hxt⟩ := h
        have h₁ := csIter_le_restrict S hk hβ hxv
        have h₂ := csIter_le_restrict S hk hβ hxt
        rw [res_self hv] at h₁
        rw [res_self (hG.subset htG)] at h₂
        have hx := hpre.mp h₁.mem_left
        obtain ⟨y, hy, hyk, hyx, h⟩ := hTg _ (zfNat_mem_omega j) _ hx.1 hx.2 (lift_le hβ hkb h₂)
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, hyk, .inr h⟩,
          ((csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨hy, hyk⟩) h₁.mem_left).mp hyx).trans h₁⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨(hpre.mp hv).1, (hpre.mp hv).2, .inl h⟩, .refl hv⟩) hq hG hqG
  obtain ⟨hv, hvN⟩ := ZFSet.mem_inter.mp hv
  obtain ⟨hvP, hvk, hv⟩ := ZFSet.mem_sep.mp hv
  have hvm : ∃ i ∈ ZFSet.omega.{u}, zfNat j ⊆ i ∧
      UNMeet U (P S hd) (P S hβ) D ρ X B k l s Z T i v := by
    refine hv.resolve_left fun h ↦ h ?_
    obtain ⟨x, hx, hxv, hxt⟩ := hG.directed hvG htG
    exact ⟨x, (hpre.mp (hG.subset hx)).1, lift_le hβ hkb hxv, lift_le hβ hkb hxt⟩
  -- the candidate
  obtain ⟨z, hzN, hz⟩ := hm.pick (hcl.pair [k, l, s, Z, T, zfNat j, v] (.cons ⟨hkN, hkβ⟩
    (.cons ⟨hlN, hlβ⟩ (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ (.cons ⟨hTN, hTY⟩
      (.cons ⟨hjN, zfNat_mem_omega j⟩ (.cons ⟨hvN, hvP⟩ .nil)))))))) (by
      obtain ⟨i', hi', hji, r, hr, Z', hZ', h, h'⟩ := hvm
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hZ'⟩, r, hr, Z', hZ', rfl, h, i',
        hi', hji, h'⟩⟩)
  obtain ⟨-, r, hr, Z', hZ', rfl, ⟨hvr, hrv⟩, i', hi', hji, ⟨hrs, hZs, hra, hold⟩, hbig⟩ :=
    ZFSet.mem_sep.mp hz
  obtain ⟨j', rfl⟩ := mem_omega_iff.mp hi'
  replace hj (n : ℕ) (h : Thr ρ (zfNat j') (zfNat n)) : max n₀ i ≤ n :=
    hj n ((hc.thr_iff j n).mpr fun m hm ↦
      (zfNat_subset_iff.mp hji).trans_lt ((hc.thr_iff j' n).mp h m hm))
  replace hvr : (P S hβ).Le v (restrict r k) := hvr
  replace hrv : (P S hβ).Le r v := hrv
  replace hrs : (P S hβ).Le r s := hrs
  replace hra : AppName (P S hβ) X D l r Z' := hra
  obtain ⟨hrN, hZN'⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hzN
  refine ⟨r, hrN, hrs, hG.upward hvG (res_mem hk hr) ((csIter_le_iff_of_mem S hk hβ hkb
    (hG.subset hvG) (res_mem hk hr)).mp hvr), ⟨Z', hZN', hZs, fun n hn ↦ ?_, hra⟩, fun n hn ↦ ?_⟩
  · by_cases h : Thr ρ (zfNat j') n
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hcov : Covers (P S hβ) X v Z' T (zfNat n) := hbig _ hn h
      exact (hcov.below hrv).enlarge (hn₀ n ((le_max_left _ _).trans (hj n h)))
    · intro s' hs' hsr x hx v' hv' hvZ hsv
      have hvR := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hZs.1.sub hvZ)).2).1
      exact hZg n hn s' hs' (hsr.trans hrs) x hx v' hv' ((hold n hn h).2 v' hvR x hx hvZ) hsv
  · obtain ⟨n, hni, rfl⟩ := mem_zfNat_nat_iff.mp hn
    refine (hold _ (zfNat_mem_omega n) fun h ↦ ?_).1.covers hD
      ((hZg _ (zfNat_mem_omega n)).below hrs)
    exact absurd ((le_max_right _ _).trans (hj n h)) (not_le.mpr hni)

/-- Below every condition some name for a slalom is hit by a bounded table. -/
theorem exists_hitNameMod (hu : IsPPointIn M.carrier U) (hprop : CSIterAllProper M S)
    (hdβ : d ∈ β) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (hgen : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      Generates (M.extend _ hK).carrier U)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) (hdk : d ⊆ k), BetweenMod U S hd hk hdk)
    (hD : Table (P S hβ) p X D) (hB : Small (P S hd) X (FinIn M.carrier) B)
    (hDB : Bounded (P S hβ) D B) (hp : p ∈ (P S hβ).P) {ζ : ZFSet.{u}}
    (hc : Width M.carrier c ρ) (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ)
    (hζ : Width M.carrier (fun n ↦ c n * c n * c n * c n) ζ)
    (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n) :
    ∃ q, (P S hβ).Le q p ∧ ∃ g, SmallMod U (P S hd) X ζ g ∧
      ∀ n ∈ ZFSet.omega, HitName (P S hβ) X D q g n := by
  have hU := hu.mem
  have hX := hD.set
  have hDm := hD.mem
  have hP := (P S hβ).P_mem
  have hβV := csIter_mem_M S hβ
  have hdV := csIter_mem_M S hd
  have hpV : p ∈ M.carrier := trans hP hp
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hle := definable_le (P S hβ)
  have hh := definable_hitName (Q := P S hβ) hX hDm
  have ha := definable_appName (Q := P S hβ) hX hDm
  have hs := definable_namedMod (R := P S hd) hU hX hc.mem hB.mem
  obtain ⟨T, hT, hcl⟩ := exists_unclosed (R := P S hd) (Q := P S hβ) hU hβV hX hDm
    hB.mem hc.mem hσ.mem
  obtain ⟨T', hT', hcl'⟩ := code_sections (V := M.carrier) (domains := [β]) (prod_mem hP hY)
    (by simp [hβV]) (R := fun ν ↦ ∃ s ∈ (P S hβ).P, ∃ Z ∈ names (P S hd) X,
      ν 0 = ZFSet.pair s Z ∧ (P S hβ).Le s p ∧ NamedMod U (P S hd) X ρ B Z ∧
        AppName (P S hβ) X D (ν 1) s Z) (by zfdef [hle, ha, hs])
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [(P S hβ).P, (P S hβ).le,
    TransitiveModel.powersetIn M.carrier (P S hβ).P, T, T', d]) (by
      simp [hP, hT, hT', hdV, (P S hβ).le_mem, powersetIn_mem hP])
  have hPN := hN (P S hβ).P (by simp)
  obtain ⟨w, H, hw0⟩ := exists_route_from hprop hdβ hlim hm (hN d (by simp))
    (hm.elem.2.2.1 (hN _ (by simp))) hPN (hN (P S hβ).le (by simp))
  have hdw (i : ℕ) : d ⊆ stage w i := by
    rw [← hw0]
    exact H.sequence.mono (Nat.zero_le i)
  replace hcl := hcl θ N hm (hN T (by simp))
  replace hcl' := hcl' θ N hm (hN T' (by simp))
  -- the first approximation
  obtain ⟨z, hzN, hz⟩ := hm.pick (hcl' [stage w 0] (.cons (H.info 0) .nil)) (by
    obtain ⟨K, hK, hpK⟩ := exists_generic M (P S (H.index 0)) (res_mem (H.index 0) hp)
    obtain ⟨s, hsp, -, Z, hZ, ha⟩ := (h _ (H.info 0).2 (H.index 0) (hdw 0)).exists_app hU _
      (H.sub 0) hD hB hDB (.refl hp) hK hpK hc hcg h1
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsp.mem_left, hZ.1.mem_names hX⟩,
      s, hsp.mem_left, Z, hZ.1.mem_names hX, rfl, hsp, hZ, ha⟩⟩)
  obtain ⟨-, s, -, Z, -, rfl, hsp, hZ, hsZ⟩ := ZFSet.mem_sep.mp hz
  replace hsZ : AppName (P S hβ) X D (stage w 0) s Z := hsZ
  obtain ⟨hsN, hZN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hzN
  obtain ⟨g, hg, hZg, hgc⟩ := exists_capturesMod hu hX hc hσ hζ hcg h1 hm hZN hZ.1
  -- the requirements
  let J i s := (P S hβ).Le s p ∧ (∃ k ∈ β, ZFSet.pair i k ∈ w ∧
    ∃ Z ∈ N, NamedMod U (P S hd) X ρ B Z ∧
    (∀ n ∈ ZFSet.omega.{u}, Covers (P S hβ) X s Z g n) ∧ AppName (P S hβ) X D k s Z) ∧
      ∀ n ∈ i, HitName (P S hβ) X D s g n
  have hNm := hm.elem.1
  have hgm := hg.mem
  have hw := H.mem
  have hcv := definable_covers (Q := P S hβ) hX hgm
  have hJ : Definable2 M.carrier J := by unfold J; zfdef [hle, hh, ha, hs, hcv]
  have hwk {i : ℕ} {k} (hk : ZFSet.pair (zfNat i) k ∈ w) : k = stage w i :=
    (apply_eq_of_mem (isFunction_of_isFunc H.func) hk).symm
  obtain ⟨q, hqs, hq⟩ := LabelFusion.exists_fusion H hJ (fun i K hK q hqK hq s hsN hsP hsK hJs ↦ by
    obtain ⟨hsp, ⟨k, -, hk, Z, hZN, hZ, hZg, ha⟩, -⟩ := hJs
    obtain rfl := hwk hk
    obtain ⟨r, hrN, hrs, hrK, ⟨Z', hZN', hZ', hZg', ha'⟩, hh⟩ := next_namedMod (hl := H.index (i+1))
      hu (csIter_isProper_of_shelahIH S _ (csIter_shelah_extension S hprop _))
      (hgen _ (H.info i).2 _)
      (hdw i) (H.grow i) hD hB hDB hc hσ hcg h1 (h _ (H.info i).2 _ _)
      (h _ (H.info (i+1)).2 _ _) hm hcl hgc (H.info i).1 (H.info i).2
      (H.info (i+1)).1 (H.info (i+1)).2 hsN hsp hZN hZ hZg ha hK hsK hqK hq (i+1)
    exact ⟨r, hrN, hrs, hrK, hrs.trans hsp, ⟨_, (H.info (i+1)).2, H.entry (i+1), Z', hZN', hZ',
      hZg', ha'⟩, hh⟩) hsp.mem_left hsN ⟨hsp, ⟨_, (H.info 0).2, H.entry 0, Z, hZN, hZ,
        fun n _ ↦ .of_subset fun _ h ↦ hZg h, hsZ⟩,
        fun n hn ↦ (ZFSet.notMem_empty n hn).elim⟩
  refine ⟨q, hqs.trans hsp, g, hg, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine .of_dense fun v _ hv ↦ ?_
  obtain ⟨u, huv, r, -, hur, hJr⟩ := hq (n+1) v hv
  exact ⟨u, huv, (hJr.2.2 _ (mem_zfNat_nat_iff.mpr ⟨n, by omega, rfl⟩)).below hur⟩

/-- **The Laver property modulo a P-point at limits.** If all
stages between `d` and a limit stage of a proper countable support iteration have the Laver
property modulo a P-point over stage `d`, so has the limit stage. -/
theorem ultraLaver_limit (hu : IsPPointIn M.carrier U) (hprop : CSIterAllProper M S)
    (hdβ : d ∈ β) (hdb : d ⊆ β)
    (hlim : ∀ k ∈ β, insert k k ∈ β)
    (hgen : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      Generates (M.extend _ hK).carrier U)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) (hdk : d ⊆ k), BetweenMod U S hd hk hdk) :
    BetweenMod U S hd hβ hdb := by
  intro G hG e γ he heg he1 X hX F hF hFX hFin f hf hfun hfF
  let H := {p | p ∈ (P S hd).P ∧ p ∈ G}
  have hH : IsGeneric (P S hd) H := csIter_generic_restrict S hd hβ hdb hG
  obtain ⟨c, ρ, hc, hcg, h1, hce⟩ := he.exists_root heg he1
  obtain ⟨δ, hδ⟩ := hc.mul hc
  obtain ⟨σ, hσ⟩ := hδ.mul hc
  obtain ⟨ζ, hζ⟩ := hσ.mul hc
  obtain ⟨B, hB, hBF⟩ := exists_fin hX hH hF hFX hFin
  obtain ⟨p, hp, D, hD, hDB, hs⟩ := exists_boundedTable hG hX hB.mem hf hfun
    fun n x hx ↦ (reads_restrict hB.sub).mp ((hBF n x).mpr (hfF hx))
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hsl := definable_smallMod (R := P S hd) hu.mem hX hζ.mem
  obtain ⟨q, hq, ⟨g, -, hg, hhit⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ g ∈ names (P S hd) X, SmallMod U (P S hd) X ζ g ∧
      ∀ n ∈ ZFSet.omega, HitName (P S hβ) X D q g n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, g, hg, h⟩ := exists_hitNameMod hu hprop hdβ hlim hgen h (hD.below hvp) hB hDB
        hv hc hσ hζ hcg h1
      exact ⟨q, hq.mem_left, hq, g, hg.mem_names hX, hg, h⟩)
  refine ⟨read H X g, (hg.slim hu.mem hζ hX hH).mono fun n ↦ (le_of_eq ?_).trans (hce n),
    fun z hz ↦ ?_⟩
  · ring
  · obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    exact (mem_read hg.sub).mpr ((reads_restrict hg.sub).mpr
      ((hhit n hn).captured hD hg.mem hG hfun hs hq hz))

private theorem ultraLaver_refl {β : ZFSet.{u}} (hU : ∃ A, A ∈ U) (hβ hβ' : β ∈ insert κ κ)
    (h : β ⊆ β) : BetweenMod U S hβ' hβ h := fun G hG ↦ by
  have he := extend_congr (csIter_generic_restrict S hβ' hβ h hG) hG
    (Set.ext fun p ↦ ⟨fun hp ↦ hp.2, fun hp ↦ ⟨hG.subset hp, hp⟩⟩)
  rw [he]
  exact .refl hU

/-- **The Laver property modulo a P-point in iterations.** Let `U` be a P-point which generates an
ultrafilter at all stages of a proper countable support iteration. If all iterands have the Laver
property modulo `U`, then the extension at any stage has it over the extension at any earlier
stage. -/
theorem ultraLaver_iteration (hu : IsPPointIn M.carrier U) (hprop : CSIterAllProper M S)
    (hgen : ∀ k (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      Generates (M.extend _ hK).carrier U)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        LocalizesMod U M.carrier (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier) :
    ∀ β (hβ : β ∈ insert κ κ) d (hd : d ∈ insert κ κ) (hdb : d ⊆ β),
      BetweenMod U S hd hβ hdb := by
  have hU : ∃ A, A ∈ U := ⟨_, hu.omega_mem⟩
  refine stage_induction (fun h d hd hdb ↦ ?_) (fun γ hγ h ih d hd hdb ↦ ?_)
    (fun β hβ hne hl ih d hd hdb ↦ ?_) S
  · obtain rfl : d = ∅ := ZFSet.ext fun z ↦ ⟨fun hz ↦ hdb hz, fun hz ↦
      (ZFSet.notMem_empty z hz).elim⟩
    exact ultraLaver_refl hU _ _ _
  · have hγ' := ZFSet.mem_insert_of_mem κ hγ
    rcases (csIter_isOrdinal S hd).mem_trichotomous (csIter_isOrdinal S h) with h' | rfl | h'
    · have hdγ : d ⊆ γ := by
        rcases ZFSet.mem_insert_iff.mp h' with rfl | h'
        · exact fun _ h ↦ h
        · exact (csIter_isOrdinal S hγ').isTransitive _ h'
      intro J hJ
      obtain ⟨hK, H, hH, he⟩ := exists_split_restrict hγ h hJ
      rw [he, extend_congr _ (csIter_generic_restrict S hd hγ' hdγ hK)
        (restrict_restrict_filter hdγ J)]
      have hV := (M.extend _ (csIter_generic_restrict S hd hγ' hdγ hK)).model
      have hW := (M.extend _ hK).model
      exact LocalizesMod.trans (V := (M.extend _ (csIter_generic_restrict S hd hγ' hdγ hK)).carrier)
        (W := (M.extend _ hK).carrier)
        (fun _ h _ h' ↦ hu.inter h h') hu.mem
        (subset_genericExtension _ (csIter_generic_restrict S hd hγ' hdγ hK).one_mem)
        (restrict_extension_subset hdγ hK) (ih d hd hdγ _ hK)
        (hS γ hγ _ hK H hH)
    · exact ultraLaver_refl hU _ _ _
    · exact (ZFSet.mem_irrefl _ (hdb h')).elim
  · rcases (csIter_isOrdinal S hd).mem_trichotomous (csIter_isOrdinal S hβ) with h' | rfl | h'
    · exact ultraLaver_limit hu hprop h' hdb hl (fun k _ ↦ hgen k) fun k hk hk' hdk ↦
        ih k hk hk' d hd hdk
    · exact ultraLaver_refl hU _ _ _
    · exact (ZFSet.mem_irrefl _ (hdb h')).elim

end TopologyByExample.Forcing.UltraLaver
