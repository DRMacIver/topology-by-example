/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import VaughtConjecture.Layer003
public import VaughtConjecture.Layer008
public import VaughtConjecture.Layer022
public import VaughtConjecture.Layer023

/-!
# `VaughtConjecture.Layer032`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CountedEncoding
section _Consolidated_001

/-! # The counted encoding on keyed values, and transport of finite certificates

The counted encoding `encT l S` (the counted code `code l S` of `Knight/CountedRecoding.lean`,
extended to every label by counting the keys of `S` at or below the label's key) is **strictly
monotone on keyed values** — `⊥`, `⊤`, and the ordinals whose key is a key of `S`, which include
every value of `S` and every replacement image of one at a threshold `≤ l` — preserves minima and
finite suprema there, and commutes with replacement at every threshold `≤ l`
(`encT_evr_of_le`).  Consequently a finite block-bridge certificate
(`Knight/FiniteBlockBridge.lean`)
for a target with a keyed table **transports field by field** to a certificate for the encoded
target (`FiniteBlockBridgeCertificate.encode`), so the coded locality holds whenever the uncoded
one has a keyed certificate (`transformsTo_encode`), with no normalization hypothesis.  The
collapses seen on foreign-keyed junk values (e.g. `ω·4` over `{ω·3 + 1}`) are exactly what
keyedness excludes.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Replacement below a self-visible bound -/

/-! ## The encoding on keyed values -/

section Keyed

variable (l : ℕ) (S : Finset Ordinal.{0})

/-- The counted code of an ordinal, on all ordinals (`code l S` of
`Knight/CountedRecoding.lean`). -/
noncomputable def encOrdK (v : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * (blockOf l S v : ℕ) + (min (finitePart v) l : ℕ)

theorem encOrdK_eq_code (v : Ordinal.{0}) : encOrdK l S v = code l S v := rfl

/-- The counted encoding on labels: `⊥`, `⊤` fixed, ordinals coded. -/
noncomputable def encT : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some α) => ofOrd (encOrdK l S α)

theorem encT_bot : encT l S ⊥ = ⊥ := rfl
theorem encT_top : encT l S ⊤ = ⊤ := rfl
theorem encT_ofOrd (α : Ordinal.{0}) : encT l S (ofOrd α) = ofOrd (encOrdK l S α) := rfl

/-- **Keyed values**: `⊥`, `⊤`, and ordinals whose key is a key of `S`. -/
def Keyed (x : ExtOrd) : Prop := x = ⊥ ∨ x = ⊤ ∨ ∃ α, x = ofOrd α ∧ keyOrd l α ∈ keys l S

theorem keyed_bot : Keyed l S ⊥ := Or.inl rfl
theorem keyed_top : Keyed l S ⊤ := Or.inr (Or.inl rfl)
theorem keyed_of_mem {v : Ordinal.{0}} (hv : v ∈ S) : Keyed l S (ofOrd v) :=
  Or.inr (Or.inr ⟨v, rfl, keyOrd_mem_keys l S hv⟩)

/-- Replacement at a threshold `≤ l` preserves the key. -/
theorem keyOrd_visibilityReplace {k : ℕ} (hk : k ≤ l) (α : Ordinal.{0}) {i : ℕ} (hi : i ≤ k) :
    keyOrd l (visibilityReplace α k i) = keyOrd l α := by
  unfold visibilityReplace
  split_ifs with hfp
  · unfold ordinalReplace keyOrd
    rw [finitePart_limitPart_add_nat, limitPart_limitPart_add_nat, ite_eq_left (by omega),
      ite_eq_left (by omega)]
  · rfl

/-- Replacement images of keyed values at thresholds `≤ l` are keyed. -/
theorem keyed_evr {k : ℕ} (hk : k ≤ l) {x : ExtOrd} (hx : Keyed l S x) {i : ℕ} (hi : i ≤ k) :
    Keyed l S (extVisibilityReplace x k i) := by
  rcases hx with rfl | rfl | ⟨α, rfl, hα⟩
  · exact keyed_bot l S
  · exact keyed_top l S
  · rw [extVisibilityReplace_ofOrd]
    exact Or.inr (Or.inr ⟨_, rfl, by rw [keyOrd_visibilityReplace l hk α hi]; exact hα⟩)

theorem keyed_min {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) : Keyed l S (min x y) := by
  rcases le_total x y with h | h
  · rw [min_eq_left h]; exact hx
  · rw [min_eq_right h]; exact hy

/-- **The encoder's clause 5 at thresholds `≤ l`**, on all values. -/
theorem encOrdK_evr_of_le {k : ℕ} (hk : k ≤ l) (α : Ordinal.{0}) {i : ℕ} (hi : i ≤ k) :
    encOrdK l S (visibilityReplace α k i) = visibilityReplace (encOrdK l S α) k i := by
  unfold encOrdK
  have hkey := keyOrd_visibilityReplace l hk α hi
  unfold blockOf
  rw [hkey]
  unfold visibilityReplace
  by_cases hfp : finitePart α < k
  · rw [ite_eq_left hfp]
    unfold ordinalReplace
    rw [finitePart_limitPart_add_nat, finitePart_mul_add, ite_eq_left (by omega), limitPart_mul_add,
      min_eq_left (by omega : i ≤ l)]
  · rw [ite_eq_right hfp, finitePart_mul_add, ite_eq_right (by
      intro h
      have := min_le_left (finitePart α) l
      omega)]

theorem encT_evr_of_le {k : ℕ} (hk : k ≤ l) (x : ExtOrd) {i : ℕ} (hi : i ≤ k) :
    encT l S (extVisibilityReplace x k i) = extVisibilityReplace (encT l S x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rfl
  · rfl
  · rw [extVisibilityReplace_ofOrd, encT_ofOrd, encT_ofOrd, extVisibilityReplace_ofOrd,
      encOrdK_evr_of_le l S hk α hi]

theorem keyOrd_mono_of_le {v v' : Ordinal.{0}} (h : v ≤ v') : keyOrd l v ≤ keyOrd l v' := by
  unfold keyOrd
  split_ifs with h1 h2 h2
  · exact limitPart_mono h
  · exact (limitPart_le v).trans h
  · rcases lt_or_ge (limitPart v) (limitPart v') with hlt | hge
    · rw [← limitPart_add_finitePart v]
      exact limitPart_add_nat_le_of_lt hlt _
    · have heq : limitPart v = limitPart v' := le_antisymm (limitPart_mono h) hge
      have := finitePart_le_of_le_of_limitPart_eq h heq
      omega
  · exact h

/-- **Strict monotonicity of the encoding on keyed ordinals.** -/
theorem encOrdK_lt_keyed {v v' : Ordinal.{0}} (hv : keyOrd l v ∈ keys l S)
    (hv' : keyOrd l v' ∈ keys l S) (h : v < v') : encOrdK l S v < encOrdK l S v' := by
  unfold encOrdK
  have hb : blockOf l S v ≤ blockOf l S v' := blockOfKey_mono l S (keyOrd_mono_of_le l h.le)
  rcases Nat.lt_or_ge (blockOf l S v) (blockOf l S v') with hlt | hge
  · calc Ordinal.omega0 * (blockOf l S v : ℕ) + (min (finitePart v) l : ℕ)
        < Ordinal.omega0 * (blockOf l S v : ℕ) + Ordinal.omega0 :=
          (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
      _ = Ordinal.omega0 * ((blockOf l S v + 1 : ℕ) : Ordinal) := by
          rw [Nat.cast_succ, mul_add, mul_one]
      _ ≤ Ordinal.omega0 * (blockOf l S v' : ℕ) := by gcongr; exact_mod_cast hlt
      _ ≤ _ := le_self_add
  · have heq : blockOf l S v = blockOf l S v' := le_antisymm hb hge
    rw [heq]
    apply (add_lt_add_iff_left _).mpr
    have hk : keyOrd l v = keyOrd l v' := blockOfKey_injOn l S hv hv' heq
    unfold keyOrd at hk
    split_ifs at hk with h1 h2 h2
    · have hfp : finitePart v < finitePart v' := by
        by_contra hc
        exact absurd h (not_lt.mpr (le_of_finitePart_le hk.symm (not_lt.mp hc)))
      exact_mod_cast (show min (finitePart v) l < min (finitePart v') l by omega)
    · exfalso; have := congrArg finitePart hk; rw [finitePart_limitPart] at this; omega
    · exfalso; have := congrArg finitePart hk; rw [finitePart_limitPart] at this; omega
    · exact absurd hk h.ne

theorem encT_lt_keyed {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) (h : x < y) :
    encT l S x < encT l S y := by
  rcases hy with rfl | rfl | ⟨v', rfl, hv'⟩
  · exact absurd h not_lt_bot
  · rcases hx with rfl | rfl | ⟨v, rfl, hv⟩
    · rw [encT_bot, encT_top]; exact bot_lt_top
    · exact absurd h (lt_irrefl _)
    · rw [encT_ofOrd, encT_top]; exact ofOrd_lt_top _
  · rcases hx with rfl | rfl | ⟨v, rfl, hv⟩
    · rw [encT_bot, encT_ofOrd]; exact bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
    · exact absurd h (not_lt.mpr le_top)
    · rw [encT_ofOrd, encT_ofOrd]
      have hvv' : v < v' := by
        by_contra hc; exact absurd h (not_lt.mpr (ofOrd_le_ofOrd.mpr (not_lt.mp hc)))
      exact WithBot.coe_lt_coe.mpr (WithTop.coe_lt_coe.mpr (encOrdK_lt_keyed l S hv hv' hvv'))

theorem encT_le_keyed {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) (h : x ≤ y) :
    encT l S x ≤ encT l S y := by
  rcases h.lt_or_eq with hlt | rfl
  · exact (encT_lt_keyed l S hx hy hlt).le
  · exact le_rfl

theorem encT_le_iff_keyed {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) :
    encT l S x ≤ encT l S y ↔ x ≤ y := by
  refine ⟨fun h => ?_, encT_le_keyed l S hx hy⟩
  by_contra hc
  exact absurd h (not_le.mpr (encT_lt_keyed l S hy hx (not_le.mp hc)))

theorem encT_min_keyed {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) :
    encT l S (min x y) = min (encT l S x) (encT l S y) := by
  rcases le_total x y with h | h
  · rw [min_eq_left h, min_eq_left (encT_le_keyed l S hx hy h)]
  · rw [min_eq_right h, min_eq_right (encT_le_keyed l S hy hx h)]

theorem encT_eq_bot_iff (x : ExtOrd) : encT l S x = ⊥ ↔ x = ⊥ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · simp only [encT_bot]
  · simp only [encT_top, top_ne_bot]
  · rw [encT_ofOrd]; simp only [ofOrd_ne_bot]

/-- The encoding of a finite supremum of keyed values is the supremum of the encodings. -/
theorem encT_finsetSup {ι : Type*} (s : Finset ι) (f : ι → ExtOrd) (hf : ∀ i ∈ s, Keyed l S (f i)) :
    encT l S (s.sup f) = s.sup fun i => encT l S (f i) := by
  classical
  rcases Finset.eq_empty_or_nonempty s with rfl | hne
  · simp only [Finset.sup_empty, encT_bot]
  · obtain ⟨i₀, hi₀, hsup⟩ := Finset.exists_mem_eq_sup s hne f
    apply le_antisymm
    · rw [hsup]; exact Finset.le_sup (f := fun i => encT l S (f i)) hi₀
    · apply Finset.sup_le
      intro i hi
      exact encT_le_keyed l S (hf i hi) (hsup ▸ hf i₀ hi₀) (hsup ▸ Finset.le_sup (f := f) hi)

end Keyed

/-! ## Transport of certificates -/

section Transport

variable (l : ℕ) (S : Finset Ordinal.{0}) {D : Type*} [Finite D] (grade : D → ℕ)
  (source target : D → ExtOrd)

theorem finiteTargetSuppressor_eq (k : ℕ) :
    finiteTargetSuppressor grade target k =
      (@Finset.univ D (Fintype.ofFinite D)).sup fun d => if k ≤ grade d then target d else ⊥ := rfl

/-- The canonical suppressor of the encoded target is the encoded canonical suppressor. -/
theorem finiteTargetSuppressor_encode (ht : ∀ d, Keyed l S (target d)) (k : ℕ) :
    finiteTargetSuppressor grade (fun d => encT l S (target d)) k =
      encT l S (finiteTargetSuppressor grade target k) := by
  classical
  rw [finiteTargetSuppressor_eq, finiteTargetSuppressor_eq]
  rw [encT_finsetSup l S _ _ (fun d _ => by
    split_ifs
    · exact ht d
    · exact keyed_bot l S)]
  congr 1
  funext d
  split_ifs <;> rfl

theorem finiteTargetSuppressor_keyed (ht : ∀ d, Keyed l S (target d)) (k : ℕ) :
    Keyed l S (finiteTargetSuppressor grade target k) := by
  classical
  rw [finiteTargetSuppressor_eq]
  rcases Finset.eq_empty_or_nonempty (@Finset.univ D (Fintype.ofFinite D)) with he | hne
  · rw [he]; exact keyed_bot l S
  · obtain ⟨d, -, hsup⟩ := Finset.exists_mem_eq_sup _ hne
      fun d => if k ≤ grade d then target d else ⊥
    rw [hsup]
    split_ifs
    · exact ht d
    · exact keyed_bot l S

/-- The encoded lower envelope is the lower envelope of the encoded table. -/
theorem finiteLowerEnvelope_encode (s : Finset ExtOrd) (table : ExtOrd → ExtOrd)
    (hs : ∀ y ∈ s, Keyed l S (table y)) (x : ExtOrd) :
    finiteLowerEnvelope s (fun y => encT l S (table y)) x =
      encT l S (finiteLowerEnvelope s table x) := by
  unfold finiteLowerEnvelope
  rw [encT_finsetSup l S s _ (fun y hy => by
    split_ifs
    · exact hs y hy
    · exact keyed_bot l S)]
  congr 1
  funext y
  split_ifs <;> rfl

variable {l S grade source target}

/-- **Transport of a keyed certificate along the counted encoding**, with the coding grade at
least every grade. -/
noncomputable def FiniteBlockBridgeCertificate.encode
    (C : FiniteBlockBridgeCertificate grade source target)
    (hl : ∀ d, grade d ≤ l) (ht : ∀ d, Keyed l S (target d))
    (hkeyed : ∀ y ∈ C.tableDomain, Keyed l S (C.table y)) :
    FiniteBlockBridgeCertificate grade source (fun d => encT l S (target d)) where
  tableDomain := C.tableDomain
  table := fun y => encT l S (C.table y)
  bottom := fun y hy hb => by rw [C.bottom y hy hb, encT_bot]
  monotone := fun a ha b hb hab =>
    encT_le_keyed l S (hkeyed a ha) (hkeyed b hb) (C.monotone a ha b hb hab)
  orbit := by
    intro x hx k i hi hact
    rw [finiteTargetSuppressor_encode l S grade target ht,
      encT_le_iff_keyed l S (hkeyed x hx)
        (finiteTargetSuppressor_keyed l S grade target ht k)] at hact
    dsimp only
    rcases C.orbit x hx k i hi hact with hbot | ⟨hmem, hcomm⟩
    · left; rw [hbot, encT_bot]
    · -- the threshold is at most `l`: above every grade the suppressor is `⊥`, forcing `⊥`
      by_cases hk : k ≤ l
      · right
        exact ⟨hmem, by rw [hcomm, encT_evr_of_le l S hk _ hi]⟩
      · left
        have := finiteTargetSuppressor_eq_bot_of_lt grade target hl (Nat.lt_of_not_ge hk)
        rw [this] at hact
        rw [le_bot_iff.mp hact, encT_bot]
  bridge := by
    intro x k hact i hi z hz hzx
    rw [finiteLowerEnvelope_encode l S C.tableDomain C.table hkeyed,
      finiteTargetSuppressor_encode l S grade target ht] at hact
    -- the envelope is keyed: a supremum of keyed values
    have henv : Keyed l S (finiteLowerEnvelope C.tableDomain C.table x) := by
      classical
      unfold finiteLowerEnvelope
      rcases Finset.eq_empty_or_nonempty C.tableDomain with he | hne
      · rw [he]; exact keyed_bot l S
      · obtain ⟨y, hy, hsup⟩ := Finset.exists_mem_eq_sup _ hne
          fun y => if y ≤ x then C.table y else ⊥
        rw [hsup]
        split_ifs
        · exact hkeyed y hy
        · exact keyed_bot l S
    rw [encT_le_iff_keyed l S henv (finiteTargetSuppressor_keyed l S grade target ht k)] at hact
    dsimp only
    rcases C.bridge x k hact i hi z hz hzx with hbot | ⟨y, hy, hyx, hzy⟩
    · left; rw [hbot, encT_bot]
    · right
      refine ⟨y, hy, hyx, ?_⟩
      by_cases hk : k ≤ l
      · rw [← encT_evr_of_le l S hk _ hi]
        exact encT_le_keyed l S (hkeyed z hz) (keyed_evr l S hk (hkeyed y hy) hi) hzy
      · -- above every grade the suppressor is `⊥`, so the envelope, hence the table at `z`, is `⊥`
        have := finiteTargetSuppressor_eq_bot_of_lt grade target hl (Nat.lt_of_not_ge hk)
        rw [this] at hact
        have hz0 : C.table z = ⊥ := by
          have h1 : C.table z ≤ finiteLowerEnvelope C.tableDomain C.table x := by
            -- `z ≤ x ⊔⁺ₖ i` does not give `z ≤ x`; use the bridge's own conclusion instead
            calc C.table z ≤ extVisibilityReplace (C.table y) k i := hzy
              _ = ⊥ := by
                have hy0 : C.table y ≤ finiteLowerEnvelope C.tableDomain C.table x := by
                  have hterm := Finset.le_sup (s := C.tableDomain)
                    (f := fun w => if w ≤ x then C.table w else ⊥) hy
                  simpa only [finiteLowerEnvelope, hyx, ite_true] using hterm
                rw [le_bot_iff.mp (hy0.trans hact), extVisibilityReplace_bot]
              _ ≤ _ := bot_le
          exact le_bot_iff.mp (h1.trans hact)
        rw [hz0, encT_bot]; exact bot_le
  source_mem := C.source_mem
  realizes := fun d => by
    rw [finiteTargetSuppressor_encode l S grade target ht, ← encT_min_keyed l S
      (hkeyed _ (C.source_mem d)) (finiteTargetSuppressor_keyed l S grade target ht _),
      ← C.realizes d]

/-- **The coded closure from a keyed certificate**: if the uncoded locality has a keyed finite
certificate and the coded target is orderly, the coded locality holds. -/
theorem transformsTo_encode (C : FiniteBlockBridgeCertificate grade source target)
    (hl : ∀ d, grade d ≤ l) (ht : ∀ d, Keyed l S (target d))
    (hkeyed : ∀ y ∈ C.tableDomain, Keyed l S (C.table y))
    (hord : IsOrderly grade fun d => encT l S (target d)) :
    TransformsTo grade source fun d => encT l S (target d) :=
  (C.encode hl ht hkeyed).transformsTo hord

omit [Finite D] in
/-- Orderliness of the coded target follows from orderliness of the target, since the encoding
commutes with the self-visibility replacement at grades `≤ l`. -/
theorem isOrderly_encode (hl : ∀ d, grade d ≤ l) (hord : IsOrderly grade target) :
    IsOrderly grade fun d => encT l S (target d) := by
  intro d
  show encT l S (target d) = extVisibilityReplace (encT l S (target d)) (grade d) (grade d)
  rw [← encT_evr_of_le l S (hl d) _ le_rfl, ← hord d]

end Transport

open Transform Value ExtOrd

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FiniteFloorCompletion
section _Consolidated_002

/-! # Finite floor completion for the block-bridge kernel

Port of the sibling's finite floor-completion lemmas (its `PaperFiniteBlockFloorDomain`,
`PaperFiniteBlockFloorCompletion`, `PaperFiniteFullStripBridge`,
`PaperFiniteBottomAwareFloorBridge`)
to V-C's kernel `Knight/FiniteBlockBridge.lean` — the lemmas only, not the sibling's stack
architecture.

* `blockFloor` — the limit part of an ordinal label (`⊥`, `⊤` fixed); `stripDomain K s` — a
  finite inventory completed by the full strips `⌊x⌋ + i`, `i ≤ K`, of its blocks: closed under
  every replacement at thresholds `≤ K` (`stripDomain_closed`), containing every floor.
* `roundUp s` — raise an unrepresented initial part of a block to the block's least represented
  input: monotone, identity on `s`, block-preserving, commuting with bounded replacements when `s`
  is closed (`roundUp_commutes`), and landing in `s` on the strip domain (`roundUp_mem`).
* `exists_source_below_replace` — on a full-strip domain, every domain point visible below a
  replaced input is dominated by the replacement of a domain point below the original input; hence
  the bounded bridge (`fullStrip_bridge`) from monotonicity and bounded commutation.
* `FloorSupport` / `bridge_tail_of_floorSupport` — above the suppressor cutoff only nonbottom
  floor support is needed; a shifter whose `⊥`-fibre is a union of blocks (`bot_of_same_block`, from
  clause 5 at `⊥`) supplies it.
* `floorCompletion` — the assembled table `τ ∘ roundUp s` on `stripDomain K s` has bottom,
  monotonicity, the weak orbit law and the unrestricted bridge, from a bounded, monotone,
  bottom-preserving shifter commuting with all bounded replacements.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Block floors -/

/-- The block floor of a label. -/
noncomputable def blockFloor : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some a) => ofOrd (limitPart a)

@[simp] theorem blockFloor_bot : blockFloor ⊥ = ⊥ := rfl
@[simp] theorem blockFloor_top : blockFloor ⊤ = ⊤ := rfl
@[simp] theorem blockFloor_ofOrd (a : Ordinal.{0}) :
    blockFloor (ofOrd a) = ofOrd (limitPart a) := rfl

theorem blockFloor_le (x : ExtOrd) : blockFloor x ≤ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact le_rfl
  · exact le_rfl
  · rw [blockFloor_ofOrd, ofOrd_le_ofOrd]; exact limitPart_le a

theorem blockFloor_idem (x : ExtOrd) : blockFloor (blockFloor x) = blockFloor x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rfl
  · rfl
  · rw [blockFloor_ofOrd, blockFloor_ofOrd, limitPart_idem]

theorem blockFloor_mono {x y : ExtOrd} (h : x ≤ y) : blockFloor x ≤ blockFloor y := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp h]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact absurd h (not_ofOrd_le_bot a)
    · exact le_top
    · rw [blockFloor_ofOrd, blockFloor_ofOrd, ofOrd_le_ofOrd]
      exact limitPart_mono (ofOrd_le_ofOrd.mp h)

theorem blockFloor_evr (x : ExtOrd) (k i : ℕ) :
    blockFloor (extVisibilityReplace x k i) = blockFloor x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rfl
  · rfl
  · rw [extVisibilityReplace_ofOrd, blockFloor_ofOrd, blockFloor_ofOrd, ofOrd_inj]
    unfold visibilityReplace
    split_ifs
    · exact limitPart_limitPart_add_nat a i
    · rfl

theorem blockFloor_eq_of_between {x y z : ExtOrd} (hxy : x ≤ y) (hyz : y ≤ z)
    (hxz : blockFloor x = blockFloor z) : blockFloor y = blockFloor x :=
  le_antisymm (hxz ▸ blockFloor_mono hyz) (blockFloor_mono hxy)

/-- A moving replacement at offset `0` is the block floor. -/
theorem evr_zero_eq_blockFloor {a : Ordinal.{0}} {k : ℕ} (h : finitePart a < k) :
    extVisibilityReplace (ofOrd a) k 0 = blockFloor (ofOrd a) := by
  rw [extVisibilityReplace_of_finitePart_lt h, blockFloor_ofOrd, Nat.cast_zero, add_zero]

/-! ## The strip domain -/

/-- The full strips of the blocks of a finite inventory, through offset `K`. -/
noncomputable def stripDomain (K : ℕ) (s : Finset ExtOrd) : Finset ExtOrd :=
  s ∪ s.biUnion fun x =>
    match x with
    | some (some a) => (Finset.range (K + 1)).image fun i : ℕ => ofOrd (limitPart a + i)
    | _ => ∅

theorem subset_stripDomain (K : ℕ) (s : Finset ExtOrd) : s ⊆ stripDomain K s :=
  Finset.subset_union_left

theorem mem_stripDomain_of_lp {K : ℕ} {s : Finset ExtOrd} {a : Ordinal.{0}} (ha : ofOrd a ∈ s)
    {i : ℕ} (hi : i ≤ K) : ofOrd (limitPart a + i) ∈ stripDomain K s := by
  apply Finset.mem_union_right
  exact Finset.mem_biUnion.mpr ⟨ofOrd a, ha,
    Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (by omega), rfl⟩⟩

theorem stripDomain_exists_sameBlock {K : ℕ} {s : Finset ExtOrd} {z : ExtOrd}
    (hz : z ∈ stripDomain K s) : ∃ x ∈ s, blockFloor z = blockFloor x := by
  rcases Finset.mem_union.mp hz with h | h
  · exact ⟨z, h, rfl⟩
  · obtain ⟨x, hx, hm⟩ := Finset.mem_biUnion.mp h
    rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
    · simp only [Finset.notMem_empty] at hm
    · simp only [Finset.notMem_empty] at hm
    · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hm
      exact ⟨ofOrd a, hx, by rw [blockFloor_ofOrd, blockFloor_ofOrd, limitPart_limitPart_add_nat]⟩

theorem stripDomain_fullStrips {K : ℕ} {s : Finset ExtOrd} {a : Ordinal.{0}}
    (ha : ofOrd a ∈ stripDomain K s) {i : ℕ} (hi : i ≤ K) :
    ofOrd (limitPart a + i) ∈ stripDomain K s := by
  obtain ⟨x, hx, hb⟩ := stripDomain_exists_sameBlock ha
  rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
  · rw [blockFloor_ofOrd, blockFloor_bot] at hb; exact absurd hb (ofOrd_ne_bot _)
  · rw [blockFloor_ofOrd, blockFloor_top] at hb; exact absurd hb (ofOrd_ne_top _)
  · rw [blockFloor_ofOrd, blockFloor_ofOrd, ofOrd_inj] at hb
    rw [hb]
    exact mem_stripDomain_of_lp hx hi

theorem stripDomain_floor_mem {K : ℕ} {s : Finset ExtOrd} {z : ExtOrd} (hz : z ∈ stripDomain K s) :
    blockFloor z ∈ stripDomain K s := by
  rcases ExtOrd.cases z with rfl | rfl | ⟨a, rfl⟩
  · exact hz
  · exact hz
  · rw [blockFloor_ofOrd]
    have := stripDomain_fullStrips hz (Nat.zero_le K)
    rwa [Nat.cast_zero, add_zero] at this

/-- **The strip domain is closed under every replacement at thresholds `≤ K`.** -/
theorem stripDomain_closed {K : ℕ} {s : Finset ExtOrd} {z : ExtOrd} (hz : z ∈ stripDomain K s)
    {k i : ℕ} (hk : k ≤ K) (hi : i ≤ k) : extVisibilityReplace z k i ∈ stripDomain K s := by
  rcases ExtOrd.cases z with rfl | rfl | ⟨a, rfl⟩
  · simpa only [extVisibilityReplace_bot] using hz
  · simpa only [extVisibilityReplace_top] using hz
  · by_cases hfp : finitePart a < k
    · rw [extVisibilityReplace_of_finitePart_lt hfp]; exact stripDomain_fullStrips hz (hi.trans hk)
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfp)]; exact hz

/-! ## Rounding up to the least represented input of a block -/

open Classical in
/-- The represented inputs of the block of `x`. -/
noncomputable def sourceBlock (s : Finset ExtOrd) (x : ExtOrd) : Finset ExtOrd :=
  s.filter fun y => blockFloor y = blockFloor x

open Classical in
/-- Raise `x` to at least the least represented input of its block. -/
noncomputable def roundUp (s : Finset ExtOrd) (x : ExtOrd) : ExtOrd :=
  if h : (sourceBlock s x).Nonempty then max x ((sourceBlock s x).min' h) else x

theorem sourceBlock_eq {s : Finset ExtOrd} {x y : ExtOrd} (h : blockFloor x = blockFloor y) :
    sourceBlock s x = sourceBlock s y := by
  classical
  unfold sourceBlock; simp only [h]

theorem le_roundUp (s : Finset ExtOrd) (x : ExtOrd) : x ≤ roundUp s x := by
  classical
  unfold roundUp; split_ifs
  · exact le_max_left _ _
  · exact le_rfl

theorem roundUp_of_mem {s : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ s) : roundUp s x = x := by
  classical
  have hm : x ∈ sourceBlock s x := Finset.mem_filter.mpr ⟨hx, rfl⟩
  unfold roundUp
  rw [dite_eq_left ⟨x, hm⟩, max_eq_left (Finset.min'_le _ _ hm)]

theorem blockFloor_roundUp (s : Finset ExtOrd) (x : ExtOrd) :
    blockFloor (roundUp s x) = blockFloor x := by
  classical
  unfold roundUp
  split_ifs with h
  · have hm := (Finset.mem_filter.mp (Finset.min'_mem (sourceBlock s x) h)).2
    rcases le_total x ((sourceBlock s x).min' h) with hx | hx
    · rw [max_eq_right hx]; exact hm
    · rw [max_eq_left hx]
  · rfl

theorem roundUp_mono (s : Finset ExtOrd) : Monotone (roundUp s) := by
  classical
  intro x y hxy
  by_cases hb : blockFloor x = blockFloor y
  · have hs := sourceBlock_eq (s := s) hb
    unfold roundUp
    rw [hs]
    split_ifs
    · exact max_le_max_right _ hxy
    · exact hxy
  · apply le_trans ?_ (le_roundUp s y)
    by_contra hn
    exact hb (blockFloor_eq_of_between hxy (not_le.mp hn).le (blockFloor_roundUp s x).symm).symm

theorem roundUp_bot (s : Finset ExtOrd) : roundUp s ⊥ = ⊥ := by
  have h := blockFloor_roundUp s ⊥
  rw [blockFloor_bot] at h
  rcases ExtOrd.cases (roundUp s ⊥) with h0 | h0 | ⟨a, h0⟩
  · exact h0
  · rw [h0] at h; exact absurd h (by simp)
  · rw [h0] at h; exact absurd h (by simp)

theorem roundUp_mem_of_nonempty {s : Finset ExtOrd} {x : ExtOrd} (h : (sourceBlock s x).Nonempty)
    (hle : x ≤ (sourceBlock s x).min' h) : roundUp s x ∈ s := by
  classical
  unfold roundUp
  rw [dite_eq_left h, max_eq_right hle]
  exact (Finset.mem_filter.mp (Finset.min'_mem _ h)).1

/-- **Rounding commutes with bounded replacements** when the inventory is closed under them: a
low minimum forces its own block floor to be represented; otherwise it is fixed by every bounded
replacement. -/
theorem roundUp_commutes (s : Finset ExtOrd) (K : ℕ)
    (hClosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace x k i ∈ s)
    (x : ExtOrd) (k i : ℕ) (hk : k ≤ K) (hi : i ≤ k) :
    roundUp s (extVisibilityReplace x k i) = extVisibilityReplace (roundUp s x) k i := by
  classical
  have hs := sourceBlock_eq (s := s) (blockFloor_evr x k i)
  unfold roundUp
  rw [hs]
  split_ifs with h
  · set m := (sourceBlock s x).min' h with hm_def
    have hm : m ∈ sourceBlock s x := Finset.min'_mem _ _
    have hmS := (Finset.mem_filter.mp hm).1
    have hmB := (Finset.mem_filter.mp hm).2
    by_cases hv : SelfVis K m
    · have hvk : extVisibilityReplace m k i = m := evr_eq_self_of_selfVis (selfVis_mono hv hk) i
      rw [(extVisibilityReplace_mono k i hi).map_max, hvk]
    · -- `m` is an ordinal moving at `K`; its floor is represented and below it
      rcases ExtOrd.cases m with hm0 | hm0 | ⟨a, hma⟩
      · exact absurd (hm0 ▸ selfVis_bot K) hv
      · exact absurd (hm0 ▸ (rfl : SelfVis K ⊤)) hv
      · have hfp : finitePart a < K := by
          by_contra hc
          exact hv (hma ▸ selfVis_ofOrd_iff.mpr (not_lt.mp hc))
        have hf : blockFloor m ∈ s := by
          have := hClosed m hmS K 0 le_rfl (Nat.zero_le _)
          rwa [hma, evr_zero_eq_blockFloor hfp, ← hma] at this
        have hfB : blockFloor (blockFloor m) = blockFloor x := by
          rw [blockFloor_idem, hmB]
        have hmf : m ≤ blockFloor m :=
          Finset.min'_le _ _ (Finset.mem_filter.mpr ⟨hf, hfB⟩)
        have hmx : m ≤ x := hmf.trans (by rw [hmB]; exact blockFloor_le x)
        have hmr : m ≤ extVisibilityReplace x k i := hmf.trans (by
          rw [hmB, ← blockFloor_evr x k i]; exact blockFloor_le _)
        rw [max_eq_left hmx, max_eq_left hmr]
  · rfl

/-- The rounded floor of a represented input is represented. -/
theorem roundUp_floor_mem {s : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ s) :
    roundUp s (blockFloor x) ∈ s := by
  classical
  have hxB : x ∈ sourceBlock s (blockFloor x) :=
    Finset.mem_filter.mpr ⟨hx, (blockFloor_idem x).symm⟩
  apply roundUp_mem_of_nonempty ⟨x, hxB⟩
  have hm := Finset.min'_mem (sourceBlock s (blockFloor x)) ⟨x, hxB⟩
  have hmB := (Finset.mem_filter.mp hm).2
  rw [blockFloor_idem] at hmB
  exact hmB.symm.le.trans (blockFloor_le _)

/-- **Every strip point rounds back into the inventory.** -/
theorem roundUp_mem (K : ℕ) (s : Finset ExtOrd)
    (hClosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace x k i ∈ s)
    {z : ExtOrd} (hz : z ∈ stripDomain K s) : roundUp s z ∈ s := by
  rcases Finset.mem_union.mp hz with hz | hz
  · rw [roundUp_of_mem hz]; exact hz
  · obtain ⟨x, hx, hm⟩ := Finset.mem_biUnion.mp hz
    rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
    · simp only [Finset.notMem_empty] at hm
    · simp only [Finset.notMem_empty] at hm
    · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hm
      have hi' : i ≤ K := by have := Finset.mem_range.mp hi; omega
      rcases Nat.eq_zero_or_pos K with hK | hK
      · subst hK
        have hi0 : i = 0 := by omega
        subst hi0
        rw [Nat.cast_zero, add_zero, ← blockFloor_ofOrd]
        exact roundUp_floor_mem hx
      · have hz' : ofOrd (limitPart a + i) = extVisibilityReplace (blockFloor (ofOrd a)) K i := by
          rw [blockFloor_ofOrd,
            extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart]; exact hK),
            limitPart_idem]
        rw [hz', roundUp_commutes s K hClosed _ K i le_rfl hi']
        exact hClosed _ (roundUp_floor_mem hx) K i le_rfl hi'

/-! ## The bottom fibre of a faithful shifter is a union of blocks -/

/-- A shifter whose `⊥`-points propagate to all their replacements is `⊥` on whole blocks. -/
theorem bot_of_same_block {f : ExtOrd → ExtOrd}
    (hbot : ∀ x, f x = ⊥ → ∀ k i, i ≤ k → f (extVisibilityReplace x k i) = ⊥)
    {x y : ExtOrd} (hb : blockFloor x = blockFloor y) (hx : f x = ⊥) : f y = ⊥ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact hx
    · exact absurd hb (by simp)
    · rw [blockFloor_bot, blockFloor_ofOrd] at hb; exact absurd hb.symm (ofOrd_ne_bot _)
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact absurd hb (by simp)
    · exact hx
    · rw [blockFloor_top, blockFloor_ofOrd] at hb; exact absurd hb.symm (ofOrd_ne_top _)
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · rw [blockFloor_ofOrd, blockFloor_bot] at hb; exact absurd hb (ofOrd_ne_bot _)
    · rw [blockFloor_ofOrd, blockFloor_top] at hb; exact absurd hb (ofOrd_ne_top _)
    · rw [blockFloor_ofOrd, blockFloor_ofOrd, ofOrd_inj] at hb
      -- replace `a` at a threshold above both finite parts by the finite part of `b`
      have h := hbot _ hx (max (finitePart a) (finitePart b) + 1) (finitePart b) (by omega)
      rw [extVisibilityReplace_of_finitePart_lt (by omega), hb, limitPart_add_finitePart] at h
      exact h

/-! ## The bottom-aware tail of the bridge -/

/-- Only nonbottom points strictly above their floor need a blocker. -/
def FloorSupport (s : Finset ExtOrd) (f : ExtOrd → ExtOrd) : Prop :=
  ∀ z ∈ s, blockFloor z < z → f z ≠ ⊥ → ∃ y ∈ s, y ≤ blockFloor z ∧ f y ≠ ⊥

theorem table_eq_bot_after_replace_of_floorSupport (s : Finset ExtOrd) (f : ExtOrd → ExtOrd)
    (hFloor : FloorSupport s f) (x : ExtOrd) (k i : ℕ)
    (hActive : finiteLowerEnvelope s f x ≤ ⊥) (z : ExtOrd) (hz : z ∈ s)
    (hzReplace : z ≤ extVisibilityReplace x k i) : f z = ⊥ := by
  have hOld : ∀ y ∈ s, y ≤ x → f y = ⊥ := by
    intro y hy hyx
    apply le_bot_iff.mp
    have hTerm := Finset.le_sup (s := s) (f := fun w => if w ≤ x then f w else ⊥) hy
    have hfy : f y ≤ finiteLowerEnvelope s f x := by
      simpa only [finiteLowerEnvelope, ite_eq_left hyx] using hTerm
    exact hfy.trans hActive
  by_cases hzOld : z ≤ x
  · exact hOld z hz hzOld
  · by_contra hzBot
    have hFloorLe : blockFloor z ≤ x :=
      calc blockFloor z ≤ blockFloor (extVisibilityReplace x k i) := blockFloor_mono hzReplace
        _ = blockFloor x := blockFloor_evr x k i
        _ ≤ x := blockFloor_le x
    obtain ⟨y, hy, hyFloor, hyBot⟩ := hFloor z hz (hFloorLe.trans_lt (lt_of_not_ge hzOld)) hzBot
    exact hyBot (hOld y hy (hyFloor.trans hFloorLe))

/-- A `⊥` suppressor supplies every tail bridge from floor support alone. -/
theorem bridge_tail_of_floorSupport (s : Finset ExtOrd) (f : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (K : ℕ) (hTail : ∀ k, K < k → g k = ⊥) (hFloor : FloorSupport s f)
    (x : ExtOrd) (k : ℕ) (hk : K < k) (hActive : finiteLowerEnvelope s f x ≤ g k) (i : ℕ)
    (z : ExtOrd) (hz : z ∈ s) (hzReplace : z ≤ extVisibilityReplace x k i) :
    f z = ⊥ ∨ ∃ y ∈ s, y ≤ x ∧ f z ≤ extVisibilityReplace (f y) k i :=
  Or.inl (table_eq_bot_after_replace_of_floorSupport s f hFloor x k i
    (hActive.trans_eq (hTail k hk)) z hz hzReplace)

/-! ## The full-strip bridge below the controller grade -/

theorem limitPart_le_of_le_limitPart_add {a b : Ordinal.{0}} {i : ℕ} (h : a ≤ limitPart b + i) :
    limitPart a ≤ limitPart b := by
  have := limitPart_mono h
  rwa [limitPart_limitPart_add_nat] at this

theorem finitePart_le_of_le_limitPart_add {a b : Ordinal.{0}} {i : ℕ} (h : a ≤ limitPart b + i)
    (heq : limitPart a = limitPart b) : finitePart a ≤ i := by
  rw [← limitPart_add_finitePart a, heq] at h
  exact_mod_cast (add_le_add_iff_left _).mp h

/-- **On a full-strip domain, every point visible below a replaced input is dominated by the
replacement of a point below the original input.** -/
theorem exists_source_below_replace (K : ℕ) (t : Finset ExtOrd)
    (hStrip : ∀ a : Ordinal.{0}, ofOrd a ∈ t → ∀ i : ℕ, i ≤ K → ofOrd (limitPart a + i) ∈ t)
    (x : ExtOrd) {k i : ℕ} (hk : k ≤ K) (_hi : i ≤ k) {z : ExtOrd} (hz : z ∈ t)
    (hzx : z ≤ extVisibilityReplace x k i) :
    ∃ y ∈ t, y ≤ x ∧ z ≤ extVisibilityReplace y k i := by
  rcases ExtOrd.cases z with rfl | rfl | ⟨a, rfl⟩
  · exact ⟨⊥, hz, bot_le, le_rfl⟩
  · have hx : x = ⊤ := by
      rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
      · rw [extVisibilityReplace_bot] at hzx; exact absurd hzx (by simp)
      · rfl
      · rw [extVisibilityReplace_ofOrd] at hzx; exact absurd (top_le_iff.mp hzx) (ofOrd_ne_top _)
    exact ⟨⊤, hz, hx ▸ le_rfl, le_rfl⟩
  · -- the strip points `⌊a⌋ + k` (fixed by the replacement) and `⌊a⌋` (the floor)
    have hstripK : ofOrd (limitPart a + k) ∈ t := hStrip a hz k hk
    have hfixK : extVisibilityReplace (ofOrd (limitPart a + k)) k i = ofOrd (limitPart a + k) :=
      extVisibilityReplace_of_le_finitePart (by rw [finitePart_limitPart_add_nat]) i
    have hstrip0 : ofOrd (limitPart a) ∈ t := by
      have := hStrip a hz 0 (Nat.zero_le _); rwa [Nat.cast_zero, add_zero] at this
    have ha_le_K : ofOrd a ≤ ofOrd (limitPart a + k) ↔ finitePart a ≤ k := by
      rw [ofOrd_le_ofOrd]
      constructor
      · intro h; exact finitePart_le_of_le_limitPart_add h rfl
      · intro h; conv_lhs => rw [← limitPart_add_finitePart a]
        exact add_le_add le_rfl (by exact_mod_cast h)
    rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
    · rw [extVisibilityReplace_bot] at hzx; exact absurd hzx (not_ofOrd_le_bot a)
    · -- `x = ⊤`: use `z` itself if it does not move, else the fixed strip point
      by_cases hza : k ≤ finitePart a
      · exact ⟨ofOrd a, hz, le_top, by rw [extVisibilityReplace_of_le_finitePart hza]⟩
      · exact ⟨_, hstripK, le_top, by rw [hfixK]; exact ha_le_K.mpr (by omega)⟩
    · by_cases hfb : finitePart b < k
      · -- `x` moves: `a ≤ ⌊b⌋ + i`
        rw [extVisibilityReplace_of_finitePart_lt hfb, ofOrd_le_ofOrd] at hzx
        have hl := limitPart_le_of_le_limitPart_add hzx
        rcases lt_or_eq_of_le hl with hlt | heq
        · -- `⌊a⌋ < ⌊b⌋`: the fixed strip point `⌊a⌋ + k` lies below `x`
          by_cases hza : k ≤ finitePart a
          · refine ⟨ofOrd a, hz, ?_, by rw [extVisibilityReplace_of_le_finitePart hza]⟩
            rw [ofOrd_le_ofOrd]
            calc a = limitPart a + (finitePart a : Ordinal) := (limitPart_add_finitePart a).symm
              _ ≤ limitPart b := limitPart_add_nat_le_of_lt hlt _
              _ ≤ b := limitPart_le b
          · refine ⟨_, hstripK, ?_, by rw [hfixK]; exact ha_le_K.mpr (by omega)⟩
            rw [ofOrd_le_ofOrd]
            exact (limitPart_add_nat_le_of_lt hlt k).trans (limitPart_le b)
        · -- same block: `fp a ≤ i`; the floor `⌊a⌋ = ⌊b⌋` lies below `x` and replaces to `⌊b⌋ + i`
          have hfa : finitePart a ≤ i := finitePart_le_of_le_limitPart_add hzx heq
          refine ⟨ofOrd (limitPart a), hstrip0, ?_, ?_⟩
          · rw [ofOrd_le_ofOrd, heq]; exact limitPart_le b
          · rw [extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart]; omega),
              limitPart_idem,
              ofOrd_le_ofOrd]
            conv_lhs => rw [← limitPart_add_finitePart a]
            exact add_le_add le_rfl (by exact_mod_cast hfa)
      · -- `x` does not move: `a ≤ b`
        rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfb)] at hzx
        by_cases hza : k ≤ finitePart a
        · exact ⟨ofOrd a, hz, hzx, by rw [extVisibilityReplace_of_le_finitePart hza]⟩
        · by_cases hai : finitePart a ≤ i
          · exact ⟨ofOrd a, hz, hzx, by
              rw [extVisibilityReplace_of_finitePart_lt (by omega), ofOrd_le_ofOrd]
              conv_lhs => rw [← limitPart_add_finitePart a]
              exact add_le_add le_rfl (by exact_mod_cast hai)⟩
          · refine ⟨_, hstripK, ?_, by rw [hfixK]; exact ha_le_K.mpr (by omega)⟩
            rw [ofOrd_le_ofOrd] at hzx ⊢
            rcases lt_or_eq_of_le (limitPart_mono hzx) with hlt | heq
            · exact (limitPart_add_nat_le_of_lt hlt k).trans (limitPart_le b)
            · rw [heq]
              calc limitPart b + (k : Ordinal) ≤ limitPart b + (finitePart b : Ordinal) :=
                    add_le_add le_rfl (by exact_mod_cast (not_lt.mp hfb))
                _ = b := limitPart_add_finitePart b

/-- **The bounded bridge on a full-strip domain**, from monotonicity and bounded commutation. -/
theorem fullStrip_bridge (K : ℕ) (t : Finset ExtOrd) (f : ExtOrd → ExtOrd)
    (hStrip : ∀ a : Ordinal.{0}, ofOrd a ∈ t → ∀ i : ℕ, i ≤ K → ofOrd (limitPart a + i) ∈ t)
    (hMono : ∀ a ∈ t, ∀ b ∈ t, a ≤ b → f a ≤ f b)
    (hComm : ∀ a ∈ t, ∀ k i : ℕ, k ≤ K → i ≤ k →
      f (extVisibilityReplace a k i) = extVisibilityReplace (f a) k i)
    (hClosed : ∀ a ∈ t, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace a k i ∈ t)
    (x : ExtOrd) {k : ℕ} (hk : k ≤ K) {i : ℕ} (hi : i ≤ k) {z : ExtOrd} (hz : z ∈ t)
    (hzx : z ≤ extVisibilityReplace x k i) :
    ∃ y ∈ t, y ≤ x ∧ f z ≤ extVisibilityReplace (f y) k i := by
  obtain ⟨y, hy, hyx, hzy⟩ := exists_source_below_replace K t hStrip x hk hi hz hzx
  exact ⟨y, hy, hyx, (hMono z hz _ (hClosed y hy k i hk hi) hzy).trans_eq (hComm y hy k i hk hi)⟩

/-! ## The assembled floor completion -/

/-- **Floor completion**: on the strip domain of a closed inventory, the table `τ ∘ roundUp`
of a bounded, monotone, bottom-preserving shifter that commutes with all bounded replacements
and whose `⊥`-fibre propagates has bottom, monotonicity, the weak orbit law, and the
unrestricted block bridge, against any suppressor vanishing above `K`. -/
theorem floorCompletion (K : ℕ) (s : Finset ExtOrd) (τ : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (hClosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace x k i ∈ s)
    (hBot : τ ⊥ = ⊥) (hMono : Monotone τ)
    (hBotProp : ∀ x, τ x = ⊥ → ∀ k i, i ≤ k → τ (extVisibilityReplace x k i) = ⊥)
    (hComm : ∀ x k i, k ≤ K → i ≤ k →
      τ (extVisibilityReplace x k i) = extVisibilityReplace (τ x) k i)
    (hTail : ∀ k, K < k → g k = ⊥) :
    (∀ y ∈ stripDomain K s, y = ⊥ → τ (roundUp s y) = ⊥) ∧
    (∀ a ∈ stripDomain K s, ∀ b ∈ stripDomain K s, a ≤ b → τ (roundUp s a) ≤ τ (roundUp s b)) ∧
    FiniteShifterWeakOrbit (stripDomain K s) (fun x => τ (roundUp s x)) g ∧
    FiniteShifterBlockBridge (stripDomain K s) (fun x => τ (roundUp s x)) g := by
  set t := stripDomain K s with ht
  set F : ExtOrd → ExtOrd := fun x => τ (roundUp s x) with hF
  have hFM : Monotone F := hMono.comp (roundUp_mono s)
  have hFC : ∀ x k i, k ≤ K → i ≤ k →
      F (extVisibilityReplace x k i) = extVisibilityReplace (F x) k i := by
    intro x k i hk hi
    show τ (roundUp s (extVisibilityReplace x k i)) = extVisibilityReplace (τ (roundUp s x)) k i
    rw [roundUp_commutes s K hClosed x k i hk hi, hComm _ k i hk hi]
  have hFloor : FloorSupport t F := by
    intro z hz _ hzBot
    refine ⟨blockFloor z, stripDomain_floor_mem hz, le_rfl, ?_⟩
    intro hBad
    apply hzBot
    exact bot_of_same_block hBotProp (x := roundUp s (blockFloor z)) (y := roundUp s z)
      (by rw [blockFloor_roundUp, blockFloor_roundUp, blockFloor_idem]) hBad
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro y _ hy
    show τ (roundUp s y) = ⊥
    rw [hy, roundUp_bot, hBot]
  · intro a _ b _ hab
    exact hFM hab
  · intro x hx k i hi hActive
    by_cases hk : k ≤ K
    · exact Or.inr ⟨stripDomain_closed hx hk hi, hFC x k i hk hi⟩
    · exact Or.inl (le_bot_iff.mp (hActive.trans_eq (hTail k (lt_of_not_ge hk))))
  · intro x k hActive i hi z hz hzx
    by_cases hk : k ≤ K
    · exact Or.inr (fullStrip_bridge K t F (fun a ha i hi => stripDomain_fullStrips ha hi)
        (fun a _ b _ hab => hFM hab) (fun a _ k i hk hi => hFC a k i hk hi)
        (fun a ha k i hk hi => stripDomain_closed ha hk hi) x hk hi hz hzx)
    · exact bridge_tail_of_floorSupport t F g K hTail hFloor x k (lt_of_not_ge hk) hActive i z hz
        hzx

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CappedLocalityRecoding
section _Consolidated_003

/-! # The coded ambient locality of a controller-capped row: the chain

    actual ambient locality  →  controller-capped witness  →  finite floor-completed certificate
      →  keyed encoded certificate  →  the owned coded lower row respects the ambient semantics

**The actual obligation.**  In the assembled scheme, consistency (Def. 2.5.12) demands, for an
owned coded witness row `enc ∘ p` and every proper cell `d` below it, the locality
`E ⇒ enc ∘ p ∧ enc (p c)` from the core's locality `E ⇒ p ∧ p c` toward the **controller** `c` of
maximal grade, which attains the common cap `p c` (`RespectsSemantics.locality`).

* `exists_cappedWitness` — the shifter capped at `p c` is a faithful witness, equal to the displayed
  target at every source, commuting with every replacement at thresholds `≤ grade c`
  unconditionally, and propagating `⊥` (the sibling's controller-capped shifter, in V-C's calculus;
  the key step `cap_le_of_evr` applies the ambient clause 5 at the replaced point).
* `coded_locality_of_capped_S` — the chain for a **fixed key set** `S` in which the capped targets
  are keyed: the floor completion of the capped witness on the bounded replacement closure of the
  sources (`inventory`) is a keyed certificate, which the counted encoding transports.
* `coded_locality_S` (with the bottom cap), `coded_locality` (`S` the primitive range of the row),
  and `coded_locality_valuesAt` — the instantiation on the owned witness's own value set
  `valuesAt gradeP F l` (`Knight/RecodingTriangle.lean`), keyedness derived from the construction,
  with the required target `min (enc_S (p d)) (enc_S (p c))` obtained from preservation of minima.
* Regression instances: a nonconstant mixed-grade locality (`transformsTo_M`, `coded_M`,
  `encT_controller_M`), and the same locality coded with a global key set containing a key absent
  from the controller's local target (`coded_M_global`, `encT_controller_global`): the block numbers
  differ, which is why one shared key set is required for assembly.

**Not here**: full-scope bountifulness, truncations, and the three-level scheme assembly.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Part 3 — the chain on an actual ambient locality

`coded_locality_of_capped` / `coded_locality`: an actual ambient locality `E ⇒ p ∧ p(c)` toward a
maximal-grade controller `c`, with `p` orderly on the lower set, gives the **coded** locality
`E ⇒ enc ∘ (p ∧ p(c))` at any coding grade `l ≥ grade c`, with the counted encoding over the
primitive range of the capped target row.  No normalization, keyed-table, orbit, or bridge
hypothesis remains: keyedness is derived from the primitive range and the bounded replacement
closure of the sources, the certificate is the floor completion of the capped witness, and the
cashout is the kernel's.  The bottom-cap case is handled separately (every target is `⊥`). -/

section Chain

variable {D : Type*} [Fintype D]

/-- The primitive range of a row: its ordinal values. -/
noncomputable def primRange (target : D → ExtOrd) : Finset Ordinal.{0} :=
  Finset.univ.biUnion fun d =>
    match target d with
    | some (some v) => {v}
    | _ => ∅

theorem mem_primRange_of_eq {target : D → ExtOrd} {d : D} {v : Ordinal.{0}}
    (h : target d = ofOrd v) : v ∈ primRange target := by
  unfold primRange
  apply Finset.mem_biUnion.mpr
  refine ⟨d, Finset.mem_univ d, ?_⟩
  rw [h]
  exact Finset.mem_singleton_self v

theorem keyed_target (l : ℕ) (target : D → ExtOrd) (d : D) :
    Keyed l (primRange target) (target d) := by
  rcases ExtOrd.cases (target d) with h | h | ⟨v, h⟩
  · rw [h]; exact keyed_bot _ _
  · rw [h]; exact keyed_top _ _
  · rw [h]; exact keyed_of_mem _ _ (mem_primRange_of_eq h)

/-- The bounded replacement closure of the sources at the controller grade. -/
noncomputable def inventory (K : ℕ) (E : D → ExtOrd) : Finset ExtOrd :=
  Finset.univ.image E ∪
    (Finset.univ.image E).biUnion fun x =>
      (Finset.range (K + 1)).image fun i => extVisibilityReplace x K i

theorem source_mem_inventory (K : ℕ) (E : D → ExtOrd) (d : D) : E d ∈ inventory K E :=
  Finset.mem_union_left _ (Finset.mem_image_of_mem E (Finset.mem_univ d))

theorem evr_source_mem_inventory (K : ℕ) (E : D → ExtOrd) (d : D) {i : ℕ} (hi : i ≤ K) :
    extVisibilityReplace (E d) K i ∈ inventory K E := by
  apply Finset.mem_union_right
  exact Finset.mem_biUnion.mpr ⟨E d, Finset.mem_image_of_mem E (Finset.mem_univ d),
    Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (by omega), rfl⟩⟩

theorem mem_inventory_iff {K : ℕ} {E : D → ExtOrd} {y : ExtOrd} :
    y ∈ inventory K E ↔ (∃ d, y = E d) ∨ ∃ d, ∃ i ≤ K, y = extVisibilityReplace (E d) K i := by
  constructor
  · intro h
    rcases Finset.mem_union.mp h with h | h
    · obtain ⟨d, -, rfl⟩ := Finset.mem_image.mp h
      exact Or.inl ⟨d, rfl⟩
    · obtain ⟨x, hx, hm⟩ := Finset.mem_biUnion.mp h
      obtain ⟨d, -, rfl⟩ := Finset.mem_image.mp hx
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hm
      exact Or.inr ⟨d, i, by have := Finset.mem_range.mp hi; omega, rfl⟩
  · rintro (⟨d, rfl⟩ | ⟨d, i, hi, rfl⟩)
    · exact source_mem_inventory K E d
    · exact evr_source_mem_inventory K E d hi

/-- A replacement of a source at a threshold `≤ K` is a replacement at `K`, or the source. -/
theorem evr_eq_evr_K {x : ExtOrd} {K k i : ℕ} (hk : k ≤ K) (_hi : i ≤ k) :
    extVisibilityReplace x k i = extVisibilityReplace x K i ∨ extVisibilityReplace x k i = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · right; rfl
  · right; rfl
  · by_cases hfp : finitePart a < k
    · left
      rw [extVisibilityReplace_of_finitePart_lt hfp,
        extVisibilityReplace_of_finitePart_lt (by omega)]
    · right
      exact extVisibilityReplace_of_le_finitePart (not_lt.mp hfp) i

/-- **The inventory is closed under every replacement at thresholds `≤ K`.** -/
theorem inventory_closed (K : ℕ) (E : D → ExtOrd) :
    ∀ x ∈ inventory K E, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace x k i ∈ inventory K E := by
  intro x hx k i hk hi
  rcases mem_inventory_iff.mp hx with ⟨d, rfl⟩ | ⟨d, j, hj, rfl⟩
  · rcases evr_eq_evr_K hk hi with h | h
    · rw [h]; exact evr_source_mem_inventory K E d (hi.trans hk)
    · rw [h]; exact source_mem_inventory K E d
  · rcases ExtOrd.cases (E d) with h0 | h0 | ⟨b, hb⟩
    · rw [h0, extVisibilityReplace_bot, extVisibilityReplace_bot]
      rw [← extVisibilityReplace_bot K j, ← h0]; exact evr_source_mem_inventory K E d hj
    · rw [h0, extVisibilityReplace_top, extVisibilityReplace_top]
      rw [← extVisibilityReplace_top K j, ← h0]; exact evr_source_mem_inventory K E d hj
    · rw [hb]
      by_cases hfb : finitePart b < K
      · rw [extVisibilityReplace_of_finitePart_lt hfb]
        by_cases hjk : j < k
        · rw [extVisibilityReplace_of_finitePart_lt
              (by rw [finitePart_limitPart_add_nat]; exact hjk),
            limitPart_limitPart_add_nat, ← extVisibilityReplace_of_finitePart_lt (k := K) hfb, ← hb]
          exact evr_source_mem_inventory K E d (hi.trans hk)
        · rw [extVisibilityReplace_of_le_finitePart (by rw [finitePart_limitPart_add_nat]; omega),
            ← extVisibilityReplace_of_finitePart_lt (k := K) hfb, ← hb]
          exact evr_source_mem_inventory K E d hj
      · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfb),
          extVisibilityReplace_of_le_finitePart (by omega), ← hb]
        exact source_mem_inventory K E d

variable (grade : D → ℕ) (E p : D → ExtOrd) (c : D)

/-- **The coded locality from an actual controller-capped ambient locality**, for a fixed key set
`S` in which the capped targets are keyed (nonbottom cap). -/
theorem coded_locality_of_capped_S (hmax : ∀ d, grade d ≤ grade c)
    (hordp : ∀ d, SelfVis (grade d) (p d)) (hne : p c ≠ ⊥)
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) {l : ℕ} (hl : grade c ≤ l)
    (S : Finset Ordinal.{0}) (hS : ∀ d, Keyed l S (min (p d) (p c))) :
    TransformsTo grade E fun d => encT l S (min (p d) (p c)) := by
  classical
  obtain ⟨g', τ, -, -, hbot, hmono, -, -, hcap, hsrc, hcomm, hbotprop⟩ :=
    exists_cappedWitness grade E p c hmax (hordp c) hne hloc
  set target : D → ExtOrd := fun d => min (p d) (p c) with htarget
  set K := grade c with hK
  have hTail : ∀ k, K < k → finiteTargetSuppressor grade target k = ⊥ := fun k hk =>
    finiteTargetSuppressor_eq_bot_of_lt grade target hmax hk
  obtain ⟨hB, hM, hO, hBr⟩ :=
    floorCompletion K (inventory K E) τ (finiteTargetSuppressor grade target)
    (inventory_closed K E) hbot hmono hbotprop
    (fun x k i hk hi => hcomm x k i hk hi) hTail
  -- the uncoded certificate
  let C : FiniteBlockBridgeCertificate grade E target :=
    { tableDomain := stripDomain K (inventory K E)
      table := fun x => τ (roundUp (inventory K E) x)
      bottom := hB
      monotone := hM
      orbit := hO
      bridge := hBr
      source_mem := fun d => subset_stripDomain K _ (source_mem_inventory K E d)
      realizes := fun d => by
        show target d = min (τ (roundUp (inventory K E) (E d))) _
        rw [roundUp_of_mem (source_mem_inventory K E d), hsrc d,
          min_eq_left (target_le_finiteTargetSuppressor grade target d)] }
  -- keyedness of the table on its domain
  have hkeyed : ∀ y ∈ C.tableDomain, Keyed l S (C.table y) := by
    intro y hy
    show Keyed l S (τ (roundUp (inventory K E) y))
    have hmem := roundUp_mem K (inventory K E) (inventory_closed K E) hy
    rcases mem_inventory_iff.mp hmem with ⟨d, hd⟩ | ⟨d, i, hi, hd⟩
    · rw [hd, hsrc d]; exact hS d
    · rw [hd, hcomm _ K i le_rfl hi, hsrc d]
      exact keyed_evr l S hl (hS d) hi
  have hord : IsOrderly grade target := fun d =>
    (selfVis_min (hordp d) (selfVis_mono (hordp c) (hmax d))).symm
  exact transformsTo_encode C (fun d => (hmax d).trans hl) hS hkeyed
    (isOrderly_encode (fun d => (hmax d).trans hl) hord)

/-- **The coded locality for a fixed key set, including the bottom cap.** -/
theorem coded_locality_S (hmax : ∀ d, grade d ≤ grade c)
    (hordp : ∀ d, SelfVis (grade d) (p d))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) {l : ℕ} (hl : grade c ≤ l)
    (S : Finset Ordinal.{0}) (hS : ∀ d, Keyed l S (min (p d) (p c))) :
    TransformsTo grade E fun d => encT l S (min (p d) (p c)) := by
  by_cases hne : p c = ⊥
  · refine ⟨fun _ => ⊥, fun _ => ⊥, fun _ _ _ => le_rfl,
      fun n => (extVisibilityReplace_bot n n).symm,
      rfl, fun _ _ _ => le_rfl, fun _ _ _ _ _ => by rw [extVisibilityReplace_bot], fun d => ?_⟩
    change encT l S (min (p d) (p c)) = min ⊥ ⊥
    rw [hne, min_eq_right bot_le, encT_bot, min_self]
  · exact coded_locality_of_capped_S grade E p c hmax hordp hne hloc hl S hS

/-- With `S` the primitive range of the capped row. -/
theorem coded_locality_of_capped (hmax : ∀ d, grade d ≤ grade c)
    (hordp : ∀ d, SelfVis (grade d) (p d)) (hne : p c ≠ ⊥)
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) {l : ℕ} (hl : grade c ≤ l) :
    TransformsTo grade E fun d =>
      encT l (primRange fun d => min (p d) (p c)) (min (p d) (p c)) :=
  coded_locality_of_capped_S grade E p c hmax hordp hne hloc hl _
    (keyed_target l fun d => min (p d) (p c))

/-- **The coded locality with the primitive range, including the bottom cap.** -/
theorem coded_locality (hmax : ∀ d, grade d ≤ grade c)
    (hordp : ∀ d, SelfVis (grade d) (p d))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) {l : ℕ} (hl : grade c ≤ l) :
    TransformsTo grade E fun d =>
      encT l (primRange fun d => min (p d) (p c)) (min (p d) (p c)) :=
  coded_locality_S grade E p c hmax hordp hloc hl _ (keyed_target l fun d => min (p d) (p c))

/-- **The instantiation on the owned witness's value set.**  For a core row `F` over the proper
part `P` and its value set `valuesAt gradeP F l` at the coding grade `l`: the locality of `F`
toward the controller `c` (a cell of its own lower set `ι : D → P`, of maximal grade `≤ l`)
gives the coded locality of the owned witness row, with the target
`min (enc_S (F (ι d))) (enc_S (F (ι c)))`.  Keyedness is derived: every capped target is a value
of `F` at a cell of grade `≤ l`, or `⊥`. -/
theorem coded_locality_valuesAt {P : Type*} [Fintype P] [DecidableEq P] (gradeP : P → ℕ)
    (F : P → ExtOrd) (l : ℕ) (hne_top : ∀ x, F x ≠ ⊤) (ι : D → P) (hcl : gradeP (ι c) ≤ l)
    (hmax : ∀ d, gradeP (ι d) ≤ gradeP (ι c)) (hordp : ∀ d, SelfVis (gradeP (ι d)) (F (ι d)))
    (hloc : TransformsTo (fun d => gradeP (ι d)) E (fun d => min (F (ι d)) (F (ι c)))) :
    TransformsTo (fun d => gradeP (ι d)) E fun d =>
      min (encT l (valuesAt gradeP F l) (F (ι d))) (encT l (valuesAt gradeP F l) (F (ι c))) := by
  classical
  have hkeyedF : ∀ x, gradeP x ≤ l → Keyed l (valuesAt gradeP F l) (F x) := by
    intro x hx
    rcases ExtOrd.cases (F x) with h | h | ⟨v, h⟩
    · rw [h]; exact keyed_bot _ _
    · exact absurd h (hne_top x)
    · rw [h]
      exact keyed_of_mem _ _ ((mem_valuesAt gradeP).mpr ⟨x, hx, h⟩)
  have hkc : Keyed l (valuesAt gradeP F l) (F (ι c)) := hkeyedF (ι c) hcl
  have hkd : ∀ d, Keyed l (valuesAt gradeP F l) (F (ι d)) := fun d =>
    hkeyedF (ι d) ((hmax d).trans hcl)
  have h := coded_locality_S (fun d => gradeP (ι d)) E (fun d => F (ι d)) c hmax hordp hloc hcl
    (valuesAt gradeP F l) (fun d => keyed_min _ _ (hkd d) hkc)
  -- pull the minimum out of the encoding
  have heq : (fun d => encT l (valuesAt gradeP F l) (min (F (ι d)) (F (ι c)))) =
      fun d =>
        min (encT l (valuesAt gradeP F l) (F (ι d))) (encT l (valuesAt gradeP F l) (F (ι c))) :=
    funext fun d => encT_min_keyed _ _ (hkd d) hkc
  rw [← heq]
  exact h

end Chain

/-! ## Part 4 — a nonconstant mixed-grade instance

Two cells: `a` of grade 1 with source `ω·2 + 1` and value `ω + 1`; the controller `c` of grade 2
with source `ω·3 + 2` and value `ω·5 + 2`.  The ambient shifter is `⊥` below the source block of
`a`, `ω + min(fp, 2)` on that block, `ω·5 + min(fp, 2)` on the controller's block, and the constant
`ω·5 + 2` above; the suppressor is the cap through grade 2.  The locality is verified
(`transformsTo_M`), so `coded_locality` applies at coding grade 2 (`coded_M`).  There the
primitive range `{ω + 1, ω·5 + 2}` has keys `{ω, ω·5}`, and the encoding is **not** the identity:
the controller's value `ω·5 + 2` is coded `ω·2 + 2` (`encT_controller_M`). -/

section Instance

/-- `ω·t + j` with the casts the part lemmas expect. -/
noncomputable def wv (t j : ℕ) : Ordinal.{0} := Ordinal.omega0 * (t : Ordinal) + (j : Ordinal)

theorem fp_wv (t j : ℕ) : finitePart (wv t j) = j := finitePart_mul_add t j
theorem lp_wv (t j : ℕ) : limitPart (wv t j) = Ordinal.omega0 * (t : Ordinal) :=
  limitPart_mul_add t j

theorem omul_le_omul {t t' : ℕ} (h : t ≤ t') :
    Ordinal.omega0 * (t : Ordinal) ≤ Ordinal.omega0 * (t' : Ordinal) := by
  gcongr

theorem omul_lt_omul {t t' : ℕ} (h : t < t') :
    Ordinal.omega0 * (t : Ordinal) < Ordinal.omega0 * (t' : Ordinal) :=
  calc Ordinal.omega0 * (t : Ordinal) < Ordinal.omega0 * (t : Ordinal) + Ordinal.omega0 :=
        lt_add_of_pos_right _ Ordinal.omega0_pos
    _ = Ordinal.omega0 * ((t + 1 : ℕ) : Ordinal) := by rw [Nat.cast_succ, mul_add, mul_one]
    _ ≤ Ordinal.omega0 * (t' : Ordinal) := omul_le_omul h

theorem wv_le_wv_of_lt {t t' j j' : ℕ} (h : t < t') : wv t j ≤ wv t' j' :=
  calc wv t j ≤ Ordinal.omega0 * (t : Ordinal) + Ordinal.omega0 :=
        add_le_add le_rfl (Ordinal.natCast_lt_omega0 _).le
    _ = Ordinal.omega0 * ((t + 1 : ℕ) : Ordinal) := by rw [Nat.cast_succ, mul_add, mul_one]
    _ ≤ Ordinal.omega0 * (t' : Ordinal) := omul_le_omul h
    _ ≤ wv t' j' := le_self_add

theorem wv_le_wv_iff {t j j' : ℕ} : wv t j ≤ wv t j' ↔ j ≤ j' := by
  unfold wv; rw [add_le_add_iff_left, Nat.cast_le]

/-- A limit part below `ω·T` is `ω·t` for a natural `t < T`. -/
theorem limitPart_eq_omul_of_lt {x : Ordinal.{0}} {T : ℕ}
    (h : limitPart x < Ordinal.omega0 * (T : Ordinal)) :
    ∃ t : ℕ, t < T ∧ limitPart x = Ordinal.omega0 * (t : Ordinal) := by
  rw [limitPart_eq_mul_blockIdx] at h ⊢
  have hlt : blockIdx x < (T : Ordinal) := by
    by_contra hc
    have hc := not_lt.mp hc
    exact absurd h (not_lt.mpr (by gcongr))
  obtain ⟨t, ht⟩ := Ordinal.lt_omega0.mp (hlt.trans (Ordinal.natCast_lt_omega0 T))
  refine ⟨t, ?_, by rw [ht]⟩
  rw [ht] at hlt
  exact_mod_cast hlt

/-- The two cells. -/
inductive M2 | a | c
  deriving DecidableEq

instance : Fintype M2 := ⟨{.a, .c}, by intro x; cases x <;> simp⟩

def gradeM : M2 → ℕ | .a => 1 | .c => 2
noncomputable def EM : M2 → ExtOrd | .a => ofOrd (wv 2 1) | .c => ofOrd (wv 3 2)
noncomputable def pM : M2 → ExtOrd | .a => ofOrd (wv 1 1) | .c => ofOrd (wv 5 2)

/-- The ambient shifter, by source block. -/
noncomputable def σM : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some x) =>
      if limitPart x < Ordinal.omega0 * ((2 : ℕ) : Ordinal) then ⊥
      else if limitPart x < Ordinal.omega0 * ((3 : ℕ) : Ordinal) then
        ofOrd (wv 1 (min (finitePart x) 2))
      else if limitPart x < Ordinal.omega0 * ((4 : ℕ) : Ordinal) then
        ofOrd (wv 5 (min (finitePart x) 2))
      else ofOrd (wv 5 2)

noncomputable def gM : ℕ → ExtOrd := fun k => if k ≤ 2 then ofOrd (wv 5 2) else ⊥

theorem σM_ofOrd (x : Ordinal.{0}) : σM (ofOrd x) =
    if limitPart x < Ordinal.omega0 * ((2 : ℕ) : Ordinal) then ⊥
      else if limitPart x < Ordinal.omega0 * ((3 : ℕ) : Ordinal) then
        ofOrd (wv 1 (min (finitePart x) 2))
      else if limitPart x < Ordinal.omega0 * ((4 : ℕ) : Ordinal) then
        ofOrd (wv 5 (min (finitePart x) 2))
      else ofOrd (wv 5 2) := rfl

/-- The shifter on a block `ω·t`, by region. -/
theorem σM_wv (t j : ℕ) : σM (ofOrd (wv t j)) =
    if t < 2 then ⊥ else if t < 3 then ofOrd (wv 1 (min j 2))
      else if t < 4 then ofOrd (wv 5 (min j 2)) else ofOrd (wv 5 2) := by
  rw [σM_ofOrd, lp_wv, fp_wv]
  by_cases h2 : t < 2
  · rw [ite_eq_left (omul_lt_omul h2), ite_eq_left h2]
  · rw [ite_eq_right (not_lt.mpr (omul_le_omul (by omega))), ite_eq_right h2]
    by_cases h3 : t < 3
    · rw [ite_eq_left (omul_lt_omul h3), ite_eq_left h3]
    · rw [ite_eq_right (not_lt.mpr (omul_le_omul (by omega))), ite_eq_right h3]
      by_cases h4 : t < 4
      · rw [ite_eq_left (omul_lt_omul h4), ite_eq_left h4]
      · rw [ite_eq_right (not_lt.mpr (omul_le_omul (by omega))), ite_eq_right h4]

/-- Every ordinal label's shifter value is determined by its block region and finite part. -/
theorem σM_eq_region (x : Ordinal.{0}) :
    σM (ofOrd x) = σM (ofOrd (limitPart x + finitePart x)) := by rw [limitPart_add_finitePart]

theorem σM_le_cap (x : ExtOrd) (hx : x ≠ ⊤) : σM x ≤ ofOrd (wv 5 2) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · exact absurd rfl hx
  · rw [σM_ofOrd]
    split_ifs
    · exact bot_le
    · exact ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega))
    · exact ofOrd_le_ofOrd.mpr (wv_le_wv_iff.mpr (min_le_right _ _))
    · exact le_rfl

theorem σM_mono : Monotone σM := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp hxy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact absurd hxy (not_ofOrd_le_bot a)
    · exact le_top
    · have hab := ofOrd_le_ofOrd.mp hxy
      have hlp := limitPart_mono hab
      rw [σM_ofOrd, σM_ofOrd]
      -- regions of `a` then of `b`
      by_cases ha2 : limitPart a < Ordinal.omega0 * ((2 : ℕ) : Ordinal)
      · rw [ite_eq_left ha2]; exact bot_le
      · rw [ite_eq_right ha2]
        have hb2 : ¬ limitPart b < Ordinal.omega0 * ((2 : ℕ) : Ordinal) :=
          fun h => ha2 (hlp.trans_lt h)
        rw [ite_eq_right hb2]
        by_cases ha3 : limitPart a < Ordinal.omega0 * ((3 : ℕ) : Ordinal)
        · rw [ite_eq_left ha3]
          by_cases hb3 : limitPart b < Ordinal.omega0 * ((3 : ℕ) : Ordinal)
          · rw [ite_eq_left hb3]
            -- both on the block `ω·2`
            obtain ⟨t, ht3, hta⟩ := limitPart_eq_omul_of_lt ha3
            obtain ⟨t', ht3', htb⟩ := limitPart_eq_omul_of_lt hb3
            have ht2 : 2 ≤ t := by
              by_contra hc
              exact ha2 (by rw [hta]; exact omul_lt_omul (not_le.mp hc))
            have ht2' : 2 ≤ t' := by
              by_contra hc
              exact hb2 (by rw [htb]; exact omul_lt_omul (not_le.mp hc))
            have heq : limitPart a = limitPart b := by
              rw [hta, htb]; congr 2; omega
            have hfp := finitePart_le_of_le_of_limitPart_eq hab heq
            exact ofOrd_le_ofOrd.mpr (wv_le_wv_iff.mpr (by omega))
          · rw [ite_eq_right hb3]
            split_ifs
            · exact ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega))
            · exact ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega))
        · rw [ite_eq_right ha3]
          have hb3 : ¬ limitPart b < Ordinal.omega0 * ((3 : ℕ) : Ordinal) :=
            fun h => ha3 (hlp.trans_lt h)
          rw [ite_eq_right hb3]
          by_cases ha4 : limitPart a < Ordinal.omega0 * ((4 : ℕ) : Ordinal)
          · rw [ite_eq_left ha4]
            by_cases hb4 : limitPart b < Ordinal.omega0 * ((4 : ℕ) : Ordinal)
            · rw [ite_eq_left hb4]
              obtain ⟨t, ht4, hta⟩ := limitPart_eq_omul_of_lt ha4
              obtain ⟨t', ht4', htb⟩ := limitPart_eq_omul_of_lt hb4
              have ht3 : 3 ≤ t := by
                by_contra hc
                exact ha3 (by rw [hta]; exact omul_lt_omul (not_le.mp hc))
              have ht3' : 3 ≤ t' := by
                by_contra hc
                exact hb3 (by rw [htb]; exact omul_lt_omul (not_le.mp hc))
              have heq : limitPart a = limitPart b := by
                rw [hta, htb]; congr 2; omega
              have hfp := finitePart_le_of_le_of_limitPart_eq hab heq
              exact ofOrd_le_ofOrd.mpr (wv_le_wv_iff.mpr (by omega))
            · rw [ite_eq_right hb4]
              exact ofOrd_le_ofOrd.mpr (wv_le_wv_iff.mpr (min_le_right _ _))
          · rw [ite_eq_right ha4]
            have hb4 : ¬ limitPart b < Ordinal.omega0 * ((4 : ℕ) : Ordinal) :=
              fun h => ha4 (hlp.trans_lt h)
            rw [ite_eq_right hb4]

/-- The bounded commutation of the instance shifter: unconditional at thresholds `≤ 2`. -/
theorem σM_comm (a : Ordinal.{0}) {k i : ℕ} (hk : k ≤ 2) (hi : i ≤ k) :
    σM (extVisibilityReplace (ofOrd a) k i) = extVisibilityReplace (σM (ofOrd a)) k i := by
  by_cases hfp : finitePart a < k
  · rw [extVisibilityReplace_of_finitePart_lt hfp, σM_ofOrd, σM_ofOrd, limitPart_limitPart_add_nat,
      finitePart_limitPart_add_nat]
    have hi2 : min i 2 = i := min_eq_left (by omega)
    have ha2 : min (finitePart a) 2 = finitePart a := min_eq_left (by omega)
    split_ifs
    · rfl
    · rw [hi2, ha2, extVisibilityReplace_of_finitePart_lt (by rw [fp_wv]; exact hfp), lp_wv]; rfl
    · rw [hi2, ha2, extVisibilityReplace_of_finitePart_lt (by rw [fp_wv]; exact hfp), lp_wv]; rfl
    · rw [extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega)]
  · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfp), σM_ofOrd]
    split_ifs
    · rfl
    · rw [extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega)]
    · rw [extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega)]
    · rw [extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega)]

