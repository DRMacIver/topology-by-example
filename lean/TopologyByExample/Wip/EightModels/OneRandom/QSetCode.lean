/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.PartitionTight.Strings
public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.Forcing.OneRandom.Family
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.Universe.Rows
import all TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.OneRandom.Family

/-!
# Uniform codes for the subsets of a `Q`-set

Let `X` be a `Q`-set of size `ℵ₁` in a transitive model with `𝔟 > ℵ₁`. A set `D` in the model of
pairs of a point of `X` and a natural number has a section for each number `n`, which is the trace
on `X` of a union of closed sets `F(n, i)`. As `𝔟 > ℵ₁`, there is one function `b` such that for
each point of `X` the unions over all `i` and over `i ≤ b n` contain the point for the same `n`, up
to finitely many `n`. So if a set in a larger model consists of the points of `X` whose sections
of `D` contain one of the branches given by a real of the larger model, then it is the trace of a
union of countably many closed sets in the larger model.

The statement that `Q`-sets survive one random real is that of the notes on models with one random
real in pull request 1717 of this repository, by Codex (OpenAI's AI model) under the direction of
David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneRandom

open TransitiveModel PartitionForcing PartitionTight CreatureQSet Encodable Filter

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- If `𝔟 > ℵ₁`, then for `ℵ₁` total relations between natural numbers there is a function which
bounds a value of each relation at almost all arguments. -/
theorem exists_dominating {I : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hb : ¬ BoundingNumberEqAleph1In V) (hI : I ∈ V) (hIi : HasInjectionIn V I (aleph1In V))
    (hR : Definable3 V R) (h : ∀ z ∈ I, ∀ n : ℕ, ∃ i : ℕ, R z (zfNat n) (zfNat i)) :
    ∃ b : ℕ → ℕ, gr b ∈ reals V ∧
      ∀ z ∈ I, ∀ᶠ n in atTop, ∃ i ≤ b n, R z (zfNat n) (zfNat i) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : omegaFunsIn V ∈ V := omegaFunsIn_mem
  let Q (z f : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, ∀ i ∈ ZFSet.omega.{u},
    ZFSet.pair n i ∈ f → R z n i
  have hQ : Definable2 V Q := by unfold Q; zfdef [hR]
  obtain ⟨F, hFV, hFf, hFQ⟩ := exists_selector_of_definable hI hF hQ fun z hz ↦ by
    have hzV := trans hI hz
    obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable (P := fun n i ↦ R z n i) hω hω
      (by zfdef [hR]) fun n hn ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨i, hi⟩ := h z hz n
        exact ⟨_, zfNat_mem_omega i, hi⟩
    exact ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, fun n hn i _ hni ↦
      apply_eq_of_mem (isFunction_of_isFunc hff) hni ▸ hfR n hn⟩
  have hsub : ran F ⊆ omegaFunsIn V := fun f hf ↦ by
    obtain ⟨z, hz⟩ := mem_ran.mp hf
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hz)).2
  by_contra hno
  refine hb ⟨ran F, ran_mem hFV, hasInjectionIn_trans (ran_mem hFV) hI aleph1In_mem
    (hasInjectionIn_ran_of_func hI hFV hFf) hIi, hsub, fun g hg ↦ ?_⟩
  by_contra hall
  push Not at hall
  obtain ⟨b, rfl, hbV⟩ := BorelIn.exists_code_in hg
  refine hno ⟨b, code_mem.mp hbV, fun z hz ↦ ?_⟩
  have hz' := mem_ran.mpr ⟨z, pair_apply_mem (isFunction_of_isFunc hFf)
    ((dom_eq_of_isFunc hFf).symm ▸ hz)⟩
  obtain ⟨a, ha, -⟩ := BorelIn.exists_code_in (hsub hz')
  have h1 := hall _ hz'
  have h2 := hFQ z hz
  rw [ha] at h1 h2
  obtain ⟨N, hN⟩ := BorelIn.eventuallyLe_code.mp h1
  exact eventually_atTop.mpr ⟨N, fun n hn ↦ ⟨a n, hN n hn, h2 _ (zfNat_mem_omega n) _
    (zfNat_mem_omega _) (BorelIn.pair_code.mpr rfl)⟩⟩

/-- **Uniform codes.** The sections of a relation between the points of a `Q`-set of size `ℵ₁` and
natural numbers are given by closed sets with codes in `T`. If `𝔟 > ℵ₁`, then for each point the
first `b n` closed sets suffice up to a constant. -/
theorem exists_uniform_codes {X D : ZFSet.{u}} (hb : ¬ BoundingNumberEqAleph1In V) (hX : X ∈ V)
    (hXi : HasInjectionIn V X (aleph1In V)) (hQ : IsQSetIn V X) (hD : D ∈ V) :
    ∃ T ∈ reals V, ∃ b : ℕ → ℕ, gr b ∈ reals V ∧ ∀ z ∈ X, ∀ y : ℕ → Bool,
      (∀ s : Str, toSet s ⊆ z ↔ s = seg y s.length) →
        (∀ n i : ℕ, (∀ l, encode (n, i, seg y l) ∈ T) → ZFSet.pair z (zfNat n) ∈ D) ∧
        ∃ m, ∀ n : ℕ, ZFSet.pair z (zfNat n) ∈ D →
          ∃ i ≤ max (b n) m, ∀ l, encode (n, i, seg y l) ∈ T := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hB := rndBinSeqs_mem (M := V)
  have hωB := prod_mem hω hB
  have hP := powersetIn_mem hωB
  obtain ⟨K, hK, hKs⟩ := exists_coding (W := V)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  -- the codes of the sections
  let R (n c : ZFSet.{u}) : Prop := ∀ z ∈ X, (ZFSet.pair z n ∈ D ↔
    ∃ i ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u}, s ⊆ z → ZFSet.pair i s ∈ c)
  have hR : Definable2 V R := by unfold R; zfdef
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable hω hP hR fun n hn ↦ by
    have hnV := trans hω hn
    obtain ⟨ℱ, hℱ, hℱc, h⟩ := hQ.2 (ZFSet.sep (fun z ↦ ZFSet.pair z n ∈ D) X)
      (sep_mem_of_definable (by zfdef) hX) ZFSet.sep_subset
    obtain ⟨c, hc, hcs, hrow⟩ := exists_rows hℱ hℱc
    refine ⟨c, (mem_powersetIn hωB).mpr ⟨hc, hcs⟩, fun z hz ↦ ?_⟩
    exact (ZFSet.mem_sep.trans (and_iff_right hz)).symm.trans ((h z hz).trans (hrow z))
  have hgm (n : ℕ) (c : ZFSet.{u}) : ZFSet.pair (zfNat n) c ∈ g ↔ apply g (zfNat n) = c := by
    refine ⟨apply_eq_of_mem (isFunction_of_isFunc hgf), ?_⟩
    rintro rfl
    exact pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega n)
  -- the function which bounds the indices of the closed sets
  let S (z n i : ZFSet.{u}) : Prop := ZFSet.pair z n ∈ D → ∀ c ∈ powersetIn V
    (ZFSet.prod ZFSet.omega rndBinSeqs.{u}), ZFSet.pair n c ∈ g →
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ z → ZFSet.pair i s ∈ c
  have hS : Definable3 V S := by unfold S; zfdef
  have hSt (z : ZFSet.{u}) (hz : z ∈ X) (n : ℕ) : ∃ i : ℕ, S z (zfNat n) (zfNat i) := by
    by_cases h : ZFSet.pair z (zfNat n) ∈ D
    · obtain ⟨i, hi, h'⟩ := (hgR _ (zfNat_mem_omega n) z hz).mp h
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      refine ⟨i, fun _ c _ hc s hs hsz ↦ ?_⟩
      rw [← (hgm n c).mp hc]
      exact h' s hs hsz
    · exact ⟨0, fun h' ↦ (h h').elim⟩
  obtain ⟨b, hbV, hbS⟩ := exists_dominating hb hX hXi hS hSt
  let T : Set ℕ := {k | ∃ (n i : ℕ) (s : Str), encode (n, i, s) = k ∧
    ZFSet.pair (zfNat i) (toSet s) ∈ apply g (zfNat n)}
  have hT : T ∈ reals V := by
    refine mem_reals (P := fun k ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
      ∃ j ∈ ZFSet.omega.{u}, ∃ l ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n l) k ∈ φ ∧
        ZFSet.pair (ZFSet.pair i j) l ∈ φ ∧ ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s j ∈ K ∧
          ∃ c ∈ powersetIn V (ZFSet.prod ZFSet.omega rndBinSeqs.{u}), ZFSet.pair n c ∈ g ∧
            ZFSet.pair i s ∈ c) (by zfdef) fun k ↦ ?_
    simp only [exists_nat, hp]
    constructor
    · rintro ⟨n, i, j, l, rfl, rfl, s, hs, hsj, c, -, hc, h⟩
      obtain ⟨s, rfl⟩ := exists_toSet hs
      obtain rfl := (hKs s j).mp hsj
      exact ⟨n, i, s, rfl, by rwa [(hgm n c).mp hc]⟩
    · rintro ⟨n, i, s, rfl, h⟩
      exact ⟨n, i, _, _, rfl, rfl, _, toSet_mem s, (hKs s _).mpr rfl, _,
        apply_mem_codomain hgf (zfNat_mem_omega n), (hgm n _).mpr rfl, h⟩
  have hTm (n i : ℕ) (s : Str) : encode (n, i, s) ∈ T ↔
      ZFSet.pair (zfNat i) (toSet s) ∈ apply g (zfNat n) := by
    constructor
    · rintro ⟨n', i', s', he, h⟩
      obtain ⟨rfl, h'⟩ := Prod.mk.inj (encode_injective he)
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj h'
      exact h
    · exact fun h ↦ ⟨n, i, s, rfl, h⟩
  refine ⟨T, hT, b, hbV, fun z hz y hy ↦ ?_⟩
  have hbody (n i : ℕ) : (∀ l, encode (n, i, seg y l) ∈ T) ↔
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ z → ZFSet.pair (zfNat i) s ∈ apply g (zfNat n) := by
    constructor
    · intro h s hs hsz
      obtain ⟨s, rfl⟩ := exists_toSet hs
      rw [(hy s).mp hsz]
      exact (hTm n i _).mp (h _)
    · exact fun h l ↦ (hTm n i _).mpr (h _ (toSet_mem _) ((hy _).mpr (by simp)))
  choose w hw using hSt z hz
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hbS z hz)
  simp only [hbody]
  refine ⟨fun n i h ↦ (hgR _ (zfNat_mem_omega n) z hz).mpr ⟨_, zfNat_mem_omega i, h⟩,
    (Finset.range N).sup w, fun n h ↦ ?_⟩
  have hc := apply_mem_codomain hgf (zfNat_mem_omega n)
  by_cases hn : N ≤ n
  · obtain ⟨i, hi, h'⟩ := hN n hn
    exact ⟨i, hi.trans (le_max_left _ _), h' h _ hc ((hgm n _).mpr rfl)⟩
  · exact ⟨w n, (Finset.le_sup (Finset.mem_range.mpr (not_le.mp hn))).trans (le_max_right _ _),
      hw n h _ hc ((hgm n _).mpr rfl)⟩

