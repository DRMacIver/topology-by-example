/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Finite
public import TopologyByExample.Forcing.CoherentNormality.Principles
import TopologyByExample.Forcing.Layer011
import TopologyByExample.Forcing.Layer013
import TopologyByExample.Forcing.Layer014
import all TopologyByExample.Forcing.SplittingCompacta.Bridge

/-!
# The colouring and separation principles in the universe

In the universe of all sets the internal colouring principle and the internal separation principle
are the statements about types. Countable ordinals and natural numbers are coded by sets, and
relations and functions by the sets of the codes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel Set OrdinalCombinatorics
  TopologyByExample.Forcing.SplittingCompacta TopologyByExample.CoherentNormality

/-- The code of a countable ordinal. -/
local notation "cod" => SplittingCompacta.val

private abbrev U : Set ZFSet.{0} := Set.univ

private abbrev W : ZFSet.{0} := aleph1In U

private theorem mem_omega (x : ZFSet.{0}) : x ∈ ZFSet.omega ↔ ∃ n : ℕ, zfNat n = x :=
  mem_omega_iff.trans (exists_congr fun _ ↦ eq_comm)

private theorem val_mem (a : OmegaOne) : cod a ∈ W := (mem_aleph1 _).mpr ⟨a, rfl⟩

private theorem forall_W {P : ZFSet.{0} → Prop} : (∀ x ∈ W, P x) ↔ ∀ a, P (cod a) :=
  ⟨fun h a ↦ h _ (val_mem a), fun h x hx ↦ let ⟨a, ha⟩ := (mem_aleph1 x).mp hx; ha ▸ h a⟩

private theorem exists_W {P : ZFSet.{0} → Prop} : (∃ x ∈ W, P x) ↔ ∃ a, P (cod a) :=
  ⟨fun ⟨x, hx, h⟩ ↦ let ⟨a, ha⟩ := (mem_aleph1 x).mp hx; ⟨a, ha ▸ h⟩,
    fun ⟨a, h⟩ ↦ ⟨_, val_mem a, h⟩⟩

private theorem forall_w {P : ZFSet.{0} → Prop} :
    (∀ x ∈ ZFSet.omega, P x) ↔ ∀ n : ℕ, P (zfNat n) :=
  ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h x hx ↦ let ⟨n, hn⟩ := (mem_omega x).mp hx; hn ▸ h n⟩

private theorem exists_w {P : ZFSet.{0} → Prop} :
    (∃ x ∈ ZFSet.omega, P x) ↔ ∃ n : ℕ, P (zfNat n) :=
  ⟨fun ⟨x, hx, h⟩ ↦ let ⟨n, hn⟩ := (mem_omega x).mp hx; ⟨n, hn ▸ h⟩,
    fun ⟨n, h⟩ ↦ ⟨_, zfNat_mem_omega n, h⟩⟩

private theorem forall_val {P : ZFSet.{0} → Prop} {d : OmegaOne} :
    (∀ x ∈ cod d, P x) ↔ ∀ b < d, P (cod b) :=
  ⟨fun h _ hb ↦ h _ (val_mem_val.mpr hb),
    fun h _ hx ↦ let ⟨b, hb, he⟩ := SplittingCompacta.mem_val.mp hx
    he ▸ h b hb⟩

private theorem forall_enc {P : ZFSet.{0} → Prop} {A : Set OmegaOne} :
    (∀ x ∈ enc cod A, P x) ↔ ∀ b ∈ A, P (cod b) :=
  ⟨fun h b hb ↦ h _ (mem_enc.mpr ⟨b, hb, rfl⟩), fun h _ hx ↦ let ⟨b, hb, he⟩ := mem_enc.mp hx
    he ▸ h b hb⟩

private theorem enc_subset (A : Set OmegaOne) : enc cod A ⊆ W :=
  forall_enc.mpr fun b _ ↦ val_mem b

private theorem forall_sub {P : ZFSet.{0} → Prop} :
    (∀ A ∈ U, A ⊆ W → P A) ↔ ∀ A : Set OmegaOne, P (enc cod A) :=
  ⟨fun h A ↦ h _ (mem_univ _) (enc_subset A), fun h _ _ hA ↦
    enc_read (g := cod) (fun x hx ↦ (mem_aleph1 x).mp (hA hx)) ▸ h _⟩

