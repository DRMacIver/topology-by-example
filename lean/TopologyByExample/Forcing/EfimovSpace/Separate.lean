/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Codes

/-!
# Nodes of the last model separate sequences from points

The covering property for stationary sets in the last model of the iteration for the independent
splitting principle, for the numbering and the reals of the iteration, and its consequence for the
system of nodes with the same numbering and the same reals.

* `IsBook.stationaryCoveringIn_dataSet`: the covering property at each branch;
* `Covers.separates`: if infinitely many branches leave a branch, then some restriction of
  the latter separates it from infinitely many of them.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs EfimovTree

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {S : Setup M}
  {s r I C D c n : ZFSet.{u}}

/-- The covering property in the last model, for the indexing `S.e` and the data of the setup. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsBook.stationaryCoveringIn_dataSet
    (hB : IsBook S B) (hCH : CHIn M.carrier) (hdia : DiamondIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) (hs : s ∈ St hG B.index_top)
    (hsO : s ⊆ aleph1In M.carrier) (hr : r ∈ St hG B.index_top) (hrO : r ⊆ aleph1In M.carrier) :
    StationaryCoveringIn (St hG B.index_top) S.e
      (dataSet M S.d S.c (gs (G := G) B.index_top) s r) := by
  have hO := aleph1_st hG B.index_top
  intro A hA hAs
  obtain ⟨a, ha, hl, hsa, hra, hAa⟩ := exists_limit_stage_mem hG hs hr hA hsO hrO (hO ▸ hAs.1)
  have hi := B.index_succ ha
  have hO' := aleph1_st hG hi
  have hm := st_mono hG B.index_top hi (B.index_subset hi)
  have hc := hB.stationaryCoveringIn hG hCH hdia (succ_mem_aleph2In ha) a (ZFSet.mem_insert _ _)
    hl s hsa r hra hsO hrO
  have h1 : aleph1In (St hG B.index_top) = aleph1In (St hG hi) := hO.trans hO'.symm
  obtain ⟨F, hF, h2⟩ := hc A (st_mono hG hi (B.index_lt ha)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hAa) (isStationaryIn_down hm h1 hAs (fun _ h ↦ h)
      (h1 ▸ hAs.1))
  exact ⟨F, covering_up hm h1 hF h2⟩

