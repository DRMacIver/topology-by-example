/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.IndependentSplitting.Reals
import TopologyByExample.Forcing.IndependentSplitting.SmallTower
import TopologyByExample.Forcing.IndependentSplitting.Splitting
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# The independent splitting principle in three rows

Over a ground model of the diamond principle, the iteration gives a model of the independent
splitting principle in which `𝔰`, `𝔟` and `cov(ℳ)` are all equal to `𝔠 = ℵ₂`, and in which there is
a Souslin tree. There are three versions of this model:

* `2^ℵ₁ > 𝔠`, if this cardinal is large in the ground model;
* `2^ℵ₁ = 𝔠` without uncountable `Q`-sets, after the collapse of `2^ℵ₁` to `ℵ₂`, which adds no
  subsets of `ω₁`;
* `2^ℵ₁ = 𝔠` with an uncountable `Q`-set, if the posets at the successor stages avoid the ideals
  given by all subsets of a fixed set of `ℵ₁` reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.UniverseProfile CccPrecaliber

/-! ### The parameters -/

/-- Every transitive model contains an indexing of the predecessors of its countable ordinals. -/
theorem exists_isIndexing {N : Set ZFSet.{u}} [TransitiveModel N] :
    ∃ e ∈ N, IsIndexing (aleph1In N) e := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hP := powersetIn_mem (prod_mem hO hw)
  have hOo := isOrdinal_aleph1In (M := N)
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable (M := N) hO hP (P := fun γ f ↦
    (∀ η ∈ γ, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair η n ∈ f ∧ ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair η m ∈ f → m = n) ∧ ∀ η ∈ γ, ∀ ζ ∈ γ, ∀ n ∈ ZFSet.omega.{u},
        ZFSet.pair η n ∈ f → ZFSet.pair ζ n ∈ f → η = ζ) (by tvdef) fun γ hγ ↦ by
      obtain ⟨f, hf, hff, hfi⟩ := isCountableIn_of_mem_aleph1In hγ
      have hsub := hOo.isTransitive _ hγ
      refine ⟨f, (mem_powersetIn (prod_mem hO hw)).mpr ⟨hf, fun z hz ↦ ?_⟩, fun η hη ↦ ?_,
        fun η hη ζ hζ n hn h1 h2 ↦ hfi η hη ζ hζ n hn h1 h2⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hsub ha, hb⟩
      · obtain ⟨n, hn, hu⟩ := hff.2 η hη
        exact ⟨n, (ZFSet.pair_mem_prod.mp (hff.1 hn)).2, hn, fun m _ h ↦ hu m h⟩
  have hFn := isFunction_of_isFunc hFf
  let e : ZFSet.{u} := ZFSet.sep (fun z ↦ ∃ γ ∈ aleph1In N, ∃ η ∈ aleph1In N,
    ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair (ZFSet.pair γ η) n ∧
      ∃ f ∈ powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega), ZFSet.pair γ f ∈ F ∧
        ZFSet.pair η n ∈ f) (ZFSet.prod (ZFSet.prod (aleph1In N) (aleph1In N)) ZFSet.omega)
  have he : e ∈ N := by
    refine sep_mem_of_definable ?_ (prod_mem (prod_mem hO hO) hw)
    generalize powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega) = P at *
    tvdef
  have hm {γ η n : ZFSet.{u}} (hγ : γ ∈ aleph1In N) (hη : η ∈ γ) (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair (ZFSet.pair γ η) n ∈ e ↔ ZFSet.pair η n ∈ apply F γ := by
    have hηO := hOo.isTransitive _ hγ hη
    refine ZFSet.mem_sep.trans ⟨?_, fun h1 ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hηO⟩, hn⟩, γ, hγ, η, hηO, n, hn, rfl, _,
        apply_mem_codomain hFf hγ, pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ hγ), h1⟩⟩
    rintro ⟨-, γ', -, η', -, n', -, h1, f, -, h2, h3⟩
    obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
    rwa [apply_eq_of_mem hFn h2]
  refine ⟨e, he, fun γ hγ η hη ↦ ?_, fun γ hγ η hη ζ hζ n hn h1 h2 ↦
    (h γ hγ).2 η hη ζ hζ n hn ((hm hγ hη hn).mp h1) ((hm hγ hζ hn).mp h2)⟩
  obtain ⟨n, hn, h1, h2⟩ := (h γ hγ).1 η hη
  exact ⟨n, hn, (hm hγ hη hn).mpr h1, fun m hm' h3 ↦ h2 m hm' ((hm hγ hη hm').mp h3)⟩

/-- Every bookkeeping function belongs to a list of parameters. -/
theorem exists_setup (M : CTM.{u}) {raw : ZFSet.{u}} (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw) :
    ∃ S : Setup M, S.raw = raw := by
  have hO := aleph1In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  obtain ⟨e, he, hi⟩ := exists_isIndexing (N := M.carrier)
  obtain ⟨d, hd⟩ := IsBlocks.exists_isBlocks (N := M.carrier)
  obtain ⟨x, i, fam, hY⟩ := Avoid.exists_codes (N := M.carrier)
  have hOt := prod_two_mem (N := M.carrier)
  have hOti : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) two)
      (aleph1In M.carrier) := by
    refine hasInjectionIn_trans hOt (prod_mem hO hO) hO (hasInjectionIn_of_subset hOt fun z hz ↦ ?_)
      (hasInjectionIn_card_prod_self hO isCardinalIn_aleph1In omega_subset_aleph1In)
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    refine ZFSet.pair_mem_prod.mpr ⟨ha, omega_subset_aleph1In ?_⟩
    rcases ZFSet.mem_pair.mp hb with rfl | rfl
    · exact ZFSet.omega_zero
    · exact (ZFSet.ext fun x ↦ by simp : insert ∅ ∅ = ({∅} : ZFSet.{u})) ▸
        ZFSet.omega_succ ZFSet.omega_zero
  have hcs : cohen M.carrier ⊆ b3FinSubsetsIn M.carrier (ZFSet.prod (aleph1In M.carrier) two) :=
    ZFSet.sep_subset
  have hci : HasInjectionIn M.carrier (cohen M.carrier) (aleph1In M.carrier) :=
    hasInjectionIn_trans cohen_mem (b3FinSubsetsIn_mem hOt) hO
      (hasInjectionIn_of_subset cohen_mem hcs) (b3_hasInjectionIn_finSubsetsIn hOt hO
        isCardinalIn_aleph1In omega_subset_aleph1In hOti)
  have h0 : ∅ ∈ cohen M.carrier := mem_cohen.mpr
    ⟨by simp, ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨c, hc, hcf, hcs, hc0⟩ := Hechler.exists_pointed hO (cohen_mem (N := M.carrier))
    (omega_subset_aleph1In ZFSet.omega_zero) h0
      (hasSurjectionIn_of_hasInjectionIn cohen_mem hO h0 hci)
  refine ⟨{
    e := e, d := d, c := c, raw := raw, x := x, i := i, fam := fam
    e_mem := he
    indexing := hi
    blocks := hd
    code := ⟨hc, fun ξ hξ ↦ ?_, fun q hq ↦ hcs q hq⟩
    code_unique := fun ξ p q h1 h2 ↦ (isFunction_of_isFunc hcf).2 _ _ _ h1 h2
    code_zero := hc0
    raw_mem := hr
    raw_func := hrf
    codes := hY }, rfl⟩
  obtain ⟨q, hq, -⟩ := hcf.2 ξ hξ
  exact ⟨q, (ZFSet.pair_mem_prod.mp (hcf.1 hq)).2, hq⟩

