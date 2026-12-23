/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.LastModel
public import TopologyByExample.Forcing.PPoint.Recursion
public import TopologyByExample.Forcing.OstaszewskiModels.Runs
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The sides along one branch

Let `s` be a set of countable ordinals of a transitive model, considered as a branch, and let `r` be
a set of pairs `(b, n)` which gives a real for each restriction of the branch. The sides along the
branch are determined by a recursion. The branches which leave `s` at `d` have at `b` the level `n`,
if `n` is the least number of some `c` below `b` such that the restriction to `c` separates them
from `s`. They are on the side `1` at `b` if `n` belongs to the real at `b`.

* `IsNumbering`: the numbers of the predecessors of countable ordinals;
* `IsSides`, `exists_isSides`: the set of sides, and its existence;
* `IsSides.exists_finite`: a level depends only on finitely many values of the reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel IndependentSplitting Runs

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O I C C' s s' r r' a b c d n m : ZFSet.{u}}

/-- The triple `(b, c, n)` belongs to `I` if `n` is the number of `c` below `b`. -/
structure IsNumbering (O I : ZFSet.{u}) : Prop where
  /-- Every ordinal below `b` has one number. -/
  index : ∀ b ∈ O, ∀ c ∈ b, ∃ n ∈ ZFSet.omega.{u}, Tr I b c n ∧
    ∀ n' ∈ ZFSet.omega.{u}, Tr I b c n' → n' = n
  /-- Different ordinals have different numbers. -/
  injective : ∀ b ∈ O, ∀ c ∈ b, ∀ c' ∈ b, ∀ n ∈ ZFSet.omega.{u}, Tr I b c n → Tr I b c' n → c = c'

/-- The restriction to `c` separates `s` from the branches which leave `s` at `d`. -/
def Sep (C s d c : ZFSet.{u}) : Prop := c = d ∨ d ∈ c ∧ ¬ (ZFSet.pair c d ∈ C ↔ c ∈ s)

/-- The number `n` is the level at `b` of the branches which leave `s` at `d`. -/
def LevelAt (I C s b d n : ZFSet.{u}) : Prop :=
  ∃ c ∈ b, Tr I b c n ∧ Sep C s d c ∧ ∀ m ∈ n, ∀ c' ∈ b, Tr I b c' m → ¬ Sep C s d c'

/-- The set `C` consists of the pairs `(b, d)` such that the branches which leave `s` at `d` are on
the side `1` at `b`. -/
def IsSides (O I s r C : ZFSet.{u}) : Prop :=
  ∀ b ∈ O, ∀ d ∈ b, ZFSet.pair b d ∈ C ↔ ∃ n ∈ ZFSet.omega.{u}, LevelAt I C s b d n ∧
    ZFSet.pair b n ∈ r

theorem IsNumbering.finite_le (hI : IsNumbering O I) (hb : b ∈ O) (hn : n ∈ ZFSet.omega.{u}) :
    {c | c ∈ b ∧ ∃ m ∈ insert n n, Tr I b c m}.Finite := by
  classical
  have hsub {m : ZFSet.{u}} (hm : m ∈ insert n n) : m ∈ ZFSet.omega.{u} :=
    (ZFSet.mem_insert_iff.mp hm).elim (· ▸ hn) (isOrdinal_omega.isTransitive _ hn ·)
  have hf : {m | m ∈ insert n n}.Finite := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    refine ((Set.finite_Iic k).image zfNat.{u}).subset fun m hm ↦ ?_
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hsub hm)
    refine ⟨j, ?_, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hm with h | h
    · exact (zfNat_injective h).le
    · exact (zfNat_mem_iff.mp h).le
  have : {c | c ∈ b ∧ ∃ m ∈ insert n n, Tr I b c m} ⊆
      ⋃ m ∈ {m | m ∈ insert n n}, {c | c ∈ b ∧ Tr I b c m} := fun c ⟨hc, m, hm, h⟩ ↦
    Set.mem_biUnion hm ⟨hc, h⟩
  refine (hf.biUnion fun m hm ↦ Set.Subsingleton.finite ?_).subset this
  exact fun c hc c' hc' ↦ hI.injective b hb c hc.1 c' hc'.1 m (hsub hm) hc.2 hc'.2

