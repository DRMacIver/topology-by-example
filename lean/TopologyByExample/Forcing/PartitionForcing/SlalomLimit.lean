/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.SlalomStep
public import TopologyByExample.Forcing.PartitionForcing.LabelFusion
import TopologyByExample.Forcing.PPoint.LimitPairs
import Mathlib.Tactic.Linarith

/-!
# The slalom property at limits of countable support iterations

If the extensions at all earlier stages of a proper countable support iteration have the slalom
property, then so has the extension at a limit stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit PPointLimit.Setup

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l s p q X D Z ρ θ N g w : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hl : l ∈ insert κ κ} {G : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- The slalom `g` almost contains every slalom of `N` of width `d`. -/
def Captures (M : CTM.{u}) (N X g : ZFSet.{u}) (d : ℕ → ℕ) : Prop :=
  ∀ T ∈ N, Slim M.carrier X d T → ∃ m, ∀ n, m ≤ n → slice T n ⊆ slice g n

/-- An approximation in `N` at stage `k` by a slalom contained in `g` extends to one at stage `l`
which puts the values below `i` into `g`. -/
theorem next_app (hkb : k ⊆ β) (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hc : Width M.carrier c ρ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hslk : ∀ K (hK : IsGeneric (P S hk) K), Slalom M.carrier (M.extend _ hK).carrier)
    (hsl : ∀ K (hK : IsGeneric (P S hl) K), Slalom M.carrier (M.extend _ hK).carrier)
    (hm : Model M.carrier θ N) (hcl : Closed N (P S hβ) β D ρ X
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod ZFSet.omega X)) c
      (fun n ↦ c n * c n * c n))
    (hgc : Captures M N X g (fun n ↦ c n * c n * c n))
    (hkN : k ∈ N) (hkβ : k ∈ β) (hlN : l ∈ N) (hlβ : l ∈ β) (hsN : s ∈ N) (hs : (P S hβ).Le s p)
    (hZN : Z ∈ N) (hZ : Slim M.carrier X c Z) (hZg : Z ⊆ g) (ha : App (P S hβ) D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (hqG : q ∈ G)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (i : ℕ) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ (∃ Z' ∈ N, Slim M.carrier X c Z' ∧ Z' ⊆ g ∧
      App (P S hβ) D l r Z') ∧ ∀ n ∈ zfNat i, Hit (P S hβ) D r g n := by
  have hX := hD.set
  have hYs {Z} {d : ℕ → ℕ} (h : Slim M.carrier X d Z) := h.mem_powerset hX
  have hpre {t} := prefix_iff (S := S) (hβ := hβ) (t := t) hk hkb
  have hdown {t v} (h : Found (P S hβ) D ρ X c (fun n ↦ c n * c n * c n) k l s Z t)
      (hv : (P S hβ).Le v t) : Found (P S hβ) D ρ X c (fun n ↦ c n * c n * c n) k l s Z v := by
    obtain ⟨T, hT, hTs, h⟩ := h
    exact ⟨T, hT, hTs, fun j hj x hx hxk hxv ↦ h j hj x hx hxk (hxv.trans hv)⟩
  -- a good condition in the submodel
  have hF := hcl.first [k, l, s, Z] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hlN, hlβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hYs hZ⟩ .nil))))
  obtain ⟨u, huG, hu⟩ := exists_found hkb hD hc hcg h1 hslk hs.mem_left (csIter_mem_M S hl)
    hZ.mem hG
    (exists_cand hkb hlb hD hc hcg h1 hsl hs hZ ha hG hg)
  obtain ⟨t, htG, ht⟩ := generic_meets_dense_inter_submodel _ hm.elem.1 (hm.trans hF) hF
    (fun t ht ↦ hpre.mpr ⟨(ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2.1⟩) (fun v hv ↦ by
      by_cases h : ∃ t, (P S hk).Le t v ∧
          Found (P S hβ) D ρ X c (fun n ↦ c n * c n * c n) k l s Z t
      · obtain ⟨t, ht, h⟩ := h
        have h' := hpre.mp ht.mem_left
        exact ⟨t, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inl h⟩, ht⟩
      · have h' := hpre.mp hv
        refine ⟨v, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inr fun t ht htk htv hf ↦ h ⟨t, ?_, hf⟩⟩,
          .refl hv⟩
        exact (csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨ht, htk⟩) hv).mp htv) hq hG hqG
  obtain ⟨ht, htN⟩ := ZFSet.mem_inter.mp ht
  obtain ⟨htP, htk, ht⟩ := ZFSet.mem_sep.mp ht
  have htf : Found (P S hβ) D ρ X c (fun n ↦ c n * c n * c n) k l s Z t := by
    refine ht.resolve_right fun h ↦ ?_
    obtain ⟨v, hv, hvt, hvu⟩ := hG.directed htG huG
    have h' := hpre.mp (hG.subset hv)
    exact h v h'.1 h'.2 (lift_le hβ hkb hvt)
      (hdown hu (lift_le hβ hkb hvu))
  -- the slalom
  obtain ⟨T, hTN, hT⟩ := hm.pick (hcl.slalom [k, l, s, Z, t] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hlN, hlβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hYs hZ⟩ (.cons ⟨htN, htP⟩ .nil)))))) (by
      obtain ⟨T, hT, h⟩ := htf
      exact ⟨T, ZFSet.mem_sep.mpr ⟨hT, h⟩⟩)
  obtain ⟨hTY, hTs, hTg⟩ := ZFSet.mem_sep.mp hT
  replace hTg : Good (P S hβ) D ρ X c k l s Z T t := hTg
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
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hYs hZ⟩ (.cons ⟨hTN, hTY⟩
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
  have hvm : Meet (P S hβ) D ρ X c k l s Z T (zfNat j) v := by
    refine hv.resolve_left fun h ↦ h ?_
    obtain ⟨x, hx, hxv, hxt⟩ := hG.directed hvG htG
    exact ⟨x, (hpre.mp (hG.subset hx)).1, lift_le hβ hkb hxv, lift_le hβ hkb hxt⟩
  -- the candidate
  obtain ⟨z, hzN, hz⟩ := hm.pick (hcl.pair [k, l, s, Z, T, zfNat j, v] (.cons ⟨hkN, hkβ⟩
    (.cons ⟨hlN, hlβ⟩ (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hYs hZ⟩ (.cons ⟨hTN, hTY⟩
      (.cons ⟨hjN, zfNat_mem_omega j⟩ (.cons ⟨hvN, hvP⟩ .nil)))))))) (by
      obtain ⟨r, hr, Z', hZ', h⟩ := hvm
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hZ'⟩, r, hr, Z', hZ', rfl, h⟩⟩)
  obtain ⟨-, r, hr, Z', hZ', rfl, hvr, ⟨hrs, hZs, hra, hold⟩, hbig⟩ := ZFSet.mem_sep.mp hz
  replace hvr : (P S hβ).Le v (restrict r k) := hvr
  replace hrs : (P S hβ).Le r s := hrs
  replace hra : App (P S hβ) D l r Z' := hra
  obtain ⟨hrN, hZN'⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hzN
  refine ⟨r, hrN, hrs, hG.upward hvG (res_mem hk hr) ((csIter_le_iff_of_mem S hk hβ hkb
    (hG.subset hvG) (res_mem hk hr)).mp hvr), ⟨Z', hZN', hZs, fun z hz ↦ ?_, hra⟩, fun n hn ↦ ?_⟩
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hZs.sub hz)
    by_cases h : Thr ρ (zfNat j) n
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact hn₀ n ((le_max_left _ _).trans (hj n h)) (hbig _ hn h x hx hz)
    · exact hZg ((hold n hn h).2 x hx hz)
  · obtain ⟨n, hni, rfl⟩ := mem_zfNat_nat_iff.mp hn
    refine ((hold _ (zfNat_mem_omega n) fun h ↦ ?_).1).enlarge fun x hx ↦ hZg hx
    exact absurd ((le_max_right _ _).trans (hj n h)) (not_le.mpr hni)

