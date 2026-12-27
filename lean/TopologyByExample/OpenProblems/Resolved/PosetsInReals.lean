/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Diamond
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.CoherentCountable
import TopologyByExample.OpenProblems.Resolved.EmbeddableSets

/-!
# Partial orders of size `𝔠⁺` realized by embeddability of sets of reals

Under the continuum hypothesis, for every partially ordered set `P` of cardinality `𝔠⁺` there are
different sets of reals `θ p`, for `p` in `P`, such that `p ≤ q` if and only if `θ p` embeds into
`θ q`. So a positive answer to a question on such partial orders (TBE-OP-1271) is consistent. That a
positive answer is consistent, even for partial orders of cardinality `2 ^ 𝔠`, was announced by
A. McCluskey and D. Shakhmatov.

The set is well-ordered in type `𝔠⁺`. By coherent countable-to-one functions, every `β` has
countable sets `B ν β` of elements up to `β`, one for each countable ordinal `ν`. The isomorphism
types of the initial segments of these countable structures (with the well-order and the partial
order) are used to define sets `A β` of countable ordinals such that `p ≤ q` if and only if
`A p \ A q` is bounded in an appropriate sense, and to such sets there correspond sets of reals.
This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.PosetsInReals

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

section Iso

variable {L : Type} [LinearOrder L] {r : L → L → Prop}

