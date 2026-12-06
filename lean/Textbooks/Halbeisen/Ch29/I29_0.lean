/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.0: BK-matrices and the cardinal 𝔩

The item states that a Banach–Kuratowski matrix exists exactly when the cardinal `𝔩` equals `ω₁`. The
matrix is `IsBKMatrix`, a family of subsets of `[0,1]` indexed by pairs of naturals, and `𝔩` is
`lCardinal`, the least value of `λ(F)` over families of functions in the Baire space of size `𝔠`. The
statement is a single equivalence, with `ω₁` written as `Cardinal.aleph 1`. The proof has two directions.
From a matrix, the family of functions whose sections are nonempty has size `𝔠`, and every initial
segment of it is countable, so `𝔩 ≤ ω₁`; the reverse inequality is the general lower bound on `𝔩`.
From `𝔩 = ω₁`, a family of size `𝔠` with `λ(F) = ω₁` is indexed by the reals of `[0,1]`, and the
coordinates of the indexing give the matrix.

No claim of the item is deferred. The item needs no Cited or Related Result proposition beyond the
glossary.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The family of functions `f : ω → ω` whose sections `⋂ i, A i (f i)` are nonempty. -/
private def bkFamily (A : ℕ → ℕ → Set ℝ) : Set (ℕ → ℕ) :=
  {f | (⋂ i, A i (f i)).Nonempty}

/-- A set of functions is countable exactly when its cardinality is below `ω₁`. -/
private lemma countable_iff_card_lt_aleph_one (s : Set (ℕ → ℕ)) :
    s.Countable ↔ Cardinal.mk ↥s < Cardinal.aleph 1 :=
  Set.countable_coe_iff.symm.trans (Cardinal.mk_le_aleph0_iff.symm.trans Cardinal.lt_aleph_one_iff.symm)

/-- If every initial segment `{f ∈ F | f ≤ g}` is countable, then `λ(F) ≤ ω₁`. -/
private lemma lambdaF_le_aleph_one_of {F : Set (ℕ → ℕ)}
    (h : ∀ g : ℕ → ℕ, ({f ∈ F | f ≤ g} : Set (ℕ → ℕ)).Countable) :
    lambdaF F ≤ Cardinal.aleph 1 := by
  have hmem : Cardinal.aleph 1 ∈ lambdaSet F := fun g => (countable_iff_card_lt_aleph_one _).1 (h g)
  exact csInf_le' hmem

/-- For a Banach–Kuratowski matrix, every initial segment of `bkFamily A` is countable: a member `f` is
sent to a point of its section, and the points are distinct because the columns are disjoint. -/
private lemma below_countable {A : ℕ → ℕ → Set ℝ} (hA : IsBKMatrix A) (g : ℕ → ℕ) :
    ({f ∈ bkFamily A | f ≤ g} : Set (ℕ → ℕ)).Countable := by
  obtain ⟨-, -, hdisj, hcount⟩ := hA
  have hw : ∀ f : ↥(bkFamily A), ∃ x, x ∈ ⋂ i, A i (f.1 i) := fun f => f.2
  choose xf hxf using hw
  have hC := hcount g
  have hmap : ∀ p : ↥({f ∈ bkFamily A | f ≤ g} : Set (ℕ → ℕ)),
      xf ⟨p.1, p.2.1⟩ ∈ ⋂ i, ⋃ j ∈ Iic (g i), A i j := fun p =>
    mem_iInter.2 fun i => mem_iUnion₂.2 ⟨p.1 i, mem_Iic.2 (Pi.le_def.1 p.2.2 i),
      mem_iInter.1 (hxf ⟨p.1, p.2.1⟩) i⟩
  let φ : ↥({f ∈ bkFamily A | f ≤ g} : Set (ℕ → ℕ)) → ↥(⋂ i, ⋃ j ∈ Iic (g i), A i j) :=
    fun p => ⟨xf ⟨p.1, p.2.1⟩, hmap p⟩
  have hinj : Function.Injective φ := by
    intro p q hpq
    have hxeq : xf ⟨p.1, p.2.1⟩ = xf ⟨q.1, q.2.1⟩ := congrArg Subtype.val hpq
    apply Subtype.ext
    funext i
    by_contra hne
    have hp : xf ⟨p.1, p.2.1⟩ ∈ A i (p.1 i) := mem_iInter.1 (hxf ⟨p.1, p.2.1⟩) i
    have hq : xf ⟨p.1, p.2.1⟩ ∈ A i (q.1 i) := by
      rw [hxeq]
      exact mem_iInter.1 (hxf ⟨q.1, q.2.1⟩) i
    exact Set.disjoint_left.1 (hdisj i _ _ hne) hp hq
  have : Countable ↥(⋂ i, ⋃ j ∈ Iic (g i), A i j) := Set.countable_coe_iff.2 hC
  exact Set.countable_coe_iff.1 hinj.countable