/-! ### The cardinals -/

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}}

/-- The iterand two steps after `a` is a copy of the poset given by the bookkeeping function
at `a`. -/
theorem IsBook.alwaysCopy (hB : IsBook S B) {a F₀ : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier)
    (h : ZFSet.pair a F₀ ∈ S.raw) :
    Avoid.AlwaysCopy M B.mem B.func S.fam F₀ (apply B.f (insert (insert a a) (insert a a)))
      (succ_mem_aleph2In (succ_mem_aleph2In ha)) := fun K hK ↦ by
  obtain ⟨F, -, h1, h2⟩ := (hB _ (succ_mem_aleph2In (succ_mem_aleph2In ha)) K hK).of_succ_succ
  obtain rfl := (isFunction_of_isFunc S.raw_func).2 _ _ _ h1 h
  exact h2

/-- The relation named by the empty name. -/
private noncomputable def bad (M : CTM.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) {∅}

private theorem bad_mem : bad M ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders

/-- What the iteration gives if the empty name is used cofinally often. -/
private structure Result (M : CTM.{u}) (B : Book M) (G : Set ZFSet.{u})
    (hG : IsGeneric (B.poset B.index_top) G) : Prop where
  principle : IndependentSplittingIn (M.extend _ hG).carrier
  continuum : ContinuumEqAleph2In (M.extend _ hG).carrier
  values : InvariantValues (M.extend _ hG).carrier false true true true true false false
  trees : ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T