/-- Two sets are isomorphic with respect to the linear order and the relation. -/
private def Iso (r : L → L → Prop) (M M' : Set L) : Prop :=
  ∃ f : L → L, BijOn f M M' ∧ StrictMonoOn f M ∧ ∀ x ∈ M, ∀ y ∈ M, r x y ↔ r (f x) (f y)

private theorem Iso.refl (M : Set L) : Iso r M M :=
  ⟨id, bijOn_id M, strictMonoOn_id, fun _ _ _ _ ↦ Iff.rfl⟩

private theorem Iso.trans {M M' M'' : Set L} (h : Iso r M M') (h' : Iso r M' M'') :
    Iso r M M'' := by
  obtain ⟨f, hf, hm, hr⟩ := h
  obtain ⟨g, hg, hm', hr'⟩ := h'
  exact ⟨g ∘ f, hg.comp hf, hm'.comp hm hf.mapsTo,
    fun x hx y hy ↦ (hr x hx y hy).trans (hr' _ (hf.mapsTo hx) _ (hf.mapsTo hy))⟩

/-- The codes of countable structures. -/
private abbrev Code : Type := Set ℕ × Set (ℕ × ℕ) × Set (ℕ × ℕ)

private theorem exists_code (r : L → L → Prop) : ∃ c : Set L → Code, ∀ M M' : Set L, M.Countable →
    M'.Countable → c M = c M' → Iso r M M' := by
  have h1 (M : Set L) : ∃ g : L → ℕ, M.Countable → InjOn g M := by
    by_cases h : M.Countable
    · obtain ⟨g, hg⟩ := countable_iff_exists_injOn.1 h
      exact ⟨g, fun _ ↦ hg⟩
    · exact ⟨fun _ ↦ 0, fun h' ↦ (h h').elim⟩
  choose g hg using h1
  let R (M : Set L) (t : L → L → Prop) : Set (ℕ × ℕ) :=
    {p | ∃ x ∈ M, ∃ y ∈ M, p = (g M x, g M y) ∧ t x y}
  have hR {M : Set L} (hM : M.Countable) (t : L → L → Prop) {x y : L} (hx : x ∈ M) (hy : y ∈ M) :
      (g M x, g M y) ∈ R M t ↔ t x y := by
    refine ⟨?_, fun h ↦ ⟨x, hx, y, hy, rfl, h⟩⟩
    rintro ⟨x', hx', y', hy', h, ht⟩
    rwa [hg M hM hx hx' (Prod.mk.inj h).1, hg M hM hy hy' (Prod.mk.inj h).2]
  refine ⟨fun M ↦ (g M '' M, R M (· < ·), R M r), fun M M' hM hM' h ↦ ?_⟩
  obtain ⟨h2, h3⟩ := Prod.mk.inj h
  obtain ⟨h3, h4⟩ := Prod.mk.inj h3
  have h5 (x : L) : ∃ y, x ∈ M → y ∈ M' ∧ g M' y = g M x := by
    by_cases hx : x ∈ M
    · obtain ⟨y, hy⟩ : g M x ∈ g M' '' M' := h2 ▸ mem_image_of_mem _ hx
      exact ⟨y, fun _ ↦ hy⟩
    · exact ⟨x, fun h ↦ (hx h).elim⟩
  choose f hf using h5
  have key {t : L → L → Prop} (ht : R M t = R M' t) {x y : L} (hx : x ∈ M) (hy : y ∈ M) :
      t x y ↔ t (f x) (f y) := by
    rw [← hR hM t hx hy, ht, ← (hf x hx).2, ← (hf y hy).2, hR hM' t (hf x hx).1 (hf y hy).1]
  refine ⟨f, ⟨fun x hx ↦ (hf x hx).1, fun x hx y hy h6 ↦ hg M hM hx hy ?_, fun y hy ↦ ?_⟩,
    fun x hx y hy h6 ↦ (key h3 hx hy).1 h6, fun x hx y hy ↦ key h4 hx hy⟩
  · rw [← (hf x hx).2, ← (hf y hy).2, h6]
  · obtain ⟨x, hx, h6⟩ : g M' y ∈ g M '' M := h2 ▸ mem_image_of_mem _ hy
    exact ⟨x, hx, hg M' hM' (hf x hx).1 hy ((hf x hx).2.trans h6)⟩

/-- An isomorphism of initial segments maps the top to the top. -/
private theorem map_top {B B' : Set L} {ξ ξ' : L} (hξ : ξ ∈ B) (hξ' : ξ' ∈ B') {f : L → L}
    (hf : BijOn f (B ∩ Iic ξ) (B' ∩ Iic ξ')) (hm : StrictMonoOn f (B ∩ Iic ξ)) : f ξ = ξ' := by
  have h1 : ξ ∈ B ∩ Iic ξ := ⟨hξ, le_rfl⟩
  obtain ⟨y, hy, h2⟩ := hf.surjOn ⟨hξ', le_rfl⟩
  exact (hf.mapsTo h1).2.antisymm (h2 ▸ hm.monotoneOn hy h1 hy.2)

/-- Different initial segments of a well-ordered set are not isomorphic. -/
private theorem eq_of_iso [WellFoundedLT L] {B : Set L} {ξ ξ' : L} (hξ : ξ ∈ B) (hξ' : ξ' ∈ B)
    (h : Iso r (B ∩ Iic ξ) (B ∩ Iic ξ')) : ξ = ξ' := by
  obtain ⟨f, hf, hm, -⟩ := h
  rw [← map_top hξ hξ' hf hm]
  have key (x : L) : x ∈ B ∩ Iic ξ → f x = x := by
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      intro hx
      have h1 := hf.mapsTo hx
      rcases lt_trichotomy (f x) x with h2 | h2 | h2
      · have h3 : f x ∈ B ∩ Iic ξ := ⟨h1.1, h2.le.trans hx.2⟩
        exact hf.injOn h3 hx (ih _ h2 h3)
      · exact h2
      · obtain ⟨y, hy, h3⟩ := hf.surjOn (show x ∈ B ∩ Iic ξ' from ⟨hx.1, h2.le.trans h1.2⟩)
        have h4 : y < x := (hm.lt_iff_lt hy hx).1 (h3.trans_lt h2)
        rw [← ih y h4 hy, h3] at h4
        exact (lt_irrefl _ h4).elim
  exact (key ξ ⟨hξ, le_rfl⟩).symm

/-- An isomorphism of initial segments restricts to smaller initial segments. -/
private theorem iso_restrict {B B' : Set L} {ξ ξ' η : L} {f : L → L}
    (hf : BijOn f (B ∩ Iic ξ) (B' ∩ Iic ξ')) (hm : StrictMonoOn f (B ∩ Iic ξ))
    (hr : ∀ x ∈ B ∩ Iic ξ, ∀ y ∈ B ∩ Iic ξ, r x y ↔ r (f x) (f y)) (hη : η ∈ B ∩ Iic ξ) :
    Iso r (B ∩ Iic η) (B' ∩ Iic (f η)) := by
  have h1 : B ∩ Iic η ⊆ B ∩ Iic ξ := fun x hx ↦ ⟨hx.1, hx.2.trans hη.2⟩
  refine ⟨f, ⟨fun x hx ↦ ⟨(hf.mapsTo (h1 hx)).1, hm.monotoneOn (h1 hx) hη hx.2⟩, hf.injOn.mono h1,
    fun y hy ↦ ?_⟩, hm.mono h1, fun x hx y hy ↦ hr x (h1 hx) y (h1 hy)⟩
  obtain ⟨x, hx, rfl⟩ := hf.surjOn (show y ∈ B' ∩ Iic ξ' from
    ⟨hy.1, hy.2.trans (hf.mapsTo hη).2⟩)
  exact ⟨x, ⟨hx.1, (hm.le_iff_le hx hη).1 hy.2⟩, rfl⟩

/-- The structure has one of the types which the sequence of codes lists. -/
private def Fits (r : L → L → Prop) (c : Set L → Code) (s : ℕ → Code) (M : Set L) : Prop :=
  ∃ M' : Set L, M'.Countable ∧ Iso r M M' ∧ c M' ∈ range s

/-- The listed types are closed under passing to larger points which are earlier. -/
private def Closed (r : L → L → Prop) (c : Set L → Code) (s : ℕ → Code) : Prop :=
  ∀ B : Set L, ∀ ξ ∈ B, ∀ η ∈ B, η < ξ → r ξ η → Fits r c s (B ∩ Iic ξ) → Fits r c s (B ∩ Iic η)

private theorem exists_list {c : Set L → Code} (hc : ∀ M M' : Set L, M.Countable →
    M'.Countable → c M = c M' → Iso r M M') {B : Set L} (hB : B.Countable) {p : L} (hp : p ∈ B)
    (hr : ∀ x, r x x) : ∃ s : ℕ → Code, ∀ M,
      Fits r c s M ↔ ∃ η ∈ B, r p η ∧ Iso r M (B ∩ Iic η) := by
  have h1 : {η | η ∈ B ∧ r p η}.Countable := hB.mono fun _ h ↦ h.1
  obtain ⟨t, ht⟩ := h1.exists_eq_range ⟨p, hp, hr p⟩
  have hB' (η : L) : (B ∩ Iic η).Countable := hB.mono inter_subset_left
  refine ⟨fun n ↦ c (B ∩ Iic (t n)), fun M ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨M', hM', h2, n, h3⟩
    have h4 : t n ∈ {η | η ∈ B ∧ r p η} := ht ▸ mem_range_self n
    exact ⟨t n, h4.1, h4.2, h2.trans (hc _ _ hM' (hB' _) h3.symm)⟩
  · rintro ⟨η, hη, h2, h3⟩
    obtain ⟨n, rfl⟩ : η ∈ range t := ht ▸ ⟨hη, h2⟩
    exact ⟨_, hB' _, h3, n, rfl⟩

end Iso

section Family

variable {L : Type} [LinearOrder L] {r : L → L → Prop}

/-- The countable set of elements up to `β` which belongs to `ν`. -/
private def small (a : L → L → Ω₁) (ν : Ω₁) (β : L) : Set L := insert β {ξ | ξ < β ∧ a β ξ ≤ ν}

private theorem exists_common {a : L → L → Ω₁} (ha : ∀ β, ∀ α < β, ∃ d, ∀ ν, d ≤ ν →
    a β α ≤ ν ∧ ∀ ξ < α, (a β ξ ≤ ν ↔ a α ξ ≤ ν)) (p q : L) : ∃ γ d, ∀ ν, d ≤ ν →
      (p ∈ small a ν γ ∧ small a ν p = small a ν γ ∩ Iic p) ∧
      (q ∈ small a ν γ ∧ small a ν q = small a ν γ ∩ Iic q) := by
  have key (β α : L) (h : α ≤ β) : ∃ d, ∀ ν, d ≤ ν →
      α ∈ small a ν β ∧ small a ν α = small a ν β ∩ Iic α := by
    rcases h.eq_or_lt with rfl | h
    · refine ⟨Classical.arbitrary _, fun ν _ ↦ ⟨mem_insert _ _, ?_⟩⟩
      refine (inter_eq_left.2 fun x hx ↦ ?_).symm
      rcases hx with rfl | hx
      · exact le_rfl
      · exact hx.1.le
    · obtain ⟨d, hd⟩ := ha β α h
      refine ⟨d, fun ν hν ↦ ⟨Or.inr ⟨h, (hd ν hν).1⟩, Set.ext fun x ↦ ⟨?_, ?_⟩⟩⟩
      · rintro (rfl | hx)
        · exact ⟨Or.inr ⟨h, (hd ν hν).1⟩, le_rfl⟩
        · exact ⟨Or.inr ⟨hx.1.trans h, ((hd ν hν).2 x hx.1).2 hx.2⟩, hx.1.le⟩
      · rintro ⟨h1, h2⟩
        rcases (mem_Iic.1 h2).eq_or_lt with rfl | h2
        · exact Or.inl rfl
        · rcases h1 with rfl | h1
          · exact (h2.not_gt h).elim
          · exact Or.inr ⟨h2, ((hd ν hν).2 x h2).1 h1.2⟩
  obtain ⟨d, hd⟩ := key (max p q) p (le_max_left _ _)
  obtain ⟨d', hd'⟩ := key (max p q) q (le_max_right _ _)
  exact ⟨max p q, max d d', fun ν hν ↦ ⟨hd ν ((le_max_left _ _).trans hν),
    hd' ν ((le_max_right _ _).trans hν)⟩⟩

private theorem mk_code : #(Ω₁ × (ℕ → Code)) ≤ max (aleph 1) continuum := by
  have h1 : #Ω₁ = aleph 1 := by
    change #(RudinDowker.Index 0) = _
    rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
  have h2 : #Code = continuum := by simp [Code]
  have h3 : #(ℕ → Code) = continuum := by
    rw [← power_def, mk_nat, h2, continuum_power_aleph0]
  rw [mk_prod, lift_id, lift_id, h1, h3]
  exact mul_le_max_of_aleph0_le_left (aleph0_le_aleph 1)

/-- Under the continuum hypothesis every countable ordinal and every list of codes are given by
some large countable ordinal. -/
private theorem exists_index (hCH : continuum.{0} = aleph 1) :
    ∃ g : Ω₁ → Ω₁ × (ℕ → Code), ∀ x, ∃ ξ, x.1 ≤ ξ ∧ g ξ = x := by
  have h1 : #Ω₁ = aleph 1 := by
    change #(RudinDowker.Index 0) = _
    rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
  have h2 : #(Ω₁ × (Ω₁ × (ℕ → Code))) ≤ #Ω₁ := by
    have h3 := mk_code
    rw [hCH, max_self] at h3
    rw [mk_prod, lift_id, lift_id, h1]
    exact (mul_le_mul_right h3 _).trans (mul_eq_self (aleph0_le_aleph 1)).le
  obtain ⟨⟨i, hi⟩⟩ := h2
  refine ⟨fun ξ ↦ (Function.invFun i ξ).2, fun x ↦ ?_⟩
  by_contra! h
  have h3 : range (fun η ↦ i (η, x)) ⊆ Iio x.1 := by
    rintro _ ⟨η, rfl⟩
    refine not_le.1 fun h4 ↦ h _ h4 ?_
    rw [Function.leftInverse_invFun hi]
  have h4 : (univ : Set Ω₁).Countable := by
    refine MapsTo.countable_of_injOn (f := fun η ↦ i (η, x)) (t := range fun η ↦ i (η, x))
      (fun η _ ↦ mem_range_self η) (fun η _ η' _ h5 ↦ (Prod.mk.inj (hi h5)).1)
      ((to_countable (Iio x.1)).mono h3)
  rw [← le_aleph0_iff_set_countable, mk_univ, h1] at h4
  exact h4.not_gt aleph0_lt_aleph_one

/-- Every partial order on `L` is described by sets of countable ordinals. -/
private theorem exists_family [WellFoundedLT L] (hCH : continuum.{0} = aleph 1)
    (hL : ∀ β : L, #(Iio β) ≤ aleph 1) (hr : ∀ x, r x x) (hrt : ∀ x y z, r x y → r y z → r x z) :
    ∃ ν : Ω₁ → Ω₁, (∀ ξ, ν ξ ≤ ξ) ∧ ∃ A : L → Set Ω₁, ∀ p q, r p q ↔
      ∃ δ, ∀ ξ ∈ A p, ξ ∉ A q → ν ξ ≤ δ := by
  obtain ⟨a, hac, ha⟩ := CoherentCountable.exists_coherent hL
  obtain ⟨c, hc⟩ := exists_code r
  obtain ⟨g, hg⟩ := exists_index hCH
  have hsc (ν : Ω₁) (β : L) : (small a ν β).Countable := (hac β ν).insert β
  let ν (ξ : Ω₁) : Ω₁ := min (g ξ).1 ξ
  let A (β : L) : Set Ω₁ := {ξ | Closed r c (g ξ).2 ∧ ∃ η ∈ small a (ν ξ) β,
    Fits r c (g ξ).2 (small a (ν ξ) β ∩ Iic η) ∧ r η β}
  refine ⟨ν, fun ξ ↦ min_le_right _ _, A, fun p q ↦ ⟨fun hpq ↦ ?_, fun ⟨δ, hδ⟩ ↦ ?_⟩⟩
  · obtain ⟨γ, d, hd⟩ := exists_common ha p q
    refine ⟨d, fun ξ hp hq ↦ not_lt.1 fun hdν ↦ hq ?_⟩
    obtain ⟨⟨-, h2⟩, h3, h4⟩ := hd (ν ξ) hdν.le
    obtain ⟨hcl, η, hη, hfit, hηp⟩ := hp
    refine ⟨hcl, ?_⟩
    rw [h2] at hη hfit
    rw [inter_assoc, Iic_inter_Iic, min_eq_right (mem_Iic.1 hη.2)] at hfit
    rw [h4]
    have hηq := hrt η p q hηp hpq
    rcases le_or_gt η q with h | h
    · refine ⟨η, ⟨hη.1, h⟩, ?_, hηq⟩
      rwa [inter_assoc, Iic_inter_Iic, min_eq_right h]
    · refine ⟨q, ⟨h3, le_rfl⟩, ?_, hr q⟩
      rw [inter_assoc, inter_self]
      exact hcl _ η hη.1 q h3 h hηq hfit
  · by_contra hpq
    obtain ⟨γ, d, hd⟩ := exists_common ha p q
    obtain ⟨ν₀, hν₀⟩ := exists_gt (max d δ)
    obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hd ν₀ ((le_max_left _ _).trans hν₀.le)
    obtain ⟨s, hs⟩ := exists_list hc (hsc ν₀ γ) h1 hr
    obtain ⟨ξ, hξ, hgξ⟩ := hg (ν₀, s)
    have hνξ : ν ξ = ν₀ := by
      change min (g ξ).1 ξ = ν₀
      rw [hgξ]
      exact min_eq_left hξ
    refine ((le_max_right d δ).trans_lt hν₀).not_ge (hνξ ▸ hδ ξ ?_ ?_)
    · refine ⟨?_, p, mem_insert _ _, ?_, hr p⟩
      · rw [hgξ]
        intro B x hx y hy hyx hrxy hfit
        obtain ⟨η, hη, hpη, f, hf, hm, hfr⟩ := (hs _).1 hfit
        have hy' : y ∈ B ∩ Iic x := ⟨hy, hyx.le⟩
        have hx' : x ∈ B ∩ Iic x := ⟨hx, le_rfl⟩
        refine (hs _).2 ⟨f y, (hf.mapsTo hy').1, ?_, iso_restrict hf hm hfr hy'⟩
        refine hrt _ _ _ hpη ?_
        rw [← map_top hx hη hf hm]
        exact (hfr x hx' y hy').1 hrxy
      · rw [hgξ, hνξ, h2, inter_assoc, inter_self]
        exact (hs _).2 ⟨p, h1, hr p, Iso.refl _⟩
    · rintro ⟨-, η, hη, hfit, hηq⟩
      rw [hνξ, h4] at hη
      rw [hgξ, hνξ, h4, inter_assoc, Iic_inter_Iic, min_eq_right (mem_Iic.1 hη.2)] at hfit
      obtain ⟨η', hη', hpη', hiso⟩ := (hs _).1 hfit
      obtain rfl := eq_of_iso hη.1 hη' hiso
      exact hpq (hrt _ _ _ hpη' hηq)

end Family

/-- Under the continuum hypothesis every partial order of cardinality `𝔠⁺` is realized by
embeddability between different sets of reals. -/
theorem op1271_of_ch (hCH : continuum.{0} = aleph 1) :
    Opit2Ch57To70.GalwayEveryPosetCardSuccContinuumRealizableInReals := by
  intro P _ hP
  let L : Type := (Order.succ continuum.{0}).ord.ToType
  have hL : #L = #P := by rw [hP, mk_ord_toType]
  obtain ⟨φ⟩ := Cardinal.eq.1 hL
  have hL' (β : L) : #(Iio β) ≤ aleph 1 := by
    rw [← hCH]
    exact Order.lt_succ_iff.1 ((mk_Iio_lt β (by simp [L])).trans_eq (hL.trans hP))
  obtain ⟨ν, hν, A, hA⟩ := exists_family (r := fun x y : L ↦ φ x ≤ φ y) hCH hL'
    (fun _ ↦ le_rfl) fun _ _ _ ↦ le_trans
  obtain ⟨X, hX⟩ := EmbeddableSets.exists_sets hCH hν
  have key (p q : P) : p ≤ q ↔ ∃ e : X (A (φ.symm p)) → X (A (φ.symm q)), IsEmbedding e := by
    rw [hX, ← hA, φ.apply_symm_apply, φ.apply_symm_apply]
  refine ⟨fun p ↦ X (A (φ.symm p)), fun p q h ↦ ?_, key⟩
  have h' : X (A (φ.symm p)) = X (A (φ.symm q)) := h
  refine le_antisymm ((key p q).2 ?_) ((key q p).2 ?_)
  · exact ⟨_, (Homeomorph.setCongr h').isEmbedding⟩
  · exact ⟨_, (Homeomorph.setCongr h'.symm).isEmbedding⟩

end TopologyByExample.OpenProblems.Resolved.PosetsInReals
