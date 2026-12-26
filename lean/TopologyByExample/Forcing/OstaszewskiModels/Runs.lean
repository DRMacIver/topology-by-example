/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer018
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Internal.Selector

/-!
# Functions on finite sets which are caught by sequences

Let `Φ` be the set of finite subsets of `W = ω₁`. A *run* at a countable ordinal `δ` is a set of
triples `(n, y, z)` with `y, z ∈ Φ`, where `z ⊆ δ` and every element of `δ` belongs to `y` for all
large `n`. A function `F : Φ → Φ` is *caught* by the run if there are triples with arbitrarily large
`n` and `F y ⊆ z`. A model `N` is *kept* by a smaller model `K` if for every function `F` of `N`
there is a function `F'` of `K` such that the runs which catch `F'` also catch `F`.

An order on `W` is *tame* if every condition has a finite set of ordinals attached to it such that
for a predense set and a finite set `y` there are finitely many members of the predense set and a
countable ordinal `β`, such that one of them is compatible with each condition whose finite set
meets `β + 1` in a subset of `y`. Tame orders keep the functions caught.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel

/-- The triple `(a, b, c)` belongs to `T`. -/
@[expose] def Tr (T a b c : ZFSet.{u}) : Prop := ZFSet.pair a (ZFSet.pair b c) ∈ T

theorem delta0_tr (T a b c : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Tr (ρ T) (ρ a) (ρ b) (ρ c)) :=
  (PureDelta0.bex_ran T ((PureDelta0.isPair (b + 1) (c + 1) 0).and
    (PureDelta0.pair_mem (a + 1) 0 (T + 1)))).of_iff fun ρ ↦
      ⟨fun ⟨_, _, he, h⟩ ↦ by
        rw [show _ = _ from he] at h
        exact h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩

/-- The members of `Φ` are the finite subsets of `W`. -/
@[expose] def IsFins (W Φ : ZFSet.{u}) : Prop := ∀ y, y ∈ Φ ↔ y ⊆ W ∧ {x | x ∈ y}.Finite

theorem IsFins.exists_eq {W Φ : ZFSet.{u}} (h : IsFins W Φ) {S : Set ZFSet.{u}} (hS : S.Finite)
    (hW : ∀ x ∈ S, x ∈ W) : ∃ y ∈ Φ, ∀ x, x ∈ y ↔ x ∈ S := by
  have he (x : ZFSet.{u}) : x ∈ ZFSet.sep (· ∈ S) W ↔ x ∈ S :=
    ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨hW x h, h⟩⟩
  exact ⟨_, (h _).mpr ⟨ZFSet.sep_subset, hS.subset fun x hx ↦ (he x).mp hx⟩, he⟩

/-- A run at `δ`. -/
structure IsRun (Φ δ t : ZFSet.{u}) : Prop where
  /-- The members are triples. -/
  subset : t ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod Φ Φ)
  /-- The natural numbers belong to `δ`. -/
  omega : ZFSet.omega ⊆ δ
  /-- The sets are bounded by `δ`. -/
  sub {n y z : ZFSet.{u}} (h : Tr t n y z) : z ⊆ δ
  /-- The sets exhaust `δ`. -/
  cover {x : ZFSet.{u}} (hx : x ∈ δ) : ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
    ∀ y ∈ Φ, ∀ z ∈ Φ, Tr t n y z → x ∈ y

theorem isRun_iff {Φ δ t : ZFSet.{u}} (ht : t ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod Φ Φ)) :
    IsRun Φ δ t ↔ (∀ n ∈ ZFSet.omega, n ∈ δ) ∧
      (∀ n ∈ ZFSet.omega, ∀ y ∈ Φ, ∀ z ∈ Φ, Tr t n y z → ∀ x ∈ z, x ∈ δ) ∧
      ∀ x ∈ δ, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
        ∀ y ∈ Φ, ∀ z ∈ Φ, Tr t n y z → x ∈ y := by
  refine ⟨fun h ↦ ⟨fun _ hn ↦ h.omega hn, fun _ _ _ _ _ _ h' _ hx ↦ h.sub h' hx,
    fun _ hx ↦ h.cover hx⟩, fun ⟨h₁, h₂, h₃⟩ ↦ ⟨ht, fun n hn ↦ h₁ n hn, fun {n y z} h x hx ↦ ?_,
      fun hx ↦ h₃ _ hx⟩⟩
  obtain ⟨hn, hp⟩ := ZFSet.pair_mem_prod.mp (ht h)
  obtain ⟨hy, hz⟩ := ZFSet.pair_mem_prod.mp hp
  exact h₂ n hn y hy z hz h x hx