private theorem small_enc {A : Set OmegaOne} : SmallIn U ZFSet.omega (enc cod A) ↔ A.Finite := by
  rw [smallIn_iff (mem_univ _)]
  have he : {x | x ∈ enc cod A} = cod '' A := Set.ext fun x ↦ mem_enc
  rw [he, finite_image_iff val_injective.injOn]

private theorem isCountable_enc {A : Set OmegaOne} :
    HasInjectionIn U (enc cod A) ZFSet.omega ↔ A.Countable := countable_enc val_injective

private theorem enc_subset_enc {A B : Set OmegaOne} : enc cod A ⊆ enc cod B ↔ A ⊆ B :=
  forall_enc.trans (forall₂_congr fun _ _ ↦ code_mem_enc val_injective)

/-- The relation coded by a set. -/
private def dec (R : ZFSet.{0}) (a : OmegaOne) (m : ℕ) (b : OmegaOne) : Prop :=
  Rel R (cod a) (zfNat m) (cod b)

private theorem centred_iff {R : ZFSet.{0}} {A : Set OmegaOne} :
    CentredIn U W ZFSet.omega R (enc cod A) ↔
      ∀ H : Finset OmegaOne, (∀ b ∈ H, b ∈ A) → ∃ a m, ∀ b ∈ H, dec R a m b := by
  have key (H : Set OmegaOne) : (∃ a ∈ W, ∃ m ∈ ZFSet.omega, ∀ b ∈ enc cod H, Rel R a m b) ↔
      ∃ a m, ∀ b ∈ H, dec R a m b := by
    refine exists_W.trans (exists_congr fun a ↦ exists_w.trans (exists_congr fun m ↦ forall_enc))
  constructor
  · intro h H hH
    exact (key H).mp (h _ (mem_univ _) (enc_subset_enc.mpr hH) (small_enc.mpr H.finite_toSet))
  · intro h H _ hHA hHs
    have hr : enc cod {b | cod b ∈ H} = H := enc_read (g := cod) fun x hx ↦
      (mem_aleph1 x).mp (enc_subset A (hHA hx))
    rw [← hr] at hHA hHs ⊢
    have hf := small_enc.mp hHs
    refine (key _).mpr ?_
    simpa only [hf.mem_toFinset] using h hf.toFinset fun b hb ↦
      enc_subset_enc.mp hHA (hf.mem_toFinset.mp hb)