/-- **The instance's ambient locality.** -/
theorem transformsTo_M : TransformsTo gradeM EM (fun d => min (pM d) (pM .c)) := by
  refine ⟨gM, σM, ?_, ?_, rfl, σM_mono, ?_, ?_⟩
  · intro n m hnm
    unfold gM
    split_ifs with h1 h2 h2
    · exact le_rfl
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    unfold gM
    split_ifs with h
    · exact (extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega) n).symm
    · rfl
  · intro x k hact i hi
    rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
    · rfl
    · exfalso
      unfold gM at hact
      split_ifs at hact
      · exact absurd (top_le_iff.mp hact) (ofOrd_ne_top _)
      · exact absurd (top_le_iff.mp hact) (by simp)
    · by_cases hk : k ≤ 2
      · exact σM_comm a hk hi
      · -- above grade 2 only `⊥` is active: the label is in the bottom region
        unfold gM at hact
        rw [ite_eq_right hk] at hact
        have hbot : σM (ofOrd a) = ⊥ := le_bot_iff.mp hact
        have hreg : limitPart a < Ordinal.omega0 * ((2 : ℕ) : Ordinal) := by
          by_contra hc
          rw [σM_ofOrd, ite_eq_right hc] at hbot
          split_ifs at hbot <;> exact absurd hbot (ofOrd_ne_bot _)
        rw [hbot, extVisibilityReplace_bot]
        by_cases hfp : finitePart a < k
        · rw [extVisibilityReplace_of_finitePart_lt hfp, σM_ofOrd,
            ite_eq_left (by rw [limitPart_limitPart_add_nat]; exact hreg)]
        · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfp), hbot]
  · intro d
    cases d
    · change min (ofOrd (wv 1 1)) (ofOrd (wv 5 2)) = min (σM (ofOrd (wv 2 1))) (gM 1)
      rw [σM_wv, ite_eq_right (by omega), ite_eq_left (by omega),
        min_eq_left (show (1 : ℕ) ≤ 2 by omega)]
      unfold gM
      rw [ite_eq_left (by omega)]
    · change min (ofOrd (wv 5 2)) (ofOrd (wv 5 2)) = min (σM (ofOrd (wv 3 2))) (gM 2)
      rw [σM_wv, ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left (by omega)]
      simp only [min_self]
      unfold gM
      rw [ite_eq_left le_rfl, min_self]

