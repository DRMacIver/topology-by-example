/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Homogeneous
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.PartitionLocalization.Meagre
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Homogeneous fat trees

Suppose that the nodes of a level `β'` of a fat tree decide some values, with few possibilities for
each value. By colouring the sets of labels at the levels below `β'`, one after the other from the
top, the labels are thinned out so that every node `t` of length less than `β'` already decides the
values with index less than the length of `t`. This is done in all blocks of a sequence of levels at
the same time, and the exponents of the big sets of labels decrease by one only.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit CreatureQSet
open CreatureQSet.Params

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {E F U X p t σ : ZFSet.{u}} {j m n n₀ : ℕ}

/-- Sets of labels which contain a big set, in terms of the parameters of the model. -/
theorem hasBig_iff (hMV : M ⊆ V) {A : Set ℕ} (hA : ∀ d ∈ A, d < D.N j) :
    D.HasBig j n A ↔ ∃ O ∈ V, ZFSet.pair (zfNat j) (ZFSet.pair (zfNat n) O) ∈ D.β ∧
      nums O ⊆ A := by
  constructor
  · rintro ⟨B, hB, hb⟩
    let O : ZFSet.{u} := ZFSet.sep (fun d ↦ ∃ i ∈ B, d = zfNat i) (zfNat (D.N j))
    have hO : nums O = B := Set.ext fun d ↦ by
      refine ZFSet.mem_sep.trans ⟨fun ⟨_, i, hi, he⟩ ↦ zfNat_injective he ▸ hi, fun hd ↦
        ⟨zfNat_mem_iff.mpr (hA d (hB hd)), d, hd, rfl⟩⟩
    have h : ZFSet.pair (zfNat j) (ZFSet.pair (zfNat n) O) ∈ D.β :=
      (D.mem_β _ _ _).mpr ⟨ZFSet.sep_subset, by rw [hO]; exact hb⟩
    exact ⟨O, oca_snd_mem_of_pair_mem (oca_snd_mem_of_pair_mem (hMV (trans D.β_mem h))), h,
    hO.subset.trans hB⟩
  · rintro ⟨O, -, h, hO⟩
    exact ⟨nums O, hO, ((D.mem_β _ _ _).mp h).2⟩

/-- The labels allowed at a node by a set of pairs. -/
def allowed (p E t : ZFSet.{u}) : Set ℕ := {d | d ∈ nums (lab p t) ∧ ZFSet.pair t (zfNat d) ∈ E}

/-- The labels allowed at `t` are big with exponents smaller by one than those of all labels. -/
def Keeps (D : Params M) (p E t : ZFSet.{u}) : Prop :=
  ∀ n ≤ lh t, Spl D (n + 1) p t → D.HasBig (lh t) n (allowed p E t)