/-- The nodes at which the branches which leave `s` at `d` are on the wrong side form a trace. -/
theorem trace_sep {O e h : ZFSet.{u}} (hO : ZFSet.IsOrdinal O) (he : IsIndexing O e)
    (hIe : ∀ b ∈ O, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u}, Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ e)
    (hC : IsSides O I s r C)
    (hh : ∀ b ∈ O, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair b n ∈ h ↔ ¬ (ZFSet.pair b n ∈ r ↔ b ∈ s))
    {d : ZFSet.{u}} :
    IndependentSplitting.Trace O e h {c | c ∈ O ∧ Sep C s d c} := by
  refine ⟨fun c hc ↦ hc.1, fun b hb ⟨c, ⟨hc, hcs⟩, hcb, hch, hmin⟩ ↦ ⟨hb, .inr ?_⟩⟩
  have hdb : d ∈ b := hcs.elim (· ▸ hcb) fun h ↦ (hO.mem hb).isTransitive _ hcb h.1
  refine ⟨hdb, ?_⟩
  have hl : LevelAt I C s b d (zfNat (idx e b c)) := by
    refine ⟨c, hcb, (hIe b hb c hcb _ (zfNat_mem_omega _)).mpr ((he.pair_mem_iff hb hcb).mpr rfl),
      hcs, fun m hm c' hc' ht hs' ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm)
    have h₁ := hmin c' ⟨hO.isTransitive _ hb hc', hs'⟩ hc'
    rw [(he.pair_mem_iff hb hc').mp ((hIe b hb c' hc' _ (zfNat_mem_omega _)).mp ht)] at h₁
    exact h₁.not_gt (zfNat_mem_iff.mp hm)
  have h₁ := (hh b hb _ (zfNat_mem_omega _)).mp hch
  rwa [show ZFSet.pair b d ∈ C ↔ ZFSet.pair b (zfNat (idx e b c)) ∈ r from
    (hC b hb d hdb).trans ⟨fun ⟨m, hm, h, h'⟩ ↦ h.unique hl hm (zfNat_mem_omega _) ▸ h',
      fun h ↦ ⟨_, zfNat_mem_omega _, hl, h⟩⟩]

/-- In the last model the covering property for stationary sets holds along each branch. -/
@[expose] def Covers (S : Setup M) (hG : IsGeneric (B.poset B.index_top) G) : Prop :=
  ∀ s ∈ St hG B.index_top, s ⊆ aleph1In M.carrier →
    StationaryCoveringIn (St hG B.index_top) S.e
      (dataSet M S.d S.c (gs (G := G) B.index_top) s ∅)

/-- If `D` gives for each natural number `n` a place at which a branch leaves the branch `s`, then
some restriction of `s` separates `s` from infinitely many of these branches. -/
@[expose] def Separates (S : Setup M) (hG : IsGeneric (B.poset B.index_top) G)
    (I : ZFSet.{u}) : Prop :=
  ∀ s ∈ St hG B.index_top, s ⊆ aleph1In M.carrier → ∀ C ∈ St hG B.index_top,
    Along M (aleph1In M.carrier) I S.d S.c (gs (G := G) B.index_top) s C →
    ∀ D ∈ St hG B.index_top, (∀ n ∈ ZFSet.omega.{u}, ∃ d ∈ aleph1In M.carrier,
      ZFSet.pair n d ∈ D ∧ ∀ d', ZFSet.pair n d' ∈ D → d' = d) →
      ∃ b ∈ aleph1In M.carrier, {n | n ∈ ZFSet.omega.{u} ∧ ∃ d, ZFSet.pair n d ∈ D ∧
        Sep C s d b}.Infinite

/-- The stationary covering property suffices for separation of sequences. -/
theorem Covers.separates (hG : IsGeneric (B.poset B.index_top) G) (hc : Covers S hG)
    (hIe : ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ S.e) : Separates S hG I := by
  intro s hs hsO C hCN hC D hD hD₁
  have hN := ground_subset hG B.index_top
  have hT := aleph1_st hG B.index_top
  have hOM := aleph1In_mem (M := M.carrier)
  have hO := hN hOM
  have hω := omega_mem (M := St hG B.index_top)
  have hc := hc s hs hsO
  let R (n b : ZFSet.{u}) : Prop := ∃ d ∈ aleph1In M.carrier, ZFSet.pair n d ∈ D ∧ Sep C s d b
  have hV : ZFSet.pairSep R ZFSet.omega (aleph1In M.carrier) ∈ St hG B.index_top := by
    refine pairSep_mem (P := R) ?_ hω hO
    unfold R EfimovTree.Sep
    generalize aleph1In M.carrier = O at *
    tvdef
  have hm {n b : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair n b ∈ ZFSet.pairSep R ZFSet.omega (aleph1In M.carrier) ↔
        b ∈ aleph1In M.carrier ∧ R n b :=
    pair_mem_pairSep.trans (and_iff_right hn)
  obtain ⟨b, hb, h⟩ := hc.exists_often (hT.symm ▸ S.indexing) hω (fun _ h ↦ h)
    (Set.infinite_of_injective_forall_mem zfNat_injective zfNat_mem_omega) hV
    (fun n hn ↦ by
      obtain ⟨d, hd, h₁, h₂⟩ := hD₁ n hn
      rw [hT]
      have := trace_sep isOrdinal_aleph1In S.indexing hIe hC (h := dataSet M S.d S.c
        (gs (G := G) B.index_top) s ∅) (fun b hb n hn ↦
          (isDataSet_dataSet b hb n hn).trans (by rw [pair_mem_realSet hb hn])) (d := d)
      convert this using 1
      ext b
      refine (hm hn).trans (and_congr_right fun _ ↦ ⟨fun ⟨d', _, h, h'⟩ ↦ h₂ d' h ▸ h', fun h ↦
        ⟨d, hd, h₁, h⟩⟩))
    fun n hn ↦
      let ⟨d, hd, h₁, _⟩ := hD₁ n hn
      ⟨d, (hm hn).mpr ⟨hd, d, hd, h₁, .inl rfl⟩⟩
  refine ⟨b, hT ▸ hb, h.mono ?_⟩
  rintro n ⟨hn, h⟩
  obtain ⟨-, d, -, h⟩ := (hm hn).mp h
  exact ⟨hn, d, h⟩

end TopologyByExample.Forcing.EfimovSpace