/-- **The coded locality of the instance**, at coding grade 2. -/
theorem coded_M : TransformsTo gradeM EM fun d =>
    encT 2 (primRange fun d => min (pM d) (pM .c)) (min (pM d) (pM .c)) :=
  coded_locality gradeM EM pM .c (fun d => by cases d <;> decide)
    (fun d => by
      cases d
      · show extVisibilityReplace (ofOrd (wv 1 1)) 1 1 = ofOrd (wv 1 1)
        exact extVisibilityReplace_of_le_finitePart (by rw [fp_wv]) 1
      · show extVisibilityReplace (ofOrd (wv 5 2)) 2 2 = ofOrd (wv 5 2)
        exact extVisibilityReplace_of_le_finitePart (by rw [fp_wv]) 2)
    transformsTo_M le_rfl

/-- The primitive range of the instance's target row. -/
theorem primRange_M : primRange (fun d => min (pM d) (pM .c)) = {wv 1 1, wv 5 2} := by
  unfold primRange
  rw [show (Finset.univ : Finset M2) = {M2.a, M2.c} from rfl, Finset.biUnion_insert,
    Finset.singleton_biUnion]
  dsimp only
  have ha : min (pM .a) (pM .c) = ofOrd (wv 1 1) := by
    show min (ofOrd (wv 1 1)) (ofOrd (wv 5 2)) = _
    exact min_eq_left (ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega)))
  have hc : min (pM .c) (pM .c) = ofOrd (wv 5 2) := min_self _
  rw [ha, hc]
  rfl

