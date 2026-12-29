/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Generic
public import TopologyByExample.Forcing.EfimovTree.Internal
public import TopologyByExample.Forcing.IndependentSplitting.CohenStep
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The system of nodes in the last model of the iteration

A node is a set `s` of ordinals below a countable ordinal `b`. Its level is the least limit stage of
the iteration which contains it, and its real is the block with number `b` of the function which is
added at this stage. This gives a system in the last model.

* `realSet`: the reals along a branch;
* `exists_split`: a real of level `ρ` splits each unbounded set of levels which is given at the
  stage `ρ` by conditions which do not mention the block of the node;
* `realTriples`, `sideTriples`, `isSystem`: the system.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs
open Filling (pairSep_subset)

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {α a b c d e g i k n s t x ρ C C' H' I K : ZFSet.{u}}

/-! ### The reals along a branch -/

/-- The reals of the restrictions of the branch `s`. -/
noncomputable def realSet (M : CTM.{u}) (d c g s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun b n ↦ DataAt M d c g (s ∩ b) (∅ ∩ b) b n) (aleph1In M.carrier) ZFSet.omega

theorem pair_mem_realSet (hb : b ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega.{u}) :
    ZFSet.pair b n ∈ realSet M d c g s ↔ DataAt M d c g (s ∩ b) (∅ ∩ b) b n :=
  pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hb, hn, h⟩⟩

theorem inter_inter_of_subset (h : a ⊆ b) : (s ∩ b) ∩ a = s ∩ a := by
  ext z
  simp only [ZFSet.mem_inter]
  exact ⟨fun h' ↦ ⟨h'.1.1, h'.2⟩, fun h' ↦ ⟨⟨h'.1, h h'.2⟩, h'.2⟩⟩

theorem inter_eq_self (h : s ⊆ b) : s ∩ b = s := by
  ext z
  exact ZFSet.mem_inter.trans (and_iff_left_of_imp fun hz ↦ h hz)

/-- The reals at the places up to `a` depend only on the restriction to `a`. -/
theorem pair_mem_realSet_inter (ha : a ∈ aleph1In M.carrier) (hb : b ∈ insert a a)
    (hn : n ∈ ZFSet.omega.{u}) :
    ZFSet.pair b n ∈ realSet M d c g (s ∩ a) ↔ ZFSet.pair b n ∈ realSet M d c g s := by
  have hba : b ⊆ a := (ZFSet.mem_insert_iff.mp hb).elim (· ▸ fun _ h ↦ h)
    ((isOrdinal_aleph1In.mem ha).isTransitive b ·)
  have hbO : b ∈ aleph1In M.carrier := (ZFSet.mem_insert_iff.mp hb).elim (· ▸ ha)
    (mem_aleph1_trans · ha)
  rw [pair_mem_realSet hbO hn, pair_mem_realSet hbO hn, inter_inter_of_subset hba]

section Definable

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem realSet_mem (hN : M.carrier ⊆ N) (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) (hs : s ∈ N) :
    realSet M d c g s ∈ N :=
  pairSep_mem (definable_dataAt hN hg hd hc hs (empty_mem N)) (hN aleph1In_mem) omega_mem

/-- The real of a node as a definable relation. -/
theorem definable_data (hN : M.carrier ⊆ N) (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) :
    Definable3 N (fun s b n ↦ DataAt M d c g s ∅ b n) := by
  have h1 := definable_lives hN hg
  have h3 := hN (aleph1In_mem (M := M.carrier))
  have h4 := hN (aleph2In_mem (M := M.carrier))
  have h5 := hN (cohen_mem (N := M.carrier))
  have h6 := definable_isLim (N := N)
  have h7 := one_mem N
  have h8 := empty_mem N
  unfold DataAt IndependentSplitting.IsLevel BitAt
  generalize aleph1In M.carrier = O, aleph2In M.carrier = A, cohen M.carrier = Q at *
  tvdef [h1, h6]

end Definable

/-! ### The new reals -/

variable (hG : IsGeneric (B.poset B.index_top) G)

