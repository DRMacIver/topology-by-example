/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.Levels
public import TopologyByExample.Forcing.CompactnessFails.RandomGeneric
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.NoNewReals.Base
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.RandomCichonBase
import all TopologyByExample.Forcing.RandomExtension.PartitionReading
import all TopologyByExample.Forcing.RandomExtension.PartitionGeneric

/-!
# Levels of a random extension

Let `N` be the union of `ω₁` levels `V β` as far as subsets of countable sets of the first model are
concerned, and add `κ` random reals to `N`. The part of the random filter in `V β` is generic over
`V β`, and the extensions of the models `V β` by these filters are levels of the random extension.
A real belongs to such an extension if it is read continuously from the generic function, along a
countable support in `V β` and by a relation in `V β`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel RandomPartition

/-- The extension of a submodel by its part of a random filter. -/
def randomPart (κ : ZFSet.{u}) (G S : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {x | ∃ _ : TransitiveModel S,
    x ∈ genericExtension S (rndPosetP S κ) {p | p ∈ G ∧ p ∈ rndPosetP S κ}}

/-- A generic function takes the value at a point allowed by a condition which decides it. -/
private theorem exists_value {S : Set ZFSet.{u}} [TransitiveModel S] {κ : ZFSet.{u}}
    (hω : ZFSet.omega.{u} ⊆ κ) (hκS : κ ∈ S)
    {g A e T i ξ : ZFSet.{u}} (hg : GenericFun κ A g) (hp : ZFSet.pair e T ∈ A)
    (hpP : ZFSet.pair e T ∈ (randomPoset S κ hκS hω).P) (hi : ZFSet.pair i ξ ∈ e) :
    ∃ c ∈ zfNat.{u} 2, ZFSet.pair ξ c ∈ g ∧ ∃ t ∈ T, ZFSet.pair i c ∈ t := by
  obtain ⟨-, hei, -, -, hT, -⟩ := (cond_iff hκS hω).mp hpP
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hei.1.1 hi)).1
  obtain ⟨t, ht, hdt, hf⟩ := hg.2 _ hp e T rfl _ (zfNat_mem_omega (m + 1))
  obtain ⟨c, hc⟩ := mem_dom.mp (hdt ▸ zfNat_mem_iff.mpr m.lt_succ_self : zfNat m ∈ dom t)
  obtain ⟨n, -, hf'⟩ := exists_dom (hT.1.1 ht)
  exact ⟨c, (ZFSet.pair_mem_prod.mp (hf'.1 hc)).2, hf.apply hi hc, t, ht, hc⟩

/-- The real read by `H` from `y` belongs to each model containing `H` and `y`. -/
private theorem mem_of_reads {S T : Set ZFSet.{u}} [TransitiveModel S] [TransitiveModel T]
    {H y x : ZFSet.{u}} (hH : H ∈ S) (hy : y ∈ S) (hx : x ∈ cantorRealsIn T)
    (h : Reads H y x) : x ∈ S := by
  have hB := rndBinSeqs_mem (M := S)
  have hP := prod_mem (omega_mem (M := S)) (zfNat_two_mem (M := S))
  have hxf := (mem_cantorRealsIn.mp hx).2
  convert (sep_mem_of_definable (by zfdef) hP : ZFSet.sep (fun z ↦ ∃ s ∈ rndBinSeqs.{u}, s ⊆ y ∧
    ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair s t ∈ H ∧ z ∈ t) (ZFSet.prod ZFSet.omega (zfNat 2)) ∈ S)
    using 1
  ext z
  rw [ZFSet.mem_sep]
  constructor
  · intro hz
    obtain ⟨n, hn, b, -, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨s, hs, hsy, t, ht, hdt, hst⟩ := h.1 _ (zfNat_mem_omega (n + 1))
    obtain ⟨c, hc⟩ := mem_dom.mp (hdt ▸ zfNat_mem_iff.mpr n.lt_succ_self : zfNat n ∈ dom t)
    have := (isFunction_of_isFunc hxf).2 _ _ _ hz (h.2 s hs hsy t ht hst hc)
    exact ⟨hxf.1 hz, s, hs, hsy, t, ht, hst, this ▸ hc⟩
  · rintro ⟨-, s, hs, hsy, t, ht, hst, hz⟩
    exact h.2 s hs hsy t ht hst hz

section Part

variable (N : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ N.carrier) (hω : ZFSet.omega.{u} ⊆ κ)
  {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset N.carrier κ hκ hω) G) {K : CTM.{u}}
  (hKN : K.carrier ⊆ N.carrier) (hκK : κ ∈ K.carrier)

include hκ hω hG hKN hκK

private theorem part_eq : randomPart κ G K.carrier = (K.extend _
    (randomPoset_isGeneric_of_subset hκK hκ hω hKN hG)).carrier :=
  Set.ext fun _ ↦ ⟨fun ⟨_, h⟩ ↦ h, fun h ↦ ⟨K.model, h⟩⟩

private theorem subset_part : K.carrier ⊆ randomPart κ G K.carrier := by
  rw [part_eq N hκ hω hG hKN hκK]
  exact subset_genericExtension _ (randomPoset_isGeneric_of_subset hκK hκ hω hKN hG).one_mem

private theorem part_subset_of {T : Set ZFSet.{u}} [TransitiveModel T] (hKT : K.carrier ⊆ T)
    {A : ZFSet.{u}} (hA : A ∈ T) (hAG : ∀ p ∈ (randomPoset K.carrier κ hκK hω).P, p ∈ A ↔ p ∈ G) :
    randomPart κ G K.carrier ⊆ T := by
  have h := randomPoset_isGeneric_of_subset hκK hκ hω hKN hG
  rw [part_eq N hκ hω hG hKN hκK]
  refine genericExtension_subset_of_mem _ h.subset hKT ?_
  have hP := hKT (randomPoset K.carrier κ hκK hω).P_mem
  convert inter_mem hA hP using 1
  ext p
  rw [mem_genericSet h.subset, ZFSet.mem_inter]
  exact ⟨fun hp ↦ ⟨(hAG p hp.2).mpr hp.1, hp.2⟩, fun hp ↦ ⟨(hAG p hp.2).mp hp.1, hp.2⟩⟩

private theorem part_subset : randomPart κ G K.carrier ⊆ (N.extend _ hG).carrier := by
  have hs : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  exact part_subset_of N hκ hω hG hKN hκK (hKN.trans hs)
    (genericSet_mem_genericExtension _ hG.toIsFilter) fun p _ ↦ mem_genericSet hG.subset

private theorem part_mono {K' : CTM.{u}} (hK'N : K'.carrier ⊆ N.carrier)
    (hKK' : K.carrier ⊆ K'.carrier) : randomPart κ G K.carrier ⊆ randomPart κ G K'.carrier := by
  have hκK' := hKK' hκK
  have h := randomPoset_isGeneric_of_subset hκK' hκ hω hK'N hG
  have hs := subset_part N hκ hω hG hK'N hκK'
  rw [part_eq N hκ hω hG hK'N hκK'] at hs ⊢
  refine part_subset_of N hκ hω hG hKN hκK (hKK'.trans hs)
    (genericSet_mem_genericExtension _ h.toIsFilter) fun p hp ↦ ?_
  rw [mem_genericSet h.subset]
  exact and_iff_left (randomPoset_mem_of_subset hκK hκK' hω hKK' hp)

variable {g : ZFSet.{u}}

private theorem genericFun_mem_part
    (hg : GenericFun κ (genericSet (randomPoset N.carrier κ hκ hω) G) g) :
    g ∈ randomPart κ G K.carrier := by
  have h := randomPoset_isGeneric_of_subset hκK hκ hω hKN hG
  rw [part_eq N hκ hω hG hKN hκK]
  obtain ⟨g', hg', hgg⟩ := exists_genericFun K hκK hω h
  suffices g' = g from this ▸ hg'
  have hval (ξ) (hξ : ξ ∈ κ) : ∃ c, ZFSet.pair ξ c ∈ g ∧ ZFSet.pair ξ c ∈ g' := by
    obtain ⟨hD, hDd⟩ := rnd_decide_bit_dense hκK hω hξ
    obtain ⟨p, hp, hpD⟩ := h.meets_dense _ hD hDd
    obtain ⟨hpP, e, -, T, -, rfl, i, -, hi, hT⟩ := ZFSet.mem_sep.mp hpD
    obtain ⟨c, hc, hcg, t, ht, hct⟩ := exists_value hω hκK hg
      ((mem_genericSet hG.subset).mpr hp.1) hpP hi
    obtain ⟨c', hc', hcg', t', ht', hct'⟩ := exists_value hω hκK hgg
      ((mem_genericSet h.subset).mpr hp) hpP hi
    suffices c = c' from ⟨c, hcg, this ▸ hcg'⟩
    rcases eq_zero_or_one_of_mem_two hc with rfl | rfl <;>
      rcases eq_zero_or_one_of_mem_two hc' with rfl | rfl
    · rfl
    · exact (hT.elim (fun h ↦ h t ht hct) fun h ↦ h t' ht' hct').elim
    · exact (hT.elim (fun h ↦ h t' ht' hct') fun h ↦ h t ht hct).elim
    · rfl
  have hf := isFunction_of_isFunc hg.1
  have hf' := isFunction_of_isFunc hgg.1
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨ξ, hξ, b, -, rfl⟩ := ZFSet.mem_prod.mp (hgg.1.1 hz)
    obtain ⟨c, h1, h2⟩ := hval ξ hξ
    exact hf'.2 _ _ _ hz h2 ▸ h1
  · obtain ⟨ξ, hξ, b, -, rfl⟩ := ZFSet.mem_prod.mp (hg.1.1 hz)
    obtain ⟨c, h1, h2⟩ := hval ξ hξ
    exact hf.2 _ _ _ hz h1 ▸ h2

/-- **The reals of the extension of a submodel.** -/
private theorem mem_part_iff
    (hg : GenericFun κ (genericSet (randomPoset N.carrier κ hκ hω) G) g) {x : ZFSet.{u}}
    (hx : x ∈ cantorRealsIn (N.extend _ hG).carrier) : x ∈ randomPart κ G K.carrier ↔
      ∃ e ∈ K.carrier, ZFSet.IsFunc ZFSet.omega κ e ∧ ∃ H ∈ K.carrier,
        H ⊆ ZFSet.prod rndBinSeqs rndBinSeqs ∧ ∃ y ∈ cantorRealsIn (N.extend _ hG).carrier,
          Follows g e y ∧ Reads H y x := by
  have h := randomPoset_isGeneric_of_subset hκK hκ hω hKN hG
  have hgP := genericFun_mem_part N hκ hω hG hKN hκK hg
  have hs := part_subset N hκ hω hG hKN hκK
  have hKs := subset_part N hκ hω hG hKN hκK
  rw [part_eq N hκ hω hG hKN hκK] at hgP hs hKs ⊢
  obtain ⟨hxN, hxf⟩ := mem_cantorRealsIn.mp hx
  constructor
  · intro hxK
    have hgg : GenericFun κ (genericSet (randomPoset K.carrier κ hκK hω)
        {p | p ∈ G ∧ p ∈ (randomPoset K.carrier κ hκK hω).P}) g :=
      ⟨hg.1, fun p hp ↦ hg.2 p ((mem_genericSet hG.subset).mpr
        ((mem_genericSet h.subset).mp hp).1)⟩
    obtain ⟨e, he, hei, y, hy, H, hH, hr⟩ := exists_read K hκK hω h hgg hgP
      (mem_cantorRealsIn.mpr ⟨hxK, hxf⟩)
    obtain ⟨hyK, hyf⟩ := mem_cantorRealsIn.mp hy.1
    obtain ⟨hH, hHs⟩ := (mem_powersetIn (prod_mem rndBinSeqs_mem rndBinSeqs_mem)).mp hH
    exact ⟨e, he, hei.1, H, hH, hHs, y, mem_cantorRealsIn.mpr ⟨hs hyK, hyf⟩, hy.2, hr⟩
  · rintro ⟨e, he, hef, H, hH, -, y, hy, hf, hr⟩
    obtain ⟨y', hy'⟩ := exists_along hgP (hKs he) hg.1 hef
    have hy'f := (mem_cantorRealsIn.mp hy'.1).2
    have hyf := (mem_cantorRealsIn.mp hy).2
    have hyy : y = y' := by
      have hsub {a b : ZFSet.{u}} (ha : ZFSet.IsFunc ZFSet.omega (zfNat 2) a)
          (hb : ZFSet.IsFunc ZFSet.omega (zfNat 2) b) (ha' : Follows g e a)
          (hb' : Follows g e b) : a ⊆ b := fun z hz ↦ by
        obtain ⟨n, hn, c, -, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hz)
        obtain ⟨d, hd, -⟩ := hb.2 n hn
        obtain ⟨ξ, hξ, -⟩ := hef.2 n hn
        rwa [(isFunction_of_isFunc hg.1).2 _ _ _ (ha'.apply hξ hz) (hb'.apply hξ hd)]
      exact ZFSet.ext fun z ↦ ⟨fun hz ↦ hsub hyf hy'f hf hy'.2 hz,
        fun hz ↦ hsub hy'f hyf hy'.2 hf hz⟩
    exact mem_of_reads (hKs hH) (hyy ▸ (mem_cantorRealsIn.mp hy'.1).1) hx hr

end Part

/-! ### Codes of subsets of countable sets -/

/-- The real `c` codes the subset `x` of `A` along the map `π`. -/
private def Codes (π A c x : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair a n ∈ π → (a ∈ x ↔ ZFSet.pair n (zfNat 1) ∈ c)

section Codes

variable {S : Set ZFSet.{u}} [TransitiveModel S] {π A c x : ZFSet.{u}}

private theorem Codes.mem (hπ : π ∈ S) (hπi : ZFSet.IsFunc A ZFSet.omega π) (hA : A ∈ S)
    (hc : c ∈ S) (hx : x ⊆ A) (h : Codes π A c x) : x ∈ S := by
  have h1 : zfNat.{u} 1 ∈ S := trans omega_mem (zfNat_mem_omega 1)
  have hω := omega_mem (M := S)
  convert (sep_mem_of_definable (by zfdef) hA : ZFSet.sep (fun a ↦ ∃ n ∈ ZFSet.omega.{u},
    ZFSet.pair a n ∈ π ∧ ZFSet.pair n (zfNat 1) ∈ c) A ∈ S) using 1
  ext a
  rw [ZFSet.mem_sep]
  constructor
  · intro ha
    obtain ⟨n, hn, -⟩ := hπi.2 a (hx ha)
    have hnω := (ZFSet.pair_mem_prod.mp (hπi.1 hn)).2
    exact ⟨hx ha, n, hnω, hn, (h a (hx ha) n hnω hn).mp ha⟩
  · rintro ⟨ha, n, hn, han, hc⟩
    exact (h a ha n hn han).mpr hc

private theorem exists_codes (hπ : π ∈ S) (hπi : IsInjection A ZFSet.omega π) (hx : x ∈ S)
    (hxA : x ⊆ A) : ∃ c ∈ cantorRealsIn S, Codes π A c x := by
  have h0 : zfNat.{u} 0 ∈ S := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ S := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 0 ∈ zfNat 2 := zfNat_mem_iff.mpr two_pos
  have h3 : zfNat.{u} 1 ∈ zfNat 2 := zfNat_mem_iff.mpr one_lt_two
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable (M := S) (P := fun n b ↦
    (b = zfNat 1 ∧ ∃ a ∈ x, ZFSet.pair a n ∈ π) ∨ (b = zfNat 0 ∧ ¬ ∃ a ∈ x, ZFSet.pair a n ∈ π))
    omega_mem zfNat_two_mem (by zfdef) fun n _ ↦ by
      by_cases h : ∃ a ∈ x, ZFSet.pair a n ∈ π
      · exact ⟨_, h3, .inl ⟨rfl, h⟩⟩
      · exact ⟨_, h2, .inr ⟨rfl, h⟩⟩
  have hfc := isFunction_of_isFunc hcf
  refine ⟨c, mem_cantorRealsIn.mpr ⟨hc, hcf⟩, fun a ha n hn han ↦ ⟨fun hax ↦ ?_, fun hnc ↦ ?_⟩⟩
  · obtain ⟨h, -⟩ | ⟨-, h⟩ := hcs n hn
    · exact h ▸ pair_apply_mem hfc ((dom_eq_of_isFunc hcf).symm ▸ hn)
    · exact (h ⟨a, hax, han⟩).elim
  · obtain ⟨-, b, hb, hbn⟩ | ⟨h, -⟩ := hcs n hn
    · exact hπi.2 a ha b (hxA hb) n hn han hbn ▸ hb
    · rw [apply_eq_of_mem hfc hnc] at h
      exact (zfNat_zero_ne_zfNat_one h.symm).elim

end Codes

private theorem definable_follows {S : Set ZFSet.{u}} [TransitiveModel S] :
    Definable3 S Follows.{u} :=
  (pureDelta0_follows 0 1 2).toDefinable3 (M := S) [] (by simp)

private theorem definable_reads {S : Set ZFSet.{u}} [TransitiveModel S] :
    Definable3 S Reads.{u} := by
  have h1 := rndBinSeqs_mem (M := S)
  have h2 := omega_mem (M := S)
  unfold Reads
  zfdef

private theorem codeSet_mem {S : Set ZFSet.{u}} [TransitiveModel S]
    {L Q E S₁ B S₂ g π A : ZFSet.{u}}
    (hL : L ∈ S) (hQ : Q ∈ S) (hE : E ∈ S) (hS₁ : S₁ ∈ S) (hB : B ∈ S) (hS₂ : S₂ ∈ S) (hg : g ∈ S)
    (hπ : π ∈ S) (hA : A ∈ S) : ZFSet.pairSep (fun β x ↦ ∃ e ∈ E, ZFSet.pair β e ∈ S₁ ∧ ∃ H ∈ B,
      ZFSet.pair β H ∈ S₂ ∧ ∃ y ∈ cantorRealsIn S, Follows g e y ∧ ∃ c ∈ cantorRealsIn S,
        Reads H y c ∧ Codes π A c x) L Q ∈ S := by
  have hC := cantorRealsIn_mem (M := S)
  have hω := omega_mem (M := S)
  have h1 : zfNat.{u} 1 ∈ S := trans omega_mem (zfNat_mem_omega 1)
  have hF := definable_follows (S := S)
  have hR := definable_reads (S := S)
  unfold Codes
  exact pairSep_mem (by zfdef [hF, hR]) hL hQ

/-- **The levels of a random extension.** -/
theorem IsLevels.random {M : Set ZFSet.{u}} [TransitiveModel M] {N : CTM.{u}}
    {V : ZFSet.{u} → Set ZFSet.{u}} (hV : IsLevels M N.carrier V)
    (hK : ∀ β ∈ aleph1In N.carrier, ∃ K : CTM.{u}, K.carrier = V β) {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hκ : κ ∈ N.carrier) (hω : ZFSet.omega.{u} ⊆ κ)
    (hS : ∃ S ∈ N.carrier, ∀ β ∈ aleph1In N.carrier, ∀ x, x ⊆ ZFSet.prod ZFSet.omega κ →
      (ZFSet.pair β x ∈ S ↔ x ∈ V β))
    (hcov : ∀ e ∈ N.carrier, ZFSet.IsFunc ZFSet.omega κ e → ∃ β ∈ aleph1In N.carrier, e ∈ V β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset N.carrier κ hκ hω) G) :
    IsLevels M (N.extend _ hG).carrier (fun β ↦ randomPart κ G (V β)) := by
  have hs : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := ccc_aleph1In_eq N _ (randomPoset_hasCCC hκ hω) hG
  obtain ⟨g, hg, hgg⟩ := exists_genericFun N hκ hω hG
  have hB := rndBinSeqs_mem (M := M)
  have hBc : IsCountableIn M (ZFSet.prod rndBinSeqs rndBinSeqs) :=
    isCountableIn_prod hB hB isCountableIn_rndBinSeqs isCountableIn_rndBinSeqs
  have hsub {β : ZFSet.{u}} (hβ : β ∈ aleph1In N.carrier) {K : CTM.{u}} (h : K.carrier = V β) :
      K.carrier ⊆ N.carrier ∧ κ ∈ K.carrier := ⟨h ▸ hV.sub β hβ, h ▸ hV.base β hβ hκM⟩
  have hmodel : ∀ β ∈ aleph1In N.carrier, TransitiveModel (randomPart κ G (V β)) := by
    intro β hβ
    obtain ⟨K, h⟩ := hK β hβ
    obtain ⟨h2, h3⟩ := hsub hβ h
    rw [← h, part_eq N hκ hω hG h2 h3]
    infer_instance
  have hVp : ∀ β ∈ aleph1In N.carrier, V β ⊆ randomPart κ G (V β) := by
    intro β hβ
    obtain ⟨K, h⟩ := hK β hβ
    obtain ⟨h2, h3⟩ := hsub hβ h
    rw [← h]
    exact subset_part N hκ hω hG h2 h3
  have hpN : ∀ β ∈ aleph1In N.carrier, randomPart κ G (V β) ⊆ (N.extend _ hG).carrier := by
    intro β hβ
    obtain ⟨K, h⟩ := hK β hβ
    obtain ⟨h2, h3⟩ := hsub hβ h
    rw [← h]
    exact part_subset N hκ hω hG h2 h3
  have hiff {β x : ZFSet.{u}} (hβ : β ∈ aleph1In N.carrier)
      (hx : x ∈ cantorRealsIn (N.extend _ hG).carrier) : x ∈ randomPart κ G (V β) ↔
      ∃ e ∈ V β, ZFSet.IsFunc ZFSet.omega κ e ∧ ∃ H ∈ V β,
        H ⊆ ZFSet.prod rndBinSeqs rndBinSeqs ∧ ∃ y ∈ cantorRealsIn (N.extend _ hG).carrier,
          Follows g e y ∧ Reads H y x := by
    obtain ⟨K, h⟩ := hK β hβ
    obtain ⟨h2, h3⟩ := hsub hβ h
    rw [← h]
    exact mem_part_iff N hκ hω hG h2 h3 hgg hx
  constructor <;> rw [h1]
  · exact hmodel
  · exact fun β hβ ↦ (hV.base β hβ).trans (hVp β hβ)
  · exact hpN
  · intro β hβ α hα
    have hα' := isOrdinal_aleph1In.isTransitive _ hβ hα
    obtain ⟨K, h⟩ := hK α hα'
    obtain ⟨K', h'⟩ := hK β hβ
    obtain ⟨h2, h3⟩ := hsub hα' h
    obtain ⟨h4, -⟩ := hsub hβ h'
    rw [← h, ← h']
    exact part_mono N hκ hω hG h2 h3 h4 (h ▸ h' ▸ hV.mono β hβ α hα)
  · intro A hA hAc
    obtain ⟨π, hπ, hπi⟩ := hAc
    obtain ⟨S₁, hS₁, hS₁V⟩ := hS
    obtain ⟨S₂, hS₂, hS₂V⟩ := hV.level _ (prod_mem hB hB) hBc
    have hMN {β : ZFSet.{u}} (hβ : β ∈ aleph1In N.carrier) := (hV.base β hβ).trans (hVp β hβ)
    have hMK : M ⊆ (N.extend _ hG).carrier :=
      (hMN omega_mem_aleph1In).trans (hpN _ omega_mem_aleph1In)
    have hE := funsIn_mem (omega_mem (M := N.carrier)) hκ
    have hP := powersetIn_mem (hMK hA)
    have hQ := powersetIn_mem (hMK (prod_mem hB hB))
    refine ⟨_, codeSet_mem (hs aleph1In_mem) hP (hs hE) (hs hS₁) hQ (hs hS₂) hg (hMK hπ) (hMK hA),
      fun β hβ x hx ↦ ?_⟩
    have := hmodel β hβ
    rw [NoNewReals.pair_mem_pairSep]
    constructor
    · rintro ⟨-, -, e, he, heβ, H, hH, hHβ, y, hy, hf, c, hc, hr, hcx⟩
      have hef := ((mem_funsIn omega_mem hκ).mp he).2
      have hHs := ((mem_powersetIn (hMK (prod_mem hB hB))).mp hH).2
      exact hcx.mem (hMN hβ hπ) hπi.1 (hMN hβ hA) ((hiff hβ hc).mpr ⟨e,
        (hS₁V β hβ e hef.1).mp heβ, hef, H, (hS₂V β hβ H hHs).mp hHβ, hHs, y, hy, hf, hr⟩) hx
    · intro hxβ
      obtain ⟨c, hc, hcx⟩ := exists_codes (hMN hβ hπ) hπi hxβ hx
      obtain ⟨hcβ, hcf⟩ := mem_cantorRealsIn.mp hc
      have hc := mem_cantorRealsIn.mpr ⟨hpN β hβ hcβ, hcf⟩
      obtain ⟨e, he, hef, H, hH, hHs, y, hy, hf, hr⟩ := (hiff hβ hc).mp hcβ
      exact ⟨hβ, (mem_powersetIn (hMK hA)).mpr ⟨hpN β hβ hxβ, hx⟩, e,
        (mem_funsIn omega_mem hκ).mpr ⟨hV.sub β hβ he, hef⟩, (hS₁V β hβ e hef.1).mpr he, H,
        (mem_powersetIn (hMK (prod_mem hB hB))).mpr ⟨hs (hV.sub β hβ hH), hHs⟩,
        (hS₂V β hβ H hHs).mpr hH, y, hy, hf, c, hc, hr, hcx⟩
  · intro A hA hAc x hxN hx
    obtain ⟨π, hπ, hπi⟩ := hAc
    have hMN {β : ZFSet.{u}} (hβ : β ∈ aleph1In N.carrier) := (hV.base β hβ).trans (hVp β hβ)
    have hMK : M ⊆ (N.extend _ hG).carrier :=
      (hMN omega_mem_aleph1In).trans (hpN _ omega_mem_aleph1In)
    obtain ⟨c, hc, hcx⟩ := exists_codes (hMK hπ) hπi hxN hx
    obtain ⟨e, he, hei, y, hy, H, hH, hr⟩ := exists_read N hκ hω hG hgg hg hc
    obtain ⟨hHN, hHs⟩ := (mem_powersetIn (prod_mem rndBinSeqs_mem rndBinSeqs_mem)).mp hH
    obtain ⟨β₁, hβ₁, h₁⟩ := hcov e he hei.1
    obtain ⟨β₂, hβ₂, h₂⟩ := hV.cover _ (prod_mem hB hB) hBc H hHN hHs
    obtain ⟨β, hβ, he, hH⟩ : ∃ β ∈ aleph1In N.carrier, e ∈ V β ∧ H ∈ V β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ₁)
        (isOrdinal_aleph1In.mem hβ₂) with h | h | h
      · exact ⟨β₂, hβ₂, hV.mono _ hβ₂ _ h h₁, h₂⟩
      · exact ⟨β₂, hβ₂, h ▸ h₁, h₂⟩
      · exact ⟨β₁, hβ₁, h₁, hV.mono _ hβ₁ _ h h₂⟩
    have := hmodel β hβ
    exact ⟨β, hβ, hcx.mem (hMN hβ hπ) hπi.1 (hMN hβ hA) ((hiff hβ hc).mpr
      ⟨e, he, hei.1, H, hH, hHs, y, hy.1, hy.2, hr⟩) hx⟩

/-- The functions of the extension of a level are bounded by functions of the level. -/
theorem exists_bound_randomPart {N : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ N.carrier)
    (hω : ZFSet.omega.{u} ⊆ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset N.carrier κ hκ hω) G) {K : CTM.{u}} (hKN : K.carrier ⊆ N.carrier)
    (hκK : κ ∈ K.carrier) {f : ZFSet.{u}} (hf : f ∈ randomPart κ G K.carrier)
    (hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
    ∃ h ∈ K.carrier, ZFSet.IsFunc ZFSet.omega ZFSet.omega h ∧ EventuallyLe f h := by
  rw [part_eq N hκ hω hG hKN hκK] at hf
  obtain ⟨h, hh, hle⟩ := randomPoset_omega_omega_bounding K hκK hω
    (randomPoset_isGeneric_of_subset hκK hκ hω hKN hG) f (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  obtain ⟨h1, h2⟩ := mem_omegaFunsIn.mp hh
  exact ⟨h, h1, h2, hle⟩

end TopologyByExample.Forcing.CompactnessFails
