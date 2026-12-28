/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnCover.Columns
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

section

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
@[expose] def Separates (d c : ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G)
    (I : ZFSet.{u}) : Prop :=
  ∀ s ∈ St hG B.index_top, s ⊆ aleph1In M.carrier → ∀ C ∈ St hG B.index_top,
    Along M (aleph1In M.carrier) I d c (gs (G := G) B.index_top) s C →
    ∀ D ∈ St hG B.index_top, (∀ n ∈ ZFSet.omega.{u}, ∃ d ∈ aleph1In M.carrier,
      ZFSet.pair n d ∈ D ∧ ∀ d', ZFSet.pair n d' ∈ D → d' = d) →
      ∃ b ∈ aleph1In M.carrier, {n | n ∈ ZFSet.omega.{u} ∧ ∃ d, ZFSet.pair n d ∈ D ∧
        Sep C s d b}.Infinite

end

variable {M : CTM.{u}} {N : Set ZFSet.{u}} [TransitiveModel N]
  {O I C s r d b g c e h : ZFSet.{u}}

/-- The row of a point contains the levels of all separations from the branch. -/
noncomputable def sepMatrix (O C s : ZFSet.{u}) :=
  ZFSet.pairSep (fun d b ↦ Sep C s d b) O O

theorem mem_sepMatrix : ZFSet.pair d b ∈ sepMatrix O C s ↔
    d ∈ O ∧ b ∈ O ∧ Sep C s d b := pair_mem_pairSep

/-- Local constancy follows by following the finitely many earlier entries at each level. -/
theorem localColumns (hO : O.IsOrdinal) (hI : IsNumbering O I) (hC : IsSides O I s r C) :
    LocalColumns O (sepMatrix O C s) := by
  intro δ hδ γ hγ hp
  suffices ∃ L : Set ZFSet.{u}, L.Finite ∧ (∀ x ∈ L, x ∈ δ) ∧ ∀ d ∈ O,
      Sep C s d δ → (∀ x ∈ L, ¬ Sep C s d x) → (Sep C s δ γ ↔ Sep C s d γ) by
    obtain ⟨L, hL, hs, hl⟩ := this
    refine ⟨L, hL, hs, fun d hd hδd ha ↦ mem_sepMatrix.mpr ⟨hd, hγ, ?_⟩⟩
    exact (hl d hd (mem_sepMatrix.mp hδd).2.2 fun x hx h ↦ ha x hx
      (mem_sepMatrix.mpr ⟨hd, hO.isTransitive _ hδ (hs x hx), h⟩)).mp (mem_sepMatrix.mp hp).2.2
  clear hp
  induction γ using ZFSet.inductionOn with
  | h γ ih =>
  rcases (hO.mem hγ).mem_trichotomous (hO.mem hδ) with h | rfl | h
  · refine ⟨{γ}, Set.finite_singleton _, by simpa, fun _ _ _ havoid ↦ iff_of_false ?_
      (havoid _ rfl)⟩
    exact fun he ↦ he.elim (fun he ↦ ZFSet.mem_irrefl _ (he ▸ h))
      fun he ↦ ZFSet.mem_irrefl _ ((hO.mem hδ).isTransitive _ h he.1)
  · exact ⟨∅, Set.finite_empty, by simp, fun _ _ hd _ ↦ iff_of_true (.inl rfl) hd⟩
  obtain ⟨n, hn, hl⟩ := hI.exists_levelAt (s := s) (C := C) hγ h
  let J := {x | x ∈ γ ∧ ∃ m ∈ insert n n, Tr I γ x m}
  have hJ : J.Finite := hI.finite_le hγ hn
  choose! L hL hLδ hL' using fun x (hx : x ∈ J) ↦
    ih x hx.1 (hO.isTransitive _ hγ hx.1)
  refine ⟨⋃ x ∈ J, L x, hJ.biUnion hL, fun z hz ↦ ?_, fun d hd hδd ha ↦ ?_⟩
  · obtain ⟨x, hx, hz⟩ := Set.mem_iUnion₂.mp hz
    exact hLδ x hx z hz
  have hdγ : d ∈ γ := hδd.elim (fun e ↦ e ▸ h) fun e ↦ (hO.mem hγ).isTransitive _ h e.1
  have hmatch (x) (hx : x ∈ J) := hL' x hx d hd hδd fun z hz ↦ ha z (Set.mem_biUnion hx hz)
  have hl' : LevelAt I C s γ d n := by
    obtain ⟨x, hx, ht, hs, hlow⟩ := hl
    exact ⟨x, hx, ht, (hmatch x ⟨hx, n, ZFSet.mem_insert _ _, ht⟩).mp hs,
      fun m hm y hy hty ↦ (hmatch y ⟨hy, m, ZFSet.mem_insert_of_mem _ hm, hty⟩).not.mp
        (hlow m hm y hy hty)⟩
  have hside {x : ZFSet.{u}} (hx : x ∈ γ) (hl : LevelAt I C s γ x n) :
      ZFSet.pair γ x ∈ C ↔ ZFSet.pair γ n ∈ r :=
    (hC γ hγ x hx).trans ⟨fun ⟨_, hm, h, hp⟩ ↦ h.unique hl hm hn ▸ hp,
      fun hp ↦ ⟨n, hn, hl, hp⟩⟩
  have hne : γ ≠ δ := fun e ↦ ZFSet.mem_irrefl _ (e ▸ h)
  have hne' : γ ≠ d := fun e ↦ ZFSet.mem_irrefl _ (e ▸ hdγ)
  simp only [EfimovTree.Sep, hne, hne', h, hdγ, hside h hl, hside hdγ hl']

/-- The matrix belongs to any model containing the branch and its data, irrespective of
the model originally used to define its sides. -/
theorem sepMatrix_mem (h1 : aleph1In N = O) (hI : IsNumbering O I)
    (hC : IsSides O I s r C) (hIN : I ∈ N) (hs : s ∈ N) (hh : h ∈ N)
    (hdata : ∀ b ∈ O, ∀ n ∈ ZFSet.omega.{u},
      ZFSet.pair b n ∈ h ↔ ¬ (ZFSet.pair b n ∈ r ↔ b ∈ s)) : sepMatrix O C s ∈ N := by
  subst O
  have hO := aleph1In_mem (M := N)
  let r' := ZFSet.pairSep (fun b n ↦ ¬ (ZFSet.pair b n ∈ h ↔ b ∈ s)) (aleph1In N) ZFSet.omega
  have hr' : r' ∈ N := pairSep_mem (by tvdef) hO omega_mem
  have hr (b) (hb : b ∈ aleph1In N) (n) (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair b n ∈ r' ↔ ZFSet.pair b n ∈ r := by
    unfold r'
    rw [pair_mem_pairSep, hdata b hb n hn]
    tauto
  obtain ⟨C', hC'N, -, hC'⟩ := exists_isSides hIN hs hr'
  suffices sepMatrix (aleph1In N) C s = sepMatrix (aleph1In N) C' s by
    rw [this]
    exact pairSep_mem (by unfold EfimovTree.Sep; tvdef) hO hO
  ext z
  refine ZFSet.mem_pairSep.trans (Iff.trans ?_ ZFSet.mem_pairSep.symm)
  refine exists_congr fun d ↦ and_congr_right fun _ ↦ exists_congr fun b ↦
    and_congr_right fun hb ↦ and_congr_right fun _ ↦
      or_congr_right (and_congr_right fun hdb ↦ ?_)
  rw [hC.pair_mem_congr isOrdinal_aleph1In hI hC' hb hdb (fun _ _ ↦ Iff.rfl)
    (fun x hx ↦ hr x (mem_aleph1_trans hx (succ_mem_aleph1 hb)))]

/-- The stationary covering property includes the canonical traces of this branch. -/
theorem columnCover_of_stationaryCovering (h1 : aleph1In N = O) (he : IsIndexing O e)
    (hIe : ∀ b ∈ O, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ e)
    (hC : IsSides O I s r C) (hdata : ∀ b ∈ O, ∀ n ∈ ZFSet.omega.{u},
      ZFSet.pair b n ∈ h ↔ ¬ (ZFSet.pair b n ∈ r ↔ b ∈ s))
    (hc : StationaryCoveringIn N e h) : ColumnCover N (sepMatrix O C s) := by
  subst O
  intro S hS hs
  obtain ⟨K, hK, hcov⟩ := hc S hS hs
  refine ⟨K, hK, fun d hd ↦ ?_⟩
  obtain ⟨T, hT, hTS, h⟩ := hcov d hd
  have ht := trace_sep isOrdinal_aleph1In he hIe hC hdata (d := d)
  rcases coversBy_apply h ht ⟨hd, .inl rfl⟩ with ⟨γ, hγ, hw⟩ | ⟨γ, hγ, hhit⟩
  · exact .inl ⟨γ, hγ, mem_sepMatrix.mpr ⟨hd, hw⟩⟩
  exact .inr ⟨γ, hTS hγ, mem_sepMatrix.mpr ⟨hd, ht.mem_of_hits γ (hs.1 (hTS hγ)) hhit⟩⟩

variable {B : Book M} {G : Set ZFSet.{u}} {S : Setup M}

/-- It suffices that every separation matrix along a branch has the covering property. -/
theorem separates_of_columnCover (hG : IsGeneric (B.poset B.index_top) G)
    (hc : ∀ s ∈ St hG B.index_top, s ⊆ aleph1In M.carrier → ∀ C ∈ St hG B.index_top,
      Along M (aleph1In M.carrier) I d c (gs (G := G) B.index_top) s C →
        ColumnCover (St hG B.index_top) (sepMatrix (aleph1In M.carrier) C s)) :
    Separates d c hG I := by
  intro s hs hsO C hCN hC D hD hD₁
  have hT := aleph1_st hG B.index_top
  have hO := ground_subset hG B.index_top (aleph1In_mem (M := M.carrier))
  have hω := omega_mem (M := St hG B.index_top)
  let R (n b : ZFSet.{u}) : Prop := ∃ d ∈ aleph1In M.carrier, ZFSet.pair n d ∈ D ∧ Sep C s d b
  have hV : ZFSet.pairSep R ZFSet.omega (aleph1In M.carrier) ∈ St hG B.index_top :=
    pairSep_mem (by unfold R EfimovTree.Sep; tvdef) hω hO
  obtain ⟨b, hb, h⟩ := (hc s hs hsO C hCN hC).exists_often hω (fun _ h ↦ h)
    (Set.infinite_of_injective_forall_mem zfNat_injective zfNat_mem_omega) hV fun n hn ↦ by
      obtain ⟨d, hd, h₁, -⟩ := hD₁ n hn
      rw [hT]
      exact ⟨d, hd, fun b hb hp ↦ pair_mem_pairSep.mpr ⟨hn, hb, d, hd, h₁,
        (mem_sepMatrix.mp hp).2.2⟩⟩
  refine ⟨b, hT ▸ hb, h.mono ?_⟩
  rintro n ⟨hn, hp⟩
  obtain ⟨-, -, d, -, h⟩ := pair_mem_pairSep.mp hp
  exact ⟨hn, d, h⟩

/-- Stationary covering along all branches suffices for separation,
independently of the bookkeeping used to obtain it. -/
theorem separates_of_stationaryCovering (hG : IsGeneric (B.poset B.index_top) G)
    (he : IsIndexing (aleph1In M.carrier) e)
    (hIe : ∀ b ∈ aleph1In M.carrier, ∀ a ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b a n ↔ ZFSet.pair (ZFSet.pair b a) n ∈ e)
    (hc : ∀ s ∈ St hG B.index_top, s ⊆ aleph1In M.carrier →
      StationaryCoveringIn (St hG B.index_top) e (dataSet M d c (gs (G := G) B.index_top) s ∅)) :
    Separates d c hG I :=
  separates_of_columnCover hG fun s hs hsO _ _ hC ↦
    columnCover_of_stationaryCovering (aleph1_st hG B.index_top) he hIe hC
      (fun b hb n hn ↦ (isDataSet_dataSet b hb n hn).trans (by rw [pair_mem_realSet hb hn]))
      (hc s hs hsO)

/-- The stationary covering property suffices for separation of sequences. -/
theorem Covers.separates (hG : IsGeneric (B.poset B.index_top) G) (hc : Covers S hG)
    (hIe : ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ S.e) : Separates S.d S.c hG I :=
  separates_of_stationaryCovering hG S.indexing hIe hc

end TopologyByExample.Forcing.EfimovSpace