theorem omul_ne {t t' : ℕ} (h : t ≠ t') :
    Ordinal.omega0 * (t : Ordinal) ≠ Ordinal.omega0 * (t' : Ordinal) := by
  rcases Nat.lt_or_gt_of_ne h with hlt | hlt
  · exact (omul_lt_omul hlt).ne
  · exact (omul_lt_omul hlt).ne'

/-- **The encoding is not the identity on the instance**: the controller's value `ω·5 + 2` is
coded `ω·2 + 2` (two keys, `ω` and `ω·5`, lie at or below its key). -/
theorem encT_controller_M :
    encT 2 (primRange fun d => min (pM d) (pM .c)) (ofOrd (wv 5 2)) = ofOrd (wv 2 2) := by
  classical
  rw [primRange_M, encT_ofOrd]
  unfold encOrdK blockOf blockOfKey keys
  rw [Finset.image_insert, Finset.image_singleton]
  have hk1 : keyOrd 2 (wv 1 1) = Ordinal.omega0 * ((1 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]; omega), lp_wv]
  have hk5 : keyOrd 2 (wv 5 2) = Ordinal.omega0 * ((5 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]), lp_wv]
  rw [hk1, hk5, Finset.filter_insert, Finset.filter_singleton,
    ite_eq_left (omul_le_omul (by omega)), ite_eq_left le_rfl,
    Finset.card_insert_of_notMem (by rw [Finset.mem_singleton]; exact omul_ne (by omega)),
    Finset.card_singleton, fp_wv, min_self]
  rfl

