/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OpenColouringRow.CliquePoset
public import TopologyByExample.Forcing.OpenColouringRow.ColourBook
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# An allowed relation for an open colouring

Let `D` be a colour pair in a model of `CH`, and let `X` be a set of reals of size at most `ℵ₁`
with an open symmetric colouring, which is not a countable union of sets without pairs of the first
colour. We code the points of `X` by countable ordinals, and `A` is the set of the codes of pairs
of the first colour. Then there is an allowed relation with a clique map for `A`
(`IsColourPair.exists_cliqueMap`): the order of a clique poset.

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
  obtain ⟨y, hy, hyi, r, Q, hQ, hQu, hQT⟩ := exists_clique_poset hCH hX hB hXs hi hii hsymm hnot
  have hQE (i : Bool) := hQT (colPoset K.carrier (D i) (hD.mem i))
    (hasInjectionIn_colourPoset hOi) (hD.ccc i) (hD.rows i).hasCountableTraces
  -- the order, transferred to the first uncountable ordinal
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := b3_transfer_sc_surj Q hQ.hasInjectionIn
  obtain ⟨l, hl, hls, hlπ⟩ := b3_transfer_sc_pullback_le Q hπ hπf
  refine ⟨l, hl, hD.allowed_of_prod hQE hπ hπf hπ0 hπs hls hlπ,
    hQ.exists_cliqueMap hy hyi hi hii hQu (fun x hx x' hx' hne h ↦ ?_) hπ hπf hπs hlπ⟩
  have hm {x : ZFSet.{u}} (hx : x ∈ X) : ZFSet.pair x (apply idx x) ∈ idx :=
    pair_apply_mem (isFunction_of_isFunc hii.1) ((dom_eq_of_isFunc hii.1).symm ▸ hx)
  exact mem_codedPairs.mpr ⟨apply_mem_codomain hii.1 hx, apply_mem_codomain hii.1 hx', x, hx, x',
    hx', hm hx, hm hx', hne, h⟩

end TopologyByExample.Forcing.KeptPair
