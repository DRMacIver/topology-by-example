/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.RandomGuess.Merge
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.RandomGuess.TablesInModel

/-!
# Finitely decisive posets bound names of tests by tests of the ground model

Let `Q` be a finitely decisive poset, and consider a system of tests which can be merged. A name of
a double sequence of tests is bounded by a name of a sequence of tests. Some condition forces that
the `m`-th term of the latter is one of `m + 1` tests. These form a double sequence in the model,
and we merge once more. This gives a sequence of tests in the model such that each value of the
first name which is bad is below infinitely many terms of the sequence which are bad. How far we
must go in the first name depends only on the way in which tests are merged.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess.Decisive

open TransitiveModel PPointLimit PartitionTight PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : TestSystem.{u}} {Q : ForcingPoset V}
  {A D H J L O S W l p s : ZFSet.{u}}

/-- The number `k` is so large that all pairs `(i, n)` with `i ≤ n` and `k ≤ n` lie in a section of
`J` whose index `m` has the property that all pairs `(s, m)` with `s ≤ m` lie in sections with index
at least `j`. -/
def Reach (J j k : ZFSet.{u}) : Prop :=
  k ∉ j ∧ ∀ i ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, n ∉ k → n ∉ i → ∃ m ∈ ZFSet.omega,
    ZFSet.pair m (ZFSet.pair i n) ∈ J ∧ ∀ s ∈ ZFSet.omega, m ∉ s → ∃ m' ∈ ZFSet.omega, m' ∉ j ∧
      ZFSet.pair m' (ZFSet.pair s m) ∈ J

omit [TransitiveModel V] in
/-- There are such numbers if tests can be merged. -/
theorem exists_reach (hJ : T.Merges O J) (j : ℕ) : ∃ k : ℕ, Reach J (zfNat j) (zfNat k) := by
  obtain ⟨l, hl⟩ := hJ.cover j
  obtain ⟨k, hk⟩ := hJ.cover l
  refine ⟨max j k, fun h ↦ (zfNat_mem_iff.mp h).not_ge (le_max_left _ _), fun i hi n hn h h' ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [zfNat_mem_iff, not_lt] at h h'
  obtain ⟨m, hm, h1⟩ := hk n ((le_max_right _ _).trans h) i h'
  refine ⟨_, zfNat_mem_omega m, h1, fun s hs h2 ↦ ?_⟩
  obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
  rw [zfNat_mem_iff, not_lt] at h2
  obtain ⟨m', hm', h3⟩ := hl m hm s h2
  exact ⟨_, zfNat_mem_omega m', fun h ↦ (zfNat_mem_iff.mp h).not_ge hm', h3⟩