/-- A set of codes of pairs of a number and a string gives a countable family of trees. -/
theorem exists_family {C : Set ℕ} (hC : C ∈ reals W) : ∃ ℱ ∈ W, IsCountableIn W ℱ ∧
    ∀ z, (∃ T ∈ ℱ, InTreeBody z T) ↔ ∃ k : ℕ, ∀ s : Str, toSet s ⊆ z → encode (k, s) ∈ C := by
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have hB := rndBinSeqs_mem (M := W)
  have hP := powersetIn_mem hB
  have hC' : natSet.{u} C ∈ W := hC
  obtain ⟨K, hK, hKs⟩ := exists_coding (W := W)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := W) (f := Nat.pair) Primrec₂.natPair
  let In (k s : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair s j ∈ K ∧
    ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair k j) n ∈ φ ∧ n ∈ natSet C
  have hIn : Definable2 W In := by unfold In; zfdef
  have hInm (k : ℕ) (s : Str) : In (zfNat k) (toSet s) ↔ encode (k, s) ∈ C := by
    simp only [In, exists_nat, hp, hKs, zfNat_mem_natSet, exists_eq_left, exists_eq_left']
    exact Iff.rfl
  let Eq (k T : ZFSet.{u}) : Prop := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ In k s
  have hEq : Definable2 W Eq := by unfold Eq; zfdef [hIn]
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hω hP hEq fun k hk ↦ by
    have hkW := trans hω hk
    exact ⟨ZFSet.sep (In k) rndBinSeqs, (mem_powersetIn hB).mpr
      ⟨sep_mem_of_definable (by zfdef [hIn]) hB, ZFSet.sep_subset⟩,
      fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩
  refine ⟨ran g, ran_mem hg, isCountableIn_of_hasSurjectionIn (ran_mem hg) hω
    ⟨g, hg, ⟨fun z hz ↦ ?_, hgf.2⟩, fun T hT ↦ ?_⟩ isCountableIn_omega, fun z ↦ ?_⟩
  · obtain ⟨m, hm, T, hT, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hm, mem_ran.mpr ⟨m, hz⟩⟩
  · obtain ⟨m, hm⟩ := mem_ran.mp hT
    exact ⟨m, (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1, hm⟩
  constructor
  · rintro ⟨T, hT, hz⟩
    obtain ⟨k, hk⟩ := mem_ran.mp hT
    have hkω := (ZFSet.pair_mem_prod.mp (hgf.1 hk)).1
    have h := hgs k hkω
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hk] at h
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkω
    exact ⟨k, fun s hs ↦ (hInm k s).mp ((h _ (toSet_mem s)).mp (hz _ (toSet_mem s) hs))⟩
  · rintro ⟨k, hk⟩
    refine ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega k)⟩, fun s hs hsz ↦ ?_⟩
    obtain ⟨s, rfl⟩ := exists_toSet hs
    exact (hgs _ (zfNat_mem_omega k) _ (toSet_mem s)).mpr ((hInm k s).mpr (hk s hsz))

