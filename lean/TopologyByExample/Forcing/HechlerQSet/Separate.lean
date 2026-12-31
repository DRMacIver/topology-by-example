/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Book
public import TopologyByExample.Forcing.MixedIteration.Book
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Forcing.Universe.QSet

/-!
# An uncountable `Q`-set from the avoiding posets

Take `ℵ₁` reals in the ground model and code the initial segments of each as an infinite set of
natural numbers. These sets are almost disjoint. Let `A` be a family of these reals. The values of
a generic function for the poset which avoids the sets coded by `A` form a set which is almost
disjoint from the codes of the reals in `A` and meets each other code infinitely often. Hence `A`
is a relative `F_σ` set.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
The use of the shared forcing lemmas was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Avoid

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O B S F e : ZFSet.{u}}

/-- The numbers below a value of a finite sequence. -/
theorem exists_bound_ran {s : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) :
    ∃ c ∈ ZFSet.omega.{u}, ∀ k ∈ ran s, k ∈ c := by
  induction hs using finSeqs_induction with
  | h0 => exact ⟨∅, ZFSet.omega_zero, fun k hk ↦
      let ⟨_, h⟩ := mem_ran.mp hk; (ZFSet.notMem_empty _ h).elim⟩
  | hs r hr k hk ih =>
    obtain ⟨c, hc, h⟩ := ih
    refine ⟨_, union_mem_omega hc (ZFSet.omega_succ hk), fun j hj ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_ran.mp hj
    rcases mem_snoc.mp hi with he | hi
    · exact ZFSet.mem_union.mpr (.inr ((ZFSet.pair_inj.mp he).2 ▸ ZFSet.mem_insert _ _))
    · exact ZFSet.mem_union.mpr (.inl (h j (mem_ran.mpr ⟨i, hi⟩)))

/-- A value of an extension is an old value or is added at a node above the old sequence. -/
theorem value_cases {s r k : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) (hr : r ∈ natSeqs.{u}) (hsr : s ⊆ r)
    (hk : k ∈ ran r) : k ∈ ran s ∨ ∃ v ∈ natSeqs.{u}, s ⊆ v ∧ snoc v k ⊆ r := by
  induction hr using finSeqs_induction with
  | h0 => exact (let ⟨_, h⟩ := mem_ran.mp hk; (ZFSet.notMem_empty _ h).elim)
  | hs r hr j hj ih =>
    rcases (subset_snoc_iff hs hr hj).mp hsr with rfl | hsr'
    · exact .inl hk
    obtain ⟨i, hi⟩ := mem_ran.mp hk
    rcases mem_snoc.mp hi with he | hi
    · obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
      exact .inr ⟨r, hr, hsr', fun _ h ↦ h⟩
    · exact (ih hsr' (mem_ran.mpr ⟨i, hi⟩)).imp_right fun ⟨v, hv, h1, h2⟩ ↦
        ⟨v, hv, h1, h2.trans (subset_snoc _ _)⟩

/-- The values of the sequences of the conditions in `H`. -/
@[expose] noncomputable def values (F e H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun k ↦ ∃ ξ ∈ H, ∃ s ∈ natSeqs, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧ k ∈ ran s)
    ZFSet.omega

theorem values_mem {H : ZFSet.{u}} (hF : F ∈ N) (he : e ∈ N) (hH : H ∈ N) :
    values F e H ∈ N := by
  refine sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3 (PureDelta0.bex 5
    ((pair_pair_mem 2 1 0 7).and (PureDelta0.mem_ran 3 1))))).toDefinable1 (M := N)
      [H, natSeqs, F, e]
      fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) omega_mem
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
  rcases hz with rfl | rfl | rfl | rfl
  exacts [hH, natSeqs_mem, hF, he]