/-- Below `s` the values of the table `D` at pairs `(i, n)` with `i ≤ n` are bounded by terms of the
row `l` of the double sequence `H`, where `n` is large in dependence of the index of the term. -/
def Follows (P le A O L D H l s : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair j k ∈ L → ∀ i ∈ ZFSet.omega,
    ∀ n ∈ ZFSet.omega, n ∉ k → n ∉ i → ∀ y ∈ grid, y = ZFSet.pair i n → ∀ t ∈ P,
      ZFSet.pair t s ∈ le → ∀ a ∈ A, ZFSet.pair t (ZFSet.pair y a) ∈ D →
        ∃ m ∈ ZFSet.omega, m ∉ j ∧ ∃ x ∈ grid, x = ZFSet.pair l m ∧ ∃ b ∈ A,
          ZFSet.pair x b ∈ H ∧ ∃ a' ∈ A, ZFSet.pair a a' ∈ O ∧ ZFSet.pair a' b ∈ O

/-- A slalom of width `m + 1` is covered by the first `m + 1` rows of a double sequence. -/
theorem exists_enumeration (hA : A ∈ V) (hW : W ∈ V) (hS : Slim V A (fun n ↦ n + 1) S)
    (hne : ∀ m : ℕ, ∃ b ∈ A, ZFSet.pair (zfNat m) b ∈ W) :
    ∃ e ∈ V, ZFSet.IsFunc grid A e ∧
      (∀ s m : ℕ, ZFSet.pair (zfNat m) (apply e (ZFSet.pair (zfNat s) (zfNat m))) ∈ W) ∧
      ∀ m : ℕ, ∀ b, ZFSet.pair (zfNat m) b ∈ S → ZFSet.pair (zfNat m) b ∈ W → ∃ s ≤ m,
        ZFSet.pair (ZFSet.pair (zfNat s) (zfNat m)) b ∈ e := by
  classical
  have hω := omega_mem (M := V)
  have hωA := prod_mem hω hA
  have hSV := hS.mem
  have hB := powersetIn_mem hωA
  obtain ⟨Φ, hΦ, hΦf, h⟩ := exists_selector_of_definable (M := V) (I := ZFSet.omega)
    (B := powersetIn V (ZFSet.prod ZFSet.omega A)) (P := fun m F ↦ ZFSet.IsFunc ZFSet.omega A F ∧
      (∀ s ∈ ZFSet.omega, ∀ a ∈ A, ZFSet.pair s a ∈ F → ZFSet.pair m a ∈ W) ∧
      ∀ b ∈ A, ZFSet.pair m b ∈ S → ZFSet.pair m b ∈ W → ∃ s ∈ ZFSet.omega, m ∉ s ∧
        ZFSet.pair s b ∈ F) hω hB (by zfdef) fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨b₀, hb₀, hb₁⟩ := hne m
      let K : Set ZFSet.{u} := {b | ZFSet.pair (zfNat m) b ∈ S ∧ ZFSet.pair (zfNat m) b ∈ W}
      have hKs : K ⊆ slice S m := fun b hb ↦ hb.1
      have hcard : K.encard ≤ ((m + 1 : ℕ) : ℕ∞) := (Set.encard_le_encard hKs).trans (hS.bound m)
      have hKf : K.Finite := Set.finite_of_encard_le_coe hcard
      let xs := hKf.toFinset.toList
      have hxs {b} : b ∈ xs ↔ b ∈ K := by simp [xs]
      have hlen : xs.length ≤ m + 1 := by
        rw [Finset.length_toList]
        rw [hKf.encard_eq_coe_toFinset_card] at hcard
        exact_mod_cast hcard
      let f (s : ℕ) := xs.getD s b₀
      have hf (s : ℕ) : f s ∈ A ∧ ZFSet.pair (zfNat m) (f s) ∈ W := by
        by_cases h : s < xs.length
        · have h1 : f s = xs[s] := by simp [f, h]
          have h2 := hxs.mp (h1 ▸ List.getElem_mem h : f s ∈ xs)
          exact ⟨(ZFSet.pair_mem_prod.mp (hS.sub h2.1)).2, h2.2⟩
        · have h1 : f s = b₀ := by simp [f, not_lt.mp h]
          exact h1.symm ▸ ⟨hb₀, hb₁⟩
      have hf' (s : ℕ) (h : m < s) : f s = b₀ := by
        have : xs.length ≤ s := by omega
        simp [f, this]
      obtain ⟨F₀, hF₀, h0⟩ := finite_mem (V := V)
        (K := (fun s : ℕ ↦ ZFSet.pair (zfNat s) (f s)) '' {s | s ≤ m})
        ((Set.finite_le_nat m).image _) (by
          rintro _ ⟨s, -, rfl⟩
          exact pair_mem (trans hω (zfNat_mem_omega s)) (trans hA (hf s).1))
      let F := ZFSet.sep (fun z ↦ z ∈ F₀ ∨ ∃ s ∈ ZFSet.omega, zfNat m ∈ s ∧
        z = ZFSet.pair s b₀) (ZFSet.prod ZFSet.omega A)
      have hbV := trans hA hb₀
      have hmV := trans hω (zfNat_mem_omega.{u} m)
      have hF : F ∈ V := sep_mem_of_definable (by zfdef) hωA
      have hFi {s : ℕ} {a} : ZFSet.pair (zfNat s) a ∈ F ↔ a = f s := by
        constructor
        · intro h
          obtain ⟨-, h | ⟨s', -, h1, h2⟩⟩ := ZFSet.mem_sep.mp h
          · obtain ⟨s', -, h⟩ := (h0 _).mp h
            obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
            rw [zfNat_injective h1]
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
            exact (hf' s (zfNat_mem_iff.mp h1)).symm
        · rintro rfl
          refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega s, (hf s).1⟩, ?_⟩
          rcases le_or_gt s m with h | h
          · exact .inl ((h0 _).mpr ⟨s, h, rfl⟩)
          · exact .inr ⟨_, zfNat_mem_omega s, zfNat_mem_iff.mpr h, by rw [hf' s h]⟩
      refine ⟨F, (mem_powersetIn hωA).mpr ⟨hF, ZFSet.sep_subset⟩, ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩,
        fun s hs a _ h ↦ ?_, fun b _ h1 h2 ↦ ?_⟩
      · obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
        exact ⟨f s, hFi.mpr rfl, fun y hy ↦ hFi.mp hy⟩
      · obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
        exact hFi.mp h ▸ (hf s).2
      · obtain ⟨s, hs, he⟩ := List.getElem_of_mem (hxs.mpr ⟨h1, h2⟩)
        refine ⟨_, zfNat_mem_omega s, fun h ↦ ?_, hFi.mpr (by simp [f, hs, he])⟩
        have := zfNat_mem_iff.mp h
        omega
  let e := ZFSet.sep (fun z ↦ ∃ s ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ b ∈ A,
    z = ZFSet.pair (ZFSet.pair s m) b ∧ ∃ F ∈ powersetIn V (ZFSet.prod ZFSet.omega A),
      ZFSet.pair m F ∈ Φ ∧ ZFSet.pair s b ∈ F) (ZFSet.prod grid A)
  have hgr : grid.{u} ∈ V := prod_mem hω hω
  have he : e ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hgr hA)
  have hei {s m : ℕ} {b} : ZFSet.pair (ZFSet.pair (zfNat s) (zfNat m)) b ∈ e ↔
      ZFSet.pair (zfNat s) b ∈ apply Φ (zfNat m) := by
    have hmΦ := pair_apply_mem (isFunction_of_isFunc hΦf)
      ((dom_eq_of_isFunc hΦf).symm ▸ zfNat_mem_omega m)
    constructor
    · intro h
      obtain ⟨-, s', -, m', -, b', -, h1, F, -, h2, h3⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      exact apply_eq_of_mem (isFunction_of_isFunc hΦf) h2 ▸ h3
    · intro h1
      have hb := (ZFSet.pair_mem_prod.mp ((h _ (zfNat_mem_omega m)).1.1 h1)).2
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega s, zfNat_mem_omega m⟩, hb⟩, _, zfNat_mem_omega s, _, zfNat_mem_omega m,
        b, hb, rfl, _, apply_mem_codomain hΦf (zfNat_mem_omega m), hmΦ, h1⟩
  have hef : ZFSet.IsFunc grid A e := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨s, hs, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, hb, hu⟩ := (h _ hm).1.2 _ hs
    exact ⟨b, hei.mpr hb, fun y hy ↦ hu y (hei.mp hy)⟩
  refine ⟨e, he, hef, fun s m ↦ ?_, fun m b h1 h2 ↦ ?_⟩
  · have hx : ZFSet.pair (zfNat.{u} s) (zfNat m) ∈ grid :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega s, zfNat_mem_omega m⟩
    exact (h _ (zfNat_mem_omega m)).2.1 _ (zfNat_mem_omega s) _ (apply_mem_codomain hef hx)
      (hei.mp (pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hx)))
  · obtain ⟨s, hs, h3, h4⟩ := (h _ (zfNat_mem_omega m)).2.2 b
      (ZFSet.pair_mem_prod.mp (hS.sub h1)).2 h1 h2
    obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
    exact ⟨s, not_lt.mp fun h ↦ h3 (zfNat_mem_iff.mpr h), hei.mpr h4⟩

/-- A name of a double sequence is bounded by a name of a sequence. -/
theorem exists_bound (hA : T.A ∈ V) (hW : T.W ∈ V) (hO : O ∈ V) (hJV : J ∈ V)
    (hJ : T.Merges O J) (hDV : D ∈ V) (hD : Table Q grid T.A (wide T.A T.W) D) :
    ∃ K ∈ V, Table Q ZFSet.omega T.A T.W K ∧ ∀ u m b, ZFSet.pair u (ZFSet.pair m b) ∈ K →
      ∀ y ∈ grid, ZFSet.pair m y ∈ J → ∃ a ∈ T.A, ZFSet.pair u (ZFSet.pair y a) ∈ D ∧
        ZFSet.pair a b ∈ O := by
  classical
  have hω := omega_mem (M := V)
  have hgr : grid.{u} ∈ V := prod_mem hω hω
  obtain ⟨K, hK, h1, h2⟩ := exists_table (P := Q) (W := T.W) hω hA
    (R := fun u m b ↦ ZFSet.pair m b ∈ T.W ∧ ∀ y ∈ grid, ZFSet.pair m y ∈ J →
      ∃ a ∈ T.A, ZFSet.pair u (ZFSet.pair y a) ∈ D ∧ ZFSet.pair a b ∈ O)
    (by zfdef) (fun _ _ _ h ↦ h.1) fun s hs m hm' ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      obtain ⟨l, hl⟩ := hJ.finite m
      obtain ⟨u, hu, hd⟩ := hD.exists_decides (zfNat_mem_omega l) hs
      let g (i n : ℕ) : ZFSet.{u} := if h : i < l ∧ n < l then
        (hd _ (zfNat_mem_iff.mpr h.1) _ (zfNat_mem_iff.mpr h.2)).choose else ∅
      have hg' {i n : ℕ} (h : i < l ∧ n < l) : g i n ∈ T.A ∧
          ZFSet.pair u (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat n)) (g i n)) ∈ D := by
        unfold g
        rw [dite_eq_left h]
        exact (hd _ (zfNat_mem_iff.mpr h.1) _ (zfNat_mem_iff.mpr h.2)).choose_spec
      obtain ⟨ρ, hρ, hmerge⟩ := hJ.merge _ (ZFSet.mem_singleton.mpr rfl)
      obtain rfl := ZFSet.mem_singleton.mp hρ
      obtain ⟨b, hb, h1, h2⟩ := hmerge m g fun i n h ↦
        ⟨(hg' (hl i n h)).1, (mem_wide.mp (hD.small (hg' (hl i n h)).2)).2.2.2⟩
      refine ⟨u, hu, b, hb, h1, fun y hy h ↦ ?_⟩
      obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨_, (hg' (hl i n h)).1, (hg' (hl i n h)).2, h2 i n h⟩
  refine ⟨K, hK, h1, fun u m b h y hy hy' ↦ ?_⟩
  obtain ⟨v, h5, -, h6⟩ := h2 u m b h
  obtain ⟨a, ha, h7, h8⟩ := h6 y hy hy'
  exact ⟨a, ha, hD.down h5 h7, h8⟩

