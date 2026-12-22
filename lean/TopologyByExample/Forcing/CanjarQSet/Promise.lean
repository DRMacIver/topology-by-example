/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Labelled
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Proper.Laver
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.CanjarIteration.Step

/-!
# Promises with labels

Let `C` enumerate the codes for families of relations between finite sets of natural numbers and
pairs of natural numbers, where the members of a family are given by labels. A set `A` of natural
numbers meets the relation with index `γ` and label `y` if the subsets of `A` are related to pairs
`(n, v)` with arbitrarily large `n`. It keeps the promise `ρ` for this relation if in addition `v`
can be taken below the function with index `ρ`.

A set of requirements is consistent if in every finite partition of `ω` one piece is unbounded and
meets all requirements. The main result says that one `ρ` can be promised for the relations with
index `γ` and all labels simultaneously. Whether each piece of a partition of `L` misses one of
finitely many given requirements depends only on finitely many conditions on the labels. So for
each of the countably many possible shapes one obtains a code in the model, and an unbounded family
with labels gives a function which works for all labels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

/-- Every label codes a sequence of labels, the terms depend continuously on the label, and every
finite sequence of labels is coded. -/
structure Sections (N : Set ZFSet.{u}) (Z F p : ZFSet.{u}) : Prop where
  /-- The relation between labels and their terms belongs to the model. -/
  mem : p ∈ N
  /-- The terms depend continuously on the label. -/
  cont : ∀ w ∈ Z, ∀ i ∈ ZFSet.omega.{u}, ∀ y, ZFSet.pair w (ZFSet.pair i y) ∈ p → ∀ U ∈ F,
    (∀ k ∈ U, k ∉ y) → ∃ V ∈ F, (∀ k ∈ V, k ∉ w) ∧ ∀ w' ∈ Z, (∀ k ∈ V, k ∉ w') → ∃ y' ∈ Z,
      ZFSet.pair w' (ZFSet.pair i y') ∈ p ∧ ∀ k ∈ U, k ∉ y'
  /-- The terms are unique. -/
  unique : ∀ w i y y', ZFSet.pair w (ZFSet.pair i y) ∈ p → ZFSet.pair w (ZFSet.pair i y') ∈ p →
    y = y'
  /-- Every finite sequence is coded. -/
  tuple : ∀ (k : ℕ) (y : ℕ → ZFSet.{u}), (∀ i < k, y i ∈ Z) →
    ∃ w ∈ Z, ∀ i < k, ZFSet.pair w (ZFSet.pair (zfNat i) (y i)) ∈ p

/-- The sets used in the construction of the ultrafilter. -/
structure Frame where
  /-- The index set. -/
  O : ZFSet.{u}
  /-- The family of functions. -/
  B : ZFSet.{u}
  /-- The labels. -/
  Z : ZFSet.{u}
  /-- The finite sets which give neighbourhoods of labels. -/
  F : ZFSet.{u}
  /-- The finite sets of natural numbers. -/
  S : ZFSet.{u}
  /-- The enumeration of the codes. -/
  C : ZFSet.{u}
  /-- The terms of the labels. -/
  p : ZFSet.{u}

namespace Frame

/-- The properties of the sets used in the construction. -/
structure In (d : Frame.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] : Prop where
  /-- The index set is `ω₁`. -/
  index : d.O = aleph1In N
  /-- The family belongs to the model. -/
  B : d.B ∈ N
  /-- The set of labels belongs to the model. -/
  Z : d.Z ∈ N
  /-- The set of neighbourhoods belongs to the model. -/
  F : d.F ∈ N
  /-- The set of finite sets belongs to the model. -/
  S : d.S ∈ N
  /-- The enumeration belongs to the model. -/
  C : d.C ∈ N
  /-- Labels code sequences of labels. -/
  p : Sections N d.Z d.F d.p
  /-- The empty set gives a neighbourhood. -/
  zero_finite : ∅ ∈ d.F
  /-- The empty set is a label. -/
  zero_label : ∅ ∈ d.Z
  /-- Intersections of neighbourhoods are neighbourhoods. -/
  union : ∀ U ∈ d.F, ∀ V ∈ d.F, U ∪ V ∈ d.F
  /-- The finite sets are those of the ambient universe. -/
  finite : ∀ t, t ∈ d.S ↔ t ⊆ ZFSet.omega ∧ Set.Finite {x | x ∈ t}
  /-- Every code of the model is enumerated. -/
  codes : ∀ D ∈ N, D ⊆ ZFSet.prod d.S (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega d.F)) →
    ∃ γ ∈ d.O, ∀ x, ZFSet.pair γ x ∈ d.C ↔ x ∈ D
  /-- The family is increasing. -/
  increasing : Increasing d.O d.B
  /-- The family is unbounded with labels. -/
  unbounded : LabelledUnbounded N d.O d.B d.Z d.F
  /-- The sections are the sets below functions. -/
  down : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ d.B →
    ZFSet.pair ξ (ZFSet.pair n w) ∈ d.B
  /-- The functions are monotone. -/
  mono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ d.B →
    ZFSet.pair ξ (ZFSet.pair k v) ∈ d.B

