/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Slaloms
public import TopologyByExample.Forcing.IndependentSplitting.Uniform
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# The ultrafilter

Assume the continuum hypothesis in a transitive model `N`, and let `U` be a set of reals with the
section property and with localization for the tests of the model. We construct an ultrafilter `K`
in the model with the following properties.

* It contains the sets of a given family with parameters from `U` which is given by a test and has
  the finite intersection property. In particular it captures the elements of `U` at a given speed.
* The limits along `K` of the sets given by a test are again given by a test.
* For every bounded array which is given by a test there is one narrow slalom such that, for all
  parameters, almost all rows agree at each place with the limit or belong there to the slalom.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels RandomGuess PartitionForcing
  CreatureQSet Encodable IndependentSplitting

open PartitionTight hiding mark

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] {U K : ZFSet.{u}}

/-- The limits along `K` of the sets given by a test are given by a test. -/
@[expose] def HasLimits (N : Set ZFSet.{u}) [TransitiveModel N] (U K : ZFSet.{u}) : Prop :=
  ∀ R ∈ Tests N U, (fun l n ↦ natSet {k | R l (Nat.pair n k)} ∈ K) ∈ Tests N U

/-- For each bounded array which is given by a test there is one slalom of `V` such that, for all
parameters, almost all rows agree at each place with the limit or belong there to the slalom. The
number `k` is the number of the row, `j` is the place, and `e` is the value. -/
@[expose] def HasLists (V N : Set ZFSet.{u}) [TransitiveModel N] (U K : ZFSet.{u}) : Prop :=
  ∀ r a, a ≠ 0 → ∀ R ∈ Tests N U, (∀ l j k, ∃! e, R l (Nat.pair (Nat.pair j e) k)) →
    (∀ l j e k, R l (Nat.pair (Nat.pair j e) k) → e < tower r (mark j)) →
      ∃ S, Slim V ZFSet.omega (width a) S ∧ ∀ l, natSet {k | ∀ j e,
        R l (Nat.pair (Nat.pair j e) k) → natSet {k' | R l (Nat.pair (Nat.pair j e) k')} ∈ K ∨
          ZFSet.pair (zfNat j) (zfNat e) ∈ S} ∈ K