private theorem result (hB : IsBook S B) (hdia : DiamondIn M.carrier)
    (hcof : ∀ α₀ ∈ aleph2In M.carrier, ∃ a ∈ aleph2In M.carrier, α₀ ∈ a ∧
      ZFSet.pair a (bad M) ∈ S.raw) (hG : IsGeneric (B.poset B.index_top) G) :
    Result M B G hG := by
  have hCH := diamondIn_implies_chIn hdia
  obtain ⟨hb, hC⟩ := not_bounding_and_not_meagreCovering M B.mem B.func hCH S.codes.B_mem
    (fun α₀ h ↦ by
      obtain ⟨a, ha, h1, h2⟩ := hcof α₀ h
      exact ⟨_, _, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h1),
        hB.alwaysCopy ha h2⟩) hG
  exact {
    principle := hB.independentSplittingIn hCH hdia hG
    continuum := continuumEqAleph2In_of_ccc hCH (fsIter_hasCCC M B.mem B.func _ B.index_top)
      hasInjectionIn_fsDomain_aleph2 hG fun h ↦ hb (chIn_implies_boundingNumberEqAleph1In h)
    values := .of_large_bounding (iff_of_false Bool.false_ne_true
      (hB.not_splittingNumberEqAleph1In hCH hdia hG)) hb hC
    trees := fun T hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ _ K hK ↦ hB.isSigmaCentredIn hβ hK) B.index_top hG hT hTS }

/-! ### The collapse -/

/-- The principle persists in extensions without new sequences of length `ω₁`. -/
theorem IndependentSplittingIn.of_noNewAleph1Sequences {V W : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] (hV : IndependentSplittingIn V) (h : NoNewAleph1Sequences V W) :
    IndependentSplittingIn W := by
  obtain ⟨e, he, hi, g, hg, hgc⟩ := hV
  have hsub := h.subset
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have h1 := h.aleph1In_eq
  have hself : HasInjectionIn W (aleph1In V) (aleph1In W) :=
    h1 ▸ hasInjectionIn_refl aleph1In_mem
  have hdown {x : ZFSet.{u}} (hx : x ∈ W) (hxO : x ⊆ aleph1In V) : x ∈ V := by
    have h2 : x ∈ powersetIn W (aleph1In V) := (mem_powersetIn (hsub hO)).mpr ⟨hx, hxO⟩
    rw [h.powersetIn_eq hO hself] at h2
    exact ((mem_powersetIn hO).mp h2).1
  refine ⟨e, hsub he, h1.symm ▸ hi, g, hsub hg, fun s hs hsO r hr hrO k hk hb A hA hAs ↦ ?_⟩
  rw [h1] at hsO hrO hb
  have hOw := prod_mem hO hw
  have hki : HasInjectionIn W (ZFSet.prod (aleph1In V) ZFSet.omega) (aleph1In W) := by
    refine hasInjectionIn_trans (hsub hOw) (prod_mem (hsub hO) (hsub hO)) aleph1In_mem
      (hasInjectionIn_of_subset (hsub hOw) fun z hz ↦ ?_) ?_
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, omega_subset_aleph1In hb⟩
    · exact h1 ▸ hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In
        omega_subset_aleph1In
  have hk' : k ∩ ZFSet.prod (aleph1In V) ZFSet.omega ∈ V := by
    have h2 : k ∩ ZFSet.prod (aleph1In V) ZFSet.omega ∈
        powersetIn W (ZFSet.prod (aleph1In V) ZFSet.omega) :=
      (mem_powersetIn (hsub hOw)).mpr ⟨inter_mem hk (hsub hOw), fun z hz ↦
        (ZFSet.mem_inter.mp hz).2⟩
    rw [h.powersetIn_eq hOw hki] at h2
    exact ((mem_powersetIn hOw).mp h2).1
  have hkm {γ n : ZFSet.{u}} (hγ : γ ∈ aleph1In V) (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair γ n ∈ k ∩ ZFSet.prod (aleph1In V) ZFSet.omega ↔ ZFSet.pair γ n ∈ k :=
    ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hγ, hn⟩))
  have hc := coveringIn_congr rfl (fun γ hγ n hn ↦ hkm hγ hn)
    (hgc s (hdown hs hsO) hsO r (hdown hr hrO) hrO _ hk' fun γ hγ n hn ↦
      (hkm hγ hn).trans (hb γ hγ n hn))
  have hAO : A ⊆ aleph1In V := h1 ▸ hAs.1
  obtain ⟨F, hF, h2⟩ := hc A (hdown hA hAO) (isStationaryIn_down hsub h1 hAs (fun _ h ↦ h) hAO)
  exact ⟨F, covering_up hsub h1 hF h2⟩

