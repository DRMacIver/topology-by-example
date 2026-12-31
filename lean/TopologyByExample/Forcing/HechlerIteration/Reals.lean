/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Cond
public import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.Binary

/-!
# The reals added by Hechler forcing

The union of the stems in a generic filter is a function that eventually dominates every function
of the ground model. The parities of its values form a Cohen real. It follows that in an iteration
of length `ω₂` every family of `ℵ₁` functions is bounded, and no `ℵ₁` nowhere dense trees cover
the Cantor space. An eventually splitting sequence of the ground model gives a splitting family of
size `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

theorem finSeqs_induction {P : ∀ t : ZFSet.{u}, t ∈ natSeqs → Prop}
    (h0 : P ∅ empty_mem_finSeqs_omega)
    (hs : ∀ r (hr : r ∈ natSeqs.{u}) k (hk : k ∈ ZFSet.omega.{u}), P r hr →
      P (snoc r k) (snoc_mem_finSeqs hr hk)) {t : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) : P t ht := by
  have aux (n : ℕ) : ∀ t (ht : t ∈ natSeqs.{u}), dom t ⊆ zfNat n → P t ht := by
    induction n with
    | zero =>
      intro t ht hd
      rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
      · exact h0
      · exact (ZFSet.notMem_empty _ (hd (mem_dom.mpr ⟨k, mem_snoc.mpr (Or.inl rfl)⟩))).elim
    | succ n ih =>
      intro t ht hd
      rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
      · exact h0
      · refine hs r hr k hk (ih r hr ?_)
        rcases ZFSet.mem_insert_iff.mp (hd (mem_dom.mpr ⟨k, mem_snoc.mpr (Or.inl rfl)⟩)) with h | h
        · exact h ▸ fun _ h ↦ h
        · exact (isOrdinal_omega.mem (zfNat_mem_omega n)).isTransitive _ h
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
  exact aux n t ht (hn ▸ fun _ h ↦ h)

/-- The binary sequence `t` records which values of `s` lie in `E`. -/
@[expose] def IsPar (E s t : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega.{u}, (i ∈ dom s ↔ i ∈ dom t) ∧ ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ s →
    (ZFSet.pair i ∅ ∈ t ↔ k ∈ E)

private theorem IsPar.dom_eq {E s t : ZFSet.{u}} (h : IsPar E s t) (hs : s ∈ natSeqs.{u})
    (ht : t ∈ natSeqs.{u}) : dom s = dom t := by
  ext i
  constructor
  · exact fun hi ↦ (h i (trans_omega hs hi)).1.mp hi
  · exact fun hi ↦ (h i (trans_omega ht hi)).1.mpr hi
where
  trans_omega {s i : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) (hi : i ∈ dom s) : i ∈ ZFSet.omega.{u} :=
    isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hs) hi

theorem IsPar.snoc {E s t k b : ZFSet.{u}} (h : IsPar E s t) (hs : s ∈ natSeqs.{u})
    (ht : t ∈ natSeqs.{u}) (hk : k ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u})
    (hkb : b = ∅ ↔ k ∈ E) : IsPar E (snoc s k) (snoc t b) := by
  have hd := h.dom_eq hs ht
  refine fun i hi ↦ ⟨by rw [dom_snoc hs hk, dom_snoc ht hb, hd], fun l hl hil ↦ ?_⟩
  rw [mem_snoc]
  rcases mem_snoc.mp hil with he | hil
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [hd, ZFSet.pair_inj, and_iff_right rfl, eq_comm, hkb, or_iff_left]
    exact fun h ↦ ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, h⟩)
  · rw [or_iff_right, (h i hi).2 l hl hil]
    intro he
    have := mem_dom.mpr ⟨l, hil⟩
    rw [(ZFSet.pair_inj.mp he).1, hd] at this
    exact ZFSet.mem_irrefl _ this

theorem exists_par (E : ZFSet.{u}) {s : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) :
    ∃ t ∈ rndBinSeqs.{u}, IsPar E s t := by
  induction hs using finSeqs_induction with
  | h0 => exact ⟨∅, empty_mem_rndBinSeqs, fun i _ ↦ ⟨Iff.rfl, fun k _ h ↦
      (ZFSet.notMem_empty _ h).elim⟩⟩
  | hs r hr k hk ih =>
    obtain ⟨t, ht, h⟩ := ih
    by_cases hE : k ∈ E
    · exact ⟨_, snoc_mem_rndBinSeqs ht zero_mem_two, h.snoc hr
        (rndBinSeqs_subset_finSeqs ht) hk ZFSet.omega_zero (iff_of_true rfl hE)⟩
    · exact ⟨_, snoc_mem_rndBinSeqs ht zfNat_one_mem_two, h.snoc hr
        (rndBinSeqs_subset_finSeqs ht) hk (zfNat_mem_omega 1)
          (iff_of_false empty_ne_zfNat_one.symm hE)⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A stem has extensions with prescribed parities. -/
private theorem exists_extension {E φ s r t : ZFSet.{u}} (hE : Often (· ∈ E))
    (hE' : Often (· ∉ E)) (hφ : φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}) (hs : s ∈ natSeqs.{u})
    (hr : r ∈ rndBinSeqs.{u}) (hsr : IsPar E s r) (ht : t ∈ rndBinSeqs.{u}) (hrt : r ⊆ t) :
    ∃ s' ∈ natSeqs.{u}, IsPar E s' t ∧ HLe s' φ s φ := by
  have hφ := ((mem_funsIn natSeqs_mem omega_mem).mp hφ).2
  have hrF := rndBinSeqs_subset_finSeqs hr
  induction rndBinSeqs_subset_finSeqs ht using finSeqs_induction with
  | h0 => exact ⟨s, hs, (ZFSet.eq_empty _).mpr (fun z hz ↦ ZFSet.notMem_empty z (hrt hz)) ▸ hsr,
      .refl⟩
  | hs t htF b hb ih =>
    rcases (subset_snoc_iff hrF htF hb).mp hrt with rfl | hrt'
    · exact ⟨s, hs, hsr, .refl⟩
    · obtain ⟨s', hs', hp, hle⟩ := ih (prefix_mem_rndBinSeqs ht htF (subset_snoc _ _)) hrt'
      have hm := apply_mem_codomain hφ hs'
      obtain ⟨k, hk, hmk, hkb⟩ : ∃ k ∈ ZFSet.omega.{u}, apply φ s' ∈ k ∧ (b = ∅ ↔ k ∈ E) := by
        by_cases h0 : b = ∅
        · obtain ⟨k, hk, hmk, h⟩ := hE _ hm
          exact ⟨k, hk, hmk, iff_of_true h0 h⟩
        · obtain ⟨k, hk, hmk, h⟩ := hE' _ hm
          exact ⟨k, hk, hmk, iff_of_false h0 h⟩
      exact ⟨_, snoc_mem_finSeqs hs' hk, hp.snoc hs' htF hk hb hkb,
        (HLe.step hs' hk ((isOrdinal_omega.mem hk).isTransitive _ hmk)).trans hle
          (snoc_mem_finSeqs hs' hk) hs'⟩

/-- The stems of the conditions in a filter. -/
structure IsStems (N : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) : Prop where
  sub : S ⊆ natSeqs.{u}
  directed : ∀ s ∈ S, ∀ t ∈ S, ∃ r ∈ S, s ⊆ r ∧ t ⊆ r
  meets : ∀ D ∈ N, (∀ s ∈ natSeqs, ∀ φ ∈ funsIn N natSeqs ZFSet.omega.{u}, ∃ t ∈ D, t ∈ natSeqs ∧
    HLe t φ s φ) → ∃ s ∈ S, s ∈ D
  bound : ∀ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}, ∃ r ∈ S, ∀ s ∈ S, ∀ v ∈ natSeqs.{u},
    ∀ k ∈ ZFSet.omega.{u}, r ⊆ v → snoc v k ⊆ s → apply φ v ⊆ k

theorem exists_stems {R O e H : ZFSet.{u}} (h : IsCopy N R O e) (hR : R ∈ N) (hO : O ∈ N)
    (he : e ∈ N) {K : Set ZFSet.{u}} [TransitiveModel K] (hNK : N ⊆ K) (hH : H ∈ K) (hHO : H ⊆ O)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D) :
    ∃ S ∈ K, IsStems N S := by
  have hFS : natSeqs.{u} ∈ N := natSeqs_mem
  have hF : funsIn N natSeqs.{u} ZFSet.omega.{u} ∈ N := funsIn_mem hFS omega_mem
  let S := ZFSet.sep (fun s ↦ ∃ ξ ∈ H, ∃ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u},
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) natSeqs
  have hS : S ∈ K := by
    refine sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
      (pair_pair_mem 1 2 0 5))).toDefinable1 (M := K)
        [H, funsIn N natSeqs ZFSet.omega, e] fun z hz ↦
        ?_).of_iff
        fun _ _ ↦ Iff.rfl) (hNK hFS)
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    exacts [hH, hNK hF, hNK he]
  refine ⟨S, hS, ZFSet.sep_subset, fun s hs t ht ↦ ?_, fun D hD hd ↦ ?_, fun φ hφ ↦ ?_⟩
  · obtain ⟨hsF, ξ, hξ, φ, hφ, hξs⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨htF, η, hη, ψ, hψ, hηt⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ η hη
    obtain ⟨r, hr, χ, hχ, hζr⟩ := h.total ζ (hHO hζ)
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, ζ, hζ, χ, hχ, hζr⟩,
      ((h.le_iff ζ (hHO hζ) ξ (hHO hξ) r hr s hsF χ hχ φ hφ hζr hξs).mp h1).1,
      ((h.le_iff ζ (hHO hζ) η (hHO hη) r hr t htF χ hχ ψ hψ hζr hηt).mp h2).1⟩
  · let D' := ZFSet.sep (fun ξ ↦ ∃ s ∈ natSeqs.{u}, ∃ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u},
      ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧ s ∈ D) O
    have hD' : D' ∈ N := by
      refine sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
        ((pair_pair_mem 2 1 0 5).and (PureDelta0.mem 1 6)))).toDefinable1 (M := N)
          [natSeqs, funsIn N natSeqs ZFSet.omega, e, D] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hO
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption
    obtain ⟨ξ, hξ, hξD⟩ := hgen D' hD' fun ξ hξ ↦ by
      obtain ⟨s, hs, φ, hφ, hξs⟩ := h.total ξ hξ
      obtain ⟨t, htD, ht, hts⟩ := hd s hs φ hφ
      obtain ⟨η, hη, hηt⟩ := h.surj t ht φ hφ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, t, ht, φ, hφ, hηt, htD⟩, hη,
        (h.le_iff η hη ξ hξ t ht s hs φ hφ φ hφ hηt hξs).mpr hts⟩
    obtain ⟨-, s, hs, φ, hφ, hξs, hsD⟩ := ZFSet.mem_sep.mp hξD
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, ξ, hξ, φ, hφ, hξs⟩, hsD⟩
  · let D' := ZFSet.sep (fun ξ ↦ ∃ s ∈ natSeqs.{u}, ∃ η ∈ O, ZFSet.pair η (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair ξ η ∈ R) O
    have hD' : D' ∈ N := by
      refine sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
        ((pair_pair_mem 0 1 5 6).and (PureDelta0.pair_mem 2 0 7)))).toDefinable1 (M := N)
          [natSeqs, O, φ, e, R] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hO
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      exacts [hFS, hO, TransitiveModel.trans hF hφ, he, hR]
    obtain ⟨ξ, hξ, hξD⟩ := hgen D' hD' fun ξ hξ ↦ by
      obtain ⟨s, hs, ψ, hψ, hξs⟩ := h.total ξ hξ
      obtain ⟨χ, hχ, hu⟩ := exists_upper hφ hψ
      obtain ⟨η, hη, hηs⟩ := h.surj s hs χ hχ
      obtain ⟨θ, hθ, hθs⟩ := h.surj s hs φ hφ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, s, hs, θ, hθ, hθs,
        (h.le_iff η hη θ hθ s hs s hs χ hχ φ hφ hηs hθs).mpr (.of_values fun v hv ↦ (hu v hv).1)⟩,
        hη, (h.le_iff η hη ξ hξ s hs s hs χ hχ ψ hψ hηs hξs).mpr
          (.of_values fun v hv ↦ (hu v hv).2)⟩
    obtain ⟨hξO, s, hs, η, hη, hηs, hξη⟩ := ZFSet.mem_sep.mp hξD
    obtain ⟨r, hr, ψ, hψ, hξr⟩ := h.total ξ hξO
    have hrs := (h.le_iff ξ hξO η hη r hr s hs ψ hψ φ hφ hξr hηs).mp hξη
    refine ⟨r, ZFSet.mem_sep.mpr ⟨hr, ξ, hξ, ψ, hψ, hξr⟩, fun t ht v hv k hk hrv hvt ↦ ?_⟩
    obtain ⟨htF, ξ', hξ', ψ', hψ', hξt⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ ξ' hξ'
    obtain ⟨q, hq, χ, hχ, hζq⟩ := h.total ζ (hHO hζ)
    have h1 := (h.le_iff ζ (hHO hζ) ξ hξO q hq r hr χ hχ ψ hψ hζq hξr).mp h1
    have h2 := (h.le_iff ζ (hHO hζ) ξ' (hHO hξ') q hq t htF χ hχ ψ' hψ' hζq hξt).mp h2
    exact (h1.trans hrs hq hr).2.2 v hv k hk (hrs.1.trans hrv) (hvt.trans h2.1)

/-- The union of the stems is a total function. -/
theorem IsStems.isFunc {S E : ZFSet.{u}} (h : IsStems N S) (hE : Often (· ∈ E))
    (hE' : Often (· ∉ E)) : ZFSet.IsFunc ZFSet.omega ZFSet.omega (ZFSet.sUnion S) := by
  have hpair {i k : ZFSet.{u}} (hik : ZFSet.pair i k ∈ ZFSet.sUnion S) :
      k ∈ ZFSet.omega.{u} := by
    obtain ⟨s, hs, hik⟩ := ZFSet.mem_sUnion.mp hik
    obtain ⟨n, -, hf⟩ := mem_finSeqs.mp (h.sub hs)
    exact (ZFSet.pair_mem_prod.mp (hf.1 hik)).2
  refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨s, hs, hz⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (h.sub hs)
    obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hi, hk⟩
  · let D := ZFSet.sep (fun s ↦ n ∈ dom s) natSeqs
    have hD : D ∈ N := sep_mem_of_definable (((PureDelta0.mem_dom 1 0).toDefinable1 (M := N) [n]
      (by simp [TransitiveModel.trans omega_mem hn])).of_iff fun _ _ ↦ Iff.rfl) natSeqs_mem
    obtain ⟨s, hs, hsD⟩ := h.meets D hD fun s hs φ hφ ↦ by
      obtain ⟨r, hr, hsr⟩ := exists_par E hs
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨t, ht, hrt, hm, -⟩ := extend_const_mem_rndBinSeqs hr zero_mem_two (m + 1)
      obtain ⟨s', hs', hp, hle⟩ := exists_extension hE hE' hφ hs hr hsr ht hrt
      refine ⟨s', ZFSet.mem_sep.mpr ⟨hs', ?_⟩, hs', hle⟩
      exact ((hp _ hn).1).mpr (hm (ZFSet.mem_insert _ _))
    obtain ⟨k, hk⟩ := mem_dom.mp (ZFSet.mem_sep.mp hsD).2
    refine ⟨k, ZFSet.mem_sUnion.mpr ⟨s, hs, hk⟩, fun l hl ↦ ?_⟩
    obtain ⟨t, ht, hl⟩ := ZFSet.mem_sUnion.mp hl
    obtain ⟨r, hr, hsr, htr⟩ := h.directed s hs t ht
    exact (finSeqs_isFunction (h.sub hr)).2 _ _ _ (htr hl) (hsr hk)

/-- The generic function dominates the functions of the ground model. -/
theorem IsStems.dominates {S E f : ZFSet.{u}} (h : IsStems N S) (hE : Often (· ∈ E))
    (hE' : Often (· ∉ E)) (hf : f ∈ omegaFunsIn N) : EventuallyLe f (ZFSet.sUnion S) := by
  obtain ⟨hfN, hff⟩ := mem_omegaFunsIn.mp hf
  have hh := h.isFunc hE hE'
  let φ := ZFSet.sep (fun p ↦ ∃ v ∈ natSeqs.{u}, ∃ k ∈ ZFSet.omega.{u}, p = ZFSet.pair v k ∧
    ∃ n ∈ ZFSet.omega.{u}, (∀ i ∈ ZFSet.omega.{u}, i ∈ n ↔ i ∈ dom v) ∧ ZFSet.pair n k ∈ f)
    (ZFSet.prod natSeqs ZFSet.omega)
  have hφN : φ ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 ((PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (PureDelta0.mem_dom 0 3))).and
        (PureDelta0.pair_mem 0 1 6)))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [natSeqs, ZFSet.omega, f] fun z hz ↦
      ?_).of_iff fun _ _ ↦ Iff.rfl) (prod_mem natSeqs_mem omega_mem)
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    exacts [natSeqs_mem, omega_mem, hfN]
  have hm {v k : ZFSet.{u}} (hv : v ∈ natSeqs) : ZFSet.pair v k ∈ φ ↔ ZFSet.pair (dom v) k ∈ f := by
    have hd := finSeqs_dom_mem_omega hv
    refine ZFSet.mem_sep.trans ⟨?_, fun hk ↦ ?_⟩
    · rintro ⟨-, v', -, k', -, hp, n, hn, hi, hk⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have : n = dom v := by
        ext i
        exact ⟨fun h ↦ (hi i (isOrdinal_omega.isTransitive _ hn h)).mp h,
          fun h ↦ (hi i (isOrdinal_omega.isTransitive _ hd h)).mpr h⟩
      exact this ▸ hk
    · have hkw := (ZFSet.pair_mem_prod.mp (hff.1 hk)).2
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hv, hkw⟩, v, hv, k, hkw, rfl, _, hd, fun _ _ ↦ Iff.rfl, hk⟩
  have hφf : ZFSet.IsFunc natSeqs ZFSet.omega φ := by
    refine ⟨ZFSet.sep_subset, fun v hv ↦ ?_⟩
    obtain ⟨k, hk, hu⟩ := hff.2 _ (finSeqs_dom_mem_omega hv)
    exact ⟨k, (hm hv).mpr hk, fun l hl ↦ hu l ((hm hv).mp hl)⟩
  obtain ⟨r, hr, hb⟩ := h.bound φ ((mem_funsIn natSeqs_mem omega_mem).mpr ⟨hφN, hφf⟩)
  refine ⟨dom r, finSeqs_dom_mem_omega (h.sub hr), fun n hn hrn ↦ ?_⟩
  have hp := pair_apply_mem (isFunction_of_isFunc hh) ((dom_eq_of_isFunc hh).symm ▸ hn)
  obtain ⟨t, ht, hnt⟩ := ZFSet.mem_sUnion.mp hp
  obtain ⟨s, hs, hrs, hts⟩ := h.directed r hr t ht
  have hsF := h.sub hs
  have hns : n ∈ dom s := mem_dom.mpr ⟨_, hts hnt⟩
  have hsub : n ⊆ dom s :=
    (isOrdinal_omega.mem (finSeqs_dom_mem_omega hsF)).isTransitive _ hns
  have hv := restrict_mem_finSeqs hsF hsub hn
  have hd : dom (restrict s n) = n := by
    ext i
    rw [mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      obtain ⟨-, a, ha, b, he⟩ := mem_restrict.mp hy
      exact (ZFSet.pair_inj.mp he).1 ▸ ha
    · intro hi
      obtain ⟨y, hy⟩ := mem_dom.mp (hsub hi)
      exact ⟨y, mem_restrict.mpr ⟨hy, i, hi, y, rfl⟩⟩
  have hle := hb s hs _ hv _ (apply_mem_codomain hh hn) (fun z hz ↦ ?_) fun z hz ↦ ?_
  · have hfn := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hn)
    rwa [apply_eq_of_mem (isFunction_of_isFunc hφf) ((hm hv).mpr (hd.symm ▸ hfn)), hd] at hle
  · obtain ⟨m, -, hf⟩ := mem_finSeqs.mp (h.sub hr)
    obtain ⟨i, -, k, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact mem_restrict.mpr ⟨hrs hz, i, hrn (mem_dom.mpr ⟨k, hz⟩), k, rfl⟩
  · rcases mem_snoc.mp hz with rfl | hz
    · rw [hd]
      exact hts hnt
    · exact (mem_restrict.mp hz).1

/-- Suppose that the union of `S` is a function from `ω` to `ω` and that `S` meets the
sets of the ground model which contain, for a suitable extension `t` of each binary sequence `r`,
all sequences with parities `t`. Then the parities of the union form a real which avoids the
nowhere dense trees of the ground model. -/
theorem exists_cohen_of_meets {S E : ZFSet.{u}}
    (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega (ZFSet.sUnion S)) (hEN : E ∈ N)
    (hmeets : ∀ D ∈ N, (∀ r ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, r ⊆ t ∧
      ∀ s ∈ natSeqs.{u}, IsPar E s t → s ∈ D) → ∃ s ∈ S, s ∈ D)
    {K : Set ZFSet.{u}} [TransitiveModel K] (hNK : N ⊆ K) (hSK : S ∈ K) :
    ∃ c ∈ cantorRealsIn K, ∀ T ∈ N, IsNowhereDenseTree T → ¬ InTreeBody c T := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h2 : zfNat.{u} 2 ∈ N := TransitiveModel.trans hw (zfNat_mem_omega 2)
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have h2K := hNK h2
  have hEK := hNK hEN
  have hgK := sUnion_mem hSK
  let c := ZFSet.pairSep (fun i b ↦ ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ ZFSet.sUnion S ∧
    (b = ∅ ↔ k ∈ E)) ZFSet.omega (zfNat 2)
  have hcK : c ∈ K := pairSep_mem (by
    unfold Definable2
    zfdef) omega_mem h2K
  have hcm {i b : ZFSet.{u}} : ZFSet.pair i b ∈ c ↔ i ∈ ZFSet.omega.{u} ∧ b ∈ zfNat.{u} 2 ∧
      ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ ZFSet.sUnion S ∧ (b = ∅ ↔ k ∈ E) :=
    pair_mem_pairSep
  have hcf : ZFSet.IsFunc ZFSet.omega (zfNat 2) c := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨i, hi, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩
    obtain ⟨k, hk, hu⟩ := hh.2 i hi
    have hkw := (ZFSet.pair_mem_prod.mp (hh.1 hk)).2
    obtain ⟨b, hb, hbk⟩ : ∃ b ∈ zfNat.{u} 2, (b = ∅ ↔ k ∈ E) := by
      by_cases hkE : k ∈ E
      · exact ⟨∅, zero_mem_two, iff_of_true rfl hkE⟩
      · exact ⟨zfNat 1, zfNat_one_mem_two, iff_of_false empty_ne_zfNat_one.symm hkE⟩
    refine ⟨b, hcm.mpr ⟨hi, hb, k, hkw, hk, hbk⟩, fun d hd ↦ ?_⟩
    obtain ⟨-, hd, l, -, hl, hdl⟩ := hcm.mp hd
    obtain rfl := hu l hl
    have hdb := hdl.trans hbk.symm
    rcases mem_zfNat_two_iff.mp hb with rfl | rfl
    · exact hdb.mpr rfl
    · exact (mem_zfNat_two_iff.mp hd).resolve_left fun h ↦ empty_ne_zfNat_one (hdb.mp h).symm
  refine ⟨c, mem_cantorRealsIn.mpr ⟨hcK, hcf⟩, fun T hT hTn hbody ↦ ?_⟩
  let D := ZFSet.sep (fun s ↦ ∃ t ∈ rndBinSeqs.{u}, (∀ i ∈ ZFSet.omega.{u},
    (i ∈ dom s ↔ i ∈ dom t) ∧ ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ s →
      (ZFSet.pair i ∅ ∈ t ↔ k ∈ E)) ∧ t ∉ T) natSeqs
  have hD : D ∈ N := sep_mem_of_definable (by unfold Definable1; zfdef) natSeqs_mem
  obtain ⟨s, hs, hsD⟩ := hmeets D hD fun r hr ↦
    let ⟨t, ht, hrt, htT⟩ := hTn.2 r hr
    ⟨t, ht, hrt, fun s hs hp ↦ ZFSet.mem_sep.mpr ⟨hs, t, ht, hp, htT⟩⟩
  obtain ⟨hsF, t, ht, hp, htT⟩ := ZFSet.mem_sep.mp hsD
  refine htT (hbody t ht fun z hz ↦ ?_)
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp ht
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  have hiw := isOrdinal_omega.isTransitive _ hn hi
  obtain ⟨k, hk⟩ := mem_dom.mp ((hp i hiw).1.mpr (mem_dom.mpr ⟨b, hz⟩))
  obtain ⟨m, -, hsf⟩ := mem_finSeqs.mp hsF
  have hkw := (ZFSet.pair_mem_prod.mp (hsf.1 hk)).2
  refine hcm.mpr ⟨hiw, hb, k, hkw, ZFSet.mem_sUnion.mpr ⟨s, hs, hk⟩, ?_⟩
  rw [← (hp i hiw).2 k hkw hk]
  exact ⟨fun h ↦ h ▸ hz, fun h ↦ (isFunction_of_isFunc hf).2 _ _ _ hz h⟩

/-- The parities of the generic function avoid the nowhere dense trees of the ground model. -/
theorem IsStems.exists_cohen {S E : ZFSet.{u}} (h : IsStems N S) (hEN : E ∈ N)
    (hE : Often (· ∈ E)) (hE' : Often (· ∉ E)) {K : Set ZFSet.{u}} [TransitiveModel K]
    (hNK : N ⊆ K) (hS : S ∈ K) :
    ∃ c ∈ cantorRealsIn K, ∀ T ∈ N, IsNowhereDenseTree T → ¬ InTreeBody c T :=
  exists_cohen_of_meets (h.isFunc hE hE') hEN (fun D hD hd ↦ h.meets D hD fun _ hs _ hφ ↦
    let ⟨r, hr, hsr⟩ := exists_par E hs
    let ⟨_, ht, hrt, hd⟩ := hd r hr
    let ⟨s', hs', hp, hle⟩ := exists_extension hE hE' hφ hs hr hsr ht hrt
    ⟨s', hd s' hs' hp, hs', hle⟩) hNK hS

/-- An eventually splitting sequence of length `ω₁` gives a splitting family of size `ℵ₁`. -/
theorem EventuallySplits.splittingNumberEqAleph1In {A : ZFSet.{u}} (hA : A ∈ N)
    (h : EventuallySplits N A (aleph1In N)) : SplittingNumberEqAleph1In N := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨F, hF, hFi, hFs, hFe⟩ := exists_family hA aleph1In_mem hw
  let S := ZFSet.sep (fun x ↦ ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ x, m ∈ j) F
  have hS : S ∈ N := sep_mem_of_definable (((PureDelta0.ball.{u} 1 (PureDelta0.bex 1
    (PureDelta0.mem 1 0))).toDefinable1 (M := N) [ZFSet.omega] (by simp [hw])).of_iff
      fun _ _ ↦ Iff.rfl) hF
  refine ⟨S, hS, fun x hx ↦ ?_, hasInjectionIn_trans hS hF aleph1In_mem
    (hasInjectionIn_of_subset hS ZFSet.sep_subset) hFi, fun x hx hxi ↦ ?_⟩
  · obtain ⟨hx, hi⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨i, -, rfl⟩ := hFe x hx
    exact ⟨ZFSet.sep_subset, hi⟩
  · obtain ⟨ξ, hξ, hs⟩ := h x (TransitiveModel.trans (powersetIn_mem hw) hx) fun m hm ↦ by
      obtain ⟨j, hj, hmj⟩ := hxi.2 m hm
      exact ⟨j, hxi.1 hj, hmj, hj⟩
    have hη := succ_mem_aleph1 hξ
    obtain ⟨h1, h2⟩ := hs _ hη (ZFSet.mem_insert _ _)
    have hm {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
        j ∈ sectionIn A ZFSet.omega (insert ξ ξ) ↔ ZFSet.pair (insert ξ ξ) j ∈ A :=
      ZFSet.mem_sep.trans (and_iff_right hj)
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hFs _ hη, fun m hm' ↦ ?_⟩, ⟨fun j hj ↦ hxi.1
      (ZFSet.mem_inter.mp hj).1, fun m hm' ↦ ?_⟩, fun j hj ↦ hxi.1 (ZFSet.mem_sdiff.mp hj).1,
      fun m hm' ↦ ?_⟩
    · obtain ⟨j, hj, hmj, hjA, -⟩ := h1 m hm'
      exact ⟨j, (hm hj).mpr hjA, hmj⟩
    · obtain ⟨j, hj, hmj, hjA, hjx⟩ := h1 m hm'
      exact ⟨j, ZFSet.mem_inter.mpr ⟨hjx, (hm hj).mpr hjA⟩, hmj⟩
    · obtain ⟨j, hj, hmj, hjA, hjx⟩ := h2 m hm'
      exact ⟨j, ZFSet.mem_sdiff.mpr ⟨hjx, fun h ↦ hjA ((hm hj).mp h)⟩, hmj⟩

/-- An eventually splitting sequence has a section which is infinite and has an infinite
complement. -/
theorem EventuallySplits.exists_often {A : ZFSet.{u}} (hA : A ∈ N)
    (h : EventuallySplits N A (aleph1In N)) : ∃ E ∈ N, Often (· ∈ E) ∧ Often (· ∉ E) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨ξ, hξ, h⟩ := h _ hw fun m hm ↦
    ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _, ZFSet.omega_succ hm⟩
  have hη := succ_mem_aleph1 hξ
  obtain ⟨h1, h2⟩ := h _ hη (ZFSet.mem_insert _ _)
  exact ⟨_, sectionIn_mem hA hw (TransitiveModel.trans aleph1In_mem hη),
    h1.mono fun j hj h ↦ ZFSet.mem_sep.mpr ⟨hj, h.1⟩,
    h2.mono fun j hj h h' ↦ h.1 (ZFSet.mem_sep.mp h').2⟩

section Iteration

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- The next real after a stage of the iteration dominates the functions of that stage, and its
parities avoid the nowhere dense trees of that stage. -/
theorem exists_reals {β E : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hcopy : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
        (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
        (aleph1In M.carrier) e)
    (hEM : E ∈ M.carrier) (hE : Often (· ∈ E)) (hE' : Often (· ∉ E)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)) :
    (∃ h ∈ omegaFunsIn (M.extend _ hG).carrier, ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
      EventuallyLe f h) ∧
    ∃ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈ (M.extend _ hK).carrier,
      IsNowhereDenseTree T → ¬ InTreeBody c T := by
  obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ := fsIter_stage_generic_filter M hb hbf hβ hgood hG
  obtain ⟨e, he, hc⟩ := hcopy _ hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hR := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub (apply_mem_codomain hbf hβ)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    fsIter_extend_subset hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hβ h) hK hG rfl
  obtain ⟨S, hS, h⟩ := exists_stems hc hR (hsub aleph1In_mem) he hNK hH hHO hdir hgen
  exact ⟨⟨_, mem_omegaFunsIn.mpr ⟨sUnion_mem hS, h.isFunc hE hE'⟩, fun f hf ↦
    h.dominates hE hE' hf⟩, h.exists_cohen (hsub hEM) hE hE' hNK hS⟩

/-- **Dominating reals and Cohen reals over the stages.** Suppose that over cofinally many stages of
an iteration of length `ω₂` the last model has a function which dominates the functions of the stage
and a real which avoids its nowhere dense trees. Then neither the bounding number nor the covering
number of the meagre ideal is `ℵ₁`. -/
theorem not_bounding_and_not_meagreCovering_of_reals
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hcof : ∀ β ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), β ⊆ α ∧
      ∀ hK : IsGeneric (FSBook.before M hb hbf hα) (FSCond.res M.carrier G α),
        (∃ h ∈ omegaFunsIn (M.extend _ hG).carrier, ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
          EventuallyLe f h) ∧
        ∃ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈ (M.extend _ hK).carrier,
          IsNowhereDenseTree T → ¬ InTreeBody c T) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hwi {B : ZFSet.{u}} (hB : B ∈ M.carrier) (hc : IsCountableIn M.carrier B) :
      HasInjectionIn M.carrier B (aleph1In M.carrier) :=
    hasInjectionIn_trans hB hw aleph1In_mem hc (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  have hK {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
      IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β) :=
    fsIter_generic_restrict hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
      (isOrdinal_aleph2In.isTransitive _ hβ) hG
  have hmono {β α : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hα : α ∈ aleph2In M.carrier)
      (hs : β ⊆ α) : (M.extend _ (hK hβ)).carrier ⊆ (M.extend _ (hK hα)).carrier :=
    fsIter_extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα) (ZFSet.mem_insert_of_mem _ hβ) hs
      (hK hβ) (hK hα) (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, fsDomain_mono
        (trans aleph2In_mem hβ) (trans aleph2In_mem hα) hs h.2⟩, h.2⟩⟩)
  constructor
  · rintro ⟨F, hF, hFi, hFs, hFu⟩
    have hww := prod_mem hw hw
    obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf hww (hwi hww
      (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)) hG hF
      (fun f hf ↦ (mem_powersetIn (hsub hww)).mpr ⟨(mem_omegaFunsIn.mp (hFs hf)).1,
        (mem_omegaFunsIn.mp (hFs hf)).2.1⟩) hFi
    obtain ⟨α, hα, hs, h⟩ := hcof β hβ
    obtain ⟨⟨h, hh, hd⟩, -⟩ := h (hK hα)
    obtain ⟨f, hf, hn⟩ := hFu h hh
    exact hn (hd f (mem_omegaFunsIn.mpr ⟨hmono hβ hα hs (hFβ f hf),
       (mem_omegaFunsIn.mp (hFs hf)).2⟩))
  · rintro ⟨F, hF, hFi, hFn, hFc⟩
    obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf rndBinSeqs_mem
      (hwi rndBinSeqs_mem isCountableIn_rndBinSeqs) hG hF
      (fun T hT ↦ (mem_powersetIn rndBinSeqs_mem).mpr ⟨TransitiveModel.trans hF hT,
        (hFn T hT).1⟩) hFi
    obtain ⟨α, hα, hs, h⟩ := hcof β hβ
    obtain ⟨-, c, hc, hd⟩ := h (hK hα)
    obtain ⟨T, hT, hcT⟩ := hFc c hc
    exact hd T (hmono hβ hα hs (hFβ T hT)) (hFn T hT) hcT

/-- In an iteration of Hechler forcing of length `ω₂` neither the bounding number nor the covering
number of the meagre ideal is `ℵ₁`. -/
theorem not_bounding_and_not_meagreCovering {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨E, hEM, hE, hE'⟩ := hs.exists_often hA
  exact not_bounding_and_not_meagreCovering_of_reals M hb hbf hG fun β hβ ↦ ⟨β, hβ, fun _ h ↦ h,
    exists_reals M hb hbf hβ (hbook β hβ).1 (hbook β hβ).2 hEM hE hE' hG⟩

end Iteration

end Hechler

end TopologyByExample.Forcing
