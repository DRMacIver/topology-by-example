/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Cohen
public import TopologyByExample.Forcing.Cohen.Reals
import TopologyByExample.Forcing.Names.Relation
public import TopologyByExample.Forcing.Cardinals.Alephs
import TopologyByExample.Forcing.Model.Countable
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Cardinals.Cardinality
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Boolean.Embedding.Composition
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cohen coordinates witnessing the lower bound

A column shared between the final forcing and its symmetric comparison
provides the required name as soon as the automorphisms on the comparison
extend digit flips on this column. The Cohen forcing itself has such a
column for every small collection of conditions, even at a singular cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Cohen

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {K ξ S : ZFSet.{u}} {G H : Set ZFSet.{u}}

theorem exists_name (hK : K ∈ M.carrier) (hξ : ξ ∈ K) :
    ∃ σ ∈ M.carrier, IsName (cohenPoset M.carrier K hK).P σ ∧
      ∀ G, IsGeneric (cohenPoset M.carrier K hK) G → val G σ = cohenReal M hK G ξ := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ M.carrier := zfNat_two_mem
  have hξm := trans hK hξ
  let R (z p : ZFSet.{u}) := ∃ i ∈ ZFSet.omega, ∃ b ∈ zfNat 2, z = ZFSet.pair i b ∧
    ZFSet.pair (ZFSet.pair ξ i) b ∈ p
  have hd : Definable2 M.carrier R := by unfold R; zfdef
  obtain ⟨σ, hσ, hn, hv⟩ := exists_name_of_relation
    (Q := cohenPoset M.carrier K hK) (prod_mem hw h2) hd
  refine ⟨σ, hσ, hn, fun G hG ↦ ?_⟩
  ext z
  rw [hv G hG, mem_cohenReal]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨p, hp, i, hi, b, hb, rfl, h⟩
    exact ⟨i, hi, b, hb, rfl, ZFSet.mem_sUnion.2 ⟨p, (mem_genericSet hG.subset).2 hp, h⟩⟩
  rintro ⟨i, hi, b, hb, rfl, h⟩
  obtain ⟨p, hp, hz⟩ := ZFSet.mem_sUnion.1 h
  exact ⟨p, (mem_genericSet hG.subset).1 hp, i, hi, b, hb, rfl, hz⟩

theorem changes {hK : K ∈ M.carrier} (hξ : ξ ∈ K) (n : ℕ)
    (hG : IsGeneric (cohenPoset M.carrier K hK) G)
    (hH : IsGeneric (cohenPoset M.carrier K hK) H)
    (h : ∀ p ∈ H, turn K (ZFSet.pair ξ (zfNat n)) p ∈ G) :
    Changes (zfNat n) (cohenReal M hK G ξ) (cohenReal M hK H ξ) := by
  have hx := (mem_cantorRealsIn.1 (cohenReal_mem_cantorRealsIn M hK hξ hG).1).2
  have hy := (mem_cantorRealsIn.1 (cohenReal_mem_cantorRealsIn M hK hξ hH).1).2
  intro i hi
  obtain ⟨_, j, hj, b, hb, he, hu⟩ :=
    (mem_cohenReal M hK).1 (pair_apply_mem_of_isFunc hy hi)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
  obtain ⟨p, hp, hz⟩ := ZFSet.mem_sUnion.1 hu
  have ht := h p ((mem_genericSet hH.subset).1 hp)
  have hv := (cohenReal_mem_cantorRealsIn M hK hξ hG).2 _ ht i hi _
    (bit_mem (ZFSet.pair ξ (zfNat n)) (ZFSet.pair ξ i) hb)
    (mem_turn.2 ⟨ZFSet.pair_mem_prod.2 ⟨hξ, hi⟩, bit_mem _ _ hb, by rwa [bit_twice _ _ hb]⟩)
  rw [(pair_mem_iff_apply_eq hx hi).1 hv, eq_comm, bit_eq]
  simp [ZFSet.pair_inj]

variable {P D T : ForcingPoset M.carrier}