/-- If a last step changes the value of `2^ℵ₁ = 𝔠`, then it is the collapse, and the principle
persists. -/
private theorem of_lastStep {W N : CTM.{u}} (h : LastStep W N)
    (hW : ¬ PowerAleph1EqContinuumIn W.carrier) (hN : PowerAleph1EqContinuumIn N.carrier)
    (hI : IndependentSplittingIn W.carrier) : IndependentSplittingIn N.carrier := by
  cases h with
  | refl => exact hI
  | souslinTree hS hT hG =>
    exact (hW ((souslinTree_powerAleph1EqContinuumIn_iff W hS hT hG).mp hN)).elim
  | collapse hG =>
    exact hI.of_noNewAleph1Sequences (collapseAleph2_noNewAleph1Sequences W _ hG)

/-! ### The three rows -/

/-- **The independent splitting principle with a Souslin tree and without uncountable `Q`-sets.**
There is a model with the full profile of the row, for either value of `2^ℵ₁ > 𝔠`, in which
`𝔠 = ℵ₂` and the principle holds. -/
theorem exists_ctm_independentSplitting_tree (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ IndependentSplittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have h2 := aleph2In_mem (M := M.carrier)
  have hbN := trans (fsNicePreorders_mem (M := M.carrier)) (bad_mem (M := M))
  let raw : ZFSet.{u} := ZFSet.prod (aleph2In M.carrier) {bad M}
  have hrm {a : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier) : ZFSet.pair a (bad M) ∈ raw :=
    ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩
  obtain ⟨S, hS⟩ := exists_setup M (raw := raw) (prod_mem h2 (singleton_mem hbN))
    ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ bad_mem⟩,
    fun a ha ↦ ⟨_, hrm ha, fun b hb ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
  obtain ⟨B, hB⟩ := exists_isBook hM.ch S
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have h := result hB hM.diamond (fun α₀ hα ↦ ⟨_, succ_mem_aleph2In hα, ZFSet.mem_insert _ _,
    hS ▸ hrm (succ_mem_aleph2In hα)⟩) hG
  have hccc := fsIter_hasCCC M B.mem B.func _ B.index_top
  have hp := mt (hM.power_iff_of_ccc hccc hasInjectionIn_fsDomain_aleph2 hG h.continuum).mp
    (hM.large rfl)
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hTG : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
    ⟨T, subset_genericExtension _ hG.one_mem hT, h.trees T hT hTS⟩
  have hcell := h.values.cell_withTree true h.continuum (iff_of_true rfl hp)
  cases power
  · obtain ⟨N, hN, hv⟩ := exists_withTree_of_power false _ hcell hTG h.continuum
    refine ⟨N, hv, hN.continuumEqAleph2In h.continuum, of_lastStep hN hp ?_ h.principle⟩
    by_contra hno
    exact Bool.false_ne_true (hv.largePower.mpr hno)
  · exact ⟨_, holds_of_power hcell hTG, h.continuum, h.principle⟩

/-- **The independent splitting principle with an uncountable `Q`-set and a Souslin tree.** There is
a model with the full profile of the row in which `𝔠 = ℵ₂` and the principle holds. -/
theorem exists_ctm_independentSplitting_qSet :
    ∃ N : CTM.{u}, (withQSet false true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ IndependentSplittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨raw, hr, hrf, hhit⟩ := exists_fsBookkeeping_of_gch (hM.gch rfl)
  have hhit' (F₀) (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (α₀) (hα : α₀ ∈ aleph2In M.carrier) :
      ∃ a ∈ aleph2In M.carrier, α₀ ∈ a ∧ ZFSet.pair a F₀ ∈ raw := by
    obtain ⟨a, ha, h1, rfl⟩ := hhit F₀ hF₀ α₀ hα
    exact ⟨a, ha, h1, pair_apply_mem (isFunction_of_isFunc hrf)
      ((dom_eq_of_isFunc hrf).symm ▸ ha)⟩
  obtain ⟨S, rfl⟩ := exists_setup M hr hrf
  obtain ⟨B, hB⟩ := exists_isBook hM.ch S
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have h := result hB hM.diamond (hhit' _ bad_mem) hG
  have hQ : ExistsQSetIn (M.extend _ hG).carrier :=
    Avoid.existsQSetIn M B.mem B.func S.codes (Ψ := fun _ _ ↦ False) (p := ∅)
      (fun _ _ h ↦ h.elim) (fun F₀ hF₀ α₀ hα _ ↦ by
        obtain ⟨a, ha, h1, h2⟩ := hhit' F₀ hF₀ α₀ hα
        exact ⟨_, _, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h1),
          hB.alwaysCopy ha h2⟩) hG
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  exact ⟨_, h.values.holds_withQSet h.continuum hQ h.principle.towerNumberEqAleph1In
    (iff_of_false Bool.false_ne_true (not_not_intro
      ⟨T, subset_genericExtension _ hG.one_mem hT, h.trees T hT hTS⟩)), h.continuum, h.principle⟩

end TopologyByExample.IndependentSplitting