private theorem hypotheses_iff {R : ZFSet.{0}} : ColouringHypotheses U W ZFSet.omega R ↔
    (∀ A : Set OmegaOne, (∀ H : Finset OmegaOne, (∀ b ∈ H, b ∈ A) →
      ∃ a m, ∀ b ∈ H, dec R a m b) → A.Countable) ∧
    ∀ a, ∀ H : Finset OmegaOne, a ∉ H → ∀ k : ℕ, ∃ m, k ≤ m ∧ ∀ b ∈ H, ¬ dec R a m b := by
  refine and_congr ?_ ?_
  · exact forall_sub.trans (forall_congr' fun A ↦ imp_congr centred_iff isCountable_enc)
  refine forall_W.trans (forall_congr' fun a ↦ forall_sub.trans ?_)
  have key (H : Set OmegaOne) (k : ℕ) : (∃ m ∈ ZFSet.omega, zfNat k ∈ m ∧
      ∀ b ∈ enc cod H, ¬ Rel R (cod a) m b) ↔ ∃ m, k < m ∧ ∀ b ∈ H, ¬ dec R a m b :=
    exists_w.trans (exists_congr fun m ↦ and_congr zfNat_mem_iff forall_enc)
  constructor
  · intro h H ha k
    obtain ⟨m, hk, hm⟩ := (key H k).mp (h H (small_enc.mpr H.finite_toSet)
      (mt (code_mem_enc val_injective).mp ha) _ (zfNat_mem_omega k))
    exact ⟨m, hk.le, hm⟩
  · intro h H hH ha
    have hf := small_enc.mp hH
    refine forall_w.mpr fun k ↦ (key H k).mpr ?_
    obtain ⟨m, hk, hm⟩ := h hf.toFinset (fun h' ↦ ha
      ((code_mem_enc val_injective).mpr (hf.mem_toFinset.mp h'))) (k + 1)
    exact ⟨m, hk, fun b hb ↦ hm b (hf.mem_toFinset.mpr hb)⟩

private theorem exists_fun {P : ZFSet.{0} → Prop} : (∃ c ∈ U, ZFSet.IsFunc W ZFSet.omega c ∧ P c) ↔
    ∃ c : OmegaOne → ℕ, P (graphCode cod zfNat c) := by
  constructor
  · rintro ⟨c, -, hc, h⟩
    obtain ⟨f, hf⟩ := read_func zfNat_injective mem_aleph1 mem_omega hc
    refine ⟨f, ?_⟩
    convert h
    ext z
    constructor
    · intro hz
      obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hz
      exact (hf a _).mpr rfl
    · intro hz
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hc.1 hz)
      obtain ⟨a, rfl⟩ := (mem_aleph1 x).mp hx
      obtain ⟨n, rfl⟩ := (mem_omega y).mp hy
      exact (mem_graphCode val_injective zfNat_injective).mpr ((hf a n).mp hz)
  · rintro ⟨c, h⟩
    exact ⟨_, mem_univ _, isFunc_graphCode val_injective mem_aleph1 mem_omega c, h⟩

private theorem exists_fun' {P : ZFSet.{0} → Prop} : (∃ c ∈ U, ZFSet.IsFunc W W c ∧ P c) ↔
    ∃ c : OmegaOne → OmegaOne, P (graphCode cod cod c) := by
  constructor
  · rintro ⟨c, -, hc, h⟩
    obtain ⟨f, hf⟩ := read_func val_injective mem_aleph1 mem_aleph1 hc
    refine ⟨f, ?_⟩
    convert h
    ext z
    constructor
    · intro hz
      obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hz
      exact (hf a _).mpr rfl
    · intro hz
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hc.1 hz)
      obtain ⟨a, rfl⟩ := (mem_aleph1 x).mp hx
      obtain ⟨n, rfl⟩ := (mem_aleph1 y).mp hy
      exact (mem_graphCode val_injective val_injective).mpr ((hf a n).mp hz)
  · rintro ⟨c, h⟩
    exact ⟨_, mem_univ _, isFunc_graphCode val_injective mem_aleph1 mem_aleph1 c, h⟩

private theorem colouring_iff {R : ZFSet.{0}} : HasColouring U W ZFSet.omega R ↔
    ∃ c : OmegaOne → ℕ, ∀ a, ∀ k : ℕ, ∃ m, k ≤ m ∧ ∀ b, b ≠ a → c b = c a → ¬ dec R a m b := by
  refine exists_fun.trans (exists_congr fun c ↦ forall_W.trans (forall_congr' fun a ↦
    forall_w.trans ?_))
  have key (k : ℕ) : (∃ m ∈ ZFSet.omega, zfNat k ∈ m ∧ ∀ b ∈ W, b ≠ cod a →
      (∃ n ∈ ZFSet.omega, ZFSet.pair (cod a) n ∈ graphCode cod zfNat c ∧
        ZFSet.pair b n ∈ graphCode cod zfNat c) → ¬ Rel R (cod a) m b) ↔
      ∃ m, k < m ∧ ∀ b, b ≠ a → c b = c a → ¬ dec R a m b := by
    refine exists_w.trans (exists_congr fun m ↦ and_congr zfNat_mem_iff (forall_W.trans
      (forall_congr' fun b ↦ imp_congr val_injective.ne_iff (imp_congr (exists_w.trans ?_)
        Iff.rfl))))
    simp only [mem_graphCode val_injective zfNat_injective]
    exact ⟨fun ⟨n, h₁, h₂⟩ ↦ h₂.trans h₁.symm, fun h ↦ ⟨_, rfl, h⟩⟩
  refine (forall_congr' key).trans ⟨fun h k ↦ ?_, fun h k ↦ h (k + 1)⟩
  obtain ⟨m, hm, h⟩ := h k
  exact ⟨m, hm.le, h⟩

/-- The code of a relation. -/
private def code (R : OmegaOne → ℕ → OmegaOne → Prop) : ZFSet.{0} :=
  enc (fun p : OmegaOne × ℕ × OmegaOne ↦
    ZFSet.pair (ZFSet.pair (cod p.1) (zfNat p.2.1)) (cod p.2.2)) {p | R p.1 p.2.1 p.2.2}

private theorem dec_code (R : OmegaOne → ℕ → OmegaOne → Prop) : dec (code R) = R := by
  funext a m b
  refine propext (code_mem_enc (g := fun p : OmegaOne × ℕ × OmegaOne ↦
    ZFSet.pair (ZFSet.pair (cod p.1) (zfNat p.2.1)) (cod p.2.2)) (fun p q h ↦ ?_)
    (A := {p | R p.1 p.2.1 p.2.2}) (a := (a, m, b)))
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₁, h₃⟩ := ZFSet.pair_inj.mp h₁
  exact Prod.ext (val_injective h₁) (Prod.ext (zfNat_injective h₃) (val_injective h₂))

/-- In the universe the internal colouring principle is the statement about types. -/
public theorem colouringPrincipleIn_univ :
    ColouringPrincipleIn (Set.univ : Set ZFSet.{0}) ↔ ColouringPrinciple := by
  constructor
  · intro h R h₁ h₂
    have := h (code R) (mem_univ _) (hypotheses_iff.mpr (by rw [dec_code]; exact ⟨h₁, h₂⟩))
    rwa [colouring_iff, dec_code] at this
  · intro h R _ hR
    exact colouring_iff.mpr (h _ (hypotheses_iff.mp hR).1 (hypotheses_iff.mp hR).2)

/-! ### Separation -/

/-- The relation with four arguments coded by a set. -/
private def dec₄ (E : ZFSet.{0}) (a : OmegaOne) (i : ℕ) (b : OmegaOne) (j : ℕ) : Prop :=
  Rel₄ E (cod a) (zfNat i) (cod b) (zfNat j)

private theorem monotone_iff {E : ZFSet.{0}} : Monotone₄ W ZFSet.omega E ↔
    ∀ a i b j i' j', i' ≤ i → j' ≤ j → dec₄ E a i b j → dec₄ E a i' b j' := by
  simp only [Monotone₄, forall_W, forall_w, zfNat_subset_iff, dec₄]

private theorem normalises_iff {E : ZFSet.{0}} {A : Set OmegaOne} {p : OmegaOne → ℕ} :
    Normalises W ZFSet.omega E (enc cod A) (graphCode cod zfNat p) ↔
      ∀ a ∈ A, ∀ b ∉ A, ¬ dec₄ E a (p a) b (p b) ∧ ¬ dec₄ E b (p b) a (p a) := by
  simp only [Normalises, forall_enc, forall_W, forall_w, code_mem_enc val_injective,
    mem_graphCode val_injective zfNat_injective, dec₄]
  refine forall₂_congr fun a _ ↦ forall₂_congr fun b _ ↦ ⟨fun h ↦ h _ _ rfl rfl, ?_⟩
  rintro h _ _ rfl rfl
  exact h

private theorem cuts_iff {E : ZFSet.{0}} {p : OmegaOne → ℕ} {h : OmegaOne → OmegaOne} :
    Cuts W ZFSet.omega E (graphCode cod zfNat p) (graphCode cod cod h) ↔
      ∀ d, (∀ b < d, h b < d) → ∀ g, d ≤ g → ∃ j, ∀ b < d, ¬ dec₄ E b (p b) g j := by
  simp only [Cuts, forall_W, forall_w, exists_w, forall_val, val_mem_val,
    mem_graphCode val_injective zfNat_injective, mem_graphCode val_injective val_injective,
    dec₄, not_lt, forall_eq']

private theorem forall_fun {P : ZFSet.{0} → Prop} :
    (∀ p ∈ U, ZFSet.IsFunc W ZFSet.omega p → P p) ↔
      ∀ p : OmegaOne → ℕ, P (graphCode cod zfNat p) := by
  have := (exists_fun (P := fun p ↦ ¬ P p)).not
  push Not at this
  exact this

private theorem test_iff {E : ZFSet.{0}} : HasTestSet U W ZFSet.omega E ↔
    ∃ A : Set OmegaOne, ∀ p : OmegaOne → ℕ,
      (∀ a ∈ A, ∀ b ∉ A, ¬ dec₄ E a (p a) b (p b) ∧ ¬ dec₄ E b (p b) a (p a)) →
      ∃ h : OmegaOne → OmegaOne, ∀ d, (∀ b < d, h b < d) → ∀ g, d ≤ g →
        ∃ j, ∀ b < d, ¬ dec₄ E b (p b) g j := by
  have key (A : Set OmegaOne) : (∀ p ∈ U, ZFSet.IsFunc W ZFSet.omega p →
      Normalises W ZFSet.omega E (enc cod A) p → ∃ h ∈ U, ZFSet.IsFunc W W h ∧
        Cuts W ZFSet.omega E p h) ↔ ∀ p : OmegaOne → ℕ,
      (∀ a ∈ A, ∀ b ∉ A, ¬ dec₄ E a (p a) b (p b) ∧ ¬ dec₄ E b (p b) a (p a)) →
      ∃ h : OmegaOne → OmegaOne, ∀ d, (∀ b < d, h b < d) → ∀ g, d ≤ g →
        ∃ j, ∀ b < d, ¬ dec₄ E b (p b) g j :=
    forall_fun.trans (forall_congr' fun p ↦ imp_congr normalises_iff
      (exists_fun'.trans (exists_congr fun h ↦ cuts_iff)))
  constructor
  · rintro ⟨A, -, hA, h⟩
    rw [← enc_read (g := cod) fun x hx ↦ (mem_aleph1 x).mp (hA hx)] at h
    exact ⟨_, (key _).mp h⟩
  · rintro ⟨A, h⟩
    exact ⟨_, mem_univ _, enc_subset A, (key A).mpr h⟩

/-- The code of a relation with four arguments. -/
private def code₄ (E : OmegaOne → ℕ → OmegaOne → ℕ → Prop) : ZFSet.{0} :=
  enc (fun p : (OmegaOne × ℕ) × OmegaOne × ℕ ↦
    ZFSet.pair (ZFSet.pair (cod p.1.1) (zfNat p.1.2)) (ZFSet.pair (cod p.2.1) (zfNat p.2.2)))
    {p | E p.1.1 p.1.2 p.2.1 p.2.2}

private theorem dec_code₄ (E : OmegaOne → ℕ → OmegaOne → ℕ → Prop) : dec₄ (code₄ E) = E := by
  funext a i b j
  refine propext (code_mem_enc (g := fun p : (OmegaOne × ℕ) × OmegaOne × ℕ ↦
    ZFSet.pair (ZFSet.pair (cod p.1.1) (zfNat p.1.2)) (ZFSet.pair (cod p.2.1) (zfNat p.2.2)))
    (fun p q h ↦ ?_) (A := {p | E p.1.1 p.1.2 p.2.1 p.2.2}) (a := ((a, i), (b, j))))
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₁, h₃⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨h₂, h₄⟩ := ZFSet.pair_inj.mp h₂
  exact Prod.ext (Prod.ext (val_injective h₁) (zfNat_injective h₃))
    (Prod.ext (val_injective h₂) (zfNat_injective h₄))

/-- In the universe the internal separation principle is the statement about types. -/
public theorem separationPrincipleIn_univ :
    SeparationPrincipleIn (Set.univ : Set ZFSet.{0}) ↔ SeparationPrinciple := by
  constructor
  · intro h E hE
    have := h (code₄ E) (mem_univ _) (monotone_iff.mpr (by rw [dec_code₄]; exact hE))
    rwa [test_iff, dec_code₄] at this
  · intro h E _ hE
    exact test_iff.mpr (h _ (monotone_iff.mp hE))

end TopologyByExample.Forcing.CoherentNormality
