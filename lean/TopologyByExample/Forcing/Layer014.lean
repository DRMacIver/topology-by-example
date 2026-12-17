/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer013

/-!
# `TopologyByExample.Forcing.Layer014`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Bridge.Tree
section _Consolidated_001

/-!
# Binary sequences of ordinal length: `ZFSet` functions against integer codes

The forcing library represents a binary sequence of ordinal length `α` as a `ZFSet` function
`t : α → 2` (a set of pairs), with initial segments given by `⊆`. Elsewhere such a sequence is
coded by a function `o.ToType → ℤ` taking the values `-1` and `1` below its length and `0` from
its length on. This file translates between the two codings, for lengths below a fixed ordinal
`o`, along `toZFSetOrderIso`.

## Main definitions

* `binaryCode o t`: the integer code of a `ZFSet` binary sequence `t`.
* `binaryDecode o h f`: the `ZFSet` binary sequence of length `h` whose code is `f`.

## Main results

* `binaryCode_eq_zero_iff`, `binaryCode_of_lt`: the code of a sequence of length `h` vanishes
  exactly from `h` on, and is `±1` below `h`.
* `binaryCode_binaryDecode`: decoding then coding is the identity on codes.
* `subset_iff_binaryCode`: inclusion of sequences is extension of codes.
* `eq_of_binaryCode_eq_of_lt`: two sequences of the same length with the same code are equal.
* `isFunc_sep_restrict`, `isFunc_insert_pair`, `binaryCode_insert_pair_self`: restriction to an
  initial segment and one-letter extension.
* `toZFSetOrderIso_eq_insert_of_covBy`: an immediate successor corresponds to `insert x x`.
* `card_le_aleph0_iff_countable`: a `ZFSet` has cardinality at most `ℵ₀` iff its set of elements
  is countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

variable {o : Ordinal.{u}}

/-! ### Preliminaries -/

/-- The elements of the von Neumann `2` are `0` and `1`. -/
theorem mem_zfNat_two {x : ZFSet.{u}} : x ∈ zfNat.{u} 2 ↔ x = zfNat 0 ∨ x = zfNat 1 := by
  change x ∈ insert (zfNat.{u} 1) (zfNat.{u} 1) ↔ _
  rw [ZFSet.mem_insert_iff]
  change _ ∨ x ∈ insert (zfNat.{u} 0) (zfNat.{u} 0) ↔ _
  rw [ZFSet.mem_insert_iff]
  change x = zfNat 1 ∨ x = zfNat 0 ∨ x ∈ (∅ : ZFSet.{u}) ↔ _
  simp only [ZFSet.notMem_empty, or_false]
  exact or_comm

theorem zfNat_zero_ne_zfNat_one : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by
  have := zfNat_injective h
  omega

/-- A `ZFSet` has cardinality at most `ℵ₀` iff its set of elements is countable. -/
theorem card_le_aleph0_iff_countable {A : ZFSet.{u}} :
    ZFSet.card A ≤ ℵ₀ ↔ (A : Set ZFSet.{u}).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable]
  change _ ↔ #A ≤ ℵ₀
  rw [ZFSet.cardinalMk_coe_sort, Cardinal.lift_le_aleph0]

/-- The von Neumann ordinal of an immediate successor `b` of `a` is `insert x x`, where `x` is
the von Neumann ordinal of `a`. -/
theorem toZFSetOrderIso_eq_insert_of_covBy {a b : o.ToType} (h : a ⋖ b) :
    (toZFSetOrderIso o b : ZFSet.{u}) =
      insert (toZFSetOrderIso o a : ZFSet.{u}) (toZFSetOrderIso o a : ZFSet.{u}) := by
  ext x
  rw [ZFSet.mem_insert_iff, mem_toZFSetOrderIso_iff, mem_toZFSetOrderIso_iff]
  constructor
  · rintro ⟨c, hc, rfl⟩
    rcases (h.le_of_lt hc).lt_or_eq with hca | rfl
    · exact Or.inr ⟨c, hca, rfl⟩
    · exact Or.inl rfl
  · rintro (rfl | ⟨c, hc, rfl⟩)
    · exact ⟨a, h.lt, rfl⟩
    · exact ⟨c, hc.trans h.lt, rfl⟩

/-! ### Codes -/

open Classical in
/-- The integer code of a `ZFSet` binary sequence `t`: at a position of its domain, `1` if `t`
takes the value `1` there and `-1` otherwise; outside its domain, `0`. -/
def binaryCode (o : Ordinal.{u}) (t : ZFSet.{u}) (a : o.ToType) : ℤ :=
  if (toZFSetOrderIso o a : ZFSet.{u}) ∈ dom t then
    if apply t (toZFSetOrderIso o a) = zfNat 1 then 1 else -1
  else 0

variable {h k a : o.ToType} {t s : ZFSet.{u}}

open scoped Classical in
theorem binaryCode_of_lt (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (ha : a < h) :
    binaryCode o t a = if apply t (toZFSetOrderIso o a) = zfNat 1 then 1 else -1 := by
  classical
  rw [binaryCode, dom_eq_of_isFunc ht]
  exact ite_eq_left_of_eq_true _ _ (eq_true (toZFSetOrderIso_mem_iff.2 ha))

theorem binaryCode_of_le (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (ha : h ≤ a) :
    binaryCode o t a = 0 := by
  classical
  rw [binaryCode, dom_eq_of_isFunc ht]
  exact ite_eq_right_of_eq_false _ _ (eq_false fun hm => (toZFSetOrderIso_mem_iff.1 hm).not_ge ha)

/-- Below its length, the code of a sequence takes the values `-1` and `1`. -/
theorem binaryCode_eq_neg_one_or_one (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (ha : a < h) : binaryCode o t a = -1 ∨ binaryCode o t a = 1 := by
  rw [binaryCode_of_lt ht ha]
  split_ifs
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- The code of a sequence of length `h` vanishes exactly from `h` on. -/
theorem binaryCode_eq_zero_iff (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) :
    binaryCode o t a = 0 ↔ h ≤ a := by
  refine ⟨fun h0 => not_lt.1 fun ha => ?_, binaryCode_of_le ht⟩
  rcases binaryCode_eq_neg_one_or_one ht ha with h1 | h1 <;> omega

/-- Two positions of sequences with the same code carry the same value. -/
theorem apply_eq_of_binaryCode_eq (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) s) (hah : a < h) (hak : a < k)
    (he : binaryCode o t a = binaryCode o s a) :
    apply t (toZFSetOrderIso o a) = apply s (toZFSetOrderIso o a) := by
  rw [binaryCode_of_lt ht hah, binaryCode_of_lt hs hak] at he
  have hvt := mem_zfNat_two.1 (apply_mem_codomain ht (toZFSetOrderIso_mem_iff.2 hah))
  have hvs := mem_zfNat_two.1 (apply_mem_codomain hs (toZFSetOrderIso_mem_iff.2 hak))
  have h01 := zfNat_zero_ne_zfNat_one.{u}
  rcases hvt with h1 | h1 <;> rcases hvs with h2 | h2 <;> rw [h1, h2] at he ⊢ <;>
    simp_all

/-- Inclusion of binary sequences is extension of their codes. -/
theorem subset_iff_binaryCode (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) s) :
    t ⊆ s ↔ h ≤ k ∧ ∀ a < h, binaryCode o t a = binaryCode o s a := by
  have htf := isFunction_of_isFunc ht
  have hsf := isFunction_of_isFunc hs
  constructor
  · intro hts
    have hle : h ≤ k := by
      rw [← toZFSetOrderIso_subset_iff, ← dom_eq_of_isFunc ht, ← dom_eq_of_isFunc hs]
      intro x hx
      obtain ⟨y, hy⟩ := mem_dom.1 hx
      exact mem_dom.2 ⟨y, hts hy⟩
    refine ⟨hle, fun a ha => ?_⟩
    have hmem : (toZFSetOrderIso o a : ZFSet.{u}) ∈ dom t := by
      rw [dom_eq_of_isFunc ht]; exact toZFSetOrderIso_mem_iff.2 ha
    rw [binaryCode_of_lt ht ha, binaryCode_of_lt hs (ha.trans_le hle),
      apply_eq_of_mem hsf (hts (pair_apply_mem htf hmem))]
  · rintro ⟨hle, he⟩ p hp
    obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.1 (ht.1 hp)
    have hx : x ∈ (toZFSetOrderIso o h : ZFSet.{u}) := (ZFSet.pair_mem_prod.1 (ht.1 hp)).1
    obtain ⟨a, ha, rfl⟩ := mem_toZFSetOrderIso_iff.1 hx
    have hy := apply_eq_of_mem htf hp
    rw [← hy, apply_eq_of_binaryCode_eq ht hs ha (ha.trans_le hle) (he a ha)]
    refine pair_apply_mem hsf ?_
    rw [dom_eq_of_isFunc hs]
    exact toZFSetOrderIso_mem_iff.2 (ha.trans_le hle)

/-- Two binary sequences of the same length whose codes agree below that length are equal. -/
theorem eq_of_binaryCode_eq_of_lt (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) s)
    (he : ∀ a < h, binaryCode o t a = binaryCode o s a) : t = s := by
  have h1 := (subset_iff_binaryCode ht hs).2 ⟨le_rfl, he⟩
  have h2 := (subset_iff_binaryCode hs ht).2 ⟨le_rfl, fun a ha => (he a ha).symm⟩
  exact ZFSet.ext fun x => ⟨fun hx => h1 hx, fun hx => h2 hx⟩