theorem empty_inter : (∅ ∩ b : ZFSet.{u}) = ∅ := by
  ext z
  simp only [ZFSet.mem_inter, ZFSet.notMem_empty, false_and]

theorem empty_inter_mem {N : Set ZFSet.{u}} [TransitiveModel N] : (∅ ∩ b : ZFSet.{u}) ∈ N := by
  rw [empty_inter]
  exact empty_mem N

/-- A new real simultaneously splits finite sets of places with unbounded minimum levels,
given at the same stage by conditions which do not mention the block of the node. -/
theorem exists_split [Book.Ccc B] {H : Set ZFSet.{u}} (hd : IsBlocks M.carrier d)
    (hI : IsNumbering (aleph1In M.carrier) I) (hIM : I ∈ M.carrier) (hcM : c ∈ M.carrier)
    (hρ : ρ ∈ aleph2In M.carrier)
    (hX : IsGenExt (St hG (B.index_lt hρ)) (St hG (B.index_succ hρ))
      (cohen (St hG (B.index_lt hρ))) (cohenLe (St hG (B.index_lt hρ))) H)
    (hbit : ∀ δ ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u},
      (Bit H (place d δ n) {∅} ↔ BitAt M d c (gs (G := G) B.index_top) ρ δ n))
    (hb : b ∈ aleph1In M.carrier) (hs : s ⊆ b)
    (hl : IndependentSplitting.IsLevel M (gs (G := G) B.index_top) ρ s ∅)
    (hC : IsSides (aleph1In M.carrier) I s (realSet M d c (gs (G := G) B.index_top) s) C)
    (hK : K ∈ St hG (B.index_lt hρ)) (hKp : ∀ p L, ZFSet.pair p L ∈ K → p ∈ cohen M.carrier ∧
      L ∈ finSubsetsIn M.carrier b ∧ ∀ m ∈ ZFSet.omega.{u}, ∀ j, ZFSet.pair (place d b m) j ∉ p)
    (hinf : ∀ k ∈ ZFSet.omega.{u}, ∃ L, ∃ p ∈ H, ZFSet.pair p L ∈ K ∧
      ∀ e ∈ L, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ LevelAt I C s b e n)
    (P : Prop) (hk : k ∈ ZFSet.omega.{u}) :
    ∃ L, ∃ p ∈ H, ZFSet.pair p L ∈ K ∧ ∀ e ∈ L, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧
      (ZFSet.pair b n ∈ realSet M d c (gs (G := G) B.index_top) s ↔ P) ∧ LevelAt I C s b e n := by
  classical
  have hi := B.index_lt hρ
  have ht := B.index_top
  have hρt := B.index_subset ht hρ
  have hN := ground_subset hG hi
  have h1 := aleph1_st hG hi
  have hO : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  have hsO : s ⊆ aleph1In M.carrier := fun _ h ↦ hO.isTransitive b hb (hs h)
  have h0O (b : ZFSet.{u}) : (∅ ∩ b : ZFSet.{u}) ⊆ aleph1In M.carrier := by
    rw [empty_inter]
    exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have h0O' : (∅ : ZFSet.{u}) ⊆ aleph1In M.carrier := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  obtain ⟨hlim, hsρ, -, -⟩ := (isLevel_iff hG ht hi (B.index_subset hi) hsO h0O').mp hl
  have hg := gs_mem hG hi
  have hdN := hN hd.mem
  have hcN := hN hcM
  let W := ZFSet.sep (fun c ↦ ¬ ∃ a ∈ ρ, IndependentSplitting.IsLevel M (gs (G := G) hi) a (s ∩ c)
    (∅ ∩ c)) (insert b b)
  have hW : W ∈ St hG hi := by
    have hL₁ := definable_lives_inter hN hg hsρ
    have hL₂ := definable_lives_inter hN hg (empty_mem (St hG hi))
    have hlim := definable_isLim (N := St hG hi)
    have hρN := hN (B.index_mem hi)
    refine sep_mem_of_definable ?_ (insert_mem (hN (trans aleph1In_mem hb))
      (hN (trans aleph1In_mem hb)))
    unfold IndependentSplitting.IsLevel
    tvdef [hL₁, hL₂, hlim]
  have hlev {c' : ZFSet.{u}} (hc' : c' ∈ aleph1In M.carrier) : ∃ a, (a ∈ ρ ∨ a = ρ) ∧
      IndependentSplitting.IsLevel M (gs (G := G) ht) a (s ∩ c') (∅ ∩ c') := by
    obtain ⟨a, -, ha, h⟩ := exists_isLevel hG hi hlim (inter_sub hsO) (h0O c')
      (inter_mem hsρ (hN (trans aleph1In_mem hc'))) empty_inter_mem
    exact ⟨a, ha, h⟩
  have hdata {a c' n : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier)
      (h : IndependentSplitting.IsLevel M (gs (G := G) ht) a (s ∩ c') (∅ ∩ c')) :
      DataAt M d c (gs (G := G) ht) (s ∩ c') (∅ ∩ c') c' n ↔ BitAt M d c (gs (G := G) ht) a c' n :=
    dataAt_iff hG ht ha h
  have hcong {a c' : ZFSet.{u}} (ha : a ∈ ρ) : IndependentSplitting.IsLevel M (gs (G := G) hi) a
      (s ∩ c') (∅ ∩ c') ↔ IndependentSplitting.IsLevel M (gs (G := G) ht) a (s ∩ c') (∅ ∩ c') :=
    isLevel_congr hG hi (B.index_of_mem hi ha) (B.subset_of_mem hi ha) (inter_sub hsO) (h0O c')
  have hm : IsMixed H d W (realSet M d c (gs (G := G) hi) s) b
      (realSet M d c (gs (G := G) ht) s) := by
    refine ⟨fun c' hc' hcW m hm ↦ ?_, fun c' hc' hcW m hm ↦ ?_⟩
    · have hcO := mem_aleph1_trans hc' hb
      obtain ⟨a, ha, hla⟩ := hlev hcO
      obtain rfl := ha.resolve_left fun ha ↦ (ZFSet.mem_sep.mp hcW).2 ⟨a, ha, (hcong ha).mpr hla⟩
      rw [pair_mem_realSet hcO hm, hdata hρt hla, hbit c' hcO m hm]
    · have hcO := mem_aleph1_trans hc' hb
      obtain ⟨a, ha, hla⟩ : ∃ a ∈ ρ, IndependentSplitting.IsLevel M (gs (G := G) hi) a (s ∩ c')
          (∅ ∩ c') := by
        by_contra h
        exact hcW (ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert_of_mem _ hc', h⟩)
      rw [pair_mem_realSet hcO hm, pair_mem_realSet hcO hm, dataAt_iff hG hi ha hla,
        hdata (B.index_subset hi ha) ((hcong ha).mp hla)]
  have hlast (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) :
      ZFSet.pair b m ∈ realSet M d c (gs (G := G) ht) s ↔ Bit H (place d b m) {∅} := by
    rw [pair_mem_realSet hb hm, hbit b hb m hm]
    refine hdata hρt ?_
    rwa [inter_eq_self hs, empty_inter]
  have hr₀ := realSet_mem hN hg hdN hcN hsρ (M := M)
  have hc1 := cohen_eq (M := M) h1
  have hd' := hd.up hN h1
  rw [← finSubsetsIn_eq_of_subset hN (trans aleph1In_mem hb)] at hKp
  rw [← h1] at hI hC hb
  obtain ⟨L, p, hp, hpL, hl⟩ := exists_level_bits hX hd' hI (hN hIM) hsρ hr₀ hW hC hb hm hK
    (hc1.symm ▸ hKp) hinf (i := if P then {∅} else ∅) (by
      split
      exacts [mem_two.mpr (.inr rfl), mem_two.mpr (.inl rfl)]) hk
  refine ⟨L, p, hp, hpL, fun e he ↦ ?_⟩
  obtain ⟨n, hn, hkn, hbn, h⟩ := hl e he
  refine ⟨n, hn, hkn, (hlast n hn).trans ?_, h⟩
  by_cases hP : P
  · rw [ite_eq_left hP] at hbn
    exact iff_of_true hbn hP
  · rw [ite_eq_right hP] at hbn
    exact iff_of_false (fun h ↦ zero_ne_one (Bit.unique hX hbn h)) hP

/-! ### The system -/

section System

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The set of all triples `(b, s, n)` such that `n` belongs to the real of the node `s` of
length `b`. -/
noncomputable def realTriples (M : CTM.{u}) (N : Set ZFSet.{u}) [TransitiveModel N]
    (d c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ b ∈ aleph1In N, ∃ s ∈ powersetIn N (aleph1In N), ∃ n ∈ ZFSet.omega.{u},
    z = ZFSet.pair b (ZFSet.pair s n) ∧ DataAt M d c g s ∅ b n)
      (ZFSet.prod (aleph1In N) (ZFSet.prod (powersetIn N (aleph1In N)) ZFSet.omega))

/-- The set `C` consists of the sides along the branch `s`. -/
def Along (M : CTM.{u}) (O I d c g s C : ZFSet.{u}) : Prop := IsSides O I s (realSet M d c g s) C

/-- The set of all triples `(b, s, e)` such that the branches which leave the node `s` of length `b`
at `e` are on the side `1`. -/
noncomputable def sideTriples (M : CTM.{u}) (N : Set ZFSet.{u}) [TransitiveModel N]
    (I d c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ b ∈ aleph1In N, ∃ s ∈ powersetIn N (aleph1In N), ∃ e ∈ aleph1In N,
    z = ZFSet.pair b (ZFSet.pair s e) ∧ ∃ C ∈ powersetIn N (ZFSet.prod (aleph1In N) (aleph1In N)),
      Along M (aleph1In N) I d c g s C ∧ ZFSet.pair b e ∈ C)
        (ZFSet.prod (aleph1In N) (ZFSet.prod (powersetIn N (aleph1In N)) (aleph1In N)))

theorem exists_along (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier) (hIN : I ∈ N)
    (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) (hs : s ∈ N) :
    ∃ C ∈ powersetIn N (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)),
      Along M (aleph1In M.carrier) I d c g s C := by
  have hO := aleph1In_mem (M := N)
  obtain ⟨C, hC, hCs, h⟩ := exists_isSides hIN hs (realSet_mem (M := M) hN hg hd hc hs)
  rw [h1] at hO hCs h
  exact ⟨C, (mem_powersetIn (prod_mem hO hO)).mpr ⟨hC, hCs⟩, h⟩

theorem definable_along (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier) (hIN : I ∈ N)
    (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) :
    ∃ Φ, Definable2 N Φ ∧ ∀ s ∈ powersetIn N (aleph1In N), ∀ C, Φ s C ↔
      Along M (aleph1In N) I d c g s C := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hdata := definable_data hN hg hd hc
  have hP := powersetIn_mem hO
  have hP' := powersetIn_mem (prod_mem hO hw)
  have hS : Definable3 N (fun s r C ↦ IsSides (aleph1In N) I s r C) := by
    unfold IsSides LevelAt Sep Tr
    generalize aleph1In N = O at *
    tvdef
  refine ⟨fun s C ↦ ∃ r ∈ powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega),
    (∀ b ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∃ t ∈ powersetIn N (aleph1In N),
      (∀ z ∈ aleph1In N, z ∈ t ↔ z ∈ s ∧ z ∈ b) ∧ (ZFSet.pair b n ∈ r ↔ DataAt M d c g t ∅ b n)) ∧
        IsSides (aleph1In N) I s r C, ?_, fun s hs C ↦ ?_⟩
  · generalize powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega) = P',
      powersetIn N (aleph1In N) = P, aleph1In N = O at *
    tvdef [hdata, hS]
  · obtain ⟨hsN, hsO⟩ := (mem_powersetIn hO).mp hs
    have key {b t : ZFSet.{u}} (ht : t ∈ powersetIn N (aleph1In N))
        (h : ∀ z ∈ aleph1In N, z ∈ t ↔ z ∈ s ∧ z ∈ b) : t = s ∩ b := by
      ext z
      rw [ZFSet.mem_inter]
      exact ⟨fun hz ↦ (h z (((mem_powersetIn hO).mp ht).2 hz)).mp hz, fun hz ↦
        (h z (hsO hz.1)).mpr hz⟩
    constructor
    · rintro ⟨r, hr, h, h'⟩
      suffices r = realSet M d c g s by rwa [Along, ← this]
      have hr' := ((mem_powersetIn (prod_mem hO hw)).mp hr).2
      have hmem {b n : ZFSet.{u}} (hb : b ∈ aleph1In N) (hn : n ∈ ZFSet.omega.{u}) :
          ZFSet.pair b n ∈ r ↔ ZFSet.pair b n ∈ realSet M d c g s := by
        obtain ⟨t, ht, h₂, h₃⟩ := h b hb n hn
        rw [pair_mem_realSet (h1 ▸ hb) hn, h₃, key ht h₂, empty_inter]
      ext z
      constructor
      · intro hz
        obtain ⟨b, hb, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hr' hz)
        exact (hmem hb hn).mp hz
      · intro hz
        obtain ⟨b, hb, n, hn, rfl⟩ := ZFSet.mem_prod.mp (pairSep_subset hz)
        exact (hmem (h1 ▸ hb) hn).mpr hz
    · intro h
      refine ⟨_, (mem_powersetIn (prod_mem hO hw)).mpr ⟨realSet_mem hN hg hd hc hsN,
        h1.symm ▸ pairSep_subset⟩, fun b hb n hn ↦ ⟨s ∩ b, (mem_powersetIn hO).mpr
          ⟨inter_mem hsN (trans hO hb), fun z hz ↦ hsO (ZFSet.mem_inter.mp hz).1⟩,
            fun z _ ↦ ZFSet.mem_inter, ?_⟩, h⟩
      rw [pair_mem_realSet (h1 ▸ hb) hn, empty_inter]

theorem realTriples_mem (hN : M.carrier ⊆ N) (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) :
    realTriples M N d c g ∈ N := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hdata := definable_data hN hg hd hc
  have hP := powersetIn_mem hO
  refine sep_mem_of_definable ?_ (prod_mem hO (prod_mem hP hw))
  generalize powersetIn N (aleph1In N) = P, aleph1In N = O at *
  tvdef [hdata]

theorem sideTriples_mem (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier) (hIN : I ∈ N)
    (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) : sideTriples M N I d c g ∈ N := by
  have hO := aleph1In_mem (M := N)
  have hP := powersetIn_mem hO
  have hP' := powersetIn_mem (prod_mem hO hO)
  obtain ⟨Φ, hΦ, hΦm⟩ := definable_along hN h1 hIN hg hd hc
  refine sep_mem_of_definable (P := fun z ↦ ∃ b ∈ aleph1In N, ∃ s ∈ powersetIn N (aleph1In N),
    ∃ e ∈ aleph1In N, z = ZFSet.pair b (ZFSet.pair s e) ∧
      ∃ C ∈ powersetIn N (ZFSet.prod (aleph1In N) (aleph1In N)), Along M (aleph1In N) I d c g s C ∧
        ZFSet.pair b e ∈ C) ?_ (prod_mem hO (prod_mem hP hO))
  have hdef : Definable1 N (fun z ↦ ∃ b ∈ aleph1In N, ∃ s ∈ powersetIn N (aleph1In N),
      ∃ e ∈ aleph1In N, z = ZFSet.pair b (ZFSet.pair s e) ∧
        ∃ C ∈ powersetIn N (ZFSet.prod (aleph1In N) (aleph1In N)), Φ s C ∧ ZFSet.pair b e ∈ C) := by
    generalize powersetIn N (ZFSet.prod (aleph1In N) (aleph1In N)) = P',
      powersetIn N (aleph1In N) = P, aleph1In N = O at *
    tvdef [hΦ]
  refine hdef.of_iff fun ρ _ ↦ exists_congr fun b ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
    and_congr_right fun hs ↦ exists_congr fun e ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun C ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ hΦm s hs C

variable (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)

include h1 in
theorem tr_realTriples (hb : b ∈ aleph1In N) (hx : x ∈ N) (hn : n ∈ ZFSet.omega.{u}) :
    Tr (realTriples M N d c g) b (x ∩ b) n ↔ ZFSet.pair b n ∈ realSet M d c g x := by
  have hO := aleph1In_mem (M := N)
  have hs : x ∩ b ∈ powersetIn N (aleph1In N) := (mem_powersetIn hO).mpr
    ⟨inter_mem hx (trans hO hb), fun z hz ↦ mem_aleph1_trans (ZFSet.mem_inter.mp hz).2 hb⟩
  rw [pair_mem_realSet (h1 ▸ hb) hn, empty_inter]
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, b', _, s, _, n', _, he, h⟩ ↦ ?_, fun h ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨hb, ZFSet.pair_mem_prod.mpr ⟨hs, hn⟩⟩, b, hb, _, hs, n, hn, rfl, h⟩⟩
  obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact h

/-- Two sets of sides along branches with the same restriction to `b` agree up to `b`. -/
theorem Along.congr (hI : IsNumbering (aleph1In M.carrier) I)
    (h : Along M (aleph1In M.carrier) I d c g x C)
    (h' : Along M (aleph1In M.carrier) I d c g (x ∩ b) C') (hb : b ∈ aleph1In M.carrier)
    (ha : a ∈ insert b b) (he : e ∈ a) : ZFSet.pair a e ∈ C ↔ ZFSet.pair a e ∈ C' := by
  have ho : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  have hab : a ⊆ b := (ZFSet.mem_insert_iff.mp ha).elim (· ▸ fun _ h ↦ h)
    ((ho.mem hb).isTransitive a ·)
  have haO : a ∈ aleph1In M.carrier := (ZFSet.mem_insert_iff.mp ha).elim (· ▸ hb)
    (mem_aleph1_trans · hb)
  refine h.pair_mem_congr ho hI h' haO he (fun z hz ↦ ZFSet.mem_inter.trans
    (and_iff_left (hab hz))) fun z hz m hm ↦ pair_mem_realSet_inter hb ?_ hm
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  · exact ha
  · exact ZFSet.mem_insert_of_mem _ (hab hz)

include hN h1 in
theorem tr_sideTriples (hI : IsNumbering (aleph1In M.carrier) I) (hIN : I ∈ N) (hg : g ∈ N)
    (hd : d ∈ N) (hc : c ∈ N) (hb : b ∈ aleph1In N) (hx : x ∈ N) (he : e ∈ b)
    (hC : Along M (aleph1In M.carrier) I d c g x C) :
    Tr (sideTriples M N I d c g) b (x ∩ b) e ↔ ZFSet.pair b e ∈ C := by
  have hO := aleph1In_mem (M := N)
  have hsN := inter_mem hx (trans hO hb)
  have hs : x ∩ b ∈ powersetIn N (aleph1In N) := (mem_powersetIn hO).mpr
    ⟨hsN, fun z hz ↦ mem_aleph1_trans (ZFSet.mem_inter.mp hz).2 hb⟩
  have heO := mem_aleph1_trans he hb
  have hbM := h1 ▸ hb
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, b', _, s, _, e', _, he', C', _, h, h'⟩ ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨rfl, h₂⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    rw [h1] at h
    exact (hC.congr hI h hbM (ZFSet.mem_insert _ _) he).mpr h'
  · obtain ⟨C', hC', h'⟩ := exists_along hN h1 hIN hg hd hc hsN
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hb, ZFSet.pair_mem_prod.mpr ⟨hs, heO⟩⟩, b, hb, _, hs, e, heO,
      rfl, C', h1.symm ▸ hC', h1.symm ▸ h',
        (hC.congr hI h' hbM (ZFSet.mem_insert _ _) he).mp h⟩

include hN h1 in
/-- The level at a node of the system is the level along a branch. -/
theorem isLevel_iff_levelAt (hI : IsNumbering (aleph1In M.carrier) I) (hIN : I ∈ N) (hg : g ∈ N)
    (hd : d ∈ N) (hc : c ∈ N) (hb : b ∈ aleph1In N) (hx : x ∈ N)
    (hC : Along M (aleph1In M.carrier) I d c g x C) :
    IsLevel N I (sideTriples M N I d c g) b (x ∩ b) e n ↔ LevelAt I C x b e n := by
  have hO := aleph1In_mem (M := N)
  have ho : ZFSet.IsOrdinal (aleph1In N) := isOrdinal_aleph1In
  have key (a : ZFSet.{u}) (ha : a ∈ b) :
      Leaves N (sideTriples M N I d c g) (x ∩ b) e a ↔ Sep C x e a := by
    have haO := mem_aleph1_trans ha hb
    have hab := (ho.mem hb).isTransitive a ha
    have hcut (t : ZFSet.{u}) : Cut (x ∩ b) a t ↔ t = x ∩ a := by
      constructor
      · rintro ⟨h₁, h₂⟩
        ext z
        rw [ZFSet.mem_inter]
        exact ⟨fun hz ↦ ⟨(ZFSet.mem_inter.mp ((h₂ z (h₁ hz)).mp hz)).1, h₁ hz⟩, fun hz ↦
          (h₂ z hz.2).mpr (ZFSet.mem_inter.mpr ⟨hz.1, hab hz.2⟩)⟩
      · rintro rfl
        refine ⟨fun z hz ↦ (ZFSet.mem_inter.mp hz).2, fun z hz ↦ ?_⟩
        rw [ZFSet.mem_inter, ZFSet.mem_inter, and_iff_left hz, and_iff_left (hab hz)]
    have hax : a ∈ x ∩ b ↔ a ∈ x := ZFSet.mem_inter.trans (and_iff_left ha)
    refine or_congr_right (and_congr_right fun he ↦ ?_)
    rw [← tr_sideTriples hN h1 hI hIN hg hd hc haO hx he hC, hax]
    exact ⟨fun ⟨t, _, ht, h⟩ ↦ (hcut t).mp ht ▸ h, fun h ↦
      ⟨_, inter_mem hx (trans hO haO), (hcut _).mpr rfl, h⟩⟩
  refine exists_congr fun a ↦ and_congr_right fun ha ↦ and_congr_right fun _ ↦ and_congr (key a ha)
    (forall₂_congr fun m _ ↦ forall₂_congr fun a' ha' ↦ imp_congr_right fun _ ↦
      not_congr (key a' ha'))

include hN h1 in
/-- The nodes of the last model form a system. -/
theorem isSystem (hI : IsNumbering (aleph1In M.carrier) I) (hIN : I ∈ N) (hg : g ∈ N)
    (hd : d ∈ N) (hc : c ∈ N) : IsSystem N ZFSet.omega (aleph1In N) I (realTriples M N d c g)
      (sideTriples M N I d c g) := by
  refine ⟨h1.symm ▸ hI.index, h1.symm ▸ hI.injective, fun b hb s hs hsb e he ↦ ?_⟩
  obtain ⟨C, -, hC⟩ := exists_along hN h1 hIN hg hd hc hs
  have hbM := h1 ▸ hb
  obtain ⟨n, hn, hl⟩ := hI.exists_levelAt (C := C) (s := s) hbM he
  have h₁ := isLevel_iff_levelAt hN h1 hI hIN hg hd hc hb hs hC (e := e) (n := n)
  have h₂ := tr_sideTriples hN h1 hI hIN hg hd hc hb hs he hC
  have h₃ := tr_realTriples (d := d) (c := c) (g := g) h1 hb hs hn
  rw [inter_eq_self hsb] at h₁ h₂ h₃
  refine ⟨n, hn, h₁.mpr hl, ?_⟩
  rw [h₂, h₃, hC b hbM e he]
  exact ⟨fun ⟨m, hm, h, h'⟩ ↦ h.unique hl hm hn ▸ h', fun h ↦ ⟨n, hn, hl, h⟩⟩

end System

end TopologyByExample.Forcing.EfimovTree