/-- **Finitely decisive posets bound names of tests.** Below each condition there is one which
forces that the values of a table are bounded by the terms of a sequence of tests of the model. We
write this sequence as a double sequence with constant columns. -/
theorem exists_follows (hQ : FinitelyDecisive V Q) (hA : T.A ∈ V) (hW : T.W ∈ V) (hO : O ∈ V)
    (hJV : J ∈ V) (hJ : T.Merges O J)
    (hL : ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair j k ∈ L → Reach J j k)
    (hDV : D ∈ V) (hD : Table Q grid T.A (wide T.A T.W) D) (hp : p ∈ Q.P) :
    ∃ s, Q.Le s p ∧ ∃ H ∈ V, T.Double H ∧
      ∀ l ∈ ZFSet.omega, Follows Q.P Q.le T.A O L D H l s := by
  classical
  have hω := omega_mem (M := V)
  have hgr : grid.{u} ∈ V := prod_mem hω hω
  obtain ⟨K, hKV, hK, hKD⟩ := exists_bound hA hW hO hJV hJ hDV hD
  -- Cover the name by a slalom, and list the elements of the slalom.
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  obtain ⟨s, hsp, S, hS, hhit⟩ := hQ.exists_hit (X := T.A) (D := K) (p := p) hγ
    (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega)
    ⟨hKV, hA, fun _ _ _ h ↦ hK.mem h, fun _ _ _ _ h h' ↦ hK.down h' h, fun _ _ _ _ ↦ hK.unique,
      fun n hn v hv ↦ by
        obtain ⟨t, a, h1, h2⟩ := hK.dense v hv.mem_left n hn
        exact ⟨t, h1, a, h2⟩⟩ hp
  obtain ⟨e, he, hef, hes, hec⟩ := exists_enumeration hA hW hS fun m ↦ by
    obtain ⟨t, a, -, h⟩ := hK.dense p hp _ (zfNat_mem_omega m)
    exact ⟨a, (hK.mem h).2.2, hK.small h⟩
  have hx (s m : ℕ) : ZFSet.pair (zfNat.{u} s) (zfNat m) ∈ grid :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega s, zfNat_mem_omega m⟩
  -- Merge the listed tests.
  obtain ⟨B, hB, hBf, hBs⟩ := exists_selector_of_definable (M := V) (I := ZFSet.omega) (B := T.A)
    (P := fun m' b ↦ ZFSet.pair m' b ∈ T.W ∧ ∀ y ∈ grid, ZFSet.pair m' y ∈ J → ∀ a ∈ T.A,
      ZFSet.pair y a ∈ e → ZFSet.pair a b ∈ O) hω hA (by zfdef) fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨ρ, hρ, hmerge⟩ := hJ.merge _ (ZFSet.mem_singleton.mpr rfl)
      obtain rfl := ZFSet.mem_singleton.mp hρ
      obtain ⟨b, hb, h1, h2⟩ := hmerge m (fun i n ↦ apply e (ZFSet.pair (zfNat i) (zfNat n)))
        fun i n _ ↦ ⟨apply_mem_codomain hef (hx i n), hes i n⟩
      refine ⟨b, hb, h1, fun y hy h a _ ha ↦ ?_⟩
      obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact apply_eq_of_mem (isFunction_of_isFunc hef) ha ▸ h2 i n h
  let H := ZFSet.sep (fun z ↦ ∃ l ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ b ∈ T.A,
    z = ZFSet.pair (ZFSet.pair l m) b ∧ ZFSet.pair m b ∈ B) (ZFSet.prod grid T.A)
  have hHi {l m b : ZFSet.{u}} (hl : l ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
      ZFSet.pair (ZFSet.pair l m) b ∈ H ↔ b = apply B m := by
    have hmB := pair_apply_mem (isFunction_of_isFunc hBf) ((dom_eq_of_isFunc hBf).symm ▸ hm)
    constructor
    · intro h
      obtain ⟨-, l', -, m', -, b', -, h1, h2⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h3
      exact (apply_eq_of_mem (isFunction_of_isFunc hBf) h2).symm
    · rintro rfl
      have hb := apply_mem_codomain hBf hm
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hl, hm⟩, hb⟩,
        _, hl, _, hm, _, hb, rfl, hmB⟩
  have hHf : ZFSet.IsFunc grid T.A H := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨l, hl, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ⟨_, (hHi hl hm).mpr rfl, fun y hy ↦ (hHi hl hm).mp hy⟩
  refine ⟨s, hsp, H, sep_mem_of_definable (by zfdef) (prod_mem hgr hA), ⟨hHf, fun i m ↦ ?_⟩,
    fun l hl j hj k hk hjk i hi n hn hnk hni y hy hyi t ht hts a ha htD ↦ ?_⟩
  · rw [apply_eq_of_mem (isFunction_of_isFunc hHf)
      ((hHi (zfNat_mem_omega i) (zfNat_mem_omega m)).mpr rfl)]
    exact (hBs _ (zfNat_mem_omega m)).1
  subst hyi
  obtain ⟨m, hm, h1, h2⟩ := (hL j hj k hk hjk).2 i hi n hn hnk hni
  obtain ⟨t', ht', b, hb, hbS⟩ := hhit m hm t hts
  obtain ⟨a', -, h3, h4⟩ := hKD _ _ _ hb _ hy h1
  obtain rfl := hD.unique h3 (hD.down ht' htD)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨r, hr, h5⟩ := hec m b hbS (hK.small hb)
  obtain ⟨m', hm', hj', h6⟩ := h2 _ (zfNat_mem_omega r) fun h ↦ (zfNat_mem_iff.mp h).not_ge hr
  have hbA := (hK.mem hb).2.2
  exact ⟨m', hm', hj', _, ZFSet.pair_mem_prod.mpr ⟨hl, hm'⟩, rfl, _,
    apply_mem_codomain hBf hm', (hHi hl hm').mpr rfl, b, hbA, h4,
    (hBs m' hm').2 _ (hx r m) h6 b hbA h5⟩

end TopologyByExample.Forcing.RandomGuess.Decisive
