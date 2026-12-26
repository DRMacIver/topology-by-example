/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer008
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.MillerModels.CollapseReflection
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sacks.Luzin
import TopologyByExample.Forcing.SequentialModels.FreeTransfer
import all TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Free sequences for relations of being far, after a collapse

Suppose that `𝔠 = ℵ₂` and that every splitting relation of being far has a free sequence of length
`ω₁`. Collapse a set to `ω₂` by partial functions of size at most `ℵ₁`. Then every splitting
relation of being far of the extension has a free sequence of length `ω₁`.

Such a relation of the extension may be new. We describe it by the set of all true statements which
say that a pair, or each of two pairs, belongs to the relation or that a pair does not belong to it.
In the ground model consider a set of such statements which decides sufficiently much. Either it
contains statements which contradict each other, or it describes a splitting relation of being far
of the ground model, and this has a free sequence. By reflection below the collapse the set of the
true statements contains statements which contradict each other or all those that a certain free
sequence needs. The first is impossible.

The statement that every increasing `ω₁`-tower has two classes of steps which no set separates is
also kept, as the collapse adds no sequences of length `ω₁` of members of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel
open PartitionForcing (definable_hasInjectionIn)

/-- Pairs with different numbers as first members are different. -/
theorem pair_zfNat_ne {m n : ℕ} (h : m ≠ n) {a b : ZFSet.{u}} :
    ZFSet.pair (zfNat m) a ≠ ZFSet.pair (zfNat n) b := fun he ↦
  h (zfNat_injective (ZFSet.pair_inj.mp he).1)

theorem pair_zfNat_inj {n : ℕ} {a b c d : ZFSet.{u}}
    (h : ZFSet.pair (zfNat n) (ZFSet.pair a b) = ZFSet.pair (zfNat n) (ZFSet.pair c d)) :
    a = c ∧ b = d :=
  ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).2

