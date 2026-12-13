/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyCertTuples
public import TopologyByExample.Wip.FiniteT0FullHomologyRChains

/-!
# The meaning of a homology certificate

A certificate `C` for a poset code `c` (`TopologyByExample.Wip.FiniteT0FullHomologyCertBasic`)
describes, over any commutative ring `R`:

* linear maps `hMap C L` from the chains with `L` points to those with `L + 1` points (the
  homotopy);
* for each cell `a` of a block, a chain `cycle L a.z` and a cochain `cochain a.φ L`.

`Cert.Sound` states, on the bases, the identities below. `Cert.ok` checks them
(`Cert.sound_of_ok`); so does the faster `FCert.ok` of
`TopologyByExample.Wip.FiniteT0FullHomologyCertFast`, through `FCert.sound`:

* `σ = ∂ h σ + h ∂ σ + Σ_a φ_a(σ) z_a` for every chain `σ`, the sum over the cells at the level of
  `σ` (`identity_succ`, `identity_zero`);
* for a free cell `a`: `∂ z_a = 0`, `φ_a ∘ ∂ = 0` and `φ_a(z_a) = 1`;
* for a pair `∂ b = v a`: `∂ z_a = 0`, `∂ z_b = v z_a`, `φ_a ∘ ∂ = v φ_b`, `φ_b ∘ ∂ = 0`, `v ≠ 0`
  and `φ_a(z_a) = 1` (`Block.relations`).

So the reduced complex spanned by the cells is a deformation retract of the augmented chain
complex of the order complex, with a diagonal differential. The consequences for homology are in
`TopologyByExample.Wip.FiniteT0FullHomologyCertClass`. The certificates are produced by
`tools/finite_t0_homology_certificates.py` by Gaussian elimination of unit incidences (algebraic
Morse theory, as in Sköldberg's "Morse theory from an algebraic viewpoint", 2006; not checked
against the source) followed by a unimodular diagonalisation; only the identities above are
checked here, so their soundness does not depend on how they were found.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR
open TopologyByExample.FiniteT0.Lefschetz (Chain)

variable {c : Code}

/-! ### Chains of masks -/

theorem val_injective : Function.Injective (Space.val (c := c)) := by
  rintro ⟨a, ha⟩ ⟨b, hb⟩ rfl
  rfl

theorem mem_maskSet_tmask {l : List ℕ} {x : c.Space} : x ∈ c.maskSet (tmask l) ↔ x.val ∈ l := by
  simp

