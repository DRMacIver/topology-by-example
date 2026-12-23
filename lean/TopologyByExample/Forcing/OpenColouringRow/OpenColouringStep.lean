/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OpenColouringRow.CliquePoset
public import TopologyByExample.Forcing.OpenColouringRow.ColourBook
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.OCAModel
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.MixedIteration.Book

/-!
# An allowed relation for an open colouring

Let `D` be a colour pair in a model of `CH`, and let `X` be a set of reals of size at most `ℵ₁`
with an open symmetric colouring, which is not a countable union of sets without pairs of the first
colour. We code the points of `X` by countable ordinals, and `A` is the set of the codes of pairs
of the first colour. Then there is an allowed relation with a clique map for `A`
(`IsColourPair.exists_cliqueMap`): the order of the clique poset below a suitable condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree HechlerSouslin

/-- The pairs of codes of distinct points of `X` which form a pair of the first colour. -/
@[expose] noncomputable def codedPairs (X B idx O : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ζ ζ' ↦ ∃ x ∈ X, ∃ x' ∈ X, ZFSet.pair x ζ ∈ idx ∧ ZFSet.pair x' ζ' ∈ idx ∧
    x ≠ x' ∧ OCAOpenPair B x x') O O

theorem mem_codedPairs {X B idx O ζ ζ' : ZFSet.{u}} : ZFSet.pair ζ ζ' ∈ codedPairs X B idx O ↔
    ζ ∈ O ∧ ζ' ∈ O ∧ ∃ x ∈ X, ∃ x' ∈ X, ZFSet.pair x ζ ∈ idx ∧ ZFSet.pair x' ζ' ∈ idx ∧
      x ≠ x' ∧ OCAOpenPair B x x' := by
  refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ ?_, fun ⟨h1, h2, h⟩ ↦
    ⟨ζ, h1, ζ', h2, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

theorem codedPairs_subset {X B idx O : ZFSet.{u}} : codedPairs X B idx O ⊆ ZFSet.prod O O := by
  intro z hz
  unfold codedPairs at hz
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

theorem codedPairs_mem {N : Set ZFSet.{u}} [TransitiveModel N] {X B idx O : ZFSet.{u}}
    (hX : X ∈ N) (hB : B ∈ N) (hi : idx ∈ N) (hO : O ∈ N) : codedPairs X B idx O ∈ N := by
  have hF : finSeqs (ZFSet.omega : ZFSet.{u}) ∈ N := finSeqs_mem_of_mem omega_mem
  unfold codedPairs OCAOpenPair
  generalize finSeqs (ZFSet.omega : ZFSet.{u}) = F at *
  exact pairSep_mem (by zfdef) hO hO

/-- The conditions of a poset below a given one. -/
private noncomputable def below {N : Set ZFSet.{u}} [TransitiveModel N] (Q : ForcingPoset N)
    (p : ZFSet.{u}) (hp : p ∈ Q.P) : ForcingPoset N where
  P := ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ Q.le) Q.P
  le := Q.le ∩ ZFSet.prod (ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ Q.le) Q.P)
    (ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ Q.le) Q.P)
  one := p
  P_mem := by
    have h1 := Q.P_mem
    have h2 := Q.le_mem
    have h3 := trans h1 hp
    exact sep_mem_of_definable (by zfdef) h1
  le_mem := by
    have h1 := Q.P_mem
    have h2 := Q.le_mem
    have h3 := trans h1 hp
    have h4 : ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ Q.le) Q.P ∈ N :=
      sep_mem_of_definable (by zfdef) h1
    exact inter_mem h2 (prod_mem h4 h4)
  one_mem := trans Q.P_mem hp
  one_mem_P := ZFSet.mem_sep.mpr ⟨hp, Q.le_refl p hp⟩
  le_subset _ h := (ZFSet.mem_inter.mp h).2
  le_refl q hq := ZFSet.mem_inter.mpr
    ⟨Q.le_refl q (ZFSet.mem_sep.mp hq).1, ZFSet.pair_mem_prod.mpr ⟨hq, hq⟩⟩
  le_trans q r s h h' := by
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp h
    obtain ⟨h3, h4⟩ := ZFSet.mem_inter.mp h'
    exact ZFSet.mem_inter.mpr ⟨Q.le_trans h1 h3, ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h2).1, (ZFSet.pair_mem_prod.mp h4).2⟩⟩
  le_one q hq := ZFSet.mem_inter.mpr ⟨(ZFSet.mem_sep.mp hq).2, ZFSet.pair_mem_prod.mpr
    ⟨hq, ZFSet.mem_sep.mpr ⟨hp, Q.le_refl p hp⟩⟩⟩