/-- The level is unique. -/
theorem LevelAt.unique (h : LevelAt I C s b d n) (h' : LevelAt I C s b d m)
    (hn : n ∈ ZFSet.omega.{u}) (hm : m ∈ ZFSet.omega.{u}) : n = m := by
  obtain ⟨c, hc, h₁, h₂, h₃⟩ := h
  obtain ⟨c', hc', h₁', h₂', h₃'⟩ := h'
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  rcases lt_trichotomy n m with h | h | h
  · exact (h₃' _ (zfNat_mem_iff.mpr h) c hc h₁ h₂).elim
  · rw [h]
  · exact (h₃ _ (zfNat_mem_iff.mpr h) c' hc' h₁' h₂').elim

theorem IsNumbering.exists_levelAt (hI : IsNumbering O I) (hb : b ∈ O) (hd : d ∈ b) :
    ∃ n ∈ ZFSet.omega.{u}, LevelAt I C s b d n := by
  classical
  have hex : ∃ n : ℕ, ∃ c ∈ b, Tr I b c (zfNat n) ∧ Sep C s d c := by
    obtain ⟨n, hn, h, -⟩ := hI.index b hb d hd
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, d, hd, h, .inl rfl⟩
  obtain ⟨c, hc, h₁, h₂⟩ := Nat.find_spec hex
  refine ⟨_, zfNat_mem_omega (Nat.find hex), c, hc, h₁, h₂, fun m hm c' hc' h₃ h₄ ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm)
  exact Nat.find_min hex (zfNat_mem_iff.mp hm) ⟨c', hc', h₃, h₄⟩

theorem LevelAt.congr (h : LevelAt I C s b d n)
    (hs : ∀ c ∈ b, ∀ m ∈ insert n n, Tr I b c m → (Sep C s d c ↔ Sep C' s' d c)) :
    LevelAt I C' s' b d n := by
  obtain ⟨c, hc, h₁, h₂, h₃⟩ := h
  exact ⟨c, hc, h₁, (hs c hc n (ZFSet.mem_insert _ _) h₁).mp h₂, fun m hm c' hc' h₄ ↦
    (hs c' hc' m (ZFSet.mem_insert_of_mem _ hm) h₄).not.mp (h₃ m hm c' hc' h₄)⟩

/-- A level depends only on finitely many values of the reals at earlier places. -/
theorem IsSides.exists_finite (hO : ZFSet.IsOrdinal O) (hI : IsNumbering O I)
    (hC : IsSides O I s r C) (hb : b ∈ O) (hd : d ∈ b) (hn : n ∈ ZFSet.omega.{u})
    (h : LevelAt I C s b d n) :
    ∃ P : Set (ZFSet.{u} × ZFSet.{u}), P.Finite ∧ (∀ p ∈ P, p.1 ∈ b ∧ p.2 ∈ ZFSet.omega.{u}) ∧
      ∀ s' r' C', IsSides O I s' r' C' → (∀ c ∈ b, c ∈ s' ↔ c ∈ s) →
        (∀ p ∈ P, ZFSet.pair p.1 p.2 ∈ r' ↔ ZFSet.pair p.1 p.2 ∈ r) →
          LevelAt I C' s' b d n := by
  classical
  induction b using ZFSet.inductionOn generalizing n with
  | _ b ih =>
  have key (c : ZFSet.{u}) (hc : c ∈ b) : ∃ P : Set (ZFSet.{u} × ZFSet.{u}), P.Finite ∧
      (∀ p ∈ P, (p.1 ∈ c ∨ p.1 = c) ∧ p.2 ∈ ZFSet.omega.{u}) ∧ (c ∈ O → c ⊆ b →
        ∀ s' r' C', IsSides O I s' r' C' → (∀ c ∈ b, c ∈ s' ↔ c ∈ s) →
          (∀ p ∈ P, ZFSet.pair p.1 p.2 ∈ r' ↔ ZFSet.pair p.1 p.2 ∈ r) →
            (Sep C s d c ↔ Sep C' s' d c)) := by
    by_cases hdc : d ∈ c ∧ c ∈ O
    · obtain ⟨hdc, hcO⟩ := hdc
      obtain ⟨m, hm, hl⟩ := hI.exists_levelAt (C := C) (s := s) hcO hdc
      obtain ⟨P, hP, hPb, hPl⟩ := ih c hc hcO hdc hm hl
      refine ⟨insert (c, m) P, hP.insert _, fun p hp ↦ ?_, fun _ hcb s' r' C' hC' hs hr ↦ ?_⟩
      · rcases hp with rfl | hp
        · exact ⟨.inr rfl, hm⟩
        · exact ⟨.inl (hPb p hp).1, (hPb p hp).2⟩
      · have hl' := hPl s' r' C' hC' (fun c' hc' ↦ hs c' (hcb hc')) fun p hp ↦ hr p (.inr hp)
        have h₁ : ZFSet.pair c d ∈ C ↔ ZFSet.pair c m ∈ r := (hC c hcO d hdc).trans
          ⟨fun ⟨k, hk, h, h'⟩ ↦ h.unique hl hk hm ▸ h', fun h ↦ ⟨m, hm, hl, h⟩⟩
        have h₂ : ZFSet.pair c d ∈ C' ↔ ZFSet.pair c m ∈ r' := (hC' c hcO d hdc).trans
          ⟨fun ⟨k, hk, h, h'⟩ ↦ h.unique hl' hk hm ▸ h', fun h ↦ ⟨m, hm, hl', h⟩⟩
        unfold Sep
        rw [h₁, h₂, hr _ (.inl rfl), hs c hc]
    · refine ⟨∅, Set.finite_empty, fun p hp ↦ hp.elim, fun hcO _ s' r' C' _ _ _ ↦ ?_⟩
      unfold Sep
      exact or_congr_right ⟨fun h ↦ (hdc ⟨h.1, hcO⟩).elim, fun h ↦ (hdc ⟨h.1, hcO⟩).elim⟩
  choose! P hP hPb hPl using key
  have hbt : ∀ c ∈ b, c ∈ O := fun c hc ↦ hO.isTransitive b hb hc
  have hbtr : ∀ c ∈ b, c ⊆ b := (hO.mem hb).isTransitive
  refine ⟨⋃ c ∈ {c | c ∈ b ∧ ∃ m ∈ insert n n, Tr I b c m}, P c,
    (hI.finite_le hb hn).biUnion fun c hc ↦ hP c hc.1, fun p hp ↦ ?_,
      fun s' r' C' hC' hs hr ↦ h.congr fun c hc m hm hcm ↦ ?_⟩
  · obtain ⟨c, hc, hp⟩ := Set.mem_iUnion₂.mp hp
    obtain ⟨h₁, h₂⟩ := hPb c hc.1 p hp
    exact ⟨h₁.elim (hbtr c hc.1 ·) (· ▸ hc.1), h₂⟩
  · exact hPl c hc (hbt c hc) (hbtr c hc) s' r' C' hC' hs fun p hp ↦
      hr p (Set.mem_biUnion (show c ∈ {c | c ∈ b ∧ ∃ m ∈ insert n n, Tr I b c m} from
        ⟨hc, m, hm, hcm⟩) hp)

/-- The levels along a branch are determined by the branch and the reals below. -/
theorem IsSides.levelAt_congr (hO : ZFSet.IsOrdinal O) (hI : IsNumbering O I)
    (hC : IsSides O I s r C) (hC' : IsSides O I s' r' C') (hb : b ∈ O) (hd : d ∈ b)
    (hs : ∀ c ∈ b, c ∈ s' ↔ c ∈ s) (hr : ∀ c ∈ b, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair c m ∈ r' ↔ ZFSet.pair c m ∈ r) (hn : n ∈ ZFSet.omega.{u}) :
    LevelAt I C s b d n ↔ LevelAt I C' s' b d n := by
  have key : ∀ m ∈ ZFSet.omega.{u}, LevelAt I C s b d m → LevelAt I C' s' b d m := fun m hm h ↦
    let ⟨_, _, hPb, hP⟩ := hC.exists_finite hO hI hb hd hm h
    hP s' r' C' hC' hs fun p hp ↦ hr _ (hPb p hp).1 _ (hPb p hp).2
  refine ⟨key n hn, fun h ↦ ?_⟩
  obtain ⟨m, hm, hl⟩ := hI.exists_levelAt (C := C) (s := s) hb hd
  exact (key m hm hl).unique h hm hn ▸ hl

/-- The sides along a branch are determined by the branch and the reals up to this place. -/
theorem IsSides.pair_mem_congr (hO : ZFSet.IsOrdinal O) (hI : IsNumbering O I)
    (hC : IsSides O I s r C) (hC' : IsSides O I s' r' C') (hb : b ∈ O) (hd : d ∈ b)
    (hs : ∀ c ∈ b, c ∈ s' ↔ c ∈ s) (hr : ∀ c ∈ insert b b, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair c m ∈ r' ↔ ZFSet.pair c m ∈ r) : ZFSet.pair b d ∈ C ↔ ZFSet.pair b d ∈ C' := by
  rw [hC b hb d hd, hC' b hb d hd]
  refine exists_congr fun n ↦ and_congr_right fun hn ↦ and_congr
    (hC.levelAt_congr hO hI hC' hb hd hs (fun c hc ↦ hr c (ZFSet.mem_insert_of_mem _ hc)) hn)
      (hr b (ZFSet.mem_insert _ _) n hn).symm

theorem definable_levelAt (hI : I ∈ N) (hC : C ∈ N) (hs : s ∈ N) :
    Definable3 N (LevelAt I C s) := by
  unfold LevelAt Sep Tr
  tvdef

theorem pairSep_subset {P : ZFSet.{u} → ZFSet.{u} → Prop} {A B : ZFSet.{u}} :
    ZFSet.pairSep P A B ⊆ ZFSet.prod A B := fun z hz ↦ by
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- The sides along a branch form a set of the model. -/
theorem exists_isSides (hIN : I ∈ N) (hs : s ∈ N) (hr : r ∈ N) :
    ∃ C ∈ N, C ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ IsSides (aleph1In N) I s r C := by
  have hO := aleph1In_mem (M := N)
  have ho : ZFSet.IsOrdinal (aleph1In N) := isOrdinal_aleph1In
  have hw := omega_mem (M := N)
  -- `L n d T b` says that `n` is the level at `b`, if `T` gives the sides below `b`.
  let Q (T d c : ZFSet.{u}) : Prop := c = d ∨ d ∈ c ∧ ¬ ((∃ y ∈ powersetIn N (aleph1In N),
    ZFSet.pair c y ∈ T ∧ d ∈ y) ↔ c ∈ s)
  let R (b T y : ZFSet.{u}) : Prop := ∀ d ∈ aleph1In N, d ∈ y ↔ d ∈ b ∧ ∃ n ∈ ZFSet.omega.{u},
    (∃ c ∈ b, Tr I b c n ∧ Q T d c ∧ ∀ m ∈ n, ∀ c' ∈ b, Tr I b c' m → ¬ Q T d c') ∧
      ZFSet.pair b n ∈ r
  have hP := powersetIn_mem hO
  have hQ : Definable3 N Q := by
    unfold Q
    generalize powersetIn N (aleph1In N) = P at *
    tvdef
  have hR : Definable3 N R := by
    unfold R Tr
    generalize aleph1In N = O at *
    tvdef [hQ]
  obtain ⟨T, hT, hTf, hTR⟩ := exists_recursion_of_definable hO ho hP
    ((mem_powersetIn hO).mpr ⟨empty_mem N, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩) hR
  have hTF := isFunction_of_isFunc hTf
  have hTN := hT
  have step (b : ZFSet.{u}) (hb : b ∈ aleph1In N) : R b (restrict T b) (apply T b) := by
    have hbN := trans hO hb
    have hTb : restrict T b ∈ N := restrict_mem hT hbN
    refine hTR b hb ⟨ZFSet.sep (fun d ↦ d ∈ b ∧ ∃ n ∈ ZFSet.omega.{u}, (∃ c ∈ b, Tr I b c n ∧
      Q (restrict T b) d c ∧ ∀ m ∈ n, ∀ c' ∈ b, Tr I b c' m → ¬ Q (restrict T b) d c') ∧
        ZFSet.pair b n ∈ r) (aleph1In N), (mem_powersetIn hO).mpr
          ⟨sep_mem_of_definable ?_ hO, ZFSet.sep_subset⟩, fun d hd ↦ ?_⟩
    · unfold Tr
      tvdef [hQ]
    · exact ZFSet.mem_sep.trans (and_iff_right hd)
  let C := ZFSet.pairSep (fun b d ↦ ∃ y ∈ powersetIn N (aleph1In N), ZFSet.pair b y ∈ T ∧ d ∈ y)
    (aleph1In N) (aleph1In N)
  have hCm {b d : ZFSet.{u}} (hb : b ∈ aleph1In N) (hd : d ∈ aleph1In N) :
      ZFSet.pair b d ∈ C ↔ d ∈ apply T b := by
    have h₁ := pair_apply_mem hTF ((dom_eq_of_isFunc hTf).symm ▸ hb)
    refine Filling.pair_mem_pairSep.trans ⟨fun ⟨_, _, y, _, h, hdy⟩ ↦ ?_, fun h ↦
      ⟨hb, hd, _, apply_mem_codomain hTf hb, h₁, h⟩⟩
    exact apply_eq_of_mem hTF h ▸ hdy
  refine ⟨C, pairSep_mem ?_ hO hO, pairSep_subset, fun b hb d hd ↦ ?_⟩
  · generalize powersetIn N (aleph1In N) = P at *
    tvdef
  have hbO := ho.isTransitive b hb
  rw [hCm hb (hbO hd), step b hb d (hbO hd), and_iff_right hd]
  have hq (c : ZFSet.{u}) (hc : c ∈ b) : Q (restrict T b) d c ↔ Sep C s d c := by
    refine or_congr_right (and_congr_right fun _ ↦ not_congr (iff_congr ?_ Iff.rfl))
    refine Iff.trans ?_ Filling.pair_mem_pairSep.symm
    rw [and_iff_right (hbO hc), and_iff_right (hbO hd)]
    refine exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
    exact mem_restrict.trans (and_iff_left ⟨c, hc, y, rfl⟩)
  refine exists_congr fun n ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
  refine exists_congr fun c ↦ and_congr_right fun hc ↦ and_congr_right fun _ ↦
    and_congr (hq c hc) ?_
  exact forall₂_congr fun m _ ↦ forall₂_congr fun c' hc' ↦ imp_congr_right fun _ ↦
    not_congr (hq c' hc')


end TopologyByExample.Forcing.EfimovTree