/-- A single slalom of width `c ^ 4` contains a given one and almost contains all those of a
countable family of slaloms of width `c ^ 3`. -/
theorem exists_captures (hX : X ∈ M.carrier) (hc : Width M.carrier c ρ) (hcg : Grows c)
    (h1 : ∀ n, 1 ≤ c n) (hm : Model M.carrier θ N) (hZN : Z ∈ N) (hZ : Slim M.carrier X c Z) :
    ∃ g, Slim M.carrier X (fun n ↦ c n ^ 4) g ∧ Z ⊆ g ∧
      Captures M N X g (fun n ↦ c n * c n * c n) := by
  have hN := hm.elem.1
  have hY := powersetIn_mem (M := M.carrier) (prod_mem omega_mem hX)
  have hZm := hZ.mem
  have hρ := hc.mem
  obtain ⟨δ, hδ⟩ := hc.mul hc
  obtain ⟨ε, hε⟩ := hδ.mul hc
  have hs := definable_slim hε hX
  let E := ZFSet.sep (Slim M.carrier X (fun n ↦ c n * c n * c n)) N
  have hE : E ∈ M.carrier := sep_mem_of_definable hs hN
  have hZE : Z ∈ E := ZFSet.mem_sep.mpr ⟨hZN, hZ.mono fun n ↦ by nlinarith [h1 n]⟩
  have hinj : HasInjectionIn M.carrier E ZFSet.omega :=
    hasInjectionIn_trans hE hN omega_mem
    (hasInjectionIn_of_subset hE ZFSet.sep_subset) hm.elem.2.1
  obtain ⟨e, he, hef, hen⟩ := hasSurjectionIn_of_hasInjectionIn hE omega_mem hZE hinj
  let R n x := ZFSet.pair n x ∈ Z ∨ ∃ i ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ZFSet.pair n a ∈ ρ ∧ insert i i ∈ a ∧ ∃ T ∈ E, ZFSet.pair i T ∈ e ∧ ZFSet.pair n x ∈ T
  let g := ZFSet.pairSep R ZFSet.omega X
  have hg : g ∈ M.carrier := pairSep_mem (by unfold R; zfdef) omega_mem hX
  have hi {n x} : ZFSet.pair n x ∈ g ↔ n ∈ ZFSet.omega ∧ x ∈ X ∧ R n x := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  have hEs {T} (hT : T ∈ E) := (ZFSet.mem_sep.mp hT).2
  refine ⟨g, ⟨hg, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun z hz ↦ ?_, fun T hTN hT ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have hsub : slice g n ⊆ slice Z n ∪
        ⋃ i ∈ Finset.range (c n - 1), slice (apply e (zfNat i)) n := fun x hx ↦ by
      obtain ⟨-, -, h | ⟨i, hi, a, -, ha, hia, T, -, hT, h⟩⟩ := hi.mp hx
      · exact .inl h
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain rfl := hc.eq ha
        obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) hT
        obtain ⟨m, hm, hme⟩ := mem_zfNat_nat_iff.mp hia
        obtain rfl : i + 1 = m := zfNat_injective hme
        exact .inr (Set.mem_biUnion (x := i) (Finset.mem_range.mpr (by omega)) h)
    refine (Set.encard_le_encard hsub).trans ((Set.encard_union_le _ _).trans
      ((add_le_add (hZ.bound n) (encard_biUnion_le _ _ (d := (c n * c n * c n : ℕ)) fun i _ ↦
        (hEs (apply_mem_codomain hef (zfNat_mem_omega i))).bound n)).trans ?_))
    rw [Finset.card_range]
    norm_cast
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' (h1 n)
    rw [hm, Nat.add_sub_cancel]
    nlinarith [Nat.zero_le m, Nat.zero_le (m*m), Nat.zero_le (m*m*m)]
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hZ.sub hz)
    exact hi.mpr ⟨hn, hx, .inl hz⟩
  · have hTE : T ∈ E := ZFSet.mem_sep.mpr ⟨hTN, hT⟩
    obtain ⟨i, hiω, hiT⟩ := hen T hTE
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiω
    obtain ⟨m, hm⟩ := hcg (i+2)
    refine ⟨m, fun n hn x hx ↦ hi.mpr ⟨zfNat_mem_omega n, (ZFSet.pair_mem_prod.mp (hT.sub hx)).2,
      .inr ⟨_, hiω, _, zfNat_mem_omega _, hc.val n, ?_, T, hTE, hiT, hx⟩⟩⟩
    exact mem_zfNat_nat_iff.mpr ⟨i+1, hm n hn, rfl⟩

