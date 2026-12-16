/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle02
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorff.Bundle05
public import TopologyByExample.Theorems.CompactHausdorff.Bundle06
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation

/-!
# `TopologyByExample.Spaces.CompactHausdorff.Bundle10`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
section _Consolidated_001

/-!
# Gruenhage–Nyikos (1993): squares of partial double arrows `D(Q)^2` under `MA(σ-centred) ∧ ¬CH`

This file constructs, under `MA(σ-centred) ∧ ¬CH`, compact Hausdorff spaces of the form `D(Q)^2`
(where `D(Q)` is the partial double arrow splitting `[0, 1]` along a symmetric `Q`-set
`Q ⊆ (0, 1)` of cardinality `ℵ₁`):

1. **Set-theoretic lemmas under `MA(σ-centred) ∧ ¬CH`**:
   * Silver's `Q`-set theorem (`exists_fSigma_of_maSigmaCentred_not_ch`): every subset of any
     `Q ⊆ ℝ` of cardinality at most `ℵ₁` is a relative `F_σ` in `Q`.
   * Countable-avoidance lemma (`exists_avoid_countable_of_maSigmaCentred_not_ch`, from
     `𝔟 = 𝔠 > ℵ₁`): for any sequence `a : ℕ → ℝ` and `Q ⊆ ℝ` of cardinality at most `ℵ₁`,
     there exist `δ n > 0` such that each `q ∈ Q \ range a` satisfies `|q - a n| < δ n` for
     at most finitely many `n`.
2. **Partial double arrow `PartialDoubleArrow Q`**: compact Hausdorff, linearly orderable,
   separable, first-countable, with an order-reversing involution when `Q` is symmetric.
3. **Non-hereditarily-paracompactness of `D(Q)^2`** (ZFC for uncountable symmetric `Q`):
   the anti-diagonal in `(Q × {true})^2` is an uncountable closed discrete subset of a separable
   subspace.
4. **Complete normality (`T₅*`) of `D(Q)^2`** under `MA(σ-centred) ∧ ¬CH`:
   via the countable-union separation lemma, ZFC hereditary Lindelöfness off `Q × Q`, and the
   `Q`-set + `𝔟 > ℵ₁` monotone-curve separation argument on `Q × Q`.
5. **Two concrete `Type 0` compacta**:
   * `GruenhageNyikosZd.Space hMA hnotCH`: zero-dimensional (`Q` dense in `(0, 1)`).
   * `GruenhageNyikosNonZd.Space hMA hnotCH`: neither zero-dimensional nor connected
     (`Q` disjoint from `(1/4, 3/4)`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order Prod.Lex
open scoped TopologyByExample

namespace TopologyByExample.GruenhageNyikos

/-! ## Section 1: Silver's `Q`-set lemma and `𝔟 > ℵ₁` avoidance under `MA(σ-centred) ∧ ¬CH` -/

section SetTheoryLemmas

/-- Rational open intervals in `ℝ` indexed by `ℚ × ℚ`. -/
private def ratIoo (p : ℚ × ℚ) : Set ℝ :=
  Ioo (p.1 : ℝ) (p.2 : ℝ)

private structure QSetCond (Q S : Set ℝ) where
  openIdx : Finset (ℕ × (ℚ × ℚ))
  avoid : Finset (↥(Q \ S) × ℕ)
  hvalid : ∀ u ∈ openIdx, ∀ v ∈ avoid, u.1 = v.2 → v.1.val ∉ ratIoo u.2

private instance instPreorderQSetCond (Q S : Set ℝ) : Preorder (QSetCond Q S) where
  le p q := p.openIdx ⊆ q.openIdx ∧ p.avoid ⊆ q.avoid
  le_refl _ := ⟨subset_rfl, subset_rfl⟩
  le_trans _ _ _ h1 h2 := ⟨h1.1.trans h2.1, h1.2.trans h2.2⟩

private instance instNonemptyQSetCond (Q S : Set ℝ) : Nonempty (QSetCond Q S) :=
  ⟨⟨∅, ∅, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩⟩

private lemma qSetCond_sigmaCentred (Q S : Set ℝ) : SetTheory.IsSigmaCentred (QSetCond Q S) := by
  classical
  refine ⟨range (fun O : Finset (ℕ × (ℚ × ℚ)) ↦ {p : QSetCond Q S | p.openIdx = O}),
    countable_range _, ?_, ?_⟩
  · rintro _ ⟨O, rfl⟩ F hF
    have hO : ∀ p ∈ F, p.openIdx = O := fun p hp ↦ hF (Finset.mem_coe.2 hp)
    refine ⟨⟨O, F.biUnion (fun p ↦ p.avoid), fun u hu v hv huv ↦ ?_⟩,
      fun p hp ↦ ⟨(hO p hp).subset, Finset.subset_biUnion_of_mem _ hp⟩⟩
    obtain ⟨p, hpF, hvp⟩ := Finset.mem_biUnion.1 hv
    exact p.hvalid u (hO p hpF ▸ hu) v hvp huv
  · exact eq_univ_of_forall fun p ↦
      mem_sUnion.2 ⟨{q | q.openIdx = p.openIdx}, ⟨p.openIdx, rfl⟩, rfl⟩

/-- **Silver's `Q`-set theorem under `MA(σ-centred) ∧ ¬CH`**: every subset of `Q ⊆ ℝ` of
cardinality at most `ℵ₁` is a relative `G_δ` in `Q`. -/
theorem exists_gDelta_of_maSigmaCentred_not_ch
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q S : Set ℝ} (hQ : #Q ≤ Cardinal.aleph 1) (hSQ : S ⊆ Q) :
    ∃ G : ℕ → Set ℝ, (∀ n, IsOpen (G n)) ∧ S = Q ∩ ⋂ n, G n := by
  classical
  let Din (q : ↥S) (n : ℕ) : Set (QSetCond Q S) :=
    {p | ∃ ab : ℚ × ℚ, (n, ab) ∈ p.openIdx ∧ q.val ∈ ratIoo ab}
  let Dout (q : ↥(Q \ S)) : Set (QSetCond Q S) :=
    {p | ∃ n : ℕ, (q, n) ∈ p.avoid}
  let f : (↥S × ℕ) ⊕ ↥(Q \ S) → Set (QSetCond Q S) := fun
    | Sum.inl (q, n) => Din q n
    | Sum.inr q => Dout q
  let 𝒟 : Set (Set (QSetCond Q S)) := range f
  have h𝒟 : ∀ d ∈ 𝒟, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨⟨q, n⟩ | q, rfl⟩
    · refine ⟨fun _ _ hpq ⟨ab, hab, hq⟩ ↦ ⟨ab, hpq.1 hab, hq⟩, fun p ↦ ?_⟩
      let bad : Finset ℝ := (p.avoid.filter (fun v ↦ v.2 = n)).image (fun v ↦ v.1.val)
      have hqnot : q.val ∉ bad := by
        intro hmem
        obtain ⟨v, hv, hveq⟩ := Finset.mem_image.1 hmem
        exact v.1.property.2 (hveq ▸ q.property)
      have hopen : IsOpen (bad : Set ℝ)ᶜ := bad.finite_toSet.isClosed.isOpen_compl
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hopen q.val hqnot
      obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (sub_lt_self q.val hε)
      obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (lt_add_of_pos_right q.val hε)
      have hab_sub : ratIoo (a, b) ⊆ (bad : Set ℝ)ᶜ := fun r ⟨hr1, hr2⟩ ↦ hball (by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith)
      refine ⟨⟨insert (n, (a, b)) p.openIdx, p.avoid, fun u hu v hv huv ↦ ?_⟩,
        ⟨(a, b), Finset.mem_insert_self _ _, ha2, hb1⟩, Finset.subset_insert _ _, subset_rfl⟩
      rcases Finset.mem_insert.1 hu with rfl | hup
      · intro hmem
        exact hab_sub hmem (Finset.mem_image.2 ⟨v, Finset.mem_filter.2 ⟨hv, huv.symm⟩, rfl⟩)
      · exact p.hvalid u hup v hv huv
    · refine ⟨fun _ _ hpq ⟨n, hn⟩ ↦ ⟨n, hpq.2 hn⟩, fun p ↦ ?_⟩
      let n : ℕ := (p.openIdx.image Prod.fst).sup id + 1
      have hne : ∀ u ∈ p.openIdx, u.1 ≠ n := fun u hu hEq ↦ by
        have hle : u.1 ≤ (p.openIdx.image Prod.fst).sup id :=
          Finset.le_sup (f := id) (Finset.mem_image_of_mem Prod.fst hu)
        omega
      refine ⟨⟨p.openIdx, insert (q, n) p.avoid, fun u hu v hv huv ↦ ?_⟩,
        ⟨n, Finset.mem_insert_self _ _⟩, subset_rfl, Finset.subset_insert _ _⟩
      rcases Finset.mem_insert.1 hv with rfl | hvp
      · exact (hne u hu huv).elim
      · exact p.hvalid u hu v hvp huv
  have hlt : Cardinal.aleph 1 < 𝔠 :=
    lt_of_le_of_ne Cardinal.aleph_one_le_continuum hnotCH.symm
  have h𝒟_lt : #𝒟 < 𝔠 := by
    have hS : #S ≤ Cardinal.aleph 1 := (Cardinal.mk_le_mk_of_subset hSQ).trans hQ
    have hQS : #(Q \ S : Set ℝ) ≤ Cardinal.aleph 1 :=
      (Cardinal.mk_le_mk_of_subset sdiff_subset).trans hQ
    have h1 : #((↥S × ℕ) ⊕ ↥(Q \ S)) ≤ Cardinal.aleph 1 := by
      have hEq : #((↥S × ℕ) ⊕ ↥(Q \ S)) = #S * ℵ₀ + #(Q \ S : Set ℝ) := by
        simp [Cardinal.mk_sum, Cardinal.mk_prod]
      rw [hEq]
      have ha1 : ℵ₀ ≤ Cardinal.aleph 1 := Cardinal.aleph0_lt_aleph_one.le
      calc #S * ℵ₀ + #(Q \ S : Set ℝ)
          ≤ Cardinal.aleph 1 * Cardinal.aleph 1 + Cardinal.aleph 1 :=
            add_le_add (mul_le_mul' hS ha1) hQS
        _ = Cardinal.aleph 1 + Cardinal.aleph 1 := by rw [Cardinal.mul_eq_self ha1]
        _ = Cardinal.aleph 1 := Cardinal.add_eq_self ha1
    exact ((Cardinal.mk_range_le).trans h1).trans_lt hlt
  obtain ⟨G, hGfilt, hGmeet⟩ := hMA #𝒟 h𝒟_lt (QSetCond Q S) (qSetCond_sigmaCentred Q S) 𝒟 h𝒟 le_rfl
  let U : ℕ → Set ℝ := fun n ↦ ⋃ ab ∈ {ab : ℚ × ℚ | ∃ p ∈ G, (n, ab) ∈ p.openIdx}, ratIoo ab
  refine ⟨U, fun n ↦ isOpen_biUnion fun ab _ ↦ isOpen_Ioo, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_iInter]
  constructor
  · intro hxS
    refine ⟨hSQ hxS, fun n ↦ ?_⟩
    obtain ⟨p, hpG, ab, hab, hxq⟩ := hGmeet (Din ⟨x, hxS⟩ n) ⟨Sum.inl (⟨x, hxS⟩, n), rfl⟩
    exact mem_iUnion₂.2 ⟨ab, ⟨p, hpG, hab⟩, hxq⟩
  · rintro ⟨hxQ, hxU⟩
    by_contra hxnotS
    obtain ⟨p, hpG, n, hn⟩ := hGmeet (Dout ⟨x, hxQ, hxnotS⟩) ⟨Sum.inr ⟨x, hxQ, hxnotS⟩, rfl⟩
    obtain ⟨ab, ⟨q, hqG, hab⟩, hxab⟩ := mem_iUnion₂.1 (hxU n)
    obtain ⟨r, -, hpr, hqr⟩ := hGfilt.2.1 p hpG q hqG
    exact r.hvalid (n, ab) (hqr.1 hab) (⟨x, hxQ, hxnotS⟩, n) (hpr.2 hn) rfl hxab

/-- Under `MA(σ-centred) ∧ ¬CH`, every subset of `Q ⊆ ℝ` of cardinality at most `ℵ₁` is a relative
`F_σ` in `Q`. -/
theorem exists_fSigma_of_maSigmaCentred_not_ch
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q S : Set ℝ} (hQ : #Q ≤ Cardinal.aleph 1) (hSQ : S ⊆ Q) :
    ∃ F : ℕ → Set ℝ, (∀ n, IsClosed (F n)) ∧ S = ⋃ n, F n ∩ Q := by
  obtain ⟨G, hGo, hEq⟩ := exists_gDelta_of_maSigmaCentred_not_ch hMA hnotCH hQ
    (sdiff_subset : Q \ S ⊆ Q)
  refine ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hGo n).isClosed_compl, ?_⟩
  ext x
  simp only [mem_iUnion, mem_inter_iff, mem_compl_iff]
  constructor
  · intro hxS
    have hxnot : x ∉ Q \ S := fun h ↦ h.2 hxS
    rw [hEq] at hxnot
    have hnotall : ¬∀ n, x ∈ G n := fun hall ↦ hxnot ⟨hSQ hxS, mem_iInter.2 hall⟩
    push Not at hnotall
    obtain ⟨n, hn⟩ := hnotall
    exact ⟨n, hn, hSQ hxS⟩
  · rintro ⟨n, hxn, hxQ⟩
    by_contra hxnotS
    have hmem : x ∈ Q ∩ ⋂ k, G k := hEq ▸ ⟨hxQ, hxnotS⟩
    exact hxn (mem_iInter.1 hmem.2 n)

