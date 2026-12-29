/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Thin
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Homogeneous assignments

Suppose that the nodes of a level `β'` of a tree decide some values, with few possibilities for each
value. By colouring the sets of labels at the levels below `β'`, one after the other from the top,
the labels are thinned out so that every node `t` of length less than `β'` already decides the
values with index less than the length of `t`. This is done in all blocks of a sequence of levels
at the same time, and a mixture of the assignments gives a condition.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace Params

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M} {T Y X p U F σ : ZFSet.{u}}
  {n₀ : ℕ}

/-- Colouring numbers by the values of finitely many functions with few possible values. -/
private theorem exists_code {b : ℕ → ℕ} (hF : ∀ i, (slice F i).encard ≤ b i) (j : ℕ)
    (w : ℕ → ℕ → ZFSet.{u}) (hw : ∀ d i, w d i ∈ slice F i) :
    ∃ κ : ℕ → ℕ, (∀ d, κ d < ∏ i ∈ Finset.range j, b i) ∧
      ∀ d d', κ d = κ d' → ∀ i < j, w d i = w d' i := by
  classical
  have hfin (i : ℕ) : (slice F i).Finite := Set.finite_of_encard_le_coe (hF i)
  let Z : Finset (Fin j → ZFSet.{u}) := Fintype.piFinset fun i ↦ (hfin i).toFinset
  have hZ (d : ℕ) : (fun i : Fin j ↦ w d i) ∈ Z :=
    Fintype.mem_piFinset.mpr fun i ↦ (hfin i).mem_toFinset.mpr (hw d i)
  have hcard : Z.card ≤ ∏ i ∈ Finset.range j, b i := by
    rw [Fintype.card_piFinset, ← Fin.prod_univ_eq_prod_range]
    refine Finset.prod_le_prod fun i _ ↦ ?_
    have := hF i
    rw [(hfin i).encard_eq_coe_toFinset_card] at this
    exact_mod_cast this
  refine ⟨fun d ↦ Z.equivFin ⟨_, hZ d⟩, fun d ↦ (Fin.is_lt _).trans_le hcard, fun d d' h i hi ↦ ?_⟩
  exact congrFun (Subtype.ext_iff.mp (Z.equivFin.injective (Fin.ext h))) ⟨i, hi⟩

/-- The node `v` uses the labels `O` from the node `t` on. -/
def Follows (p : ZFSet.{u}) (O : ZFSet.{u} → ZFSet.{u}) (t v : ZFSet.{u}) : Prop :=
  ∀ s ∈ p, t ⊆ s → ∀ d : ℕ, snoc s (zfNat d) ⊆ v → d ∈ nums (O s)