/-- A **global** key set containing a key (`ω·3`) absent from the controller's local target. -/
noncomputable def Sg : Finset Ordinal.{0} := {wv 1 1, wv 3 1, wv 5 2}

theorem keyed_Sg (d : M2) : Keyed 2 Sg (min (pM d) (pM .c)) := by
  cases d
  · show Keyed 2 Sg (min (ofOrd (wv 1 1)) (ofOrd (wv 5 2)))
    rw [min_eq_left (ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega)))]
    exact keyed_of_mem _ _ (by unfold Sg; simp)
  · show Keyed 2 Sg (min (ofOrd (wv 5 2)) (ofOrd (wv 5 2)))
    rw [min_self]
    exact keyed_of_mem _ _ (by unfold Sg; simp)

/-- **The coded locality of the instance with the global key set.** -/
theorem coded_M_global : TransformsTo gradeM EM fun d => encT 2 Sg (min (pM d) (pM .c)) :=
  coded_locality_S gradeM EM pM .c (fun d => by cases d <;> decide)
    (fun d => by
      cases d
      · show extVisibilityReplace (ofOrd (wv 1 1)) 1 1 = ofOrd (wv 1 1)
        exact extVisibilityReplace_of_le_finitePart (by rw [fp_wv]) 1
      · show extVisibilityReplace (ofOrd (wv 5 2)) 2 2 = ofOrd (wv 5 2)
        exact extVisibilityReplace_of_le_finitePart (by rw [fp_wv]) 2)
    transformsTo_M le_rfl Sg keyed_Sg