/-- Binary sequences with the same code are equal. -/
theorem eq_of_binaryCode_eq (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) s)
    (he : binaryCode o t = binaryCode o s) : t = s := by
  have hhk : h = k := le_antisymm
    ((binaryCode_eq_zero_iff ht).1 (by rw [he]; exact binaryCode_of_le hs le_rfl))
    ((binaryCode_eq_zero_iff hs).1 (by rw [← he]; exact binaryCode_of_le ht le_rfl))
  subst hhk
  exact eq_of_binaryCode_eq_of_lt ht hs fun a _ => congrFun he a

/-! ### Decoding -/

open Classical in
/-- The `ZFSet` binary sequence of length `h` read off a code `f`: the value `1` where `f` is `1`,
and `0` elsewhere. -/
def binaryDecode (o : Ordinal.{u}) (h : o.ToType) (f : o.ToType → ℤ) : ZFSet.{u} :=
  funGraph (toZFSetOrderIso o h) fun x =>
    if f ((toZFSetOrderIso o).symm ⟨x.val, toZFSetOrderIso_subset h x.property⟩) = 1 then
      zfNat 1
    else zfNat 0

theorem isFunc_binaryDecode (h : o.ToType) (f : o.ToType → ℤ) :
    ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) (binaryDecode o h f) := by
  classical
  refine isFunc_funGraph fun x => ?_
  split_ifs
  · exact mem_zfNat_two.2 (Or.inr rfl)
  · exact mem_zfNat_two.2 (Or.inl rfl)

/-- Decoding a code that takes the values `±1` below `h` and `0` from `h` on, then coding the
result, gives the code back. -/
theorem binaryCode_binaryDecode {f : o.ToType → ℤ} (hb : ∀ a < h, f a = -1 ∨ f a = 1)
    (hz : ∀ a, h ≤ a → f a = 0) : binaryCode o (binaryDecode o h f) = f := by
  classical
  funext a
  rcases lt_or_ge a h with ha | ha
  · rw [binaryCode_of_lt (isFunc_binaryDecode h f) ha]
    unfold binaryDecode
    rw [apply_funGraph _ (toZFSetOrderIso_mem_iff.2 ha)]
    simp only [Subtype.coe_eta, OrderIso.symm_apply_apply]
    have h01 := zfNat_zero_ne_zfNat_one.{u}
    rcases hb a ha with h1 | h1 <;> simp [h1, h01]
  · rw [binaryCode_of_le (isFunc_binaryDecode h f) ha, hz a ha]

/-! ### Restriction and extension -/

/-- Restricting a binary sequence to an initial segment of its length gives a binary sequence of
that length. -/
theorem isFunc_sep_restrict (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (hk : k ≤ h) :
    ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2)
      (ZFSet.sep (fun p => ∃ γ ∈ (toZFSetOrderIso o k : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
        p = ZFSet.pair γ b) t) := by
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · obtain ⟨-, γ, hγ, b, hb, rfl⟩ := ZFSet.mem_sep.1 hp
    exact ZFSet.pair_mem_prod.2 ⟨hγ, hb⟩
  · have hxh : x ∈ (toZFSetOrderIso o h : ZFSet.{u}) := toZFSetOrderIso_subset_iff.2 hk hx
    obtain ⟨y, hy, huniq⟩ := ht.2 x hxh
    have hy2 := (ZFSet.pair_mem_prod.1 (ht.1 hy)).2
    refine ⟨y, ZFSet.mem_sep.2 ⟨hy, x, hx, y, hy2, rfl⟩, fun y' hy' => ?_⟩
    exact huniq y' (ZFSet.mem_sep.1 hy').1

/-- Adding one letter at the end of a binary sequence of length `h` gives a binary sequence of
length `k`, for `k` the immediate successor of `h`. -/
theorem isFunc_insert_pair (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (hk : h ⋖ k)
    {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) :
    ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2)
      (insert (ZFSet.pair (toZFSetOrderIso o h : ZFSet.{u}) c) t) := by
  rw [toZFSetOrderIso_eq_insert_of_covBy hk]
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · rcases ZFSet.mem_insert_iff.1 hp with rfl | hp
    · exact ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_insert _ _, hc⟩
    · obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.1 (ht.1 hp)
      obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.1 (ht.1 hp)
      exact ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_insert_of_mem _ hx, hy⟩
  · have hnot : (toZFSetOrderIso o h : ZFSet.{u}) ∉ dom t := by
      rw [dom_eq_of_isFunc ht]; exact ZFSet.mem_irrefl _
    rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
    · refine ⟨c, ZFSet.mem_insert _ _, fun y hy => ?_⟩
      rcases ZFSet.mem_insert_iff.1 hy with he | hy
      · exact (ZFSet.pair_inj.1 he).2
      · exact absurd (mem_dom.2 ⟨y, hy⟩) hnot
    · obtain ⟨y, hy, huniq⟩ := ht.2 x hx
      refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' => ?_⟩
      rcases ZFSet.mem_insert_iff.1 hy' with he | hy'
      · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.1 he
        exact absurd (mem_dom.2 ⟨y, hy⟩) hnot
      · exact huniq y' hy'

open scoped Classical in
/-- The letter added at the end of a binary sequence is read off its code. -/
theorem binaryCode_insert_pair_self (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hk : h ⋖ k) {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) :
    binaryCode o (insert (ZFSet.pair (toZFSetOrderIso o h : ZFSet.{u}) c) t) h =
      if c = zfNat 1 then 1 else -1 := by
  have hs := isFunc_insert_pair ht hk hc
  rw [binaryCode_of_lt hs hk.lt,
    apply_eq_of_mem (isFunction_of_isFunc hs) (ZFSet.mem_insert _ _)]

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.ExtensionZFC
section _Consolidated_002

/-!
# Verification of ZFC in Generic Extensions `M[G]`

