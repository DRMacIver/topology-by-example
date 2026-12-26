/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.FairGround
import TopologyByExample.Forcing.AlphaModels.FairIteration
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import all TopologyByExample.Forcing.AlphaModels.FairModel

/-!
# Countably many tests for a relation between stems and measures

Let `A` be a relation between stems and finite measures in a model of the continuum hypothesis.
Then countably many sets of measures in the model suffice to test whether a given set `x` of natural
numbers has almost half of the mass of some measure in `A` which each assignment allows
(`exists_tests`). Indeed otherwise there is a sequence of sets `x` for which the test fails, and
which hit the first sets in an enumeration of the sets of measures. This sequence is fair, and this
contradicts `Fair.exists_index`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet

/-- The set `x` hits `T` with each error, if `T` has members on all final segments. -/
@[expose] def Hits (T x : Set ℕ) : Prop :=
  Met T → ∀ b : ℕ, ∃ f : Code, encode f ∈ T ∧ Lin zeroCode zeroCode f (b + 1) x

private theorem par_hits : PAr.{u} fun G U (_ : ℕ) ↦ Hits U G := by
  have h1 : PAr.{u} fun _ U (_ : ℕ) ↦ Met U := by
    refine PAr.all (P := fun _ U (_ : ℕ) m ↦ ∃ f : Code, IsCode m f ∧ encode f ∈ U)
      (PAr.ex (P := fun _ U (p : ℕ × ℕ) f ↦ IsCode p.2 f ∧ encode f ∈ U) (PAr.and ?_ (by parith)))
    exact par_isCode.comp (f := fun p : (ℕ × ℕ) × Code ↦ (p.1.2, p.2)) (by parith)
  refine h1.imp (PAr.all (P := fun G U (_ : ℕ) (b : ℕ) ↦ ∃ f : Code, encode f ∈ U ∧
    Lin zeroCode zeroCode f (b + 1) G) (PAr.ex (P := fun G U (p : ℕ × ℕ) (f : Code) ↦
      encode f ∈ U ∧ Lin zeroCode zeroCode f (p.2 + 1) G) (PAr.and (by parith) ?_)))
  exact par_lin.{u}.comp (f := fun p : (ℕ × ℕ) × Code ↦ ((zeroCode, zeroCode, p.2), p.1.2 + 1))
    (by parith)

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- No assignment avoids the relation `A` at the stem `s`. -/
@[expose] def Dense (N : Set ZFSet.{u}) (A : Set ℕ) (s : List Str) : Prop :=
  ∀ m, ∀ φ ∈ reals N, Small φ → ∃ p : List Str × Code,
    Reach (Av φ) s p.1 ∧ IsCode m p.2 ∧ encode p ∈ A

/-- Each assignment allows a measure in `A` which gives `x` almost half of its mass. -/
@[expose] def Wins (N : Set ZFSet.{u}) (A : Set ℕ) (b : ℕ) (x : Set ℕ) (s : List Str) : Prop :=
  ∀ φ ∈ reals N, Small φ → ∃ p : List Str × Code,
    Reach (Av φ) s p.1 ∧ encode p ∈ A ∧ Lin zeroCode zeroCode p.2 (b + 1) x

private theorem par_reach' : PAr.{u} fun G U (p : List Str × List Str × Code) ↦
    Reach (Av G) p.1 p.2.1 ∧ encode p.2 ∈ U := by
  have h1 : PAr.{u} fun G _ (p : List Str × List Str × Code) ↦ ∀ x : List Str × Str,
      p.1 <+: x.1 → x.1 ++ [x.2] <+: p.2.1 → ¬ x.2 ∈ Av G x.1 :=
    PAr.all (P := fun G _ (p : List Str × List Str × Code) (x : List Str × Str) ↦
      p.1 <+: x.1 → x.1 ++ [x.2] <+: p.2.1 → ¬ x.2 ∈ Av G x.1)
      (PAr.imp (PAr.listPrefix (by parith) (by parith)) (PAr.imp
        (PAr.listPrefix (by parith) (by parith)) (PAr.not (par_av_left (by parith) (by parith)))))
  refine (PAr.and (PAr.and (PAr.listPrefix (f := fun p : List Str × List Str × Code ↦ p.1)
    (g := fun p ↦ p.2.1) (by parith) (by parith)) h1) (PAr.mem_right
      (f := fun p : List Str × List Str × Code ↦ encode p.2) (by parith))).of_iff fun G U p ↦ ?_
  simp only [Reach, Prod.forall]

