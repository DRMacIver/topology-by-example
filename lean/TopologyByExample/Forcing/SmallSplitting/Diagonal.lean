/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Precaliber.Complex
public import TopologyByExample.Forcing.SmallSplitting.CohenReal
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.Precaliber.Diagonal

/-!
# Diagonal choice after adding a Cohen real

`DiagonalIn M` is the diagonal choice of values for `ℵ₁` families which holds under Martin's axiom
at `ℵ₁` (`CccPrecaliber.exists_diagonal`): if at each place `i` any finitely many of the sets `A ξ`,
for `ξ < ω₁`, have a common value, then one function takes for each `ξ` good values at all but
finitely many places.

* `DiagonalIn.extend`: adding a Cohen real preserves this principle. The names of the sets `A ξ`
  give sets for the pairs of a condition and a place, whose values are pairs of a stronger condition
  and a value which it forces to be good. A function for these sets gives a name of a function.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel FilterMiller CccPrecaliber CohenReal

/-- For each family of sets `A ξ ⊆ ω × ω` with `ξ < ω₁` such that at each place any finitely many
have a common value there is a function whose value at `i` is good for `ξ` for all but finitely many
`i`, for each `ξ`. -/
def DiagonalIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ A : ZFSet.{u} → Set ℕ, Definable2 M (fun x n ↦ de ℕ n ∈ A x) →
    (∀ F ∈ finSubsetsIn M (aleph1In M), ∀ i, ∃ v, ∀ ξ ∈ F, Nat.pair i v ∈ A ξ) →
    ∃ φ : ℕ → ℕ, FilterMiller.Term M (fun ρ ↦ φ (de ℕ (ρ 0))) ∧
      ∀ ξ ∈ aleph1In M, ∃ i₀, ∀ i ≥ i₀, Nat.pair i (φ i) ∈ A ξ

/-- The principle holds when there are no ccc complexes, that is, under Martin's axiom at `ℵ₁`. -/
theorem diagonalIn_of_not_existsCccComplexIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (hM : ¬ ExistsCccComplexIn M) : DiagonalIn M := fun _ hA hfin ↦
  exists_diagonal hM aleph1In_mem
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h) hA hfin

/-- A definable function of natural numbers is definable in each larger model. -/
theorem term_up {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] (hMN : M ⊆ N)
    {φ : ℕ → ℕ} (h : FilterMiller.Term M (fun ρ ↦ φ (de ℕ (ρ 0)))) :
    FilterMiller.Term N (fun ρ ↦ φ (de ℕ (ρ 0))) := by
  have hS : Real M {n | ∃ i, n = Nat.pair i (φ i)} := by
    have h' : DefinablePred M (fun ρ ↦ ∃ i, de ℕ (ρ 0) = Nat.pair i (φ i)) :=
      ex_coded (Term.eq (.ofDef (.var 1)) (.natPair (.ofDef (.var 0)) h))
    exact STerm.real h'
  have h1 := STerm.const (N := N) (hMN hS)
  have h2 : DefinablePred N (fun ρ ↦ Nat.pair (de ℕ (ρ 1)) (de ℕ (ρ 0)) ∈
      {n | ∃ i, n = Nat.pair i (φ i)}) :=
    Term.mem (.natPair (.ofDef (.var 1)) (.ofDef (.var 0))) h1
  refine h2.of_iff fun ρ _ ↦ ⟨fun ⟨i, hi⟩ ↦ ?_, fun h ↦ ⟨de ℕ (ρ 1), congrArg _ h⟩⟩
  obtain ⟨rfl, h⟩ := Nat.pair_eq_pair.mp hi
  exact h

/-- Conditions in the filter which put finitely many elements into sets of the extension have a
common extension in the filter with this property. -/
theorem CohenReal.exists_common {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M) G) {E : ZFSet.{u} → ℕ → Prop}
    (hE : ∀ z p q, Ext q p → E z p → E z q) {s : Set ZFSet.{u}} (hs : s.Finite)
    (h : ∀ z ∈ s, ∃ p ∈ nums G, E z p) {p : ℕ} (hp : p ∈ nums G) :
    ∃ r ∈ nums G, Ext r p ∧ ∀ z ∈ s, E z r := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, .refl p, fun _ h ↦ h.elim⟩
  | @insert a s _ _ ih =>
    obtain ⟨r, hr, h1, h2⟩ := ih fun z hz ↦ h z (.inr hz)
    obtain ⟨q, hq, h3⟩ := h a (.inl rfl)
    obtain ⟨t, ht, h4, h5⟩ := nums_directed hG hr hq
    refine ⟨t, ht, h4.trans h1, fun z hz ↦ ?_⟩
    rcases hz with rfl | hz
    exacts [hE _ _ _ h5 h3, hE _ _ _ h4 (h2 z hz)]