private theorem mem_below {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    {p q : ZFSet.{u}} {hp : p ∈ Q.P} : q ∈ (below Q p hp).P ↔ q ∈ Q.P ∧ Q.Le q p := by
  change q ∈ ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ Q.le) Q.P ↔ _
  exact ZFSet.mem_sep

private theorem below_subset {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    {p : ZFSet.{u}} {hp : p ∈ Q.P} : (below Q p hp).P ⊆ Q.P := fun _ hq ↦ (mem_below.mp hq).1

private theorem below_le_iff {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    {p q r : ZFSet.{u}} {hp : p ∈ Q.P} (hq : q ∈ (below Q p hp).P) (hr : r ∈ (below Q p hp).P) :
    (below Q p hp).Le q r ↔ Q.Le q r :=
  ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦
    ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hq, hr⟩⟩⟩

/-- A ccc product remains ccc below a condition of the first factor. -/
private theorem below_prod_hasCCC {N : Set ZFSet.{u}} [TransitiveModel N] {Q T : ForcingPoset N}
    (h : HasCCC N (b3ProdPoset Q T)) {p : ZFSet.{u}} (hp : p ∈ Q.P) :
    HasCCC N (b3ProdPoset (below Q p hp) T) := by
  have hs : (below Q p hp).P ⊆ Q.P := below_subset
  intro A hA hanti
  refine h A hA ⟨fun z hz ↦ ?_, fun z hz z' hz' hne hc ↦ hanti.2 z hz z' hz' hne ?_⟩
  · obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hs hq, ht⟩
  · obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hz)
    obtain ⟨q', hq', t', ht', rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hz')
    obtain ⟨⟨r, hr, h1, h2⟩, h3⟩ := (b3ProdPoset_compat_iff (hs hq) ht (hs hq') ht').mp hc
    have hr' : r ∈ (below Q p hp).P :=
      mem_below.mpr ⟨hr, Q.le_trans h1 (mem_below.mp hq).2⟩
    exact (b3ProdPoset_compat_iff hq ht hq' ht').mpr
      ⟨⟨r, hr', (below_le_iff hr' hq).mpr h1, (below_le_iff hr' hq').mpr h2⟩, h3⟩

/-- **The step for an open colouring.** -/
theorem IsColourPair.exists_cliqueMap {K : CTM.{u}} {D : Bool → ZFSet.{u}}
    (hD : IsColourPair K.carrier D) (hCH : CHIn K.carrier) {X B idx : ZFSet.{u}}
    (hX : X ∈ K.carrier) (hB : B ∈ K.carrier) (hXs : X ⊆ omegaFunsIn K.carrier)
    (hi : idx ∈ K.carrier) (hii : IsInjection X (aleph1In K.carrier) idx)
    (hsymm : OCABasisSymm B) (hnot : ¬ OCASigmaK1HomIn K.carrier X B) :
    ∃ R ∈ K.carrier, Allowed K.carrier (conds K.carrier (D true)) (conds K.carrier (D false))
      R (aleph1In K.carrier) ∧ ∃ e ∈ K.carrier,
        IsCliqueMap (aleph1In K.carrier) (codedPairs X B idx (aleph1In K.carrier)) R e := by
  have hO := aleph1In_mem (M := K.carrier)
  have hOi := hasInjectionIn_of_subset hO (fun _ (h : _ ∈ aleph1In K.carrier) ↦ h)
  obtain ⟨y, hy, hyi, Q, hQP, hQl, hQc, hQT⟩ :=
    exists_clique_poset hCH hX hB hXs ⟨idx, hi, hii⟩ hsymm hnot
  have hQE (i : Bool) := hQT (colPoset K.carrier (D i) (hD.mem i))
    (hasInjectionIn_colourPoset hOi) (hD.ccc i) (hD.rows i).hasCountableTraces
  have hyf := isFunction_of_isFunc hyi.1
  have hif := isFunction_of_isFunc hii.1
  -- the code of the point with a given index
  let j := compFunc (aleph1In K.carrier) X (aleph1In K.carrier) y idx
  have hj : j ∈ K.carrier := compFunc_mem hO hX hO hy hi
  have hji : IsInjection (aleph1In K.carrier) (aleph1In K.carrier) j :=
    ⟨isFunc_compFunc hyi.1 hii.1, fun α₁ hα₁ α₂ hα₂ a ha h1 h2 ↦ by
      obtain ⟨_, _, x₁, hx₁, hα₁x₁, hx₁a⟩ := pair_mem_compFunc.mp h1
      obtain ⟨_, _, x₂, hx₂, hα₂x₂, hx₂a⟩ := pair_mem_compFunc.mp h2
      have hxEq := hii.2 x₁ hx₁ x₂ hx₂ a ha hx₁a hx₂a
      exact hyi.2 α₁ hα₁ α₂ hα₂ x₂ hx₂ (hxEq ▸ hα₁x₁) hα₂x₂⟩
  obtain ⟨p, hp, hpd⟩ := oca_ch_find_p0 (B := B) (y := y) hj hji hQP hQl hQc
  have hle {q r : ZFSet.{u}} : Q.Le q r ↔ q ∈ Q.P ∧ r ∈ Q.P ∧ r ⊆ q := by
    change ZFSet.pair q r ∈ Q.le ↔ _
    rw [hQl]
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, a, ha, b, hb, he, h⟩ ↦ ?_, fun ⟨h1, h2, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, q, h1, r, h2, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩
  have hQs {q : ZFSet.{u}} (hq : q ∈ Q.P) : q ⊆ aleph1In K.carrier ∧ ∀ a ∈ q, ∀ b ∈ q, a ≠ b →
      OCAOpenPair B (apply y a) (apply y b) := by
    rw [hQP] at hq
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hq
    exact ⟨((mem_nsvFinSubsetsIn hO).mp h1).2.1, h2⟩
  -- the order below the condition, transferred to the first uncountable ordinal
  let Q₀ := below Q p hp
  have hQ₀ : Q₀.P ⊆ Q.P := below_subset
  have hQi : HasInjectionIn K.carrier Q₀.P (aleph1In K.carrier) := by
    have hF := nsvFinSubsetsIn_mem hO
    refine hasInjectionIn_trans Q₀.P_mem (b3FinSubsetsIn_mem hO) hO
      (hasInjectionIn_of_subset Q₀.P_mem fun q hq ↦ ?_)
        (b3_hasInjectionIn_finSubsetsIn hO hO isCardinalIn_aleph1In
          (omega_subset_alephNatIn 1) hOi)
    have hq := hQ₀ hq
    rw [hQP] at hq
    exact (mem_b3FinSubsetsIn hO).mpr ((mem_nsvFinSubsetsIn hO).mp (ZFSet.mem_sep.mp hq).1)
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := b3_transfer_sc_surj Q₀ hQi
  obtain ⟨l, hl, hls, hlπ⟩ := b3_transfer_sc_pullback_le Q₀ hπ hπf
  have hπi := isFunction_of_isFunc hπf
  have hπm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In K.carrier) :
      ZFSet.pair ξ (apply π ξ) ∈ π ∧ apply π ξ ∈ Q₀.P := by
    have h := pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hξ)
    exact ⟨h, (ZFSet.pair_mem_prod.mp (hπf.1 h)).2⟩
  refine ⟨l, hl, hD.allowed_of_prod (fun i ↦ below_prod_hasCCC (hQE i) hp) hπ hπf hπ0 hπs hls hlπ,
    ?_⟩
  have hPK := Q₀.P_mem
  let E := ZFSet.pairSep (fun ξ ζ ↦ ∃ q ∈ Q₀.P, ZFSet.pair ξ q ∈ π ∧ ∃ δ ∈ q, ZFSet.pair δ ζ ∈ j)
    (aleph1In K.carrier) (aleph1In K.carrier)
  have hE : E ∈ K.carrier := pairSep_mem (by zfdef) hO hO
  have hEm {ξ ζ : ZFSet.{u}} (hξ : ξ ∈ aleph1In K.carrier) (hζ : ζ ∈ aleph1In K.carrier) :
      ZFSet.pair ξ ζ ∈ E ↔ ∃ δ ∈ apply π ξ, ZFSet.pair δ ζ ∈ j := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, q, _, h1, h2⟩ ↦ ?_, fun h ↦
      ⟨ξ, hξ, ζ, hζ, rfl, _, (hπm hξ).2, (hπm hξ).1, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (apply_eq_of_mem hπi h1).symm ▸ h2
  refine ⟨E, hE, fun ξ hξ η hη h ζ hζ h' ↦ ?_, fun ξ hξ ζ hζ ζ' hζ' h h' hne ↦ ?_,
    fun ξ hξ γ hγ ↦ ?_⟩
  · obtain ⟨δ, hδ, h2⟩ := (hEm hη hζ).mp h'
    have h3 := (below_le_iff (hπm hξ).2 (hπm hη).2).mp ((hlπ ξ hξ η hη).mp h)
    exact (hEm hξ hζ).mpr ⟨δ, (hle.mp h3).2.2 hδ, h2⟩
  · obtain ⟨δ, hδ, h2⟩ := (hEm hξ hζ).mp h
    obtain ⟨δ', hδ', h3⟩ := (hEm hξ hζ').mp h'
    obtain ⟨-, hc⟩ := hQs (hQ₀ (hπm hξ).2)
    obtain ⟨hδO, -, x, hx, h4, h5⟩ := pair_mem_compFunc.mp h2
    obtain ⟨hδO', -, x', hx', h6, h7⟩ := pair_mem_compFunc.mp h3
    have hdd : δ ≠ δ' := by
      rintro rfl
      exact hne ((isFunction_of_isFunc hji.1).2 _ _ _ h2 h3)
    have hop := hc δ hδ δ' hδ' hdd
    rw [apply_eq_of_mem hyf h4, apply_eq_of_mem hyf h6] at hop
    refine mem_codedPairs.mpr ⟨hζ, hζ', x, hx, x', hx', h5, h7, fun hxx ↦ hdd ?_, hop⟩
    subst hxx
    exact hyi.2 δ hδO δ' hδO' x hx h4 h6
  · obtain ⟨-, hpq⟩ := mem_below.mp (hπm hξ).2
    obtain ⟨F, hF, hFs, δ, hδ, hγδ⟩ := hpd _ (hQ₀ (hπm hξ).2) (hle.mp hpq).2.2 γ hγ
    have hF₀ : F ∈ Q₀.P := mem_below.mpr
      ⟨hF, hle.mpr ⟨hF, hp, fun _ h ↦ hFs ((hle.mp hpq).2.2 h)⟩⟩
    obtain ⟨η, hη, rfl⟩ := hπs F hF₀
    have hδO := (hQs hF).1 hδ
    have hjm := pair_apply_mem (isFunction_of_isFunc hji.1) ((dom_eq_of_isFunc hji.1).symm ▸ hδO)
    have hjO := (ZFSet.pair_mem_prod.mp (hji.1.1 hjm)).2
    exact ⟨η, hη, (hlπ η hη ξ hξ).mpr ((below_le_iff hF₀ (hπm hξ).2).mpr
      (hle.mpr ⟨hF, hQ₀ (hπm hξ).2, hFs⟩)), _, hjO, hγδ, (hEm hη hjO).mpr ⟨δ, hδ, hjm⟩⟩

end TopologyByExample.Forcing.KeptPair
