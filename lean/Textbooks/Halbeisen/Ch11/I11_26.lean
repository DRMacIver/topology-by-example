/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch11.I11_10
import Halbeisen.Ch11.I11_11
import Halbeisen.Ch11.I11_13
import Halbeisen.Ch11.I11_21
import Halbeisen.Ch11.S_ultrafilter_is_free

/-!
# Halbeisen 11.26: a Q-point that is not a P-point from countably many Ramsey ultrafilters

The item says that a family of Ramsey ultrafilters on `ω`, of countably infinite size and with no two members
isomorphic, forces the existence of a Q-point that fails to be a P-point. The family is a set `R` of
ultrafilters on `ω`. Pairwise non-isomorphism means that distinct members of `R` are not related by `IsomorphicUltrafilters` (`≡_RK`).
The conclusion asks for an ultrafilter that is a Q-point (`IsQPointUltrafilter`) and not a P-point
(`IsPPointUltrafilter`).

"Countably many" here means countably infinite: the family is taken with `R.Countable` and `R.Infinite`. This is
a degenerate-case hypothesis. The book's proof indexes the family by `ω`, and the consistency remark preceding the
item is about an infinite supply of such ultrafilters. For the empty family the
literal reading would give, with no hypothesis at all, a Q-point that is not a P-point; that cannot be proved
(it fails in some models of set theory), so the finite case is excluded. No Mathlib
counterpart is used.

The proof follows the book's construction: enumerate the family as `V₀, V₁, …`, take a free ultrafilter `U`,
and form the `U`-sum of the `Vₙ` on `ω × ω`, transported to `ω` by Cantor's pairing. The rows witness that
the sum is not a P-point. For the Q-point property, a finite-to-one map is first made injective on a
member of each `Vₙ`; non-isomorphism (Fact 11.21, through an involution matching collisions of two rows) separates
any two rows on large sets. Where the book then runs the Ramsey game row by row, this proof uses instead that each
`Vₙ` is a P-point: a pseudo-intersection of the countably many separating sets leaves only finitely many
collisions between any two rows, and removing those collisions from the later row of each pair finishes the
construction.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Matching partner of a point: for disjoint `A`, `B` and maps `p`, `q`, a point of `A` is sent to a point of
`B` with the same value, and conversely; every other point is fixed. -/
private noncomputable def partner (A B : Set ℕ) (p q : ℕ → ℕ) (c : ℕ) : ℕ := by
  classical
  exact if h : ∃ b, (c ∈ A ∧ b ∈ B ∧ p c = q b) ∨ (c ∈ B ∧ b ∈ A ∧ q c = p b) then h.choose else c

private theorem partner_spec {A B : Set ℕ} {p q : ℕ → ℕ} (hAB : Disjoint A B)
    (hp : InjOn p A) (hq : InjOn q B) {a b : ℕ} (ha : a ∈ A) (hb : b ∈ B) (h : p a = q b) :
    partner A B p q a = b ∧ partner A B p q b = a := by
  classical
  constructor
  · have hex : ∃ b', (a ∈ A ∧ b' ∈ B ∧ p a = q b') ∨ (a ∈ B ∧ b' ∈ A ∧ q a = p b') :=
      ⟨b, Or.inl ⟨ha, hb, h⟩⟩
    simp only [partner, dite_eq_left hex]
    rcases hex.choose_spec with ⟨-, h2, h3⟩ | ⟨h1, -, -⟩
    · exact hq h2 hb (h3.symm.trans h)
    · exact absurd h1 (Set.disjoint_left.mp hAB ha)
  · have hex : ∃ a', (b ∈ A ∧ a' ∈ B ∧ p b = q a') ∨ (b ∈ B ∧ a' ∈ A ∧ q b = p a') :=
      ⟨a, Or.inr ⟨hb, ha, h.symm⟩⟩
    simp only [partner, dite_eq_left hex]
    rcases hex.choose_spec with ⟨h1, -, -⟩ | ⟨-, h2, h3⟩
    · exact absurd hb (Set.disjoint_left.mp hAB h1)
    · exact hp h2 ha (h3.symm.trans h.symm)