/-- For fixed parameters a test gives a set of natural numbers of the model. -/
theorem real_of_bor (hU : IsSpace N U) {R : List (Pt U) → ℕ → Prop} (hR : Bor (Tests N U) R)
    (l : List (Pt U)) : {k | R l k} ∈ reals N := by
  obtain ⟨B, hB, h⟩ := hR
  have hY := hU.tspace.mem
  have hBN := trans (borelIn_mem hY) hB
  have hz : natSet (code l 0) ∈ N := hU.code_real l 0
  obtain ⟨J, hJ, hJ'⟩ := exists_change hU (f := fun p ↦ p.2) .snd
  refine mem_reals (P := fun k ↦ ∃ w ∈ B, J (natSet (code l 0)) w k) (by zfdef [hJ]) fun k ↦ ?_
  have h' : natSet (code l k) ∈ B ↔ R l k := by simpa using h l k
  rw [Set.mem_ofPred_eq, ← h']
  refine ⟨?_, fun h ↦ ⟨_, h, (hJ' _ _ _ _ _).mpr ⟨rfl, rfl⟩⟩⟩
  rintro ⟨w, hw, hJw⟩
  obtain ⟨-, l', n', rfl⟩ := ZFSet.mem_sep.mp ((mem_of_mem_borelIn hY hB).2 hw)
  obtain ⟨rfl, rfl⟩ := (hJ' _ _ _ _ _).mp hJw
  exact hw

/-- A set of natural numbers of the model is a test without parameters. -/
theorem bor_real (hU : IsSpace N U) {X : Set ℕ} (hX : X ∈ reals N) :
    Bor (Tests N U) fun (_ : List (Pt U)) (k : ℕ) ↦ k ∈ X := by
  have h₁ := Bo.ar hU.tspace (ar_mem hX)
  have hT := hU.tspace
  have h := mem_tests_of_bo (R := fun _ n ↦ n ∈ X) hU (Q := fun z (_ : ℕ) ↦ ∃ k n,
    Nat.pair 0 (Nat.pair k n) ∈ z ∧ n ∈ X) (by borel hT [Primrec₂.natPair, h₁]) 0
      fun l n ↦ by simp [Nat.pair_eq_pair]
  simpa [Bor] using h

private theorem bor_pair {X : Type*} [LinearOrder X] {𝓑 : Set (List X → ℕ → Prop)}
    {𝓓 : Set (ℕ → X)} (h𝓑 : TestClass 𝓑 𝓓) {R : List X → ℕ → Prop} (hR : Bor 𝓑 R) :
    Bor 𝓑 fun l (p : ℕ × ℕ) ↦ R l (Nat.pair p.1 p.2) := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  exact Bor.comp h𝓑 hd hR Tm.self (Nm.data (Primrec₂.natPair.comp .fst .snd))

private theorem bor_row {X : Type*} [LinearOrder X] {𝓑 : Set (List X → ℕ → Prop)}
    {𝓓 : Set (ℕ → X)} (h𝓑 : TestClass 𝓑 𝓓) {R : List X → ℕ → Prop} (hR : Bor 𝓑 R) (n : ℕ) :
    Bor 𝓑 fun l (k : ℕ) ↦ R l (Nat.pair n k) := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  exact Bor.comp h𝓑 hd hR Tm.self (Nm.data (Primrec₂.natPair.comp (.const n) .id))

private theorem bor_rows {X : Type*} [LinearOrder X] {𝓑 : Set (List X → ℕ → Prop)}
    {𝓓 : Set (ℕ → X)} (h𝓑 : TestClass 𝓑 𝓓) {R L : List X → ℕ → Prop} {W : List X → ℕ × ℕ → Prop}
    (hR : Bor 𝓑 R) (hL : Bor 𝓑 L) (hW : Bor 𝓑 W) : Bor 𝓑 fun l (k : ℕ) ↦
      ∀ j e, R l (Nat.pair (Nat.pair j e) k) → L l (Nat.pair j e) ∨ W [] (j, e) := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  have hpair : Primrec₂ Nat.pair := Primrec₂.natPair
  tests h𝓑 hd [hR, hL, hW, hpair]

private theorem real_rows (hU : IsSpace N U) (hs : SectionProperty N U)
    {R : List (Pt U) → ℕ → Prop} {S : ZFSet.{u}} (hR : Bor (Tests N U) R)
    (hK : Bor (Tests N U) fun l (n : ℕ) ↦ natSet {k | R l (Nat.pair n k)} ∈ K)
    (hS : Bor (Tests N U) fun _ (p : ℕ × ℕ) ↦ ZFSet.pair (zfNat p.1) (zfNat p.2) ∈ S)
    (l : List (Pt U)) : {k | ∀ j e, R l (Nat.pair (Nat.pair j e) k) →
      natSet {k' | R l (Nat.pair (Nat.pair j e) k')} ∈ K ∨
        ZFSet.pair (zfNat j) (zfNat e) ∈ S} ∈ reals N :=
  real_of_bor hU (bor_rows (testClass hU hs) hR hK hS) l

/-- **The ultrafilter.** Any family of requests which is given by a test, has the finite
intersection property and contains a subset of each cofinite set can be met. -/
theorem exists_ultrafilter_of_requests (hVN : V ⊆ N) (hCH : CHIn N) (hU : IsSpace N U)
    (hs : SectionProperty N U)
    (hloc : ∀ r a, a ≠ 0 → Localizes V N U (fun _ j ↦ tower r (mark j)) (width a))
    {β : Type} [Primcodable β] {R₀ : List (Pt U) → β × ℕ → Prop} (hR₀ : Bor (Tests N U) R₀)
    (hc : Cons R₀) (hcof : ∀ c, ∃ l b, ∀ k, R₀ l (b, k) → c ≤ k) :
    ∃ K, IsUltrafilterIn N K ∧ (∀ l b, natSet {k | R₀ l (b, k)} ∈ K) ∧ HasLimits N U K ∧
      HasLists V N U K := by
  have h𝓑 := testClass hU hs
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  have hid : Primrec fun a : ℕ ↦ a := .id
  have hY := hU.tspace.mem
  have hBN := borelIn_mem (N := N) hY
  have hω := omega_mem (M := N)
  have hO := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨R₁, hR₁, hD₁, he₁⟩ := exists_dir h𝓑 hR₀ hc
  obtain ⟨T, hT, hT'⟩ := exists_slims (V := V) (c := fun i j ↦ width (i.unpair.2 + 1) j)
    (primrec_width₂.comp (Primrec.succ.comp (Primrec.snd.comp (Primrec.unpair.comp .fst))) .snd)
  obtain ⟨g, hg, hgf, hgD, hext, hdec, hlst⟩ := exists_systems hCH hU hs hR₁ hD₁ primrec_bnd
    primrec_cnt cnt_mono cnt_unbounded (hVN hT) (loc_of_localizes hVN hU hloc hT')
  obtain ⟨I, hI, hI'⟩ := exists_in hU
  have hgB {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : apply g α ∈ borelIn N (tspace U) :=
    apply_mem_codomain hgf hα
  have hgr {α : ZFSet.{u}} (hα : α ∈ aleph1In N) := bor_rel (hgB hα)
  have hIg {α : ZFSet.{u}} (hα : α ∈ aleph1In N) := hI' _ (mem_of_mem_borelIn hY (hgB hα)).2
  have hcommon {α β : ZFSet.{u}} (hα : α ∈ aleph1In N) (hβ : β ∈ aleph1In N) :
      ∃ γ ∈ aleph1In N, Ext (rel U (apply g γ)) (rel U (apply g α)) ∧
        Ext (rel U (apply g γ)) (rel U (apply g β)) := by
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | h | h
    · exact ⟨β, hβ, hext β hβ α h, .refl _⟩
    · exact ⟨α, hα, .refl _, h ▸ .refl _⟩
    · exact ⟨α, hα, .refl _, hext α hα β h⟩
  let K := ZFSet.sep (fun A ↦ ∃ α ∈ aleph1In N, ∃ B ∈ borelIn N (tspace U), ∃ z ∈ tspace U,
    ZFSet.pair α B ∈ g ∧ ∀ k ∈ ZFSet.omega.{u}, I B z k → k ∈ A) (powersetIn N ZFSet.omega)
  have hKN : K ∈ N := sep_mem_of_definable (by zfdef [hI]) (powersetIn_mem hω)
  have hK (X : Set ℕ) : natSet X ∈ K ↔ X ∈ reals N ∧ ∃ α ∈ aleph1In N, ∃ l n, ∀ k,
      rel U (apply g α) l (n, k) → k ∈ X := by
    rw [ZFSet.mem_sep, mem_powersetIn hω, and_iff_left (natSet_subset X)]
    refine and_congr_right fun _ ↦ exists_congr fun α ↦ and_congr_right fun hα ↦ ?_
    simp only [exists_tspace, forall_omega, zfNat_mem_natSet]
    constructor
    · rintro ⟨B, -, l, n, hαB, h⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hαB] at h
      exact ⟨l, n, fun k hk ↦ h k ((hIg hα l n k).mpr hk)⟩
    · rintro ⟨l, n, h⟩
      exact ⟨_, hgB hα, l, n, pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ hα), fun k hk ↦ h k ((hIg hα l n k).mp hk)⟩
  have hKω {A : ZFSet.{u}} (hA : A ∈ K) : A ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (ZFSet.sep_subset hA)).2
  have hmeet {X X' : Set ℕ} (hX : natSet X ∈ K) (hX' : natSet X' ∈ K) :
      ∃ α ∈ aleph1In N, ∃ l n, ∀ k, rel U (apply g α) l (n, k) → k ∈ X ∧ k ∈ X' := by
    obtain ⟨-, α, hα, l, n, h⟩ := (hK X).mp hX
    obtain ⟨-, β, hβ, l', n', h'⟩ := (hK X').mp hX'
    obtain ⟨γ, hγ, e, e'⟩ := hcommon hα hβ
    obtain ⟨l₁, n₁, h₁⟩ := e l n
    obtain ⟨l₂, n₂, h₂⟩ := e' l' n'
    obtain ⟨l₃, n₃, h₃⟩ := (hgD γ hγ).1.2 l₁ n₁ l₂ n₂
    exact ⟨γ, hγ, l₃, n₃, fun k hk ↦ ⟨h k (h₁ k (h₃ k hk).1), h' k (h₂ k (h₃ k hk).2)⟩⟩
  have h0a : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  -- the requests
  have hreq (l b) : natSet {k | R₀ l (b, k)} ∈ K := by
    refine (hK _).mpr ⟨real_of_bor hU (R := fun l k ↦ R₀ l (b, k)) (by tests h𝓑 hd [hR₀, hid]) l,
      ∅, h0a, ?_⟩
    obtain ⟨l', n', h⟩ := he₁ l b
    obtain ⟨l'', n'', h'⟩ := (hgD _ h0a).2 l' n'
    exact ⟨l'', n'', fun k hk ↦ h k (h' k hk)⟩
  -- the limits of a test are the forced sets of one system
  have hlim {A : List (Pt U) → ℕ × ℕ → Prop} (hA : Bor (Tests N U) A) : ∃ α ∈ aleph1In N,
      Dec (rel U (apply g α)) A ∧ ∀ l n, natSet {k | A l (n, k)} ∈ K ↔
        Frc (rel U (apply g α)) A l n := by
    have hreal (l n) := real_of_bor hU (R := fun l k ↦ A l (n, k)) (by tests h𝓑 hd [hA, hid]) l
    obtain ⟨B, hB, rfl⟩ := exists_rel hA
    obtain ⟨α, hα, h⟩ := hdec B hB
    refine ⟨α, hα, h, fun l n ↦ ⟨fun hX ↦ (h l n).resolve_right fun h' ↦ ?_, fun h' ↦
      (hK _).mpr ⟨hreal l n, α, hα, h'⟩⟩⟩
    obtain ⟨-, β, hβ, l', n', hX⟩ := (hK _).mp hX
    obtain ⟨γ, hγ, e, e'⟩ := hcommon hα hβ
    obtain ⟨k, hk, hk'⟩ := (hgD γ hγ).1.common (h'.ext e) (e' l' n')
    exact hk (hX k hk')
  have htest {R : List (Pt U) → ℕ → Prop} (hR : R ∈ Tests N U) : Bor (Tests N U) R := by
    simpa [Bor] using hR
  have hlimits {R : List (Pt U) → ℕ → Prop} (hR : R ∈ Tests N U) :
      Bor (Tests N U) fun l (n : ℕ) ↦ natSet {k | R l (Nat.pair n k)} ∈ K := by
    have hR' := htest hR
    have hA : Bor (Tests N U) fun l (p : ℕ × ℕ) ↦ R l (Nat.pair p.1 p.2) :=
      bor_pair h𝓑 hR'
    obtain ⟨α, hα, -, h⟩ := hlim hA
    exact (bor_frc h𝓑 (hgr hα) hA).of_iff fun l n ↦ (h l n).symm
  refine ⟨K, ⟨hKN, fun A hA c hc ↦ ?_, fun A hA B hB ↦ ?_, fun A hA B hBN hBω hAB ↦ ?_,
    fun A hAN hAω ↦ ?_⟩, hreq, fun R hR ↦ by simpa [Bor] using hlimits hR,
    fun r a ha R hR hRu hRb ↦ ?_⟩
  · obtain ⟨X, rfl⟩ := exists_natSet (hKω hA)
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨l, b, h⟩ := hcof (c + 1)
    obtain ⟨α, hα, l', n', h'⟩ := hmeet hA (hreq l b)
    obtain ⟨k, hk⟩ := (hgD α hα).1.1 l' n'
    exact ⟨_, zfNat_mem_omega k, zfNat_mem_iff.mpr (h k (h' k hk).2),
      zfNat_mem_natSet.mpr (h' k hk).1⟩
  · obtain ⟨X, rfl⟩ := exists_natSet (hKω hA)
    obtain ⟨X', rfl⟩ := exists_natSet (hKω hB)
    have he : natSet.{u} X ∩ natSet X' = natSet (X ∩ X') := by
      refine ZFSet.ext fun z ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset X (ZFSet.mem_inter.mp h).1)
        simpa using h
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset _ h)
        simpa using h
    rw [he]
    exact (hK _).mpr ⟨show natSet (X ∩ X') ∈ N from
      he ▸ inter_mem (trans hKN hA) (trans hKN hB), hmeet hA hB⟩
  · obtain ⟨X, rfl⟩ := exists_natSet (hKω hA)
    obtain ⟨X', rfl⟩ := exists_natSet hBω
    obtain ⟨-, α, hα, l, n, h⟩ := (hK X).mp hA
    exact (hK X').mpr ⟨hBN, α, hα, l, n, fun k hk ↦
      zfNat_mem_natSet.mp (hAB (zfNat_mem_natSet.mpr (h k hk)))⟩
  · obtain ⟨X, rfl⟩ := exists_natSet hAω
    have hX := bor_real hU (X := X) hAN
    obtain ⟨α, hα, h, h'⟩ := hlim (A := fun _ p ↦ p.2 ∈ X) (Bor.comp h𝓑 hd hX Tm.self (Nm.data
      .snd))
    rcases h [] 0 with h | h
    · exact .inl ((h' [] 0).mpr h)
    · have he : ZFSet.omega.{u} \ natSet X = natSet Xᶜ := by
        refine ZFSet.ext fun z ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sdiff.mp h).1
          simpa [zfNat_mem_omega] using h
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset _ h)
          simpa [zfNat_mem_omega] using h
      exact .inr (he ▸ (hK _).mpr ⟨show natSet Xᶜ ∈ N from
        he ▸ sdiff_mem hω hAN, α, hα, h⟩)
  -- the lists
  clear hreq hdec hext hgD hcommon hmeet hcof he₁ hc hR₀ hR₁ hD₁ hIg
  have hR' := htest hR
  have hA : Bor (Tests N U) fun l (p : ℕ × ℕ) ↦ R l (Nat.pair p.1 p.2) :=
    bor_pair h𝓑 hR'
  have hlimR := hlimits hR
  obtain ⟨B, hB, hBR⟩ := exists_rel hA
  obtain ⟨α, hα, S, hS, hL⟩ := hlst B hB (Nat.pair r (a - 1)) (by
    rw [hBR]
    refine ⟨hRu, fun l j e k h ↦ (hRb l j e k h).trans_eq ?_⟩
    simp [bnd])
  have hS' : Slim V ZFSet.omega (width a) S := by
    have h := (hT' _ _).mp hS
    simp only [Nat.unpair_pair] at h
    rwa [Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr ha)] at h
  have hSb := bor_const hU (hVN hS'.mem)
  refine ⟨S, hS', fun l ↦ (hK _).mpr ⟨?_, α, hα, ?_⟩⟩
  · exact real_rows hU hs hR' hlimR hSb l
  · obtain ⟨l', n', h⟩ := hL l
    rw [hBR] at h
    refine ⟨l', n', fun k hk j e he ↦ (h k hk j e he).imp_left fun h' ↦ (hK _).mpr
      ⟨real_of_bor hU (bor_row h𝓑 hR' (Nat.pair j e)) l, α, hα, h'⟩⟩

/-! ### Capture -/

/-- The list of strings coded by a natural number. -/
@[expose] def letter (k : ℕ) : List (List Bool) := (decode k).getD []

/-- The set of letters which consist of at least `m` strings and which contain the restriction of
the set `x` to `f n`, where `n` is the number of strings. -/
@[expose] def captureSet (f : ℕ → ℕ) (x : Set ℕ) (m : ℕ) : Set ℕ :=
  {k | m ≤ (letter k).length ∧ ∃ s ∈ letter k, s.length = f (letter k).length ∧
    ∀ i < s.length, s[i]? = some true ↔ i ∈ x}

/-- The requests for capture; the first element of the tuple is the parameter. -/
private def Cap (f : ℕ → ℕ) (l : List (Pt U)) (p : ℕ × ℕ) : Prop :=
  p.1 ≤ (letter p.2).length ∧ (0 < l.length → ∃ q : ℕ × List Bool,
    (letter p.2)[q.1]? = some q.2 ∧ q.2.length = f (letter p.2).length ∧
      ∀ i, i < q.2.length → (q.2[i]? = some true ↔ ∃ x, l[0]? = some x ∧ i ∈ x.val))

private theorem primrec_letter : Primrec letter :=
  Primrec.option_getD.comp Primrec.decode (.const _)

private theorem bor_cap (hU : IsSpace N U) (hs : SectionProperty N U) {D : Set ℕ}
    (hD : D ∈ reals N) {f : ℕ → ℕ} (hf : ∀ n m, Nat.pair n m ∈ D ↔ m = f n) :
    Bor (Tests N U) (Cap (U := U) f) := by
  have h𝓑 := testClass hU hs
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  have hT := hU.tspace
  have hpair : Primrec₂ Nat.pair := Primrec₂.natPair
  have h₁ : Bor (Tests N U) fun l (i : ℕ) ↦ ∃ x, l[0]? = some x ∧ i ∈ x.val := by
    have h := mem_tests_of_bo (R := fun l i ↦ ∃ x, l[0]? = some x ∧ i ∈ x.val) hU
      (Q := fun z (_ : ℕ) ↦ ∃ k n, Nat.pair 0 (Nat.pair k n) ∈ z ∧ Nat.pair 1 n ∈ z)
      (by borel hT [Primrec₂.natPair]) 0 fun l n ↦ by
        have (m : ℕ) : Nat.pair 1 m ∈ code l n ↔ ∃ x, l[0]? = some x ∧ m ∈ x.val :=
          pair_succ_mem_code (i := 0)
        simp [this, Nat.pair_eq_pair]
    simpa [Bor] using h
  obtain ⟨M, hM, hMb⟩ : ∃ M : List (Pt U) → ℕ → Prop, (∀ l i,
      (∃ x, l[0]? = some x ∧ i ∈ x.val) ↔ M l i) ∧ Bor (Tests N U) M :=
    ⟨_, fun _ _ ↦ Iff.rfl, h₁⟩
  obtain ⟨W, hW, hWb⟩ : ∃ W : List (Pt U) → ℕ → Prop, (∀ n m, m = f n ↔ W [] (Nat.pair n m)) ∧
      Bor (Tests N U) W := ⟨_, fun n m ↦ (hf n m).symm, bor_real hU hD⟩
  unfold Cap
  simp only [hM, hW]
  tests h𝓑 hd [hMb, hWb, hpair, primrec_letter, Primrec.list_getElem?, Primrec.option_some]

omit [TransitiveModel N] in
private theorem cons_cap (f : ℕ → ℕ) : Cons (Cap (U := U) f) := by
  classical
  intro s
  let n := (s.map Prod.snd).sum + s.length
  let c (l : List (Pt U)) : List Bool :=
    (List.range (f n)).map fun i ↦ decide (∃ x, l[0]? = some x ∧ i ∈ x.val)
  let A : List (List Bool) := s.map (fun p ↦ c p.1) ++ List.replicate (s.map Prod.snd).sum []
  have hA : A.length = n := by simp [A, n, add_comm]
  have hl : letter (encode A) = A := by simp [letter]
  refine ⟨encode A, fun p hp ↦ ?_⟩
  unfold Cap
  simp only [hl, hA]
  refine ⟨(List.single_le_sum (fun _ _ ↦ Nat.zero_le _) _ (List.mem_map_of_mem hp)).trans
    (Nat.le_add_right _ _), fun _ ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := List.getElem_of_mem (List.mem_append_left
    (List.replicate (s.map Prod.snd).sum []) (List.mem_map_of_mem (f := fun p ↦ c p.1) hp))
  refine ⟨(i, c p.1), List.getElem?_eq_some_iff.mpr ⟨hi, h⟩, by simp [c], fun j hj ↦ ?_⟩
  have hj' : j < f n := by simpa [c] using hj
  simp [c, hj']

/-- **The ultrafilter for capture.** The graph of the speed `f` is coded by a real of the model. The
bounds and the widths are the functions `tower r ∘ mark` and `width a`. -/
theorem exists_ultrafilter (hVN : V ⊆ N) (hCH : CHIn N) (hU : IsSpace N U)
    (hs : SectionProperty N U)
    (hloc : ∀ r a, a ≠ 0 → Localizes V N U (fun _ j ↦ tower r (mark j)) (width a))
    {D : Set ℕ} (hD : D ∈ reals N) {f : ℕ → ℕ} (hf : ∀ n m, Nat.pair n m ∈ D ↔ m = f n) :
    ∃ K, IsUltrafilterIn N K ∧ (∀ (x : Pt U) m, natSet (captureSet f x.val m) ∈ K) ∧
      HasLimits N U K ∧ HasLists V N U K := by
  obtain ⟨K, hK, h, hK'⟩ := exists_ultrafilter_of_requests hVN hCH hU hs hloc
    (bor_cap hU hs hD hf) (cons_cap f) fun c ↦
      ⟨[], ((List.range c).map fun k ↦ (letter k).length).sum + 1, fun k hk ↦ by
        by_contra! hkc
        have h₁ := List.single_le_sum (fun _ _ ↦ Nat.zero_le _) _
          (List.mem_map_of_mem (f := fun k ↦ (letter k).length) (List.mem_range.mpr hkc))
        have h₂ := hk.1
        dsimp only at h₂
        omega⟩
  refine ⟨K, hK, fun x m ↦ ?_, hK'⟩
  have he : captureSet f x.val m = {k | Cap f [x] (m, k)} := by
    ext k
    refine and_congr_right fun _ ↦ ?_
    simp only [List.length_singleton, Nat.zero_lt_one, true_imp_iff, List.getElem?_cons_zero,
      Option.some.injEq, exists_eq_left', Prod.exists]
    constructor
    · rintro ⟨s, hs, h⟩
      obtain ⟨i, hi⟩ := List.mem_iff_getElem?.mp hs
      exact ⟨i, s, hi, h⟩
    · rintro ⟨i, s, hi, h⟩
      exact ⟨s, List.mem_of_getElem? hi, h⟩
  exact he ▸ h [x] m

end TopologyByExample.EightModels.Trees