variable (d : Frame.{u})

/-- The set `t` and the pair `(n, v)` are in the relation with index `γ` and label `y`. -/
@[expose] def Rel (γ y t n v : ZFSet.{u}) : Prop :=
  ∃ U ∈ d.F, (∀ k ∈ U, k ∉ y) ∧ ZFSet.pair γ (ZFSet.pair t (ZFSet.pair n (ZFSet.pair v U))) ∈ d.C

/-- The number `v` is below the function with index `o` at `n`. The index `d.O` stands for the
absence of a bound. -/
@[expose] def Cap (o n v : ZFSet.{u}) : Prop :=
  o = d.O ∨ ZFSet.pair o (ZFSet.pair n v) ∈ d.B

/-- The set `A` meets a relation beyond `m`, with values below the function with index `o`. -/
@[expose] def Meets (γ y o m A : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ t ∈ d.S, t ⊆ A ∧ ∃ v ∈ ZFSet.omega.{u},
    d.Rel γ y t n v ∧ d.Cap o n v

/-- The set `A` is bounded or misses a requirement in `Φ`. -/
@[expose] def Fails (Φ A : ZFSet.{u}) : Prop :=
  (∃ m ∈ ZFSet.omega.{u}, ∀ k ∈ A, k ∈ m) ∨ ∃ γ ∈ d.O, ∃ y ∈ d.Z, ∃ o ∈ insert d.O d.O,
    ZFSet.pair (ZFSet.pair γ y) o ∈ Φ ∧ ∃ m ∈ ZFSet.omega.{u}, ¬ d.Meets γ y o m A

/-- Every finite partition of `ω` has a piece which does not fail. -/
@[expose] def Consistent (N : Set ZFSet.{u}) (Φ : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ∀ h ∈ N, ZFSet.IsFunc ZFSet.omega k h → ∃ j ∈ k, ∃ A ∈ N,
    A ⊆ ZFSet.omega ∧ (∀ x ∈ ZFSet.omega.{u}, x ∈ A ↔ ZFSet.pair x j ∈ h) ∧ ¬ d.Fails Φ A

variable {d} {N : Set ZFSet.{u}} [TransitiveModel N] {γ y o m m' A A' Φ Ψ : ZFSet.{u}}

/-- Larger sets meet more relations. -/
theorem Meets.mono (h : d.Meets γ y o m A) (hA : A ⊆ A') : d.Meets γ y o m A' := by
  obtain ⟨n, hn, hm, t, ht, htA, h⟩ := h
  exact ⟨n, hn, hm, t, ht, htA.trans hA, h⟩

/-- The bound `m` may be decreased. -/
theorem Meets.anti (h : d.Meets γ y o m' A) (hm : m ⊆ m') : d.Meets γ y o m A := by
  obtain ⟨n, hn, hm', h⟩ := h
  exact ⟨n, hn, hm.trans hm', h⟩

/-- A set which keeps a promise meets the relation. -/
theorem Meets.top (h : d.Meets γ y o m A) : d.Meets γ y d.O m A := by
  obtain ⟨n, hn, hm, t, ht, htA, v, hv, h, -⟩ := h
  exact ⟨n, hn, hm, t, ht, htA, v, hv, h, .inl rfl⟩

/-- Smaller sets fail. -/
theorem Fails.anti (h : d.Fails Φ A) (hA : A' ⊆ A) : d.Fails Φ A' := by
  obtain ⟨m, hm, h⟩ | ⟨γ, hγ, y, hy, o, ho, hΦ, m, hm, h⟩ := h
  · exact .inl ⟨m, hm, fun k hk ↦ h k (hA hk)⟩
  · exact .inr ⟨γ, hγ, y, hy, o, ho, hΦ, m, hm, fun hk ↦ h (hk.mono hA)⟩

/-- If a set fails for `Φ` and every requirement in `Φ` is implied by one in `Ψ`, then it fails
for `Ψ`. -/
theorem Fails.imp (h : d.Fails Φ A) (hΦ : ∀ γ ∈ d.O, ∀ y ∈ d.Z, ∀ o ∈ insert d.O d.O,
    ZFSet.pair (ZFSet.pair γ y) o ∈ Φ → ∃ o' ∈ insert d.O d.O,
      ZFSet.pair (ZFSet.pair γ y) o' ∈ Ψ ∧ (o' = o ∨ o = d.O)) : d.Fails Ψ A := by
  refine h.imp_right fun ⟨γ, hγ, y, hy, o, ho, h, m, hm, hno⟩ ↦ ?_
  obtain ⟨o', ho', h', rfl | rfl⟩ := hΦ γ hγ y hy o ho h
  · exact ⟨γ, hγ, y, hy, o', ho', h', m, hm, hno⟩
  · exact ⟨γ, hγ, y, hy, o', ho', h', m, hm, fun h ↦ hno h.top⟩

omit [TransitiveModel N] in
/-- Consistency passes to weaker sets of requirements. -/
theorem Consistent.imp (h : d.Consistent N Ψ) (hΦ : ∀ γ ∈ d.O, ∀ y ∈ d.Z, ∀ o ∈ insert d.O d.O,
    ZFSet.pair (ZFSet.pair γ y) o ∈ Φ → ∃ o' ∈ insert d.O d.O,
      ZFSet.pair (ZFSet.pair γ y) o' ∈ Ψ ∧ (o' = o ∨ o = d.O)) : d.Consistent N Φ := by
  intro k hk g hg hgf
  obtain ⟨j, hj, A, hA, hAω, hAg, hf⟩ := h k hk g hg hgf
  exact ⟨j, hj, A, hA, hAω, hAg, fun h ↦ hf (h.imp hΦ)⟩

/-- The set `t` and the pair `(n, v)` witness the requirement with number `σ(i)` beyond `m`.
The label of this requirement is the term `i` of `w`, and `j` numbers the pairs of an index and a
bound. -/
private def Hit (d : Frame.{u}) (j σ m w i t n v : ZFSet.{u}) : Prop :=
  m ⊆ n ∧ ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair i c ∈ σ ∧ ∃ γ ∈ d.O, ∃ o ∈ insert d.O d.O,
    ZFSet.pair (ZFSet.pair γ o) c ∈ j ∧ ∃ y ∈ d.Z, ZFSet.pair w (ZFSet.pair i y) ∈ d.p ∧
      d.Rel γ y t n v ∧ d.Cap o n v

/-- In every partition of `L` some piece meets its requirement. -/
private def Bound (d : Frame.{u}) (N : Set ZFSet.{u}) (j σ m L w : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k ZFSet.omega σ → ∀ h ∈ N, ZFSet.IsFunc ZFSet.omega k h →
    ∃ i ∈ k, ∃ t ∈ d.S, (∀ x ∈ t, x ∈ L ∧ ZFSet.pair x i ∈ h) ∧ ∃ n ∈ L, ∃ v ∈ L,
      Hit d j σ m w i t n v

private theorem Hit.cont (hd : d.In N) {j σ w i t n v : ZFSet.{u}} (hw : w ∈ d.Z)
    (hi : i ∈ ZFSet.omega) (h : Hit d j σ m w i t n v) : ∃ V ∈ d.F, (∀ k ∈ V, k ∉ w) ∧
      ∀ w' ∈ d.Z, (∀ k ∈ V, k ∉ w') → Hit d j σ m w' i t n v := by
  obtain ⟨hmn, c, hc, hic, γ, hγ, o, ho, hj, y, hy, hwy, ⟨U, hU, hUy, hUC⟩, hcap⟩ := h
  obtain ⟨V, hV, hVw, h⟩ := hd.p.cont w hw i hi y hwy U hU hUy
  refine ⟨V, hV, hVw, fun w' hw' hVw' ↦ ?_⟩
  obtain ⟨y', hy', hwy', hUy'⟩ := h w' hw' hVw'
  exact ⟨hmn, c, hc, hic, γ, hγ, o, ho, hj, y', hy', hwy', ⟨U, hU, hUy', hUC⟩, hcap⟩

omit [TransitiveModel N] in
private theorem finite_subsets {L : ZFSet.{u}} (hL : Set.Finite {x | x ∈ L}) :
    Set.Finite {t : ZFSet.{u} | t ⊆ L} := by
  refine (hL.finite_subsets.preimage (f := fun t : ZFSet.{u} ↦ {x | x ∈ t})
    fun a _ b _ h ↦ ?_).subset fun t ht x hx ↦ ht hx
  exact ZFSet.ext fun x ↦ Set.ext_iff.mp h x

private theorem finite_zfNat (n : ℕ) : Set.Finite {x | x ∈ zfNat.{u} n} := by
  refine ((Finset.range n).finite_toSet.image zfNat.{u}).subset fun x hx ↦ ?_
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
  exact ⟨i, by simpa using zfNat_mem_iff.mp hx, rfl⟩

/-- Finitely many open conditions on a label hold on a common neighbourhood. -/
private theorem exists_common (hd : d.In N) {ι : Type*} {J : Set ι} (hJ : J.Finite)
    {P : ι → ZFSet.{u} → Prop} {w : ZFSet.{u}} (h : ∀ x ∈ J, P x w → ∃ V ∈ d.F, (∀ k ∈ V, k ∉ w) ∧
      ∀ w' ∈ d.Z, (∀ k ∈ V, k ∉ w') → P x w') : ∃ V ∈ d.F, (∀ k ∈ V, k ∉ w) ∧
        ∀ w' ∈ d.Z, (∀ k ∈ V, k ∉ w') → ∀ x ∈ J, P x w → P x w' := by
  induction J, hJ using Set.Finite.induction_on with
  | empty => exact ⟨∅, hd.zero_finite, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ _ h ↦ h.elim⟩
  | @insert a J _ _ ih =>
    obtain ⟨V, hV, hVw, hs⟩ := ih fun x hx ↦ h x (Set.mem_insert_of_mem _ hx)
    by_cases ha : P a w
    · obtain ⟨V', hV', hVw', hs'⟩ := h a (Set.mem_insert _ _) ha
      refine ⟨V ∪ V', hd.union V hV V' hV', fun k hk ↦ (ZFSet.mem_union.mp hk).elim (hVw k)
        (hVw' k), fun w' hw' hk x hx hP ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hx with rfl | hx
      · exact hs' w' hw' fun k h ↦ hk k (ZFSet.mem_union.mpr (.inr h))
      · exact hs w' hw' (fun k h ↦ hk k (ZFSet.mem_union.mpr (.inl h))) x hx hP
    · refine ⟨V, hV, hVw, fun w' hw' hk x hx hP ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hx with rfl | hx
      · exact (ha hP).elim
      · exact hs w' hw' hk x hx hP

/-- The property `Bound` holds on a neighbourhood of the label. -/
private theorem Bound.cont (hd : d.In N) {j σ L w : ZFSet.{u}} (hw : w ∈ d.Z)
    (hL : L ∈ ZFSet.omega) (hσ : σ ∈ finSeqs ZFSet.omega) (h : Bound d N j σ m L w) :
    ∃ V ∈ d.F, (∀ k ∈ V, k ∉ w) ∧ ∀ w' ∈ d.Z, (∀ k ∈ V, k ∉ w') → Bound d N j σ m L w' := by
  obtain ⟨k, hk, hkσ⟩ := mem_finSeqs.mp hσ
  obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
  have hLf := finite_zfNat.{u} L
  have hkf : Set.Finite {x | x ∈ k} := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact finite_zfNat k
  obtain ⟨V, hV, hVw, hs⟩ := exists_common hd
    (P := fun x w ↦ Hit d j σ m w x.1 x.2.1 x.2.2.1 x.2.2.2)
    (hkf.prod ((finite_subsets hLf).prod (hLf.prod hLf))) (w := w) fun x hx hP ↦
      hP.cont hd hw (isOrdinal_omega.isTransitive _ hk hx.1)
  refine ⟨V, hV, hVw, fun w' hw' hVw' k' hk' hkσ' g hg hgf ↦ ?_⟩
  obtain rfl : k' = k := (dom_eq_of_isFunc hkσ').symm.trans (dom_eq_of_isFunc hkσ)
  obtain ⟨i, hi, t, ht, htL, n, hn, v, hv, hh⟩ := h k' hk' hkσ' g hg hgf
  exact ⟨i, hi, t, ht, htL, n, hn, v, hv, hs w' hw' hVw' (i, t, n, v)
    ⟨hi, fun x hx ↦ (htL x hx).1, hn, hv⟩ hh⟩