/-- The generic values are almost disjoint from the sections to be avoided. -/
theorem not_often_values (h : IsCopy (small N B S) R O e) (hB : B ∈ N) (hS : S ∈ N)
    (hO : O ∈ N) (he : e ∈ N) {H ξ : ZFSet.{u}} (hHO : H ⊆ O)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D)
    (hξ : ZFSet.pair ∅ ξ ∈ S) :
    ¬ Often fun k ↦ k ∈ values (small N B S) e H ∧ ZFSet.pair ξ k ∈ B := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF := small_mem hB hS
  have hξS : ξ ∈ ran S := mem_ran.mpr ⟨∅, hξ⟩
  have hξN : ξ ∈ N := trans (ran_mem hS) hξS
  let ψ := ZFSet.pairSep (fun _ k ↦ ZFSet.pair ξ k ∈ B) natSeqs ZFSet.omega
  have hψN : ψ ∈ N := pairSep_mem (((PureDelta0.pair_mem 2 1 3).toDefinable2 (M := N) [ξ, B]
    (by simp [hξN, hB])).of_iff fun _ _ ↦ Iff.rfl) natSeqs_mem hw
  have hψ : ψ ∈ small N B S := mem_small.mpr ⟨hψN, Filling.pairSep_subset, fun u _ D _ _ ho h ↦
    ⟨ξ, hξS, hξ, fun m hm ↦ let ⟨j, hj, hmj, hD⟩ := ho m hm
      ⟨j, hj, hmj, hD, (pair_mem_pairSep.mp (h j hD)).2.2⟩⟩⟩
  let D := ZFSet.sep (fun ζ ↦ ∃ s ∈ natSeqs.{u}, ∃ φ ∈ small N B S,
    ZFSet.pair ζ (ZFSet.pair s φ) ∈ e ∧ ψ ⊆ φ) O
  have hD : D ∈ N := by
    refine sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
      ((pair_pair_mem 2 1 0 5).and (PureDelta0.subset 6 0)))).toDefinable1 (M := N)
        [natSeqs, small N B S, e, ψ] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hO
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl
    exacts [natSeqs_mem, hF, he, hψN]
  obtain ⟨ζ, hζ, hζD⟩ := hgen D hD fun η hη ↦ by
    obtain ⟨s, hs, φ, hφ, hc⟩ := h.total η hη
    have hu := union_small hφ hψ
    obtain ⟨ζ, hζ, hc'⟩ := h.surj s hs _ hu
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, s, hs, _, hu, hc', fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩,
      hζ, (h.le_iff ζ hζ η hη s hs s hs _ hu φ hφ hc' hc).mpr
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))⟩
  obtain ⟨hζO, s, hs, φ, hφ, hc, hψφ⟩ := ZFSet.mem_sep.mp hζD
  obtain ⟨c, hcw, hb⟩ := exists_bound_ran hs
  intro ho
  obtain ⟨k, hk, hck, hkL, hkB⟩ := ho c hcw
  obtain ⟨-, η, hη, t, ht, χ, hχ, hc', hkt⟩ := ZFSet.mem_sep.mp hkL
  obtain ⟨θ, hθ, h1, h2⟩ := hdir ζ hζ η hη
  obtain ⟨r, hr, ρ, hρ, hc''⟩ := h.total θ (hHO hθ)
  have h1 := (h.le_iff θ (hHO hθ) ζ hζO r hr s hs ρ hρ φ hφ hc'' hc).mp h1
  have h2 := (h.le_iff θ (hHO hθ) η (hHO hη) r hr t ht ρ hρ χ hχ hc'' hc').mp h2
  have hkr : k ∈ ran r := let ⟨i, hi⟩ := mem_ran.mp hkt; mem_ran.mpr ⟨i, h2.1 hi⟩
  rcases value_cases hs hr h1.1 hkr with hks | ⟨v, hv, hsv, hvr⟩
  · exact ZFSet.mem_asymm hck (hb k hks)
  · exact h1.2.2 v hv k hk hsv hvr (hψφ (pair_mem_pairSep.mpr ⟨hv, hk, hkB⟩))

/-- The generic values meet each other section infinitely often, if it is almost disjoint from the
sections to be avoided. -/
theorem often_values (h : IsCopy (small N B S) R O e) (hB : B ∈ N) (hS : S ∈ N)
    (hO : O ∈ N) (he : e ∈ N) {H ξ : ZFSet.{u}} (hξN : ξ ∈ N)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D)
    (hξ : Often fun k ↦ ZFSet.pair ξ k ∈ B)
    (had : ∀ η, ZFSet.pair ∅ η ∈ S → ¬ Often fun k ↦ ZFSet.pair ξ k ∈ B ∧ ZFSet.pair η k ∈ B) :
    Often fun k ↦ k ∈ values (small N B S) e H ∧ ZFSet.pair ξ k ∈ B := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF := small_mem hB hS
  intro m hm
  let D := ZFSet.sep (fun ζ ↦ ∃ s ∈ natSeqs.{u}, ∃ φ ∈ small N B S,
    ZFSet.pair ζ (ZFSet.pair s φ) ∈ e ∧ ∃ k ∈ ZFSet.omega.{u}, m ∈ k ∧ k ∈ ran s ∧
      ZFSet.pair ξ k ∈ B) O
  have hD : D ∈ N := by
    refine sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
      ((pair_pair_mem 2 1 0 5).and (PureDelta0.bex 6 ((PureDelta0.mem 8 0).and
        ((PureDelta0.mem_ran 0 2).and (PureDelta0.pair_mem 9 0 10))))))).toDefinable1 (M := N)
        [natSeqs, small N B S, e, ZFSet.omega, m, ξ, B] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hO
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [natSeqs_mem, hF, he, hw, trans hw hm, hξN, hB]
  obtain ⟨ζ, hζ, hζD⟩ := hgen D hD fun η hη ↦ by
    obtain ⟨s, hs, φ, hφ, hc⟩ := h.total η hη
    obtain ⟨hφN, -, hφs⟩ := mem_small.mp hφ
    have hno : ¬ Often fun k ↦ ZFSet.pair ξ k ∈ B ∧ ZFSet.pair s k ∈ φ := fun ho ↦ by
      let E := ZFSet.sep (fun k ↦ ZFSet.pair ξ k ∈ B ∧ ZFSet.pair s k ∈ φ) ZFSet.omega
      have hE : E ∈ N := sep_mem_of_definable ((((PureDelta0.pair_mem 1 0 2).and
        (PureDelta0.pair_mem 3 0 4)).toDefinable1 (M := N) [ξ, B, s, φ]
          (by simp [hξN, hB, trans natSeqs_mem hs, hφN])).of_iff fun _ _ ↦ Iff.rfl) hw
      obtain ⟨θ, -, hθ, h'⟩ := hφs s hs E hE ZFSet.sep_subset
        (fun m hm ↦ let ⟨j, hj, hmj, hP⟩ := ho m hm; ⟨j, hj, hmj, ZFSet.mem_sep.mpr ⟨hj, hP⟩⟩)
          fun k hk ↦ (ZFSet.mem_sep.mp hk).2.2
      exact had θ hθ fun m hm ↦ let ⟨j, hj, hmj, hP, h⟩ := h' m hm
        ⟨j, hj, hmj, (ZFSet.mem_sep.mp hP).2.1, h⟩
    obtain ⟨c, hcw, hb⟩ := not_often hno
    obtain ⟨k, hk, hck, hkB⟩ := hξ _ (union_mem_omega hm hcw)
    have hmk := mem_of_subset_of_mem hm hk (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hck
    have hck := mem_of_subset_of_mem hcw hk (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hck
    have hsk := snoc_mem_finSeqs hs hk
    obtain ⟨ζ, hζ, hc'⟩ := h.surj _ hsk φ hφ
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, _, hsk, φ, hφ, hc', k, hk, hmk,
      mem_ran.mpr ⟨_, mem_snoc.mpr (.inl rfl)⟩, hkB⟩, hζ,
        (h.le_iff ζ hζ η hη _ hsk s hs φ hφ φ hφ hc' hc).mpr
          (.step hs hk fun hp ↦ ZFSet.mem_asymm hck (hb k hk ⟨hkB, hp⟩))⟩
  obtain ⟨-, s, hs, φ, hφ, hc, k, hk, hmk, hks, hkB⟩ := ZFSet.mem_sep.mp hζD
  exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hk, ζ, hζ, s, hs, φ, hφ, hc, hks⟩, hkB⟩

/-- An almost disjoint family which codes `ℵ₁` reals: `x` lists the reals, `i` numbers the finite
binary sequences, and the section of `B` at `ξ` consists of the numbers of the initial segments of
the real with index `ξ`. -/
structure Codes (N : Set ZFSet.{u}) [TransitiveModel N] (x i B : ZFSet.{u}) : Prop where
  x_mem : x ∈ N
  i_mem : i ∈ N
  B_mem : B ∈ N
  func : ZFSet.IsFunc (aleph1In N) (cantorRealsIn N) x
  inj : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, apply x ξ = apply x η → ξ = η
  num : ZFSet.IsFunc rndBinSeqs ZFSet.omega i
  num_inj : ∀ s ∈ rndBinSeqs, ∀ t ∈ rndBinSeqs, ∀ k, ZFSet.pair s k ∈ i → ZFSet.pair t k ∈ i → s = t
  mem_iff : ∀ ξ ∈ aleph1In N, ∀ k, ZFSet.pair ξ k ∈ B ↔
    ∃ s ∈ rndBinSeqs, s ⊆ apply x ξ ∧ ZFSet.pair s k ∈ i

/-- The ground model has such a family. -/
theorem exists_codes : ∃ x i B, Codes N x i B := by
  have h1 := aleph1In_mem (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨x, hx, hxf, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn
    (cantorRealsIn_mem (M := N)) not_isCountableIn_cantorRealsIn
  obtain ⟨i, hi, hif, hii⟩ := isCountableIn_rndBinSeqs (M := N)
  have hxF := isFunction_of_isFunc hxf
  have hxp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply x ξ) ∈ x :=
    pair_apply_mem_of_isFunc hxf hξ
  let B := ZFSet.pairSep (fun ξ k ↦ ∃ y ∈ cantorRealsIn N, ZFSet.pair ξ y ∈ x ∧
    ∃ s ∈ rndBinSeqs.{u}, s ⊆ y ∧ ZFSet.pair s k ∈ i) (aleph1In N) ZFSet.omega
  have hB : B ∈ N := pairSep_mem (((PureDelta0.bex.{u} 2 ((PureDelta0.pair_mem 1 0 4).and
    (PureDelta0.bex 5 ((PureDelta0.subset 0 1).and (PureDelta0.pair_mem 0 3 7))))).toDefinable2
      (M := N) [cantorRealsIn N, x, rndBinSeqs, i]
        (by simp [cantorRealsIn_mem, hx, rndBinSeqs_mem, hi])).of_iff fun _ _ ↦ Iff.rfl) h1 hw
  refine ⟨x, i, B, hx, hi, hB, hxf, fun ξ hξ η hη h ↦ ?_, hif, fun s hs t ht k h h' ↦ ?_,
    fun ξ hξ k ↦ ?_⟩
  · exact hxi ξ hξ η hη _ (apply_mem_codomain hxf hξ) (hxp hξ) (h ▸ hxp hη)
  · exact hii s hs t ht k (ZFSet.pair_mem_prod.mp (hif.1 h)).2 h h'
  · refine pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨-, -, y, -, hy, h⟩
      rwa [apply_eq_of_mem hxF hy]
    · rintro ⟨s, hs, hsx, hsk⟩
      exact ⟨hξ, (ZFSet.pair_mem_prod.mp (hif.1 hsk)).2, _, apply_mem_codomain hxf hξ, hxp hξ,
        s, hs, hsx, hsk⟩

namespace Codes

variable {x i : ZFSet.{u}} (h : Codes N x i B)
include h

private theorem isFunc_real {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :
    ZFSet.IsFunc ZFSet.omega (zfNat 2) (apply x ξ) :=
  (mem_cantorRealsIn.mp (apply_mem_codomain h.func hξ)).2

omit [TransitiveModel N] h in
private theorem dom_segment {y : ZFSet.{u}} (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y) (n : ℕ) :
    dom (restrict y (zfNat n)) = zfNat n :=
  dom_eq_of_isFunc ((mem_rndLevel (zfNat_mem_omega n)).mp (restrict_mem_rndLevel_of_cantor hy n))

/-- The codes of a real are infinitely many. -/
theorem often {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :
    Often fun k ↦ ZFSet.pair ξ k ∈ B := by
  have hx := h.isFunc_real hξ
  by_contra hno
  obtain ⟨c, hc, hb⟩ := not_often hno
  obtain ⟨b, hbw, hbd⟩ := uniform (P := fun k b ↦ ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair s k ∈ i →
    dom s ∈ b) (fun k b c hbc h s hs hk ↦ hbc (h s hs hk)) hc fun k _ ↦ by
      by_cases hk : ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s k ∈ i
      · obtain ⟨s, hs, hk⟩ := hk
        exact ⟨_, ZFSet.omega_succ (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs)),
          fun t ht hk' ↦ h.num_inj s hs t ht k hk hk' ▸ ZFSet.mem_insert _ _⟩
      · exact ⟨∅, ZFSet.omega_zero, fun s hs h ↦ (hk ⟨s, hs, h⟩).elim⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hbw
  have hs := restrict_mem_rndBinSeqs_of_cantor hx n
  have hk := pair_apply_mem_of_isFunc h.num hs
  have := hbd _ (hb _ (apply_mem_codomain h.num hs) ((h.mem_iff ξ hξ _).mpr
    ⟨_, hs, fun _ h ↦ (mem_restrict.mp h).1, hk⟩)) _ hs hk
  rw [dom_segment hx] at this
  exact ZFSet.mem_irrefl _ this

omit [TransitiveModel N] h in
/-- Distinct binary sequences have only finitely many common initial-segment codes. -/
theorem finite_common {y : ZFSet.{u}} (hi : IsInjection rndBinSeqs ZFSet.omega i)
    (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y)
    (hne : x ≠ y) :
    ¬ Often fun k ↦ (∃ s ∈ rndBinSeqs, s ⊆ x ∧ ZFSet.pair s k ∈ i) ∧
      (∃ t ∈ rndBinSeqs, t ⊆ y ∧ ZFSet.pair t k ∈ i) := by
  obtain ⟨n, hn, hxy⟩ : ∃ n ∈ ZFSet.omega.{u}, apply x n ≠ apply y n := by
    by_contra hno
    push Not at hno
    refine hne (ZFSet.ext fun z ↦ ?_)
    have key {a b : ZFSet.{u}} (ha : ZFSet.IsFunc ZFSet.omega (zfNat 2) a)
        (hb : ZFSet.IsFunc ZFSet.omega (zfNat 2) b)
        (hab : ∀ n ∈ ZFSet.omega.{u}, apply a n = apply b n) (hz : z ∈ a) : z ∈ b := by
      obtain ⟨n, hn, v, -, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hz)
      rw [← apply_eq_of_mem (isFunction_of_isFunc ha) hz, hab n hn]
      exact pair_apply_mem_of_isFunc hb hn
    exact ⟨key hx hy hno, key hy hx fun n hn ↦ (hno n hn).symm⟩
  -- a common segment does not contain `n` in its domain
  obtain ⟨b, hb, hbd⟩ := uniform (P := fun j b ↦ ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → dom s = j →
    ∀ k, ZFSet.pair s k ∈ i → k ∈ b) (fun k b c hbc h s hs hx hd k hk ↦ hbc (h s hs hx hd k hk))
      (ZFSet.omega_succ hn) fun j hj ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hn) hj)
      have hs := restrict_mem_rndBinSeqs_of_cantor hx m
      refine ⟨_, ZFSet.omega_succ (apply_mem_codomain hi.1 hs), fun s hs' hsx hd k hk ↦ ?_⟩
      rw [eq_restrict_of_subset_cantor hx hs' hsx, hd] at hk
      exact apply_eq_of_mem (isFunction_of_isFunc hi.1) hk ▸ ZFSet.mem_insert _ _
  intro ho
  obtain ⟨k, hk, hbk, h1, h2⟩ := ho b hb
  obtain ⟨s, hs, hsx, hsk⟩ := h1
  obtain ⟨t, ht, hty, htk⟩ := h2
  obtain rfl := hi.2 s hs t ht k hk hsk htk
  have hdw := finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs)
  refine ZFSet.mem_asymm hbk (hbd (dom s) ?_ s hs hsx rfl k hsk)
  rcases (isOrdinal_omega.mem hdw).mem_trichotomous (isOrdinal_omega.mem hn) with hd | hd | hd
  · exact ZFSet.mem_insert_of_mem _ hd
  · exact hd ▸ ZFSet.mem_insert _ _
  · obtain ⟨v, hv⟩ := mem_dom.mp hd
    exact (hxy ((apply_eq_of_mem (isFunction_of_isFunc hx) (hsx hv)).trans
      (apply_eq_of_mem (isFunction_of_isFunc hy) (hty hv)).symm)).elim

/-- The codes of different reals are almost disjoint. -/
theorem almost_disjoint {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (hη : η ∈ aleph1In N)
    (hne : ξ ≠ η) : ¬ Often fun k ↦ ZFSet.pair ξ k ∈ B ∧ ZFSet.pair η k ∈ B := by
  have hi : IsInjection rndBinSeqs ZFSet.omega i :=
    ⟨h.num, fun s hs t ht k _ ↦ h.num_inj s hs t ht k⟩
  intro ho
  exact finite_common hi (h.isFunc_real hξ) (h.isFunc_real hη)
    (fun e ↦ hne (h.inj _ hξ _ hη e))
    (ho.mono fun k _ h' ↦ ⟨(h.mem_iff ξ hξ k).mp h'.1, (h.mem_iff η hη k).mp h'.2⟩)

/-- A set of numbers in a larger model which is almost disjoint from the codes of the reals in `A`
and from no other codes shows that `A` is a relative `F_σ` set. -/
theorem exists_family {K : Set ZFSet.{u}} [TransitiveModel K] (hNK : N ⊆ K)
    {L A : ZFSet.{u}} (hL : L ∈ K) (hA : ∀ ξ ∈ aleph1In N, apply x ξ ∈ A ↔
      ¬ Often fun k ↦ k ∈ L ∧ ZFSet.pair ξ k ∈ B) :
    ∃ ℱ ∈ K, IsCountableIn K ℱ ∧ ∀ y ∈ ran x, y ∈ A ↔ ∃ T ∈ ℱ, InTreeBody y T := by
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  have hR : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have hi := hNK h.i_mem
  have hQ : Definable2 K (fun n T ↦ ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔
      ∀ k ∈ L, ZFSet.pair s k ∈ i → k ∈ n) :=
    ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.ball 4
      ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem 0 2))))).toDefinable2 (M := K)
        [rndBinSeqs, L, i] (by simp [hR, hL, hi])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hw (powersetIn_mem hR) hQ fun n hn ↦
    ⟨ZFSet.sep (fun s ↦ ∀ k ∈ L, ZFSet.pair s k ∈ i → k ∈ n) rndBinSeqs, (mem_powersetIn hR).mpr
      ⟨sep_mem_of_definable (((PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.mem 0 4))).toDefinable1 (M := K) [L, i, n]
          (by simp [hL, hi, trans hw hn])).of_iff fun _ _ ↦ Iff.rfl) hR, ZFSet.sep_subset⟩,
        fun s hs ↦ by simp [ZFSet.mem_sep, hs]⟩
  refine ⟨ran g, ran_mem hg, hasInjectionIn_ran_of_func hw hg hgf, fun y hy ↦ ?_⟩
  obtain ⟨ξ, hξy⟩ := mem_ran.mp hy
  have hξ := (ZFSet.pair_mem_prod.mp (h.func.1 hξy)).1
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc h.func) hξy
  rw [hA ξ hξ]
  constructor
  · intro hno
    obtain ⟨n, hn, hb⟩ := not_often hno
    refine ⟨_, apply_mem_ran_of_isFunc hgf hn, fun s hs hsx ↦ (hgs n hn s hs).mpr
      fun k hkL hsk ↦ hb k (ZFSet.pair_mem_prod.mp (h.num.1 hsk)).2
        ⟨hkL, (h.mem_iff ξ hξ k).mpr ⟨s, hs, hsx, hsk⟩⟩⟩
  · rintro ⟨T, hT, hxT⟩ ho
    obtain ⟨n, hnT⟩ := mem_ran.mp hT
    have hn := (ZFSet.pair_mem_prod.mp (hgf.1 hnT)).1
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hgf) hnT
    obtain ⟨k, -, hnk, hkL, hkB⟩ := ho n hn
    obtain ⟨s, hs, hsx, hsk⟩ := (h.mem_iff ξ hξ k).mp hkB
    exact ZFSet.mem_asymm hnk ((hgs n hn s hs).mp (hxT s hs hsx) k hkL hsk)