/-- For a Banach–Kuratowski matrix, the family `bkFamily A` has cardinality `𝔠`. It has at most `𝔠`
members, and the sections cover `[0,1]`: if it had fewer than `𝔠` members, the cover by countable sets
would be too small. -/
private lemma bkFamily_card {A : ℕ → ℕ → Set ℝ} (hA : IsBKMatrix A) :
    Cardinal.mk ↥(bkFamily A) = Cardinal.continuum := by
  obtain ⟨-, hcov, -, hcount⟩ := hA
  apply le_antisymm
  · calc Cardinal.mk ↥(bkFamily A) ≤ Cardinal.mk (ℕ → ℕ) := Cardinal.mk_set_le _
      _ = Cardinal.continuum := mk_baire_space
  · by_contra hlt
    have hlt' : Cardinal.mk ↥(bkFamily A) < Cardinal.continuum := not_le.1 hlt
    have hK : ∀ i, ∀ x ∈ Icc (0 : ℝ) 1, ∃ k, x ∈ A i k := fun i x hx => by
      have hx' : x ∈ ⋃ k, A i k := by
        rw [hcov i]
        exact hx
      exact mem_iUnion.1 hx'
    choose! K hK using hK
    have hcov' : Icc (0 : ℝ) 1 ⊆ ⋃ f : ↥(bkFamily A), ⋂ i, A i (f.1 i) := fun x hx =>
      mem_iUnion.2 ⟨⟨fun i => K i x, ⟨x, mem_iInter.2 fun i => hK i x hx⟩⟩,
        mem_iInter.2 fun i => hK i x hx⟩
    have hpc : ∀ f : ↥(bkFamily A), (⋂ i, A i (f.1 i)).Countable := fun f =>
      (hcount f.1).mono fun x hx =>
        mem_iInter.2 fun i => mem_iUnion₂.2 ⟨f.1 i, mem_Iic.2 le_rfl, mem_iInter.1 hx i⟩
    have hS : Cardinal.mk ↥(Icc (0 : ℝ) 1) ≤ Cardinal.mk ↥(⋃ f : ↥(bkFamily A), ⋂ i, A i (f.1 i)) :=
      Cardinal.mk_le_mk_of_subset hcov'
    have hU : Cardinal.mk ↥(⋃ f : ↥(bkFamily A), ⋂ i, A i (f.1 i)) ≤
        Cardinal.mk ↥(bkFamily A) * Cardinal.aleph0 := by
      refine (Cardinal.mk_iUnion_le _).trans ?_
      gcongr
      exact ciSup_le' fun f => Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 (hpc f))
    have hlt2 : Cardinal.mk ↥(bkFamily A) * Cardinal.aleph0 < Cardinal.continuum :=
      Cardinal.mul_lt_of_lt Cardinal.aleph0_lt_continuum.le hlt' Cardinal.aleph0_lt_continuum
    have hIcc : Cardinal.mk ↥(Icc (0 : ℝ) 1) = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
    rw [hIcc] at hS
    exact lt_irrefl _ (hS.trans_lt (hU.trans_lt hlt2))