/-- If the pieces which do not fail meet all the listed requirements, then by compactness the bound
exists for all `m`. -/
private theorem exists_bound (hd : d.In N) {V : ZFSet.{u}} (hV : IsPPointIn N V)
    {j σ w : ZFSet.{u}} (hj : j ∈ N) (hσ : σ ∈ finSeqs ZFSet.omega) (hw : w ∈ d.Z)
    (hΦ : d.Consistent N Φ) (hσΦ : ∀ i, i ∈ dom σ → ∀ A, A ⊆ ZFSet.omega → ¬ d.Fails Φ A →
      ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair i c ∈ σ ∧ ∃ γ ∈ d.O, ∃ o ∈ insert d.O d.O,
        ZFSet.pair (ZFSet.pair γ o) c ∈ j ∧ ∃ y ∈ d.Z, ZFSet.pair w (ZFSet.pair i y) ∈ d.p ∧
          ∀ m ∈ ZFSet.omega, d.Meets γ y o m A) (hm : m ∈ ZFSet.omega) :
    ∃ L ∈ ZFSet.omega.{u}, Bound d N j σ m L w := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : d.O ∈ N := hd.index ▸ aleph1In_mem
  obtain ⟨hB, hZ, hF, hS, hC, hp⟩ := And.intro hd.B (And.intro hd.Z (And.intro hd.F
    (And.intro hd.S (And.intro hd.C hd.p.mem))))
  have hσN := trans (finSeqs_mem_of_mem hω) hσ
  have hwN := trans hZ hw
  have hmN := trans hω hm
  obtain ⟨k, hk, hkσ⟩ := mem_finSeqs.mp hσ
  have hdσ := dom_eq_of_isFunc hkσ
  have hkN := trans hω hk
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  by_contra! hno
  obtain ⟨H, hH, hHf, hHs⟩ := exists_selector_of_definable (I := ZFSet.omega)
    (B := funsIn N ZFSet.omega (zfNat k)) (P := fun L h ↦ ¬ ∃ i ∈ zfNat k, ∃ t ∈ d.S,
      (∀ x ∈ t, x ∈ L ∧ ZFSet.pair x i ∈ h) ∧ ∃ n ∈ L, ∃ v ∈ L, Hit d j σ m w i t n v)
    hω (funsIn_mem hω hkN) (by
      unfold Definable2 Hit Rel Cap
      definable_terms) fun L hL ↦ by
      have := hno L hL
      unfold Bound at this
      push Not at this
      obtain ⟨k', hk', hkσ', h, hh, hhf, hb⟩ := this
      obtain rfl : k' = zfNat k := (dom_eq_of_isFunc hkσ').symm.trans hdσ
      refine ⟨h, (mem_funsIn hω hkN).mpr ⟨hh, hhf⟩, ?_⟩
      rintro ⟨i, hi, t, ht, htL, n, hn, v, hv, hh⟩
      exact hb i hi t ht htL n hn v hv hh
  obtain ⟨h, hh, hhf, hlim⟩ := exists_limit hV k hH hHf
  obtain ⟨i, hi, A, hA, hAω, hAh, hf⟩ := hΦ _ hk h hh hhf
  obtain ⟨c, hc, hic, γ, hγ, o, ho, hjc, y, hy, hwy, hmeet⟩ := hσΦ i (hdσ.symm ▸ hi) A hAω hf
  obtain ⟨n, hn, hmn, t, ht, htA, v, hv, hrel, hcap⟩ := hmeet m hm
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
  obtain ⟨htω, htf⟩ := (hd.finite t).mp ht
  obtain ⟨b, hb⟩ := (htf.preimage (f := zfNat.{u})
    (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
  obtain ⟨L, hbL, hL⟩ := hlim (max (b + 1) (max (n + 1) (v + 1)))
  have h1 : b + 1 ≤ L := (le_max_left _ _).trans hbL
  have h2 : n + 1 ≤ L := ((le_max_left _ _).trans (le_max_right _ _)).trans hbL
  have h3 : v + 1 ≤ L := ((le_max_right _ _).trans (le_max_right _ _)).trans hbL
  refine hHs _ (zfNat_mem_omega L) ⟨i, hi, t, ht, fun x hx ↦ ?_, _, zfNat_mem_iff.mpr h2, _,
    zfNat_mem_iff.mpr h3, hmn, c, hc, hic, γ, hγ, o, ho, hjc, y, hy, hwy, hrel, hcap⟩
  obtain ⟨x, rfl⟩ := mem_omega_iff.mp (htω hx)
  have hxb : x ≤ b := hb hx
  exact ⟨zfNat_mem_iff.mpr (by omega), hL _ (zfNat_mem_iff.mpr (lt_of_lt_of_le
    (Nat.lt_succ_of_le hxb) (le_max_left _ _))) i ((hAh _ (htω hx)).mp (htA hx))⟩

/-- For countably many shapes one function of the family is above all bounds infinitely often. -/
private theorem exists_uniform (hd : d.In N) {j : ZFSet.{u}} (hj : j ∈ N) :
    ∃ ρ ∈ d.O, ∀ σ ∈ finSeqs ZFSet.omega.{u}, ∀ w ∈ d.Z,
      (∀ m ∈ ZFSet.omega.{u}, ∃ L ∈ ZFSet.omega.{u}, Bound d N j σ m L w) →
        Hits d.B ρ fun m L ↦ Bound d N j σ m L w := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : d.O ∈ N := hd.index ▸ aleph1In_mem
  obtain ⟨hB, hZ, hF, hS, hC, hp⟩ := And.intro hd.B (And.intro hd.Z (And.intro hd.F
    (And.intro hd.S (And.intro hd.C hd.p.mem))))
  have hSω := finSeqs_mem_of_mem (M := N) hω
  obtain ⟨ρ, hρ, h⟩ := exists_countable_bound hSω isCountableIn_finSeqs_omega
    (R := fun σ ρ ↦ ∀ w ∈ d.Z,
      (∀ m ∈ ZFSet.omega.{u}, ∃ L ∈ ZFSet.omega.{u}, Bound d N j σ m L w) →
        Hits d.B ρ fun m L ↦ Bound d N j σ m L w) (by
      unfold Definable2 Hits Bound Hit Rel Cap
      definable_terms) fun σ hσ ↦ by
      have hσN := trans hSω hσ
      let D := ZFSet.sep (fun x ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ L ∈ ZFSet.omega.{u}, ∃ V ∈ d.F,
        x = ZFSet.pair m (ZFSet.pair L V) ∧ ∀ w ∈ d.Z, (∀ k ∈ V, k ∉ w) → Bound d N j σ m L w)
          (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega d.F))
      have hD : D ∈ N := by
        refine sep_mem' (prod_mem hω (prod_mem hω hF)) ?_
        unfold Bound Hit Rel Cap
        definable_terms
      have hAt {w m L : ZFSet.{u}} (hw : w ∈ d.Z) (hm : m ∈ ZFSet.omega.{u})
          (hL : L ∈ ZFSet.omega.{u}) : At d.F D w m L ↔ Bound d N j σ m L w := by
        constructor
        · rintro ⟨V, hV, hVw, h⟩
          obtain ⟨-, m', -, L', -, V', -, he, h⟩ := ZFSet.mem_sep.mp h
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
          obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
          subst h1 h2 h3
          exact h w hw hVw
        · intro h
          obtain ⟨V, hV, hVw, h⟩ := h.cont hd hw hL hσ
          exact ⟨V, hV, hVw, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hm, ZFSet.pair_mem_prod.mpr ⟨hL, hV⟩⟩, m, hm, L, hL, V, hV, rfl, h⟩⟩
      obtain ⟨ρ, hρ, h⟩ := hd.unbounded D hD
      refine ⟨ρ, hd.index ▸ hρ, fun w hw ht m hm ↦ ?_⟩
      obtain ⟨n, hn, hmn, L, hL, ha, hB⟩ := h w hw (fun n hn ↦
        let ⟨L, hL, h⟩ := ht n hn; ⟨L, hL, (hAt hw hn hL).mpr h⟩) m hm
      exact ⟨n, hn, hmn, L, hL, (hAt hw hn hL).mp ha, hB⟩
  have hρO : ρ ∈ d.O := hd.index.symm ▸ hρ
  refine ⟨ρ, hρO, fun σ hσ w hw ht ↦ ?_⟩
  obtain ⟨ξ, hξ, h⟩ := h σ hσ
  exact (h w hw ht).up hd.increasing (hd.index.symm ▸ isOrdinal_aleph1In.isTransitive _ hρ hξ)
    hρO hξ

/-- Some index codes the relation between singletons `{n}` and pairs `(n, 0)`. A set meets it when
it is unbounded. -/
private theorem exists_unbounded_code (hd : d.In N) : ∃ γ ∈ d.O, (∀ A ⊆ ZFSet.omega.{u},
    ∀ m ∈ ZFSet.omega.{u}, (∃ x ∈ A, m ⊆ x) → d.Meets γ ∅ d.O m A) ∧
      ∀ y t n v, d.Rel γ y t n v → n ∈ t := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hF := hd.F
  have hS := hd.S
  let D := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega.{u},
    x = ZFSet.pair {n} (ZFSet.pair n (ZFSet.pair ∅ ∅)))
      (ZFSet.prod d.S (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega d.F)))
  have hD : D ∈ N := by
    refine sep_mem' (prod_mem hS (prod_mem hω (prod_mem hω hF))) ?_
    definable_terms
  obtain ⟨γ, hγ, h⟩ := hd.codes D hD ZFSet.sep_subset
  refine ⟨γ, hγ, fun A hA m _ ⟨x, hx, hmx⟩ ↦ ?_, fun y t n v ⟨U, _, _, hr⟩ ↦ ?_⟩
  swap
  · obtain ⟨-, n', -, he⟩ := ZFSet.mem_sep.mp ((h _).mp hr)
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp he').1
  have hs : ({x} : ZFSet.{u}) ∈ d.S := (hd.finite _).mpr ⟨fun z hz ↦
    ZFSet.mem_singleton.mp hz ▸ hA hx, (Set.finite_singleton x).subset fun z hz ↦
      ZFSet.mem_singleton.mp hz⟩
  exact ⟨x, hA hx, hmx, {x}, hs, fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hx, ∅, ZFSet.omega_zero,
    ⟨∅, hd.zero_finite, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, (h _).mpr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨hA hx, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.omega_zero, hd.zero_finite⟩⟩⟩, x, hA hx, rfl⟩)⟩, .inl rfl⟩

