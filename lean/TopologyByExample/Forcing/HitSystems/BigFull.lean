/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.BigLinks
public import TopologyByExample.Forcing.HitSystems.GoodSteps
import TopologyByExample.Forcing.FilterMiller.Souslin
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# The forcing with big families keeps full systems of neighbourhoods

Let a family of finite sets be given which has members passing any test below all conditions, and
let a condition belong to a countable elementary submodel. A neighbourhood of a point outside the
submodel contains neighbourhoods of late points of the submodel. So one can choose in the
submodel a sequence of links whose nodes put sets near the given point into the family, and its
limit is an extension with the same stem all of whose nodes above the stem do this.

By elementarity such extensions exist in a larger submodel for all its conditions and for
neighbourhoods inside countably many given ones. A skeleton then treats a sequence of
neighbourhoods which contains one inside each neighbourhood of a late point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel SubOstaszewski PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A E Z c : ZFSet.{u}} {p : Pre}
  {o : Finset ℕ} {κ : Bool}

/-- The relation between neighbourhoods and the members of `A` which they contain. -/
private noncomputable def nearGraph (V : Set ZFSet.{u}) [TransitiveModel V] (Z A : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun c F ↦ ∃ y ∈ aleph1In V, ∃ k ∈ ZFSet.omega.{u}, c = ZFSet.pair y k ∧
    Near Z y k F) (ZFSet.prod (aleph1In V) ZFSet.omega) A

private theorem nearGraph_mem (hZ : Z ∈ V) (hA : A ∈ V) : nearGraph V Z A ∈ V := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hn := definable_near hZ
  exact pairSep_mem (by zfdef [hn]) (prod_mem h1 hω) hA

private theorem mem_nearGraph {y k F : ZFSet.{u}} (hy : y ∈ aleph1In V)
    (hk : k ∈ ZFSet.omega.{u}) :
    ZFSet.pair (ZFSet.pair y k) F ∈ nearGraph V Z A ↔ F ∈ A ∧ Near Z y k F := by
  refine pair_mem_pairSep.trans ⟨?_, fun ⟨hF, h⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hk⟩, hF, y, hy, k, hk, rfl, h⟩⟩
  rintro ⟨-, hF, y', -, k', -, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hF, h⟩

/-- All parts of `d` above nodes other than `t` put a member near `c` into the family. -/
private def All (V : Set ZFSet.{u}) [TransitiveModel V] (Z A E c : ZFSet.{u}) (t : Finset ℕ)
    (d : Pre) : Prop :=
  ∀ s ∈ d.S, s ≠ t → FiniteNorm.Put (nearGraph V Z A) A E c (above s d)

private theorem def_all (hZ : Z ∈ V) (hA : A ∈ V) (hE : E ∈ V)
    {f : (ℕ → ZFSet.{u}) → ZFSet.{u}} {g : (ℕ → ZFSet.{u}) → Finset ℕ}
    {P : (ℕ → ZFSet.{u}) → Pre} (hf : DefTerm V f) (hg : Term V g) (hP : PTerm V P) :
    DefinablePred V (fun ρ ↦ All V Z A E (f ρ) (g ρ) (P ρ)) := by
  have h : DefinablePred V (fun ρ ↦ FiniteNorm.Put (nearGraph V Z A) A E (f fun n ↦ ρ (n + 1))
      (above (de (Finset ℕ) (ρ 0)) (P fun n ↦ ρ (n + 1)))) :=
    def_put (nearGraph_mem hZ hA) hA hE hf.shift (.above (.ofDef (.var 0)) hP.shift)
  unfold All
  pdef [hP, hg, h]