/-- One of the colours of a colouring with few colours gives a set of labels which is big with all
exponents smaller by one. -/
theorem exists_colour (h : Spl D 1 p t) (κ : ℕ → ℕ) (hκ : ∀ d, κ d < Num.C (lh t)) :
    ∃ i, ∀ n ≤ lh t, Spl D (n + 1) p t →
      D.HasBig (lh t) n {d | d ∈ nums (lab p t) ∧ κ d = i} := by
  classical
  let P (n : ℕ) : Prop := Spl D (n + 1) p t
  let m := Nat.findGreatest P (lh t)
  have hm : Spl D (m + 1) p t := Nat.findGreatest_spec (P := P) (Nat.zero_le _) h
  obtain ⟨O, hO, hb⟩ := hm
  obtain ⟨i, -, O', hO', hb'⟩ := hb.colour (fun i ↦ {d | κ d = i}) fun d _ ↦ ⟨κ d, hκ d, rfl⟩
  exact ⟨i, fun n hn hs ↦ ⟨O', fun d hd ↦ ⟨hO (hO' hd).1, (hO' hd).2⟩,
    hb'.mono (Nat.le_findGreatest (P := P) hn hs)⟩⟩

/-- In a block of levels there is a homogeneous assignment. -/
private theorem exists_block_assignment (hp : IsFat D V p) {b : ℕ → ℕ} {β₀ β β' : ℕ}
    (hU : ∀ v i x, ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U → x ∈ slice F i)
    (hF : ∀ i, (slice F i).encard ≤ b i) (hF0 : ∀ i, (slice F i).Nonempty)
    (hC : ∀ j, β₀ ≤ j → ∏ i ∈ Finset.range j, b i ≤ Num.C j)
    (hbig : ∀ t ∈ p, β₀ ≤ lh t → Spl D 1 p t) (hβ : β₀ ≤ β) :
    ∃ E ∈ powersetIn V (ZFSet.prod p ZFSet.omega), ∀ t ∈ p, β ≤ lh t → lh t < β' →
      Keeps D p E t ∧ ∀ i < lh t, DecidedAt U p β' i → Constant U F p β' (sectionOf E) t i := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hpV := hp.mem
  have hpt := hp.tree
  obtain ⟨O, hO⟩ := hpt.exists_homogeneous (β := β) (β' := β') hU hF hF0
    (G := fun t O ↦ (∀ x ∈ O, ∃ d ∈ nums (lab p t), x = zfNat d) ∧
      ∀ n ≤ lh t, Spl D (n + 1) p t → D.HasBig (lh t) n (nums O)) fun t ht h1 _ κ hκ ↦ by
      have h2 := hbig t ht (by omega)
      obtain ⟨i, hi⟩ := exists_colour h2 κ fun d ↦ (hκ d).trans_le (hC _ (by omega))
      let O := ZFSet.sep (fun x ↦ ∃ d, κ d = i ∧ x = zfNat d) (lab p t)
      have hO {d : ℕ} : d ∈ nums O ↔ d ∈ nums (lab p t) ∧ κ d = i := by
        refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨fun ⟨d', h, he⟩ ↦
          zfNat_injective he ▸ h, fun h ↦ ⟨d, h, rfl⟩⟩)
      have hOe : nums O = {d | d ∈ nums (lab p t) ∧ κ d = i} := Set.ext fun _ ↦ hO
      refine ⟨O, ⟨fun x hx ↦ ?_, fun n hn hs ↦ hOe ▸ hi n hn hs⟩, ?_, fun d hd d' hd' ↦
        (hO.mp hd).2.trans (hO.mp hd').2.symm⟩
      · obtain ⟨h3, d, -, rfl⟩ := ZFSet.mem_sep.mp hx
        exact ⟨d, h3, rfl⟩
      · exact hOe ▸ hasBig_nonempty (hi 0 (Nat.zero_le _) h2)
  have hfin : {z | ∃ t ∈ p, lh t < β' ∧ ∃ d : ℕ, d < D.N (lh t) ∧ d ∈ nums (O t) ∧
      z = ZFSet.pair t (zfNat d)}.Finite := by
    have h1 : (⋃ j ∈ Set.Iio β', {t | t ∈ D.full ∧ lh t = j}).Finite :=
      (Set.finite_lt_nat β').biUnion fun j _ ↦ D.finite_level j
    refine (h1.biUnion fun t _ ↦ (Set.finite_lt_nat (D.N (lh t))).image
      fun d ↦ ZFSet.pair t (zfNat d)).subset ?_
    rintro _ ⟨t, ht, hl, d, hd, -, rfl⟩
    exact Set.mem_iUnion₂.mpr ⟨t, Set.mem_iUnion₂.mpr ⟨lh t, hl, hpt.sub ht, rfl⟩, d, hd, rfl⟩
  obtain ⟨E, hEV, hE⟩ := PartitionForcing.finite_mem hfin fun z ⟨t, ht, _, d, _, _, hz⟩ ↦
    hz ▸ pair_mem (trans hpV ht) (zfNat_mem d)
  have hEi {t : ZFSet.{u}} (ht : t ∈ p) (h1 : β ≤ lh t) (h2 : lh t < β') {d : ℕ} :
      ZFSet.pair t (zfNat d) ∈ E ↔ d ∈ nums (O t) := by
    refine (hE _).trans ⟨?_, fun hx ↦ ?_⟩
    · rintro ⟨_, _, _, d, _, hd, he⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      exact zfNat_injective he' ▸ hd
    · obtain ⟨d', hd', he⟩ := (hO t ht h1 h2).1.1 _ hx
      obtain rfl := zfNat_injective he
      exact ⟨t, ht, h2, d, lt_of_lab hpt.sub ht hd', hx, rfl⟩
  refine ⟨E, (mem_powersetIn (prod_mem hpV hω)).mpr ⟨hEV, fun z hz ↦ ?_⟩, fun t ht h1 h2 ↦ ?_⟩
  · obtain ⟨t, ht, -, d, -, -, rfl⟩ := (hE z).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ht, zfNat_mem_omega d⟩
  · obtain ⟨⟨h3, h4⟩, h5⟩ := hO t ht h1 h2
    refine ⟨fun n hn hs ↦ hasBig_mono (h4 n hn hs) le_rfl fun d hd ↦ ?_, fun i hi hd ↦ ?_⟩
    · obtain ⟨d', hd', he⟩ := h3 _ hd
      exact ⟨zfNat_injective he ▸ hd', (hEi ht h1 h2).mpr hd⟩
    obtain ⟨x, hx, h⟩ := h5 i hi hd
    refine ⟨x, hx, fun v hv hvl htv hf ↦ h v hv hvl htv fun r hr htr d hdv ↦ ?_⟩
    have h5 := lh_mono (snoc_mem_finSeqs (hpt.seq hr) (zfNat_mem_omega d)) (hpt.seq hv) hdv
    have h6 := lh_mono (hpt.seq ht) (hpt.seq hr) htr
    rw [lh_snoc (hpt.seq hr)] at h5
    exact (hEi hr (by omega) (by omega)).mp (mem_sectionOf.mp (hf r hr htr d hdv))

/-- **Homogeneous conditions.** Let `s` be an increasing sequence of levels of the model. A fat
tree with big sets of labels contains one in which each node `t` with length between `s n` and
`s (n + 1)` decides the values which have index less than the length of `t` and are decided by all
nodes of length `s (n + 1)`. -/
theorem IsFat.exists_pass (hp : IsFat D V p) (hMV : M ⊆ V) (hXV : X ∈ V) (hUV : U ∈ V)
    {b s : ℕ → ℕ} (hσ : Width V s σ) (hs : StrictMono s)
    (hU : ∀ v i x, ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U → x ∈ slice F i)
    (hF : ∀ i, (slice F i).encard ≤ b i) (hF0 : ∀ i, (slice F i).Nonempty)
    (hFX : ∀ i, ∀ x ∈ slice F i, x ∈ X)
    (hC : ∀ j, s 0 ≤ j → ∏ i ∈ Finset.range j, b i ≤ Num.C j) (hn₀ : n₀ ≤ s 0)
    (hbig : ∀ t ∈ p, s 0 ≤ lh t → Spl D (n₀ + 1) p t) :
    ∃ q, IsFat D V q ∧ q ⊆ p ∧ (∀ t ∈ q, s 0 ≤ lh t → Spl D n₀ q t) ∧
      ∀ n, ∀ t ∈ q, s n ≤ lh t → lh t < s (n + 1) → ∀ i < lh t, DecidedAt U p (s (n + 1)) i →
        ∃ x, ∀ v ∈ q, lh v = s (n + 1) → t ⊆ v → ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hσV := hσ.mem
  have hpV := hp.mem
  have hβV := hMV D.β_mem
  have hpt := hp.tree
  have hsV : zfNat.{u} (s 0) ∈ V := zfNat_mem _
  let 𝓔 := powersetIn V (ZFSet.prod p ZFSet.omega)
  have h𝓔V : 𝓔 ∈ V := powersetIn_mem (prod_mem hpV hω)
  let P (n E : ZFSet.{u}) : Prop :=
    ∀ β ∈ ZFSet.omega.{u}, ∀ β' ∈ ZFSet.omega.{u}, ZFSet.pair n β ∈ σ →
      ZFSet.pair (insert n n) β' ∈ σ → ∀ t ∈ p, β ⊆ dom t → dom t ∈ β' →
      (∀ m ∈ ZFSet.omega.{u}, m ⊆ dom t →
        (∃ O ∈ V, ZFSet.pair (dom t) (ZFSet.pair (insert m m) O) ∈ D.β ∧ ∀ d ∈ O, snoc t d ∈ p) →
        ∃ O ∈ V, ZFSet.pair (dom t) (ZFSet.pair m O) ∈ D.β ∧
          ∀ d ∈ ZFSet.omega.{u}, d ∈ O → snoc t d ∈ p ∧ ZFSet.pair t d ∈ E) ∧
      ∀ i ∈ dom t, (∀ v ∈ p, dom v = β' → ∃ x ∈ X, ZFSet.pair v (ZFSet.pair i x) ∈ U) →
        ∃ x ∈ X, ∀ v ∈ p, dom v = β' → t ⊆ v →
          (∀ r ∈ p, t ⊆ r → ∀ d ∈ ZFSet.omega.{u}, snoc r d ⊆ v → ZFSet.pair r d ∈ E) →
            ZFSet.pair v (ZFSet.pair i x) ∈ U
  have hPd : Definable2 V P := by
    unfold P
    zfdef [definable_snoc]
    all_goals exact snoc_mem_model
  -- The meaning of the property.
  have hP {E : ZFSet.{u}} (n : ℕ) : P (zfNat n) E ↔
      ∀ t ∈ p, s n ≤ lh t → lh t < s (n + 1) → Keeps D p E t ∧
        ∀ i < lh t, DecidedAt U p (s (n + 1)) i → ∃ x ∈ X, ∀ v ∈ p, lh v = s (n + 1) → t ⊆ v →
          Follows p (sectionOf E) t v → ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U := by
    have hdl {v : ZFSet.{u}} (hv : v ∈ p) {k : ℕ} : dom v = zfNat k ↔ lh v = k := by
      rw [dom_eq (hpt.seq hv), zfNat_injective.eq_iff]
    have hkeep {t : ZFSet.{u}} (ht : t ∈ p) : (∀ m ∈ ZFSet.omega.{u}, m ⊆ dom t →
        (∃ O ∈ V, ZFSet.pair (dom t) (ZFSet.pair (insert m m) O) ∈ D.β ∧ ∀ d ∈ O, snoc t d ∈ p) →
        ∃ O ∈ V, ZFSet.pair (dom t) (ZFSet.pair m O) ∈ D.β ∧
          ∀ d ∈ ZFSet.omega.{u}, d ∈ O → snoc t d ∈ p ∧ ZFSet.pair t d ∈ E) ↔ Keeps D p E t := by
      have hA (n : ℕ) : D.HasBig (lh t) n (allowed p E t) ↔ ∃ O ∈ V,
          ZFSet.pair (dom t) (ZFSet.pair (zfNat n) O) ∈ D.β ∧
            ∀ d ∈ ZFSet.omega.{u}, d ∈ O → snoc t d ∈ p ∧ ZFSet.pair t d ∈ E := by
        have hlt : ∀ d ∈ allowed p E t, d < D.N (lh t) := fun d hd ↦ lt_of_lab hpt.sub ht hd.1
        rw [hasBig_iff hMV hlt, dom_eq (hpt.seq ht)]
        refine exists_congr fun O ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun h d hd hdO ↦ ?_, fun h d hd ↦ ?_⟩
        · obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
          exact ⟨mem_nums_lab.mp (h hdO).1, (h hdO).2⟩
        · obtain ⟨h1, h2⟩ := h _ (zfNat_mem_omega d) hd
          exact ⟨mem_nums_lab.mpr h1, h2⟩
      have hS (n : ℕ) : Spl D (n + 1) p t ↔ ∃ O ∈ V, ZFSet.pair (dom t)
          (ZFSet.pair (insert (zfNat n) (zfNat n)) O) ∈ D.β ∧ ∀ d ∈ O, snoc t d ∈ p :=
        spl_iff hMV hpt ht
      constructor
      · intro h n hn hs
        exact (hA n).mpr (h _ (zfNat_mem_omega n)
          (dom_eq (hpt.seq ht) ▸ zfNat_subset_iff.mpr hn) ((hS n).mp hs))
      · intro h m hm hmt hs
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        rw [dom_eq (hpt.seq ht), zfNat_subset_iff] at hmt
        exact (hA m).mp (h m hmt ((hS m).mpr hs))
    have hfol {t v : ZFSet.{u}} : (∀ r ∈ p, t ⊆ r → ∀ d ∈ ZFSet.omega.{u}, snoc r d ⊆ v →
        ZFSet.pair r d ∈ E) ↔ Follows p (sectionOf E) t v := by
      refine forall₂_congr fun r hr ↦ imp_congr_right fun _ ↦ ⟨fun h d hd ↦
        mem_sectionOf.mpr (h _ (zfNat_mem_omega d) hd), fun h d hd hdv ↦ ?_⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      exact mem_sectionOf.mp (h d hdv)
    have hdec {i : ℕ} : (∀ v ∈ p, dom v = zfNat (s (n + 1)) →
        ∃ x ∈ X, ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U) ↔ DecidedAt U p (s (n + 1)) i := by
      refine forall₂_congr fun v hv ↦ imp_congr (hdl hv) ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩,
        fun ⟨x, h⟩ ↦ ⟨x, hFX i x (hU _ _ _ h), h⟩⟩
    have hcst {t x : ZFSet.{u}} {i : ℕ} : (∀ v ∈ p, dom v = zfNat (s (n + 1)) → t ⊆ v →
        (∀ r ∈ p, t ⊆ r → ∀ d ∈ ZFSet.omega.{u}, snoc r d ⊆ v → ZFSet.pair r d ∈ E) →
          ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U) ↔ ∀ v ∈ p, lh v = s (n + 1) → t ⊆ v →
          Follows p (sectionOf E) t v → ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U :=
      forall₂_congr fun v hv ↦ imp_congr (hdl hv) (imp_congr_right fun _ ↦
        imp_congr hfol Iff.rfl)
    constructor
    · intro h t ht h1 h2
      obtain ⟨h0, h3⟩ := h _ (zfNat_mem_omega (s n)) _
        (zfNat_mem_omega (s (n + 1))) (hσ.val n) (hσ.val (n + 1)) t ht
        (dom_eq (hpt.seq ht) ▸ zfNat_subset_iff.mpr h1) (dom_eq (hpt.seq ht) ▸ zfNat_mem_iff.mpr h2)
      refine ⟨(hkeep ht).mp h0, fun i hi hd ↦ ?_⟩
      obtain ⟨x, hx, h4⟩ := h3 _ (dom_eq (hpt.seq ht) ▸ zfNat_mem_iff.mpr hi) (hdec.mpr hd)
      exact ⟨x, hx, hcst.mp h4⟩
    · intro h β _ β' _ hβ hβ' t ht h1 h2
      obtain rfl := (isFunction_of_isFunc hσ.func).2 _ _ _ hβ (hσ.val n)
      obtain rfl := (isFunction_of_isFunc hσ.func).2 _ _ _ hβ' (hσ.val (n + 1))
      have hdt := dom_eq (hpt.seq ht)
      obtain ⟨h3, h4⟩ := h t ht (zfNat_subset_iff.mp (hdt ▸ h1)) (zfNat_mem_iff.mp (hdt ▸ h2))
      refine ⟨(hkeep ht).mpr h3, fun i hi hd ↦ ?_⟩
      rw [hdt] at hi
      obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
      obtain ⟨x, hx, h5⟩ := h4 i hi' (hdec.mp hd)
      exact ⟨x, hx, hcst.mpr h5⟩
  have hbig1 (t) (ht : t ∈ p) (hl : s 0 ≤ lh t) : Spl D 1 p t := (hbig t ht hl).mono (by omega)
  have hex : ∀ n ∈ ZFSet.omega.{u}, ∃ E ∈ 𝓔, P n E := fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨E, hE, h⟩ := exists_block_assignment hp hU hF hF0 hC hbig1
      (β := s n) (β' := s (n + 1)) (hs.monotone (Nat.zero_le n))
    exact ⟨E, hE, (hP n).mpr fun t ht h1 h2 ↦ (h t ht h1 h2).imp_right fun h i hi hd ↦
      (h i hi hd).imp fun x hx ↦ ⟨hFX i x hx.1, hx.2⟩⟩
  obtain ⟨Λ, hΛ, hΛf, hΛP⟩ := exists_selector_of_definable hω h𝓔V hPd hex
  let E (n : ℕ) := apply Λ (zfNat n)
  have hEm (n : ℕ) : E n ∈ 𝓔 := apply_mem_codomain hΛf (zfNat_mem_omega n)
  have hE (n : ℕ) := (hP n).mp (hΛP _ (zfNat_mem_omega n))
  let Φ := ZFSet.pairSep (fun t d ↦ dom t ∈ zfNat (s 0) ∨
    ∃ n ∈ ZFSet.omega.{u}, ∃ β ∈ ZFSet.omega.{u}, ∃ β' ∈ ZFSet.omega.{u}, ZFSet.pair n β ∈ σ ∧
      ZFSet.pair (insert n n) β' ∈ σ ∧ β ⊆ dom t ∧ dom t ∈ β' ∧
        ∃ E ∈ 𝓔, ZFSet.pair n E ∈ Λ ∧ ZFSet.pair t d ∈ E) p ZFSet.omega
  have hΦV : Φ ∈ V := pairSep_mem (by zfdef) hpV hω
  have hΦ {t : ZFSet.{u}} (ht : t ∈ p) {d : ℕ} : ZFSet.pair t (zfNat d) ∈ Φ ↔ lh t < s 0 ∨
      ∃ n, s n ≤ lh t ∧ lh t < s (n + 1) ∧ ZFSet.pair t (zfNat d) ∈ E n := by
    have hdt := dom_eq (hpt.seq ht)
    have happ {n E' : ZFSet.{u}} (h : ZFSet.pair n E' ∈ Λ) : E' = apply Λ n :=
      (apply_eq_of_mem (isFunction_of_isFunc hΛf) h).symm
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rcases h with h | ⟨n, hn, β, -, β', -, hβ, hβ', h1, h2, E', -, hE', hz⟩
      · exact .inl (zfNat_mem_iff.mp (hdt ▸ h))
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := (isFunction_of_isFunc hσ.func).2 _ _ _ hβ (hσ.val n)
      obtain rfl := (isFunction_of_isFunc hσ.func).2 _ _ _ hβ' (hσ.val (n + 1))
      exact .inr ⟨n, zfNat_subset_iff.mp (hdt ▸ h1), zfNat_mem_iff.mp (hdt ▸ h2),
        (happ hE').subset hz⟩
    · refine fun h ↦ ⟨t, ht, _, zfNat_mem_omega d, rfl,
        h.imp (fun h ↦ hdt ▸ zfNat_mem_iff.mpr h) ?_⟩
      rintro ⟨n, h1, h2, hz⟩
      refine ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega (s n), _, zfNat_mem_omega (s (n + 1)),
        hσ.val n, hσ.val (n + 1), ?_, ?_, _, hEm n, ?_, hz⟩
      · exact hdt ▸ zfNat_subset_iff.mpr h1
      · exact hdt ▸ zfNat_mem_iff.mpr h2
      · exact pair_apply_mem (isFunction_of_isFunc hΛf) ((dom_eq_of_isFunc hΛf).symm ▸
          zfNat_mem_omega n)
  have hblock {t : ZFSet.{u}} (ht : t ∈ p) {n : ℕ} (h1 : s n ≤ lh t) (h2 : lh t < s (n + 1))
      {d : ℕ} : ZFSet.pair t (zfNat d) ∈ Φ ↔ ZFSet.pair t (zfNat d) ∈ E n := by
    have h0 := hs.monotone (Nat.zero_le n)
    rw [hΦ ht]
    refine ⟨fun h ↦ ?_, fun h ↦ .inr ⟨n, h1, h2, h⟩⟩
    obtain ⟨m, h3, h4, h⟩ := h.resolve_left (by omega)
    obtain rfl : n = m := le_antisymm (block_le hs h1 h4) (block_le hs h3 h2)
    exact h
  obtain ⟨hq, -, hqb⟩ := isFat_prune (k := s 0) hp hΦV (fun t ht hl d _ ↦ (hΦ ht).mpr (.inl hl))
    hbig1 fun t ht hl m hm hs' ↦ by
      obtain ⟨n, h1, h2⟩ := exists_block hs hl
      exact hasBig_mono ((hE n t ht h1 h2).1 m hm hs') le_rfl fun d hd ↦
        ⟨hd.1, (hblock ht h1 h2).mpr hd.2⟩
  refine ⟨_, hq, fun _ h ↦ prune_sub h, fun t ht hl ↦ hqb t ht hl n₀ (by omega)
    (hbig t (prune_sub ht) hl), fun n t ht h1 h2 i hi hd ↦ ?_⟩
  have htp := prune_sub ht
  obtain ⟨x, -, hx⟩ := (hE n t htp h1 h2).2 i hi hd
  refine ⟨x, fun v hv hvl htv ↦ hx v (prune_sub hv) hvl htv fun r hr htr d hdv ↦ ?_⟩
  have hrs := hpt.seq hr
  have hsn : snoc r (zfNat d) ∈ natSeqs.{u} := snoc_mem_finSeqs hrs (zfNat_mem_omega d)
  have h3 := lh_mono hsn (hpt.seq (prune_sub hv)) hdv
  have h4 := lh_mono (hpt.seq htp) hrs htr
  rw [lh_snoc hrs] at h3
  exact mem_sectionOf.mpr ((hblock hr (by omega) (by omega)).mp
    ((ZFSet.mem_sep.mp hv).2 r hr _ (zfNat_mem_omega d) hdv))

end TopologyByExample.Forcing.PartitionLocalization
