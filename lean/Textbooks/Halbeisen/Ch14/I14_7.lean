/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14
import Halbeisen.Ch09.I9_5

/-!
# Halbeisen 14.7: consequences of MA(σ-centred) for powers of the continuum

The item assumes MA(σ-centred), the instance of MA(PP) for the property of being σ-centred. Under that
assumption it claims two things: for every infinite cardinal κ below the continuum, the power 2^κ equals
the continuum; and, as a consequence, the continuum is a regular cardinal. The two claims are stated as
separate theorems, each under the same hypothesis. Cardinals are those of universe `0`, and "infinite"
means at least `ℵ₀`.

The proof of the first claim takes a mad family of size `𝔠` and passes to a subfamily `A` of size `κ`.
For each subfamily `B ⊆ A` a single set of naturals is found that meets the members of `B` in infinite
sets and the members of `A \ B` in finite sets. This is done by one forcing poset of finite
approximations, which is σ-centred and is forced to meet fewer than `𝔠` dense sets. Distinct subfamilies
give distinct sets, so `2^κ ≤ 𝔠`, and `𝔠 ≤ 2^κ` holds for every infinite `κ`. The second claim assumes
that the cofinality of `𝔠` is below `𝔠`; König's theorem then gives `𝔠 < 𝔠^κ`, while the first claim
gives `𝔠^κ = 𝔠`.

The helper declarations of the proof are private to this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A finite approximation to a coding set. It records a finite set `s` of naturals already put into
the code, a finite list `G` of members of the family `A` that the approximation promises to avoid, once
they are outside `B`, and the proof that the promised sets lie in `A`. -/
private structure CodeCond (A B : Set (Set ℕ)) where
  s : Finset ℕ
  G : Finset (Set ℕ)
  hG : ∀ z ∈ G, z ∈ A

/-- The order on approximations: `p ≤ q` says that `q` extends `p`. New naturals added by `q` avoid every
promised set of `p` that lies outside `B`. -/
private instance codeCondPreorder (A B : Set (Set ℕ)) : Preorder (CodeCond A B) where
  le p q := p.s ⊆ q.s ∧ p.G ⊆ q.G ∧ ∀ m ∈ q.s, m ∉ p.s → ∀ z ∈ p.G, z ∉ B → m ∉ z
  le_refl p := ⟨subset_rfl, subset_rfl, fun _ hm hmp => (hmp hm).elim⟩
  le_trans p q r h1 h2 :=
    ⟨h1.1.trans h2.1, h1.2.1.trans h2.2.1, fun m hm hmp z hz hzB hmz => by
      by_cases hmq : m ∈ q.s
      · exact h1.2.2 m hmq hmp z hz hzB hmz
      · exact h2.2.2 m hm hmq z (h1.2.1 hz) hzB hmz⟩

private instance codeCondNonempty (A B : Set (Set ℕ)) : Nonempty (CodeCond A B) :=
  ⟨⟨∅, ∅, fun z hz => by simp at hz⟩⟩

/-- The dense set of approximations that promise to avoid `x` (for `x` outside `B`). -/
private def codeDG (A B : Set (Set ℕ)) (x : Set ℕ) : Set (CodeCond A B) :=
  {p | x ∈ p.G}

/-- The dense set of approximations that put into the code an element of `x` above `n` (for `x` in `B`). -/
private def codeDS (A B : Set (Set ℕ)) (x : Set ℕ) (n : ℕ) : Set (CodeCond A B) :=
  {p | ∃ m ∈ p.s, m ∈ x ∧ n ≤ m}

private lemma codeDG_upper {A B : Set (Set ℕ)} (x : Set ℕ) : IsUpperSet (codeDG A B x) := by
  intro p q hpq hp
  have hp' : x ∈ p.G := hp
  show x ∈ q.G
  exact hpq.2.1 hp'