/-- The sets for which the relation fails form a definable class. -/
private theorem exists_bad {A : Set ℕ} (hA : A ∈ reals N) (b : ℕ) :
    ∃ P : ZFSet.{u} → Prop, Definable1 N P ∧
      ∀ x, P (natSet x) ↔ ∃ s, Dense N A s ∧ ¬ Wins N A b x s := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hpw := powersetIn_mem hw
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hA' : natSet A ∈ N := hA
  have h0 : (zfNat.{u} 0) ∈ N := TransitiveModel.trans hw (zfNat_mem_omega 0)
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  obtain ⟨D₀, hD₀, hi₀⟩ := exists_definable par_small'.{u}
  obtain ⟨D₁, hD₁, hi₁⟩ := exists_definable par_reach'.{u}
  obtain ⟨D₂, hD₂, hi₂⟩ := exists_definable (par_lin.{u}.comp
    (f := fun p : List Str × Code ↦ ((zeroCode, zeroCode, p.2), b + 1)) (by parith))
  obtain ⟨D₃, hD₃, hi₃⟩ := exists_definable (par_isCode.{u}.comp
    (f := fun p : ℕ × List Str × Code ↦ (p.1, p.2.2)) (by parith))
  have hD₀ := hD₀ N
  have hD₁ := hD₁ N
  have hD₂ := hD₂ N
  have hD₃ := hD₃ N
  let C : Set ℕ := {n | ∃ s : List Str, n = encode s}
  have hC : C ∈ reals N := by
    have : Ar (reals N) fun n : ℕ ↦ ∃ s : List Str, n = encode s := by arith h𝒩
    simpa [Ar, C] using this
  have hC' : natSet C ∈ N := hC
  let C₂ : Set ℕ := {n | ∃ p : List Str × Code, n = encode p}
  have hC₂ : C₂ ∈ reals N := by
    have : Ar (reals N) fun n : ℕ ↦ ∃ p : List Str × Code, n = encode p := by arith h𝒩
    simpa [Ar, C₂] using this
  have hC₂' : natSet C₂ ∈ N := hC₂
  have hs (G : Set ℕ) : D₀ (zfNat 0) (natSet G) (natSet G) ↔ Small G :=
    (hi₀ _ _ _).trans (by simp)
  have h1 (s : List Str) (p : List Str × Code) (G : Set ℕ) :
      D₁ (zfNat (Nat.pair (encode s) (encode p))) (natSet G) (natSet A) ↔
        Reach (Av G) s p.1 ∧ encode p ∈ A := by
    have hd : decode (Nat.pair (encode s) (encode p)) = some (s, p) := encodek (s, p)
    exact (hi₁ _ _ _).trans ⟨fun ⟨a, ha, h⟩ ↦ by
      obtain rfl := Option.some_injective _ (hd.symm.trans ha); exact h, fun h ↦ ⟨_, hd, h⟩⟩
  have h2 (p : List Str × Code) (G : Set ℕ) : D₂ (zfNat (encode p)) (natSet G) (natSet G) ↔
      Lin zeroCode zeroCode p.2 (b + 1) G :=
    (hi₂ _ _ _).trans ⟨fun ⟨a, ha, h⟩ ↦ by
      obtain rfl := Option.some_injective _ ((encodek p).symm.trans ha); exact h,
      fun h ↦ ⟨_, encodek p, h⟩⟩
  have h3 (m : ℕ) (p : List Str × Code) : D₃ (zfNat (Nat.pair m (encode p))) (natSet A)
      (natSet A) ↔ IsCode m p.2 := by
    have hd : decode (Nat.pair m (encode p)) = some (m, p) := encodek (m, p)
    exact (hi₃ _ _ _).trans ⟨fun ⟨a, ha, h⟩ ↦ by
      obtain rfl := Option.some_injective _ (hd.symm.trans ha); exact h, fun h ↦ ⟨_, hd, h⟩⟩
  refine ⟨fun x ↦ ∃ s ∈ natSet C, (∀ m ∈ ZFSet.omega.{u}, ∀ φ ∈ powersetIn N ZFSet.omega.{u},
      D₀ (zfNat 0) φ φ → ∃ j ∈ natSet C₂, ∃ c ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair s j) c ∈ π ∧ ZFSet.pair (ZFSet.pair m j) d ∈ π ∧
          D₁ c φ (natSet A) ∧ D₃ d (natSet A) (natSet A)) ∧
    ∃ φ ∈ powersetIn N ZFSet.omega.{u}, D₀ (zfNat 0) φ φ ∧ ∀ j ∈ natSet C₂,
      ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair s j) c ∈ π → D₁ c φ (natSet A) →
        ¬ D₂ j x x, by zfdef [hD₀, hD₁, hD₂, hD₃], fun x ↦ ?_⟩
  constructor
  · rintro ⟨s, hsC, hd, φ, hφ, hφs, hno⟩
    obtain ⟨-, _, ⟨s, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp hsC
    refine ⟨s, fun m ψ hψ hψs ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨j, hj, c, hc, d, hd', hp, hp', h4, h5⟩ :=
        hd _ (zfNat_mem_omega m) _ (natSet_mem_pow hψ) ((hs ψ).mpr hψs)
      obtain ⟨-, _, ⟨p, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp hj
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd'
      obtain rfl := (hpi _ _ _).mp hp
      obtain rfl := (hpi _ _ _).mp hp'
      obtain ⟨h4, h6⟩ := (h1 _ _ _).mp h4
      exact ⟨p, h4, (h3 _ _).mp h5, h6⟩
    · obtain ⟨φ, hφ', rfl⟩ := mem_pow hφ
      obtain ⟨p, hr, hpA, hl⟩ := h φ hφ' ((hs φ).mp hφs)
      exact hno _ (zfNat_mem_natSet.mpr ⟨p, rfl⟩) _ (zfNat_mem_omega _) ((hpi _ _ _).mpr rfl)
        ((h1 _ _ _).mpr ⟨hr, hpA⟩) ((h2 _ _).mpr hl)
  · rintro ⟨s, hd, hno⟩
    unfold Wins at hno
    push Not at hno
    obtain ⟨φ, hφ, hφs, hno⟩ := hno
    refine ⟨_, zfNat_mem_natSet.mpr ⟨s, rfl⟩, fun m hm ψ hψ hψs ↦ ?_, _, natSet_mem_pow hφ,
      (hs φ).mpr hφs, fun j hj c hc hp h4 h5 ↦ ?_⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨ψ, hψ', rfl⟩ := mem_pow hψ
      obtain ⟨p, hr, hp, hpA⟩ := hd m ψ hψ' ((hs ψ).mp hψs)
      exact ⟨_, zfNat_mem_natSet.mpr ⟨p, rfl⟩, _, zfNat_mem_omega _, _, zfNat_mem_omega _,
        (hpi _ _ _).mpr rfl, (hpi _ _ _).mpr rfl, (h1 _ _ _).mpr ⟨hr, hpA⟩, (h3 _ _).mpr hp⟩
    · obtain ⟨-, _, ⟨p, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp hj
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain rfl := (hpi _ _ _).mp hp
      obtain ⟨h4, h6⟩ := (h1 _ _ _).mp h4
      exact hno p h4 h6 ((h2 _ _).mp h5)