/-- Adding a Cohen real preserves diagonal choice for `ℵ₁` families. -/
theorem DiagonalIn.extend (M : CTM.{u}) (h : DiagonalIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G) : DiagonalIn (M.extend _ hG).carrier := by
  intro A hA hfin
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ realPoset_hasCCC hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := fun _ hx ↦
    subset_genericExtension _ hG.one_mem hx
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFin := finSubsetsIn_mem hO
  obtain ⟨E, hEd, hEm, hE⟩ := exists_nat_table M hG
    (Y := ZFSet.pairSep (fun ξ n ↦ de ℕ n ∈ A ξ) (aleph1In M.carrier) ZFSet.omega)
    (pairSep_mem hA (hsub hO) omega_mem) (prod_mem hO omega_mem)
  have hEA {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (n : ℕ) :
      n ∈ A ξ ↔ ∃ p ∈ nums G, E (ZFSet.pair ξ (en n)) p := by
    rw [← hE _ (ZFSet.pair_mem_prod.mpr ⟨hξ, en_mem_omega n⟩), ZFSet.mem_pairSep]
    refine ⟨fun h ↦ ⟨ξ, hξ, _, en_mem_omega n, rfl, by simpa⟩, fun ⟨ξ', _, m, _, he, h⟩ ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    simpa using h
  let E' (ξ : ZFSet.{u}) (n p : ℕ) : Prop := E (ZFSet.pair ξ (en n)) p
  have hE'd {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a b : (ℕ → ZFSet.{u}) → ℕ}
      (ht : DefTerm M.carrier t) (ha : FilterMiller.Term M.carrier a)
      (hb : FilterMiller.Term M.carrier b) :
      DefinablePred M.carrier (fun ρ ↦ E' (t ρ) (a ρ) (b ρ)) :=
    mixed (Q := E) hEd (.pair ht (.en ha)) hb
  have hE'm {ξ : ZFSet.{u}} {n p q : ℕ} (hqp : Ext q p) (h : E' ξ n p) : E' ξ n q := hEm _ _ _ hqp h
  -- some condition forces the hypothesis
  obtain ⟨p₀, hp₀, -, hp₀E⟩ := meets_nat hG (Φ := fun p ↦
      (∀ F ∈ finSubsetsIn M.carrier (aleph1In M.carrier), ∀ i, ∀ q, Ext q p → ∃ r, Ext r q ∧
        ∃ v, ∀ ξ ∈ F, E' ξ (Nat.pair i v) r) ∨
      ∃ F ∈ finSubsetsIn M.carrier (aleph1In M.carrier), ∃ i, ∀ r, Ext r p →
        ∀ v, ¬ ∀ ξ ∈ F, E' ξ (Nat.pair i v) r) (by tvdef [pred_ext, hE'd]) (zero_mem_nums hG)
    fun q _ ↦ by
      by_cases h : ∀ F ∈ finSubsetsIn M.carrier (aleph1In M.carrier), ∀ i, ∀ p, Ext p q →
        ∃ r, Ext r p ∧ ∃ v, ∀ ξ ∈ F, E' ξ (Nat.pair i v) r
      · exact ⟨q, .refl q, .inl h⟩
      · push Not at h
        obtain ⟨F, hF, i, r, hr, h⟩ := h
        exact ⟨r, hr, .inr ⟨F, hF, i, fun r hr v h' ↦
          let ⟨ξ, h1, h2⟩ := h r hr v; h2 (h' ξ h1)⟩⟩
  have hp₀E := hp₀E.resolve_right fun ⟨F, hF, i, hn⟩ ↦ by
    have hFf := finite_of_mem_finSubsetsIn hO hF
    have hFs := ((mem_finSubsetsIn hO).mp hF).2.1
    have hF' : F ∈ finSubsetsIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier) := by
      rw [h1]
      obtain ⟨F', hF', he⟩ := exists_finite_mem (hsub hO) hFf.toFinset fun x hx ↦
        hFs (hFf.mem_toFinset.mp hx)
      obtain rfl : F' = F := ZFSet.ext fun x ↦ (he x).trans hFf.mem_toFinset
      exact hF'
    obtain ⟨v, hv⟩ := hfin F hF' i
    obtain ⟨r, -, h3, h4⟩ := exists_common hG (E := fun ξ p ↦ E' ξ (Nat.pair i v) p)
      (fun _ _ _ ↦ hE'm) hFf (fun ξ hξ ↦ (hEA (hFs hξ) _).mp (hv ξ hξ)) hp₀
    exact hn r h3 v h4
  -- the families in the ground model
  obtain ⟨φ, hφ, hφA⟩ := h (fun ξ ↦ {n | ∀ t i u v, n = Nat.pair (Nat.pair t i) (Nat.pair u v) →
      Ext t p₀ → Ext u t ∧ E' ξ (Nat.pair i v) u}) (by
    have h : DefinablePred M.carrier (fun ρ ↦ ∀ t i u v, de ℕ (ρ 1) = Nat.pair (Nat.pair t i)
        (Nat.pair u v) → Ext t p₀ → Ext u t ∧ E' (ρ 0) (Nat.pair i v) u) := by
      tvdef [pred_ext, hE'd]
    exact h) fun F hF n ↦ by
      by_cases ht : Ext (Nat.unpair n).1 p₀
      · obtain ⟨r, hr, v, hv⟩ := hp₀E F hF (Nat.unpair n).2 _ ht
        refine ⟨Nat.pair r v, fun ξ hξ t i u w he _ ↦ ?_⟩
        obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp he
        obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h2
        rw [h1, Nat.unpair_pair] at hr hv
        exact ⟨hr, hv ξ hξ⟩
      · refine ⟨0, fun ξ _ t i u w he h ↦ (ht ?_).elim⟩
        rw [(Nat.pair_eq_pair.mp he).1, Nat.unpair_pair]
        exact h
  have hφN := term_up hsub hφ
  have hg := STerm.const (real_nums M hG)
  let T (i : ℕ) : Set ℕ := {t | Ext t p₀ ∧ ∃ u v, φ (Nat.pair t i) = Nat.pair u v ∧ u ∈ nums G}
  let ψ (i : ℕ) : ℕ := sInf {v | ∃ u, φ (Nat.pair (sInf (T i)) i) = Nat.pair u v}
  have hφt {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term (M.extend _ hG).carrier a) :
      FilterMiller.Term (M.extend _ hG).carrier (fun ρ ↦ φ (a ρ)) :=
    Term.app1 (F := φ) ((hφN.reindex (fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl) ha
  have hT : FilterMiller.Term (M.extend _ hG).carrier (fun ρ ↦ sInf (T (de ℕ (ρ 0)))) :=
    term_sInf (V := fun ρ t ↦ Ext t p₀ ∧ ∃ u v, φ (Nat.pair t (de ℕ (ρ 0))) = Nat.pair u v ∧
      u ∈ nums G) (.and (pred_ext (.ofDef (.var 0)) (.const _)) (ex_coded (ex_coded (.and
        (Term.eq (hφt (.natPair (.ofDef (.var 2)) (.ofDef (.var 3))))
          (.natPair (.ofDef (.var 1)) (.ofDef (.var 0)))) (Term.mem (.ofDef (.var 1)) hg)))))
  refine ⟨ψ, ?_, fun ξ hξ ↦ ?_⟩
  · exact term_sInf (V := fun ρ v ↦ ∃ u, φ (Nat.pair (sInf (T (de ℕ (ρ 0)))) (de ℕ (ρ 0))) =
      Nat.pair u v) (ex_coded (Term.eq (hφt (.natPair hT.shift.shift (.ofDef (.var 2))))
        (.natPair (.ofDef (.var 0)) (.ofDef (.var 1)))))
  · rw [h1] at hξ
    obtain ⟨i₀, hi₀⟩ := hφA ξ hξ
    refine ⟨i₀, fun i hi ↦ ?_⟩
    have good {t u v : ℕ} (ht : Ext t p₀) (he : φ (Nat.pair t i) = Nat.pair u v) :
        Ext u t ∧ E' ξ (Nat.pair i v) u :=
      hi₀ (Nat.pair t i) (hi.trans (Nat.right_le_pair t i)) t i u v (by rw [he]) ht
    have hφM {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M.carrier a) :
        FilterMiller.Term M.carrier (fun ρ ↦ φ (a ρ)) :=
      Term.app1 (F := φ) ((hφ.reindex (fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl) ha
    have hne : (T i).Nonempty := by
      obtain ⟨u, hu, -, t, v, ht, h⟩ := meets_nat hG (Φ := fun u ↦ ∃ t v, Ext t p₀ ∧
          φ (Nat.pair t i) = Nat.pair u v) (ex_coded (ex_coded (.and
            (pred_ext (.ofDef (.var 1)) (.const _)) (Term.eq (hφM (.natPair (.ofDef (.var 1))
              (.const i))) (.natPair (.ofDef (.var 2)) (.ofDef (.var 0))))))) hp₀ fun q hq ↦ by
        have he := (Nat.pair_unpair (φ (Nat.pair q i))).symm
        exact ⟨_, (good hq he).1, q, _, hq, he⟩
      exact ⟨t, ht, u, v, h, hu⟩
    obtain ⟨ht, u, v, he, hu⟩ := Nat.sInf_mem hne
    obtain ⟨u', he'⟩ := Nat.sInf_mem (s := {v | ∃ u, φ (Nat.pair (sInf (T i)) i) = Nat.pair u v})
      ⟨v, u, he⟩
    obtain ⟨rfl, -⟩ := Nat.pair_eq_pair.mp (he.symm.trans he')
    exact (hEA hξ _).mpr ⟨u, hu, (good ht he').2⟩

end TopologyByExample.Forcing