/-- **Slaloms at limits.** The slalom property is preserved at limit stages of a proper
countable support iteration. -/
theorem slalom_limit (hprop : CSIterAllProper M S) (hne : β ≠ ∅) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      Slalom M.carrier (M.extend _ hK).carrier)
    (hG : IsGeneric (P S hβ) G) : Slalom M.carrier (M.extend _ hG).carrier := by
  refine slalom_of_hit hG fun d γ hd hdg hd1 X p D hD hp ↦ ?_
  obtain ⟨c, ρ, hc, hcg, h1, hcd⟩ := hd.exists_root hdg hd1
  obtain ⟨δ, hδ⟩ := hc.mul hc
  obtain ⟨ε, hε⟩ := hδ.mul hc
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hβV := csIter_mem_M S hβ
  have hpV : p ∈ M.carrier := trans hP hp
  have hY := powersetIn_mem (M := M.carrier) (prod_mem omega_mem hX)
  have hle := definable_le (P S hβ)
  have hh := hD.definable_hit
  have ha := hD.definable_app
  have hs := definable_slim hc hX
  obtain ⟨T, hT, hcl⟩ := hD.exists_code hβV hc hε
  obtain ⟨T', hT', hcl'⟩ := code_sections (V := M.carrier) (domains := [β]) (prod_mem hP hY)
    (by simp [hβV]) (R := fun ν ↦ ∃ s ∈ (P S hβ).P, ∃ Z ∈ TransitiveModel.powersetIn M.carrier
      (ZFSet.prod ZFSet.omega X), ν 0 = ZFSet.pair s Z ∧ (P S hβ).Le s p ∧ Slim M.carrier X c Z ∧
        App (P S hβ) D (ν 1) s Z) (by zfdef [hle, ha, hs])
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [(P S hβ).P, (P S hβ).le,
    TransitiveModel.powersetIn M.carrier (P S hβ).P, T, T']) (by
      simp [hP, hT, hT', (P S hβ).le_mem, powersetIn_mem hP])
  have hPN := hN (P S hβ).P (by simp)
  obtain ⟨w, H⟩ := LabelFusion.Route.exists_route hprop hne hlim hm
    (hm.elem.2.2.1 (hN _ (by simp))) hPN (hN (P S hβ).le (by simp))
  replace hcl := hcl θ N hm (hN T (by simp))
  replace hcl' := hcl' θ N hm (hN T' (by simp))
  -- the first approximation
  obtain ⟨z, hzN, hz⟩ := hm.pick (hcl' [stage w 0] (.cons (H.info 0) .nil)) (by
    obtain ⟨K, hK, hpK⟩ := exists_generic M (P S (H.index 0)) (res_mem (H.index 0) hp)
    obtain ⟨s, hsp, -, Z, hZ, ha⟩ := (h _ (H.info 0).2 (H.index 0) K hK).exists_app (H.sub 0) hD
      (.refl hp) hK hpK hc hcg h1
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsp.mem_left, hZ.mem_powerset hX⟩,
      s, hsp.mem_left, Z, hZ.mem_powerset hX, rfl, hsp, hZ, ha⟩⟩)
  obtain ⟨-, s, -, Z, -, rfl, hsp, hZ, hsZ⟩ := ZFSet.mem_sep.mp hz
  replace hsZ : App (P S hβ) D (stage w 0) s Z := hsZ
  obtain ⟨hsN, hZN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hzN
  obtain ⟨g, hg, hZg, hgc⟩ := exists_captures hX hc hcg h1 hm hZN hZ
  -- the requirements
  let J i s := (P S hβ).Le s p ∧ (∃ k ∈ β, ZFSet.pair i k ∈ w ∧ ∃ Z ∈ N, Slim M.carrier X c Z ∧
    Z ⊆ g ∧ App (P S hβ) D k s Z) ∧ ∀ n ∈ i, Hit (P S hβ) D s g n
  have hNm := hm.elem.1
  have hgm := hg.mem
  have hw := H.mem
  have hJ : Definable2 M.carrier J := by unfold J; zfdef [hle, hh, ha, hs]
  have hwk {i : ℕ} {k} (hk : ZFSet.pair (zfNat i) k ∈ w) : k = stage w i :=
    (apply_eq_of_mem (isFunction_of_isFunc H.func) hk).symm
  obtain ⟨q, hqs, hq⟩ := LabelFusion.exists_fusion H hJ (fun i K hK q hqK hq s hsN hsP hsK hJs ↦ by
    obtain ⟨hsp, ⟨k, -, hk, Z, hZN, hZ, hZg, ha⟩, -⟩ := hJs
    obtain rfl := hwk hk
    obtain ⟨r, hrN, hrs, hrK, ⟨Z', hZN', hZ', hZg', ha'⟩, hh⟩ := next_app (hl := H.index (i+1))
      (H.sub i) (H.sub (i+1)) hD hc
      hcg h1 (h _ (H.info i).2 _) (h _ (H.info (i+1)).2 _) hm hcl hgc (H.info i).1 (H.info i).2
      (H.info (i+1)).1 (H.info (i+1)).2 hsN hsp hZN hZ hZg ha hK hsK hqK hq (i+1)
    exact ⟨r, hrN, hrs, hrK, hrs.trans hsp, ⟨_, (H.info (i+1)).2, H.entry (i+1), Z', hZN', hZ',
      hZg', ha'⟩, hh⟩) hsp.mem_left hsN ⟨hsp, ⟨_, (H.info 0).2, H.entry 0, Z, hZN, hZ, hZg, hsZ⟩,
        fun n hn ↦ (ZFSet.notMem_empty n hn).elim⟩
  refine ⟨q, hqs.trans hsp, g, hg.mono hcd, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine .of_dense fun v hv ↦ ?_
  obtain ⟨u, huv, r, -, hur, hJr⟩ := hq (n+1) v hv
  exact ⟨u, huv, (hJr.2.2 _ (mem_zfNat_nat_iff.mpr ⟨n, by omega, rfl⟩)).below hur⟩

end TopologyByExample.Forcing.PartitionForcing