theorem delta0_run (Φ δ t w : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ n ∈ ρ w, n ∈ ρ δ) ∧
    (∀ n ∈ ρ w, ∀ y ∈ ρ Φ, ∀ z ∈ ρ Φ, Tr (ρ t) n y z → ∀ x ∈ z, x ∈ ρ δ) ∧
      ∀ x ∈ ρ δ, ∃ m ∈ ρ w, ∀ n ∈ ρ w, m ∈ n → ∀ y ∈ ρ Φ, ∀ z ∈ ρ Φ, Tr (ρ t) n y z → x ∈ y) :=
  (PureDelta0.ball w (PureDelta0.mem 0 (δ + 1))).and ((PureDelta0.ball w (PureDelta0.ball (Φ + 1)
    (PureDelta0.ball (Φ + 2) ((delta0_tr (t + 3) 2 1 0).imp
      (PureDelta0.ball 0 (PureDelta0.mem 0 (δ + 4))))))).and (PureDelta0.ball δ
        (PureDelta0.bex (w + 1) (PureDelta0.ball (w + 2) ((PureDelta0.mem 1 0).imp
          (PureDelta0.ball (Φ + 3) (PureDelta0.ball (Φ + 4) ((delta0_tr (t + 5) 2 1 0).imp
            (PureDelta0.mem 4 1)))))))))

/-- There are triples `(n, y, z)` in `t` with arbitrarily large `n` for which `L y z` holds. -/
@[expose] def Often (Φ t : ZFSet.{u}) (L : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∃ y ∈ Φ, ∃ z ∈ Φ, Tr t n y z ∧ L y z

/-- The quantifiers of `Often` are bounded. -/
theorem delta0_often (Φ t w : ℕ) {L : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop}
    (hL : PureDelta0 fun ρ ↦ L (fun i ↦ ρ (i + 4)) (ρ 1) (ρ 0)) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ m ∈ ρ w, ∃ n ∈ ρ w, m ∈ n ∧ ∃ y ∈ ρ Φ, ∃ z ∈ ρ Φ,
      Tr (ρ t) n y z ∧ L ρ y z) :=
  PureDelta0.ball w (PureDelta0.bex (w + 1) ((PureDelta0.mem 1 0).and (PureDelta0.bex (Φ + 2)
    (PureDelta0.bex (Φ + 3) ((delta0_tr (t + 4) 2 1 0).and hL)))))

/-- The run `t` catches the function `F`. -/
@[expose] def Caught (Φ t F : ZFSet.{u}) : Prop :=
  Often Φ t fun y z ↦ ∃ v ∈ Φ, ZFSet.pair y v ∈ F ∧ v ⊆ z

/-- For every function of `N` there is a function of `K` such that the runs of `M` which catch the
second function also catch the first one. -/
@[expose] def Kept (M K N : Set ZFSet.{u}) (W Φ : ZFSet.{u}) : Prop :=
  ∀ F ∈ N, ZFSet.IsFunc Φ Φ F → ∃ F' ∈ K, ZFSet.IsFunc Φ Φ F' ∧
    ∀ δ ∈ W, ∀ t ∈ M, IsRun Φ δ t → Caught Φ t F' → Caught Φ t F