/-- The statement that the pair of `A` and `B` belongs to the relation. -/
private noncomputable abbrev yes (A B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (zfNat 0) (ZFSet.pair A B)

/-- The statement that the pair of `A` and `B` does not belong to the relation. -/
private noncomputable abbrev no (A B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (zfNat 1) (ZFSet.pair A B)

/-- The statement that both pairs `(A, C)` and `(D, B)` belong to the relation. -/
private noncomputable abbrev both (A C D B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (zfNat 2) (ZFSet.pair (ZFSet.pair A C) (ZFSet.pair D B))

/-- The set `b` of natural numbers is unbounded in `A`. -/
private def Meets (b A : ZFSet.{u}) : Prop := ∀ k ∈ ZFSet.omega, ∃ n ∈ b, k ∈ n ∧ n ∈ A

/-- The statements in `K` contradict each other. -/
private def Contra (P K : ZFSet.{u}) : Prop :=
  (∃ A ∈ P, ∃ B ∈ P, yes A B ∈ K ∧ (no B A ∈ K ∨ no A B ∈ K ∨ ∃ n ∈ A, n ∈ B)) ∨
  (∃ A ∈ P, ∃ A' ∈ P, ∃ B ∈ P, A ⊆ A' ∧ yes A' B ∈ K ∧ no A B ∈ K) ∨
  (∃ A ∈ P, ∃ A' ∈ P, ∃ B ∈ P, ∃ C ∈ P, (∀ x ∈ C, x ∈ A ∨ x ∈ A') ∧
    yes A B ∈ K ∧ yes A' B ∈ K ∧ no C B ∈ K) ∨
  ∃ A ∈ P, ∃ C ∈ P, ∃ D ∈ P, ∃ B ∈ P, both A C D B ∈ K ∧ (no A C ∈ K ∨ no D B ∈ K)

/-- The statement `z` settles the requirement `i`. -/
private def SettlesReq (P i z : ZFSet.{u}) : Prop :=
  ∀ A ∈ P, ∀ B ∈ P,
    (i = ZFSet.pair (zfNat 0) (ZFSet.pair A B) → z = yes A B ∨ z = no A B) ∧
    (i = ZFSet.pair (zfNat 1) (ZFSet.pair A B) → z = no A B ∨ ∃ C ∈ P, ∃ D ∈ P,
      (∀ n ∈ ZFSet.omega, n ∈ D ↔ n ∉ C) ∧ z = both A C D B) ∧
    (i = ZFSet.pair (zfNat 2) (ZFSet.pair A B) → (∀ k ∈ ZFSet.omega, ∃ n ∈ A, k ∈ n) →
      ∃ C ∈ P, ∃ D ∈ P, z = yes C D ∧ Meets A C ∧ Meets A D)

/-- The true statements about the relation `R`. -/
private def Holds (P R z : ZFSet.{u}) : Prop :=
  ∃ A ∈ P, ∃ B ∈ P, (z = yes A B ∧ ZFSet.pair A B ∈ R) ∨ (z = no A B ∧ ZFSet.pair A B ∉ R) ∨
    ∃ C ∈ P, ∃ D ∈ P, z = both A C D B ∧ ZFSet.pair A C ∈ R ∧ ZFSet.pair D B ∈ R

section Statements

variable {P R K : ZFSet.{u}}

private theorem holds_yes {A B : ZFSet.{u}} (h : Holds P R (yes A B)) : ZFSet.pair A B ∈ R := by
  obtain ⟨A', _, B', _, ⟨he, h⟩ | ⟨he, _⟩ | ⟨_, _, _, _, he, _⟩⟩ := h
  · obtain ⟨rfl, rfl⟩ := pair_zfNat_inj he
    exact h
  all_goals exact (pair_zfNat_ne (by decide) he).elim

private theorem holds_no {A B : ZFSet.{u}} (h : Holds P R (no A B)) : ZFSet.pair A B ∉ R := by
  obtain ⟨A', _, B', _, ⟨he, _⟩ | ⟨he, h⟩ | ⟨_, _, _, _, he, _⟩⟩ := h
  · exact (pair_zfNat_ne (by decide) he).elim
  · obtain ⟨rfl, rfl⟩ := pair_zfNat_inj he
    exact h
  · exact (pair_zfNat_ne (by decide) he).elim

private theorem holds_both {A B C D : ZFSet.{u}} (h : Holds P R (both A C D B)) :
    ZFSet.pair A C ∈ R ∧ ZFSet.pair D B ∈ R := by
  obtain ⟨A', _, B', _, ⟨he, _⟩ | ⟨he, _⟩ | ⟨C', _, D', _, he, h⟩⟩ := h
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact (pair_zfNat_ne (by decide) he).elim
  · obtain ⟨h1, h2⟩ := pair_zfNat_inj he
    rwa [h1, h2]

/-- True statements about a relation of being far do not contradict each other. -/
private theorem not_contra (hR : IsFarOn ZFSet.omega P R)
    (hu : ∀ A ∈ P, ∀ B ∈ P, A ∪ B ∈ P) (hK : ∀ z ∈ K, Holds P R z) : ¬ Contra P K := by
  obtain ⟨h1, h2, h3, h4, -⟩ := hR
  rintro (⟨A, hA, B, hB, h, h' | h' | ⟨n, hn, hn'⟩⟩ | ⟨A, hA, A', hA', B, hB, hs, h, h'⟩ |
    ⟨A, hA, A', hA', B, hB, C, hC, hs, h, h', h''⟩ | ⟨A, _, C, _, D, _, B, _, h, h' | h'⟩)
  · exact holds_no (hK _ h') (h1 A hA B hB (holds_yes (hK _ h)))
  · exact holds_no (hK _ h') (holds_yes (hK _ h))
  · exact h2 A hA B hB (holds_yes (hK _ h)) n hn hn'
  · exact holds_no (hK _ h') (h3 A hA A' hA' B hB hs (holds_yes (hK _ h)))
  · refine holds_no (hK _ h'') (h3 C hC _ (hu A hA A' hA') B hB
      (fun x hx ↦ ZFSet.mem_union.mpr (hs x hx)) (h4 A hA A' hA' B hB _ (hu A hA A' hA') rfl
        (holds_yes (hK _ h)) (holds_yes (hK _ h'))))
  · exact holds_no (hK _ h') (holds_both (hK _ h)).1
  · exact holds_no (hK _ h') (holds_both (hK _ h)).2

/-- Three statements are enough for a contradiction. -/
private theorem Contra.exists_triple (h : Contra P K) :
    ∃ a ∈ K, ∃ b ∈ K, ∃ c ∈ K, Contra P {a, b, c} := by
  have h1 (a b c : ZFSet.{u}) : a ∈ ({a, b, c} : ZFSet.{u}) := by simp
  have h2 (a b c : ZFSet.{u}) : b ∈ ({a, b, c} : ZFSet.{u}) := by simp
  have h3 (a b c : ZFSet.{u}) : c ∈ ({a, b, c} : ZFSet.{u}) := by simp
  rcases h with ⟨A, hA, B, hB, h, h' | h' | h'⟩ | ⟨A, hA, A', hA', B, hB, hs, h, h'⟩ |
    ⟨A, hA, A', hA', B, hB, C, hC, hs, h, h', h''⟩ | ⟨A, hA, C, hC, D, hD, B, hB, h, h' | h'⟩
  · exact ⟨_, h, _, h', _, h, .inl ⟨A, hA, B, hB, h1 _ _ _, .inl (h2 _ _ _)⟩⟩
  · exact ⟨_, h, _, h', _, h, .inl ⟨A, hA, B, hB, h1 _ _ _, .inr (.inl (h2 _ _ _))⟩⟩
  · exact ⟨_, h, _, h, _, h, .inl ⟨A, hA, B, hB, h1 _ _ _, .inr (.inr h')⟩⟩
  · exact ⟨_, h, _, h', _, h, .inr (.inl ⟨A, hA, A', hA', B, hB, hs, h1 _ _ _, h2 _ _ _⟩)⟩
  · exact ⟨_, h, _, h', _, h'', .inr (.inr (.inl
      ⟨A, hA, A', hA', B, hB, C, hC, hs, h1 _ _ _, h2 _ _ _, h3 _ _ _⟩))⟩
  · exact ⟨_, h, _, h', _, h, .inr (.inr (.inr
      ⟨A, hA, C, hC, D, hD, B, hB, h1 _ _ _, .inl (h2 _ _ _)⟩))⟩
  · exact ⟨_, h, _, h', _, h, .inr (.inr (.inr
      ⟨A, hA, C, hC, D, hD, B, hB, h1 _ _ _, .inr (h2 _ _ _)⟩))⟩

end Statements

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of all subsets of `ω`. -/
private noncomputable abbrev Sets (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  powersetIn M ZFSet.omega

/-- The set of all requirements. -/
private noncomputable abbrev Reqs (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (ZFSet.prod (Sets M) (Sets M))

private theorem nat_mem (n : ℕ) : zfNat.{u} n ∈ M := trans (M := M) omega_mem (zfNat_mem_omega n)

private theorem sets_mem : Sets M ∈ M := powersetIn_mem omega_mem

private theorem reqs_mem : Reqs M ∈ M := prod_mem omega_mem (prod_mem sets_mem sets_mem)

private theorem mem_reqs {n : ℕ} {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M) :
    ZFSet.pair (zfNat n) (ZFSet.pair A B) ∈ Reqs M :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩⟩

private theorem mem_of_mem_sets {A x : ZFSet.{u}} (hA : A ∈ Sets M) (hx : x ∈ A) :
    x ∈ ZFSet.omega := ((mem_powersetIn omega_mem).mp hA).2 hx

private theorem union_mem_sets {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M) :
    A ∪ B ∈ Sets M := (mem_powersetIn omega_mem).mpr
  ⟨union_mem (trans sets_mem hA) (trans sets_mem hB), fun _ hx ↦
    (ZFSet.mem_union.mp hx).elim (mem_of_mem_sets hA) (mem_of_mem_sets hB)⟩

/-- In a model of `𝔠 = ℵ₂` there are at most `ℵ₂` requirements. -/
private theorem reqs_le (hc : ContinuumEqAleph2In M) : HasInjectionIn M (Reqs M) (aleph2In M) := by
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h2c : IsCardinalIn M (aleph2In M) := isCardinalIn_aleph2In
  have hω2 : ZFSet.omega ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hP := sets_mem (M := M)
  exact hasInjectionIn_prod_of_bounds h2 h2c hω2 omega_mem (prod_mem hP hP)
    (hasInjectionIn_of_subset omega_mem hω2) (hasInjectionIn_prod_of_bounds h2 h2c hω2 hP hP
      hc.2 hc.2)

/-- A set of statements which settles all requirements and has no contradiction describes a
splitting relation of being far. -/
private theorem isFar_of_settles {B : ZFSet.{u}}
    (hB : ∀ i ∈ Reqs M, ∃ z ∈ B, SettlesReq (Sets M) i z) (hc : ¬ Contra (Sets M) B) :
    IsFarOn ZFSet.omega (Sets M)
        (ZFSet.sep (fun x ↦ ZFSet.pair (zfNat 0) x ∈ B) (ZFSet.prod (Sets M) (Sets M))) ∧
      IsSplittingFarOn ZFSet.omega (Sets M)
        (ZFSet.sep (fun x ↦ ZFSet.pair (zfNat 0) x ∈ B) (ZFSet.prod (Sets M) (Sets M))) := by
  obtain ⟨h1, hc⟩ := not_or.mp hc
  obtain ⟨h2, hc⟩ := not_or.mp hc
  obtain ⟨h3, h4⟩ := not_or.mp hc
  have hd {A B' : ZFSet.{u}} (hA : A ∈ Sets M) (hB' : B' ∈ Sets M) (h : no A B' ∉ B) :
      yes A B' ∈ B := by
    obtain ⟨z, hz, hs⟩ := hB _ (mem_reqs (n := 0) hA hB')
    rcases (hs A hA B' hB').1 rfl with rfl | rfl
    exacts [hz, (h hz).elim]
  have hm {A B' : ZFSet.{u}} (hA : A ∈ Sets M) (hB' : B' ∈ Sets M) : ZFSet.pair A B' ∈
      ZFSet.sep (fun x ↦ ZFSet.pair (zfNat 0) x ∈ B) (ZFSet.prod (Sets M) (Sets M)) ↔
        yes A B' ∈ B :=
    ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hA, hB'⟩))
  refine ⟨⟨fun A hA B' hB' h ↦ ?_, fun A hA B' hB' h n hn hn' ↦ ?_,
    fun A hA A' hA' B' hB' hs h ↦ ?_, fun A hA A' hA' B' hB' C hC he h h' ↦ ?_,
    fun A hA B' hB' h ↦ ?_⟩, fun b hb hbi ↦ ?_⟩
  · rw [hm hA hB'] at h
    exact (hm hB' hA).mpr (hd hB' hA fun h' ↦ h1 ⟨A, hA, B', hB', h, .inl h'⟩)
  · rw [hm hA hB'] at h
    exact h1 ⟨A, hA, B', hB', h, .inr (.inr ⟨n, hn, hn'⟩)⟩
  · rw [hm hA' hB'] at h
    exact (hm hA hB').mpr (hd hA hB' fun h' ↦ h2 ⟨A, hA, A', hA', B', hB', hs, h, h'⟩)
  · rw [hm hA hB'] at h
    rw [hm hA' hB'] at h'
    exact (hm hC hB').mpr (hd hC hB' fun h'' ↦ h3 ⟨A, hA, A', hA', B', hB', C, hC,
      fun x hx ↦ ZFSet.mem_union.mp (he ▸ hx), h, h', h''⟩)
  · rw [hm hA hB'] at h
    obtain ⟨z, hz, hs⟩ := hB _ (mem_reqs (n := 1) hA hB')
    rcases (hs A hA B' hB').2.1 rfl with rfl | ⟨C, hC, D, hD, hCD, rfl⟩
    · exact (h1 ⟨A, hA, B', hB', h, .inr (.inl hz)⟩).elim
    · exact ⟨C, hC, (hm hA hC).mpr (hd hA hC fun h' ↦ h4 ⟨A, hA, C, hC, D, hD, B', hB', hz,
        .inl h'⟩), D, hD, hCD, (hm hD hB').mpr (hd hD hB' fun h' ↦
          h4 ⟨A, hA, C, hC, D, hD, B', hB', hz, .inr h'⟩)⟩
  · obtain ⟨z, hz, hs⟩ := hB _ (mem_reqs (n := 2) hb hb)
    obtain ⟨C, hC, D, hD, rfl, h, h'⟩ := (hs b hb b hb).2.2 rfl hbi
    exact ⟨C, hC, D, hD, (hm hC hD).mpr hz, h, h'⟩

/-- The statements in `K` contradict each other or contain those which make some pair of functions
a free sequence. -/
private def Good (M : Set ZFSet.{u}) [TransitiveModel M] (K : ZFSet.{u}) : Prop :=
  Contra (Sets M) K ∨ ∃ A ∈ funsIn M (aleph1In M) (Sets M), ∃ B ∈ funsIn M (aleph1In M) (Sets M),
    (∀ ξ ∈ aleph1In M, ∀ a ∈ Sets M, ∀ b ∈ Sets M, ZFSet.pair ξ a ∈ A → ZFSet.pair ξ b ∈ B →
      yes a b ∈ K) ∧
    ∀ η ∈ aleph1In M, ∀ s ∈ M, ∀ t ∈ M, (s ⊆ aleph1In M ∧ ∃ n ∈ ZFSet.omega.{u},
      HasInjectionIn M s n) → (t ⊆ aleph1In M ∧ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn M t n) →
        (∀ ξ ∈ s, ξ ⊆ η) → (∀ ξ ∈ t, η ∈ ξ) →
          ∃ n ∈ ZFSet.omega.{u}, (∀ ξ ∈ s, ∃ b ∈ Sets M, ZFSet.pair ξ b ∈ B ∧ n ∈ b) ∧
            ∀ ξ ∈ t, ∃ a ∈ Sets M, ZFSet.pair ξ a ∈ A ∧ n ∈ a

private theorem good_def : Definable1 M (Good M) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := sets_mem (M := M)
  have hF := funsIn_mem h1 hP
  have hi := definable_hasInjectionIn (V := M)
  have n0 := nat_mem (M := M) 0
  have n1 := nat_mem (M := M) 1
  have n2 := nat_mem (M := M) 2
  unfold Good Contra
  zfdef [hi]

private theorem settles_def : Definable2 M (SettlesReq (Sets M)) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := sets_mem (M := M)
  have n0 := nat_mem (M := M) 0
  have n1 := nat_mem (M := M) 1
  have n2 := nat_mem (M := M) 2
  unfold SettlesReq Meets
  zfdef

/-- In a model in which splitting relations of being far have free sequences, each set of statements
which settles all requirements has a good subset of size at most `ℵ₁`. -/
private theorem exists_good (h : SplittingFarHasFreeSequenceIn M) {B : ZFSet.{u}} (hBM : B ∈ M)
    (hB : ∀ i ∈ Reqs M, ∃ z ∈ B, SettlesReq (Sets M) i z) :
    ∃ K ∈ M, K ⊆ B ∧ HasInjectionIn M K (aleph1In M) ∧ Good M K := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  by_cases hc : Contra (Sets M) B
  · obtain ⟨a, ha, b, hb, c, hc, hab⟩ := hc.exists_triple
    have ha' := trans hBM ha
    have hb' := trans hBM hb
    have hc' := trans hBM hc
    refine ⟨{a, b, c}, insert_mem ha' (insert_mem hb' (singleton_mem hc')), fun z hz ↦ ?_,
      smallIn_insert ha' (insert_mem hb' (singleton_mem hc'))
        (smallIn_insert hb' (singleton_mem hc') ?_), .inl hab⟩
    · simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
      rcases hz with rfl | rfl | rfl <;> assumption
    · have := smallIn_insert hc' (empty_mem M) smallIn_empty
      rwa [LawfulSingleton.insert_empty_eq] at this
  have hP := sets_mem (M := M)
  have n0 := nat_mem (M := M) 0
  have hPP := prod_mem hP hP
  obtain ⟨hF, hsp⟩ := isFar_of_settles hB hc
  obtain ⟨A, hA, D, hD, hAf, hDf, hAD, hfree⟩ :=
    h _ (sep_mem_of_definable (by zfdef) hPP) hF hsp
  have hin {ξ a b : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) (ha : ZFSet.pair ξ a ∈ A)
      (hb : ZFSet.pair ξ b ∈ D) : yes a b ∈ B :=
    (ZFSet.mem_sep.mp (hAD ξ hξ a (ZFSet.pair_mem_prod.mp (hAf.1 ha)).2 b
      (ZFSet.pair_mem_prod.mp (hDf.1 hb)).2 ha hb)).2
  -- The statements needed by the free sequence are the values of a function on `ω₁`.
  let k := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In M, ∃ a ∈ Sets M, ∃ b ∈ Sets M, ZFSet.pair ξ a ∈ A ∧
    ZFSet.pair ξ b ∈ D ∧ p = ZFSet.pair ξ (yes a b)) (ZFSet.prod (aleph1In M) B)
  have hk : k ∈ M := sep_mem_of_definable (by zfdef) (prod_mem h1 hBM)
  have hkf : ZFSet.IsFunc (aleph1In M) B k := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ ↦ ?_⟩
    obtain ⟨a, ha, hau⟩ := hAf.2 ξ hξ
    obtain ⟨b, hb, hbu⟩ := hDf.2 ξ hξ
    refine ⟨yes a b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hin hξ ha hb⟩, ξ, hξ, a,
      (ZFSet.pair_mem_prod.mp (hAf.1 ha)).2, b, (ZFSet.pair_mem_prod.mp (hDf.1 hb)).2, ha, hb,
      rfl⟩, fun z hz ↦ ?_⟩
    obtain ⟨-, ξ', -, a', -, b', -, ha', hb', he⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [hau a' ha', hbu b' hb']
  refine ⟨ran k, ran_mem hk, ran_subset hkf, hasInjectionIn_ran_of_func h1 hk hkf, .inr
    ⟨A, (mem_funsIn h1 hP).mpr ⟨hA, hAf⟩, D, (mem_funsIn h1 hP).mpr ⟨hD, hDf⟩,
      fun ξ hξ a ha b hb haA hbD ↦ mem_ran.mpr ⟨ξ, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hin hξ haA hbD⟩, ξ, hξ, a, ha, b, hb, haA, hbD, rfl⟩⟩,
      hfree⟩⟩

end Ground

variable (M : CTM.{u}) {A : ZFSet.{u}} (hA : A ∈ M.carrier) {G : Set ZFSet.{u}}
  (hG : IsGeneric (collapseAleph2Poset M.carrier A hA) G)

/-- **Relations of being far after the collapse.** If `𝔠 = ℵ₂` and every splitting relation of being
far has a free sequence of length `ω₁`, then this remains true after a set is collapsed to `ω₂`. -/
theorem SplittingFarHasFreeSequenceIn.collapseAleph2 (h : SplittingFarHasFreeSequenceIn M.carrier)
    (hc : ContinuumEqAleph2In M.carrier) :
    SplittingFarHasFreeSequenceIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier := by
  intro R hR hF hsp
  have hN := collapseAleph2_noNewAleph1Sequences M hA hG
  let N := (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier
  have hP := sets_mem (M := M.carrier)
  have hPN : Sets N = Sets M.carrier := hN.powersetIn_omega_eq
  rw [show powersetIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier ZFSet.omega =
    Sets M.carrier from hPN] at hF hsp ⊢
  have hPP := prod_mem hP hP
  -- The set of all true statements.
  let Z := ZFSet.prod ZFSet.omega (ZFSet.prod (Sets M.carrier) (Sets M.carrier) ∪
    ZFSet.prod (ZFSet.prod (Sets M.carrier) (Sets M.carrier))
      (ZFSet.prod (Sets M.carrier) (Sets M.carrier)))
  have hZ : Z ∈ M.carrier := prod_mem omega_mem (union_mem hPP (prod_mem hPP hPP))
  have hd : Definable1 N (Holds (Sets M.carrier) R) := by
    have hP' := hN.subset hP
    have n0 := nat_mem (M := N) 0
    have n1 := nat_mem (M := N) 1
    have n2 := nat_mem (M := N) 2
    unfold Holds
    zfdef
  have hH := sep_mem_of_definable hd (hN.subset hZ)
  have hmem {z : ZFSet.{u}} (hz : Holds (Sets M.carrier) R z) :
      z ∈ ZFSet.sep (Holds (Sets M.carrier) R) Z := by
    refine ZFSet.mem_sep.mpr ⟨?_, hz⟩
    obtain ⟨A, hA, B, hB, ⟨rfl, _⟩ | ⟨rfl, _⟩ | ⟨C, hC, D, hD, rfl, _⟩⟩ := hz <;>
      refine ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ZFSet.mem_union.mpr ?_⟩
    · exact .inl (ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩)
    · exact .inl (ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩)
    · exact .inr (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hC⟩, ZFSet.pair_mem_prod.mpr ⟨hD, hB⟩⟩)
  obtain ⟨K, hK, hKH, -, hg⟩ := collapseAleph2_reflection M hA hG reqs_mem hZ (reqs_le hc)
    settles_def good_def hH ZFSet.sep_subset (fun i hi ↦ by
      obtain ⟨n, hn, p, hp, rfl⟩ := ZFSet.mem_prod.mp hi
      obtain ⟨A, hA, B, hB, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have key {z : ZFSet.{u}} (hz : Holds (Sets M.carrier) R z)
          (h : (n = 0 → z = yes A B ∨ z = no A B) ∧
            (n = 1 → z = no A B ∨ ∃ C ∈ Sets M.carrier, ∃ D ∈ Sets M.carrier,
              (∀ n ∈ ZFSet.omega, n ∈ D ↔ n ∉ C) ∧ z = both A C D B) ∧
            (n = 2 → (∀ k ∈ ZFSet.omega, ∃ n ∈ A, k ∈ n) → ∃ C ∈ Sets M.carrier,
              ∃ D ∈ Sets M.carrier, z = yes C D ∧ Meets A C ∧ Meets A D)) :
          ∃ z ∈ ZFSet.sep (Holds (Sets M.carrier) R) Z, SettlesReq (Sets M.carrier)
            (ZFSet.pair (zfNat n) (ZFSet.pair A B)) z := by
        refine ⟨z, hmem hz, fun A' _ B' _ ↦ ⟨fun he ↦ ?_, fun he ↦ ?_, fun he ↦ ?_⟩⟩ <;>
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he <;>
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        exacts [h.1 (zfNat_injective h1), h.2.1 (zfNat_injective h1), h.2.2 (zfNat_injective h1)]
      by_cases hAB : ZFSet.pair A B ∈ R
      · by_cases h1 : n = 1
        · obtain ⟨C, hC, hAC, D, hD, hCD, hDB⟩ := hF.2.2.2.2 A hA B hB hAB
          exact key ⟨A, hA, B, hB, .inr (.inr ⟨C, hC, D, hD, rfl, hAC, hDB⟩)⟩
            ⟨by lia, fun _ ↦ .inr ⟨C, hC, D, hD, hCD, rfl⟩, by lia⟩
        · by_cases h2 : n = 2 ∧ ∀ k ∈ ZFSet.omega, ∃ n ∈ A, k ∈ n
          · obtain ⟨C, hC, D, hD, hCD, h3, h4⟩ := hsp A hA h2.2
            exact key ⟨C, hC, D, hD, .inl ⟨rfl, hCD⟩⟩
              ⟨by lia, by lia, fun _ _ ↦ ⟨C, hC, D, hD, rfl, h3, h4⟩⟩
          · exact key ⟨A, hA, B, hB, .inl ⟨rfl, hAB⟩⟩
              ⟨fun _ ↦ .inl rfl, fun h ↦ (h1 h).elim, fun h h' ↦ (h2 ⟨h, h'⟩).elim⟩
      · by_cases h2 : n = 2 ∧ ∀ k ∈ ZFSet.omega, ∃ n ∈ A, k ∈ n
        · obtain ⟨C, hC, D, hD, hCD, h3, h4⟩ := hsp A hA h2.2
          exact key ⟨C, hC, D, hD, .inl ⟨rfl, hCD⟩⟩
            ⟨by lia, by lia, fun _ _ ↦ ⟨C, hC, D, hD, rfl, h3, h4⟩⟩
        · exact key ⟨A, hA, B, hB, .inr (.inl ⟨rfl, hAB⟩)⟩
            ⟨fun _ ↦ .inr rfl, fun _ ↦ .inl rfl, fun h h' ↦ (h2 ⟨h, h'⟩).elim⟩)
    fun B hB _ hBs ↦ exists_good h hB hBs
  have hKh (z : ZFSet.{u}) (hz : z ∈ K) := (ZFSet.mem_sep.mp (hKH hz)).2
  rcases hg with hg | ⟨A, hA, B, hB, hAB, hfree⟩
  · exact (not_contra hF (fun _ hA _ hB ↦ union_mem_sets hA hB) hKh hg).elim
  · obtain ⟨hAM, hAf⟩ := (mem_funsIn aleph1In_mem hP).mp hA
    obtain ⟨hBM, hBf⟩ := (mem_funsIn aleph1In_mem hP).mp hB
    have hf : IsFreeSequenceOn M.carrier (aleph1In M.carrier) (Sets M.carrier) ZFSet.omega R A B :=
      ⟨hAf, hBf, fun ξ hξ a ha b hb h h' ↦ holds_yes (hKh _ (hAB ξ hξ a ha b hb h h')), hfree⟩
    rw [hN.aleph1In_eq]
    exact ⟨A, hN.subset hAM, B, hN.subset hBM, hf.of_model_subset aleph1In_mem⟩

/-- If there are no Souslin trees and `𝔠 = ℵ₂`, then the last step of the constructions of universes
keeps the statement that every splitting relation of being far has a free sequence. -/
theorem LastStep.splittingFarHasFreeSequenceIn {W N : CTM.{u}} (hWN : LastStep W N)
    (hT : ¬ ExistsBinarySouslinTreeIn W.carrier) (hc : ContinuumEqAleph2In W.carrier)
    (h : SplittingFarHasFreeSequenceIn W.carrier) : SplittingFarHasFreeSequenceIn N.carrier := by
  cases hWN with
  | refl => exact h
  | souslinTree hS hS' _ => exact (hT ⟨_, hS, hS'⟩).elim
  | collapse hG => exact h.collapseAleph2 W _ hG hc

/-- Extensions without new `ω₁`-sequences keep the statement that every increasing `ω₁`-tower has
two classes of steps which no set separates. -/
theorem NoNewAleph1Sequences.unseparatedStepsIn {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (hN : NoNewAleph1Sequences M N) (h : UnseparatedStepsIn M) :
    UnseparatedStepsIn N := by
  intro A hA hT
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hZ := prod_mem h1 hw
  rw [hN.aleph1In_eq] at hT ⊢
  let A' := ZFSet.sep (· ∈ A) (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hiff {α n : ZFSet.{u}} (hα : α ∈ aleph1In M) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair α n ∈ A' ↔ ZFSet.pair α n ∈ A :=
    ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))
  have hs : HasInjectionIn N (ZFSet.prod (aleph1In M) ZFSet.omega) (aleph1In N) := by
    have h1N : aleph1In N ∈ N := aleph1In_mem
    have hω1 : ZFSet.omega ⊆ aleph1In N := omega_subset_alephNatIn 1
    rw [← hN.aleph1In_eq]
    exact hasInjectionIn_prod_of_bounds h1N isCardinalIn_aleph1In hω1 h1N omega_mem
      (hasInjectionIn_of_subset h1N fun _ h ↦ h) (hasInjectionIn_of_subset omega_mem hω1)
  have hA' : A' ∈ M := by
    have hm : A' ∈ powersetIn N (ZFSet.prod (aleph1In M) ZFSet.omega) :=
      (mem_powersetIn (hN.subset hZ)).mpr
        ⟨sep_mem_of_definable (by zfdef) (hN.subset hZ), ZFSet.sep_subset⟩
    rw [hN.powersetIn_eq hZ hs] at hm
    exact ((mem_powersetIn hZ).mp hm).1
  have ho := isOrdinal_aleph1In (M := M)
  obtain ⟨S, hS, T, hT', hc, hW⟩ := h A' hA' ⟨fun α hα k hk ↦ by
    obtain ⟨n, hn, hkn, h⟩ := hT.1 α hα k hk
    exact ⟨n, hn, hkn, (hiff hα hn).mpr h⟩, fun β hβ α hαβ ↦ by
    have hα := ho.isTransitive _ hβ hαβ
    obtain ⟨⟨k, hk, h⟩, h'⟩ := hT.2 β hβ α hαβ
    refine ⟨⟨k, hk, fun n hn hkn hαn ↦ (hiff hβ hn).mpr (h n hn hkn ((hiff hα hn).mp hαn))⟩,
      fun k hk ↦ ?_⟩
    obtain ⟨n, hn, hkn, h1, h2⟩ := h' k hk
    exact ⟨n, hn, hkn, (hiff hβ hn).mpr h1, mt (hiff hα hn).mp h2⟩⟩
  refine ⟨S, hN.subset hS, T, hN.subset hT', hc, fun W hWN hsep ↦ ?_⟩
  -- Only the natural numbers in `W` matter.
  let W' := ZFSet.sep (· ∈ W) ZFSet.omega
  have hW' : W' ∈ M := by
    have hm : W' ∈ powersetIn N ZFSet.omega := (mem_powersetIn omega_mem).mpr
      ⟨sep_mem_of_definable (by zfdef) omega_mem, ZFSet.sep_subset⟩
    rw [hN.powersetIn_omega_eq] at hm
    exact ((mem_powersetIn hw).mp hm).1
  refine hW W' hW' ⟨fun α hα β hβ hαβ ↦ ?_, fun α hα β hβ hαβ ↦ ?_⟩
  · obtain ⟨k, hk, h⟩ := hsep.1 α hα β hβ hαβ
    exact ⟨k, hk, fun n hn hkn hs ↦ ZFSet.mem_sep.mpr
      ⟨hn, h n hn hkn ⟨(hiff hβ hn).mp hs.1, mt (hiff hα hn).mpr hs.2⟩⟩⟩
  · obtain ⟨k, hk, h⟩ := hsep.2 α hα β hβ hαβ
    exact ⟨k, hk, fun n hn hkn hs hnW ↦
      h n hn hkn ⟨(hiff hβ hn).mp hs.1, mt (hiff hα hn).mpr hs.2⟩ (ZFSet.mem_sep.mp hnW).2⟩

/-- If there are no Souslin trees, then the last step of the constructions of universes keeps the
statement that every increasing `ω₁`-tower has two classes of steps which no set separates. -/
theorem LastStep.unseparatedStepsIn {W N : CTM.{u}} (hWN : LastStep W N)
    (hT : ¬ ExistsBinarySouslinTreeIn W.carrier) (h : UnseparatedStepsIn W.carrier) :
    UnseparatedStepsIn N.carrier := by
  cases hWN with
  | refl => exact h
  | souslinTree hS hS' _ => exact (hT ⟨_, hS, hS'⟩).elim
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).unseparatedStepsIn h

end TopologyByExample.Forcing