private lemma codeDG_cofinal {A B : Set (Set ℕ)} {x : Set ℕ} (hxA : x ∈ A) :
    IsCofinal (codeDG A B x) := by
  classical
  intro p
  by_cases hx : x ∈ p.G
  · exact ⟨p, hx, le_refl p⟩
  · let q : CodeCond A B :=
      ⟨p.s, insert x p.G, fun z hz => (Finset.mem_insert.mp hz).elim (fun h => by rw [h]; exact hxA)
        (p.hG z)⟩
    refine ⟨q, ?_, ?_⟩
    · show x ∈ insert x p.G
      exact Finset.mem_insert_self _ _
    · exact ⟨subset_rfl, Finset.subset_insert _ _, fun m hm hmp => (hmp hm).elim⟩

private lemma codeDS_upper {A B : Set (Set ℕ)} (x : Set ℕ) (n : ℕ) : IsUpperSet (codeDS A B x n) := by
  intro p q hpq hp
  obtain ⟨m, hm, hmx, hnm⟩ := hp
  exact ⟨m, hpq.1 hm, hmx, hnm⟩

private lemma codeDS_cofinal {A B : Set (Set ℕ)} {x : Set ℕ} (hxinf : x.Infinite)
    (hAd : ∀ z ∈ A, z ∉ B → (x ∩ z).Finite) (n : ℕ) : IsCofinal (codeDS A B x n) := by
  classical
  intro p
  have hfin : ({k | ∃ z ∈ p.G, z ∉ B ∧ k ∈ x ∧ k ∈ z} : Set ℕ).Finite := by
    have hidx : ({z | z ∈ p.G ∧ z ∉ B} : Set (Set ℕ)).Finite :=
      (p.G.finite_toSet).subset (fun z hz => Finset.mem_coe.mpr hz.1)
    refine ((hidx.biUnion (t := fun z => x ∩ z)
      (fun z hz => hAd z (p.hG z hz.1) hz.2))).subset ?_
    intro k hk
    obtain ⟨z, hz, hzB, hkx, hkz⟩ := hk
    exact Set.mem_iUnion₂.mpr ⟨z, ⟨hz, hzB⟩, ⟨hkx, hkz⟩⟩
  obtain ⟨m, ⟨hmx, hmK⟩, hnm⟩ := (hxinf.sdiff hfin).exists_gt n
  let q : CodeCond A B := ⟨insert m p.s, p.G, p.hG⟩
  refine ⟨q, ?_, ?_⟩
  · show ∃ k ∈ insert m p.s, k ∈ x ∧ n ≤ k
    exact ⟨m, Finset.mem_insert_self m p.s, hmx, hnm.le⟩
  · refine ⟨Finset.subset_insert _ _, subset_rfl, fun k hk hkp z hz hzB hkz => ?_⟩
    rcases Finset.mem_insert.mp hk with h | h
    · subst h
      exact hmK ⟨z, hz, hzB, hmx, hkz⟩
    · exact (hkp h).elim