/-- The value with index `i` is constant for the nodes of length `β'` which use the labels `O` from
the node `t` on. -/
def Constant (U F p : ZFSet.{u}) (β' : ℕ) (O : ZFSet.{u} → ZFSet.{u}) (t : ZFSet.{u}) (i : ℕ) :
    Prop :=
  ∃ x ∈ slice F i, ∀ v ∈ p, lh v = β' → t ⊆ v → Follows p O t v →
    ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U

/-- The value with index `i` is decided by all nodes of length `β'`. -/
def DecidedAt (U p : ZFSet.{u}) (β' i : ℕ) : Prop :=
  ∀ v ∈ p, lh v = β' → ∃ x, ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U

/-- **Homogeneous labels.** If the sets of labels can be thinned out for colourings with few
colours, then all nodes of length less than `β'` decide the values with index less than their
length. -/
theorem IsTree.exists_homogeneous (hp : D.IsTree p) {b : ℕ → ℕ} {β β' : ℕ}
    (hU : ∀ v i x, ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U → x ∈ slice F i)
    (hF : ∀ i, (slice F i).encard ≤ b i) (hF0 : ∀ i, (slice F i).Nonempty)
    {G : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ t ∈ p, β ≤ lh t → lh t < β' → ∀ κ : ℕ → ℕ,
      (∀ d, κ d < ∏ i ∈ Finset.range (lh t), b i) →
        ∃ O, G t O ∧ (nums O).Nonempty ∧ ∀ d ∈ nums O, ∀ d' ∈ nums O, κ d = κ d') :
    ∃ O : ZFSet.{u} → ZFSet.{u}, ∀ t ∈ p, β ≤ lh t → lh t < β' → G t (O t) ∧
      ∀ i < lh t, DecidedAt U p β' i → Constant U F p β' O t i := by
  classical
  suffices key : ∀ k, ∃ O : ZFSet.{u} → ZFSet.{u}, ∀ t ∈ p, β ≤ lh t → lh t ≤ β' → β' ≤ lh t + k →
      (lh t < β' → G t (O t)) ∧ ∀ i < lh t, DecidedAt U p β' i → Constant U F p β' O t i by
    obtain ⟨O, hO⟩ := key β'
    exact ⟨O, fun t ht h1 h2 ↦ ⟨(hO t ht h1 h2.le (by omega)).1 h2,
      (hO t ht h1 h2.le (by omega)).2⟩⟩
  intro k
  induction k with
  | zero =>
    refine ⟨fun _ ↦ ∅, fun t ht h1 h2 h3 ↦ ⟨fun h4 ↦ by omega, fun i hi hd ↦ ?_⟩⟩
    obtain ⟨x, hx⟩ := hd t ht (by omega)
    refine ⟨x, hU _ _ _ hx, fun v hv hvl htv _ ↦ ?_⟩
    exact eq_of_lh (hp.seq ht) (hp.seq hv) htv (by omega) ▸ hx
  | succ k ih =>
    obtain ⟨O, hO⟩ := ih
    -- The values decided by the nodes of the next level.
    have hw (s : ZFSet.{u}) : ∃ w : ℕ → ZFSet.{u}, (∀ i, w i ∈ slice F i) ∧
        (s ∈ p → β ≤ lh s → lh s ≤ β' → β' ≤ lh s + k → ∀ i < lh s, DecidedAt U p β' i →
          ∀ v ∈ p, lh v = β' → s ⊆ v → Follows p O s v →
            ZFSet.pair v (ZFSet.pair (zfNat i) (w i)) ∈ U) := by
      have key (i : ℕ) : ∃ x ∈ slice F i, s ∈ p → β ≤ lh s → lh s ≤ β' → β' ≤ lh s + k → i < lh s →
          DecidedAt U p β' i → ∀ v ∈ p, lh v = β' → s ⊆ v → Follows p O s v →
            ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U := by
        by_cases hc : s ∈ p ∧ β ≤ lh s ∧ lh s ≤ β' ∧ β' ≤ lh s + k ∧ i < lh s ∧ DecidedAt U p β' i
        · obtain ⟨x, hx, h⟩ := (hO s hc.1 hc.2.1 hc.2.2.1 hc.2.2.2.1).2 i hc.2.2.2.2.1 hc.2.2.2.2.2
          exact ⟨x, hx, fun _ _ _ _ _ _ ↦ h⟩
        · obtain ⟨x, hx⟩ := hF0 i
          exact ⟨x, hx, fun h1 h2 h3 h4 h5 h6 ↦ (hc ⟨h1, h2, h3, h4, h5, h6⟩).elim⟩
      choose w hw hw' using key
      exact ⟨w, hw, fun h1 h2 h3 h4 i hi hd ↦ hw' i h1 h2 h3 h4 hi hd⟩
    choose w hw hwU using hw
    have hN (t : ZFSet.{u}) : ∃ O', t ∈ p → β ≤ lh t → lh t < β' → G t O' ∧ (nums O').Nonempty ∧
        ∀ d ∈ nums O', ∀ d' ∈ nums O', ∀ i < lh t,
          w (snoc t (zfNat d)) i = w (snoc t (zfNat d')) i := by
      by_cases hc : t ∈ p ∧ β ≤ lh t ∧ lh t < β'
      · obtain ⟨κ, hκ, hκw⟩ := exists_code hF (lh t) (fun d ↦ w (snoc t (zfNat d))) fun d ↦ hw _
        obtain ⟨O', h1, h2, h3⟩ := h t hc.1 hc.2.1 hc.2.2 κ hκ
        exact ⟨O', fun _ _ _ ↦ ⟨h1, h2, fun d hd d' hd' ↦ hκw _ _ (h3 d hd d' hd')⟩⟩
      · exact ⟨∅, fun h1 h2 h3 ↦ (hc ⟨h1, h2, h3⟩).elim⟩
    choose N hN using hN
    let O' (t : ZFSet.{u}) := if β' = lh t + (k + 1) then N t else O t
    have hO' {t v : ZFSet.{u}} (ht : t ∈ p) (hl : β' ≤ lh t + k) (hv : Follows p O' t v) :
        Follows p O t v := fun s hs hts d hd ↦ by
      have := lh_mono (hp.seq ht) (hp.seq hs) hts
      have h' := hv s hs hts d hd
      rwa [show O' s = O s from ite_eq_right (by omega)] at h'
    refine ⟨O', fun t ht h1 h2 h3 ↦ ?_⟩
    by_cases hl : β' ≤ lh t + k
    · obtain ⟨h4, h5⟩ := hO t ht h1 h2 hl
      refine ⟨fun h ↦ ?_, fun i hi hd ↦ ?_⟩
      · rw [show O' t = O t from ite_eq_right (by omega)]
        exact h4 h
      · obtain ⟨x, hx, h⟩ := h5 i hi hd
        exact ⟨x, hx, fun v hv hvl htv hf ↦ h v hv hvl htv (hO' ht hl hf)⟩
    · have he : β' = lh t + (k + 1) := by omega
      obtain ⟨h4, ⟨d₀, hd₀⟩, h6⟩ := hN t ht h1 (by omega)
      have hOt : O' t = N t := ite_eq_left he
      refine ⟨fun _ ↦ hOt ▸ h4, fun i hi hd ↦ ⟨w (snoc t (zfNat d₀)) i, hw _ i,
        fun v hv hvl htv hf ↦ ?_⟩⟩
      obtain ⟨s, hs, hsv, hsl⟩ := exists_cut (n := lh t + 1) (hp.seq hv) (by omega)
      have hsp := hp.down v hv s hs hsv
      obtain ⟨r, hr, d, rfl, hrl⟩ := exists_last hs (by omega)
      have hts : t ⊆ snoc r (zfNat d) :=
        sub_of_lh (hp.seq ht) hs (hp.seq hv) htv hsv (by omega)
      obtain rfl : t = r := by
        rcases (sub_snoc_iff (hp.seq ht) hr).mp hts with h | h
        · exact eq_of_lh (hp.seq ht) hr h (by omega)
        · have := congrArg lh h
          omega
      have hdN := hf t ht (fun _ h ↦ h) d hsv
      rw [hOt] at hdN
      rw [h6 d₀ hd₀ d hdN i hi]
      exact hwU _ hsp (by omega) (by omega) (by omega) i (by omega) hd v hv hvl hsv
        (hO' hsp (by omega) fun s' hs' h ↦ hf s' hs' fun _ hx ↦ h (hts hx))

/-- In a block of levels there is a homogeneous assignment, for each set `c` of indices. -/
theorem IsCond.exists_block_assignment (hp : D.IsCond T Y p) (hpV : p ∈ V)
    {b : ℕ → ℕ} {β₀ β β' : ℕ} {a c : ZFSet.{u}}
    (hU : ∀ v i x, ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U → x ∈ slice F i)
    (hF : ∀ i, (slice F i).encard ≤ b i) (hF0 : ∀ i, (slice F i).Nonempty)
    (hC : ∀ j, β₀ ≤ j → zfNat j ∈ T → ∏ i ∈ Finset.range j, b i ≤ Num.C j)
    (hbig : ∀ t ∈ p, β₀ ≤ lh t → zfNat (lh t) ∈ T →
      D.HasBig (lh t) (n₀ + 1) (D.rightOn Y a (lh t) (nums (lab p t))))
    (hβ : β₀ ≤ β) :
    ∃ E ∈ powersetIn V (ZFSet.prod p ZFSet.omega), ∀ t ∈ p, β ≤ lh t → lh t < β' →
      ThinAt D (fun _ _ ↦ True) T Y p a n₀ c t (sectionOf E t) ∧
      ∀ i < lh t, DecidedAt U p β' i → Constant U F p β' (sectionOf E) t i := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hpt := hp.tree
  obtain ⟨O, hO⟩ := hpt.exists_homogeneous (β := β) (β' := β') hU hF hF0
    (G := ThinAt D (fun _ _ ↦ True) T Y p a n₀ c) fun t ht h1 _ κ hκ ↦ by
      obtain ⟨O, -, h⟩ := exists_thinAt (D := D) (T := T) (n₀ := n₀) (a := a) (b := c)
        (𝓗 := fun _ O ↦ ∀ d ∈ nums O, ∀ d' ∈ nums O, κ d = κ d') hpt hpV ht
        (hbig t ht (by omega)) (fun _ O _ hO ⟨x, hx⟩ ↦ by
          refine ⟨{x}, fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hx, ⟨x, ZFSet.mem_singleton.mpr rfl⟩,
            fun d hd d' hd' ↦ ?_⟩
          exact congrArg κ (zfNat_injective
            ((ZFSet.mem_singleton.mp hd).trans (ZFSet.mem_singleton.mp hd').symm)))
        fun hjT m _ O hOV _ hb ↦ by
          obtain ⟨i, -, O', hO', hb'⟩ := hb.colour (fun i ↦ {d | κ d = i})
            fun d _ ↦ ⟨κ d, (hκ d).trans_le (hC _ (by omega) hjT), rfl⟩
          let O₁ := ZFSet.sep (fun d ↦ ∃ k ∈ O', d = zfNat k) O
          have hO₁ : nums O₁ = O' := Set.ext fun d ↦ ZFSet.mem_sep.trans
            ⟨fun ⟨_, k, hk, he⟩ ↦ zfNat_injective he ▸ hk, fun hd ↦ ⟨(hO' hd).1, d, hd, rfl⟩⟩
          exact ⟨O₁, ZFSet.sep_subset, hO₁ ▸ hb', fun d hd d' hd' ↦
            (hO' (hO₁ ▸ hd)).2.trans (hO' (hO₁ ▸ hd')).2.symm⟩
      obtain ⟨x, hx⟩ := h.ne
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp (h.sub hx)).1
      exact ⟨O, { h with thin := trivial }, ⟨d, hx⟩, h.thin⟩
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
  have hsec {t : ZFSet.{u}} (ht : t ∈ p) (h1 : β ≤ lh t) (h2 : lh t < β') : sectionOf E t =
    O t := by
    refine ZFSet.ext fun x ↦ mem_sectionOf.trans ((hE _).trans ⟨?_, fun hx ↦ ?_⟩)
    · rintro ⟨_, _, _, d, _, hd, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hd
    · have hx' := (hO t ht h1 h2).1.sub hx
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hx').1
      exact ⟨t, ht, h2, d, lt_of_lab hpt.sub ht hx', hx, rfl⟩
  refine ⟨E, (mem_powersetIn (prod_mem hpV hω)).mpr ⟨hEV, fun z hz ↦ ?_⟩, fun t ht h1 h2 ↦ ?_⟩
  · obtain ⟨t, ht, -, d, -, -, rfl⟩ := (hE z).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ht, zfNat_mem_omega d⟩
  · obtain ⟨h3, h4⟩ := hO t ht h1 h2
    refine ⟨(hsec ht h1 h2).symm ▸ h3, fun i hi hd ↦ ?_⟩
    obtain ⟨x, hx, h⟩ := h4 i hi hd
    refine ⟨x, hx, fun v hv hvl htv hf ↦ h v hv hvl htv fun r hr htr d hdv ↦ ?_⟩
    have h5 := lh_mono (snoc_mem_finSeqs (hpt.seq hr) (zfNat_mem_omega d)) (hpt.seq hv) hdv
    have h6 := lh_mono (hpt.seq ht) (hpt.seq hr) htr
    rw [lh_snoc (hpt.seq hr)] at h5
    exact hsec hr (by omega) (by omega) ▸ hf r hr htr d hdv

/-- **Homogeneous conditions.** Let `s` be an increasing sequence of levels of the model. A
condition with big sets of labels has a smaller one in which each node `t` with length between
`s n` and `s (n + 1)` decides the values which have index less than the length of `t` and are
decided by all nodes of length `s (n + 1)`. -/
theorem IsCond.exists_pass (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (hXV : X ∈ V) (hUV : U ∈ V) {b s : ℕ → ℕ} (hσ : Width V s σ)
    (hs : StrictMono s)
    (hU : ∀ v i x, ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U → x ∈ slice F i)
    (hF : ∀ i, (slice F i).encard ≤ b i) (hF0 : ∀ i, (slice F i).Nonempty)
    (hFX : ∀ i, ∀ x ∈ slice F i, x ∈ X)
    (hC : ∀ j, s 0 ≤ j → zfNat j ∈ T → ∏ i ∈ Finset.range j, b i ≤ Num.C j)
    (hbig : ∀ t ∈ p, s 0 ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) (n₀ + 1) (nums (lab p t))) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ (∀ t ∈ p, lh t ≤ s 0 → t ∈ q) ∧
      (∀ t ∈ q, s 0 ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab q t))) ∧
      ∀ n, ∀ t ∈ q, s n ≤ lh t → lh t < s (n + 1) → ∀ i < lh t, DecidedAt U p (s (n + 1)) i →
        ∃ x, ∀ v ∈ q, lh v = s (n + 1) → t ⊆ v → ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hσV := hσ.mem
  have h1V : aleph1In M ∈ V := hMV aleph1In_mem
  have h0V : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have hpt := hp.tree
  let A := powersetIn V (aleph1In M)
  have hAV : A ∈ V := powersetIn_mem h1V
  let 𝓔 := powersetIn V (ZFSet.prod p ZFSet.omega)
  have h𝓔V : 𝓔 ∈ V := powersetIn_mem (prod_mem hpV hω)
  have hthin := definable_thinOn (D := D) (n₀ := n₀) (𝓗 := fun _ _ ↦ True) (by zfdef) hMV hT hY hpV
    h0V
  let P (z E : ZFSet.{u}) : Prop := ∀ c ∈ A, ∀ n ∈ ZFSet.omega.{u}, z = ZFSet.pair c n →
    ∀ β ∈ ZFSet.omega.{u}, ∀ β' ∈ ZFSet.omega.{u}, ZFSet.pair n β ∈ σ →
      ZFSet.pair (insert n n) β' ∈ σ → ∀ t ∈ p, β ⊆ dom t → dom t ∈ β' →
      (∃ O ∈ V, (∀ d ∈ V, d ∈ O ↔ ZFSet.pair t d ∈ E) ∧
        ThinOn D V (fun _ _ ↦ True) T Y p ∅ (zfNat n₀) c t O) ∧
      ∀ i ∈ dom t, (∀ v ∈ p, dom v = β' → ∃ x ∈ X, ZFSet.pair v (ZFSet.pair i x) ∈ U) →
        ∃ x ∈ X, ∀ v ∈ p, dom v = β' → t ⊆ v →
          (∀ r ∈ p, t ⊆ r → ∀ d ∈ ZFSet.omega.{u}, snoc r d ⊆ v → ZFSet.pair r d ∈ E) →
            ZFSet.pair v (ZFSet.pair i x) ∈ U
  have hPd : Definable2 V P := by
    unfold P
    zfdef [hthin, definable_snoc]
    exact snoc_mem_model
  -- The meaning of the property.
  have hP {c E : ZFSet.{u}} (hc : c ∈ A) (hE : E ∈ 𝓔) (n : ℕ) : P (ZFSet.pair c (zfNat n)) E ↔
      ∀ t ∈ p, s n ≤ lh t → lh t < s (n + 1) →
        ThinAt D (fun _ _ ↦ True) T Y p ∅ n₀ c t (sectionOf E t) ∧
        ∀ i < lh t, DecidedAt U p (s (n + 1)) i → ∃ x ∈ X, ∀ v ∈ p, lh v = s (n + 1) → t ⊆ v →
          Follows p (sectionOf E) t v → ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U := by
    have hEV := trans h𝓔V hE
    have hcV := trans hAV hc
    have hdl {v : ZFSet.{u}} (hv : v ∈ p) {k : ℕ} : dom v = zfNat k ↔ lh v = k := by
      rw [dom_eq (hpt.seq hv), zfNat_injective.eq_iff]
    have hsec {t O : ZFSet.{u}} (ht : t ∈ p) (hO : O ∈ V)
        (h : ∀ d ∈ V, d ∈ O ↔ ZFSet.pair t d ∈ E) : O = sectionOf E t := ZFSet.ext fun d ↦
      ⟨fun hd ↦ mem_sectionOf.mpr ((h d (trans hO hd)).mp hd), fun hd ↦
        (h d (trans (sectionOf_mem hEV (trans hpV ht)) hd)).mpr (mem_sectionOf.mp hd)⟩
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
      obtain ⟨⟨O, hO, hOE, hOt⟩, h3⟩ := h c hc _ (zfNat_mem_omega n) rfl _ (zfNat_mem_omega (s n)) _
        (zfNat_mem_omega (s (n + 1))) (hσ.val n) (hσ.val (n + 1)) t ht
        (dom_eq (hpt.seq ht) ▸ zfNat_subset_iff.mpr h1) (dom_eq (hpt.seq ht) ▸ zfNat_mem_iff.mpr h2)
      refine ⟨hsec ht hO hOE ▸ (thinOn_iff hpt ht).mp hOt, fun i hi hd ↦ ?_⟩
      obtain ⟨x, hx, h4⟩ := h3 _ (dom_eq (hpt.seq ht) ▸ zfNat_mem_iff.mpr hi) (hdec.mpr hd)
      exact ⟨x, hx, hcst.mp h4⟩
    · intro h c' _ n' _ he β _ β' _ hβ hβ' t ht h1 h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := (isFunction_of_isFunc hσ.func).2 _ _ _ hβ (hσ.val n)
      obtain rfl := (isFunction_of_isFunc hσ.func).2 _ _ _ hβ' (hσ.val (n + 1))
      rw [dom_eq (hpt.seq ht)] at h1 h2
      obtain ⟨h3, h4⟩ := h t ht (zfNat_subset_iff.mp h1) (zfNat_mem_iff.mp h2)
      refine ⟨⟨_, sectionOf_mem hEV (trans hpV ht), fun _ _ ↦ mem_sectionOf,
        (thinOn_iff hpt ht).mpr h3⟩, fun i hi hd ↦ ?_⟩
      rw [dom_eq (hpt.seq ht)] at hi
      obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
      obtain ⟨x, hx, h5⟩ := h4 i hi' (hdec.mp hd)
      exact ⟨x, hx, hcst.mpr h5⟩
  have hex : ∀ z ∈ ZFSet.prod A ZFSet.omega, ∃ E ∈ 𝓔, P z E := fun z hz ↦ by
    obtain ⟨c, hc, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨E, hE, h⟩ := hp.exists_block_assignment (n₀ := n₀) (a := ∅) (c := c) hpV hU hF hF0 hC
      (fun t ht hl hT ↦ by
        have hr : D.rightOn Y ∅ (lh t) (nums (lab p t)) = nums (lab p t) :=
          Set.ext fun d ↦ and_iff_left fun α hα ↦ (ZFSet.notMem_empty α hα).elim
        exact hr.symm ▸ (hbig t ht hl hT).hasBig)
      (β := s n) (β' := s (n + 1)) (hs.monotone (Nat.zero_le n))
    exact ⟨E, hE, (hP hc hE n).mpr fun t ht h1 h2 ↦ (h t ht h1 h2).imp_right fun h i hi hd ↦
      (h i hi hd).imp fun x hx ↦ ⟨hFX i x hx.1, hx.2⟩⟩
  obtain ⟨Λ, hΛ, hΛf, hΛP⟩ := exists_selector_of_definable (prod_mem hAV hω) h𝓔V hPd hex
  let E (c : ZFSet.{u}) (n : ℕ) := apply Λ (ZFSet.pair c (zfNat n))
  have hEm {c : ZFSet.{u}} (hc : c ∈ A) (n : ℕ) : E c n ∈ 𝓔 :=
    apply_mem_codomain hΛf (ZFSet.pair_mem_prod.mpr ⟨hc, zfNat_mem_omega n⟩)
  have hE {c : ZFSet.{u}} (hc : c ∈ A) (n : ℕ) := (hP hc (hEm hc n) n).mp
    (hΛP _ (ZFSet.pair_mem_prod.mpr ⟨hc, zfNat_mem_omega n⟩))
  let Φ := ZFSet.pairSep (fun c z ↦ ∃ t ∈ p, ∃ d ∈ ZFSet.omega.{u}, z = ZFSet.pair t d ∧
    ∃ n ∈ ZFSet.omega.{u}, ∃ β ∈ ZFSet.omega.{u}, ∃ β' ∈ ZFSet.omega.{u}, ZFSet.pair n β ∈ σ ∧
      ZFSet.pair (insert n n) β' ∈ σ ∧ β ⊆ dom t ∧ dom t ∈ β' ∧
        ∃ E ∈ 𝓔, ZFSet.pair (ZFSet.pair c n) E ∈ Λ ∧ z ∈ E) A (ZFSet.prod p ZFSet.omega)
  have hΦV : Φ ∈ V := pairSep_mem (by zfdef) hAV (prod_mem hpV hω)
  have hΦ {c t d : ZFSet.{u}} (hc : c ∈ A) : ZFSet.pair c (ZFSet.pair t d) ∈ Φ ↔ t ∈ p ∧
      ∃ n, s n ≤ lh t ∧ lh t < s (n + 1) ∧ ZFSet.pair t d ∈ E c n := by
    have happ {n E' : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair c n) E' ∈ Λ) :
        E' = apply Λ (ZFSet.pair c n) := (apply_eq_of_mem (isFunction_of_isFunc hΛf) h).symm
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, t', ht, d', hd, he', n, hn, β, -, β', -, hβ, hβ', h1, h2, E', -, hE',
        hz⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := (isFunction_of_isFunc hσ.func).2 _ _ _ hβ (hσ.val n)
      obtain rfl := (isFunction_of_isFunc hσ.func).2 _ _ _ hβ' (hσ.val (n + 1))
      rw [dom_eq (hpt.seq ht)] at h1 h2
      exact ⟨ht, n, zfNat_subset_iff.mp h1, zfNat_mem_iff.mp h2, (happ hE').subset hz⟩
    · rintro ⟨ht, n, h1, h2, hz⟩
      have hd := ((mem_powersetIn (prod_mem hpV hω)).mp (hEm hc n)).2 hz
      refine ZFSet.mem_pairSep.mpr ⟨c, hc, _, hd, rfl, t, ht, d, (ZFSet.pair_mem_prod.mp hd).2, rfl,
        _, zfNat_mem_omega n, _, zfNat_mem_omega (s n), _, zfNat_mem_omega (s (n + 1)), hσ.val n,
        hσ.val (n + 1), ?_, ?_, _, hEm hc n, ?_, hz⟩
      · exact dom_eq (hpt.seq ht) ▸ zfNat_subset_iff.mpr h1
      · exact dom_eq (hpt.seq ht) ▸ zfNat_mem_iff.mpr h2
      · exact pair_apply_mem (isFunction_of_isFunc hΛf) ((dom_eq_of_isFunc hΛf).symm ▸
          ZFSet.pair_mem_prod.mpr ⟨hc, zfNat_mem_omega n⟩)
  have hsecΦ {c t : ZFSet.{u}} (hc : c ∈ A) (ht : t ∈ p) {n : ℕ} (h1 : s n ≤ lh t)
      (h2 : lh t < s (n + 1)) : sectionOf (sectionOf Φ c) t = sectionOf (E c n) t :=
      ZFSet.ext fun d ↦ by
    rw [mem_sectionOf, mem_sectionOf, mem_sectionOf, hΦ hc]
    refine ⟨fun ⟨_, m, h3, h4, h⟩ ↦ ?_, fun h ↦ ⟨ht, n, h1, h2, h⟩⟩
    obtain rfl : n = m := le_antisymm (block_le hs h1 h4) (block_le hs h3 h2)
    exact h
  obtain ⟨q, hqV, hq, hqp, hql, ℓ, hℓ, hℓ0, hℓB, hℓq⟩ := hp.exists_mixture (l := s 0) (n₀ := n₀)
    (a := ∅) (𝓗 := fun _ _ ↦ True) (Φ := Φ) (B := ran σ) hv hMV hT hY hpV
    (ZFSet.empty_subset _) (by simp) hΦV (fun z hz ↦ by
      obtain ⟨b, hb, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hb, hy⟩)
    (fun c t d h ↦ by
      obtain ⟨_, hc, _, -, he, -⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨-, n, h1, -⟩ := (hΦ hc).mp h
      exact (hs.monotone (Nat.zero_le n)).trans h1)
    (fun {c t} hc ht hl ↦ by
      obtain ⟨n, h1, h2⟩ := exists_block hs hl
      exact hsecΦ hc ht h1 h2 ▸ (hE hc n t ht h1 h2).1) (ran_mem hσV)
    fun n ↦ ⟨s n, hs.le_apply, mem_ran.mpr ⟨_, hσ.val n⟩⟩
  have hℓs (k : ℕ) : ∃ m, ℓ k = s m := by
    rcases k with _ | k
    · exact ⟨0, hℓ0⟩
    · obtain ⟨m, hm⟩ := mem_ran.mp (hℓB k)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hσ.func.1 hm)).1
      exact ⟨m, zfNat_injective ((isFunction_of_isFunc hσ.func).2 _ _ _ hm (hσ.val m))⟩
  -- The assignment used in the block with number `n`.
  have hblock (n : ℕ) : ∃ c ∈ A, ∀ t ∈ q, s n ≤ lh t → lh t < s (n + 1) →
      lab q t = sectionOf (E c n) t := by
    obtain ⟨k, h1, h2⟩ := exists_block hℓ (j := s n) (hℓ0 ▸ hs.monotone (Nat.zero_le n))
    obtain ⟨c, hc, h⟩ := hℓq k
    obtain ⟨m, hm⟩ := hℓs (k + 1)
    have hnm : n < m := hs.lt_iff_lt.mp (hm ▸ h2)
    have := hs.monotone (show n + 1 ≤ m from hnm)
    exact ⟨c, hc, fun t ht h3 h4 ↦ (h t ht (by omega) (by omega)).trans (hsecΦ hc (hqp ht) h3 h4)⟩
  refine ⟨q, hqV, hq, hqp, hql, fun t ht hl hjT ↦ ?_, fun n t ht h1 h2 i hi hd ↦ ?_⟩
  · obtain ⟨n, h1, h2⟩ := exists_block hs hl
    obtain ⟨c, hc, h⟩ := hblock n
    exact h t ht h1 h2 ▸ (hE hc n t (hqp ht) h1 h2).1.big hjT
  · obtain ⟨c, hc, h⟩ := hblock n
    obtain ⟨x, -, hx⟩ := (hE hc n t (hqp ht) h1 h2).2 i hi hd
    refine ⟨x, fun v hv hvl htv ↦ hx v (hqp hv) hvl htv fun r hr htr d hdv ↦ ?_⟩
    have hrs := hpt.seq hr
    have hrv : r ⊆ v := fun _ hx ↦ hdv (subset_snoc _ _ hx)
    have hsn : snoc r (zfNat d) ∈ natSeqs.{u} := snoc_mem_finSeqs hrs (zfNat_mem_omega d)
    have h3 := lh_mono hsn (hpt.seq (hqp hv)) hdv
    have h4 := lh_mono (hpt.seq (hqp ht)) hrs htr
    rw [lh_snoc hrs] at h3
    have hrq := hq.down v hv r hrs hrv
    have hdq : d ∈ nums (lab q r) := mem_nums_lab.mpr (hq.down v hv _ hsn hdv)
    rwa [h r hrq (by omega) (by omega)] at hdq

end Params

end TopologyByExample.Forcing.CreatureQSet