/-- Neighbourhoods inside a neighbourhood have fewer members of `A`. -/
private theorem put_near {x m y k : ZFSet.{u}} {C : Pre} (hx : x ∈ aleph1In V)
    (hm : m ∈ ZFSet.omega.{u}) (hy : y ∈ aleph1In V) (hk : k ∈ ZFSet.omega.{u})
    (h : ∀ v, Nb Z y k v → Nb Z x m v)
    (hC : FiniteNorm.Put (nearGraph V Z A) A E (ZFSet.pair y k) C) :
    FiniteNorm.Put (nearGraph V Z A) A E (ZFSet.pair x m) C :=
  hC.mono fun _ _ hF ↦
    let ⟨hF, h'⟩ := (mem_nearGraph hy hk).mp hF
    (mem_nearGraph hx hm).mpr ⟨hF, fun v hv ↦ h v (h' v hv)⟩

/-- **Extensions with the same stem near late points.** After some countable ordinal, for each point
and each neighbourhood there is an extension with the same stem such that all parts above
longer nodes put a member contained in the neighbourhood into the family. -/
private theorem exists_bound_all (hZ : Z ∈ V) (hs : IsDenseSystemIn V Z) (hf : IsFullIn V Z)
    (hA : A ∈ V) (hAs : A ⊆ finSets V) (hAi : IsKind V κ A) (hE : IsFamily (fmPoset V) A E)
    (hl : FarFam V Z κ (fmPoset V) A E) (hp : RealP V p) (hpo : Cond p o) :
    ∃ γ ∈ aleph1In V, ∀ x ∈ aleph1In V, γ ∈ x → ∀ m ∈ ZFSet.omega.{u}, ∃ q, RealP V q ∧
      Cond q o ∧ Below' q p ∧ All V Z A E (ZFSet.pair x m) o q := by
  have hEV := hE.mem
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hBV := nearGraph_mem hZ hA
  have hC : ZFSet.prod (aleph1In V) ZFSet.omega ∈ V := prod_mem h1 hω
  have hbound := ev_pick_set (V := V) h1 (R := fun p _ γ ↦ ∀ y ∈ aleph1In V, γ ∈ y →
      ∀ k ∈ ZFSet.omega.{u}, ∀ u ∈ ZFSet.omega.{u}, ∃ q, RealP V q ∧ ∃ v,
        Link o (FiniteNorm.Put (nearGraph V Z A) A E (ZFSet.pair y k)) (de ℕ u) p q v) (by
    have h : DefinablePred V (fun ρ ↦ ∃ q, RealP V q ∧ ∃ v,
        Link o (FiniteNorm.Put (nearGraph V Z A) A E (ZFSet.pair (ρ 2) (ρ 1))) (de ℕ (ρ 0))
        (dp (ρ 4)) q v) :=
      ex_pre (ex_coded (P := fun v ρ ↦ Link o (FiniteNorm.Put (nearGraph V Z A) A E
        (ZFSet.pair (ρ 3) (ρ 2))) (de ℕ (ρ 1)) (dp (ρ 5)) (dp (ρ 0)) v)
          (def_link hBV hA hEV o (.pair (.var 4) (.var 3)) (.ofDef (.var 2)) (.dp (.var 6))
            (.dp (.var 1)) (.ofDef (.var 0))))
    zfdef [h])
  have hpick := ev_pick (V := V) (prod_mem hC hω) (R := fun e p _ d ↦
      ∀ c ∈ ZFSet.prod (aleph1In V) ZFSet.omega, ∀ u ∈ ZFSet.omega.{u}, e = ZFSet.pair c u →
        ∃ v, Link o (FiniteNorm.Put (nearGraph V Z A) A E c) (de ℕ u) p d v) (by
    have h : DefinablePred V (fun ρ ↦ ∃ v,
        Link o (FiniteNorm.Put (nearGraph V Z A) A E (ρ 1)) (de ℕ (ρ 0)) (dp (ρ 3)) (dp (ρ 5)) v) :=
      ex_coded (P := fun v ρ ↦ Link o (FiniteNorm.Put (nearGraph V Z A) A E (ρ 1)) (de ℕ (ρ 0))
        (dp (ρ 3))
        (dp (ρ 5)) v) (def_link hBV hA hEV o (.var 2) (.ofDef (.var 1)) (.dp (.var 4))
          (.dp (.var 6)) (.ofDef (.var 0)))
    zfdef [h])
  obtain ⟨θ, N, hm, hbound, hpick, hZN, hpN⟩ := (hbound.and (hpick.and
    ((Ev.mem hZ).and (Ev.mem hp.cd)))).exists_model
  have hNV := hm.elem.1
  have hnat (n : ℕ) : zfNat.{u} n ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 ⟨_, hZN⟩ (zfNat_mem_omega n)
  refine ⟨_, hm.height_mem, fun x hx hxN m hmω ↦ ?_⟩
  let T := FiniteNorm.Put (nearGraph V Z A) A E (ZFSet.pair x m)
  have hX : DefinablePred V (fun ρ ↦ cd (dp (ρ 1)) ∈ N ∧ Cond (dp (ρ 1)) o ∧
      ∀ a ∈ o, a < de ℕ (ρ 0)) := by
    have hc : DefTerm V (fun ρ ↦ cd (dp (ρ 1))) := .cd (.dp (.var 1))
    exact .and (by zfdef [hc]) (by pdef)
  have hxm := trans hC (ZFSet.pair_mem_prod.mpr ⟨hx, hmω⟩)
  obtain ⟨w₀, hw₀⟩ := exists_bound o
  obtain ⟨P, w, rfl, rfl, hP, hR, hPt, hwt⟩ := exists_seq_nat (V := V)
    (X := fun q w ↦ cd q ∈ N ∧ Cond q o ∧ ∀ a ∈ o, a < w) hX
    (R := fun _ q w q' w' ↦ Link o T w q q' w')
    (def_link hBV hA hEV o (.const hxm) (.ofDef (.var 1)) (.dp (.var 3)) (.dp (.var 2))
      (.ofDef (.var 0))) hp ⟨hpN, hpo, hw₀⟩ fun _ q u hq ⟨hqN, hqo, hou⟩ ↦ by
        obtain ⟨γ, hγN, hγ, h⟩ := hbound q o hqN (by
          obtain ⟨γ, hγ, h⟩ := exists_bound_links hZ hs hf hA hAs hAi hE hl
            (fun y hy k hk F hF h ↦ (mem_nearGraph hy hk).mpr ⟨hF, h⟩) hq hqo
          refine ⟨γ, hγ, fun y hy hγy k hk u _ ↦ ?_⟩
          obtain ⟨q', v, hq', h⟩ := h y hy hγy k hk (de ℕ u)
          exact ⟨q', hq', v, h⟩)
        obtain ⟨y, hyN, hy, hγy, k, hk, hyk⟩ := hs.exists_target hm hZN hγN hγ hx
          (fun h ↦ ZFSet.mem_asymm h hxN) hmω
        obtain ⟨q', hq', v, hv⟩ := h y hy hγy k hk _ (zfNat_mem_omega u)
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        have hyC := ZFSet.pair_mem_prod.mpr ⟨hy, hk⟩
        obtain ⟨d, hdN, h⟩ := hpick (ZFSet.pair (ZFSet.pair y (zfNat k)) (zfNat u))
          (hm.pair (hm.pair hyN (hnat k)) (hnat u))
          (ZFSet.pair_mem_prod.mpr ⟨hyC, zfNat_mem_omega u⟩) q o hqN
          ⟨q', hq', fun c _ u' _ he ↦ by
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            exact ⟨v, hv⟩⟩
        obtain ⟨v, hv⟩ := h _ hyC _ (zfNat_mem_omega u) rfl
        rw [show de ℕ (zfNat.{u} u) = u from nt_zfNat u] at hv
        exact ⟨d, v, realP_iff.mpr (hm.trans hdN), ⟨hdN, hv.cond, fun a ha ↦
          (hou a ha).trans hv.lt⟩, hv.cond, hv.le, hv.lt, hv.window, fun t ht hto htv ↦
            put_near hx hmω hy hk hyk (hv.good t ht hto htv)⟩
  exact exists_limit_of_links (inherits_put hE) hPt hwt (hP 0).2.2 hR

/-- Families with members passing all tests below all conditions can be settled. -/
private theorem exists_settledFam (hZ : Z ∈ V) (hs : IsDenseSystemIn V Z) (hf : IsFullIn V Z)
    (hA : A ∈ V) (hAs : A ⊆ finSets V) (hAi : IsKind V κ A) (hE : IsFamily (fmPoset V) A E)
    (hl : FarFam V Z κ (fmPoset V) A E) {z : ZFSet.{u}} (hz : z ∈ (fmPoset V).P) :
    ∃ q, (fmPoset V).Le q z ∧ ∃ β ∈ aleph1In V, SettledFam Z (fmPoset V) A E q β := by
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hz
  have hEV := hE.mem
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hC : ZFSet.prod (aleph1In V) ZFSet.omega ∈ V := prod_mem h1 hω
  have hbound := ev_pick_set (V := V) h1 (R := fun p t γ ↦ ∀ x ∈ aleph1In V, γ ∈ x →
      ∀ m ∈ ZFSet.omega.{u}, ∃ q, RealP V q ∧ Cond q t ∧ Below' q p ∧
        All V Z A E (ZFSet.pair x m) t q) (by
    have h : DefinablePred V (fun ρ ↦ ∃ q, RealP V q ∧ Cond q (de (Finset ℕ) (ρ 4)) ∧
        Below' q (dp (ρ 3)) ∧ All V Z A E (ZFSet.pair (ρ 1) (ρ 0)) (de (Finset ℕ) (ρ 4)) q) := by
      have h := def_all hZ hA hEV (.pair (.var 2) (.var 1)) (.ofDef (.var 5)) (.dp (.var 0))
      pdef [h]
    zfdef [h])
  have hpick := ev_pick (V := V) hC (R := fun c p t d ↦ Cond d t ∧ Below' d p ∧
      All V Z A E c t d) (by
    have h := def_all hZ hA hEV (.var 0) (.ofDef (.var 2)) (.dp (.var 3))
    pdef [h])
  have hpick₀ := ev_pick (V := V) hω (R := fun _ p t d ↦ Cond d t ∧ Below' d p) (by pdef)
  obtain ⟨θ, N, hm, hcl, hbound, hpick, hpick₀, hZN, hpN⟩ := ((ev_closed (V := V)).and
    (hbound.and (hpick.and (hpick₀.and ((Ev.mem hZ).and (Ev.mem hp.cd)))))).exists_model
  have hnat (n : ℕ) : zfNat.{u} n ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 ⟨_, hZN⟩ (zfNat_mem_omega n)
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hlist⟩ := hs.exists_list hZ hm.height_mem
  let R (j : ℕ) (d : Pre) : Prop := ∀ t, Cond d t → ∀ n ∈ ZFSet.omega.{u},
    ∀ c ∈ ZFSet.prod (aleph1In V) ZFSet.omega, ZFSet.pair n c ∈ e → j = de ℕ n + 1 →
      All V Z A E c t d
  have hR : DefNP V R := by
    have h : DefinablePred V (fun ρ ↦ All V Z A E (ρ 0) (de (Finset ℕ) (ρ 2)) (dp (ρ 4))) :=
      def_all hZ hA hEV (.var 0) (.ofDef (.var 2)) (.dp (.var 4))
    have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 3) = de ℕ (ρ 1) + 1) := by rdef
    have h3 : DefinablePred V (fun ρ ↦ ∀ n ∈ ZFSet.omega.{u},
        ∀ c ∈ ZFSet.prod (aleph1In V) ZFSet.omega, ZFSet.pair n c ∈ e →
          de ℕ (ρ 1) = de ℕ n + 1 → All V Z A E c (de (Finset ℕ) (ρ 0)) (dp (ρ 2))) := by
      zfdef [h, h2]
    unfold DefNP
    exact all_coded (P := fun t ρ ↦ Cond (dp (ρ 1)) t → ∀ n ∈ ZFSet.omega.{u},
      ∀ c ∈ ZFSet.prod (aleph1In V) ZFSet.omega, ZFSet.pair n c ∈ e →
        de ℕ (ρ 0) = de ℕ n + 1 → All V Z A E c t (dp (ρ 1))) (.imp (by pdef) h3)
  have href : Reflects V N (fun _ _ ↦ True) R := by
    rintro j t p' hp' ⟨d, hd, -, hdt, hdp⟩
    obtain ⟨d, hdN, hdt, hdp⟩ := hpick₀ _ (hnat 0) (zfNat_mem_omega 0) p' t hp' ⟨d, hd, hdt, hdp⟩
    have hd := realP_iff.mpr (hm.trans hdN)
    rcases j with _ | j
    · exact ⟨d, hdN, fun _ _ _ _ _ _ _ h ↦ (Nat.succ_ne_zero _ h.symm).elim, hdt, hdp⟩
    obtain ⟨γ, hγN, hγ, h⟩ := hbound d t hdN
      (exists_bound_all hZ hs hf hA hAs hAi hE hl hd hdt)
    obtain ⟨y, hyN, hy, hγy, k, hk, hyk⟩ := hs.exists_target hm hZN hγN hγ (hx j).1 (hx j).2
      (zfNat_mem_omega (m j))
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨d', hd', h1, h2, h3⟩ := hpick _ (hm.pair hyN (hnat k))
      (ZFSet.pair_mem_prod.mpr ⟨hy, hk⟩) d t hdN (h y hy hγy _ hk)
    refine ⟨d', hd', fun t' ht' n hn c _ hnc hjn ↦ ?_, h1, h2.trans hdp⟩
    obtain rfl := h1.stem_unique ht'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at hjn
    obtain rfl : j = n := by omega
    obtain rfl := (hxe j c).mp hnc
    exact fun s hs hst ↦ put_near (hx j).1 (zfNat_mem_omega _) hy hk hyk (h3 s hs hst)
  obtain ⟨q, hq, hqo, hqp, hqs⟩ := hcl.skeleton (D := fun _ _ ↦ True) (.prop' _) hR href
    (fun _ _ _ _ _ _ ↦ trivial) hpN hpo fun q s _ hq hqs _ ↦ ⟨q, s, hq, trivial, hqs, .refl q⟩
  refine ⟨cd q, cd_le hq hp hqo hpo hqp, β, hβ, fun a ha hβa n hn y _ hy ↦ ?_⟩
  obtain ⟨j, hj⟩ := hlist a ha hβa n hn
  obtain ⟨r, u, -, hr, -, hru, -, rfl, hrq⟩ := le_cd_iff.mp hy
  obtain ⟨t, ht, s, -, -, hst, d, hd, hRd, hds, -, hle⟩ :=
    exists_compat hqs hqo hru hrq (Nat.succ_pos j)
  have hrt := hru.above ht
  obtain ⟨t', ht', b, hb, -, hbt⟩ := hrt.exists_longer 0
  have hne : t' ≠ s := by
    rintro rfl
    exact hbt (hst.1 hb)
  have hjC : ZFSet.pair (x j) (zfNat (m j)) ∈ ZFSet.prod (aleph1In V) ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨(hx j).1, zfNat_mem_omega _⟩
  obtain ⟨F, hF, hFn, hFE⟩ := hRd s hds _ (zfNat_mem_omega j) _ hjC ((hxe j _).mpr rfl)
    (by rw [show de ℕ (zfNat.{u} j) = j from nt_zfNat j]) t' (hle.sub ht') hne
  have hrr := (hr.above t).above t'
  have hrc := hrt.above ht'
  refine ⟨cd (above t' (above t r)), cd_mem_P hrr hrc,
    cd_le hrr hr hrc hru ((above_le _ _).trans (above_le _ _)), F, hF, fun v hv ↦ hj v
      (((mem_nearGraph (hx j).1 (zfNat_mem_omega _)).mp hFn).2 v hv), hE.down hFE ?_⟩
  exact cd_le hrr ((hcl.real hd).above t') hrc (hds.above (hle.sub ht')) (above_mono hle t')

/-- **The forcing with big families keeps full systems.** -/
theorem isFullIn_fmPoset {M : CTM.{u}} (hZ : Z ∈ M.carrier) (hs : IsDenseSystemIn M.carrier Z)
    (hf : IsFullIn M.carrier Z) {G : Set ZFSet.{u}} (hG : IsGeneric (fmPoset M.carrier) G) :
    IsFullIn (M.extend _ hG).carrier Z :=
  isFullIn_extend_of_tests hG (proper_preserves_aleph1 M _ fmPoset_isProper hG) hZ
    fun _ _ hA hAs hAi _ hE hl _ hp ↦ exists_settledFam hZ hs hf hA hAs hAi hE hl hp

end TopologyByExample.Forcing.FilterMiller