/-- Under `MA(σ-centred) ∧ ¬CH`, `𝔟 = 𝔠 > ℵ₁`, so for any sequence `a : ℕ → ℝ` and any `Q ⊆ ℝ` of
cardinality at most `ℵ₁`, there exist `δ n > 0` such that each `q ∈ Q \ range a` lies within
`δ n` of `a n` for at most finitely many `n`. -/
theorem exists_avoid_countable_of_maSigmaCentred_not_ch
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q : Set ℝ} (hQ : #Q ≤ Cardinal.aleph 1) (a : ℕ → ℝ) :
    ∃ δ : ℕ → ℝ, (∀ n, 0 < δ n) ∧
      ∀ q ∈ Q, (∀ n, q ≠ a n) → {n : ℕ | |q - a n| < δ n}.Finite := by
  classical
  have hbc : CardinalCharacteristics.boundingNumber = 𝔠 :=
    CardinalCharacteristics.boundingNumber_eq_continuum_of_p_eq_c
      (SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred hMA)
  have hlt : Cardinal.aleph 1 < CardinalCharacteristics.boundingNumber :=
    hbc ▸ lt_of_le_of_ne Cardinal.aleph_one_le_continuum hnotCH.symm
  let Q' : Set ℝ := {q ∈ Q | ∀ n, q ≠ a n}
  have hf_ex : ∀ q : Q', ∀ n : ℕ, ∃ k : ℕ, (1 : ℝ) / ((k : ℝ) + 1) < |q.val - a n| := fun q n ↦ by
    have hpos : 0 < |q.val - a n| := abs_pos.2 (sub_ne_zero.2 (q.property.2 n))
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
    exact ⟨k, hk⟩
  choose f hf using hf_ex
  let F : Set (ℕ → ℕ) := range f
  have hFlt : #F < CardinalCharacteristics.boundingNumber := by
    have h1 : #F ≤ #Q' := Cardinal.mk_range_le
    have h2 : #Q' ≤ #Q := Cardinal.mk_le_mk_of_subset (fun _ h ↦ h.1)
    exact (h1.trans (h2.trans hQ)).trans_lt hlt
  have hFbdd : CardinalCharacteristics.IsEventuallyBounded F := by
    by_contra hunb
    exact (not_lt_of_ge (CardinalCharacteristics.IsUnbounded.boundingNumber_le hunb)) hFlt
  obtain ⟨g, hg⟩ := hFbdd
  refine ⟨fun n ↦ 1 / ((g n : ℝ) + 1), fun n ↦ by positivity, fun q hqQ hqne ↦ ?_⟩
  have hdom : ∀ᶠ n in atTop, f ⟨q, hqQ, hqne⟩ n ≤ g n := hg (f ⟨q, hqQ, hqne⟩) (mem_range_self _)
  rw [Filter.eventually_atTop] at hdom
  obtain ⟨N, hN⟩ := hdom
  refine (finite_Iio N).subset fun n hn ↦ ?_
  by_contra hge
  have hge' : N ≤ n := not_lt.1 hge
  have h1 : (1 : ℝ) / ((g n : ℝ) + 1) ≤ (1 : ℝ) / ((f ⟨q, hqQ, hqne⟩ n : ℝ) + 1) := by
    have hle : (f ⟨q, hqQ, hqne⟩ n : ℝ) + 1 ≤ (g n : ℝ) + 1 := by
      exact_mod_cast Nat.add_le_add_right (hN n hge') 1
    exact one_div_le_one_div_of_le (by positivity) hle
  have h2 := hf ⟨q, hqQ, hqne⟩ n
  exact not_lt_of_ge (h1.trans h2.le) hn

end SetTheoryLemmas

/-! ## Section 2: The partial double arrow `PartialDoubleArrow Q` -/

/-- The partial double arrow `D(Q)` on `[0, 1]`, splitting each `q ∈ Q ⊆ (0, 1)` into `(q, false)`
and `(q, true)` and leaving `x ∈ [0, 1] \ Q` unsplit as `(x, true)`, equipped with the
lexicographic order topology. -/
def PartialDoubleArrow (Q : Set ℝ) : Type :=
  {p : ℝ ×ₗ Bool // p.1 ∈ Icc (0 : ℝ) 1 ∧ (p.2 = false → p.1 ∈ Q)}

namespace PartialDoubleArrow

variable {Q : Set ℝ}

/-- Underlying real coordinate `proj : D(Q) → ℝ`. -/
def proj (z : PartialDoubleArrow Q) : ℝ := (ofLex z.val).1

/-- Side bit `side : D(Q) → Bool` (`false` = left point `q⁻`, `true` = right/unsplit point `x⁺`). -/
def side (z : PartialDoubleArrow Q) : Bool := (ofLex z.val).2

/-- Construct a point of `PartialDoubleArrow Q` from `x ∈ [0, 1]` and `b : Bool`. -/
def mk (x : ℝ) (b : Bool) (hx : x ∈ Icc (0 : ℝ) 1) (hb : b = false → x ∈ Q) :
    PartialDoubleArrow Q :=
  ⟨toLex (x, b), hx, hb⟩

/-- Construct the right/unsplit point `(x, true)` for any `x ∈ [0, 1]`. -/
def mkR (x : ℝ) (hx : x ∈ Icc (0 : ℝ) 1) : PartialDoubleArrow Q :=
  mk x true hx (fun h ↦ by simp at h)

/-- Construct the left point `(q, false)` for any `q ∈ Q ⊆ (0, 1)`. -/
def mkL (hQ : Q ⊆ Ioo (0 : ℝ) 1) (q : ℝ) (hq : q ∈ Q) : PartialDoubleArrow Q :=
  mk q false ⟨(hQ hq).1.le, (hQ hq).2.le⟩ (fun _ ↦ hq)

@[simp] theorem proj_mk (x b hx hb) : (mk (Q := Q) x b hx hb).proj = x := rfl
@[simp] theorem side_mk (x b hx hb) : (mk (Q := Q) x b hx hb).side = b := rfl
@[simp] theorem proj_mkR (x hx) : (mkR (Q := Q) x hx).proj = x := rfl
@[simp] theorem side_mkR (x hx) : (mkR (Q := Q) x hx).side = true := rfl
@[simp] theorem proj_mkL (hQ : Q ⊆ Ioo (0 : ℝ) 1) (q hq) : (mkL hQ q hq).proj = q := rfl
@[simp] theorem side_mkL (hQ : Q ⊆ Ioo (0 : ℝ) 1) (q hq) : (mkL hQ q hq).side = false := rfl

@[ext]
theorem ext {z w : PartialDoubleArrow Q} (h1 : z.proj = w.proj) (h2 : z.side = w.side) :
    z = w :=
  Subtype.ext (ofLex.injective (Prod.ext h1 h2))

instance instLinearOrder : LinearOrder (PartialDoubleArrow Q) :=
  inferInstanceAs (LinearOrder {p : ℝ ×ₗ Bool // p.1 ∈ Icc (0 : ℝ) 1 ∧ (p.2 = false → p.1 ∈ Q)})

instance instTopologicalSpace : TopologicalSpace (PartialDoubleArrow Q) :=
  Preorder.topology (PartialDoubleArrow Q)

instance instOrderTopology : OrderTopology (PartialDoubleArrow Q) := ⟨rfl⟩

theorem lt_iff {z w : PartialDoubleArrow Q} :
    z < w ↔ z.proj < w.proj ∨ (z.proj = w.proj ∧ z.side = false ∧ w.side = true) := by
  change z.val < w.val ↔ _
  rw [Prod.Lex.lt_iff]
  simp only [proj, side]
  constructor
  · rintro (h | ⟨h1, h2⟩)
    · exact Or.inl h
    · cases hz : (ofLex z.val).2 <;> cases hw : (ofLex w.val).2
      · rw [hz, hw] at h2; exact absurd h2 (by decide)
      · exact Or.inr ⟨h1, rfl, rfl⟩
      · rw [hz, hw] at h2; exact absurd h2 (by decide)
      · rw [hz, hw] at h2; exact absurd h2 (by decide)
  · rintro (h | ⟨h1, h2, h3⟩)
    · exact Or.inl h
    · exact Or.inr ⟨h1, by simp [h2, h3]⟩

theorem le_iff {z w : PartialDoubleArrow Q} :
    z ≤ w ↔ z.proj < w.proj ∨ (z.proj = w.proj ∧ (z.side = false ∨ w.side = true)) := by
  rw [le_iff_lt_or_eq, lt_iff]
  constructor
  · rintro ((h | ⟨h1, h2, _⟩) | rfl)
    · exact Or.inl h
    · exact Or.inr ⟨h1, Or.inl h2⟩
    · cases hb : z.side
      · exact Or.inr ⟨rfl, Or.inl rfl⟩
      · exact Or.inr ⟨rfl, Or.inr rfl⟩
  · rintro (h | ⟨h1, h2 | h3⟩)
    · exact Or.inl (Or.inl h)
    · cases hw : w.side
      · exact Or.inr (ext h1 (h2.trans hw.symm))
      · exact Or.inl (Or.inr ⟨h1, h2, rfl⟩)
    · cases hz : z.side
      · exact Or.inl (Or.inr ⟨h1, rfl, h3⟩)
      · exact Or.inr (ext h1 (hz.trans h3.symm))

theorem proj_mono : Monotone (proj (Q := Q)) := fun _ _ h ↦ by
  rcases le_iff.1 h with hlt | ⟨hEq, _⟩
  · exact hlt.le
  · exact hEq.le

theorem proj_mem_Icc (z : PartialDoubleArrow Q) : z.proj ∈ Icc (0 : ℝ) 1 := z.property.1

theorem mem_Q_of_side_false {z : PartialDoubleArrow Q} (h : z.side = false) : z.proj ∈ Q :=
  z.property.2 h

theorem side_eq_true_of_notMem {z : PartialDoubleArrow Q} (h : z.proj ∉ Q) : z.side = true := by
  cases hs : z.side
  · exact (h (mem_Q_of_side_false hs)).elim
  · rfl

theorem ici_mkR_eq_ioi_mkL (hQ : Q ⊆ Ioo (0 : ℝ) 1) {q : ℝ} (hq : q ∈ Q) :
    Ici (mkR (Q := Q) q ⟨(hQ hq).1.le, (hQ hq).2.le⟩) = Ioi (mkL hQ q hq) := by
  ext w
  rw [mem_Ici, mem_Ioi, le_iff, lt_iff]
  simp only [proj_mkR, side_mkR, proj_mkL, side_mkL, Bool.true_eq_false, false_or, true_and]

theorem iic_mkL_eq_iio_mkR (hQ : Q ⊆ Ioo (0 : ℝ) 1) {q : ℝ} (hq : q ∈ Q) :
    Iic (mkL hQ q hq) = Iio (mkR (Q := Q) q ⟨(hQ hq).1.le, (hQ hq).2.le⟩) := by
  ext w
  rw [mem_Iic, mem_Iio, le_iff, lt_iff]
  simp only [proj_mkL, side_mkL, proj_mkR, side_mkR, Bool.false_eq_true, or_false, and_true]

theorem isClopen_iic_mkL (hQ : Q ⊆ Ioo (0 : ℝ) 1) {q : ℝ} (hq : q ∈ Q) :
    IsClopen (Iic (mkL hQ q hq)) :=
  ⟨isClosed_Iic, iic_mkL_eq_iio_mkR hQ hq ▸ isOpen_Iio⟩

theorem isClopen_ici_mkR (hQ : Q ⊆ Ioo (0 : ℝ) 1) {q : ℝ} (hq : q ∈ Q) :
    IsClopen (Ici (mkR (Q := Q) q ⟨(hQ hq).1.le, (hQ hq).2.le⟩)) :=
  ⟨isClosed_Ici, ici_mkR_eq_ioi_mkL hQ hq ▸ isOpen_Ioi⟩

open Classical in
/-- The quotient map `DoubleArrow → PartialDoubleArrow Q` collapsing `(x, false)` to `(x, true)`
for `x ∉ Q`. -/
def ofDoubleArrow (_hQ : Q ⊆ Ioo (0 : ℝ) 1) (z : DoubleArrow) : PartialDoubleArrow Q :=
  let x : ℝ := (ofLex z.val).1.val
  let hx : x ∈ Icc (0 : ℝ) 1 := (ofLex z.val).1.property
  if h : (ofLex z.val).2 = false ∧ x ∈ Q then
    mk x false hx (fun _ ↦ h.2)
  else mkR x hx

@[simp]
theorem proj_ofDoubleArrow (hQ : Q ⊆ Ioo (0 : ℝ) 1) (z : DoubleArrow) :
    (ofDoubleArrow hQ z).proj = (ofLex z.val).1.val := by
  dsimp only [ofDoubleArrow]; split_ifs <;> rfl

theorem side_ofDoubleArrow (hQ : Q ⊆ Ioo (0 : ℝ) 1) (z : DoubleArrow) :
    (ofDoubleArrow hQ z).side = false ↔ (ofLex z.val).2 = false ∧ (ofLex z.val).1.val ∈ Q := by
  dsimp only [ofDoubleArrow]
  split_ifs with h
  · simp [h]
  · simp [h]

theorem side_ofDoubleArrow_true (hQ : Q ⊆ Ioo (0 : ℝ) 1) (z : DoubleArrow) :
    (ofDoubleArrow hQ z).side = true ↔ ¬((ofLex z.val).2 = false ∧ (ofLex z.val).1.val ∈ Q) := by
  cases hs : (ofDoubleArrow hQ z).side
  · simp [(side_ofDoubleArrow hQ z).1 hs]
  · simp [← side_ofDoubleArrow hQ z, hs]

private lemma da_lt_iff {z w : DoubleArrow} :
    z < w ↔ (ofLex z.val).1.val < (ofLex w.val).1.val ∨
      ((ofLex z.val).1.val = (ofLex w.val).1.val ∧
        (ofLex z.val).2 = false ∧ (ofLex w.val).2 = true) := by
  change z.val < w.val ↔ _
  rw [Prod.Lex.lt_iff]
  constructor
  · rintro (h | ⟨h1, h2⟩)
    · exact Or.inl h
    · refine Or.inr ⟨congrArg Subtype.val h1, ?_⟩
      cases hz : (ofLex z.val).2 <;> cases hw : (ofLex w.val).2 <;> rw [hz, hw] at h2
      · exact absurd h2 (by decide)
      · exact ⟨rfl, rfl⟩
      · exact absurd h2 (by decide)
      · exact absurd h2 (by decide)
  · rintro (h | ⟨h1, h2, h3⟩)
    · exact Or.inl h
    · exact Or.inr ⟨Subtype.ext h1, by simp [h2, h3]⟩

theorem continuous_ofDoubleArrow (hQ : Q ⊆ Ioo (0 : ℝ) 1) :
    Continuous (ofDoubleArrow hQ) := by
  rw [OrderTopology.topology_eq_generate_intervals (α := PartialDoubleArrow Q),
    continuous_generateFrom_iff]
  rintro _ ⟨a, rfl | rfl⟩
  · by_cases ha : a.side = false
    · have haQ : a.proj ∈ Q := mem_Q_of_side_false ha
      have ha01 : a.proj ∈ Ioo (0 : ℝ) 1 := hQ haQ
      let a' : DoubleArrow := ⟨toLex (⟨a.proj, ha01.1.le, ha01.2.le⟩, false),
        ⟨toLex_le_toLex.2 (Or.inl ha01.1), toLex_le_toLex.2 (Or.inl ha01.2)⟩⟩
      have hEq : ofDoubleArrow hQ ⁻¹' Ioi a = Ioi a' := by
        ext z
        rw [mem_preimage, mem_Ioi, mem_Ioi, lt_iff, da_lt_iff, proj_ofDoubleArrow,
          side_ofDoubleArrow_true]
        change (a.proj < (ofLex z.val).1.val ∨
            (a.proj = (ofLex z.val).1.val ∧ a.side = false ∧ _)) ↔
          (a.proj < (ofLex z.val).1.val ∨
            (a.proj = (ofLex z.val).1.val ∧ false = false ∧ (ofLex z.val).2 = true))
        simp only [ha, true_and]
        constructor
        · rintro (h | ⟨hEq, hnot⟩)
          · exact Or.inl h
          · refine Or.inr ⟨hEq, ?_⟩
            cases hb : (ofLex z.val).2
            · exact (hnot ⟨hb, hEq ▸ haQ⟩).elim
            · rfl
        · rintro (h | ⟨hEq, hbt⟩)
          · exact Or.inl h
          · exact Or.inr ⟨hEq, fun ⟨hf, _⟩ ↦ Bool.false_ne_true (hf.symm.trans hbt)⟩
      exact hEq ▸ isOpen_Ioi
    · have hat : a.side = true := by cases h : a.side <;> simp_all
      by_cases ha1 : a.proj = 1
      · have hEq : ofDoubleArrow hQ ⁻¹' Ioi a = ∅ := by
          ext z
          simp only [mem_preimage, mem_Ioi, mem_empty_iff_false, iff_false, not_lt]
          rw [le_iff]
          rcases lt_or_eq_of_le (ofDoubleArrow hQ z).proj_mem_Icc.2 with hlt | hEq
          · exact Or.inl (ha1 ▸ hlt)
          · exact Or.inr ⟨hEq.trans ha1.symm, Or.inr hat⟩
        exact hEq ▸ isOpen_empty
      · have ha01 : a.proj < 1 := lt_of_le_of_ne a.proj_mem_Icc.2 ha1
        let a' : DoubleArrow := ⟨toLex (⟨a.proj, a.proj_mem_Icc⟩, true),
          ⟨toLex_le_toLex.2 (by
            rcases lt_or_eq_of_le a.proj_mem_Icc.1 with h | h
            · exact Or.inl h
            · exact Or.inr ⟨Subtype.ext h, le_rfl⟩),
           toLex_le_toLex.2 (Or.inl ha01)⟩⟩
        have hEq : ofDoubleArrow hQ ⁻¹' Ioi a = Ioi a' := by
          ext z
          rw [mem_preimage, mem_Ioi, mem_Ioi, lt_iff, da_lt_iff, proj_ofDoubleArrow]
          change (a.proj < (ofLex z.val).1.val ∨
              (a.proj = (ofLex z.val).1.val ∧ a.side = false ∧ _)) ↔
            (a.proj < (ofLex z.val).1.val ∨
              (a.proj = (ofLex z.val).1.val ∧ true = false ∧ _))
          simp [hat]
        exact hEq ▸ isOpen_Ioi
  · by_cases ha0 : a.proj = 0
    · have hEq : ofDoubleArrow hQ ⁻¹' Iio a = ∅ := by
        ext z
        simp only [mem_preimage, mem_Iio, mem_empty_iff_false, iff_false, not_lt]
        rw [le_iff]
        rcases lt_or_eq_of_le (ofDoubleArrow hQ z).proj_mem_Icc.1 with hlt | hEq
        · exact Or.inl (ha0.symm ▸ hlt)
        · refine Or.inr ⟨ha0.trans hEq, Or.inr (side_eq_true_of_notMem fun h ↦ ?_)⟩
          linarith [(hQ h).1]
      exact hEq ▸ isOpen_empty
    · have ha_pos : 0 < a.proj := lt_of_le_of_ne a.proj_mem_Icc.1 (Ne.symm ha0)
      by_cases haQ : a.proj ∈ Q ∧ a.side = true
      · let a' : DoubleArrow := ⟨toLex (⟨a.proj, a.proj_mem_Icc⟩, true),
          ⟨toLex_le_toLex.2 (Or.inl ha_pos), toLex_le_toLex.2 (Or.inl (hQ haQ.1).2)⟩⟩
        have hEq : ofDoubleArrow hQ ⁻¹' Iio a = Iio a' := by
          ext z
          rw [mem_preimage, mem_Iio, mem_Iio, lt_iff, da_lt_iff, proj_ofDoubleArrow,
            side_ofDoubleArrow]
          change ((ofLex z.val).1.val < a.proj ∨
              ((ofLex z.val).1.val = a.proj ∧ ((ofLex z.val).2 = false ∧ (ofLex z.val).1.val ∈ Q) ∧
                a.side = true)) ↔
            ((ofLex z.val).1.val < a.proj ∨
              ((ofLex z.val).1.val = a.proj ∧ (ofLex z.val).2 = false ∧ true = true))
          simp only [haQ.2, and_true]
          constructor
          · rintro (h | ⟨hEq, h1, _⟩)
            · exact Or.inl h
            · exact Or.inr ⟨hEq, h1⟩
          · rintro (h | ⟨hEq, h1⟩)
            · exact Or.inl h
            · exact Or.inr ⟨hEq, h1, hEq.symm ▸ haQ.1⟩
        exact hEq ▸ isOpen_Iio
      · let a' : DoubleArrow := ⟨toLex (⟨a.proj, a.proj_mem_Icc⟩, false),
          ⟨toLex_le_toLex.2 (Or.inl ha_pos), toLex_le_toLex.2 (by
            rcases lt_or_eq_of_le a.proj_mem_Icc.2 with h | h
            · exact Or.inl h
            · exact Or.inr ⟨Subtype.ext h, le_rfl⟩)⟩⟩
        have hEq : ofDoubleArrow hQ ⁻¹' Iio a = Iio a' := by
          ext z
          rw [mem_preimage, mem_Iio, mem_Iio, lt_iff, da_lt_iff, proj_ofDoubleArrow,
            side_ofDoubleArrow]
          change ((ofLex z.val).1.val < a.proj ∨
              ((ofLex z.val).1.val = a.proj ∧ ((ofLex z.val).2 = false ∧ (ofLex z.val).1.val ∈ Q) ∧
                a.side = true)) ↔
            ((ofLex z.val).1.val < a.proj ∨
              ((ofLex z.val).1.val = a.proj ∧ (ofLex z.val).2 = false ∧ false = true))
          constructor
          · rintro (h | ⟨hEq, ⟨_, hzQ⟩, hst⟩)
            · exact Or.inl h
            · exact (haQ ⟨hEq ▸ hzQ, hst⟩).elim
          · rintro (h | ⟨_, _, hf⟩)
            · exact Or.inl h
            · simp at hf
        exact hEq ▸ isOpen_Iio

theorem surjective_ofDoubleArrow (hQ : Q ⊆ Ioo (0 : ℝ) 1) :
    Surjective (ofDoubleArrow hQ) := by
  intro a
  by_cases ha : a.side = false
  · have haQ : a.proj ∈ Q := mem_Q_of_side_false ha
    have ha01 := hQ haQ
    refine ⟨⟨toLex (⟨a.proj, ha01.1.le, ha01.2.le⟩, false),
      ⟨toLex_le_toLex.2 (Or.inl ha01.1), toLex_le_toLex.2 (Or.inl ha01.2)⟩⟩, ?_⟩
    apply ext
    · exact proj_ofDoubleArrow hQ _
    · rw [ha, side_ofDoubleArrow]; exact ⟨rfl, haQ⟩
  · have hat : a.side = true := by cases h : a.side <;> simp_all
    by_cases ha1 : a.proj = 1
    · refine ⟨⟨DoubleArrow.rightEnd, ⟨DoubleArrow.instFactLeftEndLeRightEnd.out, le_rfl⟩⟩, ?_⟩
      have h1not : (1 : ℝ) ∉ Q := fun h ↦ (hQ h).2.ne rfl
      apply ext
      · exact ha1.symm ▸ (proj_ofDoubleArrow hQ _)
      · rw [hat, side_ofDoubleArrow_true]; exact fun ⟨_, h1⟩ ↦ h1not h1
    · have ha1' : a.proj < 1 := lt_of_le_of_ne a.proj_mem_Icc.2 ha1
      refine ⟨⟨toLex (⟨a.proj, a.proj_mem_Icc⟩, true),
        ⟨toLex_le_toLex.2 (by
          rcases lt_or_eq_of_le a.proj_mem_Icc.1 with h | h
          · exact Or.inl h
          · exact Or.inr ⟨Subtype.ext h, le_rfl⟩),
         toLex_le_toLex.2 (Or.inl ha1')⟩⟩, ?_⟩
      apply ext
      · exact proj_ofDoubleArrow hQ _
      · rw [hat, side_ofDoubleArrow_true]; intro ⟨hf, _⟩; exact Bool.false_ne_true hf.symm

theorem compactSpace (hQ : Q ⊆ Ioo (0 : ℝ) 1) : CompactSpace (PartialDoubleArrow Q) := by
  rw [← isCompact_univ_iff, ← (surjective_ofDoubleArrow hQ).range_eq]
  exact isCompact_range (continuous_ofDoubleArrow hQ)

theorem separableSpace (hQ : Q ⊆ Ioo (0 : ℝ) 1) : SeparableSpace (PartialDoubleArrow Q) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense DoubleArrow
  exact ⟨⟨ofDoubleArrow hQ '' D, hDc.image _,
    (surjective_ofDoubleArrow hQ).denseRange.dense_image (continuous_ofDoubleArrow hQ) hDd⟩⟩

theorem continuous_proj (hQ : Q ⊆ Ioo (0 : ℝ) 1) : Continuous (proj (Q := Q)) := by
  rw [OrderTopology.topology_eq_generate_intervals (α := ℝ), continuous_generateFrom_iff]
  rintro _ ⟨a, rfl | rfl⟩
  · by_cases ha0 : a < 0
    · have hEq : proj (Q := Q) ⁻¹' Ioi a = Set.univ :=
        eq_univ_of_forall fun z ↦ lt_of_lt_of_le ha0 z.proj_mem_Icc.1
      exact hEq ▸ isOpen_univ
    · by_cases ha1 : 1 ≤ a
      · have hEq : proj (Q := Q) ⁻¹' Ioi a = ∅ := by
          ext z; simp only [mem_preimage, mem_Ioi, mem_empty_iff_false, iff_false, not_lt]
          exact z.proj_mem_Icc.2.trans ha1
        exact hEq ▸ isOpen_empty
      · have haI : a ∈ Icc (0 : ℝ) 1 := ⟨not_lt.1 ha0, (not_le.1 ha1).le⟩
        have hEq : proj (Q := Q) ⁻¹' Ioi a = Ioi (mkR a haI) := by
          ext z; rw [mem_preimage, mem_Ioi, mem_Ioi, lt_iff]
          simp [proj_mkR, side_mkR]
        exact hEq ▸ isOpen_Ioi
  · by_cases ha0 : a ≤ 0
    · have hEq : proj (Q := Q) ⁻¹' Iio a = ∅ := by
        ext z; simp only [mem_preimage, mem_Iio, mem_empty_iff_false, iff_false, not_lt]
        exact ha0.trans z.proj_mem_Icc.1
      exact hEq ▸ isOpen_empty
    · by_cases ha1 : 1 < a
      · have hEq : proj (Q := Q) ⁻¹' Iio a = Set.univ :=
          eq_univ_of_forall fun z ↦ lt_of_le_of_lt z.proj_mem_Icc.2 ha1
        exact hEq ▸ isOpen_univ
      · have haI : a ∈ Icc (0 : ℝ) 1 := ⟨(not_le.1 ha0).le, not_lt.1 ha1⟩
        by_cases haQ : a ∈ Q
        · have hEq : proj (Q := Q) ⁻¹' Iio a = Iio (mkL hQ a haQ) := by
            ext z; rw [mem_preimage, mem_Iio, mem_Iio, lt_iff]
            simp [proj_mkL, side_mkL]
          exact hEq ▸ isOpen_Iio
        · have hEq : proj (Q := Q) ⁻¹' Iio a = Iio (mkR a haI) := by
            ext z; rw [mem_preimage, mem_Iio, mem_Iio, lt_iff, proj_mkR, side_mkR]
            exact ⟨Or.inl, fun h ↦ h.elim id fun ⟨hEq, hz, _⟩ ↦
              (haQ (hEq ▸ mem_Q_of_side_false hz)).elim⟩
          exact hEq ▸ isOpen_Iio

theorem firstCountableTopology (hQ : Q ⊆ Ioo (0 : ℝ) 1) :
    FirstCountableTopology (PartialDoubleArrow Q) := by
  classical
  refine ⟨fun z ↦ ?_⟩
  let lo (n : ℕ) : Set (PartialDoubleArrow Q) :=
    if z.side = true ∧ z.proj ∈ Q then Ici z
    else proj ⁻¹' Ioi (z.proj - 1 / ((n : ℝ) + 1))
  let hi (n : ℕ) : Set (PartialDoubleArrow Q) :=
    if z.side = false then Iic z
    else proj ⁻¹' Iio (z.proj + 1 / ((n : ℝ) + 1))
  let B (n : ℕ) : Set (PartialDoubleArrow Q) := lo n ∩ hi n
  have hBopen : ∀ n, IsOpen (B n) := fun n ↦ by
    refine IsOpen.inter ?_ ?_
    · dsimp only [lo]
      split_ifs with hz
      · have hzEq : z = mkR z.proj z.proj_mem_Icc := ext rfl hz.1
        rw [hzEq, ici_mkR_eq_ioi_mkL hQ hz.2]; exact isOpen_Ioi
      · exact isOpen_Ioi.preimage (continuous_proj hQ)
    · dsimp only [hi]
      split_ifs with hz
      · have hzEq : z = mkL hQ z.proj (mem_Q_of_side_false hz) := ext rfl hz
        rw [hzEq, iic_mkL_eq_iio_mkR hQ _]; exact isOpen_Iio
      · exact isOpen_Iio.preimage (continuous_proj hQ)
  have hzB : ∀ n, z ∈ B n := fun n ↦ by
    have hε : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    refine ⟨?_, ?_⟩
    · dsimp only [lo]; split_ifs
      · exact mem_Ici.2 le_rfl
      · exact mem_preimage.2 (mem_Ioi.2 (by linarith))
    · dsimp only [hi]; split_ifs
      · exact mem_Iic.2 le_rfl
      · exact mem_preimage.2 (mem_Iio.2 (by linarith))
  have hBanti : Antitone B := fun m n hmn w hw ↦ by
    have hle : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((m : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hmn 1)
    refine ⟨?_, ?_⟩
    · have hw1 := hw.1; dsimp only [lo] at hw1 ⊢; split_ifs at hw1 ⊢
      · exact hw1
      · exact mem_preimage.2 (mem_Ioi.2 (by linarith [mem_Ioi.1 hw1]))
    · have hw2 := hw.2; dsimp only [hi] at hw2 ⊢; split_ifs at hw2 ⊢
      · exact hw2
      · exact mem_preimage.2 (mem_Iio.2 (by linarith [mem_Iio.1 hw2]))
  have hBbasis : (𝓝 z).HasBasis (fun _ : ℕ ↦ True) B := by
    refine ⟨fun V ↦ ⟨fun hV ↦ ?_, fun ⟨n, _, hsub⟩ ↦
      Filter.mem_of_superset ((hBopen n).mem_nhds (hzB n)) hsub⟩⟩
    have hlo : ∀ a < z, ∃ n : ℕ, ∀ w ∈ B n, a < w := fun a ha ↦ by
      rcases lt_iff.1 ha with hlt | ⟨hEq, haf, hzt⟩
      · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
        refine ⟨n, fun w hw ↦ ?_⟩
        have hw1 := hw.1; dsimp only [lo] at hw1; split_ifs at hw1
        · exact lt_of_lt_of_le ha hw1
        · exact lt_iff.2 (Or.inl (by linarith [mem_Ioi.1 hw1]))
      · have hzQ : z.proj ∈ Q := hEq ▸ mem_Q_of_side_false haf
        refine ⟨0, fun w hw ↦ ?_⟩
        have hw1 := hw.1
        simp only [lo, hzt, hzQ, and_self, ↓reduceIte] at hw1
        exact lt_of_lt_of_le ha hw1
    have hhi : ∀ b, z < b → ∃ n : ℕ, ∀ w ∈ B n, w < b := fun b hb ↦ by
      rcases lt_iff.1 hb with hlt | ⟨_, hzf, _⟩
      · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
        refine ⟨n, fun w hw ↦ ?_⟩
        have hw2 := hw.2; dsimp only [hi] at hw2; split_ifs at hw2
        · exact lt_of_le_of_lt hw2 hb
        · exact lt_iff.2 (Or.inl (by linarith [mem_Iio.1 hw2]))
      · refine ⟨0, fun w hw ↦ ?_⟩
        have hw2 := hw.2
        simp only [hi, hzf, ↓reduceIte] at hw2
        exact lt_of_le_of_lt hw2 hb
    rcases CompactHausdorff.orderTopology_nhds_cases hV with hall | ⟨a, ha, hsub⟩ | ⟨b, hb, hsub⟩ |
      ⟨a, b, ha, hb, hsub⟩
    · exact ⟨0, trivial, fun w _ ↦ hall w⟩
    · obtain ⟨n, hn⟩ := hlo a ha; exact ⟨n, trivial, fun w hw ↦ hsub (hn w hw)⟩
    · obtain ⟨n, hn⟩ := hhi b hb; exact ⟨n, trivial, fun w hw ↦ hsub (hn w hw)⟩
    · obtain ⟨n₁, hn₁⟩ := hlo a ha
      obtain ⟨n₂, hn₂⟩ := hhi b hb
      exact ⟨max n₁ n₂, trivial, fun w hw ↦
        hsub ⟨hn₁ w (hBanti (le_max_left _ _) hw), hn₂ w (hBanti (le_max_right _ _) hw)⟩⟩
  exact hBbasis.isCountablyGenerated

open Classical in
/-- Order-reversing homeomorphism of `PartialDoubleArrow Q` when `Q` is symmetric around `1/2`. -/
def symmMap (_hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q)
    (z : PartialDoubleArrow Q) : PartialDoubleArrow Q :=
  let hx : 1 - z.proj ∈ Icc (0 : ℝ) 1 :=
    ⟨by linarith [z.proj_mem_Icc.2], by linarith [z.proj_mem_Icc.1]⟩
  if h : z.proj ∈ Q then
    mk (1 - z.proj) (!z.side) hx (fun _ ↦ hQsym z.proj h)
  else mkR (1 - z.proj) hx

@[simp]
theorem proj_symmMap (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q)
    (z : PartialDoubleArrow Q) : (symmMap hQ hQsym z).proj = 1 - z.proj := by
  dsimp only [symmMap]; split_ifs <;> rfl

theorem side_symmMap_of_mem (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q)
    {z : PartialDoubleArrow Q} (hz : z.proj ∈ Q) :
    (symmMap hQ hQsym z).side = !z.side := by
  simp only [symmMap, hz, ↓reduceDIte, side_mk]

theorem side_symmMap_of_notMem (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q)
    {z : PartialDoubleArrow Q} (hz : z.proj ∉ Q) :
    (symmMap hQ hQsym z).side = true := by
  simp only [symmMap, hz, ↓reduceDIte, side_mkR]

theorem symmMap_involutive (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q) :
    Involutive (symmMap hQ hQsym) := by
  intro z
  by_cases hz : z.proj ∈ Q
  · have hz' : (symmMap hQ hQsym z).proj ∈ Q := by rw [proj_symmMap]; exact hQsym z.proj hz
    apply ext
    · rw [proj_symmMap, proj_symmMap]; ring
    · rw [side_symmMap_of_mem hQ hQsym hz', side_symmMap_of_mem hQ hQsym hz, Bool.not_not]
  · have hz' : (symmMap hQ hQsym z).proj ∉ Q := fun h ↦ by
      rw [proj_symmMap] at h; exact hz (by simpa using hQsym (1 - z.proj) h)
    apply ext
    · rw [proj_symmMap, proj_symmMap]; ring
    · rw [side_symmMap_of_notMem hQ hQsym hz', side_eq_true_of_notMem hz]

theorem symmMap_strictAnti (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q) :
    StrictAnti (symmMap hQ hQsym) := by
  intro z w hzw
  rcases lt_iff.1 hzw with hlt | ⟨hEq, hzf, hwt⟩
  · exact lt_iff.2 (Or.inl (by rw [proj_symmMap, proj_symmMap]; linarith))
  · have hzQ : z.proj ∈ Q := mem_Q_of_side_false hzf
    have hwQ : w.proj ∈ Q := hEq ▸ hzQ
    refine lt_iff.2 (Or.inr ⟨by rw [proj_symmMap, proj_symmMap, hEq], ?_, ?_⟩)
    · rw [side_symmMap_of_mem hQ hQsym hwQ, hwt]; rfl
    · rw [side_symmMap_of_mem hQ hQsym hzQ, hzf]; rfl

/-- Order-reversing symmetry homeomorphism `D(Q) ≃ₜ D(Q)`. -/
def symmHomeo (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q) :
    PartialDoubleArrow Q ≃ₜ PartialDoubleArrow Q :=
  let e : PartialDoubleArrow Q ≃ PartialDoubleArrow Q :=
    (symmMap_involutive hQ hQsym).toPerm
  have hcont : Continuous e := by
    rw [OrderTopology.topology_eq_generate_intervals (α := PartialDoubleArrow Q),
      continuous_generateFrom_iff]
    rintro _ ⟨a, rfl | rfl⟩
    · have hEq : e ⁻¹' Ioi a = Iio (e a) := by
        ext z
        simp only [mem_preimage, mem_Ioi, mem_Iio]
        constructor
        · intro h
          have h1 := symmMap_strictAnti hQ hQsym h
          simpa [e, symmMap_involutive hQ hQsym z] using h1
        · intro h
          have h1 := symmMap_strictAnti hQ hQsym h
          simpa [e, symmMap_involutive hQ hQsym a] using h1
      exact hEq ▸ isOpen_Iio
    · have hEq : e ⁻¹' Iio a = Ioi (e a) := by
        ext z
        simp only [mem_preimage, mem_Iio, mem_Ioi]
        constructor
        · intro h
          have h1 := symmMap_strictAnti hQ hQsym h
          simpa [e, symmMap_involutive hQ hQsym z] using h1
        · intro h
          have h1 := symmMap_strictAnti hQ hQsym h
          simpa [e, symmMap_involutive hQ hQsym a] using h1
      exact hEq ▸ isOpen_Ioi
  { toEquiv := e
    continuous_toFun := hcont
    continuous_invFun := hcont }

theorem zeroDimensionalSpace_of_dense (hQ : Q ⊆ Ioo (0 : ℝ) 1)
    (hdense : ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 → ∃ q ∈ Q, a < q ∧ q < b) :
    ZeroDimensionalSpace (PartialDoubleArrow Q) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {V | IsClopen V}) (fun _ h ↦ h)
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen)
      fun z U hzU hUo ↦ ?_)
  have hlo : ∀ a < z, ∃ V : Set (PartialDoubleArrow Q), IsClopen V ∧ z ∈ V ∧ V ⊆ Ioi a := by
    intro a ha
    rcases lt_iff.1 ha with hlt | ⟨hEq, haf, hzt⟩
    · obtain ⟨q, hqQ, haq, hqz⟩ := hdense a.proj z.proj a.proj_mem_Icc.1 hlt z.proj_mem_Icc.2
      refine ⟨Ici (mkR q ⟨(hQ hqQ).1.le, (hQ hqQ).2.le⟩), isClopen_ici_mkR hQ hqQ,
        le_iff.2 (Or.inl hqz), fun w hw ↦ lt_iff.2 (Or.inl (lt_of_lt_of_le haq (proj_mono hw)))⟩
    · have hzQ : z.proj ∈ Q := hEq ▸ mem_Q_of_side_false haf
      refine ⟨Ici (mkR z.proj ⟨(hQ hzQ).1.le, (hQ hzQ).2.le⟩), isClopen_ici_mkR hQ hzQ,
        le_iff.2 (Or.inr ⟨rfl, Or.inr hzt⟩), fun w hw ↦ ?_⟩
      rcases le_iff.1 hw with hlt | ⟨h1, h2 | h3⟩
      · exact lt_iff.2 (Or.inl (hEq ▸ hlt))
      · rw [side_mkR] at h2; exact (Bool.false_ne_true h2.symm).elim
      · exact lt_iff.2 (Or.inr ⟨hEq.trans h1, haf, h3⟩)
  have hhi : ∀ b, z < b → ∃ V : Set (PartialDoubleArrow Q), IsClopen V ∧ z ∈ V ∧ V ⊆ Iio b := by
    intro b hb
    rcases lt_iff.1 hb with hlt | ⟨hEq, hzf, hbt⟩
    · obtain ⟨q, hqQ, hzq, hqb⟩ := hdense z.proj b.proj z.proj_mem_Icc.1 hlt b.proj_mem_Icc.2
      refine ⟨Iic (mkL hQ q hqQ), isClopen_iic_mkL hQ hqQ,
        le_iff.2 (Or.inl hzq), fun w hw ↦ lt_iff.2 (Or.inl (lt_of_le_of_lt (proj_mono hw) hqb))⟩
    · have hzQ : z.proj ∈ Q := mem_Q_of_side_false hzf
      refine ⟨Iic (mkL hQ z.proj hzQ), isClopen_iic_mkL hQ hzQ,
        le_iff.2 (Or.inr ⟨rfl, Or.inl hzf⟩), fun w hw ↦ ?_⟩
      rcases le_iff.1 hw with hlt | ⟨h1, h2 | h3⟩
      · exact lt_iff.2 (Or.inl (hEq ▸ hlt))
      · exact lt_iff.2 (Or.inr ⟨h1.trans hEq, h2, hbt⟩)
      · rw [side_mkL] at h3; exact (Bool.false_ne_true h3).elim
  rcases CompactHausdorff.orderTopology_nhds_cases (hUo.mem_nhds hzU) with
    hall | ⟨a, ha, hsub⟩ | ⟨b, hb, hsub⟩ | ⟨a, b, ha, hb, hsub⟩
  · exact ⟨Set.univ, isClopen_univ, mem_univ z, fun w _ ↦ hall w⟩
  · obtain ⟨V, hVc, hzV, hVa⟩ := hlo a ha; exact ⟨V, hVc, hzV, hVa.trans hsub⟩
  · obtain ⟨V, hVc, hzV, hVb⟩ := hhi b hb; exact ⟨V, hVc, hzV, hVb.trans hsub⟩
  · obtain ⟨V₁, hV₁c, hzV₁, hV₁a⟩ := hlo a ha
    obtain ⟨V₂, hV₂c, hzV₂, hV₂b⟩ := hhi b hb
    exact ⟨V₁ ∩ V₂, hV₁c.inter hV₂c, ⟨hzV₁, hzV₂⟩, fun w hw ↦ hsub ⟨hV₁a hw.1, hV₂b hw.2⟩⟩

theorem not_zeroDimensionalSpace_of_gap (_hQ : Q ⊆ Ioo (0 : ℝ) 1)
    (hgap : Disjoint Q (Ioo (1 / 4 : ℝ) (3 / 4 : ℝ))) :
    ¬ZeroDimensionalSpace (PartialDoubleArrow Q) := by
  intro hzd
  let emb : Icc (1 / 3 : ℝ) (2 / 3 : ℝ) → PartialDoubleArrow Q :=
    fun t ↦ mkR t.val ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
  have hemb_cont : Continuous emb := by
    rw [OrderTopology.topology_eq_generate_intervals (α := PartialDoubleArrow Q),
      continuous_generateFrom_iff]
    rintro _ ⟨a, rfl | rfl⟩
    · have hEq : emb ⁻¹' Ioi a = {t : Icc (1 / 3 : ℝ) (2 / 3 : ℝ) | a.proj < t.val ∨
          (a.proj = t.val ∧ a.side = false)} := by
        ext t; rw [mem_preimage, mem_Ioi, lt_iff]; simp [emb, proj_mkR, side_mkR]
      rw [hEq]
      by_cases ha : a.proj ∈ Ioo (1 / 4 : ℝ) (3 / 4 : ℝ)
      · have hat : a.side = true := side_eq_true_of_notMem (disjoint_right.1 hgap ha)
        simp only [hat, Bool.true_eq_false, and_false, or_false]
        exact isOpen_Ioi.preimage continuous_subtypeVal
      · have hne : ∀ t : Icc (1 / 3 : ℝ) (2 / 3 : ℝ), a.proj ≠ t.val := fun t hEq' ↦ ha
          ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
        have hEq' : {t : Icc (1 / 3 : ℝ) (2 / 3 : ℝ) | a.proj < t.val ∨
            (a.proj = t.val ∧ a.side = false)} = Subtype.val ⁻¹' Ioi a.proj := by
          ext t; simp [hne t]
        rw [hEq']; exact isOpen_Ioi.preimage continuous_subtypeVal
    · have hEq : emb ⁻¹' Iio a = Subtype.val ⁻¹' Iio a.proj := by
        ext t; rw [mem_preimage, mem_Iio, lt_iff]; simp [emb, proj_mkR, side_mkR]
      rw [hEq]; exact isOpen_Iio.preimage continuous_subtypeVal
  have : ConnectedSpace (Icc (1 / 3 : ℝ) (2 / 3 : ℝ)) :=
    Subtype.connectedSpace (isConnected_Icc (by norm_num : (1 / 3 : ℝ) ≤ 2 / 3))
  have hconn : IsConnected (range emb) := isConnected_range hemb_cont
  let p₁ : PartialDoubleArrow Q := emb ⟨1 / 3, le_rfl, by norm_num⟩
  let p₂ : PartialDoubleArrow Q := emb ⟨2 / 3, by norm_num, le_rfl⟩
  have hne : p₁ ≠ p₂ := fun h ↦ by
    have := congrArg proj h
    norm_num [p₁, p₂, emb, proj_mkR] at this
  have hopen : IsOpen ({p₂}ᶜ : Set (PartialDoubleArrow Q)) := isClosed_singleton.isOpen_compl
  have : ZeroDimensionalSpace (PartialDoubleArrow Q) := hzd
  obtain ⟨V, hVclop, hp₁V, hVsub⟩ := exists_isClopen_mem_of_isOpen hopen hne
  have hp₂notV : p₂ ∉ V := fun h ↦ hVsub h rfl
  obtain ⟨_, _, hxV, hxVc⟩ := hconn.isPreconnected V Vᶜ hVclop.isOpen hVclop.isClosed.isOpen_compl
    (by simp) ⟨p₁, ⟨⟨1 / 3, le_rfl, by norm_num⟩, rfl⟩, hp₁V⟩
    ⟨p₂, ⟨⟨2 / 3, by norm_num, le_rfl⟩, rfl⟩, hp₂notV⟩
  exact hxVc hxV

theorem not_connectedSpace (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQne : Q.Nonempty) :
    ¬ConnectedSpace (PartialDoubleArrow Q) := by
  intro hconn
  obtain ⟨q, hq⟩ := hQne
  have hclop : IsClopen (Iic (mkL hQ q hq)) := isClopen_iic_mkL hQ hq
  rcases isClopen_iff.1 hclop with hemp | hall
  · have hmem : mkL hQ q hq ∈ Iic (mkL hQ q hq) := mem_Iic.2 le_rfl
    rw [hemp] at hmem; exact hmem
  · have hmem : mkR q ⟨(hQ hq).1.le, (hQ hq).2.le⟩ ∈ Iic (mkL hQ q hq) :=
      hall.symm ▸ mem_univ _
    have hlt : mkL hQ q hq < mkR q ⟨(hQ hq).1.le, (hQ hq).2.le⟩ :=
      lt_iff.2 (Or.inr ⟨rfl, rfl, rfl⟩)
    exact not_lt_of_ge (mem_Iic.1 hmem) hlt

end PartialDoubleArrow

/-! ## Section 3: Non-hereditarily-paracompactness and non-hereditary-separability of `D(Q)^2` -/

section NotHereditarilyParacompact

/-- Every closed discrete subset of a separable paracompact space is countable (ZFC). -/
private theorem countable_of_closed_discrete_of_separable_paracompact {Y : Type*}
    [TopologicalSpace Y] [SeparableSpace Y] [ParacompactSpace Y] {L : Set Y}
    (hLc : IsClosed L) (hLdisc : DiscreteTopology L) : L.Countable := by
  classical
  have hopen : ∀ y : L, ∃ U : Set Y, IsOpen U ∧ U ∩ L = {y.val} := fun y ↦ by
    have ho : IsOpen ({y} : Set L) := isOpen_discrete {y}
    obtain ⟨U, hUo, hUL⟩ := isOpen_induced_iff.1 ho
    refine ⟨U, hUo, ?_⟩
    ext z
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hzU, hzL⟩
      have h1 : (⟨z, hzL⟩ : L) ∈ Subtype.val ⁻¹' U := hzU
      rw [hUL, mem_singleton_iff] at h1
      exact congrArg Subtype.val h1
    · rintro rfl
      have h1 : y ∈ Subtype.val ⁻¹' U := by rw [hUL]; exact mem_singleton y
      exact ⟨h1, y.property⟩
  choose U hUo hUL using hopen
  let covSet : Set (Set Y) := insert Lᶜ (range U)
  have hcov_o : ∀ u ∈ covSet, IsOpen u := by
    rintro u (rfl | ⟨y, rfl⟩)
    · exact hLc.isOpen_compl
    · exact hUo y
  have hcov_u : ⋃₀ covSet = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ L
    · exact mem_sUnion.2 ⟨U ⟨z, hz⟩, mem_insert_of_mem _ (mem_range_self _),
        (hUL ⟨z, hz⟩ ▸ mem_singleton z).1⟩
    · exact mem_sUnion.2 ⟨Lᶜ, mem_insert _ _, hz⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ :=
    (paracompactSpace_iff_sets.1 inferInstance) covSet hcov_o hcov_u
  have hpick : ∀ y : L, ∃ V : 𝒱, y.val ∈ V.val := fun y ↦ by
    obtain ⟨V, hV𝒱, hyV⟩ := mem_sUnion.1 (h𝒱cov.symm ▸ mem_univ y.val)
    exact ⟨⟨V, hV𝒱⟩, hyV⟩
  choose idx hidx using hpick
  have hidx_inj : Injective idx := by
    intro y₁ y₂ hEq
    obtain ⟨u, hu, hVu⟩ := h𝒱ref (idx y₁).val (idx y₁).property
    rcases hu with rfl | ⟨z, rfl⟩
    · exact False.elim (hVu (hidx y₁) y₁.property)
    · have h1 : y₁.val = z.val :=
        mem_singleton_iff.1 (hUL z ▸ (show y₁.val ∈ U z ∩ L from ⟨hVu (hidx y₁), y₁.property⟩))
      have h2 : y₂.val = z.val :=
        mem_singleton_iff.1 (hUL z ▸
          (show y₂.val ∈ U z ∩ L from ⟨hVu (hEq ▸ hidx y₂), y₂.property⟩))
      exact Subtype.ext (h1.trans h2.symm)
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense Y
  have hhitD : ∀ y : L, ∃ d : D, d.val ∈ (idx y).val := fun y ↦ by
    obtain ⟨d, hdV, hdD⟩ := hDdense.inter_open_nonempty (idx y).val
      (h𝒱o _ (idx y).property) ⟨y.val, hidx y⟩
    exact ⟨⟨d, hdD⟩, hdV⟩
  choose d hd using hhitD
  have hfib_fin : ∀ x : D, {y : L | d y = x}.Finite := fun x ↦ by
    obtain ⟨W, hWnhd, hWfin⟩ := h𝒱lf x.val
    have hsub : idx '' {y : L | d y = x} ⊆ {V : 𝒱 | (V.val ∩ W).Nonempty} := by
      rintro _ ⟨y, hy, rfl⟩
      exact ⟨x.val, hy ▸ hd y, mem_of_mem_nhds hWnhd⟩
    exact (hWfin.subset hsub).of_finite_image hidx_inj.injOn
  have : Countable D := hDcnt.to_subtype
  have hLall : (Set.univ : Set L) = ⋃ x : D, {y : L | d y = x} := by ext y; simp
  have hcnt : (Set.univ : Set L).Countable :=
    hLall ▸ countable_iUnion fun x ↦ (hfib_fin x).countable
  exact countable_coe_iff.1 (countable_univ_iff.1 hcnt)

/-- For any uncountable symmetric `Q ⊆ (0, 1)`, `D(Q) × D(Q)` is neither hereditarily separable nor
hereditarily paracompact (ZFC). -/
theorem not_hereditarilyParacompact_and_not_hereditarilySeparable_sq
    {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q) (hQnc : ¬Q.Countable) :
    ¬HereditarilyParacompactSpace (PartialDoubleArrow Q × PartialDoubleArrow Q) ∧
    ¬HereditarilySeparableSpace (PartialDoubleArrow Q × PartialDoubleArrow Q) := by
  have : SeparableSpace (PartialDoubleArrow Q) := PartialDoubleArrow.separableSpace hQ
  have hHS : HereditarilySeparableSpace (PartialDoubleArrow Q) :=
    CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable
      ⟨PartialDoubleArrow.instLinearOrder, PartialDoubleArrow.instOrderTopology⟩
  let S₁ : Set (PartialDoubleArrow Q) := {z | z.proj ∈ Q ∧ z.side = true}
  have : SeparableSpace S₁ := hHS.out S₁
  let Y : Set (PartialDoubleArrow Q × PartialDoubleArrow Q) := S₁ ×ˢ S₁
  have : SeparableSpace Y := by
    let e : (S₁ × S₁) ≃ₜ Y :=
      { toFun := fun p ↦ ⟨(p.1.val, p.2.val), p.1.property, p.2.property⟩
        invFun := fun p ↦ (⟨p.val.1, p.property.1⟩, ⟨p.val.2, p.property.2⟩)
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun :=
          ((continuous_subtypeVal.comp continuous_fst).prodMk
            (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
        continuous_invFun :=
          ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
            ((continuous_snd.comp continuous_subtypeVal).subtype_mk _) }
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (S₁ × S₁)
    exact ⟨⟨e '' D, hDc.image _, e.surjective.denseRange.dense_image e.continuous hDd⟩⟩
  let L : Set Y := {p : Y | p.val.1.proj + p.val.2.proj = 1}
  have hLc : IsClosed L := by
    have hcont : Continuous (fun p : Y ↦ p.val.1.proj + p.val.2.proj) :=
      ((PartialDoubleArrow.continuous_proj hQ).comp (continuous_fst.comp continuous_subtypeVal)).add
        ((PartialDoubleArrow.continuous_proj hQ).comp (continuous_snd.comp continuous_subtypeVal))
    exact isClosed_singleton.preimage hcont
  have hLdisc : DiscreteTopology L := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, hpL⟩
    have hq₁ : p.val.1.proj ∈ Q := p.property.1.1
    have hq₂ : p.val.2.proj ∈ Q := p.property.2.1
    let U₁ : Set (PartialDoubleArrow Q) := Ioi (PartialDoubleArrow.mkL hQ p.val.1.proj hq₁)
    let U₂ : Set (PartialDoubleArrow Q) := Ioi (PartialDoubleArrow.mkL hQ p.val.2.proj hq₂)
    rw [isOpen_induced_iff]
    refine ⟨Subtype.val ⁻¹' (U₁ ×ˢ U₂),
      (isOpen_Ioi.prod isOpen_Ioi).preimage continuous_subtypeVal, ?_⟩
    ext ⟨r, hrL⟩
    simp only [mem_preimage, mem_prod, mem_Ioi, mem_singleton_iff, U₁, U₂]
    constructor
    · rintro ⟨h1, h2⟩
      have hge1 : p.val.1.proj ≤ r.val.1.proj :=
        (PartialDoubleArrow.proj_mkL hQ _ hq₁) ▸ PartialDoubleArrow.proj_mono h1.le
      have hge2 : p.val.2.proj ≤ r.val.2.proj :=
        (PartialDoubleArrow.proj_mkL hQ _ hq₂) ▸ PartialDoubleArrow.proj_mono h2.le
      have hp1 : p.val.1.proj + p.val.2.proj = 1 := hpL
      have hr1 : r.val.1.proj + r.val.2.proj = 1 := hrL
      have hEq1 : r.val.1.proj = p.val.1.proj := by linarith
      have hEq2 : r.val.2.proj = p.val.2.proj := by linarith
      apply Subtype.ext; apply Subtype.ext; apply Prod.ext
      · exact PartialDoubleArrow.ext hEq1 (r.property.1.2.trans p.property.1.2.symm)
      · exact PartialDoubleArrow.ext hEq2 (r.property.2.2.trans p.property.2.2.symm)
    · intro hEq
      have hrp : r = p := congrArg Subtype.val hEq
      subst hrp
      exact ⟨PartialDoubleArrow.lt_iff.2 (Or.inr ⟨rfl, rfl, r.property.1.2⟩),
        PartialDoubleArrow.lt_iff.2 (Or.inr ⟨rfl, rfl, r.property.2.2⟩)⟩
  have hLnc : ¬L.Countable := fun hLcnt ↦ hQnc <| by
    let φ : Q → L := fun q ↦
      let q' : ℝ := 1 - q.val
      have hq' : q' ∈ Q := hQsym q.val q.property
      ⟨⟨(PartialDoubleArrow.mkR q.val ⟨(hQ q.property).1.le, (hQ q.property).2.le⟩,
         PartialDoubleArrow.mkR q' ⟨(hQ hq').1.le, (hQ hq').2.le⟩),
        ⟨⟨q.property, rfl⟩, ⟨hq', rfl⟩⟩⟩, by
          change (PartialDoubleArrow.mkR q.val ⟨(hQ q.property).1.le, (hQ q.property).2.le⟩).proj +
            (PartialDoubleArrow.mkR q' ⟨(hQ hq').1.le, (hQ hq').2.le⟩).proj = 1
          simp [q']⟩
    have hφinj : Injective φ := fun q₁ q₂ hEq ↦ Subtype.ext <| by
      have := congrArg (fun z : L ↦ z.val.val.1.proj) hEq
      simpa [φ] using this
    have : Countable L := hLcnt.to_subtype
    exact countable_coe_iff.1 (Function.Injective.countable hφinj)
  refine ⟨fun hhp ↦ ?_, fun hhs ↦ ?_⟩
  · have : ParacompactSpace Y := hhp.out Y
    exact hLnc (countable_of_closed_discrete_of_separable_paracompact hLc hLdisc)
  · let L' : Set (PartialDoubleArrow Q × PartialDoubleArrow Q) :=
      (Subtype.val ∘ Subtype.val : L → _) '' Set.univ
    have : SeparableSpace L' := hhs.out L'
    have hL'disc : DiscreteTopology L' := by
      rw [discreteTopology_iff_isOpen_singleton]
      rintro ⟨_, p, _, rfl⟩
      have ho : IsOpen ({p} : Set L) := isOpen_discrete _
      obtain ⟨V, hVo, hVL⟩ := isOpen_induced_iff.1 ho
      obtain ⟨W, hWo, hWY⟩ := isOpen_induced_iff.1 hVo
      rw [isOpen_induced_iff]
      refine ⟨W, hWo, ?_⟩
      ext ⟨_, q, _, rfl⟩
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro hqW
        have hqV : q.val ∈ V := by rw [← hWY]; exact hqW
        have hq1 : q ∈ Subtype.val ⁻¹' V := hqV
        rw [hVL, mem_singleton_iff] at hq1
        exact Subtype.ext (congrArg (fun z : L ↦ z.val.val) hq1)
      · intro hEq
        have hqp : q = p := Subtype.ext (Subtype.ext (congrArg (Subtype.val : L' → _) hEq))
        subst hqp
        have hpV : q.val ∈ V := by
          have : q ∈ Subtype.val ⁻¹' V := by rw [hVL]; exact mem_singleton _
          exact this
        rw [← hWY] at hpV
        exact hpV
    obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense L'
    have hDall : D = Set.univ := by
      ext z; simp only [mem_univ, iff_true]
      obtain ⟨w, hw1, hw2⟩ :=
        hDdense.inter_open_nonempty {z} (isOpen_discrete {z}) (singleton_nonempty z)
      rwa [mem_singleton_iff.1 hw1] at hw2
    have hL'cnt : L'.Countable := countable_coe_iff.1 (countable_univ_iff.1 (hDall ▸ hDcnt))
    have hinj :
        Injective (Subtype.val ∘ Subtype.val : L → PartialDoubleArrow Q × PartialDoubleArrow Q) :=
      Subtype.val_injective.comp Subtype.val_injective
    have : Countable L :=
      countable_univ_iff.1 ((hL'cnt.preimage hinj).mono (subset_preimage_image _ _))
    exact hLnc (countable_coe_iff.1 this)

end NotHereditarilyParacompact

/-! ## Section 4: Complete normality (`T₅*`) of `D(Q)^2` under `MA(σ-centred) ∧ ¬CH` -/

section CompletelyNormalSq

/-- Countable-union separation lemma: if `A` and `B` are each covered by countably many open sets
whose closures avoid the other set, then `A` and `B` are separated by disjoint open sets. -/
private theorem separated_of_countable_open_covers {Y : Type*} [TopologicalSpace Y]
    {A B : Set Y} {U V : ℕ → Set Y}
    (hUo : ∀ n, IsOpen (U n)) (hVo : ∀ n, IsOpen (V n))
    (hAcov : A ⊆ ⋃ n, U n) (hBcov : B ⊆ ⋃ n, V n)
    (hUB : ∀ n, Disjoint (closure (U n)) B) (hVA : ∀ n, Disjoint (closure (V n)) A) :
    ∃ G H : Set Y, IsOpen G ∧ IsOpen H ∧ A ⊆ G ∧ B ⊆ H ∧ Disjoint G H := by
  let G : Set Y := ⋃ n : ℕ, U n \ ⋃ k ≤ n, closure (V k)
  let H : Set Y := ⋃ n : ℕ, V n \ ⋃ k ≤ n, closure (U k)
  refine ⟨G, H, ?_, ?_, ?_, ?_, ?_⟩
  · refine isOpen_iUnion fun n ↦ (hUo n).sdiff ?_
    exact isClosed_biUnion_finset (s := Finset.range (n + 1)) (f := fun k ↦ closure (V k))
      (fun _ _ ↦ isClosed_closure) |> fun h ↦ by
        convert h using 1; ext x; simp
  · refine isOpen_iUnion fun n ↦ (hVo n).sdiff ?_
    exact isClosed_biUnion_finset (s := Finset.range (n + 1)) (f := fun k ↦ closure (U k))
      (fun _ _ ↦ isClosed_closure) |> fun h ↦ by
        convert h using 1; ext x; simp
  · intro a ha
    obtain ⟨n, han⟩ := mem_iUnion.1 (hAcov ha)
    refine mem_iUnion.2 ⟨n, han, fun hmem ↦ ?_⟩
    obtain ⟨k, _, hak⟩ := mem_iUnion₂.1 hmem
    exact disjoint_left.1 (hVA k) hak ha
  · intro b hb
    obtain ⟨n, hbn⟩ := mem_iUnion.1 (hBcov hb)
    refine mem_iUnion.2 ⟨n, hbn, fun hmem ↦ ?_⟩
    obtain ⟨k, _, hbk⟩ := mem_iUnion₂.1 hmem
    exact disjoint_left.1 (hUB k) hbk hb
  · rw [disjoint_left]
    intro z hzG hzH
    obtain ⟨n, hznU, hznNotV⟩ := mem_iUnion.1 hzG
    obtain ⟨m, hzmV, hzmNotU⟩ := mem_iUnion.1 hzH
    rcases le_total m n with hmn | hnm
    · exact hznNotV (mem_iUnion₂.2 ⟨m, hmn, subset_closure hzmV⟩)
    · exact hzmNotU (mem_iUnion₂.2 ⟨n, hnm, subset_closure hznU⟩)

/-- A countable collection of open sets avoiding `B` in closure, packaged as a `Prop`. -/
private def HasCountableCoverAvoiding {Y : Type*} [TopologicalSpace Y] (S B : Set Y) : Prop :=
  ∃ 𝒰 : Set (Set Y), 𝒰.Countable ∧ (∀ U ∈ 𝒰, IsOpen U ∧ Disjoint (closure U) B) ∧ S ⊆ ⋃₀ 𝒰

private lemma hasCountableCoverAvoiding_mono {Y : Type*} [TopologicalSpace Y] {S₁ S₂ B : Set Y}
    (hsub : S₁ ⊆ S₂) (h : HasCountableCoverAvoiding S₂ B) :
    HasCountableCoverAvoiding S₁ B := by
  obtain ⟨𝒰, hc, hp, hs⟩ := h
  exact ⟨𝒰, hc, hp, hsub.trans hs⟩

private lemma hasCountableCoverAvoiding_union {Y : Type*} [TopologicalSpace Y] {S₁ S₂ B : Set Y}
    (h₁ : HasCountableCoverAvoiding S₁ B) (h₂ : HasCountableCoverAvoiding S₂ B) :
    HasCountableCoverAvoiding (S₁ ∪ S₂) B := by
  obtain ⟨𝒰₁, hc₁, hp₁, hs₁⟩ := h₁
  obtain ⟨𝒰₂, hc₂, hp₂, hs₂⟩ := h₂
  refine ⟨𝒰₁ ∪ 𝒰₂, hc₁.union hc₂, fun U hU ↦ hU.elim (hp₁ U) (hp₂ U), ?_⟩
  rintro x (hx | hx)
  · obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 (hs₁ hx); exact mem_sUnion.2 ⟨U, Or.inl hU, hxU⟩
  · obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 (hs₂ hx); exact mem_sUnion.2 ⟨U, Or.inr hU, hxU⟩

private lemma hasCountableCoverAvoiding_iUnion {Y ι : Type*} [TopologicalSpace Y] [Countable ι]
    {S : ι → Set Y} {B : Set Y} (h : ∀ i, HasCountableCoverAvoiding (S i) B) :
    HasCountableCoverAvoiding (⋃ i, S i) B := by
  choose 𝒰 hc hp hs using h
  refine ⟨⋃ i, 𝒰 i, countable_iUnion hc, fun U hU ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.1 hU; exact hp i U hi
  · obtain ⟨i, hxi⟩ := mem_iUnion.1 hx
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 (hs i hxi)
    exact mem_sUnion.2 ⟨U, mem_iUnion.2 ⟨i, hU⟩, hxU⟩

private lemma hasCountableCoverAvoiding_homeomorph {Y : Type*} [TopologicalSpace Y]
    (e : Y ≃ₜ Y) {S B : Set Y} (h : HasCountableCoverAvoiding (e '' S) (e '' B)) :
    HasCountableCoverAvoiding S B := by
  obtain ⟨𝒰, hc, hp, hs⟩ := h
  refine ⟨(fun U ↦ e ⁻¹' U) '' 𝒰, hc.image _, ?_, ?_⟩
  · rintro _ ⟨U, hU, rfl⟩
    refine ⟨(hp U hU).1.preimage e.continuous, disjoint_left.2 fun x hxU hxB ↦ ?_⟩
    have hxU' : x ∈ e ⁻¹' closure U := (e.preimage_closure U).symm ▸ hxU
    exact disjoint_left.1 (hp U hU).2 hxU' (mem_image_of_mem e hxB)
  · intro x hx
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 (hs (mem_image_of_mem e hx))
    exact mem_sUnion.2 ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, hxU⟩

/-- Open right-half interval `[q⁺, q + r)` in `PartialDoubleArrow Q` (open whenever `q ∈ Q`). -/
private def halfOpenR {Q : Set ℝ} (q r : ℝ) : Set (PartialDoubleArrow Q) :=
  {w | (q < w.proj ∨ (w.proj = q ∧ w.side = true)) ∧ w.proj < q + r}

private lemma isOpen_halfOpenR {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) {q : ℝ} (hq : q ∈ Q) (r : ℝ) :
    IsOpen (halfOpenR (Q := Q) q r) := by
  have hEq : halfOpenR (Q := Q) q r =
      Ioi (PartialDoubleArrow.mkL hQ q hq) ∩ PartialDoubleArrow.proj ⁻¹' Iio (q + r) := by
    ext w
    rw [halfOpenR, mem_ofPred_eq, mem_inter_iff, mem_Ioi, mem_preimage, mem_Iio,
      PartialDoubleArrow.lt_iff]
    simp only [PartialDoubleArrow.proj_mkL, PartialDoubleArrow.side_mkL, true_and, eq_comm (a := q)]
  exact hEq ▸ isOpen_Ioi.inter (isOpen_Iio.preimage (PartialDoubleArrow.continuous_proj hQ))

private lemma exists_halfOpenR_subset_nhds {Q : Set ℝ} (_hQ : Q ⊆ Ioo (0 : ℝ) 1)
    {z : PartialDoubleArrow Q} (_hzQ : z.proj ∈ Q) (hzt : z.side = true)
    {W : Set (PartialDoubleArrow Q)} (hW : W ∈ 𝓝 z) :
    ∃ k : ℕ, halfOpenR (Q := Q) z.proj (1 / ((k : ℝ) + 1)) ⊆ W := by
  have hge : ∀ a < z, ∀ w ∈ halfOpenR (Q := Q) z.proj 1, a < w := fun a ha w hw ↦ by
    rcases hw.1 with hlt | ⟨hEq, hwt⟩
    · exact PartialDoubleArrow.lt_iff.2
        (Or.inl (lt_of_le_of_lt (PartialDoubleArrow.proj_mono ha.le) hlt))
    · exact (PartialDoubleArrow.ext hEq (hwt.trans hzt.symm)) ▸ ha
  have hlt_ex : ∀ b, z < b →
      ∃ k : ℕ, ∀ w ∈ halfOpenR (Q := Q) z.proj (1 / ((k : ℝ) + 1)), w < b := by
    intro b hb
    rcases PartialDoubleArrow.lt_iff.1 hb with hlt | ⟨_, hzf, _⟩
    · obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
      exact ⟨k, fun w hw ↦ PartialDoubleArrow.lt_iff.2 (Or.inl (by linarith [hw.2]))⟩
    · exact (Bool.false_ne_true (hzf.symm.trans hzt)).elim
  have hsub1 : ∀ k : ℕ, halfOpenR (Q := Q) z.proj (1 / ((k : ℝ) + 1)) ⊆ halfOpenR z.proj 1 :=
    fun k w hw ↦ ⟨hw.1, lt_of_lt_of_le hw.2 (by
      have h1 : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 := div_le_one_of_le₀ (by linarith) (by positivity)
      linarith)⟩
  rcases CompactHausdorff.orderTopology_nhds_cases hW with hall | ⟨a, ha, hsub⟩ | ⟨b, hb, hsub⟩ |
    ⟨a, b, ha, hb, hsub⟩
  · exact ⟨0, fun w _ ↦ hall w⟩
  · exact ⟨0, fun w hw ↦ hsub (hge a ha w (hsub1 0 hw))⟩
  · obtain ⟨k, hk⟩ := hlt_ex b hb; exact ⟨k, fun w hw ↦ hsub (hk w hw)⟩
  · obtain ⟨k, hk⟩ := hlt_ex b hb
    exact ⟨k, fun w hw ↦ hsub ⟨hge a ha w (hsub1 k hw), hk w hw⟩⟩

private lemma exists_ratIoo_subset_nhds {Q : Set ℝ} {z : PartialDoubleArrow Q} (hznotQ : z.proj ∉ Q)
    {W : Set (PartialDoubleArrow Q)} (hW : W ∈ 𝓝 z) :
    ∃ r₁ r₂ : ℚ, (r₁ : ℝ) < z.proj ∧ z.proj < (r₂ : ℝ) ∧
      PartialDoubleArrow.proj ⁻¹' Ioo (r₁ : ℝ) (r₂ : ℝ) ⊆ W := by
  have hlo : ∀ a < z, ∃ r₁ : ℚ, (r₁ : ℝ) < z.proj ∧
      ∀ w : PartialDoubleArrow Q, (r₁ : ℝ) < w.proj → a < w := fun a ha ↦ by
    rcases PartialDoubleArrow.lt_iff.1 ha with hlt | ⟨hEq, haf, _⟩
    · obtain ⟨r₁, hr₁1, hr₁2⟩ := exists_rat_btwn hlt
      exact ⟨r₁, hr₁2, fun w hw ↦ PartialDoubleArrow.lt_iff.2 (Or.inl (hr₁1.trans hw))⟩
    · exact (hznotQ (hEq ▸ PartialDoubleArrow.mem_Q_of_side_false haf)).elim
  have hhi : ∀ b, z < b → ∃ r₂ : ℚ, z.proj < (r₂ : ℝ) ∧
      ∀ w : PartialDoubleArrow Q, w.proj < (r₂ : ℝ) → w < b := fun b hb ↦ by
    rcases PartialDoubleArrow.lt_iff.1 hb with hlt | ⟨_, hzf, _⟩
    · obtain ⟨r₂, hr₂1, hr₂2⟩ := exists_rat_btwn hlt
      exact ⟨r₂, hr₂1, fun w hw ↦ PartialDoubleArrow.lt_iff.2 (Or.inl (hw.trans hr₂2))⟩
    · exact (hznotQ (PartialDoubleArrow.mem_Q_of_side_false hzf)).elim
  obtain ⟨r₁0, hr₁0, _⟩ := exists_rat_btwn (sub_lt_self z.proj zero_lt_one)
  obtain ⟨r₂0, _, hr₂0⟩ := exists_rat_btwn (lt_add_of_pos_right z.proj zero_lt_one)
  rcases CompactHausdorff.orderTopology_nhds_cases hW with hall | ⟨a, ha, hsub⟩ | ⟨b, hb, hsub⟩ |
    ⟨a, b, ha, hb, hsub⟩
  · exact ⟨r₁0, r₂0, by linarith, by linarith, fun w _ ↦ hall w⟩
  · obtain ⟨r₁, hr₁, h1⟩ := hlo a ha
    exact ⟨r₁, r₂0, hr₁, by linarith, fun w hw ↦ hsub (h1 w hw.1)⟩
  · obtain ⟨r₂, hr₂, h2⟩ := hhi b hb
    exact ⟨r₁0, r₂, by linarith, hr₂, fun w hw ↦ hsub (h2 w hw.2)⟩
  · obtain ⟨r₁, hr₁, h1⟩ := hlo a ha
    obtain ⟨r₂, hr₂, h2⟩ := hhi b hb
    exact ⟨r₁, r₂, hr₁, hr₂, fun w hw ↦ hsub ⟨h1 w hw.1, h2 w hw.2⟩⟩

/-- `PartialDoubleArrow Q` is hereditarily Lindelöf (continuous image of `DoubleArrow`). -/
private theorem hereditarilyLindelof_partialDoubleArrow {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) :
    HereditarilyLindelofSpace (PartialDoubleArrow Q) := by
  refine ⟨fun S _ ↦ ?_⟩
  have hL : IsLindelof (PartialDoubleArrow.ofDoubleArrow hQ ⁻¹' S) :=
    HereditarilyLindelofSpace.isLindelof _
  have himg : PartialDoubleArrow.ofDoubleArrow hQ ''
      (PartialDoubleArrow.ofDoubleArrow hQ ⁻¹' S) = S :=
    image_preimage_eq S (PartialDoubleArrow.surjective_ofDoubleArrow hQ)
  exact himg ▸ hL.image (PartialDoubleArrow.continuous_ofDoubleArrow hQ)

/-- Any subset of a fixed vertical line `{a} × D(Q)` admits a countable open cover in `D(Q)^2`
avoiding `B` in closure (ZFC, via hereditary Lindelöfness of `D(Q)`). -/
private theorem hasCountableCoverAvoiding_vertical_line {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1)
    {A B : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)} (hAB : Disjoint A (closure B))
    (a : PartialDoubleArrow Q) :
    HasCountableCoverAvoiding {z ∈ A | z.1 = a} B := by
  have : CompactSpace (PartialDoubleArrow Q) := PartialDoubleArrow.compactSpace hQ
  have : HereditarilyLindelofSpace (PartialDoubleArrow Q) :=
    hereditarilyLindelof_partialDoubleArrow hQ
  let S : Set (PartialDoubleArrow Q × PartialDoubleArrow Q) := {z ∈ A | z.1 = a}
  have hpick : ∀ z : S, ∃ U : Set (PartialDoubleArrow Q × PartialDoubleArrow Q),
      IsOpen U ∧ z.val ∈ U ∧ Disjoint (closure U) B := fun z ↦ by
    have hnot : z.val ∉ closure B := disjoint_left.1 hAB z.property.1
    obtain ⟨K, hKnhd, hKc, hKsub⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hnot)
    obtain ⟨U, hUK, hUo, hzU⟩ := mem_nhds_iff.1 hKnhd
    exact ⟨U, hUo, hzU, disjoint_left.2 fun w hwU hwB ↦
      hKsub (closure_minimal hUK hKc hwU) (subset_closure hwB)⟩
  choose U hUo hzU hUB using hpick
  let emb : PartialDoubleArrow Q → PartialDoubleArrow Q × PartialDoubleArrow Q := fun y ↦ (a, y)
  have hemb : Continuous emb := continuous_const.prodMk continuous_id
  have hL : IsLindelof (emb ⁻¹' S) := HereditarilyLindelofSpace.isLindelof _
  obtain ⟨T, hTcnt, hTcov⟩ := (isLindelof_iff_countable_subcover.1 hL) (fun z : S ↦ emb ⁻¹' U z)
    (fun z ↦ (hUo z).preimage hemb) (fun y hy ↦ mem_iUnion.2 ⟨⟨(a, y), hy⟩, hzU ⟨(a, y), hy⟩⟩)
  refine ⟨U '' T, hTcnt.image U, by rintro _ ⟨z, _, rfl⟩; exact ⟨hUo z, hUB z⟩, fun z hzS ↦ ?_⟩
  have hzEq : (a, z.2) = z := Prod.ext hzS.2.symm rfl
  have hy : z.2 ∈ emb ⁻¹' S := by change (a, z.2) ∈ S; rwa [hzEq]
  obtain ⟨u, huT, hzu⟩ := mem_iUnion₂.1 (hTcov hy)
  exact mem_sUnion.2 ⟨U u, ⟨u, huT, rfl⟩, by change (a, z.2) ∈ U u at hzu; rwa [hzEq] at hzu⟩

private theorem hasCountableCoverAvoiding_horizontal_line {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1)
    {A B : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)} (hAB : Disjoint A (closure B))
    (b : PartialDoubleArrow Q) :
    HasCountableCoverAvoiding {z ∈ A | z.2 = b} B := by
  let sw : PartialDoubleArrow Q × PartialDoubleArrow Q ≃ₜ
      PartialDoubleArrow Q × PartialDoubleArrow Q := Homeomorph.prodComm _ _
  have hAB' : Disjoint (sw '' A) (closure (sw '' B)) := by
    rw [← sw.image_closure]
    refine disjoint_left.2 fun _ hx hy ↦ ?_
    rcases hx with ⟨u, huA, rfl⟩
    rcases hy with ⟨v, hvB, hvu⟩
    exact disjoint_left.1 hAB huA ((sw.injective hvu) ▸ hvB)
  have h1 := hasCountableCoverAvoiding_vertical_line hQ hAB' b
  have hEq : sw '' {z ∈ A | z.2 = b} = {z ∈ sw '' A | z.1 = b} := by
    ext ⟨u, v⟩
    simp only [mem_image, mem_ofPred_eq]
    constructor
    · rintro ⟨⟨x, y⟩, ⟨hxy, rfl⟩, hEq⟩
      cases hEq
      exact ⟨⟨(x, y), hxy, rfl⟩, rfl⟩
    · rintro ⟨⟨⟨x, y⟩, hxy, hEq⟩, rfl⟩
      cases hEq
      exact ⟨(x, y), ⟨hxy, rfl⟩, rfl⟩
  exact hasCountableCoverAvoiding_homeomorph sw (hEq ▸ h1)

/-- Open rational box `proj⁻¹(p₁, p₂) × proj⁻¹(r₁, r₂)` in `D(Q)^2`. -/
private def ratBox2 {Q : Set ℝ} (p₁ p₂ r₁ r₂ : ℚ) :
    Set (PartialDoubleArrow Q × PartialDoubleArrow Q) :=
  (PartialDoubleArrow.proj ⁻¹' Ioo (p₁ : ℝ) (p₂ : ℝ)) ×ˢ
    (PartialDoubleArrow.proj ⁻¹' Ioo (r₁ : ℝ) (r₂ : ℝ))

private lemma isOpen_ratBox2 {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) (p₁ p₂ r₁ r₂ : ℚ) :
    IsOpen (ratBox2 (Q := Q) p₁ p₂ r₁ r₂) :=
  (isOpen_Ioo.preimage (PartialDoubleArrow.continuous_proj hQ)).prod
    (isOpen_Ioo.preimage (PartialDoubleArrow.continuous_proj hQ))

/-- ZFC covering of all points of `A` whose Euclidean projection lies outside `proj2(closure B)`. -/
private theorem hasCountableCoverAvoiding_off_projClosure
    {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) {A B : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)} :
    let π₂ : PartialDoubleArrow Q × PartialDoubleArrow Q → ℝ × ℝ := fun p ↦ (p.1.proj, p.2.proj)
    HasCountableCoverAvoiding {z ∈ A | π₂ z ∉ π₂ '' closure B} B := by
  have : CompactSpace (PartialDoubleArrow Q) := PartialDoubleArrow.compactSpace hQ
  let π₂ : PartialDoubleArrow Q × PartialDoubleArrow Q → ℝ × ℝ := fun p ↦ (p.1.proj, p.2.proj)
  have hπcont : Continuous π₂ :=
    (PartialDoubleArrow.continuous_proj hQ).prodMap (PartialDoubleArrow.continuous_proj hQ)
  have hKBc : IsClosed (π₂ '' closure B) := (isClosed_closure.isCompact.image hπcont).isClosed
  let ℬ : Set (Set (PartialDoubleArrow Q × PartialDoubleArrow Q)) :=
    {U | ∃ p₁ p₂ r₁ r₂ : ℚ, U = ratBox2 p₁ p₂ r₁ r₂ ∧ Disjoint (closure U) B}
  have hℬcnt : ℬ.Countable := by
    have hsub : ℬ ⊆ range (fun t : ℚ × ℚ × ℚ × ℚ ↦ ratBox2 t.1 t.2.1 t.2.2.1 t.2.2.2) := by
      rintro U ⟨p₁, p₂, r₁, r₂, rfl, _⟩; exact ⟨(p₁, p₂, r₁, r₂), rfl⟩
    exact (countable_range _).mono hsub
  refine ⟨ℬ, hℬcnt, ?_, fun z ⟨_, hznot⟩ ↦ ?_⟩
  · rintro U ⟨p₁, p₂, r₁, r₂, rfl, hdisj⟩; exact ⟨isOpen_ratBox2 hQ p₁ p₂ r₁ r₂, hdisj⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hKBc.isOpen_compl (π₂ z) hznot
    have hε2 : 0 < ε / 2 := half_pos hε
    obtain ⟨p₁, hp₁1, hp₁2⟩ := exists_rat_btwn (sub_lt_self z.1.proj hε2)
    obtain ⟨p₂, hp₂1, hp₂2⟩ := exists_rat_btwn (lt_add_of_pos_right z.1.proj hε2)
    obtain ⟨r₁, hr₁1, hr₁2⟩ := exists_rat_btwn (sub_lt_self z.2.proj hε2)
    obtain ⟨r₂, hr₂1, hr₂2⟩ := exists_rat_btwn (lt_add_of_pos_right z.2.proj hε2)
    have hdisj : Disjoint (closure (ratBox2 (Q := Q) p₁ p₂ r₁ r₂)) B := by
      rw [disjoint_left]
      intro w hwcl hwB
      have hsub : ratBox2 (Q := Q) p₁ p₂ r₁ r₂ ⊆
          π₂ ⁻¹' (Icc (p₁ : ℝ) (p₂ : ℝ) ×ˢ Icc (r₁ : ℝ) (r₂ : ℝ)) :=
        fun u hu ↦ ⟨⟨hu.1.1.le, hu.1.2.le⟩, ⟨hu.2.1.le, hu.2.2.le⟩⟩
      have hcl : IsClosed (π₂ ⁻¹' (Icc (p₁ : ℝ) (p₂ : ℝ) ×ˢ Icc (r₁ : ℝ) (r₂ : ℝ))) :=
        (isClosed_Icc.prod isClosed_Icc).preimage hπcont
      have hwI := closure_minimal hsub hcl hwcl
      have hdist : dist (π₂ w) (π₂ z) < ε := by
        rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_lt, abs_lt]
        exact ⟨⟨by linarith [hwI.1.1], by linarith [hwI.1.2]⟩,
          ⟨by linarith [hwI.2.1], by linarith [hwI.2.2]⟩⟩
      exact hball hdist ⟨w, subset_closure hwB, rfl⟩
    exact mem_sUnion.2
      ⟨ratBox2 p₁ p₂ r₁ r₂, ⟨p₁, p₂, r₁, r₂, rfl, hdisj⟩, ⟨⟨hp₁2, hp₂1⟩, ⟨hr₁2, hr₂1⟩⟩⟩

/-- ZFC covering of points `z = ((q, true), (y, true)) ∈ A` with `q ∈ Q` and `y ∉ Q`. -/
private theorem hasCountableCoverAvoiding_Q_nonQ_right
    {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) {A B : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)}
    (hAB : Disjoint A (closure B)) :
    HasCountableCoverAvoiding {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∉ Q} B := by
  have : CompactSpace (PartialDoubleArrow Q) := PartialDoubleArrow.compactSpace hQ
  let S (t : ℚ × ℚ × ℕ) : Set (PartialDoubleArrow Q × PartialDoubleArrow Q) :=
    {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = true ∧
      z.2.proj ∈ Ioo (t.1 : ℝ) (t.2.1 : ℝ) ∧
      Disjoint (closure (halfOpenR z.1.proj (1 / ((t.2.2 : ℝ) + 1)) ×ˢ
        (PartialDoubleArrow.proj ⁻¹' Ioo (t.1 : ℝ) (t.2.1 : ℝ)))) (closure B)}
  have hcov : {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∉ Q} ⊆ ⋃ t, S t := by
    intro z ⟨hzA, hzQ, hzt, hynotQ⟩
    have hnot : z ∉ closure B := disjoint_left.1 hAB hzA
    obtain ⟨K, hKnhd, hKc, hKsub⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hnot)
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hKnhd
    obtain ⟨W₁, hW₁, W₂, hW₂, hWsub⟩ := hKnhd
    obtain ⟨k, hk⟩ := exists_halfOpenR_subset_nhds hQ hzQ hzt hW₁
    obtain ⟨r₁, r₂, hr₁, hr₂, hrsub⟩ := exists_ratIoo_subset_nhds hynotQ hW₂
    refine mem_iUnion.2 ⟨(r₁, r₂, k), hzA, hzQ, hzt, ⟨hr₁, hr₂⟩, ?_⟩
    have hprod : halfOpenR z.1.proj (1 / ((k : ℝ) + 1)) ×ˢ
        (PartialDoubleArrow.proj ⁻¹' Ioo (r₁ : ℝ) (r₂ : ℝ)) ⊆ K :=
      (Set.prod_mono hk hrsub).trans hWsub
    exact disjoint_left.2 fun w hwcl hwB ↦ hKsub (closure_minimal hprod hKc hwcl) hwB
  refine hasCountableCoverAvoiding_mono hcov (hasCountableCoverAvoiding_iUnion fun t ↦ ?_)
  rcases t with ⟨r₁, r₂, k⟩
  let F : Set ℝ := (fun p : PartialDoubleArrow Q × PartialDoubleArrow Q ↦ p.1.proj) ''
    (closure B ∩ (Set.univ ×ˢ closure (PartialDoubleArrow.proj ⁻¹' Ioo (r₁ : ℝ) (r₂ : ℝ))))
  have hFc : IsClosed F :=
    ((isClosed_closure.inter (isClosed_univ.prod isClosed_closure)).isCompact.image
      ((PartialDoubleArrow.continuous_proj hQ).comp continuous_fst)).isClosed
  have hgap : ∀ z ∈ S (r₁, r₂, k), Disjoint (Ioo z.1.proj (z.1.proj + 1 / ((k : ℝ) + 1))) F := by
    intro z hz
    rw [disjoint_left]
    rintro x ⟨hx1, hx2⟩ ⟨p, ⟨hpB, _, hp2⟩, rfl⟩
    have hp1 : p.1 ∈ closure (halfOpenR z.1.proj (1 / ((k : ℝ) + 1))) :=
      subset_closure ⟨Or.inl hx1, hx2⟩
    have hpcl : p ∈ closure (halfOpenR z.1.proj (1 / ((k : ℝ) + 1)) ×ˢ
        (PartialDoubleArrow.proj ⁻¹' Ioo (r₁ : ℝ) (r₂ : ℝ))) := by
      rw [closure_prod_eq]; exact ⟨hp1, hp2⟩
    exact disjoint_left.1 hz.2.2.2.2 hpcl hpB
  have hsplit : S (r₁, r₂, k) ⊆ {z ∈ S (r₁, r₂, k) | z.1.proj ∉ F} ∪
      {z ∈ S (r₁, r₂, k) | z.1.proj ∈ F} := fun z hz ↦ by
    by_cases h : z.1.proj ∈ F
    · exact Or.inr ⟨hz, h⟩
    · exact Or.inl ⟨hz, h⟩
  refine hasCountableCoverAvoiding_mono hsplit (hasCountableCoverAvoiding_union ?_ ?_)
  · let ℬ : Set (Set (PartialDoubleArrow Q × PartialDoubleArrow Q)) :=
      {U | ∃ p₁ p₂ : ℚ, U = ratBox2 p₁ p₂ r₁ r₂ ∧ Disjoint (closure U) B}
    have hℬcnt : ℬ.Countable := (countable_range (fun p : ℚ × ℚ ↦ ratBox2 p.1 p.2 r₁ r₂)).mono
      (by rintro U ⟨p₁, p₂, rfl, _⟩; exact ⟨(p₁, p₂), rfl⟩)
    refine ⟨ℬ, hℬcnt, by rintro U ⟨p₁, p₂, rfl, hd⟩; exact ⟨isOpen_ratBox2 hQ p₁ p₂ r₁ r₂, hd⟩,
      fun z ⟨hzS, hznotF⟩ ↦ ?_⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hFc.isOpen_compl z.1.proj hznotF
    have hε2 : 0 < ε / 2 := half_pos hε
    obtain ⟨p₁, hp₁1, hp₁2⟩ := exists_rat_btwn (sub_lt_self z.1.proj hε2)
    obtain ⟨p₂, hp₂1, hp₂2⟩ := exists_rat_btwn (lt_add_of_pos_right z.1.proj hε2)
    have hdisj : Disjoint (closure (ratBox2 (Q := Q) p₁ p₂ r₁ r₂)) B := by
      rw [disjoint_left]
      intro w hwcl hwB
      rw [ratBox2, closure_prod_eq] at hwcl
      have hw1 : w.1.proj ∈ Icc (p₁ : ℝ) (p₂ : ℝ) :=
        closure_minimal (s := PartialDoubleArrow.proj ⁻¹' Ioo (p₁ : ℝ) (p₂ : ℝ))
          (t := PartialDoubleArrow.proj ⁻¹' Icc (p₁ : ℝ) (p₂ : ℝ))
          (fun u hu ↦ ⟨hu.1.le, hu.2.le⟩)
          (isClosed_Icc.preimage (PartialDoubleArrow.continuous_proj hQ)) hwcl.1
      have hwF : w.1.proj ∈ F := ⟨w, ⟨subset_closure hwB, trivial, hwcl.2⟩, rfl⟩
      have hdist : dist w.1.proj z.1.proj < ε := by
        rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hw1.1, hw1.2]
      exact hball hdist hwF
    exact mem_sUnion.2 ⟨ratBox2 p₁ p₂ r₁ r₂, ⟨p₁, p₂, rfl, hdisj⟩, ⟨⟨hp₁2, hp₂1⟩, hzS.2.2.2.1⟩⟩
  · let Qbad : Set ℝ := {q | ∃ z ∈ S (r₁, r₂, k), z.1.proj = q ∧ q ∈ F}
    have hQbad_cnt : Qbad.Countable := by
      have hpick : ∀ q : Qbad, ∃ t : ℚ, q.val < (t : ℝ) ∧ (t : ℝ) < q.val + 1 / ((k : ℝ) + 1) :=
        fun q ↦ exists_rat_btwn (lt_add_of_pos_right q.val (by positivity))
      choose t ht1 ht2 using hpick
      have htinj : Injective t := by
        intro q₁ q₂ hEq
        apply Subtype.ext
        rcases lt_trichotomy q₁.val q₂.val with hlt | hEq' | hgt
        · obtain ⟨z₁, hz₁, hq₁, _⟩ := q₁.property
          obtain ⟨_, _, _, hq₂F⟩ := q₂.property
          have hmem : q₂.val ∈ Ioo z₁.1.proj (z₁.1.proj + 1 / ((k : ℝ) + 1)) :=
            ⟨hq₁ ▸ hlt, by linarith [hq₁, ht1 q₂, ht2 q₁, congrArg (fun r : ℚ ↦ (r : ℝ)) hEq]⟩
          exact False.elim (disjoint_left.1 (hgap z₁ hz₁) hmem hq₂F)
        · exact hEq'
        · obtain ⟨z₂, hz₂, hq₂, _⟩ := q₂.property
          obtain ⟨_, _, _, hq₁F⟩ := q₁.property
          have hmem : q₁.val ∈ Ioo z₂.1.proj (z₂.1.proj + 1 / ((k : ℝ) + 1)) :=
            ⟨hq₂ ▸ hgt, by linarith [hq₂, ht1 q₁, ht2 q₂, congrArg (fun r : ℚ ↦ (r : ℝ)) hEq]⟩
          exact False.elim (disjoint_left.1 (hgap z₂ hz₂) hmem hq₁F)
      exact countable_coe_iff.1 (Function.Injective.countable htinj)
    have : Countable Qbad := hQbad_cnt.to_subtype
    have hsub : {z ∈ S (r₁, r₂, k) | z.1.proj ∈ F} ⊆
        ⋃ q : Qbad, {z ∈ A | z.1 = PartialDoubleArrow.mkR q.val (by
          obtain ⟨z₀, _, hq, _⟩ := q.property; exact hq ▸ z₀.1.proj_mem_Icc)} := by
      intro z ⟨hzS, hzF⟩
      refine mem_iUnion.2 ⟨⟨z.1.proj, z, hzS, rfl, hzF⟩, hzS.1, ?_⟩
      exact PartialDoubleArrow.ext rfl hzS.2.2.1
    exact hasCountableCoverAvoiding_mono hsub
      (hasCountableCoverAvoiding_iUnion fun q : Qbad ↦
        hasCountableCoverAvoiding_vertical_line hQ hAB _)

/-- Left endpoints of complementary intervals of a set `C ⊆ ℝ` are countable. -/
private def leftGapPts (C : Set ℝ) : Set ℝ :=
  {c ∈ C | ∃ d : ℝ, c < d ∧ Disjoint (Ioo c d) C}

private lemma countable_leftGapPts (C : Set ℝ) : (leftGapPts C).Countable := by
  have hpick : ∀ c : leftGapPts C, ∃ r : ℚ, c.val < (r : ℝ) ∧ Disjoint (Ioo c.val (r : ℝ)) C := by
    intro c
    obtain ⟨d, hcd, hdisj⟩ := c.property.2
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hcd
    exact ⟨r, hr1, hdisj.mono_left (Ioo_subset_Ioo_right hr2.le)⟩
  choose r hr1 hr2 using hpick
  have hrinj : Injective r := by
    intro c₁ c₂ hEq
    apply Subtype.ext
    rcases lt_trichotomy c₁.val c₂.val with hlt | hEq' | hgt
    · have hmem : c₂.val ∈ Ioo c₁.val (r c₁ : ℝ) :=
        ⟨hlt, by linarith [hr1 c₂, congrArg (fun q : ℚ ↦ (q : ℝ)) hEq]⟩
      exact False.elim (disjoint_left.1 (hr2 c₁) hmem c₂.property.1)
    · exact hEq'
    · have hmem : c₁.val ∈ Ioo c₂.val (r c₂ : ℝ) :=
        ⟨hgt, by linarith [hr1 c₁, congrArg (fun q : ℚ ↦ (q : ℝ)) hEq]⟩
      exact False.elim (disjoint_left.1 (hr2 c₂) hmem c₁.property.1)
  exact countable_coe_iff.1 (Function.Injective.countable hrinj)

/-- Horizontal and vertical segments of a monotone decreasing set `E ⊆ ℝ × ℝ` occur at only
countably many levels. -/
private lemma countable_monotone_fibers {E : Set (ℝ × ℝ)}
    (hmono : ∀ p ∈ E, ∀ q ∈ E, ¬(p.1 < q.1 ∧ p.2 < q.2)) :
    {x : ℝ | ∃ y₁ y₂ : ℝ, y₁ < y₂ ∧ (x, y₁) ∈ closure E ∧ (x, y₂) ∈ closure E}.Countable ∧
    {y : ℝ | ∃ x₁ x₂ : ℝ, x₁ < x₂ ∧ (x₁, y) ∈ closure E ∧ (x₂, y) ∈ closure E}.Countable := by
  have hcl_mono : ∀ p ∈ closure E, ∀ q ∈ closure E, ¬(p.1 < q.1 ∧ p.2 < q.2) := by
    intro p hp q hq ⟨h1, h2⟩
    let U₁ : Set (ℝ × ℝ) := Iio ((p.1 + q.1) / 2) ×ˢ Iio ((p.2 + q.2) / 2)
    let U₂ : Set (ℝ × ℝ) := Ioi ((p.1 + q.1) / 2) ×ˢ Ioi ((p.2 + q.2) / 2)
    obtain ⟨p', hp'U, hp'E⟩ := mem_closure_iff.1 hp U₁ (isOpen_Iio.prod isOpen_Iio)
      ⟨mem_Iio.2 (by linarith), mem_Iio.2 (by linarith)⟩
    obtain ⟨q', hq'U, hq'E⟩ := mem_closure_iff.1 hq U₂ (isOpen_Ioi.prod isOpen_Ioi)
      ⟨mem_Ioi.2 (by linarith), mem_Ioi.2 (by linarith)⟩
    exact hmono p' hp'E q' hq'E ⟨hp'U.1.trans hq'U.1, hp'U.2.trans hq'U.2⟩
  constructor
  · let V := {x : ℝ | ∃ y₁ y₂ : ℝ, y₁ < y₂ ∧ (x, y₁) ∈ closure E ∧ (x, y₂) ∈ closure E}
    have hpick : ∀ x : V, ∃ r : ℚ, ∃ y₁ y₂ : ℝ, y₁ < (r : ℝ) ∧ (r : ℝ) < y₂ ∧
        (x.val, y₁) ∈ closure E ∧ (x.val, y₂) ∈ closure E := fun x ↦ by
      obtain ⟨y₁, y₂, hlt, h1, h2⟩ := x.property
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
      exact ⟨r, y₁, y₂, hr1, hr2, h1, h2⟩
    choose r hr using hpick
    have hrinj : Injective r := by
      intro x₁ x₂ hEq
      apply Subtype.ext
      obtain ⟨y₁, y₂, hy₁, hy₂, h1a, h1b⟩ := hr x₁
      obtain ⟨z₁, z₂, hz₁, hz₂, h2a, h2b⟩ := hr x₂
      have hrEq : (r x₁ : ℝ) = (r x₂ : ℝ) := congrArg (fun q : ℚ ↦ (q : ℝ)) hEq
      rcases lt_trichotomy x₁.val x₂.val with hlt | hEq' | hgt
      · exact False.elim (hcl_mono (x₁.val, y₁) h1a (x₂.val, z₂) h2b ⟨hlt, by linarith⟩)
      · exact hEq'
      · exact False.elim (hcl_mono (x₂.val, z₁) h2a (x₁.val, y₂) h1b ⟨hgt, by linarith⟩)
    exact countable_coe_iff.1 (Function.Injective.countable hrinj)
  · let H := {y : ℝ | ∃ x₁ x₂ : ℝ, x₁ < x₂ ∧ (x₁, y) ∈ closure E ∧ (x₂, y) ∈ closure E}
    have hpick : ∀ y : H, ∃ r : ℚ, ∃ x₁ x₂ : ℝ, x₁ < (r : ℝ) ∧ (r : ℝ) < x₂ ∧
        (x₁, y.val) ∈ closure E ∧ (x₂, y.val) ∈ closure E := fun y ↦ by
      obtain ⟨x₁, x₂, hlt, h1, h2⟩ := y.property
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
      exact ⟨r, x₁, x₂, hr1, hr2, h1, h2⟩
    choose r hr using hpick
    have hrinj : Injective r := by
      intro y₁ y₂ hEq
      apply Subtype.ext
      obtain ⟨x₁, x₂, hx₁, hx₂, h1a, h1b⟩ := hr y₁
      obtain ⟨w₁, w₂, hw₁, hw₂, h2a, h2b⟩ := hr y₂
      have hrEq : (r y₁ : ℝ) = (r y₂ : ℝ) := congrArg (fun q : ℚ ↦ (q : ℝ)) hEq
      rcases lt_trichotomy y₁.val y₂.val with hlt | hEq' | hgt
      · exact False.elim (hcl_mono (x₁, y₁.val) h1a (w₂, y₂.val) h2b ⟨by linarith, hlt⟩)
      · exact hEq'
      · exact False.elim (hcl_mono (w₁, y₂.val) h2a (x₂, y₁.val) h1b ⟨by linarith, hgt⟩)
    exact countable_coe_iff.1 (Function.Injective.countable hrinj)

/-- Helper: convergence of `mkR (s j)` to `v` in `PartialDoubleArrow Q`. -/
private lemma tendsto_mkR_of_side {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1)
    {s : ℕ → ℝ} {v : PartialDoubleArrow Q}
    (hsIcc : ∀ j, s j ∈ Icc (0 : ℝ) 1) (hstend : Tendsto s atTop (𝓝 v.proj))
    (hR : v.side = true → v.proj ∈ Q → ∀ᶠ j in atTop, v.proj ≤ s j)
    (hL : v.side = false → ∀ᶠ j in atTop, s j < v.proj) :
    Tendsto (fun j ↦ PartialDoubleArrow.mkR (Q := Q) (s j) (hsIcc j)) atTop (𝓝 v) := by
  rw [tendsto_nhds]
  intro W hWo hvW
  by_cases hvQ : v.proj ∈ Q
  · cases hvs : v.side
    · have hlt := hL hvs
      have hlo : ∀ a < v, ∀ᶠ j in atTop, a < PartialDoubleArrow.mkR (s j) (hsIcc j) := fun a ha ↦ by
        rcases PartialDoubleArrow.lt_iff.1 ha with h1 | ⟨_, _, h2⟩
        · exact (hstend.eventually (lt_mem_nhds h1)).mono fun j hj ↦
            PartialDoubleArrow.lt_iff.2 (Or.inl hj)
        · exact (Bool.false_ne_true (hvs.symm.trans h2)).elim
      have hhi : ∀ b, v < b → ∀ᶠ j in atTop, PartialDoubleArrow.mkR (s j) (hsIcc j) < b :=
        fun b hb ↦ hlt.mono fun j hj ↦ PartialDoubleArrow.lt_iff.2
          (Or.inl (lt_of_lt_of_le hj (PartialDoubleArrow.proj_mono hb.le)))
      rcases CompactHausdorff.orderTopology_nhds_cases (hWo.mem_nhds hvW) with
        hall | ⟨a, ha, hsub⟩ | ⟨b, hb, hsub⟩ | ⟨a, b, ha, hb, hsub⟩
      · exact Eventually.of_forall fun _ ↦ hall _
      · exact (hlo a ha).mono fun _ hj ↦ hsub hj
      · exact (hhi b hb).mono fun _ hj ↦ hsub hj
      · exact ((hlo a ha).and (hhi b hb)).mono fun _ ⟨h1, h2⟩ ↦ hsub ⟨h1, h2⟩
    · obtain ⟨k', hk'⟩ := exists_halfOpenR_subset_nhds hQ hvQ hvs (hWo.mem_nhds hvW)
      filter_upwards [hR hvs hvQ, hstend.eventually (gt_mem_nhds
        (lt_add_of_pos_right v.proj (by positivity : (0 : ℝ) < 1 / ((k' : ℝ) + 1))))]
        with j hjge hjlt
      apply hk'
      rcases lt_or_eq_of_le hjge with h | h
      · exact ⟨Or.inl h, hjlt⟩
      · exact ⟨Or.inr ⟨h.symm, rfl⟩, hjlt⟩
  · obtain ⟨r₁', r₂', hr₁', hr₂', hrsub⟩ := exists_ratIoo_subset_nhds hvQ (hWo.mem_nhds hvW)
    exact (hstend.eventually (Ioo_mem_nhds hr₁' hr₂')).mono fun _ hj ↦ hrsub hj

/-- Helper: if `u_j ∈ halfOpenR (s j) _` converges to `v` with `v.side = false`, then eventually
`s j < v.proj`. -/
private lemma eventually_lt_of_tendsto_side_false {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1)
    {s : ℕ → ℝ} {u : ℕ → PartialDoubleArrow Q} {v : PartialDoubleArrow Q}
    (hvs : v.side = false) (hutend : Tendsto u atTop (𝓝 v))
    (hu : ∀ j, s j < (u j).proj ∨ ((u j).proj = s j ∧ (u j).side = true)) :
    ∀ᶠ j in atTop, s j < v.proj := by
  have hvQ : v.proj ∈ Q := PartialDoubleArrow.mem_Q_of_side_false hvs
  have hvEq : v = PartialDoubleArrow.mkL hQ v.proj hvQ := PartialDoubleArrow.ext rfl hvs
  have hopen : IsOpen (Iic v) := hvEq ▸ (PartialDoubleArrow.isClopen_iic_mkL hQ hvQ).isOpen
  filter_upwards [hutend.eventually (hopen.mem_nhds (mem_Iic.2 le_rfl))] with j hj
  rcases hu j with hlt | ⟨hEq, hst⟩
  · exact lt_of_lt_of_le hlt (PartialDoubleArrow.proj_mono hj)
  · rcases PartialDoubleArrow.le_iff.1 hj with h | ⟨_, h2 | h3⟩
    · exact hEq ▸ h
    · exact (Bool.false_ne_true (h2.symm.trans hst)).elim
    · exact (Bool.false_ne_true (hvs.symm.trans h3)).elim

/-- Helper for Case 3 (`x = w.1.proj`, `y = w.2.proj`) of monotone 2D covering. -/
private lemma monotone_Q2_case_eq {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1)
    {A B : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)}
    (hAB : Disjoint A (closure B)) (hBA : Disjoint (closure A) B)
    {E E₁ : Set (ℝ × ℝ)} {D C : Set ℝ}
    (hE₁sub : E₁ ⊆ E)
    (hVE : ∀ p ∈ E₁, ¬∃ y₁ y₂ : ℝ, y₁ < y₂ ∧ (p.1, y₁) ∈ closure E ∧ (p.1, y₂) ∈ closure E)
    (hHE : ∀ p ∈ E₁, ¬∃ x₁ x₂ : ℝ, x₁ < x₂ ∧ (x₁, p.2) ∈ closure E ∧ (x₂, p.2) ∈ closure E)
    (hEQ : ∀ p ∈ E, p.1 ∈ Q ∧ p.2 ∈ Q)
    (hEA : ∀ p (hp : p ∈ E),
      (PartialDoubleArrow.mkR p.1 ⟨(hQ (hEQ p hp).1).1.le, (hQ (hEQ p hp).1).2.le⟩,
       PartialDoubleArrow.mkR p.2 ⟨(hQ (hEQ p hp).2).1.le, (hQ (hEQ p hp).2).2.le⟩) ∈ A)
    (hDsub : D ∩ Q ⊆ Prod.fst '' E₁) (hCsub : C ∩ Q ⊆ Prod.snd '' E₁)
    {w : PartialDoubleArrow Q × PartialDoubleArrow Q} (hwB : w ∈ B)
    (hwD : w.1.proj ∈ D) (hwC : w.2.proj ∈ C) (hwclE : (w.1.proj, w.2.proj) ∈ closure E)
    {p : ℕ → ℝ × ℝ} {u : ℕ → PartialDoubleArrow Q × PartialDoubleArrow Q}
    (hpE : ∀ j, p j ∈ E)
    (hp1t : Tendsto (fun j ↦ (p j).1) atTop (𝓝 w.1.proj))
    (hp2t : Tendsto (fun j ↦ (p j).2) atTop (𝓝 w.2.proj))
    (hu1t : Tendsto (fun j ↦ (u j).1) atTop (𝓝 w.1))
    (hu2t : Tendsto (fun j ↦ (u j).2) atTop (𝓝 w.2))
    (hu1 : ∀ j, (p j).1 < (u j).1.proj ∨ ((u j).1.proj = (p j).1 ∧ (u j).1.side = true))
    (hu2 : ∀ j, (p j).2 < (u j).2.proj ∨ ((u j).2.proj = (p j).2 ∧ (u j).2.side = true))
    (hnot_both_lt : ∀ q ∈ E, ¬(q.1 < w.1.proj ∧ q.2 < w.2.proj)) : False := by
  have hpIcc : ∀ j, (p j).1 ∈ Icc (0 : ℝ) 1 ∧ (p j).2 ∈ Icc (0 : ℝ) 1 := fun j ↦
    ⟨⟨(hQ (hEQ _ (hpE j)).1).1.le, (hQ (hEQ _ (hpE j)).1).2.le⟩,
     ⟨(hQ (hEQ _ (hpE j)).2).1.le, (hQ (hEQ _ (hpE j)).2).2.le⟩⟩
  let zA : ℕ → PartialDoubleArrow Q × PartialDoubleArrow Q := fun j ↦
    (PartialDoubleArrow.mkR (p j).1 (hpIcc j).1, PartialDoubleArrow.mkR (p j).2 (hpIcc j).2)
  have hzA_mem : ∀ j, zA j ∈ A := fun j ↦ hEA _ (hpE j)
  cases hw1s : w.1.side <;> cases hw2s : w.2.side
  · have h1 := eventually_lt_of_tendsto_side_false hQ hw1s hu1t hu1
    have h2 := eventually_lt_of_tendsto_side_false hQ hw2s hu2t hu2
    obtain ⟨j, hj1, hj2⟩ := (h1.and h2).exists
    exact hnot_both_lt _ (hpE j) ⟨hj1, hj2⟩
  · have h1lt := eventually_lt_of_tendsto_side_false hQ hw1s hu1t hu1
    have h2ge : ∀ᶠ j in atTop, w.2.proj ≤ (p j).2 :=
      h1lt.mono fun j hj1 ↦ not_lt.1 fun hj2 ↦ hnot_both_lt _ (hpE j) ⟨hj1, hj2⟩
    have hztend : Tendsto zA atTop (𝓝 w) :=
      (tendsto_mkR_of_side hQ (fun j ↦ (hpIcc j).1) hp1t
        (fun h ↦ (Bool.false_ne_true (hw1s.symm.trans h)).elim) (fun _ ↦ h1lt)).prodMk_nhds
      (tendsto_mkR_of_side hQ (fun j ↦ (hpIcc j).2) hp2t
        (fun _ _ ↦ h2ge) (fun h ↦ (Bool.false_ne_true (h.symm.trans hw2s)).elim))
    exact disjoint_left.1 hBA (mem_closure_of_tendsto hztend (Eventually.of_forall hzA_mem)) hwB
  · have h2lt := eventually_lt_of_tendsto_side_false hQ hw2s hu2t hu2
    have h1ge : ∀ᶠ j in atTop, w.1.proj ≤ (p j).1 :=
      h2lt.mono fun j hj2 ↦ not_lt.1 fun hj1 ↦ hnot_both_lt _ (hpE j) ⟨hj1, hj2⟩
    have hztend : Tendsto zA atTop (𝓝 w) :=
      (tendsto_mkR_of_side hQ (fun j ↦ (hpIcc j).1) hp1t
        (fun _ _ ↦ h1ge) (fun h ↦ (Bool.false_ne_true (h.symm.trans hw1s)).elim)).prodMk_nhds
      (tendsto_mkR_of_side hQ (fun j ↦ (hpIcc j).2) hp2t
        (fun h ↦ (Bool.false_ne_true (hw2s.symm.trans h)).elim) (fun _ ↦ h2lt))
    exact disjoint_left.1 hBA (mem_closure_of_tendsto hztend (Eventually.of_forall hzA_mem)) hwB
  · by_cases hw1Q : w.1.proj ∈ Q
    · obtain ⟨q', hq'E₁, hq'1⟩ := hDsub ⟨hwD, hw1Q⟩
      have hq'2 : q'.2 = w.2.proj := by
        by_contra hne
        rcases lt_or_gt_of_ne hne with hlt | hgt
        · exact hVE q' hq'E₁ ⟨q'.2, w.2.proj, hlt, subset_closure (hE₁sub hq'E₁), hq'1.symm ▸ hwclE⟩
        · exact hVE q' hq'E₁ ⟨w.2.proj, q'.2, hgt, hq'1.symm ▸ hwclE, subset_closure (hE₁sub hq'E₁)⟩
      have hEqw : w = (PartialDoubleArrow.mkR q'.1 ⟨(hQ (hEQ q' (hE₁sub hq'E₁)).1).1.le,
          (hQ (hEQ q' (hE₁sub hq'E₁)).1).2.le⟩,
        PartialDoubleArrow.mkR q'.2 ⟨(hQ (hEQ q' (hE₁sub hq'E₁)).2).1.le,
          (hQ (hEQ q' (hE₁sub hq'E₁)).2).2.le⟩) :=
        Prod.ext (PartialDoubleArrow.ext hq'1.symm hw1s) (PartialDoubleArrow.ext hq'2.symm hw2s)
      exact disjoint_left.1 hAB (hEqw ▸ hEA q' (hE₁sub hq'E₁)) (subset_closure hwB)
    · by_cases hw2Q : w.2.proj ∈ Q
      · obtain ⟨q', hq'E₁, hq'2⟩ := hCsub ⟨hwC, hw2Q⟩
        have hq'1 : q'.1 = w.1.proj := by
          by_contra hne
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · exact hHE q' hq'E₁
              ⟨q'.1, w.1.proj, hlt, subset_closure (hE₁sub hq'E₁), hq'2.symm ▸ hwclE⟩
          · exact hHE q' hq'E₁
              ⟨w.1.proj, q'.1, hgt, hq'2.symm ▸ hwclE, subset_closure (hE₁sub hq'E₁)⟩
        have hEqw : w = (PartialDoubleArrow.mkR q'.1 ⟨(hQ (hEQ q' (hE₁sub hq'E₁)).1).1.le,
            (hQ (hEQ q' (hE₁sub hq'E₁)).1).2.le⟩,
          PartialDoubleArrow.mkR q'.2 ⟨(hQ (hEQ q' (hE₁sub hq'E₁)).2).1.le,
            (hQ (hEQ q' (hE₁sub hq'E₁)).2).2.le⟩) :=
          Prod.ext (PartialDoubleArrow.ext hq'1.symm hw1s) (PartialDoubleArrow.ext hq'2.symm hw2s)
        exact disjoint_left.1 hAB (hEqw ▸ hEA q' (hE₁sub hq'E₁)) (subset_closure hwB)
      · have hztend : Tendsto zA atTop (𝓝 w) :=
          (tendsto_mkR_of_side hQ (fun j ↦ (hpIcc j).1) hp1t
            (fun _ h ↦ (hw1Q h).elim)
            (fun h ↦ (Bool.false_ne_true (h.symm.trans hw1s)).elim)).prodMk_nhds
          (tendsto_mkR_of_side hQ (fun j ↦ (hpIcc j).2) hp2t
            (fun _ h ↦ (hw2Q h).elim)
            (fun h ↦ (Bool.false_ne_true (h.symm.trans hw2s)).elim))
        exact disjoint_left.1 hBA (mem_closure_of_tendsto hztend (Eventually.of_forall hzA_mem)) hwB

/-- Helper for Case 1 (`x < w.1.proj`, `y = w.2.proj`) of monotone 2D covering. -/
private lemma monotone_Q2_case_strict_lt {E Emn : Set (ℝ × ℝ)}
    {G₁ : Set ℝ} {c₁ δ₁ : ℕ → ℝ} {b₁Fun : ℝ → ℝ}
    (hEmnE : Emn ⊆ E)
    (hEmn0 : ∀ q ∈ Emn, 0 ≤ q.2)
    (hHE : ∀ q ∈ Emn, ¬∃ x₁ x₂ : ℝ, x₁ < x₂ ∧ (x₁, q.2) ∈ closure E ∧ (x₂, q.2) ∈ closure E)
    (hcl_mono : ∀ a ∈ closure E, ∀ b ∈ closure E, ¬(a.1 < b.1 ∧ a.2 < b.2))
    (hG₁ : G₁ = leftGapPts (closure (Prod.fst '' Emn)))
    (hc₁sub : G₁ ⊆ range c₁) (hδ₁pos : ∀ i, 0 < δ₁ i)
    (hb₁Fun : ∀ c, b₁Fun c = sInf {y : ℝ | ∃ x ≤ c, (x, y) ∈ Emn})
    {x y w1 : ℝ} (hxlt : x < w1) (hxy_clE : (x, y) ∈ closure Emn)
    {p : ℕ → ℝ × ℝ} {u1 : ℕ → ℝ}
    (hpEmn : ∀ j, p j ∈ Emn) (hpnotG₁ : ∀ j, (p j).1 ∉ G₁)
    (hp1t : Tendsto (fun j ↦ (p j).1) atTop (𝓝 x))
    (hp2t : Tendsto (fun j ↦ (p j).2) atTop (𝓝 y))
    (hu1t : Tendsto u1 atTop (𝓝 w1))
    (hr₁spec : ∀ j i, c₁ i ∈ G₁ → (p j).1 < c₁ i → |(p j).2 - b₁Fun (c₁ i)| < δ₁ i →
      u1 j < (p j).1 + (c₁ i - (p j).1) / 2)
    (hnot_both_lt : ∀ q ∈ E, ¬(q.1 < w1 ∧ q.2 < y)) : False := by
  have hdisj1 : Disjoint (Ioo x w1) (closure (Prod.fst '' Emn)) := by
    rw [disjoint_left]
    intro t ⟨ht1, ht2⟩ htC₁
    obtain ⟨q₁, hq₁I, ⟨q, hqEmn, rfl⟩⟩ := mem_closure_iff.1 htC₁ (Ioo x w1) isOpen_Ioo ⟨ht1, ht2⟩
    have hq2ge : y ≤ q.2 := by
      by_contra hlt; push Not at hlt; exact hnot_both_lt q (hEmnE hqEmn) ⟨hq₁I.2, hlt⟩
    rcases lt_or_eq_of_le hq2ge with hq2gt | hq2eq
    · exact hcl_mono (x, y) (closure_mono hEmnE hxy_clE) q
        (subset_closure (hEmnE hqEmn)) ⟨hq₁I.1, hq2gt⟩
    · exact hHE q hqEmn ⟨x, q.1, hq₁I.1, hq2eq ▸ closure_mono hEmnE hxy_clE,
        subset_closure (hEmnE hqEmn)⟩
  have hxG₁ : x ∈ G₁ := hG₁ ▸ ⟨mem_closure_of_tendsto hp1t
    (Eventually.of_forall fun j ↦ ⟨p j, hpEmn j, rfl⟩), w1, hxlt, hdisj1⟩
  obtain ⟨i, hic₁⟩ := hc₁sub hxG₁
  have hq1_le : ∀ᶠ j in atTop, (p j).1 < x := by
    filter_upwards [hp1t.eventually (gt_mem_nhds hxlt)] with j hjlt
    have hne : (p j).1 ≠ x := fun hEq ↦ hpnotG₁ j (hEq ▸ hxG₁)
    have hnotgt : ¬(x < (p j).1) := fun hgt ↦
      disjoint_left.1 hdisj1 ⟨hgt, hjlt⟩ (subset_closure ⟨p j, hpEmn j, rfl⟩)
    exact lt_of_le_of_ne (not_lt.1 hnotgt) hne
  have hb₁_eq : b₁Fun x = y := by
    rw [hb₁Fun]
    apply le_antisymm
    · refine ge_of_tendsto hp2t ?_
      filter_upwards [hq1_le] with j hjlt
      exact csInf_le ⟨0, fun t ⟨q₁, _, hqEmn⟩ ↦ hEmn0 (q₁, t) hqEmn⟩ ⟨(p j).1, hjlt.le, hpEmn j⟩
    · have hneS : {t : ℝ | ∃ q₁ ≤ x, (q₁, t) ∈ Emn}.Nonempty := by
        obtain ⟨j, hj⟩ := hq1_le.exists; exact ⟨(p j).2, (p j).1, hj.le, hpEmn j⟩
      refine le_csInf hneS fun t ⟨q₁, hq₁le, hqEmn⟩ ↦ ?_
      by_contra hlt; push Not at hlt
      exact hnot_both_lt (q₁, t) (hEmnE hqEmn) ⟨lt_of_le_of_lt hq₁le hxlt, hlt⟩
  have hev_dist : ∀ᶠ j in atTop, |(p j).2 - b₁Fun (c₁ i)| < δ₁ i := by
    rw [hic₁, hb₁_eq]
    have h0 : Tendsto (fun j ↦ |(p j).2 - y|) atTop (𝓝 0) := by
      simpa [sub_self] using (hp2t.sub (tendsto_const_nhds (x := y))).abs
    exact h0.eventually (gt_mem_nhds (hδ₁pos i))
  have hev_bound : ∀ᶠ j in atTop, u1 j ≤ x := by
    filter_upwards [hq1_le, hev_dist] with j hj1 hj2
    have hr := hr₁spec j i (hic₁ ▸ hxG₁) (hic₁ ▸ hj1) hj2
    linarith [hic₁]
  exact not_lt_of_ge (le_of_tendsto hu1t hev_bound) hxlt

/-- Helper: shrink a positive radius `baseR` below `(c i - a) / 2` for the finitely many indices
`i` with `c i ∈ G`, `a < c i`, and `|b - f i| < δ i`. -/
private lemma exists_shrunk_radius {G : Set ℝ} {c f δ : ℕ → ℝ} {baseR a b : ℝ}
    (hbaseR_pos : 0 < baseR)
    (hfin : {i : ℕ | |b - f i| < δ i}.Finite)
    (hf_eq : ∀ i, c i ∈ G → f i = f i) :
    ∃ r : ℝ, 0 < r ∧ r ≤ baseR ∧
      ∀ i : ℕ, c i ∈ G → a < c i → |b - f i| < δ i → r ≤ (c i - a) / 2 := by
  classical
  have _ := hf_eq
  let Fpos : Finset ℕ := hfin.toFinset.filter (fun i ↦ c i ∈ G ∧ a < c i)
  let vals : Finset ℝ := insert baseR (Fpos.image fun i ↦ (c i - a) / 2)
  refine ⟨vals.min' (Finset.insert_nonempty _ _), ?_,
    Finset.min'_le vals baseR (Finset.mem_insert_self _ _), fun i hi hlt hdist ↦ ?_⟩
  · rcases Finset.mem_insert.1 (Finset.min'_mem vals _) with hEq | himg
    · rw [hEq]; exact hbaseR_pos
    · obtain ⟨j, hj, hjEq⟩ := Finset.mem_image.1 himg
      have hjlt : a < c j := (Finset.mem_filter.1 hj).2.2
      linarith
  · have hiP : i ∈ Fpos := Finset.mem_filter.2 ⟨hfin.mem_toFinset.2 hdist, hi, hlt⟩
    exact Finset.min'_le vals _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hiP))

/-- Helper: every countable subset of `ℝ` lies in the range of a sequence `ℕ → ℝ`. -/
private lemma exists_seq_superset_of_countable {G : Set ℝ} (hGc : G.Countable) :
    ∃ g : ℕ → ℝ, G ⊆ range g := by
  rcases G.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ 2, empty_subset _⟩
  · have : Countable G := hGc.to_subtype
    have : Nonempty G := hne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat G
    exact ⟨fun i ↦ (e i).val, fun x hx ↦ let ⟨i, hi⟩ := he ⟨x, hx⟩; ⟨i, congrArg Subtype.val hi⟩⟩

/-- Helper: the monotone antichain property passes from `E ⊆ ℝ × ℝ` to `closure E`. -/
private lemma closure_monotone_antichain {E : Set (ℝ × ℝ)}
    (hEmono : ∀ p ∈ E, ∀ q ∈ E, ¬(p.1 < q.1 ∧ p.2 < q.2)) :
    ∀ a ∈ closure E, ∀ b ∈ closure E, ¬(a.1 < b.1 ∧ a.2 < b.2) := by
  intro a ha b hb ⟨h1, h2⟩
  obtain ⟨a', ha'U, ha'E⟩ := mem_closure_iff.1 ha
    (Iio ((a.1 + b.1) / 2) ×ˢ Iio ((a.2 + b.2) / 2)) (isOpen_Iio.prod isOpen_Iio)
    ⟨mem_Iio.2 (by linarith), mem_Iio.2 (by linarith)⟩
  obtain ⟨b', hb'U, hb'E⟩ := mem_closure_iff.1 hb
    (Ioi ((a.1 + b.1) / 2) ×ˢ Ioi ((a.2 + b.2) / 2)) (isOpen_Ioi.prod isOpen_Ioi)
    ⟨mem_Ioi.2 (by linarith), mem_Ioi.2 (by linarith)⟩
  exact hEmono a' ha'E b' hb'E ⟨ha'U.1.trans hb'U.1, ha'U.2.trans hb'U.2⟩

/-- Helper: given a fixed `(D, C)`-slice `Emn` of a monotone box `E`, construct the shrunk open set
`U` avoiding `B` in closure. -/
private lemma hasCountableCoverAvoiding_monotone_slice
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQcard : #Q ≤ Cardinal.aleph 1)
    {A B : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)}
    (hAB : Disjoint A (closure B)) (hBA : Disjoint (closure A) B)
    {k : ℕ} {E E₁ Emn : Set (ℝ × ℝ)} {D C : Set ℝ}
    (hDc : IsClosed D) (hCc : IsClosed C) (hE₁sub : E₁ ⊆ E) (hEmnE₁ : Emn ⊆ E₁)
    (hEmnDC : ∀ p ∈ Emn, p.1 ∈ D ∧ p.2 ∈ C)
    (hDsub : D ∩ Q ⊆ Prod.fst '' E₁) (hCsub : C ∩ Q ⊆ Prod.snd '' E₁)
    (hVE : ∀ p ∈ E₁, ¬∃ y₁ y₂ : ℝ, y₁ < y₂ ∧ (p.1, y₁) ∈ closure E ∧ (p.1, y₂) ∈ closure E)
    (hHE : ∀ p ∈ E₁, ¬∃ x₁ x₂ : ℝ, x₁ < x₂ ∧ (x₁, p.2) ∈ closure E ∧ (x₂, p.2) ∈ closure E)
    (hEQ : ∀ p ∈ E, p.1 ∈ Q ∧ p.2 ∈ Q)
    (hEA : ∀ p (hp : p ∈ E),
      (PartialDoubleArrow.mkR p.1 ⟨(hQ (hEQ p hp).1).1.le, (hQ (hEQ p hp).1).2.le⟩,
       PartialDoubleArrow.mkR p.2 ⟨(hQ (hEQ p hp).2).1.le, (hQ (hEQ p hp).2).2.le⟩) ∈ A)
    (hEbox : ∀ p ∈ E, ∀ q ∈ E, |p.1 - q.1| < 1 / (4 * ((k : ℝ) + 1)) ∧
      |p.2 - q.2| < 1 / (4 * ((k : ℝ) + 1)))
    (hEmono : ∀ p ∈ E, ∀ q ∈ E, ¬(p.1 < q.1 ∧ p.2 < q.2))
    (hEsep : ∀ p ∈ E, Disjoint (closure (halfOpenR p.1 (1 / ((k : ℝ) + 1)) ×ˢ
      halfOpenR p.2 (1 / ((k : ℝ) + 1)))) (closure B))
    (hcover_lines : ∀ L : Set ℝ, L.Countable →
      HasCountableCoverAvoiding {z ∈ A | z.1.proj ∈ L ∧ z.1.side = true} B ∧
      HasCountableCoverAvoiding {z ∈ A | z.2.proj ∈ L ∧ z.2.side = true} B) :
    HasCountableCoverAvoiding {z ∈ A | z.1.side = true ∧ z.2.side = true ∧
      (z.1.proj, z.2.proj) ∈ Emn} B := by
  classical
  have : FirstCountableTopology (PartialDoubleArrow Q) :=
    PartialDoubleArrow.firstCountableTopology hQ
  let G₁ : Set ℝ := leftGapPts (closure (Prod.fst '' Emn))
  let G₂ : Set ℝ := leftGapPts (closure (Prod.snd '' Emn))
  let a₂Fun : ℝ → ℝ := fun c₂ ↦ sInf {x : ℝ | ∃ y ≤ c₂, (x, y) ∈ Emn}
  let b₁Fun : ℝ → ℝ := fun c₁ ↦ sInf {y : ℝ | ∃ x ≤ c₁, (x, y) ∈ Emn}
  let L₁ : Set ℝ := G₁ ∪ a₂Fun '' G₂
  let L₂ : Set ℝ := G₂ ∪ b₁Fun '' G₁
  have hL₁cnt : L₁.Countable := (countable_leftGapPts _).union ((countable_leftGapPts _).image _)
  have hL₂cnt : L₂.Countable := (countable_leftGapPts _).union ((countable_leftGapPts _).image _)
  let Emn' : Set (ℝ × ℝ) := {p ∈ Emn | p.1 ∉ L₁ ∧ p.2 ∉ L₂}
  have hsplit : {z ∈ A | z.1.side = true ∧ z.2.side = true ∧ (z.1.proj, z.2.proj) ∈ Emn} ⊆
      ({z ∈ A | z.1.proj ∈ L₁ ∧ z.1.side = true} ∪ {z ∈ A | z.2.proj ∈ L₂ ∧ z.2.side = true}) ∪
      {z ∈ A | z.1.side = true ∧ z.2.side = true ∧ (z.1.proj, z.2.proj) ∈ Emn'} := by
    intro z ⟨hzA, h1, h2, hzM⟩
    by_cases hl1 : z.1.proj ∈ L₁
    · exact Or.inl (Or.inl ⟨hzA, hl1, h1⟩)
    · by_cases hl2 : z.2.proj ∈ L₂
      · exact Or.inl (Or.inr ⟨hzA, hl2, h2⟩)
      · exact Or.inr ⟨hzA, h1, h2, hzM, hl1, hl2⟩
  refine hasCountableCoverAvoiding_mono hsplit (hasCountableCoverAvoiding_union
    (hasCountableCoverAvoiding_union (hcover_lines L₁ hL₁cnt).1 (hcover_lines L₂ hL₂cnt).2) ?_)
  obtain ⟨c₁, hc₁sub⟩ := exists_seq_superset_of_countable (countable_leftGapPts _)
  obtain ⟨c₂, hc₂sub⟩ := exists_seq_superset_of_countable (countable_leftGapPts _)
  let a₂Seq : ℕ → ℝ := fun i ↦ if c₂ i ∈ G₂ then a₂Fun (c₂ i) else 2
  let b₁Seq : ℕ → ℝ := fun i ↦ if c₁ i ∈ G₁ then b₁Fun (c₁ i) else 2
  obtain ⟨δ₁, hδ₁pos, hδ₁fin⟩ :=
    exists_avoid_countable_of_maSigmaCentred_not_ch hMA hnotCH hQcard b₁Seq
  obtain ⟨δ₂, hδ₂pos, hδ₂fin⟩ :=
    exists_avoid_countable_of_maSigmaCentred_not_ch hMA hnotCH hQcard a₂Seq
  let baseR : ℝ := 1 / (2 * ((k : ℝ) + 1))
  have hbaseR_pos : 0 < baseR := by positivity
  have hr₁_ex : ∀ p : Emn', ∃ r : ℝ, 0 < r ∧ r ≤ baseR ∧
      ∀ i : ℕ, c₁ i ∈ G₁ → p.val.1 < c₁ i → |p.val.2 - b₁Fun (c₁ i)| < δ₁ i →
        r ≤ (c₁ i - p.val.1) / 2 := fun p ↦ by
    have hq₂Q : p.val.2 ∈ Q := (hEQ p.val (hE₁sub (hEmnE₁ p.property.1))).2
    have hq₂ne : ∀ i : ℕ, p.val.2 ≠ b₁Seq i := fun i hEq ↦ by
      dsimp only [b₁Seq] at hEq; split_ifs at hEq with hi
      · exact p.property.2.2 (Or.inr ⟨c₁ i, hi, hEq.symm⟩)
      · linarith [(hQ hq₂Q).2]
    obtain ⟨r, hrp, hrl, hrs⟩ := exists_shrunk_radius (G := G₁) (c := c₁) (f := b₁Seq)
      (δ := δ₁) (a := p.val.1) hbaseR_pos (hδ₁fin p.val.2 hq₂Q hq₂ne) (fun _ _ ↦ rfl)
    exact ⟨r, hrp, hrl, fun i hi hlt hdist ↦ hrs i hi hlt (by simpa [b₁Seq, hi] using hdist)⟩
  have hr₂_ex : ∀ p : Emn', ∃ r : ℝ, 0 < r ∧ r ≤ baseR ∧
      ∀ i : ℕ, c₂ i ∈ G₂ → p.val.2 < c₂ i → |p.val.1 - a₂Fun (c₂ i)| < δ₂ i →
        r ≤ (c₂ i - p.val.2) / 2 := fun p ↦ by
    have hq₁Q : p.val.1 ∈ Q := (hEQ p.val (hE₁sub (hEmnE₁ p.property.1))).1
    have hq₁ne : ∀ i : ℕ, p.val.1 ≠ a₂Seq i := fun i hEq ↦ by
      dsimp only [a₂Seq] at hEq; split_ifs at hEq with hi
      · exact p.property.2.1 (Or.inr ⟨c₂ i, hi, hEq.symm⟩)
      · linarith [(hQ hq₁Q).2]
    obtain ⟨r, hrp, hrl, hrs⟩ := exists_shrunk_radius (G := G₂) (c := c₂) (f := a₂Seq)
      (δ := δ₂) (a := p.val.2) hbaseR_pos (hδ₂fin p.val.1 hq₁Q hq₁ne) (fun _ _ ↦ rfl)
    exact ⟨r, hrp, hrl, fun i hi hlt hdist ↦ hrs i hi hlt (by simpa [a₂Seq, hi] using hdist)⟩
  choose r₁ hr₁pos hr₁le hr₁spec using hr₁_ex
  choose r₂ hr₂pos hr₂le hr₂spec using hr₂_ex
  let U : Set (PartialDoubleArrow Q × PartialDoubleArrow Q) :=
    ⋃ p : Emn', halfOpenR p.val.1 (r₁ p) ×ˢ halfOpenR p.val.2 (r₂ p)
  have hUo : IsOpen U := isOpen_iUnion fun p ↦
    (isOpen_halfOpenR hQ (hEQ p.val (hE₁sub (hEmnE₁ p.property.1))).1 (r₁ p)).prod
      (isOpen_halfOpenR hQ (hEQ p.val (hE₁sub (hEmnE₁ p.property.1))).2 (r₂ p))
  refine ⟨{U}, countable_singleton U, ?_, fun z ⟨_, hzt1, hzt2, hzEmn'⟩ ↦ ?_⟩
  · rintro _ rfl
    refine ⟨hUo, disjoint_left.2 fun w hwcl hwB ↦ ?_⟩
    obtain ⟨u, huU, hutend⟩ := mem_closure_iff_seq_limit.1 hwcl
    choose p hp using fun j ↦ mem_iUnion.1 (huU j)
    have hpIcc : ∀ j, (p j).val ∈ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1 := fun j ↦
      ⟨⟨(hQ (hEQ _ (hE₁sub (hEmnE₁ (p j).property.1))).1).1.le,
        (hQ (hEQ _ (hE₁sub (hEmnE₁ (p j).property.1))).1).2.le⟩,
       ⟨(hQ (hEQ _ (hE₁sub (hEmnE₁ (p j).property.1))).2).1.le,
        (hQ (hEQ _ (hE₁sub (hEmnE₁ (p j).property.1))).2).2.le⟩⟩
    obtain ⟨⟨x, y⟩, _, φ, hφmono, hφtend⟩ := (isCompact_Icc.prod isCompact_Icc).tendsto_subseq hpIcc
    have hxtend : Tendsto (fun j ↦ (p (φ j)).val.1) atTop (𝓝 x) :=
      continuous_fst.continuousAt.tendsto.comp hφtend
    have hytend : Tendsto (fun j ↦ (p (φ j)).val.2) atTop (𝓝 y) :=
      continuous_snd.continuousAt.tendsto.comp hφtend
    have hu1tend : Tendsto (fun j ↦ (u (φ j)).1) atTop (𝓝 w.1) :=
      continuous_fst.continuousAt.tendsto.comp (hutend.comp hφmono.tendsto_atTop)
    have hu2tend : Tendsto (fun j ↦ (u (φ j)).2) atTop (𝓝 w.2) :=
      continuous_snd.continuousAt.tendsto.comp (hutend.comp hφmono.tendsto_atTop)
    have hu1p : Tendsto (fun j ↦ (u (φ j)).1.proj) atTop (𝓝 w.1.proj) :=
      (PartialDoubleArrow.continuous_proj hQ).continuousAt.tendsto.comp hu1tend
    have hu2p : Tendsto (fun j ↦ (u (φ j)).2.proj) atTop (𝓝 w.2.proj) :=
      (PartialDoubleArrow.continuous_proj hQ).continuousAt.tendsto.comp hu2tend
    have hxw : x ≤ w.1.proj := le_of_tendsto_of_tendsto hxtend hu1p
      (Eventually.of_forall fun j ↦ by rcases (hp (φ j)).1.1 with h | ⟨h, _⟩ <;> linarith)
    have hyw : y ≤ w.2.proj := le_of_tendsto_of_tendsto hytend hu2p
      (Eventually.of_forall fun j ↦ by rcases (hp (φ j)).2.1 with h | ⟨h, _⟩ <;> linarith)
    have hwx : w.1.proj ≤ x + baseR := le_of_tendsto_of_tendsto hu1p (hxtend.add tendsto_const_nhds)
      (Eventually.of_forall fun j ↦ le_trans (hp (φ j)).1.2.le (by linarith [hr₁le (p (φ j))]))
    have hwy : w.2.proj ≤ y + baseR := le_of_tendsto_of_tendsto hu2p (hytend.add tendsto_const_nhds)
      (Eventually.of_forall fun j ↦ le_trans (hp (φ j)).2.2.le (by linarith [hr₂le (p (φ j))]))
    have hnot_both_lt : ∀ q ∈ E, ¬(q.1 < w.1.proj ∧ q.2 < w.2.proj) := fun q hqE ⟨h1, h2⟩ ↦ by
      have hx_q : |x - q.1| ≤ 1 / (4 * ((k : ℝ) + 1)) :=
        le_of_tendsto (continuous_abs.continuousAt.tendsto.comp (hxtend.sub tendsto_const_nhds))
          (Eventually.of_forall fun j ↦ (hEbox _ (hE₁sub (hEmnE₁ (p (φ j)).property.1)) q hqE).1.le)
      have hy_q : |y - q.2| ≤ 1 / (4 * ((k : ℝ) + 1)) :=
        le_of_tendsto (continuous_abs.continuousAt.tendsto.comp (hytend.sub tendsto_const_nhds))
          (Eventually.of_forall fun j ↦ (hEbox _ (hE₁sub (hEmnE₁ (p (φ j)).property.1)) q hqE).2.le)
      have hposk : (0 : ℝ) < (k : ℝ) + 1 := by positivity
      have h3 : 1 / (4 * ((k : ℝ) + 1)) + baseR < 1 / ((k : ℝ) + 1) := by
        dsimp only [baseR]
        have hsum : (1 : ℝ) / (4 * ((k : ℝ) + 1)) + 1 / (2 * ((k : ℝ) + 1)) =
            3 / (4 * ((k : ℝ) + 1)) := by field_simp; ring
        have h4 : (4 : ℝ) / (4 * ((k : ℝ) + 1)) = 1 / ((k : ℝ) + 1) := by field_simp
        rw [hsum, ← h4]
        exact div_lt_div_of_pos_right (by norm_num) (by positivity)
      have hwmem : w ∈ halfOpenR q.1 (1 / ((k : ℝ) + 1)) ×ˢ halfOpenR q.2 (1 / ((k : ℝ) + 1)) :=
        ⟨⟨Or.inl h1, by linarith [(abs_le.1 hx_q).2]⟩, ⟨Or.inl h2, by linarith [(abs_le.1 hy_q).2]⟩⟩
      exact disjoint_left.1 (hEsep q hqE) (subset_closure hwmem) (subset_closure hwB)
    have hx_or_y : x = w.1.proj ∨ y = w.2.proj := by
      by_contra hneither; push Not at hneither
      obtain ⟨j, hj1, hj2⟩ := ((hxtend.eventually (gt_mem_nhds (lt_of_le_of_ne hxw hneither.1))).and
        (hytend.eventually (gt_mem_nhds (lt_of_le_of_ne hyw hneither.2)))).exists
      exact hnot_both_lt _ (hE₁sub (hEmnE₁ (p (φ j)).property.1)) ⟨hj1, hj2⟩
    have hxy_clEmn : (x, y) ∈ closure Emn :=
      mem_closure_of_tendsto hφtend (Eventually.of_forall fun j ↦ (p (φ j)).property.1)
    have hcl_mono := closure_monotone_antichain hEmono
    rcases lt_or_eq_of_le hxw with hxlt | hxEq
    · have hyEq : y = w.2.proj := hx_or_y.resolve_left (ne_of_lt hxlt)
      exact monotone_Q2_case_strict_lt (hEmnE₁.trans hE₁sub)
        (fun q hq ↦ (hQ (hEQ q (hE₁sub (hEmnE₁ hq))).2).1.le)
        (fun q hq ↦ hHE q (hEmnE₁ hq)) hcl_mono rfl hc₁sub hδ₁pos (fun _ ↦ rfl)
        hxlt hxy_clEmn (fun j ↦ (p (φ j)).property.1) (fun j h ↦ (p (φ j)).property.2.1 (Or.inl h))
        hxtend hytend hu1p
        (fun j i hi hlt hdist ↦ lt_of_lt_of_le (hp (φ j)).1.2
          (by linarith [hr₁spec (p (φ j)) i hi hlt hdist]))
        (fun q hq ⟨h1, h2⟩ ↦ hnot_both_lt q hq ⟨h1, hyEq ▸ h2⟩)
    · rcases lt_or_eq_of_le hyw with hylt | hyEq
      · -- Apply `monotone_Q2_case_strict_lt` to the coordinate-swapped sets!
        let swR : ℝ × ℝ → ℝ × ℝ := Prod.swap
        have hsw_cl : ∀ S : Set (ℝ × ℝ), closure (swR '' S) = swR '' closure S := fun S ↦
          (Homeomorph.prodComm ℝ ℝ).image_closure S |>.symm
        have hsw_fst : Prod.fst '' (swR '' Emn) = Prod.snd '' Emn := by
          ext t; simp [swR]
        have hsw_mono :
            ∀ a ∈ closure (swR '' E), ∀ b ∈ closure (swR '' E), ¬(a.1 < b.1 ∧ a.2 < b.2) := by
          rw [hsw_cl]
          rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ ⟨h1, h2⟩
          exact hcl_mono a ha b hb ⟨h2, h1⟩
        exact monotone_Q2_case_strict_lt (E := swR '' E) (Emn := swR '' Emn)
          (G₁ := G₂) (c₁ := c₂) (δ₁ := δ₂) (b₁Fun := a₂Fun)
          (image_mono (hEmnE₁.trans hE₁sub))
          (by rintro _ ⟨q, hq, rfl⟩; exact (hQ (hEQ q (hE₁sub (hEmnE₁ hq))).1).1.le)
          (by rintro _ ⟨q, hq, rfl⟩ ⟨y₁, y₂, hlt, h1, h2⟩
              rw [hsw_cl] at h1 h2
              obtain ⟨a, ha, haEq⟩ := h1; obtain ⟨b, hb, hbEq⟩ := h2
              have ha1 : a = (q.1, y₁) := Prod.ext (congrArg Prod.snd haEq) (congrArg Prod.fst haEq)
              have hb1 : b = (q.1, y₂) := Prod.ext (congrArg Prod.snd hbEq) (congrArg Prod.fst hbEq)
              exact hVE q (hEmnE₁ hq) ⟨y₁, y₂, hlt, ha1 ▸ ha, hb1 ▸ hb⟩)
          hsw_mono (by simp [G₂, hsw_fst]) hc₂sub hδ₂pos
          (fun c ↦ by dsimp only [a₂Fun]; congr 1; ext t; simp [swR])
          hylt (hsw_cl Emn ▸ mem_image_of_mem swR hxy_clEmn)
          (fun j ↦ mem_image_of_mem swR (p (φ j)).property.1)
          (fun j h ↦ (p (φ j)).property.2.2 (Or.inl h))
          hytend hxtend hu2p
          (fun j i hi hlt hdist ↦ by
            dsimp only [swR, Prod.swap] at hlt hdist ⊢
            exact lt_of_lt_of_le (hp (φ j)).2.2
              (by linarith [hr₂spec (p (φ j)) i hi hlt hdist]))
          (by rintro _ ⟨q, hq, rfl⟩ ⟨h1, h2⟩; exact hnot_both_lt q hq ⟨hxEq ▸ h2, h1⟩)
      · exact monotone_Q2_case_eq hQ hAB hBA hE₁sub hVE hHE hEQ hEA hDsub hCsub hwB
          (hxEq ▸ hDc.mem_of_tendsto hxtend
            (Eventually.of_forall fun j ↦ (hEmnDC _ (p (φ j)).property.1).1))
          (hyEq ▸ hCc.mem_of_tendsto hytend
            (Eventually.of_forall fun j ↦ (hEmnDC _ (p (φ j)).property.1).2))
          (hxEq ▸ hyEq ▸ closure_mono (hEmnE₁.trans hE₁sub) hxy_clEmn)
          (fun j ↦ hE₁sub (hEmnE₁ (p (φ j)).property.1))
          (hxEq ▸ hxtend) (hyEq ▸ hytend) hu1tend hu2tend
          (fun j ↦ (hp (φ j)).1.1) (fun j ↦ (hp (φ j)).2.1) hnot_both_lt
  · refine mem_sUnion.2 ⟨U, mem_singleton U, mem_iUnion.2 ⟨⟨(z.1.proj, z.2.proj), hzEmn'⟩, ?_, ?_⟩⟩
    · exact ⟨Or.inr ⟨rfl, hzt1⟩, by linarith [hr₁pos ⟨(z.1.proj, z.2.proj), hzEmn'⟩]⟩
    · exact ⟨Or.inr ⟨rfl, hzt2⟩, by linarith [hr₂pos ⟨(z.1.proj, z.2.proj), hzEmn'⟩]⟩

/-- Core 2D monotone-curve covering lemma under `MA(σ-centred) ∧ ¬CH`. -/
private theorem hasCountableCoverAvoiding_monotone_Q2
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQcard : #Q ≤ Cardinal.aleph 1)
    {A B : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)}
    (hAB : Disjoint A (closure B)) (hBA : Disjoint (closure A) B)
    {k : ℕ} {E : Set (ℝ × ℝ)}
    (hEQ : ∀ p ∈ E, p.1 ∈ Q ∧ p.2 ∈ Q)
    (hEA : ∀ p (hp : p ∈ E),
      (PartialDoubleArrow.mkR p.1 ⟨(hQ (hEQ p hp).1).1.le, (hQ (hEQ p hp).1).2.le⟩,
       PartialDoubleArrow.mkR p.2 ⟨(hQ (hEQ p hp).2).1.le, (hQ (hEQ p hp).2).2.le⟩) ∈ A)
    (hEbox : ∀ p ∈ E, ∀ q ∈ E, |p.1 - q.1| < 1 / (4 * ((k : ℝ) + 1)) ∧
      |p.2 - q.2| < 1 / (4 * ((k : ℝ) + 1)))
    (hEmono : ∀ p ∈ E, ∀ q ∈ E, ¬(p.1 < q.1 ∧ p.2 < q.2))
    (hEsep : ∀ p ∈ E, Disjoint (closure (halfOpenR p.1 (1 / ((k : ℝ) + 1)) ×ˢ
      halfOpenR p.2 (1 / ((k : ℝ) + 1)))) (closure B)) :
    HasCountableCoverAvoiding {z ∈ A | z.1.side = true ∧ z.2.side = true ∧
      (z.1.proj, z.2.proj) ∈ E} B := by
  let VE := {x : ℝ | ∃ y₁ y₂ : ℝ, y₁ < y₂ ∧ (x, y₁) ∈ closure E ∧ (x, y₂) ∈ closure E}
  let HE := {y : ℝ | ∃ x₁ x₂ : ℝ, x₁ < x₂ ∧ (x₁, y) ∈ closure E ∧ (x₂, y) ∈ closure E}
  have hVH := countable_monotone_fibers hEmono
  let E₁ : Set (ℝ × ℝ) := {p ∈ E | p.1 ∉ VE ∧ p.2 ∉ HE}
  have hπ₁Q : Prod.fst '' E₁ ⊆ Q := by rintro _ ⟨p, hp, rfl⟩; exact (hEQ p hp.1).1
  have hπ₂Q : Prod.snd '' E₁ ⊆ Q := by rintro _ ⟨p, hp, rfl⟩; exact (hEQ p hp.1).2
  obtain ⟨Dseq, hDclosed, hDeq⟩ := exists_fSigma_of_maSigmaCentred_not_ch hMA hnotCH hQcard hπ₁Q
  obtain ⟨Cseq, hCclosed, hCeq⟩ := exists_fSigma_of_maSigmaCentred_not_ch hMA hnotCH hQcard hπ₂Q
  have hcover_lines : ∀ (L : Set ℝ), L.Countable →
      HasCountableCoverAvoiding {z ∈ A | z.1.proj ∈ L ∧ z.1.side = true} B ∧
      HasCountableCoverAvoiding {z ∈ A | z.2.proj ∈ L ∧ z.2.side = true} B := fun L hLcnt ↦ by
    have : Countable L := hLcnt.to_subtype
    constructor
    · let L' := {x : L // x.val ∈ Icc (0 : ℝ) 1}
      have hsub : {z ∈ A | z.1.proj ∈ L ∧ z.1.side = true} ⊆
          ⋃ x : L', {z ∈ A | z.1 = PartialDoubleArrow.mkR x.val.val x.property} :=
        fun z ⟨hzA, hzL, hzt⟩ ↦
        mem_iUnion.2 ⟨⟨⟨z.1.proj, hzL⟩, z.1.proj_mem_Icc⟩, hzA, PartialDoubleArrow.ext rfl hzt⟩
      exact hasCountableCoverAvoiding_mono hsub
        (hasCountableCoverAvoiding_iUnion fun x : L' ↦
          hasCountableCoverAvoiding_vertical_line hQ hAB _)
    · let L' := {y : L // y.val ∈ Icc (0 : ℝ) 1}
      have hsub : {z ∈ A | z.2.proj ∈ L ∧ z.2.side = true} ⊆
          ⋃ y : L', {z ∈ A | z.2 = PartialDoubleArrow.mkR y.val.val y.property} :=
        fun z ⟨hzA, hzL, hzt⟩ ↦
        mem_iUnion.2 ⟨⟨⟨z.2.proj, hzL⟩, z.2.proj_mem_Icc⟩, hzA, PartialDoubleArrow.ext rfl hzt⟩
      exact hasCountableCoverAvoiding_mono hsub
        (hasCountableCoverAvoiding_iUnion fun y : L' ↦
          hasCountableCoverAvoiding_horizontal_line hQ hAB _)
  let Emn (mn : ℕ × ℕ) : Set (ℝ × ℝ) := {p ∈ E₁ | p.1 ∈ Dseq mn.1 ∧ p.2 ∈ Cseq mn.2}
  have hdecomp : {z ∈ A | z.1.side = true ∧ z.2.side = true ∧ (z.1.proj, z.2.proj) ∈ E} ⊆
      ({z ∈ A | z.1.proj ∈ VE ∧ z.1.side = true} ∪ {z ∈ A | z.2.proj ∈ HE ∧ z.2.side = true}) ∪
      ⋃ mn : ℕ × ℕ,
        {z ∈ A | z.1.side = true ∧ z.2.side = true ∧ (z.1.proj, z.2.proj) ∈ Emn mn} := by
    intro z ⟨hzA, hzt1, hzt2, hzE⟩
    by_cases h1 : z.1.proj ∈ VE
    · exact Or.inl (Or.inl ⟨hzA, h1, hzt1⟩)
    · by_cases h2 : z.2.proj ∈ HE
      · exact Or.inl (Or.inr ⟨hzA, h2, hzt2⟩)
      · have hzE₁ : (z.1.proj, z.2.proj) ∈ E₁ := ⟨hzE, h1, h2⟩
        have hx1 : z.1.proj ∈ ⋃ m, Dseq m ∩ Q := by
          rw [← hDeq]; exact ⟨(z.1.proj, z.2.proj), hzE₁, rfl⟩
        have hy1 : z.2.proj ∈ ⋃ n, Cseq n ∩ Q := by
          rw [← hCeq]; exact ⟨(z.1.proj, z.2.proj), hzE₁, rfl⟩
        obtain ⟨m, hmD, _⟩ := mem_iUnion.1 hx1
        obtain ⟨n, hnC, _⟩ := mem_iUnion.1 hy1
        exact Or.inr (mem_iUnion.2 ⟨(m, n), hzA, hzt1, hzt2, hzE₁, hmD, hnC⟩)
  refine hasCountableCoverAvoiding_mono hdecomp
    (hasCountableCoverAvoiding_union
      (hasCountableCoverAvoiding_union (hcover_lines VE hVH.1).1 (hcover_lines HE hVH.2).2)
      (hasCountableCoverAvoiding_iUnion fun ⟨m, n⟩ ↦ ?_))
  exact hasCountableCoverAvoiding_monotone_slice (E₁ := E₁) (Emn := Emn (m, n))
    hMA hnotCH hQ hQcard hAB hBA
    (hDclosed m) (hCclosed n) (fun _ h ↦ h.1) (fun _ h ↦ h.1) (fun _ h ↦ h.2)
    (fun x hx ↦ hDeq.symm ▸ mem_iUnion.2 ⟨m, hx⟩)
    (fun y hy ↦ hCeq.symm ▸ mem_iUnion.2 ⟨n, hy⟩)
    (fun _ h ↦ h.2.1) (fun _ h ↦ h.2.2) hEQ hEA hEbox hEmono hEsep hcover_lines

/-- Covering all of `A ∩ ((Q × {true}) × (Q × {true}))` under `MA(σ-centred) ∧ ¬CH`. -/
private theorem hasCountableCoverAvoiding_Q2_plus_plus
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQcard : #Q ≤ Cardinal.aleph 1)
    {A B : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)}
    (hAB : Disjoint A (closure B)) (hBA : Disjoint (closure A) B) :
    HasCountableCoverAvoiding
      {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∈ Q ∧ z.2.side = true} B := by
  have : CompactSpace (PartialDoubleArrow Q) := PartialDoubleArrow.compactSpace hQ
  let π₂ : PartialDoubleArrow Q × PartialDoubleArrow Q → ℝ × ℝ := fun p ↦ (p.1.proj, p.2.proj)
  let KB : Set (ℝ × ℝ) := π₂ '' closure B
  let Eslice (t : ℕ × ℚ × ℚ) : Set (ℝ × ℝ) :=
    {p : ℝ × ℝ | p.1 ∈ Q ∧ p.2 ∈ Q ∧ p ∈ KB ∧
      |p.1 - (t.2.1 : ℝ)| < 1 / (8 * ((t.1 : ℝ) + 1)) ∧
      |p.2 - (t.2.2 : ℝ)| < 1 / (8 * ((t.1 : ℝ) + 1)) ∧
      (∃ z ∈ A, z.1.proj = p.1 ∧ z.1.side = true ∧ z.2.proj = p.2 ∧ z.2.side = true) ∧
      Disjoint (closure (halfOpenR p.1 (1 / ((t.1 : ℝ) + 1)) ×ˢ
        halfOpenR p.2 (1 / ((t.1 : ℝ) + 1)))) (closure B)}
  have hcov : {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∈ Q ∧ z.2.side = true} ⊆
      {z ∈ A | π₂ z ∉ KB} ∪ ⋃ t : ℕ × ℚ × ℚ,
        {z ∈ A | z.1.side = true ∧ z.2.side = true ∧ (z.1.proj, z.2.proj) ∈ Eslice t} := by
    intro z ⟨hzA, hq1, hs1, hq2, hs2⟩
    by_cases hKB : π₂ z ∈ KB
    · have hnot : z ∉ closure B := disjoint_left.1 hAB hzA
      obtain ⟨K, hKnhd, hKc, hKsub⟩ :=
        exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hnot)
      rw [nhds_prod_eq, Filter.mem_prod_iff] at hKnhd
      obtain ⟨W₁, hW₁, W₂, hW₂, hWsub⟩ := hKnhd
      obtain ⟨k₁, hk₁⟩ := exists_halfOpenR_subset_nhds hQ hq1 hs1 hW₁
      obtain ⟨k₂, hk₂⟩ := exists_halfOpenR_subset_nhds hQ hq2 hs2 hW₂
      let k : ℕ := max k₁ k₂
      have hk_sub : halfOpenR z.1.proj (1 / ((k : ℝ) + 1)) ×ˢ
          halfOpenR z.2.proj (1 / ((k : ℝ) + 1)) ⊆ K := by
        refine (Set.prod_mono ?_ ?_).trans hWsub
        · intro u hu; apply hk₁
          have hle : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 / ((k₁ : ℝ) + 1) :=
            one_div_le_one_div_of_le (by positivity)
              (by exact_mod_cast Nat.add_le_add_right (le_max_left _ _) 1)
          exact ⟨hu.1, lt_of_lt_of_le hu.2 (by linarith)⟩
        · intro u hu; apply hk₂
          have hle : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 / ((k₂ : ℝ) + 1) :=
            one_div_le_one_div_of_le (by positivity)
              (by exact_mod_cast Nat.add_le_add_right (le_max_right _ _) 1)
          exact ⟨hu.1, lt_of_lt_of_le hu.2 (by linarith)⟩
      have hpos8 : (0 : ℝ) < 1 / (8 * ((k : ℝ) + 1)) := by positivity
      obtain ⟨q₁, hq₁1, hq₁2⟩ := exists_rat_btwn (sub_lt_self z.1.proj hpos8)
      obtain ⟨q₂, hq₂1, hq₂2⟩ := exists_rat_btwn (sub_lt_self z.2.proj hpos8)
      refine Or.inr (mem_iUnion.2 ⟨(k, q₁, q₂), hzA, hs1, hs2, hq1, hq2, hKB, ?_, ?_,
        ⟨z, hzA, rfl, hs1, rfl, hs2⟩, ?_⟩)
      · rw [abs_lt]; constructor <;> linarith
      · rw [abs_lt]; constructor <;> linarith
      · exact disjoint_left.2 fun w hwcl hwB ↦ hKsub (closure_minimal hk_sub hKc hwcl) hwB
    · exact Or.inl ⟨hzA, hKB⟩
  refine hasCountableCoverAvoiding_mono hcov
    (hasCountableCoverAvoiding_union (hasCountableCoverAvoiding_off_projClosure hQ)
      (hasCountableCoverAvoiding_iUnion fun ⟨k, q₁, q₂⟩ ↦ ?_))
  have hsum8 : (1 : ℝ) / (8 * ((k : ℝ) + 1)) + 1 / (8 * ((k : ℝ) + 1)) =
      1 / (4 * ((k : ℝ) + 1)) := by field_simp; ring
  have hlt4 : (1 : ℝ) / (4 * ((k : ℝ) + 1)) < 1 / ((k : ℝ) + 1) :=
    one_div_lt_one_div_of_lt (by positivity) (by linarith)
  refine hasCountableCoverAvoiding_monotone_Q2 hMA hnotCH hQ hQcard hAB hBA
    (k := k) (E := Eslice (k, q₁, q₂))
    (fun p hp ↦ ⟨hp.1, hp.2.1⟩)
    (fun p hp ↦ by
      obtain ⟨z, hzA, hz1, hzs1, hz2, hzs2⟩ := hp.2.2.2.2.2.1
      have hEq : (PartialDoubleArrow.mkR p.1 ⟨(hQ hp.1).1.le, (hQ hp.1).2.le⟩,
          PartialDoubleArrow.mkR p.2 ⟨(hQ hp.2.1).1.le, (hQ hp.2.1).2.le⟩) = z :=
        Prod.ext (PartialDoubleArrow.ext hz1.symm hzs1.symm)
          (PartialDoubleArrow.ext hz2.symm hzs2.symm)
      exact hEq ▸ hzA)
    (fun p hp q hq ↦ by
      have hp1 := abs_lt.1 hp.2.2.2.1; have hq1 := abs_lt.1 hq.2.2.2.1
      have hp2 := abs_lt.1 hp.2.2.2.2.1; have hq2 := abs_lt.1 hq.2.2.2.2.1
      exact ⟨abs_lt.2 ⟨by linarith, by linarith⟩, abs_lt.2 ⟨by linarith, by linarith⟩⟩)
    (fun p hp q hq ⟨h1, h2⟩ ↦ by
      obtain ⟨w, hwB, hwEq⟩ := hq.2.2.1
      have hp1 := abs_lt.1 hp.2.2.2.1; have hq1 := abs_lt.1 hq.2.2.2.1
      have hp2 := abs_lt.1 hp.2.2.2.2.1; have hq2 := abs_lt.1 hq.2.2.2.2.1
      have hw1eq : w.1.proj = q.1 := congrArg Prod.fst hwEq
      have hw2eq : w.2.proj = q.2 := congrArg Prod.snd hwEq
      have hwmem : w ∈ halfOpenR p.1 (1 / ((k : ℝ) + 1)) ×ˢ halfOpenR p.2 (1 / ((k : ℝ) + 1)) :=
        ⟨⟨Or.inl (by linarith), by linarith⟩, ⟨Or.inl (by linarith), by linarith⟩⟩
      exact disjoint_left.1 hp.2.2.2.2.2.2 (subset_closure hwmem) hwB)
    (fun p hp ↦ hp.2.2.2.2.2.2)

/-- Full countable open cover of `A` avoiding `B` in closure for any separated `A, B ⊆ D(Q)^2`,
using the 4 symmetries `(id/symmHomeo, id/symmHomeo)`. -/
private theorem hasCountableCoverAvoiding_all
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q)
    (hQcard : #Q ≤ Cardinal.aleph 1)
    {A B : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)}
    (hAB : Disjoint A (closure B)) (hBA : Disjoint (closure A) B) :
    HasCountableCoverAvoiding A B := by
  let τ : PartialDoubleArrow Q ≃ₜ PartialDoubleArrow Q := PartialDoubleArrow.symmHomeo hQ hQsym
  let sw : PartialDoubleArrow Q × PartialDoubleArrow Q ≃ₜ
      PartialDoubleArrow Q × PartialDoubleArrow Q := Homeomorph.prodComm _ _
  let e10 : PartialDoubleArrow Q × PartialDoubleArrow Q ≃ₜ
      PartialDoubleArrow Q × PartialDoubleArrow Q := τ.prodCongr (Homeomorph.refl _)
  let e01 : PartialDoubleArrow Q × PartialDoubleArrow Q ≃ₜ
      PartialDoubleArrow Q × PartialDoubleArrow Q := (Homeomorph.refl _).prodCongr τ
  let e11 : PartialDoubleArrow Q × PartialDoubleArrow Q ≃ₜ
      PartialDoubleArrow Q × PartialDoubleArrow Q := τ.prodCongr τ
  have hsep_img : ∀ (e : PartialDoubleArrow Q × PartialDoubleArrow Q ≃ₜ
      PartialDoubleArrow Q × PartialDoubleArrow Q),
      Disjoint (e '' A) (closure (e '' B)) ∧ Disjoint (closure (e '' A)) (e '' B) := fun e ↦ by
    rw [← e.image_closure, ← e.image_closure]
    refine ⟨disjoint_left.2 fun _ hx hy ↦ ?_, disjoint_left.2 fun _ hx hy ↦ ?_⟩
    · rcases hx with ⟨a, ha, rfl⟩; rcases hy with ⟨b, hb, hab⟩
      exact disjoint_left.1 hAB ha ((e.injective hab) ▸ hb)
    · rcases hx with ⟨a, ha, rfl⟩; rcases hy with ⟨b, hb, hab⟩
      exact disjoint_left.1 hBA ((e.injective hab).symm ▸ ha) hb
  have hτ_proj : ∀ z : PartialDoubleArrow Q, (τ z).proj = 1 - z.proj := fun z ↦
    PartialDoubleArrow.proj_symmMap hQ hQsym z
  have hτ_Q : ∀ z : PartialDoubleArrow Q, (τ z).proj ∈ Q ↔ z.proj ∈ Q := fun z ↦ by
    rw [hτ_proj]; exact ⟨fun h ↦ by simpa using hQsym (1 - z.proj) h, hQsym z.proj⟩
  have hτ_side : ∀ z : PartialDoubleArrow Q, z.proj ∈ Q → (τ z).side = !z.side := fun z hz ↦
    PartialDoubleArrow.side_symmMap_of_mem hQ hQsym hz
  have h00 : HasCountableCoverAvoiding {z ∈ A | z.1.proj ∉ Q ∧ z.2.proj ∉ Q} B := by
    have hsub : {z ∈ A | z.1.proj ∉ Q ∧ z.2.proj ∉ Q} ⊆
        {z ∈ A | (z.1.proj, z.2.proj) ∉ (fun p : PartialDoubleArrow Q × PartialDoubleArrow Q ↦
          (p.1.proj, p.2.proj)) '' closure B} := by
      rintro z ⟨hzA, hz1, hz2⟩
      refine ⟨hzA, ?_⟩
      rintro ⟨w, hwB, hwEq⟩
      have hw1 : w.1.proj = z.1.proj := congrArg (Prod.fst : ℝ × ℝ → ℝ) hwEq
      have hw2 : w.2.proj = z.2.proj := congrArg (Prod.snd : ℝ × ℝ → ℝ) hwEq
      have h1 : w.1 = z.1 := PartialDoubleArrow.ext hw1
        ((PartialDoubleArrow.side_eq_true_of_notMem (hw1.symm ▸ hz1)).trans
          (PartialDoubleArrow.side_eq_true_of_notMem hz1).symm)
      have h2 : w.2 = z.2 := PartialDoubleArrow.ext hw2
        ((PartialDoubleArrow.side_eq_true_of_notMem (hw2.symm ▸ hz2)).trans
          (PartialDoubleArrow.side_eq_true_of_notMem hz2).symm)
      exact disjoint_left.1 hAB hzA (Prod.ext h1 h2 ▸ hwB)
    exact hasCountableCoverAvoiding_mono hsub (hasCountableCoverAvoiding_off_projClosure hQ)
  have h10p := hasCountableCoverAvoiding_Q_nonQ_right hQ hAB
  have h10m :
      HasCountableCoverAvoiding {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = false ∧ z.2.proj ∉ Q} B := by
    refine hasCountableCoverAvoiding_homeomorph e10 ?_
    have hsub : e10 '' {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = false ∧ z.2.proj ∉ Q} ⊆
        {z ∈ e10 '' A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∉ Q} := by
      rintro _ ⟨z, ⟨hzA, hz1, hzs, hz2⟩, rfl⟩
      exact ⟨⟨z, hzA, rfl⟩, (hτ_Q z.1).2 hz1, by simp [e10, hτ_side z.1 hz1, hzs], hz2⟩
    exact hasCountableCoverAvoiding_mono hsub
      (hasCountableCoverAvoiding_Q_nonQ_right hQ (hsep_img e10).1)
  have h01p :
      HasCountableCoverAvoiding {z ∈ A | z.1.proj ∉ Q ∧ z.2.proj ∈ Q ∧ z.2.side = true} B := by
    refine hasCountableCoverAvoiding_homeomorph sw ?_
    have hsub : sw '' {z ∈ A | z.1.proj ∉ Q ∧ z.2.proj ∈ Q ∧ z.2.side = true} ⊆
        {z ∈ sw '' A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∉ Q} := by
      rintro _ ⟨z, ⟨hzA, hz1, hz2, hzs⟩, rfl⟩
      exact ⟨⟨z, hzA, rfl⟩, hz2, hzs, hz1⟩
    exact hasCountableCoverAvoiding_mono hsub
      (hasCountableCoverAvoiding_Q_nonQ_right hQ (hsep_img sw).1)
  have h01m :
      HasCountableCoverAvoiding {z ∈ A | z.1.proj ∉ Q ∧ z.2.proj ∈ Q ∧ z.2.side = false} B := by
    refine hasCountableCoverAvoiding_homeomorph (e01.trans sw) ?_
    have hsub : (e01.trans sw) '' {z ∈ A | z.1.proj ∉ Q ∧ z.2.proj ∈ Q ∧ z.2.side = false} ⊆
        {z ∈ (e01.trans sw) '' A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∉ Q} := by
      rintro _ ⟨z, ⟨hzA, hz1, hz2, hzs⟩, rfl⟩
      exact ⟨⟨z, hzA, rfl⟩, (hτ_Q z.2).2 hz2, by simp [e01, sw, hτ_side z.2 hz2, hzs], hz1⟩
    exact hasCountableCoverAvoiding_mono hsub
      (hasCountableCoverAvoiding_Q_nonQ_right hQ (hsep_img (e01.trans sw)).1)
  have h11pp := hasCountableCoverAvoiding_Q2_plus_plus hMA hnotCH hQ hQcard hAB hBA
  have h11mp : HasCountableCoverAvoiding
      {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = false ∧ z.2.proj ∈ Q ∧ z.2.side = true} B := by
    refine hasCountableCoverAvoiding_homeomorph e10 ?_
    have hsub : e10 '' {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = false ∧ z.2.proj ∈ Q ∧ z.2.side = true} ⊆
        {z ∈ e10 '' A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∈ Q ∧ z.2.side = true} := by
      rintro _ ⟨z, ⟨hzA, hz1, hzs1, hz2, hzs2⟩, rfl⟩
      exact ⟨⟨z, hzA, rfl⟩, (hτ_Q z.1).2 hz1, by simp [e10, hτ_side z.1 hz1, hzs1], hz2, hzs2⟩
    exact hasCountableCoverAvoiding_mono hsub
      (hasCountableCoverAvoiding_Q2_plus_plus hMA hnotCH hQ hQcard
        (hsep_img e10).1 (hsep_img e10).2)
  have h11pm : HasCountableCoverAvoiding
      {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∈ Q ∧ z.2.side = false} B := by
    refine hasCountableCoverAvoiding_homeomorph e01 ?_
    have hsub : e01 '' {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∈ Q ∧ z.2.side = false} ⊆
        {z ∈ e01 '' A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∈ Q ∧ z.2.side = true} := by
      rintro _ ⟨z, ⟨hzA, hz1, hzs1, hz2, hzs2⟩, rfl⟩
      exact ⟨⟨z, hzA, rfl⟩, hz1, hzs1, (hτ_Q z.2).2 hz2, by simp [e01, hτ_side z.2 hz2, hzs2]⟩
    exact hasCountableCoverAvoiding_mono hsub
      (hasCountableCoverAvoiding_Q2_plus_plus hMA hnotCH hQ hQcard
        (hsep_img e01).1 (hsep_img e01).2)
  have h11mm : HasCountableCoverAvoiding
      {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = false ∧ z.2.proj ∈ Q ∧ z.2.side = false} B := by
    refine hasCountableCoverAvoiding_homeomorph e11 ?_
    have hsub : e11 '' {z ∈ A | z.1.proj ∈ Q ∧ z.1.side = false ∧ z.2.proj ∈ Q ∧ z.2.side = false} ⊆
        {z ∈ e11 '' A | z.1.proj ∈ Q ∧ z.1.side = true ∧ z.2.proj ∈ Q ∧ z.2.side = true} := by
      rintro _ ⟨z, ⟨hzA, hz1, hzs1, hz2, hzs2⟩, rfl⟩
      exact ⟨⟨z, hzA, rfl⟩, (hτ_Q z.1).2 hz1, by simp [e11, hτ_side z.1 hz1, hzs1],
        (hτ_Q z.2).2 hz2, by simp [e11, hτ_side z.2 hz2, hzs2]⟩
    exact hasCountableCoverAvoiding_mono hsub
      (hasCountableCoverAvoiding_Q2_plus_plus hMA hnotCH hQ hQcard
        (hsep_img e11).1 (hsep_img e11).2)
  have htot :=
    hasCountableCoverAvoiding_union h00
      (hasCountableCoverAvoiding_union (hasCountableCoverAvoiding_union h10p h10m)
        (hasCountableCoverAvoiding_union (hasCountableCoverAvoiding_union h01p h01m)
          (hasCountableCoverAvoiding_union (hasCountableCoverAvoiding_union h11pp h11mp)
            (hasCountableCoverAvoiding_union h11pm h11mm))))
  refine hasCountableCoverAvoiding_mono (fun z hzA ↦ ?_) htot
  by_cases h1 : z.1.proj ∈ Q <;> by_cases h2 : z.2.proj ∈ Q
  · cases hs1 : z.1.side <;> cases hs2 : z.2.side
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨hzA, h1, hs1, h2, hs2⟩))))
    · exact Or.inr (Or.inr (Or.inr (Or.inl (Or.inr ⟨hzA, h1, hs1, h2, hs2⟩))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hzA, h1, hs1, h2, hs2⟩))))
    · exact Or.inr (Or.inr (Or.inr (Or.inl (Or.inl ⟨hzA, h1, hs1, h2, hs2⟩))))
  · cases hs1 : z.1.side
    · exact Or.inr (Or.inl (Or.inr ⟨hzA, h1, hs1, h2⟩))
    · exact Or.inr (Or.inl (Or.inl ⟨hzA, h1, hs1, h2⟩))
  · cases hs2 : z.2.side
    · exact Or.inr (Or.inr (Or.inl (Or.inr ⟨hzA, h1, h2, hs2⟩)))
    · exact Or.inr (Or.inr (Or.inl (Or.inl ⟨hzA, h1, h2, hs2⟩)))
  · exact Or.inl ⟨hzA, h1, h2⟩

/-- **Gruenhage–Nyikos (1993)**: under `MA(σ-centred) ∧ ¬CH`, for any symmetric `Q ⊆ (0, 1)` of
cardinality at most `ℵ₁`, the square `D(Q) × D(Q)` is completely normal (`T₅*`). -/
theorem completelyNormalSpace_sq
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q : Set ℝ} (hQ : Q ⊆ Ioo (0 : ℝ) 1) (hQsym : ∀ x, x ∈ Q → 1 - x ∈ Q)
    (hQcard : #Q ≤ Cardinal.aleph 1) :
    CompletelyNormalSpace (PartialDoubleArrow Q × PartialDoubleArrow Q) := by
  classical
  refine ⟨fun A B hBA hAB ↦ ?_⟩
  obtain ⟨𝒰, h𝒰cnt, h𝒰p, hAcov⟩ := hasCountableCoverAvoiding_all hMA hnotCH hQ hQsym hQcard hAB hBA
  obtain ⟨𝒱, h𝒱cnt, h𝒱p, hBcov⟩ :=
    hasCountableCoverAvoiding_all hMA hnotCH hQ hQsym hQcard hBA.symm hAB.symm
  have hEnum : ∀ {W : Set (Set (PartialDoubleArrow Q × PartialDoubleArrow Q))}
      {T : Set (PartialDoubleArrow Q × PartialDoubleArrow Q)},
      W.Countable → (∀ U ∈ W, IsOpen U ∧ Disjoint (closure U) T) →
      ∃ f : ℕ → Set (PartialDoubleArrow Q × PartialDoubleArrow Q),
        (∀ n, IsOpen (f n)) ∧ (∀ n, Disjoint (closure (f n)) T) ∧ ⋃₀ W ⊆ ⋃ n, f n := by
    intro W T hWcnt hWp
    rcases W.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ by simp, by simp⟩
    · have : Countable W := hWcnt.to_subtype
      have : Nonempty W := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat W
      refine ⟨fun n ↦ (e n).val, fun n ↦ (hWp _ (e n).property).1,
        fun n ↦ (hWp _ (e n).property).2, fun x ⟨U, hU, hxU⟩ ↦ ?_⟩
      obtain ⟨n, hn⟩ := he ⟨U, hU⟩
      exact mem_iUnion.2 ⟨n, (congrArg Subtype.val hn).symm ▸ hxU⟩
  obtain ⟨U, hUo, hUB, hUs⟩ := hEnum h𝒰cnt h𝒰p
  obtain ⟨V, hVo, hVA, hVs⟩ := hEnum h𝒱cnt h𝒱p
  obtain ⟨G, H, hGo, hHo, hAG, hBH, hGH⟩ :=
    separated_of_countable_open_covers hUo hVo (hAcov.trans hUs) (hBcov.trans hVs) hUB hVA
  exact Filter.disjoint_iff.2 ⟨G, hGo.mem_nhdsSet.2 hAG, H, hHo.mem_nhdsSet.2 hBH, hGH⟩

end CompletelyNormalSq

/-! ## Section 5: Concrete `Type 0` witnesses (`ZD` and `¬ZD ∧ ¬Conn`) -/

section ConcreteWitnesses

/-- A chosen uncountable subset `Q₀ ⊆ (0, 1/4)` of cardinality `ℵ₁` (exists in ZFC since
`#(Ioo (0 : ℝ) (1/4)) = 𝔠 ≥ ℵ₁`). -/
theorem exists_subset_Ioo_card_aleph_one :
    ∃ Q₀ : Set ℝ, Q₀ ⊆ Ioo (0 : ℝ) (1 / 4 : ℝ) ∧ #Q₀ = Cardinal.aleph 1 := by
  have hmk : #(Ioo (0 : ℝ) (1 / 4 : ℝ)) = 𝔠 := Cardinal.mk_Ioo_real (by norm_num)
  have hle : Cardinal.aleph 1 ≤ #(Ioo (0 : ℝ) (1 / 4 : ℝ)) :=
    hmk.symm ▸ Cardinal.aleph_one_le_continuum
  exact Cardinal.le_mk_iff_exists_subset.1 hle

/-- Fixed subset of `(0, 1/4)` of cardinality `ℵ₁`. -/
def baseQ0 : Set ℝ := exists_subset_Ioo_card_aleph_one.choose

lemma baseQ0_spec : baseQ0 ⊆ Ioo (0 : ℝ) (1 / 4 : ℝ) ∧ #baseQ0 = Cardinal.aleph 1 :=
  exists_subset_Ioo_card_aleph_one.choose_spec

/-- Symmetric `Q`-set of cardinality `ℵ₁` missing `(1/4, 3/4)` (yields `¬ZD ∧ ¬Conn`). -/
def gapQ : Set ℝ := baseQ0 ∪ (fun x : ℝ ↦ 1 - x) '' baseQ0

lemma gapQ_sub : gapQ ⊆ Ioo (0 : ℝ) 1 := by
  rintro x (hx | ⟨y, hy, rfl⟩)
  · have h := baseQ0_spec.1 hx; exact ⟨h.1, by linarith [h.2]⟩
  · have h := baseQ0_spec.1 hy; exact ⟨by linarith [h.2], by linarith [h.1]⟩

lemma gapQ_symm : ∀ x, x ∈ gapQ → 1 - x ∈ gapQ := by
  rintro x (hx | ⟨y, hy, rfl⟩)
  · exact Or.inr ⟨x, hx, rfl⟩
  · exact Or.inl (by simpa using hy)

lemma gapQ_card : #gapQ = Cardinal.aleph 1 := by
  refine le_antisymm ?_ ?_
  · calc #gapQ ≤ #baseQ0 + #((fun x : ℝ ↦ 1 - x) '' baseQ0) := Cardinal.mk_union_le _ _
      _ ≤ Cardinal.aleph 1 + Cardinal.aleph 1 :=
        add_le_add baseQ0_spec.2.le (Cardinal.mk_image_le.trans baseQ0_spec.2.le)
      _ = Cardinal.aleph 1 := Cardinal.add_eq_self Cardinal.aleph0_lt_aleph_one.le
  · rw [← baseQ0_spec.2]; exact Cardinal.mk_le_mk_of_subset subset_union_left

lemma gapQ_uncountable : ¬gapQ.Countable := fun hc ↦
  (not_le_of_gt Cardinal.aleph0_lt_aleph_one)
    (gapQ_card ▸ Cardinal.le_aleph0_iff_set_countable.2 hc)

lemma gapQ_disjoint : Disjoint gapQ (Ioo (1 / 4 : ℝ) (3 / 4 : ℝ)) := by
  rw [disjoint_left]
  rintro x (hx | ⟨y, hy, rfl⟩) ⟨h1, h2⟩
  · linarith [(baseQ0_spec.1 hx).2]
  · linarith [(baseQ0_spec.1 hy).2]

/-- Symmetric dense `Q`-set of cardinality `ℵ₁` (yields `ZD`). -/
def denseQ : Set ℝ := gapQ ∪ {x : ℝ | x ∈ Ioo (0 : ℝ) 1 ∧ ∃ q : ℚ, (q : ℝ) = x}

lemma denseQ_sub : denseQ ⊆ Ioo (0 : ℝ) 1 := by
  rintro x (hx | hx)
  · exact gapQ_sub hx
  · exact hx.1

lemma denseQ_symm : ∀ x, x ∈ denseQ → 1 - x ∈ denseQ := by
  rintro x (hx | ⟨⟨h1, h2⟩, q, rfl⟩)
  · exact Or.inl (gapQ_symm x hx)
  · exact Or.inr ⟨⟨by linarith, by linarith⟩, 1 - q, by push_cast; ring⟩

lemma denseQ_card : #denseQ = Cardinal.aleph 1 := by
  refine le_antisymm ?_ ?_
  · have hqcnt : #{x : ℝ | x ∈ Ioo (0 : ℝ) 1 ∧ ∃ q : ℚ, (q : ℝ) = x} ≤ Cardinal.aleph 1 := by
      have hcnt : ({x : ℝ | x ∈ Ioo (0 : ℝ) 1 ∧ ∃ q : ℚ, (q : ℝ) = x}).Countable :=
        (countable_range (fun q : ℚ ↦ (q : ℝ))).mono fun x hx ↦ hx.2
      exact (Cardinal.le_aleph0_iff_set_countable.2 hcnt).trans Cardinal.aleph0_lt_aleph_one.le
    calc #denseQ ≤ #gapQ + #{x : ℝ | x ∈ Ioo (0 : ℝ) 1 ∧ ∃ q : ℚ, (q : ℝ) = x} :=
          Cardinal.mk_union_le _ _
      _ ≤ Cardinal.aleph 1 + Cardinal.aleph 1 := add_le_add gapQ_card.le hqcnt
      _ = Cardinal.aleph 1 := Cardinal.add_eq_self Cardinal.aleph0_lt_aleph_one.le
  · rw [← gapQ_card]; exact Cardinal.mk_le_mk_of_subset subset_union_left

lemma denseQ_uncountable : ¬denseQ.Countable := fun hc ↦
  (not_le_of_gt Cardinal.aleph0_lt_aleph_one)
    (denseQ_card ▸ Cardinal.le_aleph0_iff_set_countable.2 hc)

lemma denseQ_dense : ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 → ∃ q ∈ denseQ, a < q ∧ q < b := by
  intro a b ha hab hb
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hab
  exact ⟨r, Or.inr ⟨⟨by linarith, by linarith⟩, r, rfl⟩, hr1, hr2⟩

lemma card_sq_le_continuum (Q : Set ℝ) :
    #(PartialDoubleArrow Q × PartialDoubleArrow Q) ≤ 𝔠 := by
  have h1 : #(PartialDoubleArrow Q) ≤ 𝔠 := by
    have hsub : #(PartialDoubleArrow Q) ≤ #(ℝ × Bool) :=
      Cardinal.mk_le_of_injective (f := fun z ↦ (z.proj, z.side))
        (fun _ _ h ↦ PartialDoubleArrow.ext (congrArg Prod.fst h) (congrArg Prod.snd h))
    have h2le : (2 : Cardinal.{0}) ≤ 𝔠 :=
      (Cardinal.mk_bool ▸ (Cardinal.mk_lt_aleph0 (α := Bool)).le).trans
        Cardinal.aleph0_le_continuum
    have hprod : #(ℝ × Bool) = 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.mul_eq_left Cardinal.aleph0_le_continuum h2le (by norm_num)]
    exact hsub.trans hprod.le
  rw [Cardinal.mk_prod, Cardinal.lift_id]
  exact (mul_le_mul' h1 h1).trans (le_of_eq (Cardinal.mul_eq_self Cardinal.aleph0_le_continuum))

end ConcreteWitnesses

end TopologyByExample.GruenhageNyikos

/-! ### Exported concrete compacta for the study -/

namespace TopologyByExample.GruenhageNyikosZd

open TopologyByExample.GruenhageNyikos

/-- Zero-dimensional Gruenhage–Nyikos square `D(denseQ)^2` (under `MA(σ-centred) ∧ ¬CH`). -/
def Space (_hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (_hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) : Type :=
  PartialDoubleArrow denseQ × PartialDoubleArrow denseQ

variable {hMA : SetTheory.MartinsAxiomSigmaCentredFull}
  {hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1}

instance instTopologicalSpace : TopologicalSpace (Space hMA hnotCH) :=
  inferInstanceAs (TopologicalSpace (PartialDoubleArrow denseQ × PartialDoubleArrow denseQ))

instance instCompactSpace : CompactSpace (Space hMA hnotCH) := by
  have : CompactSpace (PartialDoubleArrow denseQ) := PartialDoubleArrow.compactSpace denseQ_sub
  exact inferInstanceAs (CompactSpace (PartialDoubleArrow denseQ × PartialDoubleArrow denseQ))

instance instT2Space : T2Space (Space hMA hnotCH) :=
  inferInstanceAs (T2Space (PartialDoubleArrow denseQ × PartialDoubleArrow denseQ))

instance instSeparableSpace : SeparableSpace (Space hMA hnotCH) := by
  have : SeparableSpace (PartialDoubleArrow denseQ) := PartialDoubleArrow.separableSpace denseQ_sub
  exact inferInstanceAs (SeparableSpace (PartialDoubleArrow denseQ × PartialDoubleArrow denseQ))

instance instFirstCountableTopology : FirstCountableTopology (Space hMA hnotCH) := by
  have : FirstCountableTopology (PartialDoubleArrow denseQ) :=
    PartialDoubleArrow.firstCountableTopology denseQ_sub
  exact inferInstanceAs
    (FirstCountableTopology (PartialDoubleArrow denseQ × PartialDoubleArrow denseQ))

instance instZeroDimensionalSpace : ZeroDimensionalSpace (Space hMA hnotCH) := by
  have : ZeroDimensionalSpace (PartialDoubleArrow denseQ) :=
    PartialDoubleArrow.zeroDimensionalSpace_of_dense denseQ_sub denseQ_dense
  exact inferInstanceAs
    (ZeroDimensionalSpace (PartialDoubleArrow denseQ × PartialDoubleArrow denseQ))

instance instCompletelyNormalSpace : CompletelyNormalSpace (Space hMA hnotCH) :=
  completelyNormalSpace_sq hMA hnotCH denseQ_sub denseQ_symm denseQ_card.le

theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace (Space hMA hnotCH) :=
  (not_hereditarilyParacompact_and_not_hereditarilySeparable_sq denseQ_sub denseQ_symm
    denseQ_uncountable).1

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space hMA hnotCH) :=
  (not_hereditarilyParacompact_and_not_hereditarilySeparable_sq denseQ_sub denseQ_symm
    denseQ_uncountable).2

theorem not_scatteredSpace : ¬ScatteredSpace (Space hMA hnotCH) := fun hsc ↦ by
  have hprep : Preperfect (Set.univ : Set (Space hMA hnotCH)) := fun p _ ↦ by
    rw [accPt_iff_nhds]
    intro U hU
    let U' : Set (PartialDoubleArrow denseQ × PartialDoubleArrow denseQ) := U
    have hU' : U' ∈ 𝓝 p.1 ×ˢ 𝓝 p.2 := nhds_prod_eq (x := p.1) (y := p.2) ▸ hU
    obtain ⟨W₁, hW₁, W₂, hW₂, hWsub⟩ := Filter.mem_prod_iff.1 hU'
    obtain ⟨y, hyW₁, hyp⟩ : ∃ y : PartialDoubleArrow denseQ, y ∈ W₁ ∧ y ≠ p.1 := by
      have hW₁' : W₁ ∈ 𝓝 p.1 := hW₁
      rcases CompactHausdorff.orderTopology_nhds_cases hW₁' with
        hall | ⟨a, ha, hsub⟩ | ⟨b, hb, hsub⟩ | ⟨a, b, ha, hb, hsub⟩
      · by_cases hp0 : p.1.proj = 0
        · exact ⟨PartialDoubleArrow.mkR 1 ⟨zero_le_one, le_rfl⟩, hall _, fun h ↦ by
            have := congrArg PartialDoubleArrow.proj h; simp [hp0] at this⟩
        · exact ⟨PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩, hall _, fun h ↦
            hp0 (by simpa using congrArg PartialDoubleArrow.proj h.symm)⟩
      · by_cases hp1 : p.1.proj = 1
        · rcases PartialDoubleArrow.lt_iff.1 ha with hlt | ⟨hEq, haf, _⟩
          · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
            have hrI : (r : ℝ) ∈ Set.Icc (0 : ℝ) 1 :=
              ⟨a.proj_mem_Icc.1.trans hr1.le, hr2.le.trans p.1.proj_mem_Icc.2⟩
            exact ⟨PartialDoubleArrow.mkR r hrI,
              hsub (PartialDoubleArrow.lt_iff.2 (Or.inl hr1)),
              fun h ↦ hr2.ne (by simpa using congrArg PartialDoubleArrow.proj h)⟩
          · exact ((denseQ_sub (PartialDoubleArrow.mem_Q_of_side_false haf)).2.ne
              (hEq.trans hp1)).elim
        · have hp1' : p.1.proj < 1 := lt_of_le_of_ne p.1.proj_mem_Icc.2 hp1
          obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hp1'
          have hrI : (r : ℝ) ∈ Set.Icc (0 : ℝ) 1 :=
            ⟨p.1.proj_mem_Icc.1.trans hr1.le, hr2.le⟩
          exact ⟨PartialDoubleArrow.mkR r hrI,
            hsub (ha.trans (PartialDoubleArrow.lt_iff.2 (Or.inl hr1))),
            fun h ↦ hr1.ne' (by simpa using congrArg PartialDoubleArrow.proj h)⟩
      · by_cases hp0 : p.1.proj = 0
        · rcases PartialDoubleArrow.lt_iff.1 hb with hlt | ⟨_, hpf, _⟩
          · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
            have hrI : (r : ℝ) ∈ Set.Icc (0 : ℝ) 1 :=
              ⟨p.1.proj_mem_Icc.1.trans hr1.le, hr2.le.trans b.proj_mem_Icc.2⟩
            exact ⟨PartialDoubleArrow.mkR r hrI,
              hsub (PartialDoubleArrow.lt_iff.2 (Or.inl hr2)),
              fun h ↦ hr1.ne' (by simpa using congrArg PartialDoubleArrow.proj h)⟩
          · exact ((denseQ_sub (PartialDoubleArrow.mem_Q_of_side_false hpf)).1.ne' hp0).elim
        · have hp0' : 0 < p.1.proj := lt_of_le_of_ne p.1.proj_mem_Icc.1 (Ne.symm hp0)
          obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hp0'
          have hrI : (r : ℝ) ∈ Set.Icc (0 : ℝ) 1 :=
            ⟨hr1.le, hr2.le.trans p.1.proj_mem_Icc.2⟩
          exact ⟨PartialDoubleArrow.mkR r hrI,
            hsub (lt_trans (PartialDoubleArrow.lt_iff (z := PartialDoubleArrow.mkR r hrI)
              (w := p.1) |>.2 (Or.inl hr2)) hb),
            fun h ↦ hr2.ne (by simpa using congrArg PartialDoubleArrow.proj h)⟩
      · rcases PartialDoubleArrow.lt_iff.1 ha with hlt | _
        · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
          have hrI : (r : ℝ) ∈ Set.Icc (0 : ℝ) 1 :=
            ⟨a.proj_mem_Icc.1.trans hr1.le, hr2.le.trans p.1.proj_mem_Icc.2⟩
          exact ⟨PartialDoubleArrow.mkR r hrI,
            hsub ⟨PartialDoubleArrow.lt_iff.2 (Or.inl hr1),
              lt_trans (PartialDoubleArrow.lt_iff (z := PartialDoubleArrow.mkR r hrI)
                (w := p.1) |>.2 (Or.inl hr2)) hb⟩,
            fun h ↦ hr2.ne (by simpa using congrArg PartialDoubleArrow.proj h)⟩
        · rcases PartialDoubleArrow.lt_iff.1 hb with hlt | ⟨_, hpf, _⟩
          · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
            have hrI : (r : ℝ) ∈ Set.Icc (0 : ℝ) 1 :=
              ⟨p.1.proj_mem_Icc.1.trans hr1.le, hr2.le.trans b.proj_mem_Icc.2⟩
            exact ⟨PartialDoubleArrow.mkR r hrI,
              hsub ⟨ha.trans (PartialDoubleArrow.lt_iff.2 (Or.inl hr1)),
                PartialDoubleArrow.lt_iff.2 (Or.inl hr2)⟩,
              fun h ↦ hr1.ne' (by simpa using congrArg PartialDoubleArrow.proj h)⟩
          · cases h : p.1.side
            · exact (Bool.false_ne_true (h.symm.trans (PartialDoubleArrow.lt_iff.1 ha |>
                fun c ↦ c.resolve_left (by simp_all) |>.2.2))).elim
            · exact (Bool.false_ne_true (hpf.symm.trans h)).elim
    exact ⟨(y, p.2), ⟨hWsub ⟨hyW₁, mem_of_mem_nhds hW₂⟩, trivial⟩,
      fun h ↦ hyp (congrArg Prod.fst h)⟩
  have hemp := hsc.eq_empty_of_preperfect Set.univ hprep
  have hmem : (PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩,
      PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩) ∈ (Set.univ : Set (Space hMA hnotCH)) :=
    trivial
  rw [hemp] at hmem
  exact hmem

theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space hMA hnotCH) :=
  card_sq_le_continuum denseQ

theorem nonempty : Nonempty (Space hMA hnotCH) :=
  ⟨(PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩,
    PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩)⟩

theorem nontrivial : Nontrivial (Space hMA hnotCH) :=
  ⟨(PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩,
    PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩),
   (PartialDoubleArrow.mkR 1 ⟨zero_le_one, le_rfl⟩,
    PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩),
   fun h ↦ by
     have := congrArg (fun p : Space hMA hnotCH ↦ p.1.proj) h
     norm_num at this⟩

end TopologyByExample.GruenhageNyikosZd

namespace TopologyByExample.GruenhageNyikosNonZd

open TopologyByExample.GruenhageNyikos

/-- Non-zero-dimensional, disconnected Gruenhage–Nyikos square `D(gapQ)^2` (under
`MA(σ-centred) ∧ ¬CH`). -/
def Space (_hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (_hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) : Type :=
  PartialDoubleArrow gapQ × PartialDoubleArrow gapQ

variable {hMA : SetTheory.MartinsAxiomSigmaCentredFull}
  {hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1}

instance instTopologicalSpace : TopologicalSpace (Space hMA hnotCH) :=
  inferInstanceAs (TopologicalSpace (PartialDoubleArrow gapQ × PartialDoubleArrow gapQ))

instance instCompactSpace : CompactSpace (Space hMA hnotCH) := by
  have : CompactSpace (PartialDoubleArrow gapQ) := PartialDoubleArrow.compactSpace gapQ_sub
  exact inferInstanceAs (CompactSpace (PartialDoubleArrow gapQ × PartialDoubleArrow gapQ))

instance instT2Space : T2Space (Space hMA hnotCH) :=
  inferInstanceAs (T2Space (PartialDoubleArrow gapQ × PartialDoubleArrow gapQ))

instance instSeparableSpace : SeparableSpace (Space hMA hnotCH) := by
  have : SeparableSpace (PartialDoubleArrow gapQ) := PartialDoubleArrow.separableSpace gapQ_sub
  exact inferInstanceAs (SeparableSpace (PartialDoubleArrow gapQ × PartialDoubleArrow gapQ))

instance instFirstCountableTopology : FirstCountableTopology (Space hMA hnotCH) := by
  have : FirstCountableTopology (PartialDoubleArrow gapQ) :=
    PartialDoubleArrow.firstCountableTopology gapQ_sub
  exact inferInstanceAs
    (FirstCountableTopology (PartialDoubleArrow gapQ × PartialDoubleArrow gapQ))

instance instCompletelyNormalSpace : CompletelyNormalSpace (Space hMA hnotCH) :=
  completelyNormalSpace_sq hMA hnotCH gapQ_sub gapQ_symm gapQ_card.le

theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace (Space hMA hnotCH) :=
  (not_hereditarilyParacompact_and_not_hereditarilySeparable_sq gapQ_sub gapQ_symm
    gapQ_uncountable).1

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space hMA hnotCH) :=
  (not_hereditarilyParacompact_and_not_hereditarilySeparable_sq gapQ_sub gapQ_symm
    gapQ_uncountable).2

theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace (Space hMA hnotCH) := by
  intro hzd
  apply PartialDoubleArrow.not_zeroDimensionalSpace_of_gap gapQ_sub gapQ_disjoint
  let p0 : PartialDoubleArrow gapQ := PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩
  let emb : PartialDoubleArrow gapQ → Space hMA hnotCH := fun x ↦ (x, p0)
  have hemb : IsEmbedding emb :=
    IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  exact zeroDimensionalSpace_of_isInducing hemb.isInducing

theorem not_connectedSpace : ¬ConnectedSpace (Space hMA hnotCH) := by
  intro hconn
  have hne : gapQ.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    exact gapQ_uncountable (hemp ▸ countable_empty)
  apply PartialDoubleArrow.not_connectedSpace gapQ_sub hne
  have hsurj : Surjective (Prod.fst : Space hMA hnotCH → PartialDoubleArrow gapQ) :=
    fun x ↦ ⟨(x, PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩), rfl⟩
  have : ConnectedSpace (PartialDoubleArrow gapQ × PartialDoubleArrow gapQ) := hconn
  exact hsurj.connectedSpace continuous_fst

theorem nonempty : Nonempty (Space hMA hnotCH) :=
  ⟨(PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩,
    PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩)⟩

theorem not_preconnectedSpace : ¬PreconnectedSpace (Space hMA hnotCH) := fun hpc ↦
  not_connectedSpace (hMA := hMA) (hnotCH := hnotCH)
    { isPreconnected_univ := hpc.isPreconnected_univ
      toNonempty := nonempty }

theorem nontrivial : Nontrivial (Space hMA hnotCH) :=
  ⟨(PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩,
    PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩),
   (PartialDoubleArrow.mkR 1 ⟨zero_le_one, le_rfl⟩,
    PartialDoubleArrow.mkR 0 ⟨le_rfl, zero_le_one⟩),
   fun h ↦ by
     have := congrArg (fun p : Space hMA hnotCH ↦ p.1.proj) h
     norm_num at this⟩

theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space hMA hnotCH) :=
  card_sq_le_continuum gapQ

end TopologyByExample.GruenhageNyikosNonZd

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
section _Consolidated_002

/-!
# Batch 7 Parcel B: Arhangel'skiĭ free sequences, `TodorcevicStrongS × (ω + 1)`, and Nyikos–Bella

This file establishes three results for scattered, radial, and countably tight compacta:

1. **Arhangel'skiĭ's free-sequence theorem (1971) and the `CH` tightness exclusion**
   (`TopologyByExample.CompactHausdorff`):
   * `compact_t2_not_countablyTight_exists_free_sequence` (ZFC): every compact Hausdorff space
     that is not countably tight contains a free sequence of length `ω₁`, and in particular a
     discrete subspace of cardinality `ℵ₁`.
   * `compact_t2_separable_completelyNormal_not_countablyTight_two_pow_aleph_one_le_continuum`
     (ZFC): combining Arhangel'skiĭ's free sequence with Jones's lemma yields `2 ^ ℵ₁ ≤ 𝔠`.
   * `ch_compact_t2_separable_completelyNormal_countablyTight` (`CH`): under `CH`, every
     separable completely normal compact Hausdorff space has countable tightness.
2. **Product of `OnePointTodorcevicStrongS` with `OnePoint ℕ` under `𝔟 = ℵ₁`**
   (`TopologyByExample.TodorcevicStrongSProdSeq`):
   * `CompactHausdorff.hereditarilySeparable_prod_countable` (ZFC): product of a hereditarily
     separable space with a countable space is hereditarily separable.
   * `TodorcevicStrongSProdSeq.Space`: `OnePointTodorcevicStrongS × OnePoint ℕ`, which under
     `𝔟 = ℵ₁` is compact Hausdorff, zero-dimensional, scattered, separable, hereditarily
     separable, Fréchet–Urysohn, and not completely normal (by Katětov's theorem).
3. **Nyikos–Bella `CH` modified Franklin–Rajagopalan compactification**
   (`TopologyByExample.NyikosBellaChRadial`):
   * Under `CH`, transfinite recursion builds an `ω₁`-cotower `(C_α)` on `ℕ` together with
     almost-disjoint witnesses `(R_α)` such that the one-point compactification
     `OnePoint (ℕ ⊕ OmegaOne)` is compact Hausdorff, zero-dimensional, scattered, separable,
     radial, not countably tight, not hereditarily separable, and not completely normal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped TopologyByExample OnePoint

namespace TopologyByExample

universe u v

/-! ## Part 1: Arhangel'skiĭ's free-sequence theorem (ZFC) and `CH ⊢ Sep ∧ T₅* ⇒ t ≤ ω` -/

namespace CompactHausdorff

/-- If `B` is countably closed in a compact Hausdorff space `X` and `p ∈ closure B`, then every
countable intersection of open neighbourhoods of `p` meets `B`. -/
private theorem exists_mem_inter_sInter_of_countablyClosed {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] {B : Set X} {p : X}
    (hB_closed : ∀ D ⊆ B, D.Countable → closure D ⊆ B) (hp : p ∈ closure B)
    {𝒰 : Set (Set X)} (h𝒰cnt : 𝒰.Countable) (h𝒰o : ∀ U ∈ 𝒰, IsOpen U) (h𝒰p : ∀ U ∈ 𝒰, p ∈ U) :
    (B ∩ ⋂₀ 𝒰).Nonempty := by
  classical
  by_cases h𝒰e : 𝒰 = ∅
  · subst h𝒰e
    obtain ⟨b, hb⟩ := (closure_nonempty_iff.1 ⟨p, hp⟩)
    exact ⟨b, hb, by simp⟩
  have h𝒰ne : 𝒰.Nonempty := Set.ne_empty_iff_nonempty.1 h𝒰e
  have : Countable 𝒰 := h𝒰cnt.to_subtype
  have : Nonempty 𝒰 := h𝒰ne.to_subtype
  obtain ⟨U, hUsurj⟩ := exists_surjective_nat 𝒰
  -- Recursively shrink open neighbourhoods `V n` of `p` with `closure (V n) ⊆ (U n).val` and
  -- `closure (V (n+1)) ⊆ V n`.
  have hshrink : ∀ W : Set X, IsOpen W → p ∈ W →
      ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ closure V ⊆ W := fun W hWo hpW ↦ by
    obtain ⟨K, hKnhd, hKc, hKW⟩ := exists_mem_nhds_isClosed_subset (hWo.mem_nhds hpW)
    obtain ⟨V, hVK, hVo, hpV⟩ := mem_nhds_iff.1 hKnhd
    exact ⟨V, hVo, hpV, (closure_minimal hVK hKc).trans hKW⟩
  let Vrec : ℕ → {V : Set X // IsOpen V ∧ p ∈ V} :=
    Nat.rec
      (let h := hshrink (U 0).val (h𝒰o _ (U 0).property) (h𝒰p _ (U 0).property)
       ⟨Classical.choose h, (Classical.choose_spec h).1, (Classical.choose_spec h).2.1⟩)
      (fun n prev ↦
        let W := prev.val ∩ (U (n + 1)).val
        have hWo : IsOpen W := prev.property.1.inter (h𝒰o _ (U (n + 1)).property)
        have hpW : p ∈ W := ⟨prev.property.2, h𝒰p _ (U (n + 1)).property⟩
        let h := hshrink W hWo hpW
        ⟨Classical.choose h, (Classical.choose_spec h).1, (Classical.choose_spec h).2.1⟩)
  have hVcl_U : ∀ n : ℕ, closure (Vrec n).val ⊆ (U n).val := by
    intro n
    cases n with
    | zero =>
      exact (Classical.choose_spec (hshrink (U 0).val (h𝒰o _ (U 0).property)
        (h𝒰p _ (U 0).property))).2.2
    | succ n =>
      exact ((Classical.choose_spec (hshrink ((Vrec n).val ∩ (U (n + 1)).val)
        ((Vrec n).property.1.inter (h𝒰o _ (U (n + 1)).property))
        ⟨(Vrec n).property.2, h𝒰p _ (U (n + 1)).property⟩)).2.2).trans inter_subset_right
  have hV_step : ∀ n : ℕ, (Vrec (n + 1)).val ⊆ (Vrec n).val := fun n ↦
    subset_closure.trans (((Classical.choose_spec (hshrink ((Vrec n).val ∩ (U (n + 1)).val)
      ((Vrec n).property.1.inter (h𝒰o _ (U (n + 1)).property))
      ⟨(Vrec n).property.2, h𝒰p _ (U (n + 1)).property⟩)).2.2).trans inter_subset_left)
  have hV_anti : Antitone (fun n ↦ (Vrec n).val) := antitone_nat_of_succ_le hV_step
  have hpick : ∀ n : ℕ, ∃ b ∈ B, b ∈ (Vrec n).val := fun n ↦ by
    obtain ⟨b, hbV, hbB⟩ :=
      mem_closure_iff.1 hp (Vrec n).val (Vrec n).property.1 (Vrec n).property.2
    exact ⟨b, hbB, hbV⟩
  choose b hbB hbV using hpick
  obtain ⟨y, _, hycl⟩ := isCompact_univ.exists_clusterPt (f := map b atTop)
    (le_principal_iff.2 (Filter.mem_map.2 (Filter.Eventually.of_forall fun _ ↦ mem_univ _)))
  have hyB : y ∈ B := hB_closed (range b) (range_subset_iff.2 hbB) (countable_range b)
    (mem_closure_iff_clusterPt.2 (hycl.mono (le_principal_iff.2
      (Filter.mem_map.2 (Filter.Eventually.of_forall fun n ↦ ⟨n, rfl⟩)))))
  have hyU : y ∈ ⋂₀ 𝒰 := by
    intro W hW
    obtain ⟨n, hn⟩ := hUsurj ⟨W, hW⟩
    have hEq : (U n).val = W := congrArg Subtype.val hn
    rw [← hEq]
    apply hVcl_U n
    have hev : ∀ᶠ m in atTop, b m ∈ (Vrec n).val :=
      eventually_ge_atTop n |>.mono fun m hm ↦ hV_anti hm (hbV m)
    exact mem_closure_iff_clusterPt.2 (hycl.mono (le_principal_iff.2 (Filter.mem_map.2 hev)))
  exact ⟨y, hyB, hyU⟩

/-- **Arhangel'skiĭ's free-sequence theorem (1971)** (ZFC): every compact Hausdorff space that is
not countably tight contains a free sequence `x : OmegaOne → X` of length `ω₁`, meaning
`Disjoint (closure (x '' Iio α)) (closure (x '' Ici α))` for every `α : OmegaOne`. -/
theorem compact_t2_not_countablyTight_exists_free_sequence {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hnt : ¬CountablyTightSpace X) :
    ∃ x : OmegaOne → X, ∀ α : OmegaOne,
      Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)) := by
  classical
  have hnt' : ∃ (A : Set X) (p : X), p ∈ closure A ∧ ∀ C ⊆ A, C.Countable → p ∉ closure C := by
    by_contra hall
    push Not at hall
    exact hnt ⟨fun A p hp ↦ hall A p hp⟩
  obtain ⟨A, p, hpA, hnotC⟩ := hnt'
  let B : Set X := {y : X | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hpB_cl : p ∈ closure B :=
    closure_mono (s := A) (t := B)
      (fun a ha ↦ ⟨{a}, singleton_subset_iff.2 ha, countable_singleton a,
        subset_closure (mem_singleton a)⟩) hpA
  have hpnotB : p ∉ B := fun ⟨C, hCA, hCcnt, hpC⟩ ↦ hnotC C hCA hCcnt hpC
  have hB_closed : ∀ D ⊆ B, D.Countable → closure D ⊆ B := by
    intro D hDB hDcnt
    have hpick : ∀ d : D, ∃ C ⊆ A, C.Countable ∧ d.val ∈ closure C := fun d ↦ hDB d.property
    choose C hCA hCcnt hdC using hpick
    let Ctot : Set X := ⋃ d : D, C d
    have : Countable D := hDcnt.to_subtype
    have hCtot_sub : Ctot ⊆ A := iUnion_subset hCA
    have hCtot_cnt : Ctot.Countable := countable_iUnion hCcnt
    have hD_sub : D ⊆ closure Ctot := fun d hd ↦
      closure_mono (subset_iUnion C ⟨d, hd⟩) (hdC ⟨d, hd⟩)
    intro y hy
    exact ⟨Ctot, hCtot_sub, hCtot_cnt, closure_minimal hD_sub isClosed_closure hy⟩
  -- Build `(x α, U α)` by well-founded recursion on `α : OmegaOne`.
  let recStep (α : OmegaOne) (f : ∀ β < α, X × Set X) : X × Set X :=
    let K : Set X := closure (range fun β : Iio α ↦ (f β.val β.property).1)
    let U : Set X :=
      if h : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ Disjoint (closure V) K then
        Classical.choose h
      else Set.univ
    let 𝒰 : Set (Set X) :=
      insert U (range fun β : Iio α ↦ (f β.val β.property).2)
    let x : X :=
      if hx : (B ∩ ⋂₀ 𝒰).Nonempty then Classical.choose hx else p
    (x, U)
  let seq : OmegaOne → X × Set X := wellFounded_lt.fix recStep
  have hseq_eq : ∀ α : OmegaOne, seq α = recStep α (fun β _ ↦ seq β) := fun α ↦
    wellFounded_lt.fix_eq recStep α
  let x : OmegaOne → X := fun α ↦ (seq α).1
  let U : OmegaOne → Set X := fun α ↦ (seq α).2
  have hinv : ∀ α : OmegaOne,
      x α ∈ B ∧ IsOpen (U α) ∧ p ∈ U α ∧
      Disjoint (closure (U α)) (closure (x '' Iio α)) ∧
      (∀ β ≤ α, x α ∈ U β) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hK_eq : (range fun β : Iio α ↦ (seq β.val).1) = x '' Iio α := by
        ext z; simp [x]
      have hK_subB : closure (x '' Iio α) ⊆ B := by
        have hsub : x '' Iio α ⊆ B := by
          rintro _ ⟨β, hβα, rfl⟩; exact (ih β (mem_Iio.1 hβα)).1
        exact hB_closed (x '' Iio α) hsub ((OmegaOne.countable_Iio α).image x)
      have hpnotK : p ∉ closure (x '' Iio α) := fun h ↦ hpnotB (hK_subB h)
      have hU_ex : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ Disjoint (closure V) (closure (x '' Iio α)) := by
        have hnhd : (closure (x '' Iio α))ᶜ ∈ 𝓝 p :=
          isClosed_closure.isOpen_compl.mem_nhds hpnotK
        obtain ⟨L, hLnhd, hLc, hLsub⟩ := exists_mem_nhds_isClosed_subset hnhd
        obtain ⟨V, hVL, hVo, hpV⟩ := mem_nhds_iff.1 hLnhd
        exact ⟨V, hVo, hpV, disjoint_compl_left.mono_left ((closure_minimal hVL hLc).trans hLsub)⟩
      have hU_ex' : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧
          Disjoint (closure V) (closure (range fun β : Iio α ↦ (seq β.val).1)) := by
        rwa [hK_eq]
      have hU_def : U α = Classical.choose hU_ex' := by
        change (seq α).2 = _
        rw [hseq_eq α]
        simp only [recStep, hU_ex', ↓reduceDIte]
      have hU_spec := Classical.choose_spec hU_ex'
      have hUo : IsOpen (U α) := hU_def ▸ hU_spec.1
      have hpU : p ∈ U α := hU_def ▸ hU_spec.2.1
      have hUdisj : Disjoint (closure (U α)) (closure (x '' Iio α)) := by
        rw [hU_def, ← hK_eq]; exact hU_spec.2.2
      let 𝒰 : Set (Set X) := insert (U α) (range fun β : Iio α ↦ (seq β.val).2)
      have h𝒰cnt : 𝒰.Countable := by
        have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact (countable_range _).insert _
      have h𝒰o : ∀ W ∈ 𝒰, IsOpen W := by
        rintro W (rfl | ⟨β, rfl⟩)
        · exact hUo
        · exact (ih β.val (mem_Iio.1 β.property)).2.1
      have h𝒰p : ∀ W ∈ 𝒰, p ∈ W := by
        rintro W (rfl | ⟨β, rfl⟩)
        · exact hpU
        · exact (ih β.val (mem_Iio.1 β.property)).2.2.1
      have hx_ne : (B ∩ ⋂₀ 𝒰).Nonempty :=
        exists_mem_inter_sInter_of_countablyClosed hB_closed hpB_cl h𝒰cnt h𝒰o h𝒰p
      have hx_eq_rec : x α ∈ B ∩ ⋂₀ 𝒰 := by
        have h1 : x α = Classical.choose hx_ne := by
          change (seq α).1 = _
          rw [hseq_eq α]
          dsimp only [recStep]
          have h𝒰eq : insert (if h : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧
              Disjoint (closure V) (closure (range fun β : Iio α ↦ (seq β.val).1)) then
              Classical.choose h else Set.univ) (range fun β : Iio α ↦ (seq β.val).2) = 𝒰 := by
            simp only [𝒰, hU_def, hU_ex', ↓reduceDIte]
          simp only [h𝒰eq, hx_ne, ↓reduceDIte]
        rw [h1]
        exact Classical.choose_spec hx_ne
      refine ⟨hx_eq_rec.1, hUo, hpU, hUdisj, fun β hβα ↦ ?_⟩
      rcases eq_or_lt_of_le hβα with rfl | hlt
      · exact hx_eq_rec.2 (U β) (mem_insert (U β) _)
      · exact hx_eq_rec.2 (U β) (mem_insert_of_mem _ ⟨⟨β, mem_Iio.2 hlt⟩, rfl⟩)
  refine ⟨x, fun α ↦ ?_⟩
  have htail : x '' Ici α ⊆ closure (U α) := by
    rintro _ ⟨γ, hαγ, rfl⟩
    exact subset_closure ((hinv γ).2.2.2.2 α (mem_Ici.1 hαγ))
  exact (hinv α).2.2.2.1.symm.mono_right (closure_minimal htail isClosed_closure)

/-- In a compact Hausdorff separable completely normal space, failure of countable tightness
forces `2 ^ ℵ₁ ≤ 𝔠` (combining Arhangel'skiĭ's free-sequence theorem with Jones's lemma). -/
theorem compact_t2_separable_completelyNormal_not_countablyTight_two_pow_aleph_one_le_continuum
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [CompletelyNormalSpace X] (hnt : ¬CountablyTightSpace X) :
    (2 : Cardinal.{0}) ^ aleph 1 ≤ 𝔠 := by
  obtain ⟨x, hx⟩ := compact_t2_not_countablyTight_exists_free_sequence hnt
  have hx_not_cl : ∀ α : OmegaOne, x α ∉ closure (x '' {β : OmegaOne | β ≠ α}) := by
    intro α hmem
    have hsplit : x '' {β : OmegaOne | β ≠ α} = (x '' Iio α) ∪ (x '' Ioi α) := by
      ext z
      simp only [mem_image, mem_ofPred_eq, mem_union, mem_Iio, mem_Ioi]
      constructor
      · rintro ⟨β, hβα, rfl⟩
        rcases lt_or_gt_of_ne hβα with hlt | hgt
        · exact Or.inl ⟨β, hlt, rfl⟩
        · exact Or.inr ⟨β, hgt, rfl⟩
      · rintro (⟨β, hlt, rfl⟩ | ⟨β, hgt, rfl⟩)
        · exact ⟨β, ne_of_lt hlt, rfl⟩
        · exact ⟨β, ne_of_gt hgt, rfl⟩
    rw [hsplit, closure_union] at hmem
    rcases hmem with hleft | hright
    · exact disjoint_left.1 (hx α) hleft (subset_closure ⟨α, mem_Ici.2 le_rfl, rfl⟩)
    · have hIoi : Ioi α = Ici (Order.succ α) := by
        ext β; simp only [mem_Ioi, mem_Ici]; exact Order.succ_le_iff.symm
      rw [hIoi] at hright
      exact disjoint_left.1 (hx (Order.succ α))
        (subset_closure ⟨α, mem_Iio.2 (Order.lt_succ α), rfl⟩) hright
  have hx_inj : Injective x := by
    intro α β hEq
    by_contra hne
    exact hx_not_cl β (subset_closure ⟨α, hne, hEq⟩)
  have hdisc : DiscreteTopology (range x) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, α, rfl⟩
    have hnot : x α ∉ closure (x '' {β : OmegaOne | β ≠ α}) := hx_not_cl α
    rw [isOpen_induced_iff]
    refine ⟨(closure (x '' {β : OmegaOne | β ≠ α}))ᶜ, isClosed_closure.isOpen_compl, ?_⟩
    ext ⟨y, β, rfl⟩
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
    constructor
    · intro h
      by_contra hne
      exact h (subset_closure ⟨β, fun heq ↦ hne (Subtype.ext (congrArg x heq)), rfl⟩)
    · intro hEq
      have hβα : β = α := hx_inj (congrArg Subtype.val hEq)
      subst hβα
      exact hnot
  have hmk : #(range x) = Cardinal.lift.{u, 0} (aleph 1) := by
    have h1 := (Equiv.ofInjective x hx_inj).symm.lift_cardinal_eq
    have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
    simpa only [Cardinal.lift_id', hΩ] using h1
  have hbound : (2 : Cardinal.{u}) ^ #(range x) ≤ (𝔠 : Cardinal.{u}) :=
    two_pow_mk_le_continuum_of_completelyNormalSpace
  rw [hmk] at hbound
  have hlift : Cardinal.lift.{u, 0} ((2 : Cardinal.{0}) ^ aleph 1) ≤
      Cardinal.lift.{u, 0} (𝔠 : Cardinal.{0}) := by
    simpa only [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] using hbound
  exact Cardinal.lift_le.1 hlift

/-- Under `CH`, every separable completely normal compact Hausdorff space has countable tightness
(Nyikos–Soukup–Veličković via Arhangel'skiĭ's free-sequence theorem and Jones's lemma). -/
theorem ch_compact_t2_separable_completelyNormal_countablyTight {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SeparableSpace X] [CompletelyNormalSpace X]
    (hCH : Cardinal.continuum.{0} = aleph 1) : CountablyTightSpace X := by
  by_contra hnt
  have hle :=
    compact_t2_separable_completelyNormal_not_countablyTight_two_pow_aleph_one_le_continuum hnt
  rw [hCH] at hle
  exact (Cardinal.cantor (aleph 1)).not_ge hle

/-- The product of a hereditarily separable space with a countable space is hereditarily
separable (ZFC). -/
theorem hereditarilySeparable_prod_countable {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [hX : HereditarilySeparableSpace X] [Countable Y] :
    HereditarilySeparableSpace (X × Y) := ⟨fun S ↦ by
  classical
  have hslice : ∀ y : Y, ∃ D : Set S, D.Countable ∧
      {p : S | p.val.2 = y} ⊆ closure D := by
    intro y
    let A : Set X := {x : X | (x, y) ∈ S}
    have : SeparableSpace A := hX.out A
    obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense A
    let f : A → S := fun a ↦ ⟨(a.val, y), a.property⟩
    have hf : Continuous f :=
      Continuous.subtype_mk (continuous_subtypeVal.prodMk continuous_const) _
    refine ⟨f '' E, hEcnt.image f, ?_⟩
    rintro ⟨⟨x, y'⟩, hxy⟩ hy'
    change y' = y at hy'
    subst hy'
    have hxcl : (⟨x, hxy⟩ : A) ∈ closure E := hEdense _
    exact (image_closure_subset_closure_image hf) ⟨⟨x, hxy⟩, hxcl, rfl⟩
  choose D hDcnt hDcl using hslice
  let Dtot : Set S := ⋃ y : Y, D y
  have hDtot_cnt : Dtot.Countable := countable_iUnion hDcnt
  have hDtot_dense : Dense Dtot := fun p ↦
    closure_mono (subset_iUnion D p.val.2) (hDcl p.val.2 rfl)
  exact ⟨⟨Dtot, hDtot_cnt, hDtot_dense⟩⟩⟩

/-- The product of two scattered spaces is scattered (ZFC). -/
theorem scatteredSpace_prod {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    [hX : ScatteredSpace X] [hY : ScatteredSpace Y] : ScatteredSpace (X × Y) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  obtain ⟨x₀, hx₀mem, U, hU, hUx₀⟩ :=
    scatteredSpace_iff_exists_isolated.1 hX (Prod.fst '' S) (hSne.image Prod.fst)
  let Sy : Set Y := {y : Y | (x₀, y) ∈ S}
  have hSyne : Sy.Nonempty := by
    rcases hx₀mem with ⟨⟨x, y⟩, hxy, rfl⟩
    exact ⟨y, hxy⟩
  obtain ⟨y₀, hy₀mem, V, hV, hVy₀⟩ := scatteredSpace_iff_exists_isolated.1 hY Sy hSyne
  refine ⟨(x₀, y₀), hy₀mem, U ×ˢ V, prod_mem_nhds hU hV, ?_⟩
  rintro ⟨x, y⟩ ⟨⟨hxU, hyV⟩, hxyS⟩
  have hx_eq : x = x₀ := hUx₀ ⟨hxU, ⟨(x, y), hxyS, rfl⟩⟩
  subst hx_eq
  have hy_eq : y = y₀ := hVy₀ ⟨hyV, hxyS⟩
  subst hy_eq
  rfl

end CompactHausdorff

/-! ## Part 2: `OnePointTodorcevicStrongS × OnePoint ℕ` under `𝔟 = ℵ₁` -/

namespace TodorcevicStrongSProdSeq

/-- The product `OnePointTodorcevicStrongS × OnePoint ℕ`, closing `Sep ∧ Sc ∧ hSep ∧ FU ∧ ¬T₅*`
under `𝔟 = ℵ₁`. -/
def Space : Type := OnePointTodorcevicStrongS × OnePoint ℕ

instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (OnePointTodorcevicStrongS × OnePoint ℕ))

theorem compactSpace : CompactSpace Space :=
  inferInstanceAs (CompactSpace (OnePointTodorcevicStrongS × OnePoint ℕ))

theorem t2Space (hb : CardinalCharacteristics.boundingNumber = aleph 1) : T2Space Space := by
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  exact inferInstanceAs (T2Space (OnePointTodorcevicStrongS × OnePoint ℕ))

theorem nonempty : Nonempty Space := ⟨(∞, ∞)⟩

theorem nontrivial : Nontrivial Space :=
  ⟨⟨(∞, ∞), (∞, ((0 : ℕ) : OnePoint ℕ)),
    fun h ↦ OnePoint.infty_ne_coe 0 (congrArg Prod.snd h)⟩⟩

theorem scatteredSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ScatteredSpace Space := by
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  have hScX : ScatteredSpace OnePointTodorcevicStrongS := by
    rw [scatteredSpace_iff_exists_isolated]
    intro S hSne
    by_cases hsub : (S ∩ range ((↑) : TodorcevicStrongSSpace → OnePointTodorcevicStrongS)).Nonempty
    · let T : Set TodorcevicStrongSSpace := ((↑) : _ → OnePointTodorcevicStrongS) ⁻¹' S
      have hTne : T.Nonempty := by
        rcases hsub with ⟨_, hS, x, rfl⟩; exact ⟨x, hS⟩
      obtain ⟨x₀, hx₀T, U, hU, hUsub⟩ :=
        scatteredSpace_iff_exists_isolated.1 TodorcevicStrongSSpace.scatteredSpace T hTne
      obtain ⟨W, hWU, hWo, hx₀W⟩ := mem_nhds_iff.1 hU
      refine ⟨(x₀ : OnePointTodorcevicStrongS), hx₀T,
        ((↑) : _ → OnePointTodorcevicStrongS) '' W,
        ((OnePoint.isOpen_iff_of_notMem
            (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
            (by simpa [preimage_image_eq _ OnePoint.coe_injective] using hWo)).mem_nhds
            ⟨x₀, hx₀W, rfl⟩, ?_⟩
      rintro _ ⟨⟨x, hxW, rfl⟩, hxS⟩
      exact congrArg ((↑) : _ → OnePointTodorcevicStrongS) (hUsub ⟨hWU hxW, hxS⟩)
    · have hSinf : S = {∞} := by
        ext z
        constructor
        · intro hz
          cases z with
          | none => rfl
          | some x => exact False.elim (hsub ⟨(x : OnePointTodorcevicStrongS), hz, x, rfl⟩)
        · rintro rfl
          obtain ⟨z, hz⟩ := hSne
          cases z with
          | none => exact hz
          | some x => exact False.elim (hsub ⟨(x : OnePointTodorcevicStrongS), hz, x, rfl⟩)
      subst hSinf
      exact ⟨∞, rfl, Set.univ, univ_mem, by simp⟩
  have hScN : ScatteredSpace (OnePoint ℕ) := by
    have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
    exact CompactHausdorff.compact_t2_countable_scattered
  exact CompactHausdorff.scatteredSpace_prod

theorem zeroDimensionalSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ZeroDimensionalSpace Space := by
  have := compactSpace
  have := t2Space hb
  have := scatteredSpace hb
  have : TotallyDisconnectedSpace Space := ScatteredSpace.totallyDisconnectedSpace
  have : TotallySeparatedSpace Space := inferInstance
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

theorem hereditarilySeparableSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    HereditarilySeparableSpace Space := by
  have := onePoint_todorcevicStrongS_hereditarilySeparable hb
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  exact CompactHausdorff.hereditarilySeparable_prod_countable

theorem separableSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    SeparableSpace Space := by
  have hhs := hereditarilySeparableSpace hb
  have : SeparableSpace (Set.univ : Set Space) := hhs.out Set.univ
  exact (Homeomorph.Set.univ Space).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ Space).continuous

/-- Helper: if `C ⊆ TodorcevicStrongSSpace` is coordinatewise bounded by `g : ℕ → ℕ`, then `C` is
countable. -/
private theorem countable_of_coord_bounded
    (hb : CardinalCharacteristics.boundingNumber = aleph 1)
    {C : Set TodorcevicStrongSSpace} {g : ℕ → ℕ}
    (hg : ∀ x ∈ C, ∀ k : ℕ, TodorcevicStrongS.chosenScale x k ≤ g k) :
    C.Countable := by
  let f := TodorcevicStrongS.chosenScale
  have hspec := TodorcevicStrongS.chosenScale_spec hb
  have hexβ : ∃ β : OmegaOne, ¬ (f β ≤ᶠ[atTop] g) := by
    by_contra hall
    push Not at hall
    exact hspec.2.2 ⟨g, fun h hh ↦ let ⟨β, hβ⟩ := hh; hβ ▸ hall β⟩
  obtain ⟨β, hβ⟩ := hexβ
  have hfreq : ∃ᶠ n in atTop, g n < f β n :=
    (Filter.not_eventually.1 hβ).mono fun n hn ↦ lt_of_not_ge hn
  have hsub : ∀ α : OmegaOne, α ∈ C → α ∈ Iic β := by
    intro α hα
    by_contra hgt
    have hβα : β < α := lt_of_not_ge (mem_Iic.not.1 hgt)
    have hinc : ∀ᶠ n in atTop, f β n < f α n := hspec.2.1 β α hβα
    obtain ⟨n, hgn, hβαn⟩ := (hfreq.and_eventually hinc).exists
    exact not_lt_of_ge (hg α hα n) (lt_trans hgn hβαn)
  exact (OmegaOne.countable_Iic β).mono hsub

/-- First-countable neighbourhood basis for `OnePoint ℕ` at `∞`. -/
private theorem hasBasis_nhds_infty_onePointNat :
    (𝓝 (∞ : OnePoint ℕ)).HasBasis (fun _ : ℕ ↦ True)
      (fun m ↦ (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < m})ᶜ) := by
  refine ⟨fun s ↦ ?_⟩
  constructor
  · intro hs
    obtain ⟨K, ⟨_, hKk⟩, hKs⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hs
    have hfin : K.Finite := isCompact_iff_finite.1 hKk
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine ⟨N + 1, trivial, ?_⟩
    rintro (_ | k) hk
    · exact hKs (Or.inr rfl)
    · apply hKs
      refine Or.inl ⟨k, fun hkK ↦ hk ⟨k, Nat.lt_succ_of_le (hN hkK), rfl⟩, rfl⟩
  · rintro ⟨m, _, hms⟩
    refine Filter.mem_of_superset ?_ hms
    exact (((Set.finite_lt_nat m).image _).isClosed.isOpen_compl).mem_nhds
      (by rintro ⟨k, _, hk⟩; exact OnePoint.coe_ne_infty k hk)

/-- `OnePoint ℕ` is first countable. -/
private theorem firstCountable_onePointNat : FirstCountableTopology (OnePoint ℕ) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | infty => exact hasBasis_nhds_infty_onePointNat.isCountablyGenerated
  | coe n =>
    have : 𝓝 ((n : ℕ) : OnePoint ℕ) = pure ((n : ℕ) : OnePoint ℕ) :=
      (isOpen_singleton_iff_nhds_eq_pure _).1
        ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
    rw [this]; infer_instance

/-- Under `𝔟 = ℵ₁`, `OnePointTodorcevicStrongS × OnePoint ℕ` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace Space := by
  classical
  let X := TodorcevicStrongSSpace
  let f := TodorcevicStrongS.chosenScale
  have : T2Space X := TodorcevicStrongSSpace.t2Space hb
  have : LocallyCompactSpace X := TodorcevicStrongSSpace.locallyCompactSpace hb
  have : FirstCountableTopology X := TodorcevicStrongSSpace.firstCountableTopology
  have hfcN : FirstCountableTopology (OnePoint ℕ) := firstCountable_onePointNat
  have hfuX : FrechetUrysohnSpace OnePointTodorcevicStrongS :=
    onePoint_todorcevicStrongS_frechetUrysohn hb
  refine ⟨fun A p hp ↦ ?_⟩
  rcases p with ⟨x, y⟩
  cases x with
  | some x₀ =>
    have hcgX : (𝓝 (x₀ : OnePoint X)).IsCountablyGenerated := by
      have : Filter.map ((↑) : X → OnePoint X) (𝓝 x₀) = 𝓝 (x₀ : OnePoint X) :=
        (OnePoint.isOpenEmbedding_coe.map_nhds_eq x₀)
      rw [← this]; infer_instance
    have hcg : (𝓝 ((x₀ : OnePoint X), y)).IsCountablyGenerated := by
      rw [nhds_prod_eq]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 ((x₀ : OnePoint X), y))
    have hpick : ∀ n : ℕ, ∃ a ∈ A, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haA⟩ := mem_closure_iff_nhds.1 hp (U n) (hU.mem n)
      exact ⟨a, haA, haU⟩
    choose a haA haU using hpick
    exact ⟨a, haA, hU.tendsto_right_iff.2 fun n _ ↦
      eventually_ge_atTop n |>.mono fun m hm ↦ hU.antitone hm (haU m)⟩
  | none =>
    cases y with
    | coe n =>
      -- `{coe n}` is open in `OnePoint ℕ`, so reduce to `OnePointTodorcevicStrongS`.
      let An : Set OnePointTodorcevicStrongS := {z | (z, ((n : ℕ) : OnePoint ℕ)) ∈ A}
      have hinf_cl : (∞ : OnePoint X) ∈ closure An := by
        rw [mem_closure_iff]
        intro U hUo hinfU
        have hVo : IsOpen ({((n : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
          (OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _)
        obtain ⟨⟨z, w⟩, ⟨hzU, hw⟩, hzwA⟩ :=
          mem_closure_iff.1 hp (U ×ˢ {((n : ℕ) : OnePoint ℕ)}) (hUo.prod hVo) ⟨hinfU, rfl⟩
        have hwn : w = ((n : ℕ) : OnePoint ℕ) := hw
        subst hwn
        exact ⟨z, hzU, hzwA⟩
      obtain ⟨s, hsAn, hstend⟩ := hfuX.closure_subset_seqClosure An hinf_cl
      exact ⟨fun k ↦ (s k, ((n : ℕ) : OnePoint ℕ)), hsAn, hstend.prodMk_nhds tendsto_const_nhds⟩
    | infty =>
      -- Main case: `(∞, ∞) ∈ closure A`.
      by_cases hinf_pt : ((∞ : OnePoint X), (∞ : OnePoint ℕ)) ∈ A
      · exact ⟨fun _ ↦ (∞, ∞), fun _ ↦ hinf_pt, tendsto_const_nhds⟩
      by_cases hslice_N : ∀ m : ℕ, ∃ k ≥ m, ((∞ : OnePoint X), ((k : ℕ) : OnePoint ℕ)) ∈ A
      · choose k hkm hkA using hslice_N
        refine ⟨fun m ↦ (∞, ((k m : ℕ) : OnePoint ℕ)), hkA,
          tendsto_const_nhds.prodMk_nhds ?_⟩
        refine hasBasis_nhds_infty_onePointNat.tendsto_right_iff.2 fun M _ ↦ ?_
        filter_upwards [eventually_ge_atTop M] with m hm
        rintro ⟨j, hjM, hjEq⟩
        have hjM' : j < M := hjM
        have : j = k m := OnePoint.coe_injective hjEq
        have hkm' := hkm m
        omega
      by_cases hslice_X : (∞ : OnePoint X) ∈ closure {z : OnePoint X | (z, (∞ : OnePoint ℕ)) ∈ A}
      · obtain ⟨s, hsA, hstend⟩ := hfuX.closure_subset_seqClosure _ hslice_X
        exact ⟨fun k ↦ (s k, ∞), hsA, hstend.prodMk_nhds tendsto_const_nhds⟩
      push Not at hslice_N
      obtain ⟨M₀, hM₀⟩ := hslice_N
      have hnot_cl : ({z : OnePoint X | (z, (∞ : OnePoint ℕ)) ∈ A})ᶜ ∈ 𝓝 (∞ : OnePoint X) :=
        mem_nhds_iff.2 ⟨(closure {z : OnePoint X | (z, (∞ : OnePoint ℕ)) ∈ A})ᶜ,
          compl_subset_compl.2 subset_closure, isClosed_closure.isOpen_compl, hslice_X⟩
      obtain ⟨K₀, ⟨hK₀c, hK₀k⟩, hK₀sub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hnot_cl
      -- For `m : ℕ`, define `B m := {a : X | ∃ j ≥ max m M₀, (↑a, ↑j) ∈ A}`.
      let B : ℕ → Set X := fun m ↦
        {a : X | ∃ j ≥ max m M₀, ((a : OnePoint X), ((j : ℕ) : OnePoint ℕ)) ∈ A}
      have hB_anti : Antitone B := fun m₁ m₂ hle a ⟨j, hj, ha⟩ ↦
        ⟨j, (max_le_max_right M₀ hle).trans hj, ha⟩
      have hB_not_compact : ∀ (m : ℕ) (K : Set X), IsClosed K → IsCompact K →
          ∃ a ∈ B m, a ∉ K := by
        intro m K hKc hKk
        have hU1 : ((↑) '' (K ∪ K₀)ᶜ ∪ {∞} : Set (OnePoint X)) ∈ 𝓝 ∞ :=
          OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc.union hK₀c, hKk.union hK₀k⟩
        have hU2 : (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < max m M₀})ᶜ ∈ 𝓝 ∞ :=
          hasBasis_nhds_infty_onePointNat.mem_of_mem trivial
        have hnhd : (((↑) '' (K ∪ K₀)ᶜ ∪ {∞}) ×ˢ
            (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < max m M₀})ᶜ : Set Space) ∈ 𝓝 (∞, ∞) :=
          prod_mem_nhds hU1 hU2
        obtain ⟨⟨z, w⟩, ⟨hz, hw⟩, hzwA⟩ := mem_closure_iff_nhds.1 hp _ hnhd
        rcases hz with ⟨a, haKK₀, rfl⟩ | rfl
        · cases w with
          | infty =>
            have haK₀ : a ∉ K₀ := fun h ↦ haKK₀ (Or.inr h)
            exact False.elim (hK₀sub (Or.inl ⟨a, haK₀, rfl⟩) hzwA)
          | coe j =>
            have hj : max m M₀ ≤ j := by
              by_contra hlt; push Not at hlt; exact hw ⟨j, hlt, rfl⟩
            exact ⟨a, ⟨j, hj, hzwA⟩, fun haK ↦ haKK₀ (Or.inl haK)⟩
        · cases w with
          | infty => exact False.elim (hinf_pt hzwA)
          | coe j =>
            have hj : max m M₀ ≤ j := by
              by_contra hlt; push Not at hlt; exact hw ⟨j, hlt, rfl⟩
            exact False.elim (hM₀ j ((le_max_right m M₀).trans hj) hzwA)
      -- Split on whether some coordinate `f · k` is unbounded on every tail `B m`.
      by_cases hunb : ∃ k : ℕ, ∀ m : ℕ, ∃ a ∈ B m, m ≤ f a k
      · obtain ⟨k, hk⟩ := hunb
        choose a haB ham using hk
        have hj_ex : ∀ m : ℕ, ∃ j ≥ max m M₀,
            ((a m : OnePoint X), ((j : ℕ) : OnePoint ℕ)) ∈ A := haB
        choose j hjm hjA using hj_ex
        refine ⟨fun m ↦ ((a m : OnePoint X), ((j m : ℕ) : OnePoint ℕ)), hjA, ?_⟩
        refine (OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_).prodMk_nhds ?_
        · have hcont : Continuous (fun z : X ↦ f z k) :=
            (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
          have hfin : ((fun z : X ↦ f z k) '' K).Finite :=
            (hK.2.image hcont).finite_of_discrete
          obtain ⟨M, hM⟩ := hfin.bddAbove
          filter_upwards [eventually_ge_atTop (M + 1)] with m hm
          refine Or.inl ⟨a m, fun haK ↦ ?_, rfl⟩
          have hle : f (a m) k ≤ M := hM ⟨a m, haK, rfl⟩
          have hge : m ≤ f (a m) k := ham m
          omega
        · refine hasBasis_nhds_infty_onePointNat.tendsto_right_iff.2 fun M _ ↦ ?_
          filter_upwards [eventually_ge_atTop M] with m hm
          rintro ⟨r, hrM, hrEq⟩
          have hrM' : r < M := hrM
          have : r = j m := OnePoint.coe_injective hrEq
          have h1 : m ≤ j m := (le_max_left m M₀).trans (hjm m)
          omega
      · push Not at hunb
        choose g hg using hunb
        let C : Set X := ⋂ m : ℕ, closure (B m)
        have hC_bd : ∀ z ∈ C, ∀ k : ℕ, f z k ≤ g k := by
          intro z hz k
          have hzcl : z ∈ closure (B (g k)) := mem_iInter.1 hz (g k)
          have hcont : Continuous (fun w : X ↦ f w k) :=
            (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
          have hclosed : IsClosed {w : X | f w k ≤ g k} :=
            (isClosed_discrete {r : ℕ | r ≤ g k}).preimage hcont
          exact closure_minimal (fun a ha ↦ (hg k a ha).le) hclosed hzcl
        have hC_cnt : C.Countable := countable_of_coord_bounded hb hC_bd
        have hbasis := (TodorcevicStrongS.compact_clopen_basis hb).2
        -- Cover `C` by an increasing sequence of compact open sets `K n`.
        have hK_ex : ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (∀ n, IsOpen (K n)) ∧
            Monotone K ∧ C ⊆ ⋃ n : ℕ, K n := by
          by_cases hCe : C = ∅
          · exact ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, fun _ ↦ isOpen_empty,
              fun _ _ _ ↦ Subset.rfl, by simp [hCe]⟩
          have hCne : C.Nonempty := Set.ne_empty_iff_nonempty.1 hCe
          have : Countable C := hC_cnt.to_subtype
          have : Nonempty C := hCne.to_subtype
          obtain ⟨e, he⟩ := exists_surjective_nat C
          let U : ℕ → Set X := fun k ↦ TodorcevicStrongS.Space.basic f f (e k).val 0
          refine ⟨fun n ↦ ⋃ k ≤ n, U k,
            fun n ↦ (finite_le_nat n).isCompact_biUnion fun k _ ↦ (hbasis (e k).val 0).2.1,
            fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (hbasis (e k).val 0).2.2.isOpen,
            fun n₁ n₂ hle z hz ↦ by
              obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.1 hz
              exact mem_iUnion₂.2 ⟨k, le_trans hk hle, hzk⟩,
            fun z hz ↦ ?_⟩
          obtain ⟨k, hk⟩ := he ⟨z, hz⟩
          have hval : (e k).val = z := congrArg Subtype.val hk
          exact mem_iUnion.2 ⟨k, mem_iUnion₂.2 ⟨k, le_rfl,
            hval ▸ TodorcevicStrongS.self_mem_basicSet f f (e k).val 0⟩⟩
        obtain ⟨K, hKk, hKo, hKmono, hCcov⟩ := hK_ex
        have hpick : ∀ n : ℕ, ∃ a ∈ B n, a ∉ K n := fun n ↦
          hB_not_compact n (K n) (hKk n).isClosed (hKk n)
        choose a haB haK using hpick
        have hj_ex : ∀ n : ℕ, ∃ j ≥ max n M₀,
            ((a n : OnePoint X), ((j : ℕ) : OnePoint ℕ)) ∈ A := haB
        choose j hjn hjA using hj_ex
        refine ⟨fun n ↦ ((a n : OnePoint X), ((j n : ℕ) : OnePoint ℕ)), hjA, ?_⟩
        refine (OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun L hL ↦ ?_).prodMk_nhds ?_
        · have hLC : IsCompact (L ∩ C) :=
            hL.2.inter_right (isClosed_iInter fun _ ↦ isClosed_closure)
          obtain ⟨F, hF⟩ := hLC.elim_finite_subcover K hKo (inter_subset_right.trans hCcov)
          let N : ℕ := F.sup id
          have hLCsub : L ∩ C ⊆ K N := fun z hz ↦ by
            obtain ⟨r, hrF, hzr⟩ := mem_iUnion₂.1 (hF hz)
            exact hKmono (Finset.le_sup (f := id) hrF) hzr
          -- `L \ K N` is compact and disjoint from `⋂ m, closure (B m)`, so disjoint from some
          -- `closure (B M)`.
          have hdiff_k : IsCompact (L \ K N) := hL.2.diff (hKo N)
          have hdiff_cov : L \ K N ⊆ ⋃ m : ℕ, (closure (B m))ᶜ := fun z ⟨hzL, hzK⟩ ↦ by
            by_contra hnot
            simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hnot
            exact hzK (hLCsub ⟨hzL, mem_iInter.2 hnot⟩)
          obtain ⟨G, hG⟩ := hdiff_k.elim_finite_subcover (fun m ↦ (closure (B m))ᶜ)
            (fun _ ↦ isClosed_closure.isOpen_compl) hdiff_cov
          let M : ℕ := G.sup id
          filter_upwards [eventually_ge_atTop (max N M)] with n hn
          refine Or.inl ⟨a n, fun haL ↦ ?_, rfl⟩
          have haKN : a n ∉ K N := fun h ↦ haK n (hKmono ((le_max_left N M).trans hn) h)
          obtain ⟨m, hmG, ham⟩ := mem_iUnion₂.1 (hG ⟨haL, haKN⟩)
          have hm_le : m ≤ n := (Finset.le_sup (f := id) hmG).trans ((le_max_right N M).trans hn)
          exact ham (subset_closure (hB_anti hm_le (haB n)))
        · refine hasBasis_nhds_infty_onePointNat.tendsto_right_iff.2 fun M _ ↦ ?_
          filter_upwards [eventually_ge_atTop M] with n hn
          rintro ⟨r, hrM, hrEq⟩
          have hrM' : r < M := hrM
          have : r = j n := OnePoint.coe_injective hrEq
          have h1 : n ≤ j n := (le_max_left n M₀).trans (hjn n)
          omega

theorem not_completelyNormalSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬CompletelyNormalSpace Space := by
  intro hcn
  have : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  have : LocallyCompactSpace TodorcevicStrongSSpace :=
    TodorcevicStrongSSpace.locallyCompactSpace hb
  have : CompletelyNormalSpace (OnePointTodorcevicStrongS × OnePoint ℕ) := hcn
  have hinf : ¬Finite (OnePoint ℕ) := by
    have : Infinite (OnePoint ℕ) :=
      Infinite.of_injective ((↑) : ℕ → OnePoint ℕ) OnePoint.coe_injective
    exact fun h ↦ @not_finite (OnePoint ℕ) this h
  have hpn : PerfectlyNormalSpace OnePointTodorcevicStrongS :=
    CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf
  have hfc : FirstCountableTopology OnePointTodorcevicStrongS := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨𝒲, h𝒲o, h𝒲cnt, h𝒲eq⟩ := hpn.closed_gdelta (isClosed_singleton (x := x))
    -- Compact Hausdorff with `G_δ` point is first countable at `x`.
    have hnt : ∀ W ∈ 𝒲, x ∈ W := fun W hW ↦ by
      have : x ∈ ⋂₀ 𝒲 := h𝒲eq ▸ rfl
      exact this W hW
    have hshr : ∀ W : 𝒲, ∃ V : Set OnePointTodorcevicStrongS,
        IsOpen V ∧ x ∈ V ∧ closure V ⊆ W.val := fun W ↦ by
      obtain ⟨K, hKnhd, hKc, hKW⟩ :=
        exists_mem_nhds_isClosed_subset ((h𝒲o W.val W.property).mem_nhds (hnt W.val W.property))
      obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.1 hKnhd
      exact ⟨V, hVo, hxV, (closure_minimal hVK hKc).trans hKW⟩
    choose V hVo hxV hVcl using hshr
    have : Countable 𝒲 := h𝒲cnt.to_subtype
    let ℬ : Set (Set OnePointTodorcevicStrongS) :=
      range fun F : Finset 𝒲 ↦ ⋂ W ∈ F, V W
    have hℬcnt : ℬ.Countable := countable_range _
    have hℬbasis : (𝓝 x).HasBasis (· ∈ ℬ) id := by
      refine ⟨fun s ↦ ?_⟩
      constructor
      · intro hs
        obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
        have hK : IsCompact Uᶜ := hUo.isClosed_compl.isCompact
        have hcov : Uᶜ ⊆ ⋃ W : 𝒲, (closure (V W))ᶜ := fun y hy ↦ by
          have hyx : y ≠ x := fun h ↦ hy (h ▸ hxU)
          have hnot : y ∉ ⋂₀ 𝒲 := by rw [← h𝒲eq]; exact hyx
          simp only [mem_sInter, not_forall] at hnot
          obtain ⟨W, hW, hyW⟩ := hnot
          exact mem_iUnion.2 ⟨⟨W, hW⟩, fun hcl ↦ hyW (hVcl ⟨W, hW⟩ hcl)⟩
        obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun W : 𝒲 ↦ (closure (V W))ᶜ)
          (fun _ ↦ isClosed_closure.isOpen_compl) hcov
        refine ⟨⋂ W ∈ F, V W, ⟨F, rfl⟩, fun y hy ↦ hUs ?_⟩
        by_contra hyU
        obtain ⟨W, hWF, hyW⟩ := mem_iUnion₂.1 (hF hyU)
        exact hyW (subset_closure (mem_iInter₂.1 hy W hWF))
      · rintro ⟨_, ⟨F, rfl⟩, hsub⟩
        exact Filter.mem_of_superset
          ((isOpen_biInter_finset fun W _ ↦ hVo W).mem_nhds
            (mem_iInter₂.2 fun W _ ↦ hxV W)) hsub
    exact (Filter.HasCountableBasis.mk hℬbasis hℬcnt).isCountablyGenerated
  exact onePoint_todorcevicStrongS_not_firstCountable hb hfc

theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 := by
  change #(OnePointTodorcevicStrongS × OnePoint ℕ) ≤ 𝔠
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  have h1 : #OnePointTodorcevicStrongS ≤ 𝔠 :=
    onePoint_todorcevicStrongS_cardinalityAtMostContinuum
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have h2 : #(OnePoint ℕ) ≤ 𝔠 := (Cardinal.mk_le_aleph0).trans Cardinal.aleph0_lt_continuum.le
  exact (mul_le_mul' h1 h2).trans (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem not_firstCountableTopology (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬FirstCountableTopology Space := fun hfc ↦ by
  have : FirstCountableTopology (OnePointTodorcevicStrongS × OnePoint ℕ) := hfc
  have hemb : IsEmbedding (fun x : OnePointTodorcevicStrongS ↦ (x, (∞ : OnePoint ℕ))) :=
    IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  exact onePoint_todorcevicStrongS_not_firstCountable hb hemb.isInducing.firstCountableTopology

theorem weightAtMostContinuum (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    WeightAtMostContinuum Space := by
  have := compactSpace
  have := t2Space hb
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

end TodorcevicStrongSProdSeq

end TopologyByExample

end

end _Consolidated_002
