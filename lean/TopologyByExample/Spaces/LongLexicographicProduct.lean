/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongLexicographicOrdinals
public import TopologyByExample.Theorems.BiconnectedProducts
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.SeqCompactProduct

/-!
# The product of a long lexicographic sum and its compact extension

Let `L` be the long lexicographic sum of half-open lexicographic Hilbert cube blocks indexed by
`ω₁`, and `L*` its extension by a final point. The product `L × L*` is connected, locally
connected, completely regular, countably compact and totally path disconnected, but neither
normal nor biconnected.

It is weakly locally compact (`L` has compact closed intervals and `L*` is compact) and
sequentially compact (both factors are countably compact linearly ordered spaces). It is not
first countable, since countable subsets of `L` are bounded, so the final point of `L*` has no
countable neighbourhood base; and it fails the countable chain condition, since the open
intervals between consecutive block minima of `L` are uncountably many disjoint open sets. It has
cardinality `𝔠`.

This file was written by Codex (OpenAI's AI model) and extended by Claude (Anthropic's AI model),
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter Cardinal
open Prod.Lex

namespace TopologyByExample

namespace LongLexicographicRay

/-- A point strictly between the minima of the blocks `α` and `α + 1` lies in the block `α`. -/
theorem fst_eq_of_mem_Ioo {α : OmegaOne} {p : LongLexicographicRay}
    (hp : p ∈ Ioo (ofOmegaOne α) (ofOmegaOne (Order.succ α))) : (ofLex p).1 = α := by
  obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
  obtain ⟨h₁, h₂⟩ := hp
  change (toLex (α, blockMin) : OmegaOne ×ₗ LongLexicographicBlock) < toLex (β, t) at h₁
  change (toLex (β, t) : OmegaOne ×ₗ LongLexicographicBlock) <
    toLex (Order.succ α, blockMin) at h₂
  rw [toLex_lt_toLex] at h₁ h₂
  exact le_antisymm (Order.le_of_lt_succ (h₂.resolve_right fun h ↦ (blockMin_le t).not_gt h.2))
    (h₁.elim le_of_lt fun h ↦ h.1.le)

/-- The long sum fails the countable chain condition: the open intervals between consecutive
block minima are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set LongLexicographicRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : OmegaOne → Set LongLexicographicRay :=
    fun α ↦ Ioo (ofOmegaOne α) (ofOmegaOne (Order.succ α))
  have hne (α : OmegaOne) : (f α).Nonempty :=
    nonempty_Ioo.2 (strictMono_ofOmegaOne (Order.lt_succ α))
  have hinj : Injective f := fun α β hαβ ↦ by
    obtain ⟨p, hp⟩ := hne α
    rw [← fst_eq_of_mem_Ioo hp, fst_eq_of_mem_Ioo (show p ∈ f β from hαβ ▸ hp)]
  have hc := h (range f) (by rintro _ ⟨α, rfl⟩; exact ⟨isOpen_Ioo, hne α⟩) (by
    rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hαβ
    refine Set.disjoint_left.2 fun p h₁ h₂ ↦ hαβ ?_
    rw [← fst_eq_of_mem_Ioo h₁, ← fst_eq_of_mem_Ioo h₂])
  exact not_countable_univ ((mapsTo_range f univ).countable_of_injOn hinj.injOn hc)

/-- The long sum is weakly locally compact: its closed intervals are compact. -/
instance : WeaklyLocallyCompactSpace LongLexicographicRay :=
  weaklyLocallyCompactSpace_of_compactIccSpace

/-- The long sum is countably compact, since the closure of each countable set is compact. -/
instance : CountablyCompactSpace LongLexicographicRay :=
  countablyCompactSpace_of_omegaBounded omegaBounded

/-- The long sum is sequentially compact, being countably compact and linearly ordered. -/
instance : SeqCompactSpace LongLexicographicRay :=
  seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩

/-- A block, the lexicographic Hilbert cube without its greatest point, has `𝔠` points. -/
theorem mk_block : #LongLexicographicBlock = 𝔠 := by
  change #(Iio (⊤ : LexicographicHilbertCube)) = 𝔠
  have : Infinite LexicographicHilbertCube := by
    rw [Cardinal.infinite_iff, LexicographicHilbertCube.cardinality_continuum]
    exact aleph0_le_continuum
  rw [Iio_top, mk_compl_of_infinite, LexicographicHilbertCube.cardinality_continuum]
  rw [mk_singleton, LexicographicHilbertCube.cardinality_continuum]
  exact one_lt_aleph0.trans_le aleph0_le_continuum