/-- Halbeisen 29.0. A Banach–Kuratowski matrix exists if and only if `𝔩 = ω₁`. -/
theorem exists_bkMatrix_iff_lCardinal_eq_aleph_one :
    (∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A) ↔ lCardinal = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨A, hA⟩
    refine le_antisymm ?_ aleph_one_le_lCardinal
    exact (lCardinal_le_lambdaF (bkFamily_card hA)).trans (lambdaF_le_aleph_one_of (below_countable hA))
  · intro hl
    obtain ⟨F, hF, hlam⟩ := exists_lambdaF_eq_lCardinal
    rw [hl] at hlam
    have hmem : Cardinal.aleph 1 ∈ lambdaSet F := by
      rw [← hlam]
      exact csInf_mem (lambdaSet_nonempty F)
    have hcard : ∀ g : ℕ → ℕ, ({f ∈ F | f ≤ g} : Set (ℕ → ℕ)).Countable := fun g =>
      (countable_iff_card_lt_aleph_one _).2 (hmem g)
    have hc : Cardinal.mk ↥(Icc (0 : ℝ) 1) = Cardinal.mk ↥F := by
      rw [Cardinal.mk_Icc_real zero_lt_one, hF]
    obtain ⟨e⟩ := Cardinal.eq.1 hc
    refine ⟨fun i k => {x | ∃ h : x ∈ Icc (0 : ℝ) 1, ((e ⟨x, h⟩ : ↥F) : ℕ → ℕ) i = k}, ?_, ?_, ?_, ?_⟩
    · intro i k x hx
      obtain ⟨h, -⟩ := hx
      exact h
    · intro i
      refine Set.ext fun x => ⟨fun hx => ?_, fun hx => ?_⟩
      · obtain ⟨k, h, -⟩ := mem_iUnion.1 hx
        exact h
      · exact mem_iUnion.2 ⟨((e ⟨x, hx⟩ : ↥F) : ℕ → ℕ) i, hx, rfl⟩
    · intro i k k' hkk'
      refine Set.disjoint_left.2 fun x hx hx' => ?_
      obtain ⟨h, hk⟩ := hx
      obtain ⟨h', hk'⟩ := hx'
      exact hkk' (hk.symm.trans hk')
    · intro f
      let Y : Set (Icc (0 : ℝ) 1) := {y | ((e y : ↥F) : ℕ → ℕ) ≤ f}
      let ψ : ↥Y → ↥({h ∈ F | h ≤ f} : Set (ℕ → ℕ)) := fun y =>
        ⟨(e y.1 : ↥F).1, (e y.1).2, y.2⟩
      have hinj : Function.Injective ψ := by
        intro y z hyz
        have h1 : ((e y.1 : ↥F) : ℕ → ℕ) = ((e z.1 : ↥F) : ℕ → ℕ) :=
          congrArg (fun w : ↥({h ∈ F | h ≤ f} : Set (ℕ → ℕ)) => w.1) hyz
        exact Subtype.ext (e.injective (Subtype.ext h1))
      have : Countable ↥({h ∈ F | h ≤ f} : Set (ℕ → ℕ)) := Set.countable_coe_iff.2 (hcard f)
      have hYc : Countable ↥Y := hinj.countable
      have hYs : Y.Countable := Set.countable_coe_iff.1 hYc
      refine (hYs.image Subtype.val).mono ?_
      intro x hx
      have hxI : x ∈ Icc (0 : ℝ) 1 := by
        obtain ⟨j, -, h, -⟩ := mem_iUnion₂.1 (mem_iInter.1 hx 0)
        exact h
      refine ⟨⟨x, hxI⟩, ?_, rfl⟩
      show ((e ⟨x, hxI⟩ : ↥F) : ℕ → ℕ) ≤ f
      refine Pi.le_def.2 fun i => ?_
      obtain ⟨j, hj, h', heq⟩ := mem_iUnion₂.1 (mem_iInter.1 hx i)
      exact (show ((e ⟨x, hxI⟩ : ↥F) : ℕ → ℕ) i = j from heq).trans_le (mem_Iic.1 hj)

end Halbeisen