/-- **The block numbers differ with the global key set**: the controller's value is coded
`ω·3 + 2` there (three keys at or below `ω·5`), against `ω·2 + 2` locally. -/
theorem encT_controller_global : encT 2 Sg (ofOrd (wv 5 2)) = ofOrd (wv 3 2) := by
  classical
  rw [encT_ofOrd]
  unfold encOrdK blockOf blockOfKey keys Sg
  rw [Finset.image_insert, Finset.image_insert, Finset.image_singleton]
  have hk1 : keyOrd 2 (wv 1 1) = Ordinal.omega0 * ((1 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]; omega), lp_wv]
  have hk3 : keyOrd 2 (wv 3 1) = Ordinal.omega0 * ((3 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]; omega), lp_wv]
  have hk5 : keyOrd 2 (wv 5 2) = Ordinal.omega0 * ((5 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]), lp_wv]
  rw [hk1, hk3, hk5, Finset.filter_insert, Finset.filter_insert, Finset.filter_singleton,
    ite_eq_left (omul_le_omul (by omega)), ite_eq_left (omul_le_omul (by omega)),
    ite_eq_left le_rfl,
    Finset.card_insert_of_notMem (by
      rw [Finset.mem_insert, Finset.mem_singleton]
      exact not_or.mpr ⟨omul_ne (by omega), omul_ne (by omega)⟩),
    Finset.card_insert_of_notMem (by rw [Finset.mem_singleton]; exact omul_ne (by omega)),
    Finset.card_singleton, fp_wv, min_self]
  rfl

end Instance

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.FiniteCompositionRepair
section _Consolidated_004

/-! # Finite floor checks for composition repair

Bounded commutation plus a finite block-floor condition constructs a full faithful
witness on any finite source inventory. The witness is the lower envelope of the
completed strip table. This includes source offsets above the controller grade,
where grade-short composition does not apply.

The floor condition is sufficient for this particular table, not a necessary
condition for every possible interpolating witness. Failing it is not a semantic
impossibility certificate. No respect or existence of an extension is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

namespace BoundedMap