/-- Almost disjointness of a family is used through this coding lemma. Let `A` be a family of infinite
sets of naturals, pairwise almost disjoint, of cardinality below `𝔠`, and let `B ⊆ A`. Under MA(σ-centred)
some `c ⊆ ω` meets each member of `B` in an infinite set and each member of `A \ B` in a finite set. -/
private theorem code_exists (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    {A B : Set (Set ℕ)} (hAinf : ∀ x ∈ A, x.Infinite)
    (hAd : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → (x ∩ y).Finite)
    (hcard : Cardinal.mk A < Cardinal.continuum.{0}) :
    ∃ c : Set ℕ, ∀ x ∈ A, (c ∩ x).Infinite ↔ x ∈ B := by
  classical
  -- The σ-centred property of the poset of approximations.
  have hσ : IsSigmaCentred (CodeCond A B) := by
    refine ⟨Set.range (fun s : Finset ℕ => {p : CodeCond A B | p.s = s}), Set.countable_range _, ?_, ?_⟩
    · rintro _ ⟨s, rfl⟩
      unfold IsCentred
      intro F hF
      refine ⟨⟨s, F.biUnion (fun p => p.G), fun z hz => ?_⟩, fun q hq => ?_⟩
      · obtain ⟨p, _, hzp⟩ := Finset.mem_biUnion.mp hz
        exact p.hG z hzp
      · have hqs : q.s = s := hF (Finset.mem_coe.mpr hq)
        refine ⟨hqs.subset, ?_, ?_⟩
        · intro z hz
          exact Finset.mem_biUnion.mpr ⟨q, hq, hz⟩
        · intro m hm hmq
          rw [hqs] at hmq
          exact (hmq hm).elim
    · exact Set.eq_univ_of_forall fun p => Set.mem_sUnion.mpr ⟨{q : CodeCond A B | q.s = p.s}, ⟨p.s, rfl⟩, rfl⟩
  -- The family of dense sets. Each set `x ∈ A` contributes one set per `n`, and there are fewer than `𝔠`.
  let f : A × ℕ → Set (CodeCond A B) := fun xn =>
    if (xn.1 : Set ℕ) ∈ B then codeDS A B xn.1 xn.2 else codeDG A B xn.1
  let D : Set (Set (CodeCond A B)) := Set.range f
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro d ⟨⟨⟨x, hxA⟩, n⟩, rfl⟩
    by_cases hxB : x ∈ B
    · have hfx : f (⟨x, hxA⟩, n) = codeDS A B x n := by simp [f, hxB]
      rw [hfx]
      refine ⟨codeDS_upper x n, codeDS_cofinal (hAinf x hxA) ?_ n⟩
      intro z hz hzB
      exact hAd x hxA z hz (fun h => hzB (h ▸ hxB))
    · have hfx : f (⟨x, hxA⟩, n) = codeDG A B x := by simp [f, hxB]
      rw [hfx]
      exact ⟨codeDG_upper x, codeDG_cofinal hxA⟩
  have hDlt : Cardinal.mk D < Cardinal.continuum.{0} := by
    have h1 : Cardinal.mk D ≤ Cardinal.mk (A × ℕ) := Cardinal.mk_range_le
    have h2 : Cardinal.mk (A × ℕ) < Cardinal.continuum.{0} := by
      rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
      exact Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum hcard Cardinal.aleph0_lt_continuum
    exact lt_of_le_of_lt h1 h2
  obtain ⟨G, hGen⟩ := hMA (CodeCond A B) hσ D hD hDlt
  have hdir : DirectedOn (· ≤ ·) G := hGen.1.2.1
  -- The code.
  refine ⟨{k | ∃ p ∈ G, k ∈ p.s}, fun x hxA => ⟨?_, ?_⟩⟩
  · intro hinf
    by_contra hxB
    have hmem : codeDG A B x ∈ D := ⟨(⟨x, hxA⟩, 0), by simp [f, hxB]⟩
    obtain ⟨p, hpG, hxp⟩ := hGen.2 _ hmem
    have hxp' : x ∈ p.G := hxp
    have hsub : ({k | ∃ r ∈ G, k ∈ r.s} ∩ x) ⊆ (p.s : Set ℕ) := by
      rintro k ⟨⟨r, hrG, hkr⟩, hkx⟩
      obtain ⟨t, htG, hrt, hpt⟩ := hdir r hrG p hpG
      by_contra hkp
      exact hpt.2.2 k (hrt.1 hkr) hkp x hxp' hxB hkx
    exact hinf ((Finset.finite_toSet _).subset hsub)
  · intro hxB
    apply Set.infinite_of_forall_exists_gt
    intro a
    have hmem : codeDS A B x (a + 1) ∈ D := ⟨(⟨x, hxA⟩, a + 1), by simp [f, hxB]⟩
    obtain ⟨p, hpG, hpd⟩ := hGen.2 _ hmem
    obtain ⟨m, hm, hmx, hma⟩ := hpd
    exact ⟨m, ⟨⟨p, hpG, hm⟩, hmx⟩, by omega⟩

/-- Halbeisen 14.7. Assuming MA(σ-centred), every infinite cardinal `κ` below the continuum satisfies
`2^κ = 𝔠`. -/
theorem two_pow_eq_continuum_of_maSigmaCentred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ) (hlt : κ < Cardinal.continuum.{0}) :
    (2 : Cardinal.{0}) ^ κ = Cardinal.continuum.{0} := by
  classical
  obtain ⟨A, hMAD, hAcard⟩ := exists_mad_family_card_continuum
  have hκA : κ ≤ Cardinal.mk A := by
    rw [hAcard]
    exact hlt.le
  obtain ⟨A', hA'sub, hA'card⟩ := Cardinal.le_mk_iff_exists_subset.mp hκA
  have hA'ad : ∀ x ∈ A', ∀ y ∈ A', x ≠ y → (x ∩ y).Finite :=
    fun x hx y hy hxy => hMAD.2.1.2 x (hA'sub hx) y (hA'sub hy) hxy
  have hA'inf : ∀ x ∈ A', x.Infinite :=
    fun x hx => (hMAD.2.1.1 (hA'sub hx)).2.1
  have hA'lt : Cardinal.mk A' < Cardinal.continuum.{0} := by
    rw [hA'card]
    exact hlt
  have hcode : ∀ B' : Set ↥A', ∃ c : Set ℕ, ∀ x ∈ A', (c ∩ x).Infinite ↔ x ∈ Subtype.val '' B' :=
    fun B' => code_exists hMA hA'inf hA'ad hA'lt
  choose g hg using hcode
  have hinj : Function.Injective g := by
    intro B1 B2 hEq
    have mem_iff : ∀ (S : Set ↥A') (y : ↥A'), y ∈ S ↔ y.1 ∈ Subtype.val '' S := by
      intro S y
      refine ⟨fun h => ⟨y, h, rfl⟩, ?_⟩
      rintro ⟨z, hz, hzy⟩
      rw [Subtype.ext hzy] at hz
      exact hz
    have key : ∀ y : ↥A', y ∈ B1 ↔ y ∈ B2 := by
      intro y
      have h1 := hg B1 y.1 y.2
      have h2 := hg B2 y.1 y.2
      rw [hEq] at h1
      rw [mem_iff B1 y, mem_iff B2 y]
      exact h1.symm.trans h2
    exact Set.ext key
  have hup : Cardinal.mk (Set ↥A') ≤ Cardinal.mk (Set ℕ) := Cardinal.mk_le_of_injective hinj
  have hup' : (2 : Cardinal.{0}) ^ κ ≤ Cardinal.continuum.{0} := by
    rw [← Cardinal.mk_set_nat, ← hA'card, ← Cardinal.mk_set]
    exact hup
  have hlow : Cardinal.continuum.{0} ≤ (2 : Cardinal.{0}) ^ κ := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero hκ
  exact le_antisymm hup' hlow

/-- Halbeisen 14.7 (consequence). Assuming MA(σ-centred), the continuum is a regular cardinal. -/
theorem continuum_isRegular_of_maSigmaCentred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    IsRegularCardinal Cardinal.continuum.{0} := by
  have hω : Cardinal.aleph0 ≤ Cardinal.continuum.{0} := Cardinal.aleph0_le_continuum
  refine ⟨hω, le_antisymm (Ordinal.cof_ord_le _) ?_⟩
  by_contra hcon
  have hlt' : Ordinal.cof Cardinal.continuum.{0}.ord < Cardinal.continuum.{0} := lt_of_not_ge hcon
  have hκω : Cardinal.aleph0 ≤ Ordinal.cof Cardinal.continuum.{0}.ord :=
    Ordinal.aleph0_le_cof_iff.mpr (Ordinal.one_lt_cof_iff.mpr (Cardinal.isSuccLimit_ord hω))
  have h2 := two_pow_eq_continuum_of_maSigmaCentred hMA (Ordinal.cof Cardinal.continuum.{0}.ord) hκω hlt'
  have h3 := Cardinal.lt_power_cof_ord hω
  have h4 : (Cardinal.continuum.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord) = Cardinal.continuum.{0} := by
    calc (Cardinal.continuum.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord)
        = ((2 : Cardinal.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord)) ^
            (Ordinal.cof Cardinal.continuum.{0}.ord) := by rw [h2]
      _ = (2 : Cardinal.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord *
            Ordinal.cof Cardinal.continuum.{0}.ord) := Cardinal.power_mul.symm
      _ = (2 : Cardinal.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord) := by
            rw [Cardinal.mul_eq_self hκω]
      _ = Cardinal.continuum.{0} := h2
  rw [h4] at h3
  exact lt_irrefl _ h3

end Halbeisen
