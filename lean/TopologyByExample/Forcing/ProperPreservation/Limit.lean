/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Found
public import TopologyByExample.Forcing.PartitionForcing.LabelFusion
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.LimitPairs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# The Laver property at limits of countable support iterations

If the extensions at all stages from `d` up to a limit stage `β` of a proper countable support
iteration have the Laver property over the extension at stage `d`, then so has the extension at
stage `β`.

Below a condition we build a decreasing sequence of conditions along a route to `β`, together
with names for slaloms of the extension at stage `d`. All these names are covered by one name `g`,
fixed in advance, which almost contains every name of a slalom in a countable elementary
submodel. The construction adapts the one for slaloms in the ground model in
`TopologyByExample.Forcing.PartitionForcing.SlalomLimit`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing

section Names

variable {M : CTM.{u}} {R : ForcingPoset M.carrier} {X Z Z' ρ σ θ N g : ZFSet.{u}} {c : ℕ → ℕ}

/-- A set of triples is a name for a slalom if it describes one in every generic extension. -/
theorem Small.of_bound (hc : Width M.carrier c ρ) (hX : X ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hs : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X))
    (h : ∀ G, IsGeneric R G → ∀ n, (slice (read G X Z) n).encard ≤ c n) :
    Small R X (Narrow M.carrier ρ) Z := by
  refine ⟨hZ, hs, fun n hn v hv ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨G, hG, hvG⟩ := exists_generic M R hv
  obtain ⟨y, hy, hyr⟩ := slice_mem (V := M.carrier) (T := read G X Z) hX read_sub
    (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (h G hG n)))
  have hP := R.P_mem
  have hle := definable_le R
  have hyV := ((mem_powersetIn hX).mp hy).1
  have hnV : zfNat.{u} n ∈ M.carrier := trans omega_mem hn
  obtain ⟨w, hw, h' | ⟨x, -, hxy, u, hu, hZu, hwu⟩, hwv⟩ := hG.meets_definable_denseBelow hvG
    (Q := fun w ↦ (∀ r ∈ R.P, R.Le r w → ∀ u ∈ R.P, ∀ x ∈ X,
      ZFSet.pair (zfNat n) (ZFSet.pair u x) ∈ Z → R.Le r u → x ∈ y) ∨
        ∃ x ∈ X, x ∉ y ∧ ∃ u ∈ R.P, ZFSet.pair (zfNat n) (ZFSet.pair u x) ∈ Z ∧ R.Le w u)
    (by zfdef [hle]) (fun v hv _ ↦ by
      by_cases h : ∀ r ∈ R.P, R.Le r v → ∀ u ∈ R.P, ∀ x ∈ X,
          ZFSet.pair (zfNat n) (ZFSet.pair u x) ∈ Z → R.Le r u → x ∈ y
      · exact ⟨v, hv, .refl hv, .inl h⟩
      · push Not at h
        obtain ⟨r, hr, hrv, u, hu, x, hx, hZ, hru, hxy⟩ := h
        exact ⟨r, hr, hrv, .inr ⟨x, hx, hxy, u, hu, hZ, hru⟩⟩)
  · refine ⟨w, hG.subset hw, hwv, y, hy, (narrow_iff hc hyV n).mpr ?_, h'⟩
    exact (Set.encard_le_encard fun x hx ↦ (hyr x).mp hx).trans (h G hG n)
  · exact (hxy ((hyr x).mpr ((mem_read hs).mpr ⟨u, hG.upward hw hu hwu, hZu⟩))).elim

/-- Names for slaloms may be regarded as names of larger width. -/
theorem Small.mono {d : ℕ → ℕ} (hc : Width M.carrier c ρ) (hd : Width M.carrier d σ)
    (hcd : ∀ n, c n ≤ d n) (hX : X ∈ M.carrier) (h : Small R X (Narrow M.carrier ρ) Z) :
    Small R X (Narrow M.carrier σ) Z :=
  .of_bound hd hX h.mem h.sub fun _ hG n ↦
    ((h.slim hc hX hG).bound n).trans (by exact_mod_cast hcd n)