variable {m : ℕ} {f : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- A killed block floor already forces every low strip slot to bottom. -/
theorem bot_on_strip {a : Ordinal.{0}} (ha : f (ofOrd (limitPart a)) = ⊥)
    {i : ℕ} (hi : i ≤ m) : f (ofOrd (limitPart a + i)) = ⊥ := by
  by_cases hm : m = 0
  · have hi0 : i = 0 := Nat.eq_zero_of_le_zero (hm ▸ hi)
    simpa only [hi0, Nat.cast_zero, add_zero] using ha
  have he := hf.comm (ofOrd (limitPart a)) m i le_rfl hi
  rw [extVisibilityReplace_of_finitePart_lt (by
    rw [finitePart_limitPart]; exact Nat.pos_of_ne_zero hm), limitPart_idem,
    ha, extVisibilityReplace_bot] at he
  exact he

/-- Only the original sources need testing: added low strip slots are automatic. -/
theorem floor_check_on_strip (s : Finset ExtOrd)
    (hfloor : ∀ x ∈ s, f (blockFloor x) = ⊥ → f x = ⊥) :
    ∀ x ∈ stripDomain m s, f (blockFloor x) = ⊥ → f x = ⊥ := by
  intro x hx hb
  rcases Finset.mem_union.mp hx with hx | hx
  · exact hfloor x hx hb
  · obtain ⟨y, _, hy⟩ := Finset.mem_biUnion.mp hx
    rcases ExtOrd.cases y with rfl | rfl | ⟨a, rfl⟩
    · simp only [Finset.notMem_empty] at hy
    · simp only [Finset.notMem_empty] at hy
    · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hy
      rw [blockFloor_ofOrd, limitPart_limitPart_add_nat] at hb
      exact hf.bot_on_strip hb (by have := Finset.mem_range.mp hi; omega)

/-- On a finite full-strip table, the floor-support check is the missing
higher-threshold obligation. The existing bridge builds the witness explicitly. -/
theorem finite_witness (s : Finset ExtOrd)
    (hfloor : ∀ x ∈ stripDomain m s, f (blockFloor x) = ⊥ → f x = ⊥) :
    Witness (gTop m) (finiteLowerEnvelope (stripDomain m s) f) := by
  let t := stripDomain m s
  have hmono : ∀ a ∈ t, ∀ b ∈ t, a ≤ b → f a ≤ f b :=
    fun _ _ _ _ h => hf.mono h
  have hsupport : FloorSupport t f := by
    intro z hz _ hzb
    exact ⟨blockFloor z, stripDomain_floor_mem hz, le_rfl,
      fun h => hzb (hfloor z hz h)⟩
  have horbit : FiniteShifterWeakOrbit t f (gTop m) := by
    intro x hx k i hi hact
    by_cases hk : k ≤ m
    · exact Or.inr ⟨stripDomain_closed hx hk hi, hf.comm x k i hk hi⟩
    · exact Or.inl (le_bot_iff.mp (hact.trans_eq (gTop_of_gt (not_le.mp hk))))
  have hbridge : FiniteShifterBlockBridge t f (gTop m) := by
    intro x k hact i hi z hz hzx
    by_cases hk : k ≤ m
    · exact Or.inr (fullStrip_bridge m t f
        (fun a ha i hi => stripDomain_fullStrips ha hi) hmono
        (fun a _ k i hk hi => hf.comm a k i hk hi)
        (fun a ha k i hk hi => stripDomain_closed ha hk hi) x hk hi hz hzx)
    · exact bridge_tail_of_floorSupport t f (gTop m) m
        (fun k hk => gTop_of_gt hk) hsupport x k (not_le.mp hk) hact i z hz hzx
  exact ⟨(witness_id m).anti, (witness_id m).vis,
    finiteLowerEnvelope_bot t f (fun y _ hy => hy ▸ hf.bot),
    finiteLowerEnvelope_mono t f,
    fun x k hact i hi => finiteLowerEnvelope_visibility_eq t f (gTop m)
      horbit hbridge x k i hi hact⟩

/-- Every original table value is retained, not just its value below some cap. -/
theorem finite_read (s : Finset ExtOrd) {x : ExtOrd} (hx : x ∈ s) :
    finiteLowerEnvelope (stripDomain m s) f x = f x :=
  finiteLowerEnvelope_source _ _ (fun _ _ _ _ h => hf.mono h) (subset_stripDomain m s hx)

end BoundedMap

/-- Composition on a finite source inventory needs only its completed-table floor
check; no global bottom-reflection hypothesis is needed. -/
theorem comp_read_finite {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K)
    (s : Finset ExtOrd)
    (hfloor : ∀ x ∈ s,
      ν (σ (blockFloor x)) = ⊥ → ν (σ x) = ⊥) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧
      ∀ x ∈ s, τ x = ν (σ x) := by
  let hf := bounded_comp hσ hν hmK
  exact ⟨finiteLowerEnvelope (stripDomain m s) (ν ∘ σ),
    hf.finite_witness s (hf.floor_check_on_strip s hfloor), fun _ hx => hf.finite_read s hx⟩

/-- Consumer form: an actual normalized controller witness plus the finite
source-floor check gives the transformed locality, at every occurrence. -/
theorem map_capped_read_finite {X : Type*} {grade : X → ℕ}
    {E p : X → ExtOrd} {c : X} {K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hmax : ∀ d, grade d ≤ grade c) (hcK : grade c ≤ K)
    (hσ : Witness (gTop (grade c)) σ) (hν : Witness (gTop K) ν)
    (hread : ∀ d, σ (E d) = min (p d) (p c))
    (s : Finset ExtOrd) (hs : ∀ d, E d ∈ s)
    (hfloor : ∀ x ∈ s, ν (σ (blockFloor x)) = ⊥ → ν (σ x) = ⊥) :
    TransformsTo grade E (fun d => min (ν (p d)) (ν (p c))) := by
  obtain ⟨τ, hτ, hr⟩ := comp_read_finite hσ hν hcK s hfloor
  apply hτ.transformsTo
  intro d
  rw [gTop_of_le (hmax d), min_top_right, hr _ (hs d), hread, hν.mono.map_min]

section Scheme

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}

/-- Actual normalized local witnesses of an already respecting labelling. The
source-floor values are auxiliary witness data, not new semantic occurrences. -/
structure LocalCharts (sem : Semantics D) (BJ : Finset ι × ℕ)
    (r : D.below BJ → ExtOrd) where
  shift : D.below BJ → ExtOrd → ExtOrd
  witness : ∀ c, Witness (gTop (D.grade c.1)) (shift c)
  read : ∀ (c : D.below BJ) (d : D.below (D.cell c.1)),
    shift c (sem.E c.1 d) = min (r (CellScheme.below.incl c d)) (r c)