private theorem partner_involutive {A B : Set ℕ} {p q : ℕ → ℕ} (hAB : Disjoint A B)
    (hp : InjOn p A) (hq : InjOn q B) : Function.Involutive (partner A B p q) := by
  classical
  intro c
  by_cases hex : ∃ b, (c ∈ A ∧ b ∈ B ∧ p c = q b) ∨ (c ∈ B ∧ b ∈ A ∧ q c = p b)
  · rcases hex.choose_spec with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
    · have hc : partner A B p q c = hex.choose := by simp only [partner, dite_eq_left hex]
      rw [hc]
      exact (partner_spec hAB hp hq h1 h2 h3).2
    · have hc : partner A B p q c = hex.choose := by simp only [partner, dite_eq_left hex]
      rw [hc]
      exact (partner_spec hAB hp hq h2 h1 h3.symm).1
  · have hc : partner A B p q c = c := by simp only [partner, dite_eq_right hex]
    rw [hc, hc]

/-- Two non-isomorphic, distinct ultrafilters, with maps injective on members of each, can be separated: there
are members on which the two maps take no common value. -/
private theorem exists_sep {V V' : Ultrafilter ℕ} (hne : V ≠ V') (hiso : ¬ IsomorphicUltrafilters V V')
    {p q : ℕ → ℕ} {x y : Set ℕ} (hx : x ∈ V) (hy : y ∈ V') (hp : InjOn p x) (hq : InjOn q y) :
    ∃ A ∈ V, ∃ B ∈ V', ∀ a ∈ A, ∀ b ∈ B, p a ≠ q b := by
  -- First make the two sets disjoint.
  obtain ⟨D, hDV, hDV'⟩ : ∃ D : Set ℕ, D ∈ V ∧ Dᶜ ∈ V' := by
    by_contra hcon
    push Not at hcon
    apply hne
    ext D
    constructor
    · intro hD
      by_contra hD'
      exact hcon D hD (Ultrafilter.compl_mem_iff_notMem.mpr hD')
    · intro hD
      by_contra hD'
      have := hcon Dᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hD')
      rw [compl_compl] at this
      exact this hD
  set A₀ := x ∩ D
  set B₀ := y ∩ Dᶜ
  have hAB : Disjoint A₀ B₀ := Set.disjoint_left.mpr fun c hc hc' => hc'.2 hc.2
  have hpA : InjOn p A₀ := hp.mono Set.inter_subset_left
  have hqB : InjOn q B₀ := hq.mono Set.inter_subset_left
  have hinv := partner_involutive hAB hpA hqB
  obtain ⟨x₁, y₁, hx₁, hy₁, hx₁V, hy₁V, hdisj⟩ :=
    exists_subsets_image_disjoint_of_not_isomorphicUltrafilters V V' hiso _ hinv.bijective
      A₀ (Filter.inter_mem hx hDV) B₀ (Filter.inter_mem hy hDV')
  refine ⟨x₁, hx₁V, y₁, hy₁V, fun a ha b hb hab => ?_⟩
  have hb' := (partner_spec hAB hpA hqB (hx₁ ha) (hy₁ hb) hab).2
  have hmem : a ∈ partner A₀ B₀ p q '' y₁ ∩ x₁ := ⟨⟨b, hb, hb'⟩, ha⟩
  rw [hdisj] at hmem
  exact hmem

/-- Row `n` of `ω` under Cantor's pairing. -/
private def row (n : ℕ) : ℕ → ℕ := fun b => Nat.pair n b

private theorem row_injective (n : ℕ) : Function.Injective (row n) := by
  intro a b h
  have := congrArg Nat.unpair h
  simp only [row, Nat.unpair_pair, Prod.mk.injEq] at this
  exact this.2

/-- The sum of the ultrafilters `V n` along `U`, placed on the rows of `ω`. -/
private noncomputable def sumUF (U : Ultrafilter ℕ) (V : ℕ → Ultrafilter ℕ) : Ultrafilter ℕ :=
  U.bind fun n => (V n).map (row n)

private theorem mem_sumUF {U : Ultrafilter ℕ} {V : ℕ → Ultrafilter ℕ} {X : Set ℕ} :
    X ∈ sumUF U V ↔ {n | row n ⁻¹' X ∈ V n} ∈ U :=
  Iff.rfl

private theorem free_mem_cofinite {V : Ultrafilter ℕ} (hV : IsFreeUltrafilter V) {s : Set ℕ}
    (hs : s.Finite) : sᶜ ∈ V :=
  hV.2 (by simpa [Filter.mem_cofinite] using hs)

/-- Halbeisen 11.26. Given a countably infinite collection of Ramsey ultrafilters on `ω` that are mutually
non-equivalent under the Rudin–Keisler isomorphism, some Q-point on `ω` fails to be a P-point. -/
theorem exists_qPoint_not_pPoint_of_countably_many_ramsey_ultrafilters
    (R : Set (Ultrafilter ℕ)) (hcount : R.Countable) (hinf : R.Infinite)
    (hramsey : ∀ U ∈ R, IsRamseyUltrafilter U)
    (hnonisom : ∀ U ∈ R, ∀ V ∈ R, U ≠ V → ¬ IsomorphicUltrafilters U V) :
    ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U ∧ ¬ IsPPointUltrafilter U := by
  have : Countable R := hcount.to_subtype
  have : Infinite R := hinf.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ R) := inferInstance
  set V : ℕ → Ultrafilter ℕ := fun n => (e n).1 with hVdef
  have hVR : ∀ n, V n ∈ R := fun n => (e n).2
  have hVinj : Function.Injective V := fun a b h => e.injective (Subtype.ext h)
  have hPQ : ∀ n, IsPPointUltrafilter (V n) ∧ IsQPointUltrafilter (V n) :=
    fun n => (isRamseyUltrafilter_iff_pPoint_and_qPoint _).mp (hramsey _ (hVR n))
  have hVfree : ∀ n, IsFreeUltrafilter (V n) := fun n => (hPQ n).1.1
  set U : Ultrafilter ℕ := Filter.hyperfilter ℕ
  have hUfin : ∀ s : Set ℕ, s.Finite → s ∉ U := fun s hs => hs.notMem_hyperfilter
  set W := sumUF U V
  -- `W` is free.
  have hWfree : IsFreeUltrafilter W := by
    refine ultrafilter_is_free W fun X hX hfin => ?_
    obtain ⟨n, hn⟩ := (U.nonempty_of_mem (mem_sumUF.mp hX))
    exact (hVfree n).1 _ hn (hfin.preimage (row_injective n).injOn)
  refine ⟨W, ?_, ?_⟩
  · -- `W` is a Q-point.
    refine (isQPointUltrafilter_iff_exists_injOn_of_finiteToOne W hWfree).mpr fun g hg => ?_
    have hgn : ∀ n, IsFiniteToOne (g ∘ row n) := fun n k =>
      (hg k).preimage ((row_injective n).injOn)
    have hx : ∀ n, ∃ x ∈ V n, InjOn (g ∘ row n) x := fun n =>
      (isQPointUltrafilter_iff_exists_injOn_of_finiteToOne _ (hVfree n)).mp (hPQ n).2 _ (hgn n)
    choose x hxV hxinj using hx
    have hsep : ∀ n m, ∃ A ∈ V n, ∃ B ∈ V m,
        n ≠ m → ∀ a ∈ A, ∀ b ∈ B, g (row n a) ≠ g (row m b) := by
      intro n m
      by_cases hnm : n = m
      · exact ⟨univ, Filter.univ_mem, univ, Filter.univ_mem, fun h => absurd hnm h⟩
      · have hne : V n ≠ V m := fun h => hnm (hVinj h)
        obtain ⟨A, hA, B, hB, hAB⟩ :=
          exists_sep hne (hnonisom _ (hVR n) _ (hVR m) hne) (hxV n) (hxV m) (hxinj n) (hxinj m)
        exact ⟨A, hA, B, hB, fun _ => hAB⟩
    choose A hA B hB hAB using hsep
    -- The separating sets for row `n`.
    have hT : ∀ n, ∃ z ∈ V n, ∀ m, AlmostSubset z (A n m ∩ B m n) := by
      intro n
      have h12 := (isPPointUltrafilter_tfae_family (V n) (hVfree n)).out 1 2
      exact h12.mp (hPQ n).1 (fun m => A n m ∩ B m n) (fun m => Filter.inter_mem (hA n m) (hB m n))
    choose y hyV hy using hT
    set z : ℕ → Set ℕ := fun n => y n ∩ x n with hzdef
    have hzV : ∀ n, z n ∈ V n := fun n => Filter.inter_mem (hyV n) (hxV n)
    have hzinj : ∀ n, InjOn (g ∘ row n) (z n) := fun n => (hxinj n).mono inter_subset_right
    -- Collisions of row `m` with row `n`.
    set C : ℕ → ℕ → Set ℕ := fun n m =>
      {b | b ∈ z m ∧ ∃ a ∈ z n, g (row n a) = g (row m b)} with hCdef
    have hCfin : ∀ n m, n ≠ m → (C n m).Finite := by
      intro n m hnm
      have h1 : (z n \ (A n m ∩ B m n)).Finite := (hy n m).subset (sdiff_subset_sdiff_left inter_subset_left)
      have h2 : (z m \ (A m n ∩ B n m)).Finite := (hy m n).subset (sdiff_subset_sdiff_left inter_subset_left)
      have hsub : C n m ⊆ (z m \ (A m n ∩ B n m)) ∪
          (z m ∩ (g ∘ row m) ⁻¹' ((g ∘ row n) '' (z n \ (A n m ∩ B m n)))) := by
        rintro b ⟨hbz, a, haz, hab⟩
        by_cases hb : b ∈ A m n ∩ B n m
        · right
          refine ⟨hbz, a, ⟨haz, fun ha => hAB n m hnm a ha.1 b hb.2 hab⟩, hab⟩
        · exact Or.inl ⟨hbz, hb⟩
      refine (h2.union ?_).subset hsub
      refine Set.Finite.of_finite_image ?_ ((hzinj m).mono inter_subset_left)
      exact (h1.image _).subset (image_preimage_subset _ _ |>.trans' (image_mono inter_subset_right))
    set w : ℕ → Set ℕ := fun m => z m \ ⋃ n ∈ Iio m, C n m with hwdef
    have hwV : ∀ m, w m ∈ V m := by
      intro m
      have hfin : (⋃ n ∈ Iio m, C n m).Finite :=
        (finite_Iio m).biUnion fun n hn => hCfin n m (ne_of_lt hn)
      exact Filter.inter_mem (hzV m) (free_mem_cofinite (hVfree m) hfin)
    set X : Set ℕ := {c | (Nat.unpair c).2 ∈ w (Nat.unpair c).1}
    have hrowX : ∀ n, row n ⁻¹' X = w n := by
      intro n
      ext b
      simp [X, row, Nat.unpair_pair]
    refine ⟨X, ?_, ?_⟩
    · rw [mem_sumUF]
      have : {n | row n ⁻¹' X ∈ V n} = univ := by
        ext n
        simp only [mem_ofPred_eq, mem_univ, iff_true, hrowX]
        exact hwV n
      rw [this]
      exact Filter.univ_mem
    · intro c hc c' hc' hcc
      have hc2 : (Nat.unpair c).2 ∈ w (Nat.unpair c).1 := hc
      have hc2' : (Nat.unpair c').2 ∈ w (Nat.unpair c').1 := hc'
      have ec : c = row (Nat.unpair c).1 (Nat.unpair c).2 := (Nat.pair_unpair c).symm
      have ec' : c' = row (Nat.unpair c').1 (Nat.unpair c').2 := (Nat.pair_unpair c').symm
      set n := (Nat.unpair c).1
      set a := (Nat.unpair c).2
      set m := (Nat.unpair c').1
      set b := (Nat.unpair c').2
      rw [ec, ec'] at hcc ⊢
      rcases lt_trichotomy n m with hlt | heq | hgt
      · exfalso
        exact hc2'.2 (mem_biUnion hlt ⟨hc2'.1, a, hc2.1, hcc⟩)
      · rw [← heq] at hc2' hcc ⊢
        rw [hzinj n hc2.1 hc2'.1 hcc]
      · exfalso
        exact hc2.2 (mem_biUnion hgt ⟨hc2.1, b, hc2'.1, hcc.symm⟩)
  · -- `W` is not a P-point: the rows witness it.
    rintro ⟨-, hP⟩
    set u : ℕ → Set ℕ := fun k => {c | (Nat.unpair c).1 = k}
    have hrowu : ∀ n k, row n ⁻¹' u k = if n = k then univ else ∅ := by
      intro n k
      ext b
      by_cases h : n = k <;> simp [u, row, Nat.unpair_pair, h]
    have hpart : IsIndexedPartition u := by
      refine ⟨?_, fun m n hmn => ?_⟩
      · ext c
        simp [u]
      · ext c
        simp only [u, mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
        intro h1 h2
        exact hmn (h1.symm.trans h2)
    rcases hP u hpart with ⟨k, hk, -⟩ | ⟨X, hX, hfin⟩
    · apply hUfin {k} (finite_singleton k)
      refine Filter.mem_of_superset (mem_sumUF.mp hk) fun n hn => ?_
      by_contra hnk
      have hn' : row n ⁻¹' u k ∈ V n := hn
      rw [hrowu, ite_eq_right (show n ≠ k from hnk)] at hn'
      exact (V n).empty_notMem hn'
    · obtain ⟨n, hn⟩ := U.nonempty_of_mem (mem_sumUF.mp hX)
      have hn' : row n ⁻¹' X ∈ V n := hn
      apply (hVfree n).1 _ hn'
      have : row n ⁻¹' X = row n ⁻¹' (X ∩ u n) := by
        rw [preimage_inter, hrowu, ite_eq_left rfl, inter_univ]
      rw [this]
      exact (hfin n).preimage (row_injective n).injOn

end Halbeisen
