/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.Sequence.Nodes
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# The generic point

The trees in a generic filter determine a point of Cantor space, which lies in none of the
closed sets of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

/-- All nodes of the tree `T` are comparable with its node `t`. -/
def Stem (T t : ZFSet.{u}) : Prop := t ∈ T ∧ ∀ v ∈ T, v ⊆ t ∨ t ⊆ v

theorem stem_subtree {T t : ZFSet.{u}} (ht : t ∈ T) :
    Stem (subtreeAt T t) t :=
  ⟨ZFSet.mem_sep.mpr ⟨ht, .inl fun _ h ↦ h⟩, fun _ hv ↦ (ZFSet.mem_sep.mp hv).2⟩

/-- If the family is point-countable and there is a thin tree, then the forcing adds a point which
lies in none of the coded sets. -/
theorem exists_new_point (M : CTM.{u}) {I R T₀ : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hR : R ∈ M.carrier) (hc : PointCountable M.carrier I R) (hT₀ : IsThin M.carrier I R T₀)
    {G : Set ZFSet.{u}} (hG : IsGeneric (thinPoset M.carrier hI hR) G) :
    ∃ y ∈ (M.extend _ hG).carrier, IsPoint y ∧ ∀ i ∈ I, ¬RowBranch R i y := by
  let Q := thinPoset M.carrier hI hR
  have hthin := definable_isThin (V := M.carrier) hI hR
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hcond {T} (h : T ∈ Q.P) : ∃ S, IsThin M.carrier I R S ∧ S ⊆ T := by
    rcases thinPoset_mem.mp h with rfl | ⟨-, h⟩
    · exact ⟨T₀, hT₀, hT₀.1.2.1⟩
    · exact ⟨T, h, fun _ h ↦ h⟩
  have hle {S T} (hS : IsThin M.carrier I R S) (hT : T ∈ Q.P) (h : S ⊆ T) : Q.Le S T :=
    thinPoset_le.mpr ⟨.inr ⟨hc, hS⟩, thinPoset_mem.mp hT, h⟩
  have meet {A : ZFSet.{u} → Prop} (hA : Definable1 M.carrier A)
      (h : ∀ T, IsThin M.carrier I R T → ∃ t ∈ T, A (subtreeAt T t)) :
      ∃ T ∈ G, IsThin M.carrier I R T ∧ A T := by
    obtain ⟨T, hT, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun T ↦ IsThin M.carrier I R T ∧ A T) (hthin.and hA) (fun T hT _ ↦ by
        obtain ⟨S, hS, hST⟩ := hcond hT
        obtain ⟨t, ht, hA⟩ := h S hS
        have hs := hS.subtree ht
        have hsub : subtreeAt S t ⊆ T := fun _ hv ↦ hST (ZFSet.mem_sep.mp hv).1
        have hl := hle hs hT hsub
        exact ⟨_, hl.mem_left, hl, hs, hA⟩)
    exact ⟨T, hT, h⟩
  let Good (t : ZFSet.{u}) := ∃ T ∈ G, IsThin M.carrier I R T ∧ Stem T t
  have hgood {t} (h : Good t) : t ∈ rndBinSeqs.{u} := by
    obtain ⟨T, -, hT, h, -⟩ := h
    exact hT.1.2.1 h
  have hcomp {s t} (hs : Good s) (ht : Good t) (hd : dom s ⊆ dom t) : s ⊆ t := by
    have hsB := hgood hs
    have htB := hgood ht
    obtain ⟨S, hSG, -, -, hS⟩ := hs
    obtain ⟨T, hTG, -, -, hT⟩ := ht
    obtain ⟨W, hW, hWS, hWT⟩ := hG.directed hSG hTG
    obtain ⟨U, hU, hUW⟩ := hcond (hG.subset hW)
    obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs htB
    have hu₀ := hU.1.2.2.1
    obtain ⟨v, hv, -, hnv⟩ := exists_long hU.1 hu₀ (n+1)
    have hvW := hUW hv
    have hvB := hU.1.2.1 hv
    have hdt : dom t ⊆ dom v := by
      rw [hn]
      exact fun x hx ↦ hnv (ZFSet.mem_insert_of_mem _ hx)
    have h₁ := subset_of_comparable hsB hvB (hS v ((thinPoset_le.mp hWS).2.2 hvW)).symm
      fun _ h ↦ hdt (hd h)
    have h₂ := subset_of_comparable htB hvB (hT v ((thinPoset_le.mp hWT).2.2 hvW)).symm hdt
    obtain ⟨_, -, hf⟩ := exists_isFunc_of_mem_rndBinSeqs hvB
    exact node_subset (isFunction_of_isFunc hf) hsB h₁ h₂ hd
  have hex (n : ℕ) : ∃ t, Good t ∧ dom t = zfNat n := by
    have hn : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
    obtain ⟨T, hT, hTt, t, ht, hd, hst⟩ := meet (A := fun T ↦ ∃ t ∈ T, zfNat n ⊆ dom t ∧
      ∀ v ∈ T, v ⊆ t ∨ t ⊆ v) (by zfdef) (fun T hT ↦ by
        have hu₀ := hT.1.2.2.1
        obtain ⟨v, hv, -, hnv⟩ := exists_long hT.1 hu₀ n
        have h := stem_subtree hv
        exact ⟨v, hv, v, h.1, hnv, h.2⟩)
    have htB := hTt.1.2.1 ht
    obtain ⟨m, hm, hf⟩ := exists_isFunc_of_mem_rndBinSeqs htB
    obtain ⟨s, hs, hst', hds⟩ : ∃ s ∈ T, s ⊆ t ∧ dom s = zfNat n := by
      have hsub : restrict t (zfNat n) ⊆ t := fun p hp ↦ (mem_restrict.mp hp).1
      have hdv : dom (restrict t (zfNat n)) = zfNat n := dom_restrict_of_subset hd
      have hv : restrict t (zfNat n) ∈ rndBinSeqs.{u} := by
        refine node_of_isFunc (n := n) ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩
        · obtain ⟨hpx, a, ha, b, rfl⟩ := mem_restrict.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hf.1 hpx)).2⟩
        · obtain ⟨b, hb⟩ := mem_dom.mp (hd ha)
          exact ⟨b, pair_mem_restrict.mpr ⟨hb, ha⟩, fun c hc ↦
            (isFunction_of_isFunc hf).2 a _ _ (pair_mem_restrict.mp hc).1 hb⟩
      exact ⟨_, hTt.1.2.2.2.1 t ht _ (node_fin hv) hsub, hsub, hdv⟩
    exact ⟨s, ⟨T, hT, hTt, hs, fun v hv ↦ by
      rcases hst v hv with h | h
      · exact node_comparable (isFunction_of_isFunc hf) (hTt.1.2.1 hv) (hTt.1.2.1 hs) h hst'
      · exact .inr fun _ hz ↦ h (hst' hz)⟩, hds⟩
  choose t ht hdt using hex
  let W := (M.extend _ hG).carrier
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hGW : genericSet Q G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet Q G ↔ t ∈ G := mem_genericSet hG.subset
  have hthinP : ZFSet.sep (IsThin M.carrier I R) Q.P ∈ W := hVW (sep_mem_of_definable hthin Q.P_mem)
  have hprod : ZFSet.prod ZFSet.omega.{u} (zfNat 2) ∈ W :=
    prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2))
  let y := ZFSet.sep (fun z ↦ ∃ T ∈ ZFSet.sep (IsThin M.carrier I R) Q.P, T ∈ genericSet Q G ∧
    ∃ t ∈ T, z ∈ t ∧ ∀ v ∈ T, v ⊆ t ∨ t ⊆ v) (ZFSet.prod ZFSet.omega.{u} (zfNat 2))
  have hy : y ∈ W := sep_mem_of_definable (by zfdef) hprod
  have hyi {z} : z ∈ y ↔ ∃ t, Good t ∧ z ∈ t := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, T, hT, hTG, t, ht, hz, h⟩
      exact ⟨t, ⟨T, hgs.mp hTG, (ZFSet.mem_sep.mp hT).2, ht, h⟩, hz⟩
    · rintro ⟨t, h, hz⟩
      obtain ⟨n, -, hf⟩ := exists_isFunc_of_mem_rndBinSeqs (hgood h)
      obtain ⟨T, hT, hTt, ht, h⟩ := h
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha, hb⟩,
        T, ZFSet.mem_sep.mpr ⟨hG.subset hT, hTt⟩, hgs.mpr hT, t, ht, hz, h⟩
  have hpt : IsPoint y := point_of_chain (t := t) (fun j ↦ hgood (ht j))
    (fun j ↦ hcomp (ht j) (ht (j+1)) (by
      rw [hdt, hdt]; exact fun _ h ↦ ZFSet.mem_insert_of_mem _ h))
    (fun j ↦ (hdt j).symm ▸ fun _ h ↦ h) (fun p ↦ hyi.trans ⟨fun ⟨s, hs, hp⟩ ↦ by
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs (hgood hs)
      exact ⟨n, hcomp hs (ht n) (by rw [hn, hdt]) hp⟩,
      fun ⟨j, hp⟩ ↦ ⟨t j, ht j, hp⟩⟩)
  refine ⟨y, hy, hpt, fun i hi hb ↦ ?_⟩
  have hiV : i ∈ M.carrier := trans hI hi
  obtain ⟨T, hT, hTt, s, hs, hiR, hst⟩ := meet (A := fun T ↦ ∃ t ∈ T, ZFSet.pair i t ∉ R ∧
    ∀ v ∈ T, v ⊆ t ∨ t ⊆ v) (by zfdef) (fun T hT ↦ by
      have hu₀ := hT.1.2.2.1
      obtain ⟨v, hv, -, hiv⟩ := hT.2 i hi _ hu₀
      have h := stem_subtree hv
      exact ⟨v, hv, v, h.1, hiv, h.2⟩)
  exact hiR (hb s (hTt.1.2.1 hs) fun z hz ↦ hyi.mpr ⟨s, ⟨T, hT, hTt, hs, hst⟩, hz⟩)

end TopologyByExample.Forcing.PartitionForcing