/-- The long sum has `ℵ₁ · 𝔠 = 𝔠` points. -/
theorem cardinality_continuum : CardinalityContinuum LongLexicographicRay := by
  change #(OmegaOne × LongLexicographicBlock) = 𝔠
  refine le_antisymm ?_ ?_
  · rw [mk_prod, lift_uzero, lift_uzero, mk_block]
    exact (mul_le_mul' omegaOne_cardinal_le_continuum le_rfl).trans_eq continuum_mul_self
  · rw [← mk_block]
    exact mk_le_of_injective (f := fun t ↦ ((⊥ : OmegaOne), t)) fun _ _ h ↦ congrArg Prod.snd h

end LongLexicographicRay

namespace LongLexicographicClosedRay

/-- Adding a final point to the long sum leaves `𝔠` points. -/
theorem cardinality_continuum : CardinalityContinuum LongLexicographicClosedRay := by
  change #(Option LongLexicographicRay) = 𝔠
  rw [mk_option, LongLexicographicRay.cardinality_continuum, add_one_eq aleph0_le_continuum]

/-- The extended sum is sequentially compact, being compact and linearly ordered. -/
instance : SeqCompactSpace LongLexicographicClosedRay :=
  seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩

/-- The final point of the extended sum has no countable neighbourhood base: a sequence of
points of the long sum is bounded by some point `b`, so it never enters the neighbourhood
`(b, ∞]` of the final point. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology LongLexicographicClosedRay := by
  intro _
  have : (𝓝[<] (⊤ : LongLexicographicClosedRay)).NeBot :=
    nhdsLT_neBot_of_exists_lt ⟨((⊥ : LongLexicographicRay) : WithTop _), WithTop.coe_lt_top _⟩
  obtain ⟨x, hx⟩ := exists_seq_tendsto (𝓝[<] (⊤ : LongLexicographicClosedRay))
  obtain ⟨b, hb⟩ := LongLexicographicRay.bddAbove_of_countable
    ((countable_range x).preimage (WithTop.coe_injective (α := LongLexicographicRay)))
  have hb' : Ioi ((b : WithTop LongLexicographicRay) : LongLexicographicClosedRay) ∈
      𝓝[<] (⊤ : LongLexicographicClosedRay) :=
    mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (WithTop.coe_lt_top b))
  obtain ⟨n, h₁, h₂⟩ :=
    ((hx.eventually_mem hb').and (hx.eventually_mem self_mem_nhdsWithin)).exists
  obtain ⟨p, hp⟩ := WithTop.ne_top_iff_exists.1 (ne_of_lt (mem_Iio.1 h₂))
  have hpb : p ≤ b := hb (show (p : WithTop LongLexicographicRay) ∈ range x from ⟨n, hp.symm⟩)
  have hbp : (b : WithTop LongLexicographicRay) < p := hp ▸ h₁
  exact (WithTop.coe_lt_coe.1 hbp).not_ge hpb

end LongLexicographicClosedRay

/-- The product of the long lexicographic sum and the same sum with its final endpoint. -/
def LongLexicographicProduct := LongLexicographicRay × LongLexicographicClosedRay

namespace LongLexicographicProduct

noncomputable instance : TopologicalSpace LongLexicographicProduct :=
  inferInstanceAs (TopologicalSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : Nonempty LongLexicographicProduct := ⟨(⊥, ⊥)⟩

instance : Nontrivial LongLexicographicRay :=
  ⟨⟨_, _, (LongLexicographicRay.strictMono_ofOmegaOne (Order.lt_succ ⊥)).ne⟩⟩

instance : Nontrivial LongLexicographicClosedRay :=
  inferInstanceAs (Nontrivial (WithTop LongLexicographicRay))

instance : Nontrivial LongLexicographicProduct :=
  inferInstanceAs (Nontrivial (LongLexicographicRay × LongLexicographicClosedRay))

instance : T2Space LongLexicographicProduct :=
  inferInstanceAs (T2Space (LongLexicographicRay × LongLexicographicClosedRay))

instance : CompletelyRegularSpace LongLexicographicProduct :=
  inferInstanceAs (CompletelyRegularSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : ConnectedSpace LongLexicographicProduct :=
  inferInstanceAs (ConnectedSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : LocallyConnectedSpace LongLexicographicProduct :=
  inferInstanceAs (LocallyConnectedSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : TotallyPathDisconnectedSpace LongLexicographicProduct :=
  inferInstanceAs (TotallyPathDisconnectedSpace (LongLexicographicRay × LongLexicographicClosedRay))

/-- The closure of a countable set is contained in a compact product of initial intervals. -/
theorem omegaBounded : ∀ s : Set LongLexicographicProduct, s.Countable → IsCompact (closure s) := by
  intro s hs
  have hK := (LongLexicographicRay.omegaBounded _ (hs.image Prod.fst)).prod
    (isCompact_univ (X := LongLexicographicClosedRay))
  exact hK.of_isClosed_subset isClosed_closure (closure_minimal
    (fun p hp => ⟨subset_closure ⟨p, hp, rfl⟩, mem_univ _⟩)
    (isClosed_closure.prod isClosed_univ))

/-- The product is countably compact because it is ω-bounded. -/
instance : CountablyCompactSpace LongLexicographicProduct :=
  countablyCompactSpace_of_omegaBounded omegaBounded

instance : CountablyMetacompactSpace LongLexicographicProduct := inferInstance

/-- The ordinal plank embeds as a closed subset. -/
theorem isClosedEmbedding_ordinalProduct : IsClosedEmbedding
    (Prod.map LongLexicographicRay.ofOmegaOne LongLexicographicClosedRay.ofOrdinal :
      OmegaOne × WithTop OmegaOne → LongLexicographicProduct) :=
  LongLexicographicRay.isClosedEmbedding_ofOmegaOne.prodMap
    LongLexicographicClosedRay.isClosedEmbedding_ofOrdinal

/-- The closed ordinal plank prevents normality. -/
theorem not_normalSpace : ¬ NormalSpace LongLexicographicProduct := by
  intro h
  let : NormalSpace (LongLexicographicRay × LongLexicographicClosedRay) := h
  exact OmegaOne.not_normalSpace_prod_withTop isClosedEmbedding_ordinalProduct.normalSpace

/-- Neither factor is a singleton, so the product is not biconnected. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace LongLexicographicProduct := by
  intro h
  have : BiconnectedSpace (LongLexicographicRay × LongLexicographicClosedRay) := h
  rcases subsingleton_or_subsingleton_of_biconnected_prod
    (X := LongLexicographicRay) (Y := LongLexicographicClosedRay) with h | h
  · exact not_subsingleton LongLexicographicRay h
  · exact not_subsingleton LongLexicographicClosedRay h

/-- The product is weakly locally compact: `L` has compact closed intervals and `L*` is compact. -/
instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace LongLexicographicProduct :=
  inferInstanceAs (WeaklyLocallyCompactSpace (LongLexicographicRay × LongLexicographicClosedRay))

/-- The product is sequentially compact, as a product of two sequentially compact spaces. -/
instance instSeqCompactSpace : SeqCompactSpace LongLexicographicProduct :=
  inferInstanceAs (SeqCompactSpace (LongLexicographicRay × LongLexicographicClosedRay))

/-- The product is not first countable: it contains `{0} × L*` as a subspace, and `L*` is not
first countable at its final point. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology LongLexicographicProduct := by
  intro h
  have : FirstCountableTopology (LongLexicographicRay × LongLexicographicClosedRay) := h
  exact LongLexicographicClosedRay.not_firstCountableTopology
    (isInducing_prodMkRight (⊥ : LongLexicographicRay)).firstCountableTopology

/-- The product fails the countable chain condition, since it maps continuously onto `L`. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_surjective
    (continuous_fst : Continuous (Prod.fst :
      LongLexicographicRay × LongLexicographicClosedRay → LongLexicographicRay))
    Prod.fst_surjective LongLexicographicRay.not_countableChainCondition

/-- The product has `𝔠 · 𝔠 = 𝔠` points. -/
theorem cardinality_continuum : CardinalityContinuum LongLexicographicProduct := by
  change #(LongLexicographicRay × LongLexicographicClosedRay) = 𝔠
  rw [mk_prod, lift_uzero, lift_uzero, LongLexicographicRay.cardinality_continuum,
    LongLexicographicClosedRay.cardinality_continuum, continuum_mul_self]

end LongLexicographicProduct
end TopologyByExample
