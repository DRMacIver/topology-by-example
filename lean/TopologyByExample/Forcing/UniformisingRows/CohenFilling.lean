/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.SmallSplitting.CohenReal
import TopologyByExample.Forcing.MixedIteration.Base
import TopologyByExample.Forcing.Precaliber.Diagonal
import TopologyByExample.Forcing.SmallSplitting.Diagonal

/-!
# A filling family from one Cohen real

Let `X ξ`, for `ξ < ω₁`, be distinct sets of natural numbers of the ground model, and let `ℓ ξ` be
natural numbers such that each value occurs for arbitrarily large `ξ`. A Cohen real `g`, regarded
as a set of triples of natural numbers, defines partial functions `f ξ`: for `ℓ ξ ≤ n` let `j` be
the least number such that `(n, j, X ξ ∩ j)` belongs to `g`; the number `j` is the code of a pair,
and `f ξ n` is its first coordinate.

* `Filling.exists_fills_extend`: the family `f` is filling in the extension, and initial segments
  recur in it. The continuum hypothesis is not needed.

For `n` indices which some condition puts into a given uncountable set, and for a number `m` such
that the sets `X ξ ∩ m` are different, a stronger condition gives the `i`th of them the value `i`
at a large `n`, with the pair `j = (i, m)`. Initial segments recur since `f ξ` has no values below
`ℓ ξ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Filling

open TransitiveModel FilterMiller CccPrecaliber CohenReal

/-- The set `x` has a number `s` for its part below `j`. -/
private def Part (x : Set ℕ) (j s : ℕ) : Prop := ∀ k, k ∈ fs s ↔ k < j ∧ k ∈ x

/-- The place which the set `x` looks up for the argument `n` in step `j`. -/
private def Place (x : Set ℕ) (n j k : ℕ) : Prop := ∃ s, Part x j s ∧ k = Nat.pair n (Nat.pair j s)

/-- The set `x` finds its first place in `g` in the step with first coordinate `v`. -/
private def Finds (g x : Set ℕ) (n v : ℕ) : Prop :=
  ∃ i, (∃ k, Place x n (Nat.pair v i) k ∧ k ∈ g) ∧
    ∀ j, j < Nat.pair v i → ∀ k, Place x n j k → k ∉ g

open Classical in
private theorem exists_place (x : Set ℕ) (n j : ℕ) : ∃ k, Place x n j k :=
  ⟨_, code ((Finset.range j).filter (· ∈ x)), fun k ↦ by rw [fs_code]; simp, rfl⟩

private theorem Place.unique {x : Set ℕ} {n j k k' : ℕ} (h : Place x n j k)
    (h' : Place x n j k') : k = k' := by
  obtain ⟨s, hs, rfl⟩ := h
  obtain ⟨s', hs', rfl⟩ := h'
  rw [fs_injective (Finset.ext fun i ↦ (hs i).trans (hs' i).symm)]

private theorem Finds.unique {g x : Set ℕ} {n v v' : ℕ} (h : Finds g x n v)
    (h' : Finds g x n v') : v = v' := by
  obtain ⟨i, ⟨k, hk, hkg⟩, h1⟩ := h
  obtain ⟨i', ⟨k', hk', hkg'⟩, h1'⟩ := h'
  rcases lt_trichotomy (Nat.pair v i) (Nat.pair v' i') with h | h | h
  · exact (h1' _ h _ hk hkg).elim
  · exact (Nat.pair_eq_pair.mp h).1
  · exact (h1 _ h _ hk' hkg').elim

/-- The condition `q` decides that `x` finds the value `v` at `n`. -/
private def Decides (q : ℕ) (x : Set ℕ) (n v : ℕ) : Prop :=
  ∃ i, (∃ k, Place x n (Nat.pair v i) k ∧ k < len q ∧ k ∈ bits q) ∧
    ∀ j, j < Nat.pair v i → ∀ k, Place x n j k → k < len q ∧ k ∉ bits q

/-- The set of natural numbers given by the conditions in a filter. -/
private def real (G : Set ZFSet.{u}) : Set ℕ := {k | ∃ p, p ∈ nums G ∧ k < len p ∧ k ∈ bits p}

private theorem mem_real {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M) G) {q k : ℕ} (hq : q ∈ nums G) (hk : k < len q) :
    k ∈ real G ↔ k ∈ bits q := by
  refine ⟨fun ⟨p, hp, h1, h2⟩ ↦ ?_, fun h ↦ ⟨q, hq, hk, h⟩⟩
  obtain ⟨r, -, h3, h4⟩ := nums_directed hG hp hq
  exact (h4.2 k hk).mp ((h3.2 k h1).mpr h2)

private theorem Decides.finds {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M) G) {q n v : ℕ} {x : Set ℕ} (hq : q ∈ nums G)
    (h : Decides q x n v) : Finds (real G) x n v := by
  obtain ⟨i, ⟨k, hk, h1, h2⟩, h3⟩ := h
  exact ⟨i, ⟨k, hk, (mem_real hG hq h1).mpr h2⟩, fun j hj k hk h ↦
    (h3 j hj k hk).2 ((mem_real hG hq (h3 j hj k hk).1).mp h)⟩

/-- Finitely many different sets can be given any different values at a large argument. -/
private theorem exists_decides (q : ℕ) {n : ℕ} (hn : len q ≤ n) (x : ℕ → Set ℕ)
    (hx : ∀ i < n, ∀ i' < n, i ≠ i' → x i ≠ x i') :
    ∃ r, Ext r q ∧ ∀ i < n, Decides r (x i) n i := by
  -- the sets differ below `m`
  have hd (i i' : ℕ) : ∃ d, x i ≠ x i' → ¬ (d ∈ x i ↔ d ∈ x i') := by
    by_contra! h
    exact (h 0).1 (Set.ext fun d ↦ (h d).2)
  choose d hd using hd
  let m := (Finset.range n ×ˢ Finset.range n).sup (fun z ↦ d z.1 z.2) + 1
  have hdm (i i' : ℕ) (hi : i < n) (hi' : i' < n) : d i i' < m :=
    Nat.lt_succ_of_le (Finset.le_sup (f := fun z : ℕ × ℕ ↦ d z.1 z.2) (b := (i, i'))
      (Finset.mem_product.mpr ⟨Finset.mem_range.mpr hi, Finset.mem_range.mpr hi'⟩))
  choose k hk using fun i j ↦ exists_place (x i) n j
  -- the places decided are below `b`
  let b := len q + (Finset.range n ×ˢ Finset.range (Nat.pair n m + 1)).sup (fun z ↦ k z.1 z.2) + 1
  have hkb (i j : ℕ) (hi : i < n) (hj : j ≤ Nat.pair i m) : k i j < b := by
    have h1 : Nat.pair i m < Nat.pair n m := Nat.pair_lt_pair_left m hi
    have := Finset.le_sup (f := fun z : ℕ × ℕ ↦ k z.1 z.2) (b := (i, j))
      (s := Finset.range n ×ˢ Finset.range (Nat.pair n m + 1))
      (Finset.mem_product.mpr ⟨Finset.mem_range.mpr hi, Finset.mem_range.mpr (by omega)⟩)
    simp only at this
    omega
  have hkq (i j : ℕ) : len q ≤ k i j := by
    obtain ⟨s, -, hs⟩ := hk i j
    exact hn.trans (hs ▸ Nat.left_le_pair _ _)
  obtain ⟨r, hr, hrl, hrv⟩ := exists_ext q (m := b) (by omega)
    fun a ↦ ∃ i < n, a = k i (Nat.pair i m)
  refine ⟨r, hr, fun i hi ↦ ⟨m, ⟨_, hk i _, ?_, ?_⟩, fun j hj a ha ↦ ?_⟩⟩
  · exact hrl ▸ hkb i _ hi le_rfl
  · exact (hrv _ (hkq _ _) (hkb i _ hi le_rfl)).mpr ⟨i, hi, rfl⟩
  · obtain rfl := ha.unique (hk i j)
    have hb := hkb i j hi hj.le
    refine ⟨hrl ▸ hb, fun h ↦ ?_⟩
    obtain ⟨i', hi', he⟩ := (hrv _ (hkq _ _) hb).mp h
    obtain ⟨s, hs, h1⟩ := hk i j
    obtain ⟨s', hs', h2⟩ := hk i' (Nat.pair i' m)
    obtain ⟨-, h3⟩ := Nat.pair_eq_pair.mp (h1.symm.trans (he.trans h2))
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h3
    by_cases hii : i = i'
    · subst hii
      exact lt_irrefl _ hj
    · refine hd i i' (hx i hi i' hi' hii) ?_
      have h4 := (hdm i i' hi hi').trans_le (Nat.right_le_pair i' m)
      have h5 := hs (d i i')
      have h6 := hs' (d i i')
      simp only [h4, true_and] at h5 h6
      exact h5.symm.trans h6

section Definability

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem def_part {X : ZFSet.{u} → Set ℕ} (hX : Definable2 N fun ξ n ↦ de ℕ n ∈ X ξ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {j s : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm N t)
    (hj : FilterMiller.Term N j) (hs : FilterMiller.Term N s) :
    DefinablePred N (fun ρ ↦ Part (X (t ρ)) (j ρ) (s ρ)) := by
  have hX' {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm N t)
      (ha : FilterMiller.Term N a) : DefinablePred N (fun ρ ↦ a ρ ∈ X (t ρ)) :=
    mixed (Q := fun ξ n ↦ n ∈ X ξ) hX ht ha
  unfold Part
  exact all_coded (.iff (Term.finMem (.ofDef (.var 0)) (.fs hs.shift))
    (.and (Term.lt (.ofDef (.var 0)) hj.shift) (hX' ht.shift (.ofDef (.var 0)))))

private theorem def_place {X : ZFSet.{u} → Set ℕ} (hX : Definable2 N fun ξ n ↦ de ℕ n ∈ X ξ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {n j k : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm N t)
    (hn : FilterMiller.Term N n) (hj : FilterMiller.Term N j) (hk : FilterMiller.Term N k) :
    DefinablePred N (fun ρ ↦ Place (X (t ρ)) (n ρ) (j ρ) (k ρ)) := by
  unfold Place
  exact ex_coded (.and (def_part hX ht.shift hj.shift (.ofDef (.var 0)))
    (Term.eq hk.shift (.natPair hn.shift (.natPair hj.shift (.ofDef (.var 0))))))

private theorem def_finds {X : ZFSet.{u} → Set ℕ} (hX : Definable2 N fun ξ n ↦ de ℕ n ∈ X ξ)
    {g : Set ℕ} (hg : Real N g) :
    Definable3 N (fun ξ n v ↦ Finds g (X ξ) (de ℕ n) (de ℕ v)) := by
  have hg' {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term N a) :
      DefinablePred N (fun ρ ↦ a ρ ∈ g) := Term.mem ha (.const hg)
  refine ex_coded (.and (ex_coded (.and (def_place hX (.var 2) (.ofDef (.var 3))
    (.natPair (.ofDef (.var 4)) (.ofDef (.var 1))) (.ofDef (.var 0))) (hg' (.ofDef (.var 0)))))
    (all_coded (.imp (Term.lt (.ofDef (.var 0)) (.natPair (.ofDef (.var 4)) (.ofDef (.var 1))))
      (all_coded (.imp (def_place hX (.var 3) (.ofDef (.var 4)) (.ofDef (.var 1))
        (.ofDef (.var 0))) (hg' (.ofDef (.var 0))).not)))))

private theorem def_decides {X : ZFSet.{u} → Set ℕ} (hX : Definable2 N fun ξ n ↦ de ℕ n ∈ X ξ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {q n v : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm N t)
    (hq : FilterMiller.Term N q) (hn : FilterMiller.Term N n) (hv : FilterMiller.Term N v) :
    DefinablePred N (fun ρ ↦ Decides (q ρ) (X (t ρ)) (n ρ) (v ρ)) := by
  have h : DefinablePred N (fun ρ ↦ ∃ q' n' v', q' = q ρ ∧ n' = n ρ ∧ v' = v ρ ∧
      Decides q' (X (t ρ)) n' v') := by
    unfold Decides
    refine ex_coded (ex_coded (ex_coded (.and (Term.eq (.ofDef (.var 2)) hq.shift.shift.shift)
      (.and (Term.eq (.ofDef (.var 1)) hn.shift.shift.shift) (.and
        (Term.eq (.ofDef (.var 0)) hv.shift.shift.shift) ?_)))))
    have ht3 := ht.shift.shift.shift
    refine ex_coded (.and (ex_coded (.and (def_place hX ht3.shift.shift (.ofDef (.var 3))
      (.natPair (.ofDef (.var 2)) (.ofDef (.var 1))) (.ofDef (.var 0))) (.and
        (Term.lt (.ofDef (.var 0)) (term_len (.ofDef (.var 4))))
        (mem_bits (.ofDef (.var 0)) (.ofDef (.var 4)))))) (all_coded (.imp
      (Term.lt (.ofDef (.var 0)) (.natPair (.ofDef (.var 2)) (.ofDef (.var 1))))
      (all_coded (.imp (def_place hX ht3.shift.shift.shift (.ofDef (.var 4)) (.ofDef (.var 1))
        (.ofDef (.var 0))) (.and (Term.lt (.ofDef (.var 0)) (term_len (.ofDef (.var 5))))
          (mem_bits (.ofDef (.var 0)) (.ofDef (.var 5))).not))))))
  exact h.of_iff fun ρ _ ↦ ⟨fun ⟨_, _, _, h1, h2, h3, h⟩ ↦ h1 ▸ h2 ▸ h3 ▸ h, fun h ↦
    ⟨_, _, _, rfl, rfl, rfl, h⟩⟩

end Definability

/-- Numbers for the countable ordinals of which each occurs for arbitrarily large ordinals. -/
private theorem exists_levels (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ L : ZFSet.{u} → ℕ → Prop, Definable2 M (fun ξ n ↦ L ξ (de ℕ n)) ∧
      (∀ ξ ∈ aleph1In M, ∃ n, L ξ n) ∧ (∀ ξ n n', L ξ n → L ξ n' → n = n') ∧
      ∀ n, ∀ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ L ξ n := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 := aleph1In_mem (M := M)
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  have hB := prod_mem h1 hW
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hB h1
    (ZFSet.pair_mem_prod.mpr ⟨h01, ZFSet.omega_zero⟩)
    (hasInjectionIn_trans hB (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map h1 hW h1 h1 (hasInjectionIn_refl h1)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In))
      (hasInjectionIn_card_prod_self h1 (isCardinalIn_aleph1In (M := M)) omega_subset_aleph1In))
  have hei := isFunction_of_isFunc hef
  have hd (n : ℕ) : Definable2 M (fun ξ δ ↦ ZFSet.pair ξ (ZFSet.pair δ (en n)) ∈ e) := by
    have hn : en.{u} n ∈ M := trans hW (en_mem_omega n)
    tvdef
  refine ⟨fun ξ n ↦ ∃ δ ∈ aleph1In M, ZFSet.pair ξ (ZFSet.pair δ (en n)) ∈ e, ?_, fun ξ hξ ↦ ?_,
    fun ξ n n' ⟨δ, _, h⟩ ⟨δ', _, h'⟩ ↦ en_injective (ZFSet.pair_inj.mp (hei.2 _ _ _ h h')).2,
    fun n γ hγ ↦ ?_⟩
  · have h : Definable2 M (fun ξ x ↦ ∃ δ ∈ aleph1In M, ∃ y ∈ (ZFSet.omega : ZFSet.{u}),
        de ℕ y = de ℕ x ∧ ZFSet.pair ξ (ZFSet.pair δ y) ∈ e) := by tvdef
    refine h.of_iff fun ρ _ ↦ exists_congr fun δ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨y, hy, h, h'⟩ ↦ by rwa [← h, en_de hy], fun h ↦ ⟨_, en_mem_omega _, by simp, h⟩⟩
  · obtain ⟨q, hq, -⟩ := hef.2 ξ hξ
    obtain ⟨δ, hδ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hq)).2
    exact ⟨de ℕ x, δ, hδ, by rwa [en_de hx]⟩
  · let U := ZFSet.sep (fun ξ ↦ ∃ δ ∈ aleph1In M, ZFSet.pair ξ (ZFSet.pair δ (en n)) ∈ e)
      (aleph1In M)
    have hU : U ∈ M := sep_mem_of_definable ((DefinablePred.bex_const trans h1
      ((hd n).reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) h1
    obtain ⟨ξ, hξ, hγξ⟩ := exists_mem_of_surjection hU ZFSet.sep_subset (by
      refine ⟨_, pairSep_mem (hd n) hU h1, ⟨pairSep_subset, fun ξ hξ ↦ ?_⟩, fun δ hδ ↦ ?_⟩
      · obtain ⟨-, δ, hδ, h⟩ := ZFSet.mem_sep.mp hξ
        exact ⟨δ, pair_mem_pairSep.mpr ⟨hξ, hδ, h⟩, fun δ' h' ↦
          (ZFSet.pair_inj.mp (hei.2 _ _ _ (pair_mem_pairSep.mp h').2.2 h)).1⟩
      · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hδ, en_mem_omega n⟩)
        have hξU : ξ ∈ U := ZFSet.mem_sep.mpr ⟨hξ, δ, hδ, h⟩
        exact ⟨ξ, hξU, pair_mem_pairSep.mpr ⟨hξU, hδ, h⟩⟩) hγ
    obtain ⟨hξ, h⟩ := ZFSet.mem_sep.mp hξ
    exact ⟨ξ, hξ, hγξ, h⟩

/-- Distinct sets of natural numbers for the countable ordinals. -/
private theorem exists_reals (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ X : ZFSet.{u} → Set ℕ, Definable2 M (fun ξ n ↦ de ℕ n ∈ X ξ) ∧
      ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, X ξ = X η → ξ = η := by
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_cardSuccIn_powersetIn (M := M) omega_mem
  have hif : ZFSet.IsFunc (aleph1In M) (powersetIn M ZFSet.omega) i := hif
  have hin := isFunction_of_isFunc hif
  have hP := powersetIn_mem (M := M) (omega_mem (M := M))
  refine ⟨fun ξ ↦ {n | ∃ y ∈ powersetIn M ZFSet.omega, ZFSet.pair ξ y ∈ i ∧ en n ∈ y}, ?_,
    fun ξ hξ η hη he ↦ ?_⟩
  · have h : Definable2 M (fun ξ x ↦ ∃ y ∈ powersetIn M ZFSet.omega, ZFSet.pair ξ y ∈ i ∧
        ∃ z ∈ (ZFSet.omega : ZFSet.{u}), de ℕ z = de ℕ x ∧ z ∈ y) := by tvdef
    refine h.of_iff fun ρ _ ↦ exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨z, hz, h, h'⟩ ↦ by rwa [← h, en_de hz], fun h ↦ ⟨_, en_mem_omega _, by simp, h⟩⟩
  · obtain ⟨y, hy, -⟩ := hif.2 ξ hξ
    obtain ⟨z, hz, -⟩ := hif.2 η hη
    have hyP := (ZFSet.pair_mem_prod.mp (hif.1 hy)).2
    have hzP := (ZFSet.pair_mem_prod.mp (hif.1 hz)).2
    have hsy := ((mem_powersetIn omega_mem).mp hyP).2
    have hsz := ((mem_powersetIn omega_mem).mp hzP).2
    have h (n : ℕ) : en n ∈ y ↔ en n ∈ z := by
      have := Set.ext_iff.mp he n
      refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
      · obtain ⟨z', -, h1, h2⟩ := this.mp ⟨y, hyP, hy, h⟩
        exact hin.2 _ _ _ hz h1 ▸ h2
      · obtain ⟨z', -, h1, h2⟩ := this.mpr ⟨z, hzP, hz, h⟩
        exact hin.2 _ _ _ hy h1 ▸ h2
    have hyz : y = z := ZFSet.ext fun x ↦ ⟨fun hx ↦ by
      have h' := h (de ℕ x)
      rw [en_de (hsy hx)] at h'
      exact h'.mp hx, fun hx ↦ by
      have h' := h (de ℕ x)
      rw [en_de (hsz hx)] at h'
      exact h'.mpr hx⟩
    subst hyz
    exact hii ξ hξ η hη y hyP hy hz

/-- Adding one Cohen real adds a filling family of partial functions in which initial segments
recur. -/
theorem exists_fills_extend (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G) :
    ∃ f ∈ (M.extend _ hG).carrier, IsFunction f ∧
      Fills (M.extend _ hG).carrier (aleph1In M.carrier) f ∧ Recurs (aleph1In M.carrier) f := by
  let N := (M.extend _ hG).carrier
  have : TransitiveModel N := (M.extend _ hG).model
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ realPoset_hasCCC hG
  let w := aleph1In M.carrier
  have hw : w ∈ N := hMN aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨L, hL, hLe, hLu, hLr⟩ := exists_levels M.carrier
  obtain ⟨X, hX, hXi⟩ := exists_reals M.carrier
  -- the data of the ground model in the extension
  have hXN : ∃ X' : ZFSet.{u} → Set ℕ, Definable2 N (fun ξ n ↦ de ℕ n ∈ X' ξ) ∧
      ∀ ξ ∈ w, X' ξ = X ξ := by
    let T := ZFSet.pairSep (fun ξ n ↦ de ℕ n ∈ X ξ) w ZFSet.omega
    have hT : T ∈ N := hMN (pairSep_mem hX aleph1In_mem omega_mem)
    refine ⟨fun ξ ↦ {n | ZFSet.pair ξ (en n) ∈ T}, ?_, fun ξ hξ ↦ Set.ext fun n ↦ ?_⟩
    · have h : Definable2 N (fun ξ x ↦ ∃ y ∈ (ZFSet.omega : ZFSet.{u}), de ℕ y = de ℕ x ∧
          ZFSet.pair ξ y ∈ T) := by tvdef
      exact h.of_iff fun ρ _ ↦ ⟨fun ⟨y, hy, h, h'⟩ ↦ by
        change ZFSet.pair _ (en _) ∈ T
        rwa [← h, en_de hy], fun h ↦ ⟨_, en_mem_omega _, by simp, h⟩⟩
    · refine (pair_mem_pairSep.trans ?_ :)
      simp [hξ, en_mem_omega]
  have hLN : ∃ L' : ZFSet.{u} → ℕ → Prop, Definable2 N (fun ξ n ↦ L' ξ (de ℕ n)) ∧
      ∀ ξ ∈ w, ∀ n, L' ξ n ↔ L ξ n := by
    let T := ZFSet.pairSep (fun ξ n ↦ L ξ (de ℕ n)) w ZFSet.omega
    have hT : T ∈ N := hMN (pairSep_mem hL aleph1In_mem omega_mem)
    refine ⟨fun ξ n ↦ ZFSet.pair ξ (en n) ∈ T, ?_, fun ξ hξ n ↦ ?_⟩
    · have h : Definable2 N (fun ξ x ↦ ∃ y ∈ (ZFSet.omega : ZFSet.{u}), de ℕ y = de ℕ x ∧
          ZFSet.pair ξ y ∈ T) := by tvdef
      exact h.of_iff fun ρ _ ↦ ⟨fun ⟨y, hy, h, h'⟩ ↦ by
        change ZFSet.pair _ (en _) ∈ T
        rwa [← h, en_de hy], fun h ↦ ⟨_, en_mem_omega _, by simp, h⟩⟩
    · refine (pair_mem_pairSep.trans ?_ :)
      simp [show ξ ∈ w from hξ, en_mem_omega]
  obtain ⟨X', hX', hXX⟩ := hXN
  obtain ⟨L', hL', hLL⟩ := hLN
  have hnums := real_nums M hG
  have hg : Real N (real G) := by
    have hn {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term N a) :
        DefinablePred N (fun ρ ↦ a ρ ∈ nums G) := Term.mem ha (.const hnums)
    refine STerm.real (T := real G) ?_
    exact ex_coded (.and (hn (.ofDef (.var 0))) (.and
      (Term.lt (.ofDef (.var 1)) (term_len (.ofDef (.var 0))))
      (mem_bits (.ofDef (.var 1)) (.ofDef (.var 0)))))
  -- the family
  let V (ξ : ZFSet.{u}) (n v : ℕ) : Prop := (∃ l, l ≤ n ∧ L' ξ l) ∧ Finds (real G) (X' ξ) n v
  have hV : Definable3 N (fun ξ n v ↦ V ξ (de ℕ n) (de ℕ v)) := by
    have hL'' {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm N t)
        (ha : FilterMiller.Term N a) : DefinablePred N (fun ρ ↦ L' (t ρ) (a ρ)) :=
      mixed hL' ht ha
    refine DefinablePred.and ?_ (def_finds hX' hg)
    exact ex_coded (.and (Term.le (.ofDef (.var 0)) (.ofDef (.var 2)))
      (hL'' (.var 1) (.ofDef (.var 0))))
  let f := ZFSet.sep (fun z ↦ ∃ ξ ∈ w, ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
    ∃ v ∈ (ZFSet.omega : ZFSet.{u}), z = ZFSet.pair (ZFSet.pair ξ n) v ∧ V ξ (de ℕ n) (de ℕ v))
    (ZFSet.prod (ZFSet.prod w ZFSet.omega) ZFSet.omega)
  have hf : f ∈ N := sep_mem_of_definable (by tvdef [hV]) (prod_mem (prod_mem hw hW) hW)
  have hfV {ξ : ZFSet.{u}} {n v : ℕ} : Val f ξ (zfNat n) (zfNat v) ↔ ξ ∈ w ∧ V ξ n v := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, ξ', hξ', n', _, v', _, he, h⟩ ↦ ?_, fun ⟨hξ, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, zfNat_mem_omega n⟩,
        zfNat_mem_omega v⟩, ξ, hξ, _, zfNat_mem_omega n, _, zfNat_mem_omega v, rfl, by
          rwa [show de ℕ (zfNat.{u} n) = n from de_en n,
            show de ℕ (zfNat.{u} v) = v from de_en v]⟩⟩
    obtain ⟨he₁, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    rw [show de ℕ (zfNat.{u} n) = n from de_en n, show de ℕ (zfNat.{u} v) = v from de_en v] at h
    exact ⟨hξ', h⟩
  refine ⟨f, hf, ⟨fun z hz ↦ ?_, fun x y y' h h' ↦ ?_⟩, fun S hS hSw hSu k hk ↦ ?_,
    fun η _ n hn γ hγ ↦ ?_⟩
  · obtain ⟨-, ξ, -, n, -, v, -, h, -⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, _, h⟩
  · obtain ⟨-, ξ, -, n, hn, v, hv, he, -⟩ := ZFSet.mem_sep.mp h
    obtain ⟨-, ξ', -, n', hn', v', hv', he', -⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    obtain ⟨v', rfl⟩ := mem_omega_iff.mp hv'
    rw [(hfV.mp h).2.2.unique (hfV.mp h').2.2]
  · -- one condition and one level serve uncountably many members of the set
    obtain ⟨E, hE, hEm, hES⟩ := exists_nat_table M hG hS (Z := w) aleph1In_mem
    have hEN : ∃ E' : ZFSet.{u} → ℕ → Prop, Definable2 N (fun ξ n ↦ E' ξ (de ℕ n)) ∧
        ∀ ξ ∈ w, ∀ n, E' ξ n ↔ E ξ n := by
      let T := ZFSet.pairSep (fun ξ n ↦ E ξ (de ℕ n)) w ZFSet.omega
      have hT : T ∈ N := hMN (pairSep_mem hE aleph1In_mem omega_mem)
      refine ⟨fun ξ n ↦ ZFSet.pair ξ (en n) ∈ T, ?_, fun ξ hξ n ↦ ?_⟩
      · have h : Definable2 N (fun ξ x ↦ ∃ y ∈ (ZFSet.omega : ZFSet.{u}), de ℕ y = de ℕ x ∧
            ZFSet.pair ξ y ∈ T) := by tvdef
        exact h.of_iff fun ρ _ ↦ ⟨fun ⟨y, hy, h, h'⟩ ↦ by
          change ZFSet.pair _ (en _) ∈ T
          rwa [← h, en_de hy], fun h ↦ ⟨_, en_mem_omega _, by simp, h⟩⟩
      · refine (pair_mem_pairSep.trans ?_ :)
        simp [show ξ ∈ w from hξ, en_mem_omega]
    obtain ⟨E', hE', hEE⟩ := hEN
    have hSc : ¬ IsCountableIn N S := fun hc ↦ by
      obtain ⟨δ, hδ, h⟩ := exists_bound_of_isCountableIn_aleph1 (M := N) hS (h1.symm ▸ hSw) hc
      obtain ⟨ξ, hξ, h'⟩ := hSu δ (h1 ▸ hδ)
      exact ZFSet.mem_asymm h' (h ξ hξ)
    obtain ⟨c, hUN, hUc⟩ := exists_uncountable_piece (M := N) hS hSc
      (Q := fun ξ c ↦ ∃ p l, c = Nat.pair p l ∧ p ∈ nums G ∧ E' ξ p ∧ L' ξ l) (by
        have hn {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term N a) :
            DefinablePred N (fun ρ ↦ a ρ ∈ nums G) := Term.mem ha (.const hnums)
        have hE'' {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm N t)
            (ha : FilterMiller.Term N a) : DefinablePred N (fun ρ ↦ E' (t ρ) (a ρ)) :=
          mixed hE' ht ha
        have hL'' {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm N t)
            (ha : FilterMiller.Term N a) : DefinablePred N (fun ρ ↦ L' (t ρ) (a ρ)) :=
          mixed hL' ht ha
        tvdef [hn, hE'', hL'']) fun ξ hξ ↦ by
          obtain ⟨p, hp, h⟩ := (hES ξ (hSw hξ)).mp hξ
          obtain ⟨l, hl⟩ := hLe ξ (hSw hξ)
          exact ⟨_, p, l, rfl, hp, (hEE ξ (hSw hξ) p).mpr h, (hLL ξ (hSw hξ) l).mpr hl⟩
    have hUi := infinite_of_uncountable hUN hUc
    obtain ⟨p, l, hpl, hp⟩ : ∃ p l, c = Nat.pair p l ∧ p ∈ nums G := by
      obtain ⟨ξ, hξ⟩ := hUi.nonempty
      obtain ⟨-, p, l, h, hp, -⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨p, l, h, hp⟩
    let ι := hUi.natEmbedding
    have hι (i : ℕ) : (ι i : ZFSet.{u}) ∈ w ∧ E (ι i) p ∧ L (ι i) l := by
      obtain ⟨hS', p', l', h, -, h2, h3⟩ := ZFSet.mem_sep.mp (ι i).property
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (hpl.symm.trans h)
      exact ⟨hSw hS', (hEE _ (hSw hS') _).mp h2, (hLL _ (hSw hS') _).mp h3⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hE'' {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a : (ℕ → ZFSet.{u}) → ℕ}
        (ht : DefTerm M.carrier t) (ha : FilterMiller.Term M.carrier a) :
        DefinablePred M.carrier (fun ρ ↦ E (t ρ) (a ρ)) := mixed hE ht ha
    have hL'' {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a : (ℕ → ZFSet.{u}) → ℕ}
        (ht : DefTerm M.carrier t) (ha : FilterMiller.Term M.carrier a) :
        DefinablePred M.carrier (fun ρ ↦ L (t ρ) (a ρ)) := mixed hL ht ha
    obtain ⟨r, hr, -, n, hkn, hln, hv⟩ := meets_nat hG (p := p) (Φ := fun r ↦
        ∃ n, k < n ∧ l ≤ n ∧ ∀ v, v < n → ∃ ξ ∈ aleph1In M.carrier,
          E ξ r ∧ L ξ l ∧ Decides r (X ξ) n v) (by tvdef [hE'', hL'', def_decides hX]) hp
      fun q hq ↦ by
        obtain ⟨r, hr, h⟩ := exists_decides q (n := k + 1 + l + len q) (by omega)
          (fun i ↦ X (ι i)) fun i _ i' _ hne he ↦
            hne (ι.injective (Subtype.ext (hXi _ (hι i).1 _ (hι i').1 he)))
        exact ⟨r, hr, _, by omega, by omega, fun v hv ↦
          ⟨_, (hι v).1, hEm _ _ _ (hr.trans hq) (hι v).2.1, (hι v).2.2, h v hv⟩⟩
    refine ⟨_, zfNat_mem_omega n, zfNat_mem_iff.mpr hkn, fun v hvn ↦ ?_⟩
    obtain ⟨v, hvn', rfl⟩ := mem_zfNat_nat_iff.mp hvn
    obtain ⟨ξ, hξ, h2, h3, h4⟩ := hv v hvn'
    exact ⟨ξ, (hES ξ hξ).mpr ⟨r, hr, h2⟩, hfV.mpr ⟨hξ, ⟨l, hln, (hLL ξ hξ l).mpr h3⟩,
      hXX ξ hξ ▸ h4.finds hG hr⟩⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨ξ, hξ, hγξ, hl⟩ := hLr n γ hγ
    refine ⟨ξ, hξ, hγξ, fun m hm v hv h ↦ ?_⟩
    obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp hm
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    obtain ⟨-, ⟨l, hl', h⟩, -⟩ := hfV.mp h
    have := hLu ξ _ _ ((hLL ξ hξ l).mp h) hl
    omega

end TopologyByExample.Forcing.Filling
