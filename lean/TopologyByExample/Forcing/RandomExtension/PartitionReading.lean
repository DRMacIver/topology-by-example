/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.RandomModel
public import TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Internal.Naturals

/-!
# New reals and old closed sets in extensions without unbounded reals

Let `M ⊆ N` be transitive models such that each function from `ω` to `ω` in `N` is bounded by one
in `M`. If `x` is a real of `N` outside each of countably many closed sets coded by a sequence in
`M`, then some closed set coded in `M` contains `x` and is disjoint from all of them. Indeed for
each of the closed sets some initial segment of `x` leaves its tree, and the lengths of these
segments are bounded by a function in `M`.

Suppose that each value of `x` is decided by the membership of a real `y` in a countable union of
closed sets coded in `M`. In the same way `x` is read continuously from `y`, by a relation between
finite strings which belongs to `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomPartition

open TransitiveModel BorelIn

/-! ### Trees and strings -/

/-- A set of strings which contains every initial segment of its members. -/
def Down (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs ∧ ∀ t ∈ T, ∀ s ∈ rndBinSeqs, s ⊆ t → s ∈ T

/-- Two trees have no common member at some level, so their closed sets are disjoint. -/
def Apart (S T : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, ∀ t ∈ S, dom t = n → t ∉ T

/-- The relation `H` between strings reads the real `x` from the real `y`. -/
def Reads (H y x : ZFSet.{u}) : Prop :=
  (∀ n ∈ ZFSet.omega.{u}, ∃ s ∈ rndBinSeqs, s ⊆ y ∧ ∃ t ∈ rndBinSeqs, dom t = n ∧
    ZFSet.pair s t ∈ H) ∧
  ∀ s ∈ rndBinSeqs, s ⊆ y → ∀ t ∈ rndBinSeqs, ZFSet.pair s t ∈ H → t ⊆ x

/-- Every function from `ω` to `ω` in `N` is everywhere below one in `M`. -/
private def Bounds (M N : Set ZFSet.{u}) : Prop :=
  ∀ a : ℕ → ℕ, BorelIn.code.{u} a ∈ N → ∃ b : ℕ → ℕ, BorelIn.code.{u} b ∈ M ∧ ∀ n, a n ≤ b n

private theorem exists_dom {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) :
    ∃ n : ℕ, dom s = zfNat n ∧ ZFSet.IsFunc (zfNat n) (zfNat 2) s := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  exact ⟨n, dom_eq_of_isFunc hf, hf⟩

private theorem dom_str {M : Set ZFSet.{u}} [TransitiveModel M] {x : ZFSet.{u}}
    (hx : x ∈ cantorRealsIn M) (n : ℕ) : dom (str x n) = zfNat n :=
  dom_eq_of_isFunc ((mem_rndLevel (zfNat_mem_omega n)).mp
    (restrict_mem_rndLevel_of_cantor (mem_cantorRealsIn.mp hx).2 n))

private theorem eq_str_dom {M : Set ZFSet.{u}} [TransitiveModel M] {x s : ZFSet.{u}} {n : ℕ}
    (hx : x ∈ cantorRealsIn M) (hs : s ∈ rndBinSeqs) (h : s ⊆ x) (hd : dom s = zfNat n) :
    s = str x n := by
  rw [eq_restrict_of_subset_cantor (mem_cantorRealsIn.mp hx).2 hs h, hd, str]

/-- A string is the restriction of each longer string. -/
private theorem eq_restrict {s t : ZFSet.{u}} (hs : s ∈ rndBinSeqs) (ht : t ∈ rndBinSeqs)
    (h : s ⊆ t) : s = restrict t (dom s) := by
  obtain ⟨n, hn, hf⟩ := exists_dom hs
  obtain ⟨m, hm, hg⟩ := exists_dom ht
  refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
  · obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact pair_mem_restrict.mpr ⟨h hp, hn ▸ hi⟩
  · obtain ⟨hp, i, hi, b, rfl⟩ := mem_restrict.mp hp
    obtain ⟨c, hc⟩ := mem_dom.mp hi
    rwa [(isFunction_of_isFunc hg).2 _ _ _ hp (h hc)]

theorem restrict_mem {t m : ZFSet.{u}} (ht : t ∈ rndBinSeqs) (hm : m ∈ ZFSet.omega)
    (h : m ⊆ dom t) : restrict t m ∈ rndBinSeqs := rndBinSeqs_isPrunedTree.1.2 t ht m hm h

private theorem down_iff {T : ZFSet.{u}} : Down T ↔ rndIsTree T := by
  refine ⟨fun h ↦ ⟨h.1, fun s hs m hm hd ↦ h.2 s hs _ (restrict_mem (h.1 hs) hm hd)
    fun p hp ↦ (mem_restrict.mp hp).1⟩, fun h ↦ ⟨h.1, fun t ht s hs hst ↦ ?_⟩⟩
  obtain ⟨n, hn, -⟩ := exists_dom hs
  rw [eq_restrict hs (h.1 ht) hst]
  refine h.2 t ht _ (hn ▸ zfNat_mem_omega n) fun i hi ↦ ?_
  obtain ⟨b, hb⟩ := mem_dom.mp hi
  exact mem_dom.mpr ⟨b, hst hb⟩

private theorem dom_restrict {t : ZFSet.{u}} {m n : ℕ} (hd : dom t = zfNat n) (h : m ≤ n) :
    dom (restrict t (zfNat m)) = zfNat m := by
  refine ZFSet.ext fun i ↦ ⟨fun hi ↦ ?_, fun hi ↦ ?_⟩
  · obtain ⟨b, hb⟩ := mem_dom.mp hi
    exact (pair_mem_restrict.mp hb).2
  · obtain ⟨b, hb⟩ := mem_dom.mp (hd ▸ zfNat_subset_iff.mpr h hi)
    exact mem_dom.mpr ⟨b, pair_mem_restrict.mpr ⟨hb, hi⟩⟩

private theorem not_inTreeBody {M : Set ZFSet.{u}} [TransitiveModel M] {x T : ZFSet.{u}}
    (hx : x ∈ cantorRealsIn M) : ¬ InTreeBody x T ↔ ∃ n : ℕ, str x n ∉ T := by
  rw [inTreeBody_iff_restrict (mem_cantorRealsIn.mp hx).2, not_forall]
  exact Iff.rfl

private theorem pureDelta0_quad (a b c d z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ZFSet.pair (ρ c) (ρ d)) ∈ ρ z) := by
  refine (PureDelta0.bex_dom z (PureDelta0.bex_ran (z + 1)
    ((PureDelta0.isPair (a + 2) (b + 2) 1).and ((PureDelta0.isPair (c + 2) (d + 2) 0).and
      (PureDelta0.pair_mem 1 0 (z + 2)))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨p, _, q, _, hp, hq, h⟩ ↦ hp ▸ hq ▸ h, fun h ↦
    ⟨_, mem_dom.mpr ⟨_, h⟩, _, mem_ran.mpr ⟨_, h⟩, rfl, rfl, h⟩⟩

/-! ### Bounding functions -/

section Models

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

private theorem bounds_of_eventually
    (h : ∀ g ∈ omegaFunsIn N, ∃ f ∈ omegaFunsIn M, EventuallyLe g f) : Bounds M N := by
  intro a ha
  obtain ⟨f, hf, k, hk, hle⟩ := h _ (code_mem_iff.mpr ha)
  obtain ⟨b, rfl, hb⟩ := exists_code_in hf
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  let c := (Finset.range k).sup a
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega c)
  let P (n m : ZFSet.{u}) :=
    zfNat c ⊆ m ∧ ∀ l ∈ ZFSet.omega, ZFSet.pair n l ∈ BorelIn.code b → l ⊆ m
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 2 ⊆ ρ 1 ∧ ∀ l ∈ ρ 3,
        ZFSet.pair (ρ 0) l ∈ ρ 4 → l ⊆ ρ 1) :=
      (PureDelta0.subset 2 1).and (PureDelta0.ball 3
        ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.subset 0 2)))
    exact (h.toDefinable2 (M := M) [zfNat c, ZFSet.omega, BorelIn.code b]
      (by simp [omega_mem (M := M), hb, hcM])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (n m : ℕ) : P (zfNat n) (zfNat m) ↔ c ≤ m ∧ b n ≤ m := by
    simp only [P, forall_mem_omega, pair_code, zfNat_subset_iff]
    exact and_congr_right fun _ ↦ ⟨fun h ↦ h _ rfl, fun h _ he ↦ he ▸ h⟩
  obtain ⟨d, hd, hds⟩ := choose_fun hP fun n ↦
    ⟨max c (b n), (hPn _ _).mpr ⟨le_max_left _ _, le_max_right _ _⟩⟩
  refine ⟨d, hd, fun n ↦ ?_⟩
  obtain ⟨h1, h2⟩ := (hPn _ _).mp (hds n)
  by_cases hn : n < k
  · exact (Finset.le_sup (f := a) (Finset.mem_range.mpr hn)).trans h1
  · have := hle _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr (not_lt.mp hn))
    rw [apply_code, apply_code, zfNat_subset_iff] at this
    exact this.trans h2

/-- If a real avoids countably many old closed sets, some old closed set contains it and is
disjoint from all of them. -/
private theorem exists_closed (hs : M ⊆ N) (hb : Bounds M N) {𝒜 x : ZFSet.{u}} (h𝒜 : 𝒜 ∈ M)
    (hc : IsCountableIn M 𝒜) (hd : ∀ A ∈ 𝒜, Down A) (hx : x ∈ cantorRealsIn N)
    (hxA : ∀ A ∈ 𝒜, ¬ InTreeBody x A) :
    ∃ K ∈ M, Down K ∧ InTreeBody x K ∧ ∀ A ∈ 𝒜, Apart K A := by
  obtain ⟨e, he, hei⟩ := hc
  obtain ⟨r, hr, hri⟩ := exists_index hei
  have hxN := (mem_cantorRealsIn.mp hx).1
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let P (k n : ZFSet.{u}) := ∀ A ∈ 𝒜, ZFSet.pair A k ∈ e →
    ∃ s ∈ rndBinSeqs, s ⊆ x ∧ dom s = n ∧ s ∉ A
  have hP : Definable2 N P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ A ∈ ρ 2, ZFSet.pair A (ρ 0) ∈ ρ 3 →
        ∃ s ∈ ρ 4, s ⊆ ρ 5 ∧ dom s = ρ 1 ∧ s ∉ A) :=
      PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.bex 5
        ((PureDelta0.subset 0 7).and ((rnd_pureDelta0_domEq 0 3).and (PureDelta0.mem 0 1).not))))
    exact (h.toDefinable2 (M := N) [𝒜, e, rndBinSeqs, x]
      (by simp [hs h𝒜, hs he, hs hB, hxN])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨a, ha, has⟩ := choose_fun hP fun k ↦ by
    by_cases h : ∃ A ∈ 𝒜, ZFSet.pair A (zfNat k) ∈ e
    · obtain ⟨A, hA, hk⟩ := h
      obtain ⟨n, hn⟩ := (not_inTreeBody hx).mp (hxA A hA)
      refine ⟨n, fun A' hA' hk' ↦ ?_⟩
      rw [hri A' hA' A hA (((hr _ hA' _).mp hk').trans ((hr _ hA _).mp hk).symm)]
      exact ⟨_, str_mem hx n, str_subset, dom_str hx n, hn⟩
    · exact ⟨0, fun A hA hk ↦ (h ⟨A, hA, hk⟩).elim⟩
  obtain ⟨b, hbM, hab⟩ := hb a ha
  let Q (t : ZFSet.{u}) := ∀ A ∈ 𝒜, ∀ k ∈ ZFSet.omega, ZFSet.pair A k ∈ e →
    ∀ l ∈ ZFSet.omega, ZFSet.pair k l ∈ BorelIn.code b → ∀ s ∈ rndBinSeqs, s ⊆ t → dom s = l → s ∉ A
  have hQ : Definable1 M Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ A ∈ ρ 1, ∀ k ∈ ρ 2, ZFSet.pair A k ∈ ρ 3 →
        ∀ l ∈ ρ 2, ZFSet.pair k l ∈ ρ 4 → ∀ s ∈ ρ 5, s ⊆ ρ 0 → dom s = l → s ∉ A) :=
      PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.ball 8
          ((PureDelta0.subset 0 4).imp ((rnd_pureDelta0_domEq 0 1).imp
            (PureDelta0.mem 0 3).not)))))))
    exact (h.toDefinable1 (M := M) [𝒜, ZFSet.omega, e, BorelIn.code b, rndBinSeqs]
      (by simp [omega_mem (M := M), h𝒜, he, hB, hbM])).of_iff fun _ _ ↦ Iff.rfl
  refine ⟨ZFSet.sep Q rndBinSeqs, sep_mem_of_definable hQ hB, ⟨ZFSet.sep_subset,
    fun t ht s hsB hst ↦ ZFSet.mem_sep.mpr ⟨hsB, fun A hA k hk hAk l hl hkl s' hs' hss ↦
      (ZFSet.mem_sep.mp ht).2 A hA k hk hAk l hl hkl s' hs' fun p hp ↦ hst (hss hp)⟩⟩,
    fun t ht htx ↦ ZFSet.mem_sep.mpr ⟨ht, fun A hA k hk hAk l hl hkl s hsB hst hsl hsA ↦ ?_⟩,
    fun A hA ↦ ⟨zfNat (b (r A)), zfNat_mem_omega _, fun t ht htd ↦
      (ZFSet.mem_sep.mp ht).2 A hA _ (zfNat_mem_omega _) ((hr A hA _).mpr rfl) _
        (zfNat_mem_omega _) (pair_code.mpr rfl) t (ZFSet.mem_sep.mp ht).1 (fun _ h ↦ h) htd⟩⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  obtain rfl := pair_code.mp hkl
  obtain ⟨s', hs', hsx', hd', hnA⟩ := has k A hA hAk
  refine hnA ((hd A hA).2 s hsA s' hs' ?_)
  rw [eq_str_dom hx hsB (fun p hp ↦ htx (hst hp)) hsl, eq_str_dom hx hs' hsx' hd']
  exact str_mono (hab k)

/-- If the values of `x` are decided by the membership of `y` in countably many old closed sets,
some old relation between strings reads `x` from `y`. -/
private theorem exists_reading (hs : M ⊆ N) (hb : Bounds M N) {x y Z : ZFSet.{u}}
    (hx : x ∈ cantorRealsIn N) (hy : y ∈ cantorRealsIn N) (hZ : Z ∈ M)
    (h1 : ∀ n : ℕ, ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat n) b ∈ x → ∃ k : ℕ, ∀ l : ℕ,
      ZFSet.pair (ZFSet.pair (zfNat n) b) (ZFSet.pair (zfNat k) (str y l)) ∈ Z)
    (h2 : ∀ n : ℕ, ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat n) b ∉ x → ∀ k : ℕ, ∃ l : ℕ, ∀ l' ≥ l,
      ZFSet.pair (ZFSet.pair (zfNat n) b) (ZFSet.pair (zfNat k) (str y l')) ∉ Z) :
    ∃ H ∈ powersetIn M (ZFSet.prod rndBinSeqs rndBinSeqs), Reads H y x := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h2M : zfNat.{u} 2 ∈ M := zfNat_two_mem
  have hxN := (mem_cantorRealsIn.mp hx).1
  have hyN := (mem_cantorRealsIn.mp hy).1
  have hxf := (mem_cantorRealsIn.mp hx).2
  let P (n k : ZFSet.{u}) := ∀ b ∈ zfNat 2, ZFSet.pair n b ∈ x → ∀ s ∈ rndBinSeqs, s ⊆ y →
    ZFSet.pair (ZFSet.pair n b) (ZFSet.pair k s) ∈ Z
  have hP : Definable2 N P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ b ∈ ρ 2, ZFSet.pair (ρ 0) b ∈ ρ 3 →
        ∀ s ∈ ρ 4, s ⊆ ρ 5 → ZFSet.pair (ZFSet.pair (ρ 0) b) (ZFSet.pair (ρ 1) s) ∈ ρ 6) :=
      PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.ball 5
        ((PureDelta0.subset 0 7).imp (pureDelta0_quad 2 1 3 0 8))))
    exact (h.toDefinable2 (M := N) [zfNat 2, x, rndBinSeqs, y, Z]
      (by simp [hs h2M, hs hB, hxN, hyN, hs hZ])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨a, ha, has⟩ := choose_fun hP fun n ↦ by
    obtain ⟨b, hbx, hbu⟩ := hxf.2 _ (zfNat_mem_omega n)
    obtain ⟨k, hk⟩ := h1 n b (ZFSet.pair_mem_prod.mp (hxf.1 hbx)).2 hbx
    refine ⟨k, fun b' _ hb' s hsB hsy ↦ ?_⟩
    obtain ⟨l, rfl⟩ := eq_str hy hsB hsy
    exact hbu b' hb' ▸ hk l
  obtain ⟨g, hg, hag⟩ := hb a ha
  let P' (n l : ZFSet.{u}) := ∀ b ∈ zfNat 2, ZFSet.pair n b ∉ x → ∀ k ∈ ZFSet.omega,
    ∀ m ∈ ZFSet.omega, ZFSet.pair n m ∈ BorelIn.code g → k ⊆ m → ∀ s ∈ rndBinSeqs, s ⊆ y →
      l ⊆ dom s → ZFSet.pair (ZFSet.pair n b) (ZFSet.pair k s) ∉ Z
  have hP' : Definable2 N P' := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ b ∈ ρ 2, ZFSet.pair (ρ 0) b ∉ ρ 3 →
        ∀ k ∈ ρ 7, ∀ m ∈ ρ 7, ZFSet.pair (ρ 0) m ∈ ρ 8 → k ⊆ m →
        ∀ s ∈ ρ 4, s ⊆ ρ 5 → (∀ i ∈ ρ 1, i ∈ dom s) →
          ZFSet.pair (ZFSet.pair (ρ 0) b) (ZFSet.pair k s) ∉ ρ 6) :=
      PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).not.imp (PureDelta0.ball 8
        (PureDelta0.ball 9 ((PureDelta0.pair_mem 3 0 11).imp ((PureDelta0.subset 1 0).imp
          (PureDelta0.ball 7 ((PureDelta0.subset 0 9).imp
            ((PureDelta0.ball 5 (PureDelta0.mem_dom 0 1)).imp
              (pureDelta0_quad 4 3 2 0 10).not))))))))
    exact (h.toDefinable2 (M := N) [zfNat 2, x, rndBinSeqs, y, Z, ZFSet.omega, BorelIn.code g]
      (by simp [hs h2M, hs hB, hxN, hyN, hs hZ, hs hW, hs hg])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨a', ha', has'⟩ := choose_fun hP' fun n ↦ by
    have h (b : ZFSet.{u}) : ∃ l : ℕ, b ∈ zfNat 2 → ZFSet.pair (zfNat n) b ∉ x → ∀ k ≤ g n,
        ∀ l' ≥ l, ZFSet.pair (ZFSet.pair (zfNat n) b) (ZFSet.pair (zfNat k) (str y l')) ∉ Z := by
      by_cases hb : b ∈ zfNat 2 ∧ ZFSet.pair (zfNat n) b ∉ x
      · choose l hl using h2 n b hb.1 hb.2
        exact ⟨(Finset.range (g n + 1)).sup l, fun _ _ k hk l' hl' ↦ hl k l'
          ((Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))).trans hl')⟩
      · exact ⟨0, fun h h' ↦ (hb ⟨h, h'⟩).elim⟩
    choose l hl using h
    refine ⟨max (l (zfNat 0)) (l (zfNat 1)), fun b hb hbx k hk m hm hnm hkm s hsB hsy hls ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain rfl := pair_code.mp hnm
    obtain ⟨l', rfl⟩ := eq_str hy hsB hsy
    rw [dom_str hy, zfNat_subset_iff] at hls
    refine hl b hb hbx k (zfNat_subset_iff.mp hkm) l' (le_trans ?_ hls)
    rcases eq_zero_or_one_of_mem_two hb with rfl | rfl
    · exact le_max_left _ _
    · exact le_max_right _ _
  obtain ⟨g', hg', hag'⟩ := hb a' ha'
  let Q (s t : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2, ZFSet.pair n b ∈ t →
    ∃ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ BorelIn.code g ∧ k ⊆ m ∧
      ∃ l ∈ ZFSet.omega, ZFSet.pair n l ∈ BorelIn.code g' ∧ l ⊆ dom s ∧
        ZFSet.pair (ZFSet.pair n b) (ZFSet.pair k s) ∈ Z
  have hQ : Definable2 M Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ ρ 2, ∀ b ∈ ρ 3, ZFSet.pair n b ∈ ρ 1 →
        ∃ k ∈ ρ 2, ∃ m ∈ ρ 2, ZFSet.pair n m ∈ ρ 4 ∧ k ⊆ m ∧
          ∃ l ∈ ρ 2, ZFSet.pair n l ∈ ρ 5 ∧ (∀ i ∈ l, i ∈ dom (ρ 0)) ∧
            ZFSet.pair (ZFSet.pair n b) (ZFSet.pair k (ρ 0)) ∈ ρ 6) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 0 8).and
          ((PureDelta0.subset 1 0).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 4 0 10).and
            ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 6)).and
              (pureDelta0_quad 4 3 2 5 11))))))))))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, zfNat 2, BorelIn.code g, BorelIn.code g', Z]
      (by simp [h2M, hZ, hW, hg, hg'])).of_iff fun _ _ ↦ Iff.rfl
  have hH {s t : ZFSet.{u}} : ZFSet.pair s t ∈ ZFSet.pairSep Q rndBinSeqs rndBinSeqs ↔
      s ∈ rndBinSeqs ∧ t ∈ rndBinSeqs ∧ Q s t := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨s, h.1, t, h.2.1, rfl, h.2.2⟩⟩
    rintro ⟨s', hs', t', ht', he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hs', ht', h⟩
  refine ⟨ZFSet.pairSep Q rndBinSeqs rndBinSeqs, (mem_powersetIn (prod_mem hB hB)).mpr
    ⟨pairSep_mem hQ hB hB, fun p hp ↦ ?_⟩, forall_mem_omega.mpr fun n ↦ ?_, ?_⟩
  · obtain ⟨s, hsB, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hsB, ht⟩
  · let l := (Finset.range n).sup g'
    refine ⟨str y l, str_mem hy l, str_subset, str x n, str_mem hx n, dom_str hx n,
      hH.mpr ⟨str_mem hy l, str_mem hx n, fun i _ b hb hib ↦ ?_⟩⟩
    obtain ⟨hib, hin⟩ := pair_mem_restrict.mp hib
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hin)
    refine ⟨zfNat (a i), zfNat_mem_omega _, zfNat (g i), zfNat_mem_omega _, pair_code.mpr rfl,
      zfNat_subset_iff.mpr (hag i), zfNat (g' i), zfNat_mem_omega _, pair_code.mpr rfl, ?_,
      has i b hb hib _ (str_mem hy l) str_subset⟩
    rw [dom_str hy]
    exact zfNat_subset_iff.mpr
      (Finset.le_sup (f := g') (Finset.mem_range.mpr (zfNat_mem_iff.mp hin)))
  · intro s hsB hsy t htB hst p hp
    obtain ⟨m, -, hf⟩ := exists_dom htB
    obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
    obtain ⟨k, hk, m', hm', hg1, hkm, l, hl, hg2, hls, hz⟩ :=
      (hH.mp hst).2.2 _ (zfNat_mem_omega i) b hb hp
    by_contra hix
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    obtain rfl := pair_code.mp hg2
    exact has' i b hb hix k hk m' hm' hg1 hkm s hsB hsy
      (fun j hj ↦ hls (zfNat_subset_iff.mpr (hag' i) hj)) hz

end Models

end TopologyByExample.Forcing.RandomPartition