/-- **Countably many tests.** Under the continuum hypothesis, for each relation `A` in the model
there are countably many sets of measures such that each set `x` in the model which hits all of them
has almost half of the mass of some measure in `A` allowed by a given assignment. -/
theorem exists_tests (hCH : CHIn N) {A : Set ℕ} (hA : A ∈ reals N) (b : ℕ) : ∃ J ∈ reals N,
    ∀ x ∈ reals N, (∀ n, Hits {j | Nat.pair n j ∈ J} x) → ∀ s, Dense N A s → Wins N A b x s := by
  by_contra! hno
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hQ := powersetIn_mem hw
  have hzero : (zfNat.{u} 0) ∈ N := TransitiveModel.trans hw (zfNat_mem_omega 0)
  have h0 : (∅ : ZFSet.{u}) ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn hw).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hQ h1 h0 hCH
  obtain ⟨D, hD, hDm⟩ := exists_graph h1 hw hg hgf
  obtain ⟨B, hB, hBi⟩ := exists_definable par_hits.{u}
  have hB := hB N
  have hBi (G U : Set ℕ) : B (zfNat 0) (natSet G) (natSet U) ↔ Hits U G :=
    (hBi _ _ _).trans (by simp)
  obtain ⟨P, hP, hPi⟩ := exists_bad hA b
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  have hrow {i : ZFSet.{u}} {x : ZFSet.{u}} (hx : x ∈ powersetIn N ZFSet.omega.{u})
      (h : ∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ZFSet.pair i j ∈ D) : x = natSet (row D i) := by
    obtain ⟨G, -, rfl⟩ := mem_pow hx
    rw [row_spec.mp h]
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun η a ↦ P a ∧
      ∀ i ∈ η, ∃ x ∈ powersetIn N ZFSet.omega.{u},
        (∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ZFSet.pair i j ∈ D) ∧ B (zfNat 0) a x) h1 hQ
          (by zfdef [hB, hP]) fun η hη ↦ by
    obtain ⟨e, he, hei⟩ := isCountableIn_of_mem_aleph1In hη
    have hηN := TransitiveModel.trans h1 hη
    let S : Set ℕ := {c | ∃ n j, c = Nat.pair n j ∧ ∃ i ∈ η, ZFSet.pair i (zfNat n) ∈ e ∧
      ZFSet.pair i (zfNat j) ∈ D}
    have hS : S ∈ reals N := by
      refine mem_reals (P := fun c ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair n j) c ∈ π ∧ ∃ i ∈ η, ZFSet.pair i n ∈ e ∧ ZFSet.pair i j ∈ D)
        (by zfdef) fun c ↦ ?_
      constructor
      · rintro ⟨n, hn, j, hj, hp, h⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        exact ⟨n, j, (hpi _ _ _).mp hp, h⟩
      · rintro ⟨n, j, hc, h⟩
        exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega j, (hpi _ _ _).mpr hc, h⟩
    obtain ⟨a, ha, hab, s, hs, hns⟩ := hno S hS
    refine ⟨natSet a, natSet_mem_pow ha, (hPi a).mpr ⟨s, hs, hns⟩, fun i hi ↦ ?_⟩
    have hiN := TransitiveModel.trans hηN hi
    refine ⟨_, natSet_mem_pow (row_mem hD hiN), row_spec.mpr rfl, (hBi _ _).mpr ?_⟩
    obtain ⟨n, hn, -⟩ := hei.1.2 i hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2
    have : {j | Nat.pair n j ∈ S} = row D i := by
      ext j
      constructor
      · rintro ⟨n', j', he', i', hi', h2, h3⟩
        obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he'
        obtain rfl := hei.2 _ hi' _ hi _ (zfNat_mem_omega n) h2 hn
        exact h3
      · exact fun h ↦ ⟨n, j, rfl, i, hi, hn, h⟩
    exact this ▸ hab n
  obtain ⟨X, hX, hXm⟩ := exists_graph h1 hw hf hff
  have hXr (η : ZFSet.{u}) (hη : η ∈ aleph1In N) : apply f η = natSet (row X η) := by
    obtain ⟨a, -, ha⟩ := mem_pow (apply_mem_codomain hff hη)
    rw [ha]
    congr 1
    ext n
    refine Iff.trans ?_ (hXm _ _).symm
    rw [ha, and_iff_right hη, and_iff_right (zfNat_mem_omega n), zfNat_mem_natSet]
  have hfair : Fair N X (aleph1In N) := by
    intro b' T hT hm
    obtain ⟨ξ, hξ, hξT⟩ := hgs _ (natSet_mem_pow hT)
    have hgT := apply_eq_of_mem (isFunction_of_isFunc hgf) hξT
    have hr : row D ξ = T := by
      ext n
      refine (hDm _ _).trans ?_
      rw [hgT, and_iff_right hξ, and_iff_right (zfNat_mem_omega n), zfNat_mem_natSet]
    refine ⟨ξ, hξ, fun η hη hlt ↦ ?_⟩
    obtain ⟨x, hx, hxr, hxB⟩ := (hfs η hη).2 ξ hlt
    obtain rfl := hrow hx hxr
    rw [hXr η hη, hBi, hr] at hxB
    exact hxB hm b'
  obtain ⟨ξ, hξ, h⟩ := hfair.exists_index hX hA b
  have hη : insert ξ ξ ∈ aleph1In N := IndependentSplitting.succ_mem_aleph1 hξ
  obtain ⟨s, hs, hns⟩ := (hPi _).mp (hXr _ hη ▸ (hfs _ hη).1)
  exact hns fun φ hφ hφs ↦ h s hs _ hη (ZFSet.mem_insert _ _) φ hφ hφs

end TopologyByExample.Forcing.SummableLaver