This file proves the main theorem of Milestone 2: for any transitive model `M` of ZFC, forcing
poset `poset : ForcingPoset M`, and `M`-generic filter `G`, the generic extension
`M[G] = genericExtension M poset.P G` is a transitive model of all of ZFC containing `M` and `G`,
with the same ordinals as `M`. When `M` is a `CTM`, `M[G]` is bundled as a `CTM` via
`CTM.extend`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Helper Name Constructors -/

/-- Ordered pair name `opairName one σ τ` evaluating to `ZFSet.pair (val G σ) (val G τ)`. -/
def opairName (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  upairName one (upairName one σ σ) (upairName one σ τ)

theorem isName_opairName {P one σ τ : ZFSet.{u}} (hone : one ∈ P)
    (hσ : IsName P σ) (hτ : IsName P τ) : IsName P (opairName one σ τ) :=
  isName_upairName hone (isName_upairName hone hσ hσ) (isName_upairName hone hσ hτ)

theorem opairName_mem {one σ τ : ZFSet.{u}} (hone : one ∈ M) (hσ : σ ∈ M) (hτ : τ ∈ M) :
    opairName one σ τ ∈ M :=
  TransitiveModel.upair_mem
    (TransitiveModel.pair_mem
      (TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ hone)
        (TransitiveModel.pair_mem hσ hone)) hone)
    (TransitiveModel.pair_mem
      (TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ hone)
        (TransitiveModel.pair_mem hτ hone)) hone)

theorem val_opairName {G : Set ZFSet.{u}} {one σ τ : ZFSet.{u}} (hone : one ∈ G) :
    val G (opairName one σ τ) = ZFSet.pair (val G σ) (val G τ) := by
  unfold opairName
  rw [val_upairName hone, val_upairName hone, val_upairName hone, ZFSet.pair_eq_singleton]
  rfl

/-! ### Individual ZFC Axioms in `M[G]` -/