/-- Existence is extracted from the old localities; it is not a new producer assumption. -/
theorem exists_localCharts (hr : RespectsSemanticsBelow sem BJ r) :
    Nonempty (LocalCharts sem BJ r) := by
  have h (c : D.below BJ) : ∃ σ, Witness (gTop (D.grade c.1)) σ ∧
      ∀ d : D.below (D.cell c.1),
        σ (sem.E c.1 d) = min (r (CellScheme.below.incl c d)) (r c) := by
    obtain ⟨σ, hw, _, he⟩ := exists_bounded_exact_capped_witness
      (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
      (p := fun d => r (CellScheme.below.incl c d))
      (fun d => d.2.2) (hr.orderly c).symm (hr.locality c)
    exact ⟨σ, hw, he⟩
  choose σ hw he using h
  exact ⟨⟨σ, hw, he⟩⟩

/-- One implication per actual source occurrence. The repeated source occurrences
remain separately indexed; only the witness construction forms an image set. -/
def LocalCharts.FloorChecks (C : LocalCharts sem BJ r) (ν : ExtOrd → ExtOrd) : Prop :=
  ∀ (c : D.below BJ) (d : D.below (D.cell c.1)),
    ν (C.shift c (blockFloor (sem.E c.1 d))) = ⊥ → ν (C.shift c (sem.E c.1 d)) = ⊥

/-- The finite checks close all locality obligations. Orderliness and the old
availability witnesses transport through monotonicity; rows stay literal. -/
theorem LocalCharts.map_respects (C : LocalCharts sem BJ r)
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : Witness (gTop K) ν)
    (hfloor : C.FloorChecks ν) : RespectsSemanticsBelow sem BJ (fun d => ν (r d)) where
  orderly d := by
    have h := hν.clause5 (r d) (D.grade d.1)
      (by rw [gTop_of_le (hK d)]; exact le_top) (D.grade d.1) le_rfl
    rwa [← hr.orderly d] at h
  locality c := by
    classical
    let _ := Fintype.ofFinite (D.below (D.cell c.1))
    let s := Finset.univ.image (sem.E c.1)
    apply map_capped_read_finite
      (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
      (p := fun d => r (CellScheme.below.incl c d))
      (fun d => d.2.2) (hK c) (C.witness c) hν (C.read c) s
    · intro d
      exact Finset.mem_image.mpr ⟨d, Finset.mem_univ _, rfl⟩
    · intro x hx
      obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hx
      exact hfloor c d
  availability d c hs hg := by
    obtain ⟨e, he, hde⟩ := hr.availability d c hs hg
    exact ⟨e, he, hν.mono hde⟩

end Scheme

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.PairedSlotEncoding
section _Consolidated_005

/-! # Paired point/orbit slots and literal lower-prefix stability

An orbit is hosted only when the inventory contains an occurrence invisible at
the encoding grade. Its endpoint shares the orbit; an unhosted visible value is
a point. Rank r receives the odd point block 2r+1 or even orbit block 2r+2.

The encoding is constructed, injective and strictly monotone on the inventory.
It uses at most twice as many blocks as there are boundary occurrences. Capped
agreement at a visible ordinal cut preserves every group, rank and code below
the cut, including a group's invisible companions. No agreement of normalized
profiles at their largest common source cut is assumed or proved here.

This module proves scalar coding facts, not semantic respect of normalization.
Literal top is left top by normalize, and excluded explicitly from its finite
alphabet theorem. The coupled construction's bounded profiles have no top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PairedSlotEncoding
open Transform Value ExtOrd
noncomputable section
def Orbit (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : Prop :=
  finitePart a ≤ j ∧ ∃ b ∈ S, finitePart b < j ∧ limitPart b = limitPart a
def key (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : Ordinal.{0} := by
  classical
  exact if Orbit j S a then limitPart a else a
def keys (j : ℕ) (S : Finset Ordinal.{0}) : Finset Ordinal.{0} := S.image (key j S)
def rank (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ℕ :=
  ((keys j S).filter fun b => b < key j S a).card

theorem key_le (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : key j S a ≤ a := by
  unfold key
  split_ifs
  · exact limitPart_le a
  · exact le_rfl

theorem orbit_of_invisible {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) (h : finitePart a < j) : Orbit j S a :=
  ⟨h.le, a, ha, h, rfl⟩

theorem invisible_lt_cut {j : ℕ} {a h : Ordinal.{0}}
    (ha : finitePart a < j) (hh : j ≤ finitePart h) (hl : limitPart a < h) : a < h := by
  by_contra hn
  have hha := not_lt.mp hn
  have hlp : limitPart h = limitPart a := by
    apply le_antisymm (limitPart_mono hha)
    by_contra hm
    have hm' := limitPart_add_nat_le_of_lt (not_le.mp hm) (finitePart h)
    rw [limitPart_add_finitePart] at hm'
    exact not_lt_of_ge hm' hl
  have := finitePart_le_of_le_of_limitPart_eq hha hlp
  omega

theorem orbit_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h)
    (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T))
    (ha : limitPart a < h) : Orbit j S a ↔ Orbit j T a := by
  constructor
  · rintro ⟨hfp, b, hb, hbj, hba⟩
    exact ⟨hfp, b, (heq b (invisible_lt_cut hbj hh (hba ▸ ha))).mp hb, hbj, hba⟩
  · rintro ⟨hfp, b, hb, hbj, hba⟩
    exact ⟨hfp, b, (heq b (invisible_lt_cut hbj hh (hba ▸ ha))).mpr hb, hbj, hba⟩

theorem key_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h)
    (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) (ha : a < h) :
    key j S a = key j T a := by
  have ho := orbit_congr_below hh heq ((limitPart_le a).trans_lt ha)
  by_cases hs : Orbit j S a
  · simp only [key, ite_eq_left hs, ite_eq_left (ho.mp hs)]
  · simp only [key, ite_eq_right hs, ite_eq_right (fun ht => hs (ho.mpr ht))]

theorem orbit_witness_key {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : Orbit j S a) :
    ∃ b ∈ S, finitePart b < j ∧ key j S b = key j S a := by
  obtain ⟨b, hb, hbj, hba⟩ := ha.2
  exact ⟨b, hb, hbj, by simp only [key, ite_eq_left ha,
    ite_eq_left (orbit_of_invisible hb hbj), hba]⟩
theorem exists_low_key {j : ℕ} {S : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (ha : a ∈ S) (hk : key j S a < h) :
    ∃ b ∈ S, b < h ∧ key j S b = key j S a := by
  by_cases ho : Orbit j S a
  · obtain ⟨b, hb, hbj, hba⟩ := ho.2
    have hl : limitPart b < h := by
      rw [hba]
      simpa only [key, ite_eq_left ho] using hk
    exact ⟨b, hb, invisible_lt_cut hbj hh hl, by
      simp only [key, ite_eq_left ho, ite_eq_left (orbit_of_invisible hb hbj), hba]⟩
  · exact ⟨a, ha, by simpa only [key, ite_eq_right ho] using hk, rfl⟩

theorem keys_prefix {j : ℕ} {S T : Finset Ordinal.{0}} {h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) :
    (keys j S).filter (· < h) = (keys j T).filter (· < h) := by
  have transfer (S T : Finset Ordinal.{0})
      (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) :
      ∀ x ∈ keys j S, x < h → x ∈ keys j T := by
    intro x hx hxh
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨b, hb, hbh, hba⟩ := exists_low_key hh ha hxh
    exact Finset.mem_image.mpr ⟨b, (heq b hbh).mp hb,
      (key_congr_below hh heq hbh).symm.trans hba⟩
  ext x
  simp only [Finset.mem_filter]
  exact ⟨fun hx => ⟨transfer S T heq x hx.1 hx.2, hx.2⟩,
    fun hx => ⟨transfer T S (fun b hb => (heq b hb).symm) x hx.1 hx.2, hx.2⟩⟩

theorem rank_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) (ha : a < h) :
    rank j S a = rank j T a := by
  have hk := key_congr_below hh heq ha
  have hp := keys_prefix hh heq
  have hfilter : (keys j S).filter (fun b => b < key j S a) =
      (keys j T).filter (fun b => b < key j S a) := by
    ext b
    by_cases hb : b < key j S a
    · have hbh := hb.trans ((key_le j S a).trans_lt ha)
      have hm := Finset.ext_iff.mp hp b
      simpa only [Finset.mem_filter, hbh, hb, and_true] using hm
    · simp only [Finset.mem_filter, hb, and_false]
  unfold rank
  rw [← hk, hfilter]

def block (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ℕ := by
  classical
  exact 2 * rank j S a + if Orbit j S a then 2 else 1
def offset (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ℕ := by
  classical
  exact if Orbit j S a then finitePart a else j
def encode (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ExtOrd :=
  ofOrd (Ordinal.omega0 * block j S a + offset j S a)

theorem offset_le (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    offset j S a ≤ j := by
  unfold offset
  split_ifs with ho
  · exact ho.1
  · exact le_rfl

theorem block_pos (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    0 < block j S a := by
  unfold block
  split_ifs <;> omega

theorem block_bound (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    block j S a ≤ 2 * S.card + 2 := by
  have hr : rank j S a ≤ S.card :=
    (Finset.card_le_card (Finset.filter_subset _ _)).trans Finset.card_image_le
  unfold block
  split_ifs <;> omega

theorem encode_mem (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    encode j S a ∈ codedAlphabet (2 * S.card + 2) j :=
  mem_codedAlphabet_iff.mpr (Or.inr
    ⟨block j S a, offset j S a, block_bound j S a, (offset_le j S a).trans (Nat.le_succ j), rfl⟩)

theorem encode_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) (ha : a < h) :
    encode j S a = encode j T a := by
  have hr := rank_congr_below hh heq ha
  have ho := orbit_congr_below hh heq ((limitPart_le a).trans_lt ha)
  by_cases hs : Orbit j S a
  · simp only [encode, block, offset, hr, ite_eq_left hs, ite_eq_left (ho.mp hs)]
  · simp only [encode, block, offset, hr, ite_eq_right hs,
      ite_eq_right (fun ht => hs (ho.mpr ht))]

theorem rank_lt_of_key_lt {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hab : key j S a < key j S b) : rank j S a < rank j S b := by
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_of_subset
    (fun x hx => Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hx).1,
      (Finset.mem_filter.mp hx).2.trans hab⟩) |>.mpr
  refine ⟨key j S a, Finset.mem_filter.mpr
    ⟨Finset.mem_image_of_mem _ ha, hab⟩, ?_⟩
  simp only [Finset.mem_filter, lt_self_iff_false, and_false, not_false_eq_true]

theorem key_eq_of_rank_eq {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hr : rank j S a = rank j S b) :
    key j S a = key j S b := by
  rcases lt_trichotomy (key j S a) (key j S b) with h | h | h
  · have := rank_lt_of_key_lt ha h
    omega
  · exact h
  · have := rank_lt_of_key_lt hb h
    omega

theorem rank_lt_card {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : rank j S a < S.card := by
  apply lt_of_lt_of_le (b := (keys j S).card) _ Finset.card_image_le
  apply Finset.card_lt_card
  apply (Finset.ssubset_iff_of_subset (Finset.filter_subset _ _)).mpr
  exact ⟨key j S a, Finset.mem_image_of_mem _ ha, by simp⟩

theorem encode_mem_sharp {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : encode j S a ∈ codedAlphabet (2 * S.card) j := by
  have hr := rank_lt_card (j := j) ha
  have hb : block j S a ≤ 2 * S.card := by
    unfold block
    split_ifs <;> omega
  exact mem_codedAlphabet_iff.mpr (Or.inr
    ⟨block j S a, offset j S a, hb, (offset_le j S a).trans (Nat.le_succ j), rfl⟩)

theorem encode_injective {j : ℕ} {S : Finset Ordinal.{0}} :
    Set.InjOn (encode j S) S := by
  intro a ha b hb he
  have he' := ofOrd_inj.mp he
  have hblock : block j S a = block j S b := by
    have h := congrArg blockIdx he'
    simp only [blockIdx_mul_add] at h
    exact Nat.cast_inj.mp h
  have hoff : offset j S a = offset j S b := by
    have h := congrArg finitePart he'
    simpa only [finitePart_mul_add] using h
  by_cases hoa : Orbit j S a <;> by_cases hob : Orbit j S b
  · simp only [block, ite_eq_left hoa, ite_eq_left hob] at hblock
    have hr : rank j S a = rank j S b := by omega
    have hk := key_eq_of_rank_eq ha hb hr
    simp only [key, ite_eq_left hoa, ite_eq_left hob] at hk
    simp only [offset, ite_eq_left hoa, ite_eq_left hob] at hoff
    rw [← limitPart_add_finitePart a, ← limitPart_add_finitePart b, hk, hoff]
  · simp only [block, ite_eq_left hoa, ite_eq_right hob] at hblock
    omega
  · simp only [block, ite_eq_right hoa, ite_eq_left hob] at hblock
    omega
  · simp only [block, ite_eq_right hoa, ite_eq_right hob] at hblock
    have hr : rank j S a = rank j S b := by omega
    simpa only [key, ite_eq_right hoa, ite_eq_right hob] using key_eq_of_rank_eq ha hb hr

theorem encode_visible {j k : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (hk : k ≤ j) (ha : k ≤ finitePart a) : SelfVis k (encode j S a) := by
  rw [encode, selfVis_ofOrd_iff, finitePart_mul_add]
  unfold offset
  split_ifs
  · exact ha
  · exact hk

theorem key_mono (j : ℕ) (S : Finset Ordinal.{0}) :
    Monotone (key j S) := by
  intro a b hab
  by_cases hb : Orbit j S b
  · by_cases ha : Orbit j S a
    · simpa only [key, ite_eq_left ha, ite_eq_left hb] using limitPart_mono hab
    · have hl : limitPart a < limitPart b := by
        apply lt_of_le_of_ne (limitPart_mono hab)
        intro he
        have hf := finitePart_le_of_le_of_limitPart_eq hab he
        exact ha ⟨hf.trans hb.1, by
          obtain ⟨c, hc, hcj, hcb⟩ := hb.2
          exact ⟨c, hc, hcj, hcb.trans he.symm⟩⟩
      have hh := limitPart_add_nat_le_of_lt hl (finitePart a)
      rw [limitPart_add_finitePart] at hh
      simpa only [key, ite_eq_right ha, ite_eq_left hb] using hh
  · simpa only [key, ite_eq_right hb] using (key_le j S a).trans hab

theorem encode_strictMonoOn (j : ℕ) (S : Finset Ordinal.{0}) :
    StrictMonoOn (encode j S) S := by
  intro a ha b hb hab
  rcases lt_or_eq_of_le (key_mono j S hab.le) with hkey | hkey
  · have hr := rank_lt_of_key_lt ha hkey
    have hblock : block j S a < block j S b := by
      unfold block
      split_ifs <;> omega
    apply ofOrd_lt_ofOrd.mpr
    exact (code_add_lt_mul (Nat.cast_lt.mpr hblock) _).trans_le le_self_add
  · by_cases hoa : Orbit j S a <;> by_cases hob : Orbit j S b
    · have hr : rank j S a = rank j S b := by simp only [rank, hkey]
      simp only [key, ite_eq_left hoa, ite_eq_left hob] at hkey
      have hfp : finitePart a < finitePart b := by
        by_contra hn
        exact not_lt_of_ge (le_of_finitePart_le hkey.symm (not_lt.mp hn)) hab
      apply ofOrd_lt_ofOrd.mpr
      simp only [block, offset, ite_eq_left hoa, ite_eq_left hob, hr]
      exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hfp)
    · have hj : 0 < j := by obtain ⟨c, _, hc, _⟩ := hoa.2; omega
      simp only [key, ite_eq_left hoa, ite_eq_right hob] at hkey
      have hfp : finitePart b = 0 := by rw [← hkey, finitePart_limitPart]
      exact (hob (orbit_of_invisible hb (hfp ▸ hj))).elim
    · have hj : 0 < j := by obtain ⟨c, _, hc, _⟩ := hob.2; omega
      simp only [key, ite_eq_right hoa, ite_eq_left hob] at hkey
      have hfp : finitePart a = 0 := by rw [hkey, finitePart_limitPart]
      exact (hoa (orbit_of_invisible ha (hfp ▸ hj))).elim
    · simp only [key, ite_eq_right hoa, ite_eq_right hob] at hkey
      exact (hab.ne hkey).elim

theorem orbit_iff_of_key_eq {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hk : key j S a = key j S b) :
    Orbit j S a ↔ Orbit j S b := by
  have one (a b : Ordinal.{0}) (hb : b ∈ S)
      (hk : key j S a = key j S b) (ho : Orbit j S a) : Orbit j S b := by
    by_contra hn
    have hj : 0 < j := by obtain ⟨c, _, hc, _⟩ := ho.2; omega
    simp only [key, ite_eq_left ho, ite_eq_right hn] at hk
    have hf : finitePart b = 0 := by rw [← hk, finitePart_limitPart]
    exact hn (orbit_of_invisible hb (hf ▸ hj))
  exact ⟨one a b hb hk, one b a ha hk.symm⟩

theorem block_eq_of_key_eq {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hk : key j S a = key j S b) :
    block j S a = block j S b := by
  have hr : rank j S a = rank j S b := by simp only [rank, hk]
  have ho := orbit_iff_of_key_eq ha hb hk
  by_cases hoa : Orbit j S a
  · simp only [block, hr, ite_eq_left hoa, ite_eq_left (ho.mp hoa)]
  · simp only [block, hr, ite_eq_right hoa, ite_eq_right (fun h => hoa (ho.mpr h))]

theorem block_lt_of_key_lt {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hk : key j S a < key j S b) : block j S a < block j S b := by
  have hr := rank_lt_of_key_lt ha hk
  unfold block
  split_ifs <;> omega

def ceiling (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : Ordinal.{0} := by
  classical
  exact if Orbit j S a then limitPart a + j else a

theorem ceiling_le_of_key_lt {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (hk : key j S a < key j S b) : ceiling j S a ≤ b := by
  have hab : a < b := by
    by_contra hn
    exact not_lt_of_ge (key_mono j S (not_lt.mp hn)) hk
  by_cases ha : Orbit j S a
  · have hl := limitPart_mono hab.le
    rcases lt_or_eq_of_le hl with hl | hl
    · simpa only [ceiling, ite_eq_left ha] using
        (limitPart_add_nat_le_of_lt hl j).trans (limitPart_le b)
    · have hb : j < finitePart b := by
        by_contra hn
        have ho : Orbit j S b := ⟨not_lt.mp hn, by
          obtain ⟨c, hc, hcj, hca⟩ := ha.2
          exact ⟨c, hc, hcj, hca.trans hl⟩⟩
        simp only [key, ite_eq_left ha, ite_eq_left ho, hl, lt_self_iff_false] at hk
      simp only [ceiling, ite_eq_left ha, hl]
      calc limitPart b + j ≤ limitPart b + finitePart b :=
            add_le_add_right (Nat.cast_le.mpr hb.le) _
        _ = b := limitPart_add_finitePart b
  · simpa only [ceiling, ite_eq_right ha] using hab.le

def ordValues : ExtOrd → Finset Ordinal.{0}
  | ⊥ => ∅
  | some ⊤ => ∅
  | some (some a) => {a}

theorem mem_ordValues {x : ExtOrd} {a : Ordinal.{0}} :
    a ∈ ordValues x ↔ x = ofOrd a := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
  · simp only [ordValues, Finset.notMem_empty, ofOrd, WithBot.bot_ne_coe]
  · simp only [ordValues, Finset.notMem_empty, ofOrd, WithBot.top_eq_coe, WithTop.top_ne_coe]
  · change a ∈ ({b} : Finset Ordinal.{0}) ↔ ofOrd b = ofOrd a
    simp only [Finset.mem_singleton, ofOrd_inj, eq_comm]

section Profile
variable {X : Type*} [Fintype X]

def values (p : X → ExtOrd) : Finset Ordinal.{0} :=
  Finset.univ.biUnion (fun d => ordValues (p d))

theorem mem_values {p : X → ExtOrd} {a : Ordinal.{0}} :
    a ∈ values p ↔ ∃ d, p d = ofOrd a := by
  simp only [values, Finset.mem_biUnion, Finset.mem_univ, true_and, mem_ordValues]

theorem values_card_le (p : X → ExtOrd) : (values p).card ≤ Fintype.card X := by
  calc
    _ ≤ ∑ d : X, (ordValues (p d)).card := Finset.card_biUnion_le
    _ ≤ ∑ _d : X, 1 := by
      apply Finset.sum_le_sum
      intro d _
      rcases ExtOrd.cases (p d) with h | h | ⟨a, h⟩ <;> simp [h, ordValues, ofOrd]
    _ = _ := by simp only [Finset.sum_const, Finset.card_univ, Nat.nsmul_eq_mul, mul_one]

theorem eq_of_cap_eq_lt {x y h : ExtOrd} (he : min x h = min y h) (hx : x < h) :
    x = y := by
  have hy : y < h := by
    by_contra hn
    rw [min_eq_left hx.le, min_eq_right (not_lt.mp hn)] at he
    exact hx.ne he
  simpa only [min_eq_left hx.le, min_eq_left hy.le] using he

theorem values_prefix {p q : X → ExtOrd} {h : Ordinal.{0}}
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h)) :
    ∀ a, a < h → (a ∈ values p ↔ a ∈ values q) := by
  intro a ha
  rw [mem_values, mem_values]
  constructor
  · rintro ⟨d, hd⟩
    have he := eq_of_cap_eq_lt (hpq d) (hd ▸ ofOrd_lt_ofOrd.mpr ha)
    exact ⟨d, he.symm.trans hd⟩
  · rintro ⟨d, hd⟩
    have he := eq_of_cap_eq_lt (hpq d).symm (hd ▸ ofOrd_lt_ofOrd.mpr ha)
    exact ⟨d, he.symm.trans hd⟩

def normalize (j : ℕ) (p : X → ExtOrd) (d : X) : ExtOrd :=
  match p d with
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some a) => encode j (values p) a

theorem normalize_ofOrd {j : ℕ} {p : X → ExtOrd} {d : X} {a : Ordinal.{0}}
    (hd : p d = ofOrd a) : normalize j p d = encode j (values p) a := by
  simp only [normalize, hd, ofOrd]

theorem normalize_bot_iff (j : ℕ) (p : X → ExtOrd) (d : X) :
    normalize j p d = ⊥ ↔ p d = ⊥ := by
  rcases ExtOrd.cases (p d) with hd | hd | ⟨a, hd⟩
  · simp only [normalize, hd]
  · simp only [normalize, hd, top_ne_bot]
  · rw [normalize_ofOrd hd]
    exact iff_of_false (ofOrd_ne_bot _) (hd ▸ ofOrd_ne_bot a)

theorem normalize_mem (j : ℕ) (p : X → ExtOrd) (d : X) (hd : p d ≠ ⊤) :
    normalize j p d ∈ codedAlphabet (2 * Fintype.card X) j := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simp only [normalize, hb]
    exact mem_codedAlphabet_iff.mpr (Or.inl rfl)
  · exact (hd ht).elim
  · rw [normalize_ofOrd ha]
    obtain hb | ⟨b, i, hb, hi, he⟩ := mem_codedAlphabet_iff.mp
      (encode_mem_sharp (j := j) (mem_values.mpr ⟨d, ha⟩))
    · exact mem_codedAlphabet_iff.mpr (Or.inl hb)
    · exact mem_codedAlphabet_iff.mpr (Or.inr
        ⟨b, i, hb.trans (Nat.mul_le_mul_left 2 (values_card_le p)), hi, he⟩)

theorem normalize_prefix {j : ℕ} {p q : X → ExtOrd} {h : Ordinal.{0}}
    (hh : j ≤ finitePart h)
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h))
    (d : X) (hd : p d < ofOrd h) : normalize j p d = normalize j q d := by
  have he := eq_of_cap_eq_lt (hpq d) hd
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simp only [normalize, hb, ← he]
  · exact (not_lt_of_ge le_top (ht ▸ hd)).elim
  · rw [normalize_ofOrd ha, normalize_ofOrd (he.symm.trans ha)]
    exact encode_congr_below hh (values_prefix hpq) (ofOrd_lt_ofOrd.mp (ha ▸ hd))

end Profile

end
end VaughtConjecture.Knight.PairedSlotEncoding

end

end _Consolidated_005