end Codes

/-- A separating set of numbers for each nonempty subfamily suffices for a `Q`-set.
The reals may be chosen in any smaller model with the same first uncountable ordinal. -/
theorem Codes.existsQSetIn_of_separating {K : Set ZFSet.{u}} [TransitiveModel K]
    {x i : ZFSet.{u}} (hB : Codes N x i B) (hsub : N ⊆ K) (e1 : aleph1In K = aleph1In N)
    (hsep : ∀ S ∈ K, S ≠ ∅ → S ⊆ ZFSet.prod {∅} (aleph1In N) →
      ∃ L ∈ K, ∀ ξ ∈ aleph1In N, ZFSet.pair ∅ ξ ∈ S ↔
        ¬ Often fun k ↦ k ∈ L ∧ ZFSet.pair ξ k ∈ B) : ExistsQSetIn K := by
  have h1M := aleph1In_mem (M := N)
  have hw1 : ZFSet.omega.{u} ⊆ aleph1In N := omega_subset_aleph1In
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := hw1 ZFSet.omega_zero
  have hxK := hsub hB.x_mem
  have hxF := isFunction_of_isFunc hB.func
  refine ⟨ran x, ran_mem hxK, fun hc ↦ not_isCountableIn_aleph1In (M := K) ?_, fun y hy ↦ ?_,
    fun A hA hAx ↦ ?_⟩
  · rw [e1]
    refine isCountableIn_of_hasInjectionIn (hsub h1M) (ran_mem hxK) ⟨x, hxK, ⟨fun z hz ↦ ?_,
      hB.func.2⟩, fun a ha b hb y _ h h' ↦ hB.inj a ha b hb ?_⟩ hc
    · obtain ⟨a, ha, y, -, rfl⟩ := ZFSet.mem_prod.mp (hB.func.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
    · rw [apply_eq_of_mem hxF h, apply_eq_of_mem hxF h']
  · obtain ⟨a, ha⟩ := mem_ran.mp hy
    obtain ⟨hyM, hyf⟩ := mem_cantorRealsIn.mp (ZFSet.pair_mem_prod.mp (hB.func.1 ha)).2
    exact mem_cantorRealsIn.mpr ⟨hsub hyM, hyf⟩
  -- the relation which codes `A`
  let S := ZFSet.pairSep (fun z ξ ↦ z = ∅ ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ x) (aleph1In N)
    (aleph1In N)
  have hS : S ∈ K := pairSep_mem ((((PureDelta0.isEmpty 0).and (PureDelta0.bex 2
    (PureDelta0.pair_mem 2 0 4))).toDefinable2 (M := K) [A, x]
      (by simpa using ⟨hA, hxK⟩)).of_iff fun _ _ ↦ Iff.rfl) (hsub h1M) (hsub h1M)
  have hSm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :
      ZFSet.pair ∅ ξ ∈ S ↔ apply x ξ ∈ A := by
    refine pair_mem_pairSep.trans ⟨?_, fun h ↦
      ⟨h0, hξ, rfl, _, h, pair_apply_mem_of_isFunc hB.func hξ⟩⟩
    rintro ⟨-, -, -, y, hy, hp⟩
    rwa [apply_eq_of_mem hxF hp]
  by_cases hS0 : S = ∅
  · refine ⟨∅, empty_mem K, isCountableIn_empty, fun y hy ↦ iff_of_false (fun hyA ↦ ?_) ?_⟩
    · obtain ⟨ξ, hξ⟩ := mem_ran.mp hy
      have hξ1 := (ZFSet.pair_mem_prod.mp (hB.func.1 hξ)).1
      exact ZFSet.notMem_empty _ (hS0 ▸ (hSm hξ1).mpr (apply_eq_of_mem hxF hξ ▸ hyA))
    · rintro ⟨T, hT, -⟩
      exact ZFSet.notMem_empty _ hT
  obtain ⟨L, hL, h⟩ := hsep S hS hS0
    (fun z hz ↦ let ⟨_, _, b, hb, hz, ha, _⟩ := ZFSet.mem_pairSep.mp hz
      hz ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr ha, hb⟩)
  exact hB.exists_family hsub hL fun ξ hξ ↦ (hSm hξ).symm.trans (h ξ hξ)

/-- Every subset of `{∅} × ω₁` in the extension has a single name that evaluates
correctly at all sufficiently late stages. -/
theorem exists_row_name (M : CTM.{u}) {book S : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    {G : Set ZFSet.{u}} (hG : IsGeneric (FilteredBook.final M hb hbf) G)
    (hS : S ∈ (M.extend _ hG).carrier) (hs : S ⊆ ZFSet.prod {∅} (aleph1In M.carrier)) :
    ∃ F ∈ fsNicePreorders M.carrier, ∃ α₀ ∈ aleph2In M.carrier,
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α → fsEvalRel M.carrier F
        (genericSet (FSBook.before M hb hbf hα) {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = S := by
  have hs' : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    obtain rfl := ZFSet.mem_singleton.mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In ZFSet.omega_zero, hb⟩
  obtain ⟨F, hF, α₀, hα₀, h⟩ := FilteredBook.exists_name hb hbf (Φ := fun _ _ ↦ True)
    (σ := fun _ ↦ ∅) ((PureDelta0.eq 0 0).toPureFormula.of_iff
      fun _ _ _ _ ↦ iff_of_true rfl trivial) (fun _ ↦ empty_mem M.carrier) (fun _ _ _ _ _ h ↦
      h) (fun _ _ _ _ ↦ trivial) hG hS hs' trivial
  exact ⟨F, hF, α₀, hα₀, fun α hα h' ↦ (h α hα h').2⟩

/-- Suppose that for each name of a nonempty relation `{∅} × A` there is a late stage at which a
copy of the poset avoiding this relation is used. Then the coded reals form an uncountable `Q`-set
in the final model. -/
theorem existsQSetIn_of_late (M : CTM.{u}) {book x i B : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hB : Codes M.carrier x i B) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hhit : ∀ S, S ≠ ∅ → S ⊆ ZFSet.prod {∅} (aleph1In M.carrier) →
      ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α → fsEvalRel M.carrier F₀
        (genericSet (FSBook.before M hb hbf hα) {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = S) →
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α) ∧
        ∃ e ∈ (M.extend _ (FilteredBook.isGeneric_stage M hb hbf hα hG)).carrier,
          IsCopy (small (M.extend _ (FilteredBook.isGeneric_stage M hb hbf hα hG)).carrier B S)
            (fsEvalRel M.carrier (apply book α) (genericSet (FSBook.before M hb hbf hα)
              {p | p ∈ G ∧ p ∈ fsDomain M.carrier α})) (aleph1In M.carrier) e) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ _) hG
  have h1M := aleph1In_mem (M := M.carrier)
  refine hB.existsQSetIn_of_separating hsub e1 fun S hS hS0 hs ↦ ?_
  obtain ⟨F₀, hF₀, α₀, hα₀, hF₀α⟩ := exists_row_name M hb hbf hG hS hs
  obtain ⟨α, hα, hα₀α, hgood, e, heK, hc⟩ := hhit S hS0 hs F₀ hF₀ α₀ hα₀ hF₀α
  have hK := FilteredBook.isGeneric_stage M hb hbf hα hG
  have he := hF₀α α hα hα₀α
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hSK : S ∈ (M.extend _ hK).carrier := he ▸
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsK hF₀
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hKN : (M.extend _ hK).carrier ⊆ N :=
    fsIter_extend_subset hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hα)
      (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hα h) hK hG rfl
  obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ := fsIter_stage_generic_filter M hb hbf hα hgood hG
  have hBK := hsK hB.B_mem
  refine ⟨_, values_mem (hKN (small_mem hBK hSK)) (hKN heK) hH, fun ξ hξ ↦ ?_⟩
  refine ⟨not_often_values hc hBK hSK (hsK h1M) heK hHO hdir hgen, fun hno ↦ ?_⟩
  by_contra hξS
  refine hno (often_values hc hBK hSK (hsK h1M) heK (hsK (trans h1M hξ)) hgen (hB.often hξ)
    fun η hη ↦ hB.almost_disjoint hξ (ZFSet.pair_mem_prod.mp (hs hη)).2 fun he ↦ hξS (he ▸ hη))

/-- If copies of the avoiding posets are used after each stage for all names of relations
`{∅} × A`, then the coded reals form an uncountable `Q`-set in the final model. -/
theorem existsQSetIn (M : CTM.{u}) {book x i B : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hB : Codes M.carrier x i B) {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {p : ZFSet.{u}}
    (hΨ : ∀ T R, Ψ T (FSBook.env R (aleph1In M.carrier) p) →
      ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R)
    (hhit : ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        ¬ FSBook.Always M hb hbf Ψ p F₀ hα) →
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        AlwaysCopy M hb hbf B F₀ (apply book α) hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  refine existsQSetIn_of_late M hb hbf hB hG fun S _ hS F₀ hF₀ α₀ hα₀ hF₀α ↦ ?_
  have h1 : zfNat.{u} 1 ∈ aleph1In M.carrier := omega_subset_aleph1In (zfNat_mem_omega 1)
  obtain ⟨α, hα, hα₀α, hcopy⟩ := hhit F₀ hF₀ α₀ hα₀ fun α hα h hA ↦
    empty_ne_zfNat_one (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp (hS (hF₀α α hα h ▸
      hΨ _ _ (hA _ (FilteredBook.isGeneric_stage M hb hbf hα hG)) _ h1))).1).symm
  have hc := hcopy _ (FilteredBook.isGeneric_stage M hb hbf hα hG)
  rw [hF₀α α hα hα₀α] at hc
  exact ⟨α, hα, hα₀α,
    (hcopy.stageGood M hb hbf hB.B_mem hF₀ (apply_mem_codomain hbf hα)).1, hc⟩

end Avoid

end TopologyByExample.Forcing