/-- **One promise for all labels.** Let `K` be a countable set of pairs of an index and a bound, and
let `γ` be an index. Then some `ρ` can be promised for the relations with index `γ`, for all labels
at which these relations are consistent with requirements whose indices and bounds are in `K`. -/
theorem In.exists_promise (hd : d.In N) {V : ZFSet.{u}} (hV : IsPPointIn N V) {K : ZFSet.{u}}
    (hK : K ∈ N) (hKc : IsCountableIn N K) (hγ : γ ∈ d.O) :
    ∃ ρ ∈ d.O, ∀ Φ Ψ, d.Consistent N Φ → (∀ γ' ∈ d.O, ∀ y ∈ d.Z, ∀ o ∈ insert d.O d.O,
      ZFSet.pair (ZFSet.pair γ' y) o ∈ Ψ →
        (ZFSet.pair (ZFSet.pair γ' y) o ∈ Φ ∧ ZFSet.pair γ' o ∈ K) ∨
          (γ' = γ ∧ o = ρ ∧ ZFSet.pair (ZFSet.pair γ y) d.O ∈ Φ)) → d.Consistent N Ψ := by
  have hO : d.O ∈ N := hd.index ▸ aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨γ₀, hγ₀, hγ₀m, hγ₀r⟩ := exists_unbounded_code hd
  have hOO := ZFSet.mem_insert d.O d.O
  have hpr {a : ZFSet.{u}} (ha : a ∈ d.O) : ZFSet.pair a d.O ∈ N := pair_mem (trans hO ha) hO
  let K' := insert (ZFSet.pair γ₀ d.O) (insert (ZFSet.pair γ d.O) K)
  have hK' : K' ∈ N := insert_mem (hpr hγ₀) (insert_mem (hpr hγ) hK)
  obtain ⟨j, hj, hjf, hji⟩ : IsCountableIn N K' :=
    isCountableIn_insert (hpr hγ₀) (insert_mem (hpr hγ) hK) (isCountableIn_insert (hpr hγ) hK hKc)
  have hjK {x : ZFSet.{u}} (hx : x ∈ K') : ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair x c ∈ j := by
    obtain ⟨c, hc, -⟩ := hjf.2 x hx
    exact ⟨c, (ZFSet.pair_mem_prod.mp (hjf.1 hc)).2, hc⟩
  obtain ⟨ρ, hρ, hh⟩ := exists_uniform hd hj
  refine ⟨ρ, hρ, fun Φ Ψ hΦ hΨ k hk h hhN hhf ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  by_contra! hno
  -- the requirement missed by each piece
  let P (i : ℕ) (x : ZFSet.{u} × ZFSet.{u} × ZFSet.{u}) (c : ZFSet.{u}) (m : ℕ) : Prop :=
    x.1 ∈ d.O ∧ x.2.1 ∈ d.Z ∧ x.2.2 ∈ insert d.O d.O ∧ c ∈ ZFSet.omega.{u} ∧
    ZFSet.pair (ZFSet.pair x.1 x.2.2) c ∈ j ∧
    (∀ A ⊆ ZFSet.omega.{u}, ¬ d.Fails Φ A → ∀ m ∈ ZFSet.omega, d.Meets x.1 x.2.1 x.2.2 m A) ∧
    ∃ o ∈ insert d.O d.O, (o = x.2.2 ∨ (o = ρ ∧ x.2.2 = d.O)) ∧
      ∀ t ∈ d.S, (∀ z ∈ t, ZFSet.pair z (zfNat i) ∈ h) → ∀ n ∈ ZFSet.omega.{u}, zfNat m ⊆ n →
        ∀ v ∈ ZFSet.omega.{u}, d.Rel x.1 x.2.1 t n v → ¬ d.Cap o n v
  have hfail : ∀ i < k, ∃ x c m, P i x c m := by
    intro i hi
    have hiN := trans hω (zfNat_mem_omega i)
    have hsub : ZFSet.sep (fun x ↦ ZFSet.pair x (zfNat i) ∈ h) ZFSet.omega ⊆ ZFSet.omega :=
      ZFSet.sep_subset
    have key {γ' y o m : ZFSet.{u}} (hno : ¬ d.Meets γ' y o m
        (ZFSet.sep (fun x ↦ ZFSet.pair x (zfNat i) ∈ h) ZFSet.omega)) : ∀ t ∈ d.S,
        (∀ z ∈ t, ZFSet.pair z (zfNat i) ∈ h) → ∀ n ∈ ZFSet.omega.{u}, m ⊆ n →
          ∀ v ∈ ZFSet.omega.{u}, d.Rel γ' y t n v → ¬ d.Cap o n v :=
      fun t ht hth n hn hmn v hv hr hc ↦ hno ⟨n, hn, hmn, t, ht,
        fun z hz ↦ ZFSet.mem_sep.mpr ⟨((hd.finite t).mp ht).1 hz, hth z hz⟩,
        v, hv, hr, hc⟩
    rcases hno _ (zfNat_mem_iff.mpr hi) _ (fibre_mem hhN hiN) hsub
      (fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)) with
        ⟨m, hm, hb⟩ | ⟨γ', hγ', y, hy, o, ho, hΨo, m, hm, hno⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨c, hc, hcj⟩ := hjK (ZFSet.mem_insert (ZFSet.pair γ₀ d.O) _)
      refine ⟨(γ₀, ∅, d.O), c, m, hγ₀, hd.zero_label, hOO, hc, hcj, fun A hA hf m hm ↦
        hγ₀m A hA m hm ?_, d.O, hOO, .inl rfl, ?_⟩
      · by_contra! hb'
        refine hf (.inl ⟨m, hm, fun x hx ↦ ?_⟩)
        have h := hb' x hx
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        obtain ⟨x, rfl⟩ := mem_omega_iff.mp (hA hx)
        exact zfNat_mem_iff.mpr (not_le.mp fun h' ↦ h (zfNat_subset_iff.mpr h'))
      · intro t ht hth n hn hmn v _ hr _
        have hnt := hγ₀r _ _ _ _ hr
        exact ZFSet.mem_irrefl _ (hmn (hb n (ZFSet.mem_sep.mpr ⟨hn, hth n hnt⟩)))
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      rcases hΨ γ' hγ' y hy o ho hΨo with ⟨hΦo, hoK⟩ | ⟨rfl, rfl, hΦo⟩
      · obtain ⟨c, hc, hcj⟩ := hjK (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hoK))
        refine ⟨(γ', y, o), c, m, hγ', hy, ho, hc, hcj, fun A _ hf m hm ↦ ?_, o, ho, .inl rfl,
          key hno⟩
        by_contra h
        exact hf (.inr ⟨γ', hγ', y, hy, o, ho, hΦo, m, hm, h⟩)
      · obtain ⟨c, hc, hcj⟩ := hjK (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
        refine ⟨(γ', y, d.O), c, m, hγ', hy, hOO, hc, hcj, fun A _ hf m hm ↦ ?_, o, ho,
          .inr ⟨rfl, rfl⟩, key hno⟩
        by_contra h
        exact hf (.inr ⟨γ', hγ', y, hy, _, hOO, hΦo, m, hm, h⟩)
  choose! x c m hP using hfail
  obtain ⟨w, hw, hwy⟩ := hd.p.tuple k (fun i ↦ (x i).2.1) fun i hi ↦ (hP i hi).2.1
  let σ := ZFSet.pairSep (fun a b ↦ ∃ i < k, a = zfNat i ∧ b = c i) (zfNat k) ZFSet.omega
  have hσm {i : ℕ} {b : ZFSet.{u}} (h : ZFSet.pair (zfNat i) b ∈ σ) : b = c i := by
    obtain ⟨-, -, i', -, h1, h2⟩ := Filling.pair_mem_pairSep.mp h
    rw [h2, zfNat_injective h1]
  have hσi {i : ℕ} (hi : i < k) : ZFSet.pair (zfNat i) (c i) ∈ σ :=
    Filling.pair_mem_pairSep.mpr ⟨zfNat_mem_iff.mpr hi, (hP i hi).2.2.2.1, i, hi, rfl, rfl⟩
  have hget {i : ZFSet.{u}} (hi : i ∈ zfNat.{u} k) : ∃ i' < k, i = zfNat i' := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hk hi)
    exact ⟨i, zfNat_mem_iff.mp hi, rfl⟩
  have hσf : ZFSet.IsFunc (zfNat k) ZFSet.omega σ := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨i, hik, rfl⟩ := hget hi
      exact ⟨c i, hσi hik, fun b hb ↦ hσm hb⟩
  have hσ : σ ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr ⟨_, hk, hσf⟩
  have ht := fun m (hm : m ∈ ZFSet.omega.{u}) ↦ exists_bound hd hV hj hσ hw hΦ
    (fun i hi A hA hf ↦ by
    rw [dom_eq_of_isFunc hσf] at hi
    obtain ⟨i, hik, rfl⟩ := hget hi
    obtain ⟨h1, h2, h3, h4, h5, h6, -⟩ := hP i hik
    exact ⟨c i, h4, hσi hik, _, h1, _, h3, h5, _, h2, hwy i hik, h6 A hA hf⟩) hm
  obtain ⟨n, hn, hmn, L, hL, hb, hBL⟩ := hh σ hσ w hw ht _
    (zfNat_mem_omega ((Finset.range k).sup m))
  obtain ⟨i, hi, t, ht', htL, n', hn', v, hv, hnn', c', hc', hic, γ', hγ', o', ho', hjc, y', -,
    hwy', hrel, hcap⟩ := hb _ hk hσf h hhN hhf
  have hnω := isOrdinal_omega.isTransitive _ hL hn'
  have hvω := isOrdinal_omega.isTransitive _ hL hv
  obtain ⟨i, hik, rfl⟩ := hget hi
  obtain rfl := hσm hic
  obtain ⟨-, -, -, -, hcj, -, o, -, ho, hno⟩ := hP i hik
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hji _ (ZFSet.pair_mem_prod.mp (hjf.1 hjc)).1 _
    (ZFSet.pair_mem_prod.mp (hjf.1 hcj)).1 _ hc' hjc hcj)
  subst h1 h2
  obtain rfl := hd.p.unique _ _ _ _ hwy' (hwy i hik)
  have hle : zfNat (m i) ⊆ n' := ((zfNat_subset_iff.mpr (Finset.le_sup
    (Finset.mem_range.mpr hik))).trans hmn).trans hnn'
  refine hno t ht' (fun z hz ↦ (htL z hz).2) n' hnω hle v hvω hrel ?_
  rcases ho with rfl | ⟨rfl, -⟩
  · exact hcap
  · exact .inr (hd.mono _ _ _ _ hnω hnn' (hd.down _ _ _ _ hv hBL))

end Frame

end TopologyByExample.Forcing.CanjarQSet