theorem Kept.trans {M K N N' : Set ZFSet.{u}} {W Φ : ZFSet.{u}} (h : Kept M K N W Φ)
    (h' : Kept M N N' W Φ) : Kept M K N' W Φ := fun F hF hf ↦
  have ⟨F₁, hF₁, hf₁, h₁⟩ := h' F hF hf
  have ⟨F₂, hF₂, hf₂, h₂⟩ := h F₁ hF₁ hf₁
  ⟨F₂, hF₂, hf₂, fun δ hδ t ht hr hc ↦ h₁ δ hδ t ht hr (h₂ δ hδ t ht hr hc)⟩

theorem Kept.of_no_new {M K N : Set ZFSet.{u}} {W Φ : ZFSet.{u}}
    (h : ∀ F ∈ N, ZFSet.IsFunc Φ Φ F → F ∈ K) : Kept M K N W Φ := fun F hF hf ↦
  ⟨F, h F hF hf, hf, fun _ _ _ _ _ h ↦ h⟩

theorem Kept.mono {M K K' N : Set ZFSet.{u}} {W Φ : ZFSet.{u}} (h : Kept M K N W Φ)
    (hK : K ⊆ K') : Kept M K' N W Φ := fun F hF hf ↦
  have ⟨F', hF', h⟩ := h F hF hf
  ⟨F', hK hF', h⟩

theorem Often.mono {Φ t : ZFSet.{u}} {L L' : ZFSet.{u} → ZFSet.{u} → Prop} (h : Often Φ t L)
    (hL : ∀ y ∈ Φ, ∀ z ∈ Φ, L y z → L' y z) : Often Φ t L' := fun m hm ↦
  have ⟨n, hn, hmn, y, hy, z, hz, ht, h⟩ := h m hm
  ⟨n, hn, hmn, y, hy, z, hz, ht, hL y hy z hz h⟩

theorem exists_max {m m' : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hm' : m' ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega.{u}, k ∈ n → m ∈ n ∧ m' ∈ n := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm'
  refine ⟨_, zfNat_mem_omega (max i j), fun n hn h ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [zfNat_mem_zfNat_iff] at h ⊢
  rw [zfNat_mem_zfNat_iff]
  exact ⟨(le_max_left i j).trans_lt h, (le_max_right i j).trans_lt h⟩

/-- A finite subset of `δ` is contained in `y` for the triples `(n, y, z)` with large `n`. -/
theorem IsRun.exists_index {Φ δ t : ZFSet.{u}} (h : IsRun Φ δ t) {S : Set ZFSet.{u}}
    (hS : S.Finite) (hSδ : ∀ x ∈ S, x ∈ δ) : ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
      ∀ y ∈ Φ, ∀ z ∈ Φ, Tr t n y z → ∀ x ∈ S, x ∈ y := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨_, ZFSet.omega_zero, fun _ _ _ _ _ _ _ _ x hx ↦ hx.elim⟩
  | @insert a S _ _ ih =>
    obtain ⟨m, hm, h₁⟩ := ih fun x hx ↦ hSδ x (.inr hx)
    obtain ⟨m', hm', h₂⟩ := h.cover (hSδ a (.inl rfl))
    obtain ⟨k, hk, hkm⟩ := exists_max hm hm'
    refine ⟨k, hk, fun n hn hkn y hy z hz ht x hx ↦ ?_⟩
    obtain ⟨h₃, h₄⟩ := hkm n hn hkn
    rcases hx with rfl | hx
    exacts [h₂ n hn h₄ y hy z hz ht, h₁ n hn h₃ y hy z hz ht x hx]

/-- The triples with large `n` satisfy a requirement which finitely many elements of `δ` give. -/
theorem Often.and_mem {Φ δ t : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u} → Prop} (h : Often Φ t L)
    (hr : IsRun Φ δ t) {S : Set ZFSet.{u}} (hS : S.Finite) (hSδ : ∀ x ∈ S, x ∈ δ) :
    Often Φ t fun y z ↦ L y z ∧ z ⊆ δ ∧ ∀ x ∈ S, x ∈ y := fun m hm ↦ by
  obtain ⟨m', hm', h₁⟩ := hr.exists_index hS hSδ
  obtain ⟨k, hk, hkm⟩ := exists_max hm hm'
  obtain ⟨n, hn, hkn, y, hy, z, hz, ht, h⟩ := h k hk
  obtain ⟨h₃, h₄⟩ := hkm n hn hkn
  exact ⟨n, hn, h₃, y, hy, z, hz, ht, h, hr.sub ht, h₁ n hn h₄ y hy z hz ht⟩

/-- Two conditions of the relation `R` on `W` have a common lower bound. -/
@[expose] def Meet (W R a b : ZFSet.{u}) : Prop :=
  ∃ c ∈ W, ZFSet.pair c a ∈ R ∧ ZFSet.pair c b ∈ R

theorem delta0_meet (W R a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Meet (ρ W) (ρ R) (ρ a) (ρ b)) :=
  PureDelta0.bex W ((PureDelta0.pair_mem 0 (a + 1) (R + 1)).and
    (PureDelta0.pair_mem 0 (b + 1) (R + 1)))

/-- The conditions whose finite set, given by `A`, meets `β + 1` in a subset of `y`. -/
@[expose] def Small (W A β y ζ : ZFSet.{u}) : Prop :=
  ∀ x ∈ W, ZFSet.pair ζ x ∈ A → x ∈ β ∨ x = β → x ∈ y

/-- A tame relation, with respect to the predense sets of the model `K`. -/
@[expose] def Tame (K : Set ZFSet.{u}) (W Φ R : ZFSet.{u}) : Prop :=
  ∃ A ∈ K, (∀ ζ ∈ W, ∃ y ∈ Φ, ∀ x ∈ W, ZFSet.pair ζ x ∈ A → x ∈ y) ∧
    ∀ Q ∈ K, Q ⊆ W → (∀ ζ ∈ W, ∃ η ∈ Q, Meet W R ζ η) → ∀ y ∈ Φ, ∃ u ∈ Φ, u ⊆ Q ∧
      ∃ β ∈ W, ∀ ζ ∈ W, Small W A β y ζ → ∃ η ∈ u, Meet W R ζ η

variable {K : Set ZFSet.{u}} [TransitiveModel K] {W Φ R Y ζ₀ : ZFSet.{u}}

/-- Suppose that the table `Y` gives values of a function on `Φ` below the condition `ζ₀` of a tame
relation. Then there is a function `F'` such that the runs which catch `F'` can be forced to catch
the function given by the table. -/
theorem Tame.exists_keeper (hW : W ∈ K) (hΦK : Φ ∈ K) (hΦ : IsFins W Φ) (hR : R ∈ K) (hY : Y ∈ K)
    (hT : Tame K W Φ R) (hrefl : ∀ a ∈ W, ZFSet.pair a a ∈ R)
    (htr : ∀ a b c, ZFSet.pair a b ∈ R → ZFSet.pair b c ∈ R →
      ZFSet.pair a c ∈ R) (hWo : ZFSet.IsOrdinal W)
    (hYm : ∀ ζ ζ' y v, ZFSet.pair ζ' ζ ∈ R → Tr Y ζ y v → Tr Y ζ' y v) (hζ₀ : ζ₀ ∈ W)
    (hd : ∀ y ∈ Φ, ∀ ζ ∈ W, ZFSet.pair ζ ζ₀ ∈ R → ∃ η ∈ W, ZFSet.pair η ζ ∈ R ∧
      ∃ v ∈ Φ, Tr Y η y v) :
    ∃ F' ∈ K, ZFSet.IsFunc Φ Φ F' ∧ ∀ δ ∈ W, ∀ t, IsRun Φ δ t → Caught Φ t F' →
      ∀ ζ ∈ W, ZFSet.pair ζ ζ₀ ∈ R → Often Φ t fun y z ↦
        ∃ ζ' ∈ W, ZFSet.pair ζ' ζ ∈ R ∧ ∃ v ∈ Φ, Tr Y ζ' y v ∧ v ⊆ z := by
  obtain ⟨A, hA, hAf, hT⟩ := hT
  let P (y w : ZFSet.{u}) : Prop := ∃ u ∈ Φ, ∃ β ∈ w, β ∈ W ∧
    (∀ η ∈ u, Meet W R η ζ₀ → ∃ v ∈ Φ, v ⊆ w ∧ Tr Y η y v) ∧
      ∀ ζ ∈ W, Small W A β y ζ → ∃ η ∈ u, Meet W R ζ η
  have hP : Definable2 K P := by
    have hraw := PureDelta0.bex.{u} 3 (PureDelta0.bex 2 ((PureDelta0.mem 0 4).and
      ((PureDelta0.ball 1 ((delta0_meet 5 7 0 10).imp (PureDelta0.bex 6
        ((PureDelta0.subset 0 5).and (delta0_tr 10 1 4 0))))).and
      (PureDelta0.ball 4 ((PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 9).imp
        (((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2)).imp (PureDelta0.mem 0 4)))).imp
          (PureDelta0.bex 2 (delta0_meet 6 8 1 0)))))))
    exact (hraw.toDefinable2 (M := K) [W, Φ, R, A, Y, ζ₀] (by
      simp [hW, hΦK, hR, hA, hY, trans hW hζ₀])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFP⟩ := exists_selector_of_definable hΦK hΦK hP fun y hy ↦ by
    let Q := ZFSet.sep (fun η ↦ (∃ v ∈ Φ, Tr Y η y v) ∨ ¬ Meet W R η ζ₀) W
    have hQ : Q ∈ K := sep_mem_of_definable ((((PureDelta0.bex.{u} 1 (delta0_tr 4 1 3 0)).or
      (delta0_meet 4 5 0 6).not).toDefinable1 (M := K) [Φ, y, Y, W, R, ζ₀] (by
        simp [hΦK, trans hΦK hy, hY, hW, hR, trans hW hζ₀])).of_iff fun _ _ ↦ Iff.rfl) hW
    obtain ⟨u, hu, huQ, β, hβ, h⟩ := hT Q hQ ZFSet.sep_subset (fun ζ hζ ↦ by
      by_cases hc : Meet W R ζ ζ₀
      · obtain ⟨c, hc, h₁, h₂⟩ := hc
        obtain ⟨η, hη, hηc, hv⟩ := hd y hy c hc h₂
        obtain ⟨θ, hθ, hθη, -⟩ := hd y hy η hη (htr _ _ _ hηc h₂)
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, .inl hv⟩, θ, hθ, htr _ _ _ hθη (htr _ _ _ hηc h₁), hθη⟩
      · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hc⟩, ζ, hζ, hrefl ζ hζ, hrefl ζ hζ⟩) y hy
    have hv (η : ZFSet.{u}) (hη : η ∈ u) (hm : Meet W R η ζ₀) : ∃ v ∈ Φ, Tr Y η y v :=
      (ZFSet.mem_sep.mp (huQ hη)).2.resolve_right fun h ↦ h hm
    choose! f hfΦ hfY using hv
    have hu' : {η | η ∈ u ∧ Meet W R η ζ₀}.Finite := ((hΦ u).mp hu).2.subset fun η h ↦ h.1
    obtain ⟨w, hw, hwS⟩ := hΦ.exists_eq (S := insert β
      (⋃ η ∈ {η | η ∈ u ∧ Meet W R η ζ₀}, {x | x ∈ f η})) ((Set.Finite.biUnion hu' fun η h ↦
        ((hΦ _).mp (hfΦ η h.1 h.2)).2).insert β) fun x hx ↦ by
      rcases hx with rfl | hx
      · exact hβ
      · obtain ⟨η, h, hx⟩ := Set.mem_iUnion₂.mp hx
        exact ((hΦ _).mp (hfΦ η h.1 h.2)).1 hx
    refine ⟨w, hw, u, hu, β, (hwS β).mpr (.inl rfl), hβ, fun η hη hm ↦ ⟨f η, hfΦ η hη hm,
      fun x hx ↦ (hwS x).mpr (.inr (Set.mem_iUnion₂.mpr ⟨η, ⟨hη, hm⟩, hx⟩)), hfY η hη hm⟩, h⟩
  refine ⟨F, hF, hFf, fun δ hδ t ht hc ζ hζ hle ↦ ?_⟩
  obtain ⟨a, ha, haA⟩ := hAf ζ hζ
  refine (hc.and_mem ht (S := {x | x ∈ a ∧ x ∈ δ}) (((hΦ a).mp ha).2.subset fun x h ↦ h.1)
    fun x h ↦ h.2).mono ?_
  rintro y hy z - ⟨⟨w, hw, hwF, hwz⟩, hzδ, hS⟩
  obtain ⟨u, hu, β, hβw, hβ, huv, h⟩ := hFP y hy
  rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hwF] at hβw huv
  have hβδ := hzδ (hwz hβw)
  obtain ⟨η, hη, c, hcW, hcζ, hcη⟩ := h ζ hζ fun x hx hxA hxβ ↦ hS x ⟨haA x hx hxA, by
    rcases hxβ with h | rfl
    exacts [(hWo.mem hδ).isTransitive.mem_trans h hβδ, hβδ]⟩
  obtain ⟨v, hv, hvw, hvY⟩ := huv η hη ⟨c, hcW, hcη, htr _ _ _ hcζ hle⟩
  exact ⟨c, hcW, hcζ, v, hv, hYm _ _ _ _ hcη hvY, fun x hx ↦ hwz (hvw hx)⟩

end TopologyByExample.Forcing.Runs