/-- A point belongs to one of finitely many closed sets if and only if this holds up to each finite
length. -/
theorem exists_body_iff {Q : ℕ → Str → Prop} {N : ℕ} {y : ℕ → Bool} :
    (∃ i ≤ N, ∀ l, Q i (seg y l)) ↔ ∀ l, ∃ i ≤ N, ∀ r : Str, r <+: seg y l → Q i r := by
  constructor
  · rintro ⟨i, hi, h⟩ l
    exact ⟨i, hi, fun r hr ↦ eq_seg hr ▸ h _⟩
  · intro h
    by_contra hno
    push Not at hno
    choose! L hL using hno
    obtain ⟨i, hi, h'⟩ := h ((Finset.range (N + 1)).sup L)
    exact hL i hi (h' _ (seg_prefix y (Finset.le_sup (Finset.mem_range.mpr (by omega)))))

/-- **Subsets of a `Q`-set in a larger model.** Let `X` be a `Q`-set of size `ℵ₁` in a model with
`𝔟 > ℵ₁`. A set of points of `X` whose sections of a relation in the model contain one of the
branches given by a real of a larger model is the trace of a union of countably many closed sets of
the larger model. -/
theorem exists_family_of_branches {X D A : ZFSet.{u}} (hVW : V ⊆ W)
    (hb : ¬ BoundingNumberEqAleph1In V) (hX : X ∈ V) (hXi : HasInjectionIn V X (aleph1In V))
    (hQ : IsQSetIn V X) (hD : D ∈ V) {x : ℕ → Bool} (hx : {i | x i = true} ∈ reals W)
    (hA : ∀ z ∈ X, z ∈ A ↔ ∃ k : ℕ, ∀ l, ZFSet.pair z (zfNat (encode (k, seg x l))) ∈ D) :
    ∃ ℱ ∈ W, IsCountableIn W ℱ ∧ ∀ z ∈ X, z ∈ A ↔ ∃ T ∈ ℱ, InTreeBody z T := by
  have h𝒲 := arithClosed_reals (V := W)
  obtain ⟨T, hT, b, hbV, hTb⟩ := exists_uniform_codes hb hX hXi hQ hD
  have hTW : T ∈ reals W := hVW hT
  have hbW : gr b ∈ reals W := hVW hbV
  obtain ⟨H, hH, hbH⟩ : ∃ H : ℕ × ℕ → Prop, Ar (reals W) H ∧ ∀ n v, b n = v ↔ H (n, v) :=
    ⟨_, (ar_gr h𝒲).mpr hbW, fun _ _ ↦ Iff.rfl⟩
  have hTa := MeasuredQSet.ar_mem hTW
  have hxa := MeasuredQSet.ar_mem hx
  have hs (t : Str) : (∀ (i : ℕ) (c : Bool), t[i]? = some c →
      ((i ∈ {i | x i = true} → c = true) ∧ (c = true → i ∈ {i | x i = true}))) ↔
        t = seg x t.length := by
    constructor
    · refine fun ht ↦ List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
      have := ht i _ (List.getElem?_eq_getElem h1)
      simpa [seg] using (Bool.eq_iff_iff.mpr ⟨this.1, this.2⟩).symm
    · intro ht i c hc
      rw [ht] at hc
      obtain ⟨hi, hc⟩ := List.getElem?_eq_some_iff.mp hc
      rw [← hc]
      simp [seg]
  -- the codes of the closed sets in the larger model
  let E (p : (ℕ × ℕ) × Str) : Prop := ∀ t : Str, (∀ (i : ℕ) (c : Bool), t[i]? = some c →
      ((i ∈ {i | x i = true} → c = true) ∧ (c = true → i ∈ {i | x i = true}))) →
    ∃ v i : ℕ, H (encode (p.1.1, t), v) ∧ (i ≤ v ∨ i ≤ p.1.2) ∧
      ∀ r : Str, r <+: p.2 → encode (encode (p.1.1, t), i, r) ∈ T
  have hE : Ar (reals W) E := by
    unfold E
    arith h𝒲 [hH, hTa, hxa]
  have hC : {n : ℕ | ∃ p : (ℕ × ℕ) × Str, encode (encode p.1, p.2) = n ∧ E p} ∈ reals W := by
    have : Ar (reals W) fun n : ℕ ↦ ∃ p : (ℕ × ℕ) × Str, encode (encode p.1, p.2) = n ∧ E p := by
      arith h𝒲 [hE]
    unfold Ar at this
    simpa using this
  obtain ⟨ℱ, hℱ, hℱc, h⟩ := exists_family hC
  refine ⟨ℱ, hℱ, hℱc, fun z hz ↦ (hA z hz).trans (Iff.trans ?_ (h z).symm)⟩
  obtain ⟨y, -, hy⟩ := exists_real (hQ.1 hz)
  obtain ⟨hm', m, hm⟩ := hTb z hz y hy
  have hEm (k m : ℕ) (s : Str) : encode (encode (k, m), s) ∈
      {n : ℕ | ∃ p : (ℕ × ℕ) × Str, encode (encode p.1, p.2) = n ∧ E p} ↔
        ∀ l, ∃ i ≤ max (b (encode (k, seg x l))) m, ∀ r : Str, r <+: s →
          encode (encode (k, seg x l), i, r) ∈ T := by
    have h1 : encode (encode (k, m), s) ∈
        {n : ℕ | ∃ p : (ℕ × ℕ) × Str, encode (encode p.1, p.2) = n ∧ E p} ↔ E ((k, m), s) := by
      constructor
      · rintro ⟨p, he, hp⟩
        obtain ⟨h1, h2⟩ := Prod.mk.inj (encode_injective he)
        have h1 := encode_injective h1
        obtain rfl : p = ((k, m), s) := Prod.ext h1 h2
        exact hp
      · exact fun hp ↦ ⟨_, rfl, hp⟩
    rw [h1]
    simp only [E, hs, ← hbH, le_max_iff]
    constructor
    · intro h l
      obtain ⟨_, i, rfl, h2⟩ := h (seg x l) (by simp)
      exact ⟨i, h2⟩
    · intro h t ht
      obtain ⟨i, h2⟩ := h t.length
      rw [← ht] at h2
      exact ⟨_, i, rfl, h2⟩
  have hsz (P : Str → Prop) : (∀ s : Str, toSet s ⊆ z → P s) ↔ ∀ l, P (seg y l) :=
    ⟨fun h l ↦ h _ ((hy _).mpr (by simp)), fun h s hs ↦ (hy s).mp hs ▸ h _⟩
  simp only [hsz]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨encode (k, m), fun l ↦ (hEm k m _).mpr fun j ↦ ?_⟩
    exact exists_body_iff (Q := fun i r ↦ encode (encode (k, seg x j), i, r) ∈ T).mp
      (hm _ (hk j)) l
  · rintro ⟨e, he⟩
    obtain ⟨⟨⟨k, m'⟩, s⟩, h1, -⟩ := he 0
    obtain ⟨rfl, -⟩ := Prod.mk.inj (encode_injective h1)
    refine ⟨k, fun j ↦ ?_⟩
    obtain ⟨i, -, hi⟩ := (exists_body_iff
      (Q := fun i r ↦ encode (encode (k, seg x j), i, r) ∈ T)).mpr
        fun l ↦ (hEm k m' _).mp (he l) j
    exact hm' _ i hi

end TopologyByExample.Forcing.OneRandom