/-- Lift the Cohen name through any common embedding on which the
automorphisms extend its coordinate flips. -/
theorem span (hK : K ∈ M.carrier) (hξ : ξ ∈ K)
    (e : CompleteEmbedding (cohenPoset M.carrier K hK) D)
    (final : CompleteEmbedding D P) (temp : CompleteEmbedding D T) (A : Symmetries T)
    (ha : ∀ n, ∀ p ∈ (cohenPoset M.carrier K hK).P,
      apply (A.move n).fn (apply temp.fn (apply e.fn p)) =
        apply temp.fn (apply e.fn (turn K (ZFSet.pair ξ (zfNat n)) p)))
    (hf : ∀ p ∈ S, ∃ d ∈ D.P, apply final.fn d = p ∧
      ∀ n, apply (A.move n).fn (apply temp.fn d) = apply temp.fn d) : Nonempty (Span P S) := by
  obtain ⟨σ, hσ, hn, hv⟩ := exists_name hK hξ
  refine ⟨⟨D, T, final, temp, A, e.mapName σ, e.mapName_mem hσ, e.isName_mapName hn,
    fun H hH ↦ ?_, hf⟩⟩
  have hG := e.preimage_isGeneric (temp.preimage_isGeneric hH)
  rw [temp.val_mapName (e.isName_mapName hn), e.val_mapName hn, hv _ hG]
  refine ⟨(mem_cantorRealsIn.1 (cohenReal_mem_cantorRealsIn M hK hξ hG).1).2, fun n ↦ ?_⟩
  let π := (A.move n).toCompleteEmbedding
  have hH' := e.preimage_isGeneric (temp.preimage_isGeneric (π.preimage_isGeneric hH))
  have he : val H ((A.move n).autName (temp.mapName (e.mapName σ))) =
      cohenReal M hK (e.preimage (temp.preimage (π.preimage H))) ξ := by
    change val H (π.mapName _) = _
    rw [π.val_mapName (temp.isName_mapName (e.isName_mapName hn)),
      temp.val_mapName (e.isName_mapName hn), e.val_mapName hn, hv _ hH']
  rw [he]
  refine ⟨(mem_cantorRealsIn.1 (cohenReal_mem_cantorRealsIn M hK hξ hH').1).2,
    changes hξ n hG hH' fun p hp ↦ ?_⟩
  exact ⟨turn_mem _ hp.1, e.apply_mem_P (turn_mem _ hp.1), (ha n p hp.1) ▸ hp.2.2.2⟩

theorem fresh (hK : K ∈ M.carrier) (hc : IsCardinalIn M.carrier K) (hw : ZFSet.omega ∈ K)
    (hS : S ∈ M.carrier) (hs : S ⊆ (cohenPoset M.carrier K hK).P)
    (hm : ∃ μ ∈ K, HasInjectionIn M.carrier S μ) :
    ∃ ξ ∈ K, ∀ p ∈ S, ∀ n : ℕ, ZFSet.pair ξ (zfNat n) ∉ dom p := by
  obtain ⟨η, hη, hi⟩ := hm
  obtain ⟨μ, hμ, hm, hcμ, hu, he⟩ := exists_infinite_cardinal_mem hK hc.1
    (union_mem_of_isOrdinal hc.1 hη hw) (fun _ h ↦ ZFSet.mem_union.2 (Or.inr h))
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ M.carrier := zfNat_two_mem
  have hηm := trans hK hη
  have hSμ := hasInjectionIn_trans hS hηm hm hi
    (hasInjectionIn_trans hηm (union_mem hηm hω) hm
      (hasInjectionIn_of_subset hηm (fun _ h ↦ ZFSet.mem_union.2 (Or.inl h))) he)
  let R (p ξ : ZFSet.{u}) := ∃ i ∈ ZFSet.omega, ∃ b ∈ zfNat 2, ZFSet.pair (ZFSet.pair ξ i) b ∈ p
  have hd : Definable2 M.carrier R := by unfold R; zfdef
  by_contra! h
  refine hc.2 _ hμ (hasInjectionIn_of_cover hm hcμ hu hK hS hSμ hd ?_ ?_)
  · intro ξ hξ
    obtain ⟨p, hp, n, hn⟩ := h ξ hξ
    obtain ⟨b, hb⟩ := mem_dom.1 hn
    exact ⟨p, hp, _, zfNat_mem_omega n, b,
      (ZFSet.pair_mem_prod.1 (((mem_cohenPoset_P hK).1 (hs hp)).2.1 hb)).2, hb⟩
  intro p hp
  have hpM := trans hS hp
  have ht : ZFSet.sep (R p) K ∈ M.carrier := sep_mem_of_definable (by zfdef [hd]) hK
  refine hasInjectionIn_trans ht hω hm (isCountableIn_of_finite ht ?_)
    (hasInjectionIn_of_subset hω hu)
  refine (finite_dom ((mem_cohenPoset_P hK).1 (hs hp)).2.2.2.finite).subset ?_
  intro ξ hξ
  obtain ⟨_, i, _, b, _, hb⟩ := ZFSet.mem_sep.1 hξ
  exact mem_dom.2 ⟨i, mem_dom.2 ⟨b, hb⟩⟩

/-- The Cohen array admits the required symmetric comparisons on small sets. -/
theorem supported (hK : K ∈ M.carrier) (hc : IsCardinalIn M.carrier K) (hw : ZFSet.omega ∈ K) :
    Supported (cohenPoset M.carrier K hK) K (cohenPoset M.carrier K hK).P := by
  intro S hS hs hm
  obtain ⟨ξ, hξ, hf⟩ := fresh hK hc hw hS hs hm
  obtain ⟨A, ha⟩ := exists_action hK hξ
  let e := CompleteEmbedding.id (cohenPoset M.carrier K hK)
  refine span hK hξ e e e A ?_ ?_
  · intro n p hp
    unfold e
    rw [CompleteEmbedding.id_apply hp, CompleteEmbedding.id_apply hp, ha _ _ hp,
      CompleteEmbedding.id_apply (turn_mem _ hp), CompleteEmbedding.id_apply (turn_mem _ hp)]
  intro p hp
  refine ⟨p, hs hp, CompleteEmbedding.id_apply (hs hp), fun n ↦ ?_⟩
  unfold e
  rw [CompleteEmbedding.id_apply (hs hp), ha _ _ (hs hp), turn_fixed (hs hp) (hf _ hp n)]

/-- The lower bound holds in every Cohen extension by this array. -/
theorem quiet (hK : K ∈ M.carrier) (hc : IsCardinalIn M.carrier K) (hw : ZFSet.omega ∈ K)
    (hG : IsGeneric (cohenPoset M.carrier K hK) G) :
    QuietIn (M.extend (cohenPoset M.carrier K hK) hG).carrier K := by
  have h := (supported hK hc hw).scheduled (cohenPoset_hasCCC hK)
    (cohenPoset M.carrier K hK).P_mem (fun _ hp ↦ hp) (fun _ hp ↦ ⟨_, hp, .refl hp⟩)
    hK hc.1 hw
  exact h.quiet hK hc.1 hG

assert_standard_axioms quiet

/-- Internal countable cofinality at the first singular aleph. -/
theorem alephOmega_cof (V : Set ZFSet.{u}) [TransitiveModel V] :
    CountableCofinalityIn V (alephOmegaIn V) (alephSeqIn V) := by
  have hf := isFunction_alephSeqIn (M := V)
  have hd := dom_alephSeqIn (M := V)
  refine ⟨isCardinalIn_alephOmegaIn, ⟨?_, ?_⟩, ?_⟩
  · intro z hz
    obtain ⟨i, b, rfl⟩ := hf.1 _ hz
    have hi : i ∈ ZFSet.omega := hd ▸ mem_dom.2 ⟨b, hz⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hi
    rw [← apply_eq_of_mem hf hz, apply_alephSeqIn_zfNat]
    exact ZFSet.pair_mem_prod.2 ⟨hi, alephNatIn_mem_alephOmegaIn n⟩
  · intro i hi
    exact ⟨_, pair_apply_mem hf (hd.symm ▸ hi), fun _ h ↦ (apply_eq_of_mem hf h).symm⟩
  intro i hi
  obtain ⟨n, hn⟩ := mem_alephOmegaIn_iff.1 hi
  exact ⟨_, zfNat_mem_omega n, by rwa [apply_alephSeqIn_zfNat]⟩

/-- A countable transitive model of the lower bound at a cardinal of
countable cofinality. This does not supply an upper splitting family. -/
theorem exists_lower_model : ∃ W : CTM.{u}, ∃ K ∈ W.carrier, ∃ f ∈ W.carrier,
    CountableCofinalityIn W.carrier K f ∧ QuietIn W.carrier K := by
  obtain ⟨M⟩ := exists_ctm.{u}
  have hK := alephOmegaIn_mem (M := M.carrier)
  have hc := alephOmega_cof M.carrier
  let P := cohenPoset M.carrier _ hK
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact ⟨_, _, hs hK, _, hs alephSeqIn_mem,
    ⟨ccc_preserves_cardinals M P (cohenPoset_hasCCC hK) hG hK hc.1, hc.2⟩,
    quiet hK hc.1 (alephNatIn_mem_alephOmegaIn 0) hG⟩

assert_standard_axioms exists_lower_model

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Cohen