/-- Separation holds in `M[G]`. -/
theorem genericExtension_separation {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ genericExtension M poset.P G) (a : ZFSet.{u})
    (ha : a ∈ genericExtension M poset.P G) :
    ∃ b ∈ genericExtension M poset.P G,
      ∀ x : ZFSet.{u}, x ∈ b ↔
        x ∈ a ∧ Realize (genericExtension M poset.P G) φ (envCons x ρ) := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨τ, hτM, hτName, rfl⟩ := ha
  let ρ' : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
  have hρ'M : ∀ i, ρ' i ∈ M := fun i => (Classical.choose_spec (hρ i)).1
  have hρ'Name : ∀ i, IsName poset.P (ρ' i) := fun i => (Classical.choose_spec (hρ i)).2.1
  have hρ'Val : val G ∘ ρ' = ρ := funext fun i => (Classical.choose_spec (hρ i)).2.2
  -- Build the separation name `{ ⟨σ, p⟩ ∈ dom τ × P | p ⊩* σ ∈ τ ∧ p ⊩* φ(σ, ρ') }`.
  let Psep : ZFSet.{u} → ZFSet.{u} → Prop := fun σ p =>
    ForcesMem poset p σ τ ∧ Forces poset φ p (envCons σ ρ')
  have hPsepDef : Definable2 M Psep := by
    have hMemDef : Definable2 M (fun σ p => ForcesMem poset p σ τ) := by
      have h := (definable3_forcesMem poset).reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)
      exact h.spec hτM
    have hForDef : Definable2 M (fun σ p => Forces poset φ p (envCons σ ρ')) := by
      obtain ⟨ψ, η, hη, hψ⟩ := definable_forces poset φ
      refine ⟨ψ.reindex (fun n =>
        if n = 0 then 2
        else if n = 2 then 0
        else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
        else 2 * (2 * (n / 2) + 1) + 1), interleave ρ' η, interleave_mem hρ'M hη,
        fun ξ hξ => ?_⟩
      rw [realize_reindex]
      have hcomp : interleave ξ (interleave ρ' η) ∘
          (fun n =>
            if n = 0 then 2
            else if n = 2 then 0
            else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
            else 2 * (2 * (n / 2) + 1) + 1) =
          interleave (envCons (ξ 1) (envCons (ξ 0) ρ')) η := by
        funext n
        rcases n with _ | _ | _ | m
        · simp [interleave]
        · simp [interleave]
        · simp [interleave]
        · simp only [Function.comp_apply, Nat.add_eq_zero_iff, one_ne_zero, and_false,
            ↓reduceIte, show m + 3 ≠ 2 by omega]
          by_cases hpar : (m + 3) % 2 = 0
          · have hk : (m + 3) / 2 = ((m + 3) / 2 - 2) + 2 := by omega
            simp only [hpar, ↓reduceIte, interleave_odd, interleave_even]
            unfold interleave
            simp only [hpar, ↓reduceIte]
            conv_rhs => rw [hk]
            rfl
          · simp only [hpar, ↓reduceIte, interleave_odd]
            unfold interleave
            simp [hpar]
      rw [hcomp]
      have harg : ∀ i, envCons (ξ 1) (envCons (ξ 0) ρ') i ∈ M := fun i => by
        rcases i with _ | _ | i
        · exact hξ 1
        · exact hξ 0
        · exact hρ'M i
      simpa using hψ (envCons (ξ 1) (envCons (ξ 0) ρ')) harg
    exact hMemDef.and hForDef
  let bName := ZFSet.pairSep Psep (dom τ) poset.P
  have hbNameM : bName ∈ M := TransitiveModel.pairSep_mem hPsepDef (dom_mem hτM) poset.P_mem
  have hbName : IsName poset.P bName := by
    rw [isName_iff]
    intro z hz
    obtain ⟨σ, hσdom, p, hpP, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨q, hσq⟩ := mem_dom.mp hσdom
    exact ⟨σ, p, rfl, hpP, (hτName.of_pair_mem hσq).1⟩
  refine ⟨val G bName, ⟨bName, hbNameM, hbName, rfl⟩, fun x => ?_⟩
  rw [mem_val]
  constructor
  · rintro ⟨σ, p, hmem, hpG, rfl⟩
    obtain ⟨σ', hσdom, p', _, hpair, hFmem, hFφ⟩ := ZFSet.mem_pairSep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨q, hσq⟩ := mem_dom.mp hσdom
    have hσM : σ ∈ M := hTrans (dom_mem hτM) hσdom
    have hσName : IsName poset.P σ := (hτName.of_pair_mem hσq).1
    have hxτ : val G σ ∈ val G τ := (truth_mem hG hσM hτM hσName hτName).mpr ⟨p, hpG, hFmem⟩
    have hM' : ∀ i, envCons σ ρ' i ∈ M := fun i => by
      cases i with | zero => exact hσM | succ i => exact hρ'M i
    have hN' : ∀ i, IsName poset.P (envCons σ ρ' i) := fun i => by
      cases i with | zero => exact hσName | succ i => exact hρ'Name i
    have hφ : Realize (genericExtension M poset.P G) φ (val G ∘ envCons σ ρ') :=
      (truth_lemma hG φ hM' hN').mpr ⟨p, hpG, hFφ⟩
    have hcomp : val G ∘ envCons σ ρ' = envCons (val G σ) ρ := by
      funext i
      cases i with
      | zero => rfl
      | succ i => exact congrFun hρ'Val i
    exact ⟨hxτ, hcomp ▸ hφ⟩
  · rintro ⟨hxτ, hφ⟩
    obtain ⟨σ, q, hσq, hqG, rfl⟩ := mem_val.mp hxτ
    have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨q, hσq⟩
    have hσM : σ ∈ M := hTrans (dom_mem hτM) hσdom
    have hσName : IsName poset.P σ := (hτName.of_pair_mem hσq).1
    obtain ⟨p₁, hp₁G, hp₁⟩ := (truth_mem hG hσM hτM hσName hτName).mp hxτ
    have hcomp : envCons (val G σ) ρ = val G ∘ envCons σ ρ' := by
      funext i
      cases i with
      | zero => rfl
      | succ i => exact (congrFun hρ'Val i).symm
    rw [hcomp] at hφ
    have hM' : ∀ i, envCons σ ρ' i ∈ M := fun i => by
      cases i with | zero => exact hσM | succ i => exact hρ'M i
    have hN' : ∀ i, IsName poset.P (envCons σ ρ' i) := fun i => by
      cases i with | zero => exact hσName | succ i => exact hρ'Name i
    obtain ⟨p₂, hp₂G, hp₂⟩ := (truth_lemma hG φ hM' hN').mp hφ
    obtain ⟨p, hpG, hp₁', hp₂'⟩ := hG.directed hp₁G hp₂G
    refine ⟨σ, p, ZFSet.mem_pairSep.mpr ⟨σ, hσdom, p, hG.subset hpG, rfl,
      hp₁.mono hp₁', hp₂.mono hp₂'⟩, hpG, rfl⟩

/-- Powerset holds in `M[G]` (via nice names + Separation in `M[G]`). -/
theorem genericExtension_powerset {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {a : ZFSet.{u}} (ha : a ∈ genericExtension M poset.P G) :
    ∃ p ∈ genericExtension M poset.P G,
      ∀ y : ZFSet.{u}, y ∈ p ↔ y ∈ genericExtension M poset.P G ∧ y ⊆ a := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨τ, hτM, hτName, rfl⟩ := ha
  -- Superset name: all `M`-subsets of `dom τ × P`, tagged with `poset.one`.
  let U := TransitiveModel.powersetIn M (ZFSet.prod (dom τ) poset.P)
  have hUM : U ∈ M := TransitiveModel.powersetIn_mem
    (TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem)
  let bigName := ZFSet.prod U {poset.one}
  have hbigM : bigName ∈ M :=
    TransitiveModel.prod_mem hUM (TransitiveModel.singleton_mem poset.one_mem)
  have hbigName : IsName poset.P bigName := by
    rw [isName_iff]
    intro z hz
    obtain ⟨ν, hνU, o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton] at ho
    have hνsub : ν ⊆ ZFSet.prod (dom τ) poset.P :=
      ((TransitiveModel.mem_powersetIn
        (TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem)).mp hνU).2
    have hνName : IsName poset.P ν := by
      rw [isName_iff]
      intro w hw
      obtain ⟨σ, hσdom, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (hνsub hw)
      obtain ⟨s, hσs⟩ := mem_dom.mp hσdom
      exact ⟨σ, q, rfl, hqP, (hτName.of_pair_mem hσs).1⟩
    exact ⟨ν, o, rfl, ho ▸ poset.one_mem_P, hνName⟩
  -- Every `y ∈ M[G]` with `y ⊆ val G τ` belongs to `val G bigName`.
  have hcover : ∀ y ∈ genericExtension M poset.P G, y ⊆ val G τ → y ∈ val G bigName := by
    rintro y ⟨η, hηM, hηName, rfl⟩ hsub
    have hFmemDef : Definable2 M (fun σ p => ForcesMem poset p σ η) := by
      have h := (definable3_forcesMem poset).reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)
      exact h.spec hηM
    let ν := ZFSet.pairSep (fun σ p => ForcesMem poset p σ η) (dom τ) poset.P
    have hνM : ν ∈ M := TransitiveModel.pairSep_mem hFmemDef (dom_mem hτM) poset.P_mem
    have hνU : ν ∈ U := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem)).mpr ⟨hνM, fun z hz => by
        obtain ⟨σ, hσ, p, hp, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hσ, hp⟩⟩
    have hval_eq : val G ν = val G η := by
      ext z
      rw [mem_val]
      constructor
      · rintro ⟨σ, p, hmem, hpG, rfl⟩
        obtain ⟨σ', hσdom, p', _, hpair, hFmem⟩ := ZFSet.mem_pairSep.mp hmem
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        obtain ⟨q, hσq⟩ := mem_dom.mp hσdom
        exact (truth_mem hG (hTrans (dom_mem hτM) hσdom) hηM
          (hτName.of_pair_mem hσq).1 hηName).mpr ⟨p, hpG, hFmem⟩
      · intro hzη
        obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp (hsub hzη)
        have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨q, hσq⟩
        obtain ⟨p, hpG, hFmem⟩ := (truth_mem hG (hTrans (dom_mem hτM) hσdom) hηM
          (hτName.of_pair_mem hσq).1 hηName).mp hzη
        exact ⟨σ, p, ZFSet.mem_pairSep.mpr ⟨σ, hσdom, p, hG.subset hpG, rfl, hFmem⟩, hpG, rfl⟩
    exact mem_val.mpr ⟨ν, poset.one,
      ZFSet.pair_mem_prod.mpr ⟨hνU, ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem, hval_eq⟩
  -- Separate `{ y ∈ val G bigName | y ⊆ val G τ }` inside `M[G]`.
  let ρ0 : ℕ → ZFSet.{u} := fun _ => val G τ
  have hρ0 : ∀ i, ρ0 i ∈ genericExtension M poset.P G := fun _ => ⟨τ, hτM, hτName, rfl⟩
  obtain ⟨p, hpMG, hp⟩ := genericExtension_separation hG (ZFFormula.subset 0 1) ρ0 hρ0
    (val G bigName) ⟨bigName, hbigM, hbigName, rfl⟩
  have hTransMG := isTransitiveClass_genericExtension hTrans poset.P G
  refine ⟨p, hpMG, fun y => ?_⟩
  rw [hp]
  constructor
  · rintro ⟨hybig, hsub⟩
    have hyMG : y ∈ genericExtension M poset.P G :=
      hTransMG ⟨bigName, hbigM, hbigName, rfl⟩ hybig
    rw [ZFFormula.realize_subset hTransMG hyMG] at hsub
    exact ⟨hyMG, hsub⟩
  · rintro ⟨hyMG, hsub⟩
    refine ⟨hcover y hyMG hsub, ?_⟩
    rw [ZFFormula.realize_subset hTransMG hyMG]
    exact hsub

/-- Collection holds in `M[G]`. -/
theorem genericExtension_collection {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ genericExtension M poset.P G) (a : ZFSet.{u})
    (ha : a ∈ genericExtension M poset.P G)
    (hex : ∀ x ∈ a, ∃ y ∈ genericExtension M poset.P G,
      Realize (genericExtension M poset.P G) φ (envCons x (envCons y ρ))) :
    ∃ b ∈ genericExtension M poset.P G,
      ∀ x ∈ a, ∃ y ∈ b,
        Realize (genericExtension M poset.P G) φ (envCons x (envCons y ρ)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨τ, hτM, hτName, rfl⟩ := ha
  let ρ' : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
  have hρ'M : ∀ i, ρ' i ∈ M := fun i => (Classical.choose_spec (hρ i)).1
  have hρ'Name : ∀ i, IsName poset.P (ρ' i) := fun i => (Classical.choose_spec (hρ i)).2.1
  have hρ'Val : val G ∘ ρ' = ρ := funext fun i => (Classical.choose_spec (hρ i)).2.2
  -- Definable 3-ary relation: `Forces poset φ p (envCons σ (envCons η ρ'))`.
  have hF3 : Definable3 M (fun p σ η =>
      Forces poset φ p (envCons σ (envCons η ρ'))) := by
    obtain ⟨ψ, ξ, hξ, hψ⟩ := definable_forces poset φ
    refine ⟨ψ.reindex (fun n =>
      if n = 0 then 0
      else if n = 2 then 2
      else if n = 4 then 4
      else if n % 2 = 0 then 2 * (2 * (n / 2 - 3)) + 1
      else 2 * (2 * (n / 2) + 1) + 1), interleave ρ' ξ, interleave_mem hρ'M hξ,
      fun ζ hζ => ?_⟩
    rw [realize_reindex]
    have hcomp : interleave ζ (interleave ρ' ξ) ∘
        (fun n =>
          if n = 0 then 0
          else if n = 2 then 2
          else if n = 4 then 4
          else if n % 2 = 0 then 2 * (2 * (n / 2 - 3)) + 1
          else 2 * (2 * (n / 2) + 1) + 1) =
        interleave (envCons (ζ 0) (envCons (ζ 1) (envCons (ζ 2) ρ'))) ξ := by
      funext n
      rcases n with _ | _ | _ | _ | _ | m
      · simp [interleave]
      · simp [interleave]
      · simp [interleave]
      · simp [interleave]
      · simp [interleave]
      · simp only [Function.comp_apply, Nat.add_eq_zero_iff, one_ne_zero, and_false,
          ↓reduceIte, show m + 5 ≠ 2 by omega, show m + 5 ≠ 4 by omega]
        by_cases hpar : (m + 5) % 2 = 0
        · have hk : (m + 5) / 2 = ((m + 5) / 2 - 3) + 3 := by omega
          simp only [hpar, ↓reduceIte, interleave_odd, interleave_even]
          unfold interleave
          simp only [hpar, ↓reduceIte]
          conv_rhs => rw [hk]
          rfl
        · simp only [hpar, ↓reduceIte, interleave_odd]
          unfold interleave
          simp [hpar]
    rw [hcomp]
    have harg : ∀ i, envCons (ζ 0) (envCons (ζ 1) (envCons (ζ 2) ρ')) i ∈ M := fun i => by
      rcases i with _ | _ | _ | i
      · exact hζ 0
      · exact hζ 1
      · exact hζ 2
      · exact hρ'M i
    simpa using hψ (envCons (ζ 0) (envCons (ζ 1) (envCons (ζ 2) ρ'))) harg
  -- Total definable relation `R z η` on `z ∈ dom τ × P`:
  -- if `z = pair σ p` and some name `η₀ ∈ M` satisfies `p ⊩* φ(σ, η₀, ρ')`, then `η` does too.
  let R : ZFSet.{u} → ZFSet.{u} → Prop := fun z η =>
    ∀ σ ∈ dom τ, ∀ p ∈ poset.P, z = ZFSet.pair σ p →
      (∃ η₀ ∈ M, IsName poset.P η₀ ∧ Forces poset φ p (envCons σ (envCons η₀ ρ'))) →
      (IsName poset.P η ∧ Forces poset φ p (envCons σ (envCons η ρ')))
  have hRDef : Definable2 M R := by
    have hNameDef := definable1_isName poset.P_mem
    have hEx0 : DefinablePred M (fun ζ =>
        ∃ η₀ ∈ M, IsName poset.P η₀ ∧
          Forces poset φ (ζ 0) (envCons (ζ 1) (envCons η₀ ρ'))) :=
      DefinablePred.ex (hNameDef.and
        (hF3.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))
    have hConc : DefinablePred M (fun ζ =>
        IsName poset.P (ζ 3) ∧
          Forces poset φ (ζ 0) (envCons (ζ 1) (envCons (ζ 3) ρ'))) :=
      (hNameDef.reindex (fun | 0 => 3 | n => n)).and
        (hF3.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n))
    exact DefinablePred.ball_const hTrans (dom_mem hτM)
      (DefinablePred.ball_const hTrans poset.P_mem
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.imp (hEx0.imp hConc)))
  let D := ZFSet.prod (dom τ) poset.P
  have hDM : D ∈ M := TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem
  have hRtot : ∀ z ∈ D, ∃ η ∈ M, R z η := by
    intro z hz
    obtain ⟨σ, hσdom, p, hpP, rfl⟩ := ZFSet.mem_prod.mp hz
    by_cases h : ∃ η₀ ∈ M, IsName poset.P η₀ ∧ Forces poset φ p (envCons σ (envCons η₀ ρ'))
    · obtain ⟨η₀, hη₀M, hη₀Name, hη₀F⟩ := h
      refine ⟨η₀, hη₀M, fun σ' _ p' _ hpair _ => ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨hη₀Name, hη₀F⟩
    · refine ⟨∅, TransitiveModel.empty_mem M, fun σ' _ p' _ hpair h' => ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact (h h').elim
  obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hRDef hDM hRtot
  let B' := ZFSet.sep (IsName poset.P) B
  have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable (definable1_isName poset.P_mem) hBM
  let bName := ZFSet.prod B' {poset.one}
  have hbNameM : bName ∈ M :=
    TransitiveModel.prod_mem hB'M (TransitiveModel.singleton_mem poset.one_mem)
  have hbName : IsName poset.P bName := by
    rw [isName_iff]
    intro z hz
    obtain ⟨η, hηB', o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton] at ho
    exact ⟨η, o, rfl, ho ▸ poset.one_mem_P, (ZFSet.mem_sep.mp hηB').2⟩
  refine ⟨val G bName, ⟨bName, hbNameM, hbName, rfl⟩, fun x hx => ?_⟩
  obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp hx
  have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨q, hσq⟩
  have hσM : σ ∈ M := hTrans (dom_mem hτM) hσdom
  have hσName : IsName poset.P σ := (hτName.of_pair_mem hσq).1
  obtain ⟨y, ⟨η₀, hη₀M, hη₀Name, rfl⟩, hy⟩ := hex (val G σ) hx
  have hcomp₀ : envCons (val G σ) (envCons (val G η₀) ρ) =
      val G ∘ envCons σ (envCons η₀ ρ') := by
    funext i
    rcases i with _ | _ | i
    · rfl
    · rfl
    · exact (congrFun hρ'Val i).symm
  rw [hcomp₀] at hy
  have hM₀ : ∀ i, envCons σ (envCons η₀ ρ') i ∈ M := fun
    | 0 => hσM
    | 1 => hη₀M
    | i + 2 => hρ'M i
  have hN₀ : ∀ i, IsName poset.P (envCons σ (envCons η₀ ρ') i) := fun
    | 0 => hσName
    | 1 => hη₀Name
    | i + 2 => hρ'Name i
  obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φ hM₀ hN₀).mp hy
  obtain ⟨η, hηB, hRη⟩ := hB (ZFSet.pair σ p) (ZFSet.pair_mem_prod.mpr ⟨hσdom, hG.subset hpG⟩)
  have hηM : η ∈ M := hTrans hBM hηB
  obtain ⟨hηName, hηF⟩ := hRη σ hσdom p (hG.subset hpG) rfl ⟨η₀, hη₀M, hη₀Name, hpF⟩
  have hηB' : η ∈ B' := ZFSet.mem_sep.mpr ⟨hηB, hηName⟩
  have hvalMem : val G η ∈ val G bName :=
    mem_val.mpr ⟨η, poset.one, ZFSet.pair_mem_prod.mpr ⟨hηB', ZFSet.mem_singleton.mpr rfl⟩,
      hG.one_mem, rfl⟩
  have hM₁ : ∀ i, envCons σ (envCons η ρ') i ∈ M := fun
    | 0 => hσM
    | 1 => hηM
    | i + 2 => hρ'M i
  have hN₁ : ∀ i, IsName poset.P (envCons σ (envCons η ρ') i) := fun
    | 0 => hσName
    | 1 => hηName
    | i + 2 => hρ'Name i
  have hy₁ := (truth_lemma hG φ hM₁ hN₁).mpr ⟨p, hpG, hηF⟩
  have hcomp₁ : val G ∘ envCons σ (envCons η ρ') =
      envCons (val G σ) (envCons (val G η) ρ) := by
    funext i
    rcases i with _ | _ | i
    · rfl
    · rfl
    · exact congrFun hρ'Val i
  exact ⟨val G η, hvalMem, hcomp₁ ▸ hy₁⟩

/-- `z = upairName one a b` is definable in `M`. -/
theorem definable3_upairName {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable3 M (fun a b z => z = upairName one a b) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  refine (DefinablePred.ex
    (((Delta0Pred.isPair hTrans hNe 2 0 1).spec hone).toDefinable.and
      (DefinablePred.ex
        (((Delta0Pred.isPair hTrans hNe 4 0 1).spec hone).toDefinable.and
          (Delta0Pred.isUPair hTrans hNe 1 0 4).toDefinable)))).of_iff fun ρ hρ => ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨s₁, _, rfl, s₂, _, rfl, hz⟩
    exact hz
  · intro hz
    exact ⟨_, TransitiveModel.pair_mem (hρ 0) hone, rfl,
      _, TransitiveModel.pair_mem (hρ 1) hone, rfl, hz⟩

/-- `z = opairName one a b` is definable in `M`. -/
theorem definable3_opairName {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable3 M (fun a b z => z = opairName one a b) := by
  have hUp := definable3_upairName (M := M) hone
  refine (DefinablePred.ex
    ((hUp.reindex (fun | 0 => 1 | 1 => 1 | 2 => 0 | n => n)).and
      (DefinablePred.ex
        ((hUp.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | n => n)).and
          (hUp.reindex (fun | 0 => 1 | 1 => 0 | 2 => 4 | n => n)))))).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨u₁, _, rfl, u₂, _, rfl, hz⟩
    exact hz
  · intro hz
    have hu₁M := TransitiveModel.upair_mem (TransitiveModel.pair_mem (hρ 0) hone)
      (TransitiveModel.pair_mem (hρ 0) hone)
    have hu₂M := TransitiveModel.upair_mem (TransitiveModel.pair_mem (hρ 0) hone)
      (TransitiveModel.pair_mem (hρ 1) hone)
    exact ⟨_, hu₁M, rfl, _, hu₂M, rfl, hz⟩

private theorem genericExtension_choice_graph {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {τ α g : ZFSet.{u}}
    (hτM : τ ∈ M) (hτName : IsName poset.P τ) (hαM : α ∈ M)
    (hgM : g ∈ M) (hgFunc : ZFSet.IsFunc α (dom τ) g) :
    ∃ h ∈ genericExtension M poset.P G,
      ∀ z, z ∈ h ↔ ∃ ξ σ, ZFSet.pair ξ σ ∈ g ∧ z = ZFSet.pair ξ (val G σ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : Definable2 M (fun p z =>
      ∃ ξ ∈ α, ∃ σ ∈ dom τ, p = ZFSet.pair ξ σ ∧
        z = ZFSet.pair (opairName poset.one (check poset.one ξ) σ) poset.one) := by
    have hCk := definable2_check (M := M) poset.one_mem
    have hOp := definable3_opairName (M := M) poset.one_mem
    have hInner : DefinablePred M (fun ρ =>
        ∃ c ∈ M, c = check poset.one (ρ 1) ∧
        ∃ op ∈ M, op = opairName poset.one c (ρ 0) ∧
        ρ 3 = ZFSet.pair op poset.one) :=
      DefinablePred.ex
        ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
          (DefinablePred.ex
            ((hOp.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
              ((Delta0Pred.isPair hTrans hNe 1 0 6).spec poset.one_mem).toDefinable)))
    refine (DefinablePred.bex_const hTrans hαM
      (DefinablePred.bex_const hTrans (dom_mem hτM)
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and hInner))).of_iff fun ρ _ => ?_
    refine exists_congr fun ξ => and_congr_right fun hξα =>
      exists_congr fun σ => and_congr_right fun hσdom =>
      and_congr_right fun _ => ?_
    have hξM := hTrans hαM hξα
    have hσM := hTrans (dom_mem hτM) hσdom
    constructor
    · rintro ⟨c, _, rfl, op, _, rfl, hz⟩
      exact hz
    · intro hz
      have hcM := check_mem poset.one_mem hξM
      have hopM := opairName_mem poset.one_mem hcM hσM
      exact ⟨_, hcM, rfl, _, hopM, rfl, hz⟩
  have hfun : ∀ p ∈ g, ∃! z, z ∈ M ∧
      ∃ ξ ∈ α, ∃ σ ∈ dom τ, p = ZFSet.pair ξ σ ∧
        z = ZFSet.pair (opairName poset.one (check poset.one ξ) σ) poset.one := by
    intro p hp
    obtain ⟨ξ, hξα, σ, hσdom, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hp)
    have hξM := hTrans hαM hξα
    have hσM := hTrans (dom_mem hτM) hσdom
    refine ⟨ZFSet.pair (opairName poset.one (check poset.one ξ) σ) poset.one,
      ⟨TransitiveModel.pair_mem (opairName_mem poset.one_mem (check_mem poset.one_mem hξM) hσM)
        poset.one_mem, ξ, hξα, σ, hσdom, rfl, rfl⟩, ?_⟩
    rintro z ⟨_, ξ', _, σ', _, hpair, rfl⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rfl
  obtain ⟨hName, hhNameM, hhName⟩ := TransitiveModel.replacement_of_definable hDef hgM hfun
  have hhIsName : IsName poset.P hName := by
    rw [isName_iff]
    intro z hz
    obtain ⟨_, p, hpg, ξ, _, σ, hσdom, rfl, rfl⟩ := (hhName z).mp hz
    obtain ⟨q, hσq⟩ := mem_dom.mp hσdom
    exact ⟨opairName poset.one (check poset.one ξ) σ, poset.one, rfl, poset.one_mem_P,
      isName_opairName poset.one_mem_P (isName_check poset.one_mem_P ξ)
        (hτName.of_pair_mem hσq).1⟩
  refine ⟨val G hName, ⟨hName, hhNameM, hhIsName, rfl⟩, fun z => ?_⟩
  rw [mem_val]
  constructor
  · rintro ⟨η, o, hηo, _, rfl⟩
    obtain ⟨_, p, hpg, ξ, _, σ, _, rfl, hpair⟩ := (hhName _).mp hηo
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair
    rw [val_opairName hG.one_mem, val_check hG.one_mem]
    exact ⟨ξ, σ, hpg, rfl⟩
  · rintro ⟨ξ, σ, hξσ, rfl⟩
    have hξα := (ZFSet.pair_mem_prod.mp (hgFunc.1 hξσ)).1
    have hσdom := (ZFSet.pair_mem_prod.mp (hgFunc.1 hξσ)).2
    have hξM := hTrans hαM hξα
    have hσM := hTrans (dom_mem hτM) hσdom
    refine ⟨opairName poset.one (check poset.one ξ) σ, poset.one,
      (hhName _).mpr ⟨TransitiveModel.pair_mem
        (opairName_mem poset.one_mem (check_mem poset.one_mem hξM) hσM) poset.one_mem,
        ZFSet.pair ξ σ, hξσ, ξ, hξα, σ, hσdom, rfl, rfl⟩,
      hG.one_mem, ?_⟩
    rw [val_opairName hG.one_mem, val_check hG.one_mem]

/-- Choice holds in `M[G]`. -/
theorem genericExtension_choice {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {a : ZFSet.{u}} (ha : a ∈ genericExtension M poset.P G) :
    ∃ α ∈ genericExtension M poset.P G, ZFSet.IsOrdinal α ∧
      ∃ f ∈ genericExtension M poset.P G, ZFSet.IsFunc α a f ∧
        ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f := by
  have hTransMG := isTransitiveClass_genericExtension (TransitiveModel.trans (M := M)) poset.P G
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨y₀, hy₀a⟩
  · exact ⟨∅, subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M),
      ZFSet.isOrdinal_empty, ∅,
      subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M),
      ⟨ZFSet.empty_subset _, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · obtain ⟨τ, hτM, hτName, rfl⟩ := ha
    obtain ⟨α, hαM, hαOrd, g, hgM, hgFunc, hgSurj⟩ := TransitiveModel.choice (dom_mem hτM)
    have hαMG : α ∈ genericExtension M poset.P G :=
      subset_genericExtension poset hG.one_mem hαM
    have hy₀MG : y₀ ∈ genericExtension M poset.P G := hTransMG ⟨τ, hτM, hτName, rfl⟩ hy₀a
    obtain ⟨h, hhMG, hmem_h⟩ := genericExtension_choice_graph hG hτM hτName hαM hgM hgFunc
    -- Build `f = { pair ξ y ∈ h | y ∈ val G τ } ∪ { pair ξ y₀ | ξ ∈ α ∧ ... }`
    -- inside `M[G]` using Separation, Pairing, Union, and Powerset in `M[G]`.
    have hUpairMG : ∀ ⦃x y⦄, x ∈ genericExtension M poset.P G →
        y ∈ genericExtension M poset.P G → ({x, y} : ZFSet.{u}) ∈ genericExtension M poset.P G := by
      rintro x y ⟨σ₁, hσ₁M, hσ₁N, rfl⟩ ⟨σ₂, hσ₂M, hσ₂N, rfl⟩
      exact ⟨upairName poset.one σ₁ σ₂,
        TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ₁M poset.one_mem)
          (TransitiveModel.pair_mem hσ₂M poset.one_mem),
        isName_upairName poset.one_mem_P hσ₁N hσ₂N, val_upairName hG.one_mem⟩
    have hUnionMG : ∀ ⦃x⦄, x ∈ genericExtension M poset.P G →
        ZFSet.sUnion x ∈ genericExtension M poset.P G := by
      rintro x ⟨σ, hσM, hσN, rfl⟩
      exact ⟨unionName poset σ, unionName_mem poset hσM, isName_unionName poset hσN,
        val_unionName hG.toIsFilter⟩
    -- Build `f₁ = { p ∈ h | ∃ ξ ∈ α, ∃ y ∈ val G τ, p = pair ξ y } ∈ M[G]`.
    let φ₁ : ZFFormula := ZFFormula.bex 1 (ZFFormula.bex 3 (ZFFormula.isPair 1 0 2))
    let ρ₁ : ℕ → ZFSet.{u} := envCons α (envCons (val G τ) (fun _ => ∅))
    have hρ₁ : ∀ i, ρ₁ i ∈ genericExtension M poset.P G := fun i => by
      rcases i with _ | _ | i
      · exact hαMG
      · exact ⟨τ, hτM, hτName, rfl⟩
      · exact subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M)
    obtain ⟨f₁, hf₁MG, hf₁⟩ := genericExtension_separation hG φ₁ ρ₁ hρ₁ h hhMG
    have hmem_f₁ : ∀ p, p ∈ f₁ ↔ p ∈ h ∧ ∃ ξ ∈ α, ∃ y ∈ val G τ, p = ZFSet.pair ξ y := by
      intro p
      rw [hf₁]
      refine and_congr_right fun hph => ?_
      have hpMG := hTransMG hhMG hph
      rw [realize_bex_of_transitive hTransMG hαMG]
      refine exists_congr fun ξ => and_congr_right fun _ => ?_
      rw [realize_bex_of_transitive hTransMG ⟨τ, hτM, hτName, rfl⟩]
      refine exists_congr fun y => and_congr_right fun _ => ?_
      exact ZFFormula.realize_isPair hTransMG hpMG
    -- Build `f₂ = { pair ξ y₀ | ξ ∈ α ∧ ∀ y ∈ val G τ, pair ξ y ∉ h }` via two powersets
    -- and Separation in `M[G]`.
    have hSingMG : ∀ ⦃x⦄, x ∈ genericExtension M poset.P G →
        ({x} : ZFSet.{u}) ∈ genericExtension M poset.P G := fun x hx => by
      simpa using hUpairMG hx hx
    have hSinY₀ : ({y₀} : ZFSet.{u}) ∈ genericExtension M poset.P G := hSingMG hy₀MG
    have hUn : α ∪ {y₀} ∈ genericExtension M poset.P G := hUnionMG (hUpairMG hαMG hSinY₀)
    obtain ⟨P₁, hP₁MG, hP₁⟩ := genericExtension_powerset hG hUn
    obtain ⟨P₂, hP₂MG, hP₂⟩ := genericExtension_powerset hG hP₁MG
    -- Separate `f₂` directly out of `P₂`!
    -- Formula for `p ∈ f₂`: `∃ ξ ∈ α, p = pair ξ y₀ ∧ ∀ y ∈ val G τ, ∀ z ∈ h, z ≠ pair ξ y`
    -- Params `ρ₂`: 0=α, 1=y₀, 2=val G τ, 3=h.
    -- Under `envCons p ρ₂`: 0=p, 1=α, 2=y₀, 3=val G τ, 4=h.
    -- Under `bex 1` (0=ξ, 1=p, 2=α, 3=y₀, 4=val G τ, 5=h):
    --   `isPair 0 3 1 ∧ ball 4 (ball 6 (.not (isPair 2 1 0)))`
    let φ₂ : ZFFormula :=
      ZFFormula.bex 1
        (.and (ZFFormula.isPair 0 3 1)
          (ZFFormula.ball 4 (ZFFormula.ball 6 (.not (ZFFormula.isPair 2 1 0)))))
    let ρ₂ : ℕ → ZFSet.{u} := envCons α (envCons y₀ (envCons (val G τ) (envCons h (fun _ => ∅))))
    have hρ₂ : ∀ i, ρ₂ i ∈ genericExtension M poset.P G := fun i => by
      rcases i with _ | _ | _ | _ | i
      · exact hαMG
      · exact hy₀MG
      · exact ⟨τ, hτM, hτName, rfl⟩
      · exact hhMG
      · exact subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M)
    obtain ⟨f₂, hf₂MG, hf₂⟩ := genericExtension_separation hG φ₂ ρ₂ hρ₂ P₂ hP₂MG
    have hmem_f₂ : ∀ p, p ∈ f₂ ↔
        ∃ ξ ∈ α, p = ZFSet.pair ξ y₀ ∧ ∀ y ∈ val G τ, ZFSet.pair ξ y ∉ h := by
      intro p
      rw [hf₂]
      constructor
      · rintro ⟨hpP₂, hφ₂⟩
        have hpMG := hTransMG hP₂MG hpP₂
        rw [realize_bex_of_transitive hTransMG hαMG] at hφ₂
        obtain ⟨ξ, hξα, hpair, hball⟩ := hφ₂
        rw [ZFFormula.realize_isPair hTransMG hpMG] at hpair
        simp only [envCons_zero, envCons_succ, ρ₂] at hpair
        rw [realize_ball_of_transitive hTransMG ⟨τ, hτM, hτName, rfl⟩] at hball
        refine ⟨ξ, hξα, hpair, fun y hy hξyh => ?_⟩
        have hy' := hball y hy
        rw [realize_ball_of_transitive hTransMG hhMG] at hy'
        have hz := hy' (ZFSet.pair ξ y) hξyh
        rw [realize_not, ZFFormula.realize_isPair hTransMG (hTransMG hhMG hξyh)] at hz
        exact hz rfl
      · rintro ⟨ξ, hξα, rfl, hno⟩
        have hξMG := hTransMG hαMG hξα
        have hpairMG : ZFSet.pair ξ y₀ ∈ genericExtension M poset.P G :=
          hUpairMG (hSingMG hξMG) (hUpairMG hξMG hy₀MG)
        have hpairP₂ : ZFSet.pair ξ y₀ ∈ P₂ := by
          rw [hP₂]
          refine ⟨hpairMG, fun w hw => ?_⟩
          rw [hP₁]
          rcases ZFSet.mem_pair.mp hw with rfl | rfl
          · refine ⟨hSingMG hξMG, fun t ht => ?_⟩
            rw [ZFSet.mem_singleton] at ht
            exact ZFSet.mem_union.mpr (Or.inl (ht ▸ hξα))
          · refine ⟨hUpairMG hξMG hy₀MG, fun t ht => ?_⟩
            rcases ZFSet.mem_pair.mp ht with rfl | rfl
            · exact ZFSet.mem_union.mpr (Or.inl hξα)
            · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl))
        refine ⟨hpairP₂, ?_⟩
        rw [realize_bex_of_transitive hTransMG hαMG]
        refine ⟨ξ, hξα, ?_, ?_⟩
        · rw [ZFFormula.realize_isPair hTransMG hpairMG]
          rfl
        · rw [realize_ball_of_transitive hTransMG ⟨τ, hτM, hτName, rfl⟩]
          intro y hy
          rw [realize_ball_of_transitive hTransMG hhMG]
          intro z hzh
          rw [realize_not, ZFFormula.realize_isPair hTransMG (hTransMG hhMG hzh)]
          intro hzeq
          exact hno y hy (hzeq ▸ hzh)
    let f := f₁ ∪ f₂
    have hfMG : f ∈ genericExtension M poset.P G := hUnionMG (hUpairMG hf₁MG hf₂MG)
    refine ⟨α, hαMG, hαOrd, f, hfMG, ⟨?_, ?_⟩, ?_⟩
    · intro p hp
      rcases ZFSet.mem_union.mp hp with hp₁ | hp₂
      · obtain ⟨_, ξ, hξα, y, hy, rfl⟩ := (hmem_f₁ p).mp hp₁
        exact ZFSet.pair_mem_prod.mpr ⟨hξα, hy⟩
      · obtain ⟨ξ, hξα, rfl, _⟩ := (hmem_f₂ p).mp hp₂
        exact ZFSet.pair_mem_prod.mpr ⟨hξα, hy₀a⟩
    · intro ξ hξα
      obtain ⟨σ, hξσ, hσuniq⟩ := hgFunc.2 ξ hξα
      by_cases hval : val G σ ∈ val G τ
      · refine ⟨val G σ, ZFSet.mem_union.mpr (Or.inl ((hmem_f₁ _).mpr
          ⟨(hmem_h _).mpr ⟨ξ, σ, hξσ, rfl⟩, ξ, hξα, val G σ, hval, rfl⟩)), fun w hw => ?_⟩
        rcases ZFSet.mem_union.mp hw with hw₁ | hw₂
        · obtain ⟨hwh, _⟩ := (hmem_f₁ _).mp hw₁
          obtain ⟨ξ', σ', hξ'σ', hpair⟩ := (hmem_h _).mp hwh
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          rw [hσuniq σ' hξ'σ']
        · obtain ⟨ξ', _, hpair, hno⟩ := (hmem_f₂ _).mp hw₂
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair
          exact (hno (val G σ) hval ((hmem_h _).mpr ⟨ξ, σ, hξσ, rfl⟩)).elim
      · refine ⟨y₀, ZFSet.mem_union.mpr (Or.inr
          ((hmem_f₂ _).mpr ⟨ξ, hξα, rfl, fun y hy hξyh => ?_⟩)), fun w hw => ?_⟩
        · obtain ⟨ξ', σ', hξ'σ', hpair⟩ := (hmem_h _).mp hξyh
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          rw [hσuniq σ' hξ'σ'] at hy
          exact hval hy
        · rcases ZFSet.mem_union.mp hw with hw₁ | hw₂
          · obtain ⟨hwh, _, _, y, hy, hpair⟩ := (hmem_f₁ _).mp hw₁
            obtain ⟨ξ', σ', hξ'σ', hpair'⟩ := (hmem_h _).mp hwh
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair'
            rw [hσuniq σ' hξ'σ'] at hy
            exact (hval hy).elim
          · obtain ⟨_, _, hpair, _⟩ := (hmem_f₂ _).mp hw₂
            exact (ZFSet.pair_inj.mp hpair).2
    · intro y hy
      obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp hy
      obtain ⟨ξ, hξα, hξσ⟩ := hgSurj σ (mem_dom.mpr ⟨q, hσq⟩)
      exact ⟨ξ, hξα, ZFSet.mem_union.mpr (Or.inl ((hmem_f₁ _).mpr
        ⟨(hmem_h _).mpr ⟨ξ, σ, hξσ, rfl⟩, ξ, hξα, val G σ, hy, rfl⟩))⟩

/-! ### Main Theorem: `M[G]` is a `TransitiveModel` Extending `M` -/

/-- For any transitive model `M` of ZFC, forcing poset `poset` in `M`, and `M`-generic filter `G`,
the generic extension `M[G]` is a transitive model of all of ZFC. -/
theorem transitiveModel_genericExtension {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) :
    TransitiveModel (genericExtension M poset.P G) where
  trans := isTransitiveClass_genericExtension TransitiveModel.trans poset.P G
  nonempty := ⟨∅, subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M)⟩
  upair_mem := by
    rintro x y ⟨σ₁, hσ₁M, hσ₁N, rfl⟩ ⟨σ₂, hσ₂M, hσ₂N, rfl⟩
    exact ⟨upairName poset.one σ₁ σ₂,
      TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ₁M poset.one_mem)
        (TransitiveModel.pair_mem hσ₂M poset.one_mem),
      isName_upairName poset.one_mem_P hσ₁N hσ₂N, val_upairName hG.one_mem⟩
  sUnion_mem := by
    rintro x ⟨τ, hτM, hτN, rfl⟩
    exact ⟨unionName poset τ, unionName_mem poset hτM, isName_unionName poset hτN,
      val_unionName hG.toIsFilter⟩
  omega_mem := subset_genericExtension poset hG.one_mem TransitiveModel.omega_mem
  powerset := fun _ ha => genericExtension_powerset hG ha
  separation := genericExtension_separation hG
  collection := genericExtension_collection hG
  choice := fun _ ha => genericExtension_choice hG ha

/-- `M` is a transitive submodel of `M[G]`. -/
theorem transitiveSubmodel_genericExtension {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) :
    @TransitiveSubmodel M (genericExtension M poset.P G) _ (transitiveModel_genericExtension hG) :=
  @TransitiveSubmodel.mk M (genericExtension M poset.P G) _ (transitiveModel_genericExtension hG)
    (subset_genericExtension poset hG.one_mem)

/-- `M` and `M[G]` have the exact same ordinals. -/
theorem isOrdinal_mem_genericExtension_iff {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    α ∈ genericExtension M poset.P G ↔ α ∈ M := by
  constructor
  · rintro ⟨τ, hτM, _, rfl⟩
    have hle : (val G τ).rank ≤ τ.rank := rank_val_le G τ
    have hrankM : τ.rank.toZFSet ∈ M := rank_toZFSet_mem hτM
    rcases hle.eq_or_lt with heq | hlt
    · rw [← hα.toZFSet_rank_eq, heq]
      exact hrankM
    · rw [← hα.toZFSet_rank_eq]
      exact TransitiveModel.trans hrankM (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
  · exact fun h => subset_genericExtension poset hG.one_mem h

/-- Extend a countable transitive model `M : CTM` by an `M`-generic filter `G` to obtain a new
countable transitive model `M.extend poset hG : CTM`. -/
def CTM.extend (M : CTM.{u}) (poset : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) : CTM.{u} where
  carrier := genericExtension M.carrier poset.P G
  model := transitiveModel_genericExtension hG
  countable := countable_genericExtension M.countable poset.P G

end TopologyByExample.Forcing

end
end _Consolidated_002
