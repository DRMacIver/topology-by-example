/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresFinite
public import TopologyByExample.OpenProblems.Resolved.FanChain
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Bounded decisions off a small set

Let `S` be a small set of ordinals, and suppose that every `i ∈ S` has a slot, an ordinal below `κ`
outside `S`, with different slots for different `i`. We consider decisions of natural numbers by
Cohen conditions with coordinates in `κ`. Densely often there are a condition `r` with
coordinates in `S`, a finite subset `E` of `S` and a number `m` such that every condition off `S`
which, apart from few bits, only gives values at the slots of points outside `E` is compatible with
a condition of size at most `m` that decides, together with `r`, a number at most `m`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry FanReflection

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}} (hk : κ ∈ M)
  (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (Λ : ZFSet.{u})

/-- The ordinal `ξ` is the slot of `i` with respect to `S`. -/
def Slot (S i ξ : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair S i) ξ ∈ Λ

/-- The bit gives a value at the slot of a point of `S` outside `E`. -/
def Free (κ S E z : ZFSet.{u}) : Prop :=
  ∃ i ∈ S, i ∉ E ∧ ∃ ξ ∈ κ, ∃ b ∈ zfNat 2, Slot Λ S i ξ ∧
    z = ZFSet.pair (ZFSet.pair ξ (zfNat 0)) b

/-- Every extension of `r` and `t` decides one number, which is at most `m`. -/
def DecidesBelow (S x r m t : ZFSet.{u}) : Prop :=
  ∃ v ∈ ZFSet.omega, v ⊆ m ∧ ∀ q ∈ (cohenPoset M κ hk).P, r ⊆ q → t ⊆ q → D q S x v

/-- A condition off `S` which is covered by two conditions of size at most `k` and by values at
slots of points outside `E` is compatible with a decision of size at most `m` of a number at most
`m`. -/
def Good (S x k r E m : ZFSet.{u}) : Prop :=
  ∀ t ∈ (cohenPoset M κ hk).P, Off S t → ∀ c₁ ∈ (cohenPoset M κ hk).P,
    ∀ c₂ ∈ (cohenPoset M κ hk).P, HasInjectionIn M c₁ k → HasInjectionIn M c₂ k →
    (∀ z ∈ t, z ∈ c₁ ∨ z ∈ c₂ ∨ Free Λ κ S E z) →
    ∃ w ∈ (cohenPoset M κ hk).P, t ⊆ w ∧ Off S w ∧ ∃ t' ∈ (cohenPoset M κ hk).P, t' ⊆ w ∧
      HasInjectionIn M t' m ∧ DecidesBelow hk D S x r m t'

/-- A decision relation for natural numbers, depending on a condition, a small set and
an ordinal. -/
structure Deciding (M : Set ZFSet.{u}) [TransitiveModel M] {κ : ZFSet.{u}} (hk : κ ∈ M)
    (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (I lam p₀ : ZFSet.{u}) : Prop where
  /-- The relation is definable. -/
  definable : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))
  /-- Decisions persist. -/
  mono : ∀ {q q' S x v}, D q S x v → q ⊆ q' → D q' S x v
  /-- Below the given condition everything can be decided. -/
  dense : ∀ S ∈ I, ∀ x ∈ lam, ∀ q ∈ (cohenPoset M κ hk).P, p₀ ⊆ q →
    ∃ q' ∈ (cohenPoset M κ hk).P, q ⊆ q' ∧ ∃ v ∈ ZFSet.omega, D q' S x v

/-- A system of slots: every element of a small set has exactly one slot, slots are outside
the small set, and different elements have different slots. -/
structure Slots (κ I Λ : ZFSet.{u}) : Prop where
  /-- Every element has a slot. -/
  total : ∀ S ∈ I, ∀ i ∈ S, ∃ ξ ∈ κ, Slot Λ S i ξ
  /-- The slot is unique. -/
  unique : ∀ {S i ξ ξ'}, Slot Λ S i ξ → Slot Λ S i ξ' → ξ = ξ'
  /-- Slots are outside the small set. -/
  off : ∀ {S i ξ}, Slot Λ S i ξ → ξ ∉ S
  /-- Different elements have different slots. -/
  inj : ∀ {S i j ξ}, Slot Λ S i ξ → Slot Λ S j ξ → i = j

variable {D Λ}

/-- A value at a slot. -/
theorem offBit_slot {I S i ξ b : ZFSet.{u}} (hΛ : Slots κ I Λ) (hξ : ξ ∈ κ) (hs : Slot Λ S i ξ)
    (hb : b ∈ zfNat 2) : OffBit κ S (ZFSet.pair (ZFSet.pair ξ (zfNat 0)) b) := by
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, zfNat_mem_omega 0⟩, hb⟩, ?_⟩
  rintro ⟨ξ', hξ', m, _, b', _, he⟩
  obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp he
  exact hΛ.off hs ((ZFSet.pair_inj.mp h1).1 ▸ hξ')

/-- The decisions as properties of finite sets of bits. -/
def DecidesFin (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (S x r : ZFSet.{u})
    (T : Finset ZFSet.{u}) (m : ℕ) : Prop :=
  ∃ t ∈ (cohenPoset M κ hk).P, Same t T ∧ DecidesBelow hk D S x r (zfNat m) t

open Classical in
theorem decides_nat {I lam p₀ S x p : ZFSet.{u}} (hD : Deciding M hk D I lam p₀) (hS : S ∈ I)
    (hI : I ∈ M) (hx : x ∈ lam) (hp : p₀ ⊆ p) :
    Decides (OffBit κ S) flip (fun (r : OnCond M hk S p) T (m : ℕ) ↦
      DecidesFin hk D S x r.val T m) where
  mono := by
    rintro r r' T v v' ⟨t, ht, hs, n, hn, hnv, hd⟩ hr hvv
    exact ⟨t, ht, hs, n, hn, hnv.trans (zfNat_subset_iff.mpr hvv),
      fun q hq hrq htq ↦ hd q hq (fun _ hz ↦ hrq (hr hz)) htq⟩
  dense := by
    intro r T hT
    have hP := (cohenPoset M κ hk).P_mem
    have hSM := trans hI hS
    obtain ⟨t, ht, hs, ho⟩ := exists_condition hk hT
    have hcomp : (cohenPoset M κ hk).Compat r.val t := by
      apply compatible_of_bits hk r.mem ht
      intro i m a b ha hb
      have hb' := (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hk).mp ht).2.1 hb)).2
      exact (ho _ hb (bitOn_pair hb' (r.on _ ha))).elim
    obtain ⟨q, hq, hrq, v, hv, hd⟩ := hD.dense S hS x hx _ (compatible_union hk hcomp)
      (fun z hz ↦ ZFSet.mem_union.mpr (.inl (r.le (hp hz))))
    have hqM := trans hP hq
    have d₁ : Definable1 M (BitOn S) := bitOn_def.spec hSM
    have h₁ : ZFSet.sep (BitOn S) q ∈ M := sep_mem_of_definable d₁ hqM
    have d₂ : Definable1 M (fun z ↦ ¬BitOn S z) := d₁.not
    have h₂ : ZFSet.sep (fun z ↦ ¬BitOn S z) q ∈ M := sep_mem_of_definable d₂ hqM
    have hq₂ := sub_condition hk hq h₂ ZFSet.sep_subset
    let r' : OnCond M hk S p := ⟨_, sub_condition hk hq h₁ ZFSet.sep_subset,
      fun z hz ↦ (ZFSet.mem_sep.mp hz).2, fun z hz ↦ ZFSet.mem_sep.mpr
        ⟨hrq (ZFSet.mem_union.mpr (.inl (r.le hz))), r.on z (r.le hz)⟩⟩
    obtain ⟨T', hs', hT'⟩ := exists_finset hk hq₂ (S := S) (fun z hz ↦ (ZFSet.mem_sep.mp hz).2)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hv
    refine ⟨r', fun z hz ↦ ZFSet.mem_sep.mpr ⟨hrq (ZFSet.mem_union.mpr (.inl hz)), r.on z hz⟩,
      T', fun z hz ↦ (hs' z).mp (ZFSet.mem_sep.mpr
        ⟨hrq (ZFSet.mem_union.mpr (.inr ((hs z).mpr hz))), ho z ((hs z).mpr hz)⟩), hT',
      m, _, hq₂, hs', _, hv, fun _ h ↦ h, fun q' _ h₁ h₂ ↦ hD.mono hd ?_⟩
    intro z hz
    by_cases hb : BitOn S z
    · exact h₁ (ZFSet.mem_sep.mpr ⟨hz, hb⟩)
    · exact h₂ (ZFSet.mem_sep.mpr ⟨hz, hb⟩)

/-- Good triples are dense. -/
theorem exists_good {I lam p₀ S x p : ZFSet.{u}} (hD : Deciding M hk D I lam p₀) (hΛ : Slots κ I Λ)
    (hS : S ∈ I) (hI : I ∈ M) (hx : x ∈ lam) (hpP : p ∈ (cohenPoset M κ hk).P) (hp : p₀ ⊆ p)
    (hon : ∀ z ∈ p, BitOn S z) (k : ℕ) :
    ∃ r ∈ (cohenPoset M κ hk).P, p ⊆ r ∧ (∀ z ∈ r, BitOn S z) ∧
      ∃ E ∈ M, IsFiniteIn M E ∧ (∀ i ∈ E, i ∈ S) ∧
        ∃ m ∈ ZFSet.omega, Good hk D Λ S x (zfNat k) r E m := by
  classical
  have hP := (cohenPoset M κ hk).P_mem
  obtain ⟨r, _, v, B, _, hB⟩ := exists_support (offBits κ S) (decides_nat hk hD hS hI hx hp)
    (k + k) ⟨p, hpP, hon, fun _ h ↦ h⟩
  let s : Set ZFSet.{u} := {i | i ∈ S ∧ ∃ ξ, Slot Λ S i ξ ∧
    ∃ b, ZFSet.pair (ZFSet.pair ξ (zfNat 0)) b ∈ B}
  have hs : s.Finite := by
    refine finite_of_relation B.finite_toSet (fun z i ↦ ∃ ξ, Slot Λ S i ξ ∧
      ∃ b, z = ZFSet.pair (ZFSet.pair ξ (zfNat 0)) b) ?_ ?_
    · rintro _ _ i j ⟨ξ, hi, b, rfl⟩ ⟨ξ', hj, b', he⟩
      obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1
      exact hΛ.inj hi hj
    · rintro i ⟨_, ξ, hi, b, hb⟩
      exact ⟨_, hb, ξ, hi, b, rfl⟩
  obtain ⟨E, hE, hEf, hEs⟩ := exists_isFiniteIn_of_finite (M := M) hs
    (fun i hi ↦ trans (trans hI hS) hi.1)
  refine ⟨r.val, r.mem, r.le, r.on, E, hE, hEf, fun i hi ↦ ((hEs i).mp hi).1,
    _, zfNat_mem_omega (max v B.card), fun t ht ho c₁ hc₁ c₂ hc₂ h₁ h₂ hcov ↦ ?_⟩
  obtain ⟨T, hsT, hT⟩ := exists_finset hk ht ho
  obtain ⟨hf₁, hc₁⟩ := (hasInjectionIn_zfNat (trans hP hc₁)).mp h₁
  obtain ⟨hf₂, hc₂⟩ := (hasInjectionIn_zfNat (trans hP hc₂)).mp h₂
  have hcard : (T ∩ B).card ≤ k + k := by
    have hsub : T ∩ B ⊆ hf₁.toFinset ∪ hf₂.toFinset := by
      intro z hz
      obtain ⟨hzT, hzB⟩ := Finset.mem_inter.mp hz
      rcases hcov z ((hsT z).mpr hzT) with h | h | ⟨i, hi, hiE, ξ, _, b, _, hsl, rfl⟩
      · exact Finset.mem_union_left _ (hf₁.mem_toFinset.mpr h)
      · exact Finset.mem_union_right _ (hf₂.mem_toFinset.mpr h)
      · exact (hiE ((hEs i).mpr ⟨hi, ξ, hsl, b, hzB⟩)).elim
    refine (Finset.card_le_card hsub).trans ((Finset.card_union_le _ _).trans ?_)
    rw [← Set.ncard_eq_toFinset_card _ hf₁, ← Set.ncard_eq_toFinset_card _ hf₂]
    exact Nat.add_le_add hc₁ hc₂
  obtain ⟨T', hTB, hT', t', ht', hs', n, hn, hnv, hd⟩ := hB T hT hcard
  obtain ⟨w, hw, hsw, hwo⟩ := exists_condition hk hT'
  exact ⟨w, hw, fun z hz ↦ (hsw z).mpr (Finset.mem_union_left _ ((hsT z).mp hz)), hwo, t', ht',
    fun z hz ↦ (hsw z).mpr (Finset.mem_union_right _ ((hs' z).mp hz)),
    (hs'.inj (trans hP ht')).mpr ((Finset.card_le_card hTB).trans (le_max_right _ _)),
    n, hn, hnv.trans (zfNat_subset_iff.mpr (le_max_left _ _)), hd⟩

/-- Two good triples are realised simultaneously, together with prescribed values at the slots of a
finite set. -/
theorem good_common {I S x y r r' E E' g : ZFSet.{u}} {k l m m' : ℕ} (hΛ : Slots κ I Λ)
    (hS : S ∈ I) (hgP : g ∈ (cohenPoset M κ hk).P) (hon : ∀ z ∈ g, BitOn S z) (hr : r ⊆ g)
    (hr' : r' ⊆ g) (h : Good hk D Λ S x (zfNat k) r E (zfNat m))
    (h' : Good hk D Λ S y (zfNat l) r' E' (zfNat m')) (hml : m ≤ l) {t : Finset ZFSet.{u}}
    (htS : ∀ i ∈ t, i ∈ S) (htl : t.card ≤ l) (htk : ∀ c ⊆ t, (∀ i ∈ c, i ∈ E) → c.card ≤ k)
    {b : ZFSet.{u} → ZFSet.{u}} (hb : ∀ i ∈ t, b i ∈ zfNat 2) :
    ∃ q ∈ (cohenPoset M κ hk).P, g ⊆ q ∧
      (∀ i ∈ t, ∃ ξ ∈ κ, Slot Λ S i ξ ∧ ZFSet.pair (ZFSet.pair ξ (zfNat 0)) (b i) ∈ q) ∧
      (∃ v ∈ ZFSet.omega, v ⊆ zfNat m ∧ D q S x v) ∧
      ∃ v ∈ ZFSet.omega, v ⊆ zfNat m' ∧ D q S y v := by
  classical
  have hP := (cohenPoset M κ hk).P_mem
  choose! ξ hξ hsl using fun i hi ↦ hΛ.total S hS i (htS i hi)
  let e (i : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair (ZFSet.pair (ξ i) (zfNat 0)) (b i)
  have hinj {i j c : ZFSet.{u}} (hi : i ∈ t) (hj : j ∈ t)
      (he : ZFSet.pair (ZFSet.pair (ξ i) (zfNat 0)) c = e j) : i = j := by
    obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp he
    have h2 := (ZFSet.pair_inj.mp h1).1
    exact hΛ.inj (hsl i hi) (h2 ▸ hsl j hj)
  have hT : Cond (OffBit κ S) flip (t.image e) := by
    refine ⟨fun z hz ↦ ?_, fun z hz hz' ↦ ?_⟩
    · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hz
      exact offBit_slot hΛ (hξ i hi) (hsl i hi) (hb i hi)
    · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hz
      obtain ⟨j, hj, he⟩ := Finset.mem_image.mp hz'
      have hne := (offBits κ S).ne _ (offBit_slot hΛ (hξ i hi) (hsl i hi) (hb i hi))
      have hij : i = j := by
        rcases mem_zfNat_two_iff.mp (hb i hi) with h0 | h0
        · rw [show e i = ZFSet.pair (ZFSet.pair (ξ i) (zfNat 0)) ∅ from
            congrArg (ZFSet.pair _) h0, flip_zero] at he
          exact hinj hi hj he.symm
        · rw [show e i = ZFSet.pair (ZFSet.pair (ξ i) (zfNat 0)) (zfNat 1) from
            congrArg (ZFSet.pair _) h0, flip_one] at he
          exact hinj hi hj he.symm
      subst hij
      exact hne he.symm
  obtain ⟨tS, htS', hs, hso⟩ := exists_condition hk hT
  -- the values at slots of points in `E`
  obtain ⟨c, hc, hsc, _⟩ := exists_condition hk
    (hT.mono (Finset.image_subset_image (Finset.filter_subset (· ∈ E) t)))
  have hci : HasInjectionIn M c (zfNat k) := (hsc.inj (trans hP hc)).mpr
    (Finset.card_image_le.trans (htk _ (Finset.filter_subset _ _)
      fun i hi ↦ (Finset.mem_filter.mp hi).2))
  obtain ⟨w, hw, htw, hwo, t', ht', htw', hti, v, hv, hvm, hd⟩ := h tS htS' hso c hc c hc hci hci
    fun z hz ↦ by
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp ((hs z).mp hz)
      by_cases hiE : i ∈ E
      · exact .inl ((hsc _).mpr (Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨hi, hiE⟩)))
      · exact .inr (.inr ⟨i, htS i hi, hiE, ξ i, hξ i hi, b i, hb i hi, hsl i hi, rfl⟩)
  obtain ⟨T', hs', _⟩ := exists_finset hk ht' (fun z hz ↦ hwo z (htw' hz))
  obtain ⟨W, hsW, hW⟩ := exists_finset hk hw hwo
  obtain ⟨u, hu, hsu, huo⟩ := exists_condition hk (hW.mono (Finset.union_subset
    (fun z hz ↦ (hsW z).mp (htw ((hs z).mpr hz))) fun z hz ↦ (hsW z).mp (htw' ((hs' z).mpr hz))))
  obtain ⟨w', hw', huw, hwo', t'', ht'', htw'', _, v', hv', hvm', hd'⟩ := h' u hu huo tS htS' t' ht'
    ((hs.inj (trans hP htS')).mpr (Finset.card_image_le.trans htl))
    ((hs'.inj (trans hP ht')).mpr (((hs'.inj (trans hP ht')).mp hti).trans hml))
    fun z hz ↦ by
      rcases Finset.mem_union.mp ((hsu z).mp hz) with hz | hz
      · exact .inl ((hs z).mpr hz)
      · exact .inr (.inl ((hs' z).mpr hz))
  have hcomp : (cohenPoset M κ hk).Compat g w' := by
    apply compatible_of_bits hk hgP hw'
    intro i m a b ha hb
    have hb' := (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hk).mp hw').2.1 hb)).2
    exact (hwo' _ hb (bitOn_pair hb' (hon _ ha))).elim
  have hq := compatible_union hk hcomp
  have hg : g ⊆ g ∪ w' := fun z hz ↦ ZFSet.mem_union.mpr (.inl hz)
  have hu' {z : ZFSet.{u}} (hz : z ∈ w') : z ∈ g ∪ w' := ZFSet.mem_union.mpr (.inr hz)
  refine ⟨_, hq, hg, fun i hi ↦ ⟨ξ i, hξ i hi, hsl i hi, hu' (huw ((hsu _).mpr
    (Finset.mem_union_left _ (Finset.mem_image_of_mem e hi))))⟩, ⟨v, hv, hvm,
      hd _ hq (fun z hz ↦ hg (hr hz)) fun z hz ↦ hu' (huw ((hsu _).mpr
        (Finset.mem_union_right _ ((hs' z).mp hz))))⟩,
    v', hv', hvm', hd' _ hq (fun z hz ↦ hg (hr' hz)) fun z hz ↦ hu' (htw'' hz)⟩

end TopologyByExample.OpenProblems.Resolved.FiniteControl