/-- The name `g` almost contains every name in `N` for a slalom of width `σ`. -/
@[expose] def NCaptures (R : ForcingPoset M.carrier) (N X σ g : ZFSet.{u}) : Prop :=
  ∀ T ∈ N, Small R X (Narrow M.carrier σ) T → ∃ m : ℕ, ∀ n, m ≤ n → ∀ a,
    ZFSet.pair (zfNat n) a ∈ T → ZFSet.pair (zfNat n) a ∈ g

/-- A single name for a slalom of width `c ^ 4` contains a given one and almost contains all those
of width `c ^ 3` in a countable submodel. -/
theorem exists_ncaptures {ζ : ZFSet.{u}} (hX : X ∈ M.carrier) (hc : Width M.carrier c ρ)
    (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ)
    (hζ : Width M.carrier (fun n ↦ c n * c n * c n * c n) ζ) (hcg : Grows c)
    (h1 : ∀ n, 1 ≤ c n) (hm : Model M.carrier θ N) (hZN : Z ∈ N)
    (hZ : Small R X (Narrow M.carrier ρ) Z) :
    ∃ g, Small R X (Narrow M.carrier ζ) g ∧ Z ⊆ g ∧ NCaptures R N X σ g := by
  have hN := hm.elem.1
  have hZm := hZ.mem
  have hρ := hc.mem
  have hs := definable_small (Q := R) hX (definable_narrow hσ.mem)
  let E := ZFSet.sep (Small R X (Narrow M.carrier σ)) N
  have hE : E ∈ M.carrier := sep_mem_of_definable hs hN
  have hZE : Z ∈ E := ZFSet.mem_sep.mpr ⟨hZN, hZ.mono hc hσ (fun n ↦ by nlinarith [h1 n]) hX⟩
  have hinj : HasInjectionIn M.carrier E ZFSet.omega :=
    hasInjectionIn_trans hE hN omega_mem
    (hasInjectionIn_of_subset hE ZFSet.sep_subset) hm.elem.2.1
  obtain ⟨e, he, hef, hen⟩ := hasSurjectionIn_of_hasInjectionIn hE omega_mem hZE hinj
  let F n x := ZFSet.pair n x ∈ Z ∨ ∃ i ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ZFSet.pair n a ∈ ρ ∧ insert i i ∈ a ∧ ∃ T ∈ E, ZFSet.pair i T ∈ e ∧ ZFSet.pair n x ∈ T
  let g := ZFSet.pairSep F ZFSet.omega (ZFSet.prod R.P X)
  have hg : g ∈ M.carrier := pairSep_mem (by unfold F; zfdef) omega_mem (prod_mem R.P_mem hX)
  have hi {n x} : ZFSet.pair n x ∈ g ↔ n ∈ ZFSet.omega ∧ x ∈ ZFSet.prod R.P X ∧ F n x := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  have hgs : g ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X) := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  have hEs {T} (hT : T ∈ E) := (ZFSet.mem_sep.mp hT).2
  refine ⟨g, .of_bound hζ hX hg hgs fun G hG n ↦ ?_, fun z hz ↦ ?_, fun T hTN hT ↦ ?_⟩
  · have hsub : slice (read G X g) n ⊆ slice (read G X Z) n ∪
        ⋃ i ∈ Finset.range (c n - 1), slice (read G X (apply e (zfNat i))) n := fun x hx ↦ by
      obtain ⟨u, hu, h⟩ := (mem_read hgs).mp hx
      obtain ⟨-, -, h | ⟨i, hi, a, -, ha, hia, T, hTE, hT, h⟩⟩ := hi.mp h
      · exact .inl ((mem_read hZ.sub).mpr ⟨u, hu, h⟩)
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain rfl := hc.eq ha
        obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) hT
        obtain ⟨m, hm, hme⟩ := mem_zfNat_nat_iff.mp hia
        obtain rfl : i + 1 = m := zfNat_injective hme
        exact .inr (Set.mem_biUnion (x := i) (Finset.mem_range.mpr (by omega))
          ((mem_read (hEs hTE).sub).mpr ⟨u, hu, h⟩))
    refine (Set.encard_le_encard hsub).trans ((Set.encard_union_le _ _).trans
      ((add_le_add ((hZ.slim hc hX hG).bound n)
        (encard_biUnion_le _ _ (d := (c n * c n * c n : ℕ)) fun i _ ↦
          ((hEs (apply_mem_codomain hef (zfNat_mem_omega i))).slim hσ hX hG).bound n)).trans ?_))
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