theorem pairwise_or {r : ℕ → ℕ → Prop} {l : List ℕ} (hl : l.Pairwise r) {a b : ℕ} (ha : a ∈ l)
    (hb : b ∈ l) (hab : a ≠ b) : r a b ∨ r b a := by
  induction l with
  | nil => simp at ha
  | cons x t ih =>
    obtain ⟨hx, ht⟩ := List.pairwise_cons.mp hl
    rcases List.mem_cons.mp ha with rfl | ha' <;> rcases List.mem_cons.mp hb with rfl | hb'
    · exact absurd rfl hab
    · exact Or.inl (hx b hb')
    · exact Or.inr (hx a ha')
    · exact ih ht ha' hb'

theorem Good.le_or_le {l : List ℕ} (hl : Good c l) {x y : c.Space} (hx : x.val ∈ l)
    (hy : y.val ∈ l) : x ≤ y ∨ y ≤ x := by
  by_cases hxy : x.val = y.val
  · exact Or.inl (val_injective hxy).le
  rcases pairwise_or hl hx hy hxy with h | h
  · exact Or.inr (Code.le_iff_testBit.mpr h.2)
  · exact Or.inl (Code.le_iff_testBit.mpr h.2)

theorem Good.isChain {l : List ℕ} (hl : Good c l) :
    IsChain (· ≤ ·) (c.maskSet (tmask l) : Set c.Space) := fun _ hx _ hy _ ↦
  hl.le_or_le (mem_maskSet_tmask.mp hx) (mem_maskSet_tmask.mp hy)

theorem Good.lt_iff {l : List ℕ} (hl : Good c l) {x y : c.Space} (hx : x.val ∈ l)
    (hy : y.val ∈ l) : y < x ↔ y.val < x.val := by
  constructor
  · intro h
    exact lt_of_le_of_ne (Code.val_le_of_le h.le) fun he ↦ h.ne (val_injective he)
  · intro h
    rcases hl.le_or_le hx hy with h' | h'
    · exact absurd (Code.val_le_of_le h') (by omega)
    · exact lt_of_le_of_ne h' fun he ↦ by rw [he] at h; omega

theorem image_val_maskSet {l : List ℕ} (hlt : ∀ x ∈ l, x < c.n) :
    (c.maskSet (tmask l)).image Space.val = l.toFinset := by
  ext j
  simp only [Finset.mem_image, mem_maskSet_tmask, List.mem_toFinset]
  exact ⟨fun ⟨x, hx, he⟩ ↦ he ▸ hx, fun h ↦ ⟨⟨j, hlt j h⟩, h, rfl⟩⟩

theorem card_maskSet {l : List ℕ} (hl : l.Nodup) (hlt : ∀ x ∈ l, x < c.n) :
    (c.maskSet (tmask l)).card = l.length := by
  rw [← Finset.card_image_of_injective _ val_injective, image_val_maskSet hlt,
    List.toFinset_card_of_nodup hl]

/-- The mask of a finite set of points. -/
noncomputable def cm (s : Finset c.Space) : ℕ := tmask (s.image Space.val).toList

theorem testBit_cm (s : Finset c.Space) (j : ℕ) :
    (cm s).testBit j = decide (∃ x ∈ s, x.val = j) := by
  simp [cm]

theorem cm_maskSet {m : ℕ} (hm : ∀ j, m.testBit j = true → j < c.n) : cm (c.maskSet m) = m := by
  refine Nat.eq_of_testBit_eq fun j ↦ ?_
  rw [testBit_cm]
  by_cases h : m.testBit j = true
  · simpa [h] using ⟨⟨j, hm j h⟩, h, rfl⟩
  · have h' : ¬ ∃ x ∈ c.maskSet m, x.val = j := fun ⟨x, hx, he⟩ ↦ h (he ▸ mem_maskSet.mp hx)
    rw [decide_eq_false h']
    simpa using h

theorem testBit_tmask_lt {l : List ℕ} (hlt : ∀ x ∈ l, x < c.n) :
    ∀ j, (tmask l).testBit j = true → j < c.n := fun j hj ↦ hlt j (by simpa using hj)

/-- A good tuple with labels below `c.n` as a chain. -/
def Good.chain {l : List ℕ} (hl : Good c l) (hlt : ∀ x ∈ l, x < c.n) : Chain c.Space l.length :=
  ⟨c.maskSet (tmask l), hl.isChain, card_maskSet hl.nodup hlt⟩

/-- Every chain is the chain of a good tuple. -/
theorem exists_tuple {L : ℕ} (σ : Chain c.Space L) :
    ∃ t : List ℕ, Good c t ∧ (∀ x ∈ t, x < c.n) ∧ t.length = L ∧
      c.maskSet (tmask t) = σ.carrier := by
  let t := (σ.carrier.image Space.val).sort (· ≥ ·)
  have hmem : ∀ j, j ∈ t ↔ ∃ x ∈ σ.carrier, x.val = j := by simp [t]
  have hlt : ∀ x ∈ t, x < c.n := fun j hj ↦ by
    obtain ⟨x, -, rfl⟩ := (hmem j).mp hj
    exact x.lt
  have hset : c.maskSet (tmask t) = σ.carrier := by
    ext x
    rw [mem_maskSet_tmask, hmem]
    exact ⟨fun ⟨y, hy, he⟩ ↦ val_injective he ▸ hy, fun h ↦ ⟨x, h, rfl⟩⟩
  have hgt : t.Pairwise (· > ·) :=
    ((Finset.pairwise_sort _ _).imp fun h ↦ h).and (Finset.sort_nodup _ _) |>.imp
      fun ⟨h₁, h₂⟩ ↦ lt_of_le_of_ne h₁ h₂.symm
  have hgood : Good c t := by
    refine hgt.imp_of_mem fun {a b} ha hb hab ↦ ⟨hab, ?_⟩
    obtain ⟨x, hx, rfl⟩ := (hmem a).mp ha
    obtain ⟨y, hy, rfl⟩ := (hmem b).mp hb
    rcases σ.isChain.total hx hy with h | h
    · exact absurd (Code.val_le_of_le h) (by omega)
    · exact Code.le_iff_testBit.mp h
  refine ⟨t, hgood, hlt, ?_, hset⟩
  rw [← card_maskSet hgood.nodup hlt, hset, σ.card_eq]

/-! ### Formal sums as chains -/

section Linear

variable (R : Type) [CommRing R]

/-- The basis vector of a mask, `0` unless its points form a chain with `L` points. -/
noncomputable def vecM (c : Code) (L m : ℕ) : ChainSpace R c.Space L := vec R L (c.maskSet m)

/-- The value of a formal sum of masks under a function of masks. -/
def fsum {M : Type*} [AddCommGroup M] (G : ℕ → M) (s : List (ℕ × ℤ)) : M :=
  (s.map fun p ↦ p.2 • G p.1).sum

/-- The chain of a formal sum of masks. -/
noncomputable def den (c : Code) (L : ℕ) (s : List (ℕ × ℤ)) : ChainSpace R c.Space L :=
  fsum (vecM R c L) s

variable {R}

section Fsum

variable {M : Type*} [AddCommGroup M] (G : ℕ → M)

@[simp] theorem fsum_nil : fsum G [] = 0 := rfl

@[simp] theorem fsum_cons (p : ℕ × ℤ) (s : List (ℕ × ℤ)) :
    fsum G (p :: s) = p.2 • G p.1 + fsum G s := by simp [fsum]

@[simp] theorem fsum_append (s s' : List (ℕ × ℤ)) : fsum G (s ++ s') = fsum G s + fsum G s' := by
  simp [fsum]

theorem fsum_scale (v : ℤ) (s : List (ℕ × ℤ)) : fsum G (scale v s) = v • fsum G s := by
  induction s with
  | nil => simp [scale]
  | cons p s ih =>
    simp only [scale, lmap_eq] at ih ⊢
    simp [ih, mul_smul, smul_add]

theorem fsum_flatMap {α : Type*} (f : α → List (ℕ × ℤ)) (l : List α) :
    fsum G (l.flatMap f) = (l.map fun a ↦ fsum G (f a)).sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [ih]

theorem fsum_congr {G' : ℕ → M} {s : List (ℕ × ℤ)} (h : ∀ p ∈ s, G p.1 = G' p.1) :
    fsum G s = fsum G' s := by
  induction s with
  | nil => rfl
  | cons p s ih =>
    simp only [fsum_cons]
    rw [h p (by simp), ih fun q hq ↦ h q (by simp [hq])]

theorem map_fsum {N : Type*} [AddCommGroup N] (f : M →+ N) (s : List (ℕ × ℤ)) :
    f (fsum G s) = fsum (fun m ↦ f (G m)) s := by
  induction s with
  | nil => simp
  | cons p s ih => simp [ih]

theorem map_fsum_linear {S : Type*} [Semiring S] {M' N : Type*} [AddCommGroup M'] [Module S M']
    [AddCommGroup N] [Module S N] (f : M' →ₗ[S] N) (G : ℕ → M') (s : List (ℕ × ℤ)) :
    f (fsum G s) = fsum (fun m ↦ f (G m)) s := by
  induction s with
  | nil => simp
  | cons p s ih => simp [ih]

theorem sum_map_neg' {α : Type*} (l : List α) (F : α → M) :
    (l.map fun q ↦ -F q).sum = -(l.map F).sum := by
  induction l with
  | nil => simp
  | cons a l ih => rw [List.map_cons, List.sum_cons, ih, List.map_cons, List.sum_cons, neg_add]

/-- The expansion of the formal sum checked by `rowOK`. -/
theorem fsum_rowTerms (H : ℕ → ℕ → List (List ℕ × ℤ)) (cls : List Cell) (L : ℕ)
    (σ : List ℕ) :
    fsum G (rowTerms H cls L σ) = G (tmask σ) + (-fsum G (bdTerms (H L (tmask σ))) +
      (-fsum (fun m ↦ fsum G (masks (H (L - 1) m))) (faces σ) +
        -(cls.map fun a ↦ a.φ (tmask σ) • fsum G (masks a.z)).sum)) := by
  simp only [rowTerms, lapp_eq, lbind_eq, fsum_cons, fsum_append, fsum_scale, fsum_flatMap,
    one_smul, neg_smul]
  rw [sum_map_neg', sum_map_neg']
  rfl

theorem fsum_eq_zero_of_isZero {s : List (ℕ × ℤ)} (h : isZero s = true) : fsum G s = 0 :=
  sum_eq_zero_of_isZero G h

end Fsum

/-! ### The checked identities, as propositions -/

/-- A formal sum of masks that vanishes in every abelian group, wherever its masks are sent. -/
def ZeroSum (s : List (ℕ × ℤ)) : Prop :=
  ∀ (M : Type) [AddCommGroup M] (G : ℕ → M), fsum G s = 0

theorem zeroSum_of_isZero {s : List (ℕ × ℤ)} (h : isZero s = true) : ZeroSum s :=
  fun _ _ G ↦ fsum_eq_zero_of_isZero G h

/-- The identity at the tuple `t` with `L` labels, and the validity of the tuples of `H t`. -/
def RowSound (c : Code) (H : ℕ → ℕ → List (List ℕ × ℤ)) (cls : List Cell) (L : ℕ)
    (t : List ℕ) : Prop :=
  validSum c (L + 1) (H L (tmask t)) = true ∧ ZeroSum (rowTerms H cls L t)

/-- `∂ z = v w`, the tuples of `z` being valid with `L` labels. -/
def ChainSound (c : Code) (z : List (List ℕ × ℤ)) (v : ℤ) (w : List (List ℕ × ℤ)) (L : ℕ) :
    Prop :=
  validSum c L z = true ∧ ZeroSum (lapp (bdTerms z) (scale (-v) (masks w)))

/-- `φ ∘ ∂ = v ψ` on the tuples with `L + 1` labels. -/
def CochainSound (c : Code) (φ : ℕ → ℤ) (v : ℤ) (ψ : ℕ → ℤ) (L : ℕ) : Prop :=
  ∀ ρ ∈ levelTuples c (L + 1), pairing φ (faces ρ) = v * ψ (tmask ρ)

/-- The relations of a block (see `Block.ok`). -/
def Block.Sound (c : Code) : Block → Prop
  | .free L a => ChainSound c a.z 0 [] L ∧ CochainSound c a.φ 0 (fun _ ↦ 0) L ∧
      pairing a.φ (masks a.z) = 1
  | .pair L v a b => v ≠ 0 ∧ ChainSound c a.z 0 [] L ∧ ChainSound c b.z v a.z (L + 1) ∧
      CochainSound c a.φ v b.φ L ∧ CochainSound c b.φ 0 (fun _ ↦ 0) (L + 1) ∧
      pairing a.φ (masks a.z) = 1

/-- The cells at level `L`. -/
def cls (C : Cert) (L : ℕ) : List Cell := lbind (Block.cellsAt L) C.blocks

/-- **A sound certificate**: the chains have fewer than `T` points, the identity holds at every
chain, and the blocks satisfy their relations. `Cert.ok` checks exactly this
(`Cert.sound_of_ok`); other checkers may establish it by other computations. -/
structure Cert.Sound (c : Code) (C : Cert) (T : ℕ) : Prop where
  top : ∀ t ∈ allTuples c, t.length < T
  rows : ∀ L < T, ∀ t ∈ levelTuples c L, RowSound c C.H (cls C L) L t
  blocks : ∀ B ∈ C.blocks, Block.Sound c B

theorem chainSound_of_chainOK {z w : List (List ℕ × ℤ)} {v : ℤ} {L : ℕ}
    (h : chainOK c z v w L = true) : ChainSound c z v w L := by
  rw [chainOK, Bool.and_eq_true] at h
  exact ⟨h.1, zeroSum_of_isZero h.2⟩

theorem cochainSound_of_cochainOK {φ ψ : ℕ → ℤ} {v : ℤ} {L : ℕ}
    (h : cochainOK c φ v ψ L = true) : CochainSound c φ v ψ L := by
  simp only [cochainOK, lall_eq, List.all_eq_true, isz_iff, sub_eq_zero] at h
  exact h

theorem Block.sound_of_ok {B : Block} (h : B.ok c = true) : B.Sound c := by
  cases B with
  | free L a =>
    simp only [Block.ok, Bool.and_eq_true, isz_iff, sub_eq_zero] at h
    exact ⟨chainSound_of_chainOK h.1.1, cochainSound_of_cochainOK h.1.2, h.2⟩
  | pair L v a b =>
    simp only [Block.ok, Bool.and_eq_true, Bool.not_eq_true', isz_iff, sub_eq_zero] at h
    refine ⟨fun hv ↦ ?_, chainSound_of_chainOK h.1.1.1.1.2, chainSound_of_chainOK h.1.1.1.2,
      cochainSound_of_cochainOK h.1.1.2, cochainSound_of_cochainOK h.1.2, h.2⟩
    have := h.1.1.1.1.1
    rw [hv] at this
    exact absurd this (by decide)

/-- `Cert.ok` establishes soundness. -/
theorem Cert.sound_of_ok {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) : C.Sound c T := by
  simp only [Cert.ok, topOK, lall_eq, Bool.and_eq_true, List.all_eq_true, llen_eq,
    Nat.blt_eq, List.mem_range] at h
  refine ⟨h.1.1, fun L hL t ht ↦ ?_, fun B hB ↦ Block.sound_of_ok (h.2 B hB)⟩
  have := h.1.2 L hL
  simp only [identityOK, lall_eq, List.all_eq_true] at this
  have hrow := this t ht
  rw [rowOK, Bool.and_eq_true] at hrow
  exact ⟨hrow.1, zeroSum_of_isZero hrow.2⟩

theorem vecM_eq_single {L m : ℕ} (hch : IsChain (· ≤ ·) (c.maskSet m : Set c.Space))
    (hcard : (c.maskSet m).card = L) :
    vecM R c L m = Finsupp.single ⟨c.maskSet m, hch, hcard⟩ 1 :=
  vec_eq_single R (⟨c.maskSet m, hch, hcard⟩ : Chain c.Space L)

/-- The facts about a good tuple used below. -/
structure Tup (c : Code) (L : ℕ) (t : List ℕ) : Prop where
  good : Good c t
  lt : ∀ x ∈ t, x < c.n
  length : t.length = L

theorem Tup.erase {L : ℕ} {t : List ℕ} (ht : Tup c (L + 1) t) {x : ℕ} (hx : x ∈ t) :
    Tup c L (t.erase x) :=
  ⟨ht.good.erase x, fun y hy ↦ ht.lt y (List.mem_of_mem_erase hy), by
    rw [List.length_erase_of_mem hx, ht.length]; rfl⟩

theorem Tup.of_validSum {p : ℕ} {s : List (List ℕ × ℤ)} (h : validSum c p s = true) :
    ∀ q ∈ s, Tup c p q.1 := by
  intro q hq
  simp only [validSum, lall_eq, List.all_eq_true, Bool.and_eq_true, llen_eq] at h
  obtain ⟨h₁, h₂⟩ := h q hq
  exact ⟨(good_of_validT h₁).1, (good_of_validT h₁).2, Nat.eq_of_beq_eq_true h₂⟩

/-- The boundary of the chain of a good tuple is the formal sum of its faces. -/
theorem boundary_vecM {L : ℕ} {t : List ℕ} (ht : Tup c (L + 1) t) :
    boundary R c.Space L (vecM R c (L + 1) (tmask t)) = fsum (vecM R c L) (faces t) := by
  have hgt : t.Pairwise (· > ·) := ht.good.imp (·.1)
  have hcard : (c.maskSet (tmask t)).card = L + 1 := by
    rw [card_maskSet ht.good.nodup ht.lt, ht.length]
  rw [vecM, boundary_vec R ht.good.isChain hcard, fsum, sum_faces _ t hgt]
  refine Finset.sum_bij (fun x _ ↦ x.val) (fun x hx ↦ by simpa using hx)
    (fun _ _ _ _ h ↦ val_injective h)
    (fun y hy ↦ ⟨⟨y, ht.lt y (by simpa using hy)⟩, by simpa using hy, rfl⟩) fun x hx ↦ ?_
  have hx' : x.val ∈ t := mem_maskSet_tmask.mp hx
  have herase : (c.maskSet (tmask t)).erase x = c.maskSet (tmask (t.erase x.val)) := by
    ext y
    rw [Finset.mem_erase, mem_maskSet_tmask, mem_maskSet_tmask,
      ht.good.nodup.mem_erase_iff]
    exact and_congr_left' ⟨fun h he ↦ h (val_injective he), fun h he ↦ h (he ▸ rfl)⟩
  have hcount : ∀ {_ : DecidablePred (· < x)},
      ((c.maskSet (tmask t)).filter (· < x)).card = (t.filter (· < x.val)).length := by
    intro _
    rw [← Finset.card_image_of_injective _ val_injective,
      ← List.toFinset_card_of_nodup (ht.good.nodup.filter _)]
    congr 1
    ext j
    simp only [Finset.mem_image, Finset.mem_filter, mem_maskSet_tmask, List.mem_toFinset,
      List.mem_filter, decide_eq_true_eq]
    constructor
    · rintro ⟨y, ⟨hy, hyx⟩, rfl⟩
      exact ⟨hy, (ht.good.lt_iff hx' hy).mp hyx⟩
    · rintro ⟨hj, hjx⟩
      exact ⟨⟨j, ht.lt j hj⟩, ⟨hj, (ht.good.lt_iff hx' hj).mpr hjx⟩, rfl⟩
  rw [sign, hcount, ← Int.cast_smul_eq_zsmul R]
  push_cast
  congr 1
  rw [vecM]
  congr 1
  convert herase

theorem den_bdTerms {L : ℕ} {s : List (List ℕ × ℤ)} (hs : validSum c (L + 1) s) :
    den R c L (bdTerms s) = boundary R c.Space L (den R c (L + 1) (masks s)) := by
  replace hs := Tup.of_validSum hs
  induction s with
  | nil => simp [den, bdTerms, masks, lbind, lmap]
  | cons p s ih =>
    have ih := ih fun q hq ↦ hs q (List.mem_cons_of_mem _ hq)
    simp only [den, bdTerms, masks, lbind_eq, lmap_eq] at ih ⊢
    rw [List.flatMap_cons, fsum_append, ih, List.map_cons, fsum_cons, map_add, map_zsmul,
      boundary_vecM (hs p (by simp)),
      show (faces p.1).map (fun q ↦ (q.1, p.2 * q.2)) = scale p.2 (faces p.1) by simp [scale],
      fsum_scale]

theorem tmask_lt_of_Tup {L : ℕ} {t : List ℕ} (ht : Tup c L t) :
    ∀ j, (tmask t).testBit j = true → j < c.n := testBit_tmask_lt ht.lt

/-! ### The maps of a certificate -/

variable (R)

/-- The homotopy of a certificate. -/
noncomputable def hMap (C : Cert) (L : ℕ) :
    ChainSpace R c.Space L →ₗ[R] ChainSpace R c.Space (L + 1) :=
  Finsupp.linearCombination R fun σ ↦ den R c (L + 1) (masks (C.H L (cm σ.carrier)))

/-- The cochain of a function of masks. -/
noncomputable def cochain (φ : ℕ → ℤ) (L : ℕ) : ChainSpace R c.Space L →ₗ[R] R :=
  Finsupp.linearCombination R fun σ ↦ (φ (cm σ.carrier) : R)

/-- The chain of a formal sum of tuples. -/
noncomputable def cycle (L : ℕ) (z : List (List ℕ × ℤ)) : ChainSpace R c.Space L :=
  den R c L (masks z)

/-- The term `φ_a(σ) z_a` of a cell. -/
noncomputable def cellTerm (L : ℕ) (a : Cell) :
    ChainSpace R c.Space L →ₗ[R] ChainSpace R c.Space L :=
  (cochain R a.φ L).smulRight (cycle R L a.z)

variable {R}

theorem hMap_vecM (C : Cert) {L : ℕ} {t : List ℕ} (ht : Tup c L t) :
    hMap R C L (vecM R c L (tmask t)) = den R c (L + 1) (masks (C.H L (tmask t))) := by
  have hcard : (c.maskSet (tmask t)).card = L := by
    rw [card_maskSet ht.good.nodup ht.lt, ht.length]
  rw [vecM_eq_single ht.good.isChain hcard, hMap, Finsupp.linearCombination_single, one_smul,
    cm_maskSet (tmask_lt_of_Tup ht)]

theorem cochain_vecM (φ : ℕ → ℤ) {L : ℕ} {t : List ℕ} (ht : Tup c L t) :
    cochain R φ L (vecM R c L (tmask t)) = φ (tmask t) := by
  have hcard : (c.maskSet (tmask t)).card = L := by
    rw [card_maskSet ht.good.nodup ht.lt, ht.length]
  rw [vecM_eq_single ht.good.isChain hcard, cochain, Finsupp.linearCombination_single,
    one_smul, cm_maskSet (tmask_lt_of_Tup ht)]

theorem vecM_tuple {L : ℕ} (σ : Chain c.Space L) {t : List ℕ} (_ht : Tup c L t)
    (hσ : c.maskSet (tmask t) = σ.carrier) : vecM R c L (tmask t) = Finsupp.single σ 1 := by
  rw [vecM, hσ, vec_eq_single]

/-- A function of masks summed over the faces of a good tuple only sees chains. -/
theorem fsum_faces_congr {M : Type*} [AddCommGroup M] {G G' : ℕ → M} {L : ℕ} {t : List ℕ}
    (ht : Tup c (L + 1) t) (h : ∀ x ∈ t, G (tmask (t.erase x)) = G' (tmask (t.erase x))) :
    fsum G (faces t) = fsum G' (faces t) :=
  fsum_congr G fun q hq ↦ by
    obtain ⟨x, hx, hq⟩ := exists_of_mem_faces ht.good.nodup hq
    rw [hq, h x hx]

theorem hMap_boundary_vecM (C : Cert) {k : ℕ} {t : List ℕ} (ht : Tup c (k + 1) t) :
    hMap R C k (boundary R c.Space k (vecM R c (k + 1) (tmask t))) =
      fsum (fun m ↦ den R c (k + 1) (masks (C.H k m))) (faces t) := by
  rw [boundary_vecM ht, map_fsum_linear]
  exact fsum_faces_congr ht fun x hx ↦ hMap_vecM C (ht.erase hx)

theorem cochain_boundary_vecM (φ : ℕ → ℤ) {k : ℕ} {t : List ℕ} (ht : Tup c (k + 1) t) :
    cochain R φ k (boundary R c.Space k (vecM R c (k + 1) (tmask t))) =
      (pairing φ (faces t) : R) := by
  rw [boundary_vecM ht, map_fsum_linear]
  rw [fsum_faces_congr (G' := fun m ↦ (φ m : R)) ht fun x hx ↦ cochain_vecM φ (ht.erase hx)]
  induction faces t with
  | nil => simp [pairing]
  | cons p s ih =>
    simp only [fsum_cons, ih]
    simp [pairing]

theorem cochain_cycle (φ : ℕ → ℤ) {L : ℕ} {z : List (List ℕ × ℤ)} (hz : validSum c L z) :
    cochain R φ L (cycle (c := c) R L z) = (pairing φ (masks z) : R) := by
  replace hz := Tup.of_validSum hz
  rw [cycle, den, map_fsum_linear, masks, lmap_eq]
  induction z with
  | nil => simp [pairing]
  | cons p z ih =>
    simp only [List.map_cons, fsum_cons]
    rw [cochain_vecM φ (hz p (by simp)), ih fun q hq ↦ hz q (List.mem_cons_of_mem _ hq)]
    simp [pairing]

/-! ### The identity -/

/-- The identity checked at one tuple, as an identity of chains. -/
theorem row_identity (C : Cert) {L : ℕ} (cls : List Cell) {t : List ℕ}
    (hrow : RowSound c C.H cls L t) :
    vecM R c L (tmask t) = den R c L (bdTerms (C.H L (tmask t))) +
      fsum (fun m ↦ den R c L (masks (C.H (L - 1) m))) (faces t) +
      (cls.map fun a ↦ a.φ (tmask t) • cycle R L a.z).sum := by
  have h := hrow.2 _ (vecM R c L)
  rw [fsum_rowTerms] at h
  simp only [den, cycle]
  rw [← sub_eq_zero, ← h]
  abel

theorem exists_levelTuple {L : ℕ} (σ : Chain c.Space L) :
    ∃ t, Tup c L t ∧ t ∈ levelTuples c L ∧ c.maskSet (tmask t) = σ.carrier := by
  obtain ⟨t, hg, hlt, hlen, hσ⟩ := exists_tuple σ
  exact ⟨t, ⟨hg, hlt, hlen⟩, mem_levelTuples.mpr ⟨mem_allTuples hg hlt, hlen⟩, hσ⟩

theorem cellTerm_single (L : ℕ) (a : Cell) {t : List ℕ} (ht : Tup c L t) (σ : Chain c.Space L)
    (hσ : c.maskSet (tmask t) = σ.carrier) :
    cellTerm R L a (Finsupp.single σ 1) = a.φ (tmask t) • cycle R L a.z := by
  rw [← vecM_tuple σ ht hσ, cellTerm, LinearMap.smulRight_apply, cochain_vecM a.φ ht,
    Int.cast_smul_eq_zsmul]

theorem list_sum_apply {L L' : ℕ} (l : List (ChainSpace R c.Space L →ₗ[R] ChainSpace R c.Space L'))
    (x : ChainSpace R c.Space L) : l.sum x = (l.map fun f ↦ f x).sum := by
  induction l with
  | nil => simp
  | cons f l ih => simp [ih]

theorem cells_single (C : Cert) {L : ℕ} {t : List ℕ} (ht : Tup c L t) (σ : Chain c.Space L)
    (hσ : c.maskSet (tmask t) = σ.carrier) :
    ((cls C L).map (cellTerm R L)).sum (Finsupp.single σ 1) =
      ((cls C L).map fun a ↦ a.φ (tmask t) • cycle R L a.z).sum := by
  rw [list_sum_apply, List.map_map]
  exact congrArg List.sum (List.map_congr_left fun a _ ↦ cellTerm_single L a ht σ hσ)

/-- **The identity at levels `k + 1`**: `id = ∂ h + h ∂ + Σ_a φ_a(·) z_a`. -/
theorem identity_succ (C : Cert) {k : ℕ}
    (h : ∀ t ∈ levelTuples c (k + 1), RowSound c C.H (cls C (k + 1)) (k + 1) t) :
    boundary R c.Space (k + 1) ∘ₗ hMap R C (k + 1) + hMap R C k ∘ₗ boundary R c.Space k +
      ((cls C (k + 1)).map (cellTerm R (k + 1))).sum = LinearMap.id := by
  refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
  obtain ⟨t, ht, htl, hσ⟩ := exists_levelTuple σ
  have hrow := h t htl
  have hid := row_identity (R := R) C (cls C (k + 1)) hrow
  rw [Nat.add_sub_cancel] at hid
  simp only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
    Finsupp.lsingle_apply, LinearMap.id_coe, id_eq]
  rw [cells_single C ht σ hσ, ← vecM_tuple σ ht hσ, hMap_vecM C ht, hMap_boundary_vecM C ht,
    ← den_bdTerms hrow.1]
  exact hid.symm

/-- **The identity at level `0`**: `id = ∂ h + Σ_a φ_a(·) z_a`. -/
theorem identity_zero (C : Cert) (h : ∀ t ∈ levelTuples c 0, RowSound c C.H (cls C 0) 0 t) :
    boundary R c.Space 0 ∘ₗ hMap R C 0 + ((cls C 0).map (cellTerm R 0)).sum = LinearMap.id := by
  refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
  obtain ⟨t, ht, htl, hσ⟩ := exists_levelTuple σ
  have hrow := h t htl
  have hid := row_identity (R := R) C (cls C 0) hrow
  have ht0 : t = [] := List.eq_nil_of_length_eq_zero ht.length
  rw [ht0, faces_nil, fsum_nil, add_zero, ← ht0] at hid
  simp only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
    Finsupp.lsingle_apply, LinearMap.id_coe, id_eq]
  rw [cells_single C ht σ hσ, ← vecM_tuple σ ht hσ, hMap_vecM C ht, ← den_bdTerms hrow.1]
  exact hid.symm

/-! ### The relations of the blocks -/

theorem cochain_comp_boundary {φ ψ : ℕ → ℤ} {v : ℤ} {M : ℕ} (h : CochainSound c φ v ψ M) :
    cochain R φ M ∘ₗ boundary R c.Space M = (v : R) • cochain R ψ (M + 1) := by
  refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
  obtain ⟨t, ht, htl, hσ⟩ := exists_levelTuple σ
  simp only [LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
    LinearMap.smul_apply]
  rw [← vecM_tuple σ ht hσ, cochain_boundary_vecM φ ht, cochain_vecM ψ ht, h t htl]
  push_cast
  rfl

theorem boundary_cycle {z w : List (List ℕ × ℤ)} {v : ℤ} {L : ℕ}
    (h : ChainSound c z v w (L + 1)) :
    boundary R c.Space L (cycle R (L + 1) z) = (v : R) • cycle R L w := by
  have h0 := h.2 _ (vecM R c L)
  rw [lapp_eq, fsum_append, fsum_scale] at h0
  change den R c L (bdTerms z) + _ = 0 at h0
  rw [den_bdTerms h.1, neg_smul, add_neg_eq_zero] at h0
  rw [cycle, h0, cycle, den, Int.cast_smul_eq_zsmul]

end Linear

end TopologyByExample.FinitePoset.HomologyCert