end Names

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β d k l s p q X D B Z ρ σ θ N g w : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hl : l ∈ insert κ κ} {hd : d ∈ insert κ κ} {G : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- An approximation in `N` at stage `k` by a name covered by `g` extends to one at stage `l`
which puts the values below `i` into `g`. -/
theorem next_named (hdk : d ⊆ k) (hkl : k ⊆ l) (hD : Table (P S hβ) p X D)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hDB : Bounded (P S hβ) D B)
    (hc : Width M.carrier c ρ) (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ)
    (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n) (hLk : LaverBetween S hd hk hdk)
    (hLl : LaverBetween S hd hl fun _ hx ↦ hkl (hdk hx))
    (hm : Model M.carrier θ N) (hcl : NClosed N (P S hd) (P S hβ) β D ρ σ X B)
    (hgc : NCaptures (P S hd) N X σ g)
    (hkN : k ∈ N) (hkβ : k ∈ β) (hlN : l ∈ N) (hlβ : l ∈ β) (hsN : s ∈ N) (hs : (P S hβ).Le s p)
    (hZN : Z ∈ N) (hZ : Named (P S hd) X ρ B Z)
    (hZg : ∀ n ∈ ZFSet.omega, Covers (P S hβ) X s Z g n) (ha : AppName (P S hβ) X D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (hqG : q ∈ G)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (i : ℕ) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ (∃ Z' ∈ N, Named (P S hd) X ρ B Z' ∧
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
  obtain ⟨u, huG, hu⟩ := exists_nfound hdk hkl hlb hD hB hc hσ hcg h1 hLk hs.mem_left
    (csIter_mem_M S hl) hZ.1.mem hG
    (exists_ncand hdk hkl hlb hD hB hDB hc hcg h1 hLl hs hZ ha hG hg)
  have hdown {t v} (h : NFound (P S hd) (P S hβ) D ρ σ X B k l s Z t)
      (hv : (P S hβ).Le v t) : NFound (P S hd) (P S hβ) D ρ σ X B k l s Z v := by
    obtain ⟨T, hT, hTs, h⟩ := h
    exact ⟨T, hT, hTs, fun j hj x hx hxk hxv ↦ h j hj x hx hxk (hxv.trans hv)⟩
  obtain ⟨t, htG, ht⟩ := generic_meets_dense_inter_submodel _ hm.elem.1 (hm.trans hF) hF
    (fun t ht ↦ hpre.mpr ⟨(ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2.1⟩) (fun v hv ↦ by
      by_cases h : ∃ t, (P S hk).Le t v ∧ NFound (P S hd) (P S hβ) D ρ σ X B k l s Z t
      · obtain ⟨t, ht, h⟩ := h
        have h' := hpre.mp ht.mem_left
        exact ⟨t, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inl h⟩, ht⟩
      · have h' := hpre.mp hv
        refine ⟨v, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inr fun t ht htk htv hf ↦ h ⟨t, ?_, hf⟩⟩,
          .refl hv⟩
        exact (csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨ht, htk⟩) hv).mp htv) hq hG hqG
  obtain ⟨ht, htN⟩ := ZFSet.mem_inter.mp ht
  obtain ⟨htP, htk, ht⟩ := ZFSet.mem_sep.mp ht
  have htf : NFound (P S hd) (P S hβ) D ρ σ X B k l s Z t := by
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
  replace hTg : NGood (P S hd) (P S hβ) D ρ X B k l s Z T t := hTg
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
  have hvm : NMeet (P S hd) (P S hβ) D ρ X B k l s Z T (zfNat j) v := by
    refine hv.resolve_left fun h ↦ h ?_
    obtain ⟨x, hx, hxv, hxt⟩ := hG.directed hvG htG
    exact ⟨x, (hpre.mp (hG.subset hx)).1, lift_le hβ hkb hxv, lift_le hβ hkb hxt⟩
  -- the candidate
  obtain ⟨z, hzN, hz⟩ := hm.pick (hcl.pair [k, l, s, Z, T, zfNat j, v] (.cons ⟨hkN, hkβ⟩
    (.cons ⟨hlN, hlβ⟩ (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ (.cons ⟨hTN, hTY⟩
      (.cons ⟨hjN, zfNat_mem_omega j⟩ (.cons ⟨hvN, hvP⟩ .nil)))))))) (by
      obtain ⟨r, hr, Z', hZ', h⟩ := hvm
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hZ'⟩, r, hr, Z', hZ', rfl, h⟩⟩)
  obtain ⟨-, r, hr, Z', hZ', rfl, ⟨hvr, hrv⟩, ⟨hrs, hZs, hra, hold⟩, hbig⟩ := ZFSet.mem_sep.mp hz
  replace hvr : (P S hβ).Le v (restrict r k) := hvr
  replace hrv : (P S hβ).Le r v := hrv
  replace hrs : (P S hβ).Le r s := hrs
  replace hra : AppName (P S hβ) X D l r Z' := hra
  obtain ⟨hrN, hZN'⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hzN
  refine ⟨r, hrN, hrs, hG.upward hvG (res_mem hk hr) ((csIter_le_iff_of_mem S hk hβ hkb
    (hG.subset hvG) (res_mem hk hr)).mp hvr), ⟨Z', hZN', hZs, fun n hn ↦ ?_, hra⟩, fun n hn ↦ ?_⟩
  · by_cases h : Thr ρ (zfNat j) n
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

/-- Over a limit stage, a submodel containing the poset and an earlier stage `d` has a route
starting at `d`. -/
theorem exists_route_from (hp : CSIterAllProper M S) (hdβ : d ∈ β)
    (hl : ∀ k ∈ β, insert k k ∈ β) (hm : Model M.carrier θ N) (hdN : d ∈ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N) :
    ∃ w, LabelFusion.Route S hβ θ N w ∧ stage w 0 = d := by
  obtain ⟨w, hw, hwf, h0, hi, hc⟩ := csIter_limit_cofinal_seq hm.mem hm.regular hm.omega hm.elem
    (csIter_mem_M S hβ) (csIter_isOrdinal S hβ) hl hdβ hdN
  exact ⟨w, ⟨hp, hm, hpow, hP, hL, hw, hwf, hi, hc⟩, h0⟩

/-- Below every condition some name for a slalom is hit by a bounded table. -/
theorem exists_hitName (hprop : CSIterAllProper M S) (hdβ : d ∈ β)
    (hlim : ∀ k ∈ β, insert k k ∈ β)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) (hdk : d ⊆ k), LaverBetween S hd hk hdk)
    (hD : Table (P S hβ) p X D) (hB : Small (P S hd) X (FinIn M.carrier) B)
    (hDB : Bounded (P S hβ) D B) (hp : p ∈ (P S hβ).P) {ζ : ZFSet.{u}}
    (hc : Width M.carrier c ρ) (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ)
    (hζ : Width M.carrier (fun n ↦ c n * c n * c n * c n) ζ)
    (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n) :
    ∃ q, (P S hβ).Le q p ∧ ∃ g, Small (P S hd) X (Narrow M.carrier ζ) g ∧
      ∀ n ∈ ZFSet.omega, HitName (P S hβ) X D q g n := by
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
  have hs := definable_named (R := P S hd) hX hc.mem hB.mem
  obtain ⟨T, hT, hcl⟩ := exists_nclosed (R := P S hd) (Q := P S hβ) hβV hX hDm hB.mem hc.mem hσ.mem
  obtain ⟨T', hT', hcl'⟩ := code_sections (V := M.carrier) (domains := [β]) (prod_mem hP hY)
    (by simp [hβV]) (R := fun ν ↦ ∃ s ∈ (P S hβ).P, ∃ Z ∈ names (P S hd) X,
      ν 0 = ZFSet.pair s Z ∧ (P S hβ).Le s p ∧ Named (P S hd) X ρ B Z ∧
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
    obtain ⟨s, hsp, -, Z, hZ, ha⟩ := (h _ (H.info 0).2 (H.index 0) (hdw 0)).exists_app _ (H.sub 0)
      hD hB hDB (.refl hp) hK hpK hc hcg h1
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsp.mem_left, hZ.1.mem_names hX⟩,
      s, hsp.mem_left, Z, hZ.1.mem_names hX, rfl, hsp, hZ, ha⟩⟩)
  obtain ⟨-, s, -, Z, -, rfl, hsp, hZ, hsZ⟩ := ZFSet.mem_sep.mp hz
  replace hsZ : AppName (P S hβ) X D (stage w 0) s Z := hsZ
  obtain ⟨hsN, hZN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hzN
  obtain ⟨g, hg, hZg, hgc⟩ := exists_ncaptures hX hc hσ hζ hcg h1 hm hZN hZ.1
  -- the requirements
  let J i s := (P S hβ).Le s p ∧ (∃ k ∈ β, ZFSet.pair i k ∈ w ∧ ∃ Z ∈ N, Named (P S hd) X ρ B Z ∧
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
    obtain ⟨r, hrN, hrs, hrK, ⟨Z', hZN', hZ', hZg', ha'⟩, hh⟩ := next_named (hl := H.index (i+1))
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

/-- **The Laver property at limits.** If all stages between `d` and a limit stage of a proper
countable support iteration have the Laver property over stage `d`, so has the limit stage. -/
theorem laver_limit (hprop : CSIterAllProper M S) (hdβ : d ∈ β) (hdb : d ⊆ β)
    (hlim : ∀ k ∈ β, insert k k ∈ β)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) (hdk : d ⊆ k), LaverBetween S hd hk hdk) :
    LaverBetween S hd hβ hdb := by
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
  have hsl := definable_small (Q := P S hd) hX (definable_narrow hζ.mem)
  obtain ⟨q, hq, ⟨g, -, hg, hhit⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ g ∈ names (P S hd) X, Small (P S hd) X (Narrow M.carrier ζ) g ∧
      ∀ n ∈ ZFSet.omega, HitName (P S hβ) X D q g n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, g, hg, h⟩ := exists_hitName hprop hdβ hlim h (hD.below hvp) hB hDB hv hc hσ
        hζ hcg h1
      exact ⟨q, hq.mem_left, hq, g, hg.mem_names hX, hg, h⟩)
  refine ⟨read H X g, (hg.slim hζ hX hH).mono fun n ↦ (le_of_eq ?_).trans (hce n), fun z hz ↦ ?_⟩
  · ring
  · obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    exact (mem_read hg.sub).mpr ((reads_restrict hg.sub).mpr
      ((hhit n hn).captured hD hg.mem hG hfun hs hq hz))

end TopologyByExample.Forcing.ProperPreservation
