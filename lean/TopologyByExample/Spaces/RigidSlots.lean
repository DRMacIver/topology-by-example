/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesCore
public import Mathlib.Analysis.Real.Cardinality

/-!
# Sums of rigid slots

Fix a multiplicity function `m : ℕ → ℕ`. The *slot sum* `RigidSlots.Space m` is the topological
disjoint sum of `m n` copies of the rigid dendrite `RigidSubtree (2 * n)` for every `n`. The
dendrites `RigidSubtree k` are compact, connected, rigid and pairwise non-homeomorphic, so every
autohomeomorphism of the slot sum permutes the copies of each type and is the identity on
coordinates. Hence `Homeo(Space m) ≅ ∏ₙ Sym(m n)` (`RigidSlots.eq_slotHomeo`).

From this classification:

* rigid iff every `m n ≤ 1`; finite group if `m n ≤ 1` eventually; uncountable group if
  `2 ≤ m n` infinitely often; abelian iff every `m n ≤ 2`; torsion iff `m` is bounded;
  homeomorphism fixed-point property iff some `m n = 1`;
* the homeomorphism group is a topological group in the compact-open topology for every `m`;
* when there is at least one slot, the slot sum has infinitely many orbits, no open orbit, and it
  is neither homogeneous, bihomogeneous, strongly 2-homogeneous, uniquely homogeneous, strongly
  locally homogeneous, countable dense homogeneous nor a topological group; it is not discrete
  and not finite;
* it is metrizable and separable; compact iff there are finitely many slots; not connected when
  there are two slots.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Equiv Equiv.Perm

namespace TopologyByExample

/-- The zero-shifted rigid dendrite subtrees are completely metrizable. -/
instance RigidSubtree.isCompletelyMetrizableSpace (n : ℕ) :
    IsCompletelyMetrizableSpace (RigidSubtree n) := by
  have hc : IsClosed {z : ℕ → unitInterval | RigidAttachmentsConstruction.IsSubtreePoint n z} := by
    have := (isCompact_range
      (continuous_subtypeVal (p := RigidAttachmentsConstruction.IsSubtreePoint n))).isClosed
    simpa only [Subtype.range_coe_subtype] using this
  exact hc.isCompletelyMetrizableSpace

/-- The stem points `stemPt n t` are pairwise distinct. -/
theorem RigidSubtree.stemPt_injective (n : ℕ) :
    Injective fun t : Icc (0 : ℝ) 1 ↦ RigidSubtree.stemPt n t t.property.1 t.property.2 := by
  intro a b hab
  have h := congrArg (RigidSubtree.stemRatio n) hab
  simp only [RigidSubtree.stemRatio_stemPt] at h
  exact Subtype.ext h

/-- The zero-shifted rigid dendrite subtrees are uncountable. -/
instance RigidSubtree.uncountable (n : ℕ) : Uncountable (RigidSubtree n) := by
  have : Uncountable (Icc (0 : ℝ) 1) := by
    refine ⟨fun h ↦ ?_⟩
    have := Set.countable_coe_iff.1 h
    rw [Cardinal.Real.Icc_countable_iff] at this
    norm_num at this
  exact (RigidSubtree.stemPt_injective n).uncountable

/-- A singleton is never open in a zero-shifted rigid dendrite subtree. -/
theorem RigidSubtree.not_isOpen_singleton (n : ℕ) (z : RigidSubtree n) :
    ¬IsOpen ({z} : Set (RigidSubtree n)) := fun ho ↦ by
  obtain ⟨y, hy⟩ := exists_ne z
  have huniv := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty z)
  have : y ∈ ({z} : Set (RigidSubtree n)) := by rw [huniv]; trivial
  exact hy this

/-- A homeomorphism between zero-shifted rigid dendrite subtrees preserves the underlying point. -/
theorem RigidSubtree.val_homeomorph {a b : ℕ} (e : RigidSubtree a ≃ₜ RigidSubtree b)
    (z : RigidSubtree a) : (e z).val = z.val := by
  obtain rfl := RigidSubtree.homeomorph_eq e
  rw [(RigidSubtree.rigidSpace a).out e]
  rfl

namespace RigidSlots

open RigidSubtree

/-- The slots of multiplicity `m`: `m n` slots of type `n` for every `n`. -/
abbrev Slot (m : ℕ → ℕ) : Type := Σ n, Fin (m n)

/-- The slot sum of multiplicity `m`: the disjoint sum over the slots `(n, k)` of the rigid
dendrite `RigidSubtree (2 * n)`. -/
abbrev Space (m : ℕ → ℕ) : Type := Σ s : Slot m, RigidSubtree (2 * s.1)

variable {m : ℕ → ℕ}

/-- The inclusion of the slot `s` into the slot sum. -/
abbrev mk (s : Slot m) : RigidSubtree (2 * s.1) → Space m :=
  @Sigma.mk (Slot m) (fun s ↦ RigidSubtree (2 * s.1)) s

theorem continuous_mk (s : Slot m) : Continuous (mk s) :=
  continuous_sigmaMk (σ := fun s : Slot m ↦ RigidSubtree (2 * s.1))

/-- The point of the dendrite underlying a point of the slot sum. -/
def val (p : Space m) : ℕ → unitInterval := p.2.val

theorem ext_of_fst {p q : Space m} (h1 : p.1 = q.1) (h2 : val p = val q) : p = q := by
  obtain ⟨a, z⟩ := p
  obtain ⟨b, w⟩ := q
  dsimp only at h1
  subst h1
  exact congrArg (Sigma.mk a) (Subtype.ext h2)

theorem ext_coord {p q : Space m} (h1 : p.1.1 = q.1.1) (h2 : (p.1.2 : ℕ) = q.1.2)
    (h3 : val p = val q) : p = q := by
  obtain ⟨⟨n, k⟩, z⟩ := p
  obtain ⟨⟨n', k'⟩, z'⟩ := q
  dsimp only at h1 h2
  subst h1
  obtain rfl : k = k' := Fin.ext h2
  exact ext_of_fst rfl h3

theorem mem_range_mk_iff {s : Slot m} {y : Space m} :
    y ∈ range (mk s) ↔ y.1 = s := by
  constructor
  · rintro ⟨z, rfl⟩
    rfl
  · obtain ⟨a, b⟩ := y
    rintro rfl
    exact ⟨b, rfl⟩

theorem isOpen_range_mk (s : Slot m) : IsOpen (range (mk s)) :=
  (isClopen_range_sigmaMk (X := fun s : Slot m ↦ RigidSubtree (2 * s.1))).isOpen

/-- An autohomeomorphism maps each slot into a single slot. -/
theorem fst_apply_eq (h : Space m ≃ₜ Space m) (s : Slot m) (z w : RigidSubtree (2 * s.1)) :
    (h ⟨s, z⟩).1 = (h ⟨s, w⟩).1 := by
  have : Nonempty (Slot m) := ⟨s⟩
  have hc : IsPreconnected (h '' range (mk s)) :=
    (isPreconnected_range (continuous_mk s)).image _ h.continuous.continuousOn
  obtain ⟨i, t, -, ht⟩ := Sigma.isPreconnected_iff.1 hc
  have hz : h ⟨s, z⟩ ∈ Sigma.mk i '' t := ht ▸ mem_image_of_mem _ (mem_range_self z)
  have hw : h ⟨s, w⟩ ∈ Sigma.mk i '' t := ht ▸ mem_image_of_mem _ (mem_range_self w)
  obtain ⟨a, -, ha⟩ := hz
  obtain ⟨b, -, hb⟩ := hw
  rw [← ha, ← hb]

theorem fst_apply_eq_of_fst (h : Space m ≃ₜ Space m) (p : Space m) {r : Slot m} (hp : p.1 = r) :
    (h p).1 = (h ⟨r, root _⟩).1 := by
  obtain ⟨a, z⟩ := p
  dsimp only at hp
  subst hp
  exact fst_apply_eq h a z (root _)

/-- An autohomeomorphism restricts to a homeomorphism from each slot onto a slot. -/
theorem exists_homeomorph (h : Space m ≃ₜ Space m) (s : Slot m) :
    ∃ e : RigidSubtree (2 * s.1) ≃ₜ RigidSubtree (2 * (h ⟨s, root _⟩).1.1),
      ∀ z, h ⟨s, z⟩ = ⟨(h ⟨s, root _⟩).1, e z⟩ := by
  let g : RigidSubtree (2 * s.1) → Space m := fun z ↦ h ⟨s, z⟩
  have hg : IsEmbedding g := h.isEmbedding.comp IsEmbedding.sigmaMk
  have hr : range g = range (mk (h ⟨s, root _⟩).1) := by
    ext y
    rw [mem_range_mk_iff]
    constructor
    · rintro ⟨z, rfl⟩
      exact fst_apply_eq h s z (root _)
    · intro hy
      have hx : (h.symm y).1 = s := by
        rw [fst_apply_eq_of_fst h.symm y hy, ← fst_apply_eq_of_fst h.symm (h ⟨s, root _⟩) rfl,
          Homeomorph.symm_apply_apply]
      obtain ⟨z, hz⟩ := mem_range_mk_iff.2 hx
      refine ⟨z, ?_⟩
      change h (mk s z) = y
      rw [hz, Homeomorph.apply_symm_apply]
  let e := (hg.toHomeomorph.trans (Homeomorph.setCongr hr)).trans
    (IsEmbedding.sigmaMk (σ := fun s : Slot m ↦ RigidSubtree (2 * s.1))
      (i := (h ⟨s, root _⟩).1)).toHomeomorph.symm
  refine ⟨e, fun z ↦ ?_⟩
  have key := congrArg Subtype.val
    ((IsEmbedding.sigmaMk (σ := fun s : Slot m ↦ RigidSubtree (2 * s.1))
      (i := (h ⟨s, root _⟩).1)).toHomeomorph.apply_symm_apply
      (Homeomorph.setCongr hr (hg.toHomeomorph z)))
  exact key.symm

/-- Autohomeomorphisms preserve slot types. -/
theorem fst_fst_apply (h : Space m ≃ₜ Space m) (p : Space m) : (h p).1.1 = p.1.1 := by
  obtain ⟨s, z⟩ := p
  obtain ⟨e, he⟩ := exists_homeomorph h s
  have := homeomorph_eq e
  rw [he z]
  dsimp only
  omega

/-- Autohomeomorphisms preserve the underlying dendrite point. -/
theorem val_apply (h : Space m ≃ₜ Space m) (p : Space m) : val (h p) = val p := by
  obtain ⟨s, z⟩ := p
  obtain ⟨e, he⟩ := exists_homeomorph h s
  rw [he z]
  exact val_homeomorph e z

/-- Two autohomeomorphisms that send the root of a slot into the same slot agree on that slot. -/
theorem apply_eq_of_fst_eq (g g' : Space m ≃ₜ Space m) {s : Slot m}
    (hs : (g ⟨s, root _⟩).1 = (g' ⟨s, root _⟩).1) (z : RigidSubtree (2 * s.1)) :
    g ⟨s, z⟩ = g' ⟨s, z⟩ :=
  ext_of_fst ((fst_apply_eq g s z (root _)).trans (hs.trans (fst_apply_eq g' s (root _) z)))
    (by rw [val_apply, val_apply])

/-- The autohomeomorphism of the slot sum permuting the slots of type `n` by `π n`. -/
def slotHomeo (π : ∀ n, Perm (Fin (m n))) : Space m ≃ₜ Space m where
  toFun p := ⟨⟨p.1.1, π p.1.1 p.1.2⟩, p.2⟩
  invFun p := ⟨⟨p.1.1, (π p.1.1).symm p.1.2⟩, p.2⟩
  left_inv p := by
    obtain ⟨⟨n, k⟩, z⟩ := p
    simp
  right_inv p := by
    obtain ⟨⟨n, k⟩, z⟩ := p
    simp
  continuous_toFun := continuous_sigma fun s ↦ continuous_mk ⟨s.1, π s.1 s.2⟩
  continuous_invFun := continuous_sigma fun s ↦ continuous_mk ⟨s.1, (π s.1).symm s.2⟩

@[simp]
theorem slotHomeo_apply (π : ∀ n, Perm (Fin (m n))) (n : ℕ) (k : Fin (m n))
    (z : RigidSubtree (2 * n)) :
    slotHomeo π ⟨⟨n, k⟩, z⟩ = (⟨⟨n, π n k⟩, z⟩ : Space m) :=
  rfl

theorem slotHomeo_trans (π π' : ∀ n, Perm (Fin (m n))) :
    (slotHomeo π).trans (slotHomeo π') = slotHomeo fun n ↦ (π n).trans (π' n) :=
  Homeomorph.ext fun _ ↦ rfl

theorem slotHomeo_injective : Injective (slotHomeo (m := m)) := by
  intro π π' H
  funext n
  ext k
  have := congrArg (fun h : Space m ≃ₜ Space m ↦ ((h ⟨⟨n, k⟩, root _⟩).1.2 : ℕ)) H
  exact this

theorem iterate_slotHomeo (π : ∀ n, Perm (Fin (m n))) (j : ℕ) :
    (⇑(slotHomeo π))^[j] = slotHomeo fun n ↦ π n ^ j := by
  funext p
  induction j with
  | zero =>
    obtain ⟨⟨n, k⟩, z⟩ := p
    rfl
  | succ j ih =>
    rw [Function.iterate_succ_apply', ih]
    obtain ⟨⟨n, k⟩, z⟩ := p
    simp [pow_succ', Perm.mul_apply]

theorem val_lt_of_fst_eq {n : ℕ} : ∀ p : Slot m, p.1 = n → (p.2 : ℕ) < m n := by
  rintro ⟨a, b⟩ rfl
  exact b.isLt

/-- The slot index of the image of the root of slot `(n, k)`. -/
def idx (h : Space m ≃ₜ Space m) (n : ℕ) (k : Fin (m n)) : Fin (m n) :=
  ⟨(h ⟨⟨n, k⟩, root _⟩).1.2, by
    exact val_lt_of_fst_eq _ (fst_fst_apply h _)⟩

theorem apply_root (h : Space m ≃ₜ Space m) (n : ℕ) (k : Fin (m n)) :
    h ⟨⟨n, k⟩, root _⟩ = (⟨⟨n, idx h n k⟩, root _⟩ : Space m) :=
  ext_coord (fst_fst_apply h _) rfl (val_apply h _)

theorem idx_symm_idx (h : Space m ≃ₜ Space m) (n : ℕ) (k : Fin (m n)) :
    idx h.symm n (idx h n k) = k := by
  apply Fin.ext
  change ((h.symm ⟨⟨n, idx h n k⟩, root _⟩).1.2 : ℕ) = k
  rw [← apply_root, Homeomorph.symm_apply_apply]

/-- The permutations of the slots of each type induced by an autohomeomorphism. -/
def perm (h : Space m ≃ₜ Space m) (n : ℕ) : Perm (Fin (m n)) where
  toFun := idx h n
  invFun := idx h.symm n
  left_inv := idx_symm_idx h n
  right_inv k := by simpa using idx_symm_idx h.symm n k

/-- Every autohomeomorphism of the slot sum is a slot permutation. -/
theorem eq_slotHomeo (h : Space m ≃ₜ Space m) : h = slotHomeo (perm h) := by
  refine Homeomorph.ext fun p ↦ ?_
  obtain ⟨⟨n, k⟩, z⟩ := p
  refine ext_coord (fst_fst_apply h _) ?_ (val_apply h _)
  change ((h ⟨⟨n, k⟩, z⟩).1.2 : ℕ) = (h ⟨⟨n, k⟩, root _⟩).1.2
  rw [fst_apply_eq h ⟨n, k⟩ z (root _)]

/-! ### The homeomorphism group -/

theorem fin_ext_of_le_one {k : ℕ} (hk : k ≤ 1) (a b : Fin k) : a = b :=
  Fin.ext (by omega)

/-- The slot sum is rigid when every multiplicity is at most one. -/
theorem rigidSpace (hm : ∀ n, m n ≤ 1) : RigidSpace (Space m) := by
  refine ⟨fun h ↦ ?_⟩
  rw [eq_slotHomeo h]
  refine Homeomorph.ext fun p ↦ ?_
  obtain ⟨⟨n, k⟩, z⟩ := p
  rw [slotHomeo_apply, fin_ext_of_le_one (hm n) (perm h n k) k]
  rfl

/-- The transposition of the first two slots of a type of multiplicity at least two. -/
def swap01 {k : ℕ} (hk : 2 ≤ k) : Perm (Fin k) :=
  swap ⟨0, by omega⟩ ⟨1, by omega⟩

/-- The slot sum is not rigid when some multiplicity is at least two. -/
theorem not_rigidSpace {n : ℕ} (hn : 2 ≤ m n) : ¬RigidSpace (Space m) := fun hr ↦ by
  have h := hr.out (slotHomeo (Pi.mulSingle n (swap01 hn)))
  have := congrArg (fun h : Space m ≃ₜ Space m ↦ ((h ⟨⟨n, ⟨0, by omega⟩⟩, root _⟩).1.2 : ℕ)) h
  simp only [slotHomeo_apply, Pi.mulSingle_eq_same, swap01, swap_apply_left] at this
  exact Nat.one_ne_zero this

/-- The slot sum has a finite homeomorphism group when the multiplicities are eventually at most
one. -/
theorem finiteHomeomorphismGroup (N : ℕ) (hN : ∀ n, N ≤ n → m n ≤ 1) :
    FiniteHomeomorphismGroup (Space m) := by
  refine ⟨Finite.of_injective (fun h (i : Fin N) ↦ perm h i) fun h h' H ↦ ?_⟩
  rw [eq_slotHomeo h, eq_slotHomeo h']
  congr 1
  funext n
  by_cases hn : n < N
  · exact congrFun H ⟨n, hn⟩
  · exact Equiv.ext fun k ↦ fin_ext_of_le_one (hN n (by omega)) _ _

/-- The slot sum has an uncountable homeomorphism group when infinitely many multiplicities are
at least two. -/
theorem not_countableHomeomorphismGroup (hS : {n | 2 ≤ m n}.Infinite) :
    ¬CountableHomeomorphismGroup (Space m) := by
  classical
  rintro ⟨hc⟩
  have := hS.to_subtype
  let e := Infinite.natEmbedding {n | 2 ≤ m n}
  have two_le : ∀ {A : Set ℕ} {n : ℕ}, (∃ j ∈ A, (e j : ℕ) = n) → 2 ≤ m n := by
    rintro A n ⟨j, -, rfl⟩
    exact (e j).property
  let F : Set ℕ → Space m ≃ₜ Space m := fun A ↦
    slotHomeo fun n ↦ if h : ∃ j ∈ A, (e j : ℕ) = n then swap01 (two_le h) else 1
  have hmem : ∀ (A : Set ℕ) (j : ℕ), (∃ j' ∈ A, (e j' : ℕ) = e j) ↔ j ∈ A := fun A j ↦
    ⟨fun ⟨j', hj', h⟩ ↦ e.injective (Subtype.ext h) ▸ hj', fun h ↦ ⟨j, h, rfl⟩⟩
  have hval : ∀ (A : Set ℕ) (j : ℕ),
      ((F A ⟨⟨e j, ⟨0, by have := (e j).property; simp only [mem_ofPred_eq] at this; omega⟩⟩,
        root _⟩).1.2 : ℕ) = if j ∈ A then 1 else 0 := by
    intro A j
    by_cases hj : j ∈ A
    · simp [F, hmem, hj, swap01]
    · simp [F, hmem, hj]
  have hinj : Injective F := by
    intro A B hAB
    ext j
    have := congrArg (fun h : Space m ≃ₜ Space m ↦ ((h ⟨⟨e j, ⟨0, by
      have := (e j).property; simp only [mem_ofPred_eq] at this; omega⟩⟩, root _⟩).1.2 : ℕ)) hAB
    simp only [hval] at this
    by_cases hA : j ∈ A <;> by_cases hB : j ∈ B <;> simp_all
  have : Countable (Set ℕ) := hinj.countable
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat (Set ℕ)
  exact cantor_injective g hg

theorem perm_trans_comm {k : ℕ} (hk : k ≤ 2) (σ τ : Perm (Fin k)) :
    σ.trans τ = τ.trans σ := by
  interval_cases k <;> revert σ τ <;> decide

/-- The slot sum has an abelian homeomorphism group when every multiplicity is at most two. -/
theorem abelianHomeomorphismGroup (hm : ∀ n, m n ≤ 2) : AbelianHomeomorphismGroup (Space m) := by
  refine ⟨fun f g ↦ ?_⟩
  rw [eq_slotHomeo f, eq_slotHomeo g, slotHomeo_trans, slotHomeo_trans]
  congr 1
  funext n
  exact perm_trans_comm (hm n) _ _

/-- The slot sum has a non-abelian homeomorphism group when some multiplicity is at least three. -/
theorem not_abelianHomeomorphismGroup {n : ℕ} (hn : 3 ≤ m n) :
    ¬AbelianHomeomorphismGroup (Space m) := by
  rintro ⟨hab⟩
  let a : Fin (m n) := ⟨0, by omega⟩
  let b : Fin (m n) := ⟨1, by omega⟩
  let c : Fin (m n) := ⟨2, by omega⟩
  have h := hab (slotHomeo (Pi.mulSingle n (swap a b))) (slotHomeo (Pi.mulSingle n (swap b c)))
  have := congrArg (fun h : Space m ≃ₜ Space m ↦ ((h ⟨⟨n, a⟩, root _⟩).1.2 : ℕ)) h
  simp [a, b, c, swap_apply_def] at this

theorem pow_factorial_eq_one {k K : ℕ} (hk : k ≤ K) (σ : Perm (Fin k)) :
    σ ^ K.factorial = 1 := by
  obtain ⟨c, hc⟩ := Nat.factorial_dvd_factorial hk
  have h : σ ^ Fintype.card (Perm (Fin k)) = 1 := pow_card_eq_one
  rw [Fintype.card_perm, Fintype.card_fin] at h
  rw [hc, pow_mul, h, one_pow]

/-- The slot sum has a torsion homeomorphism group when the multiplicities are bounded. -/
theorem torsionHomeomorphismGroup (K : ℕ) (hK : ∀ n, m n ≤ K) :
    TorsionHomeomorphismGroup (Space m) := by
  refine ⟨fun f ↦ ⟨K.factorial, K.factorial_pos, ?_⟩⟩
  rw [eq_slotHomeo f, iterate_slotHomeo]
  funext p
  obtain ⟨⟨n, k⟩, z⟩ := p
  rw [slotHomeo_apply, pow_factorial_eq_one (hK n)]
  rfl

/-- The slot sum has a non-torsion homeomorphism group when the multiplicities are unbounded. -/
theorem not_torsionHomeomorphismGroup (hm : ∀ K, ∃ n, K ≤ m n) :
    ¬TorsionHomeomorphismGroup (Space m) := by
  rintro ⟨ht⟩
  obtain ⟨j, hj, hjid⟩ := ht (slotHomeo fun n ↦ finRotate (m n))
  obtain ⟨n, hn⟩ := hm (j + 2)
  rw [iterate_slotHomeo] at hjid
  have h1 : finRotate (m n) ^ j = 1 := by
    ext k
    have := congrArg (fun p : Space m ↦ (p.1.2 : ℕ)) (congrFun hjid ⟨⟨n, k⟩, root _⟩)
    simpa using this
  have h2 := orderOf_dvd_of_pow_eq_one h1
  rw [(isCycle_finRotate_of_le (by omega)).orderOf, support_finRotate_of_le (by omega),
    Finset.card_univ, Fintype.card_fin] at h2
  exact absurd (Nat.le_of_dvd hj h2) (by omega)

/-- The slot sum has the homeomorphism fixed-point property when some multiplicity is one. -/
theorem homeomorphismFixedPointProperty {n : ℕ} (hn : m n = 1) :
    HomeomorphismFixedPointProperty (Space m) := by
  let p : Space m := ⟨⟨n, ⟨0, by omega⟩⟩, root _⟩
  refine ⟨fun f ↦ ⟨p, ?_⟩⟩
  refine ext_coord (fst_fst_apply f p) ?_ (val_apply f p)
  have h1 : ((f p).1.2 : ℕ) < m n := val_lt_of_fst_eq _ (fst_fst_apply f p)
  have h2 : (p.1.2 : ℕ) = 0 := rfl
  rw [h2]
  omega

/-- The slot sum lacks the homeomorphism fixed-point property when no multiplicity is one. -/
theorem not_homeomorphismFixedPointProperty (hm : ∀ n, m n ≠ 1) :
    ¬HomeomorphismFixedPointProperty (Space m) := by
  rintro ⟨h⟩
  obtain ⟨⟨⟨n, k⟩, z⟩, hp⟩ := h (slotHomeo fun n ↦ finRotate (m n))
  have h2 : 2 ≤ m n := by have := k.isLt; have := hm n; omega
  have hk : finRotate (m n) k = k := Fin.ext (congrArg (fun p : Space m ↦ (p.1.2 : ℕ)) hp)
  have hmem : k ∈ (finRotate (m n)).support := by
    rw [support_finRotate_of_le h2]
    exact Finset.mem_univ _
  exact (mem_support.1 hmem) hk

/-! ### The compact-open topology -/

section CompactOpen

attribute [local instance] compactOpenHomeoTopology

theorem isOpen_setOf_fst_apply (s r : Slot m) :
    IsOpen {g : Space m ≃ₜ Space m | (g ⟨s, root _⟩).1 = r} := by
  have h1 : Continuous (Homeomorph.toContinuousMap :
      (Space m ≃ₜ Space m) → C(Space m, Space m)) := continuous_induced_dom
  have hc : Continuous fun g : Space m ≃ₜ Space m ↦ g ⟨s, root _⟩ :=
    (continuous_eval_const (F := C(Space m, Space m)) (⟨s, root _⟩ : Space m)).comp h1
  have : {g : Space m ≃ₜ Space m | (g ⟨s, root _⟩).1 = r} =
      (fun g : Space m ≃ₜ Space m ↦ g ⟨s, root _⟩) ⁻¹' range (mk r) := by
    ext g
    simp only [mem_ofPred_eq, mem_preimage, mem_range_mk_iff]
  rw [this]
  exact (isOpen_range_mk r).preimage hc

/-- A family of autohomeomorphisms of the slot sum is continuous in the compact-open topology
when the slot of the image of each slot root is locally constant. -/
theorem continuous_of_isLocallyConstant {T : Type*} [TopologicalSpace T]
    (f : T → Space m ≃ₜ Space m)
    (hf : ∀ s : Slot m, IsLocallyConstant fun t ↦ (f t ⟨s, root _⟩).1) : Continuous f := by
  rw [continuous_induced_rng]
  refine ContinuousMap.continuous_compactOpen.2 fun K hK U _ ↦ ?_
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover
    (fun s : Slot m ↦ range (mk s)) isOpen_range_mk
    (fun p _ ↦ mem_iUnion.2 ⟨p.1, mem_range_mk_iff.2 rfl⟩)
  have hEq : {t | MapsTo ((Homeomorph.toContinuousMap ∘ f) t) K U} =
      ⋂ s ∈ F, {t | ∀ z, (⟨s, z⟩ : Space m) ∈ K → f t ⟨s, z⟩ ∈ U} := by
    ext t
    simp only [mem_ofPred_eq, mem_iInter]
    constructor
    · intro h s _ z hz
      exact h hz
    · intro h p hp
      obtain ⟨s, hs, z, rfl⟩ := mem_iUnion₂.1 (hF hp)
      exact h s hs z hp
  rw [hEq]
  refine isOpen_biInter_finset fun s _ ↦ ?_
  let g : T → Slot m := fun t ↦ (f t ⟨s, root _⟩).1
  have : {t | ∀ z, (⟨s, z⟩ : Space m) ∈ K → f t ⟨s, z⟩ ∈ U} =
      g ⁻¹' (g '' {t | ∀ z, (⟨s, z⟩ : Space m) ∈ K → f t ⟨s, z⟩ ∈ U}) := by
    ext t
    constructor
    · intro ht
      exact ⟨t, ht, rfl⟩
    · rintro ⟨t', ht', he⟩ z hz
      rw [← apply_eq_of_fst_eq (f t') (f t) he z]
      exact ht' z hz
  rw [this]
  exact hf s _

/-- The slot sum has a homeomorphism group that is a topological group in the compact-open
topology. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup (Space m) := by
  refine ⟨?_, ?_⟩
  · refine continuous_of_isLocallyConstant _ fun s ↦ ?_
    rw [IsLocallyConstant.iff_exists_open]
    rintro ⟨g, h⟩
    refine ⟨{g' | (g' ⟨s, root _⟩).1 = (g ⟨s, root _⟩).1} ×ˢ
      {h' | (h' ⟨(g ⟨s, root _⟩).1, root _⟩).1 = (h ⟨(g ⟨s, root _⟩).1, root _⟩).1},
      (isOpen_setOf_fst_apply _ _).prod (isOpen_setOf_fst_apply _ _), ⟨rfl, rfl⟩, ?_⟩
    rintro ⟨g', h'⟩ ⟨hg', hh'⟩
    simp only [mem_ofPred_eq] at hg' hh'
    simp only [Homeomorph.trans_apply]
    rw [fst_apply_eq_of_fst h' _ hg', fst_apply_eq_of_fst h _ rfl]
    exact hh'
  · refine continuous_of_isLocallyConstant _ fun s ↦ ?_
    rw [IsLocallyConstant.iff_exists_open]
    intro g
    refine ⟨{g' | (g' ⟨(g.symm ⟨s, root _⟩).1, root _⟩).1 = s}, isOpen_setOf_fst_apply _ _,
      ?_, ?_⟩
    · change (g ⟨(g.symm ⟨s, root _⟩).1, root _⟩).1 = s
      rw [← fst_apply_eq_of_fst g _ rfl, Homeomorph.apply_symm_apply]
    · intro g' hg'
      have : g' ⟨(g.symm ⟨s, root _⟩).1, root _⟩ = ⟨s, root _⟩ :=
        ext_of_fst hg' (by rw [val_apply]; rfl)
      change (g'.symm ⟨s, root _⟩).1 = (g.symm ⟨s, root _⟩).1
      rw [(Homeomorph.symm_apply_eq g').2 this.symm]

end CompactOpen

/-! ### Orbits -/

section Orbits

theorem preimage_orbit (s : Slot m) :
    mk s ⁻¹' {y : Space m | ∃ h : Space m ≃ₜ Space m, h ⟨s, root _⟩ = y} =
      {root (2 * s.1)} := by
  ext z
  simp only [mem_preimage, mem_ofPred_eq, mem_singleton_iff]
  constructor
  · rintro ⟨h, hh⟩
    have := congrArg val hh
    rw [val_apply] at this
    exact Subtype.ext this.symm
  · rintro rfl
    exact ⟨Homeomorph.refl _, rfl⟩

variable [hne : Nonempty (Slot m)]

/-- A slot sum with a slot has no open orbit. -/
theorem not_openOrbitsSpace : ¬OpenOrbitsSpace (Space m) := by
  rintro ⟨ho⟩
  obtain ⟨s⟩ := id hne
  have := (ho ⟨s, root _⟩).preimage (continuous_mk s)
  rw [preimage_orbit] at this
  exact not_isOpen_singleton _ _ this

/-- A slot sum with a slot is not strongly locally homogeneous. -/
theorem not_stronglyLocallyHomogeneousSpace : ¬StronglyLocallyHomogeneousSpace (Space m) := by
  rintro ⟨h⟩
  obtain ⟨s⟩ := id hne
  obtain ⟨U, hU, hx, -, htr⟩ := h ⟨s, root _⟩ univ isOpen_univ trivial
  have hV : IsOpen (mk s ⁻¹' U) :=
    hU.preimage (continuous_mk s)
  have : ∃ z ∈ (mk s ⁻¹' U), z ≠ root _ := by
    by_contra! hall
    have : (mk s ⁻¹' U) = {root _} :=
      Subset.antisymm (fun z hz ↦ hall z hz) (singleton_subset_iff.2 hx)
    exact not_isOpen_singleton _ _ (this ▸ hV)
  obtain ⟨z, hz, hzr⟩ := this
  obtain ⟨g, hg, -⟩ := htr ⟨s, root _⟩ hx ⟨s, z⟩ hz
  have := congrArg val hg
  rw [val_apply] at this
  exact hzr (Subtype.ext this.symm)

/-- A slot sum with a slot has infinitely many orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace (Space m) := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  rintro ⟨S, hS, hcov⟩
  obtain ⟨s⟩ := id hne
  have hsub : (univ : Set (RigidSubtree (2 * s.1))) ⊆ Subtype.val ⁻¹' (val '' S) := by
    intro z _
    obtain ⟨q, hq, h, hh⟩ := hcov ⟨s, z⟩
    exact ⟨q, hq, by rw [← val_apply h q, hh]; rfl⟩
  exact infinite_univ (((hS.image val).preimage Subtype.val_injective.injOn).subset hsub)

theorem not_homogeneousSpace : ¬HomogeneousSpace (Space m) := fun _ ↦
  not_finitelyManyOrbitsSpace (m := m) HomeoGroups.homogeneous_finitelyManyOrbits

theorem not_bihomogeneousSpace : ¬BihomogeneousSpace (Space m) := fun _ ↦
  not_homogeneousSpace (m := m) PolishSpaces.bihomogeneous_homogeneous

theorem not_stronglyTwoHomogeneousSpace : ¬StronglyTwoHomogeneousSpace (Space m) := fun _ ↦
  not_bihomogeneousSpace (m := m) HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

theorem not_uniquelyHomogeneousSpace : ¬UniquelyHomogeneousSpace (Space m) := fun _ ↦
  not_homogeneousSpace (m := m) HomeoGroups.uniquelyHomogeneous_homogeneous

theorem not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure (Space m) :=
  fun _ ↦ not_bihomogeneousSpace (m := m) PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

/-- A slot sum with a slot is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace (Space m) := by
  rintro ⟨hcdh⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (Space m)
  obtain ⟨s⟩ := id hne
  have : ∃ z : RigidSubtree (2 * s.1), z.val ∉ val '' D := by
    by_contra! hall
    exact not_countable_univ (((hDc.image val).preimage Subtype.val_injective).mono
      fun z _ ↦ hall z)
  obtain ⟨z, hz⟩ := this
  obtain ⟨h, hh⟩ := hcdh D (insert ⟨s, z⟩ D) hDc hDd (hDc.insert _)
    (hDd.mono (subset_insert _ _))
  have : (⟨s, z⟩ : Space m) ∈ h '' D := hh ▸ mem_insert _ _
  obtain ⟨d, hd, hde⟩ := this
  exact hz ⟨d, hd, by rw [← val_apply h d, hde]; rfl⟩

/-- A slot sum with a slot is not discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology (Space m) := fun _ ↦ by
  obtain ⟨s⟩ := id hne
  have := (isOpen_discrete {(⟨s, root _⟩ : Space m)}).preimage
    (continuous_mk s)
  have heq : (mk s ⁻¹' {(⟨s, root _⟩ : Space m)}) =
      {root _} := by
    ext z
    simp
  exact not_isOpen_singleton _ _ (heq ▸ this)

/-- A slot sum with a slot is uncountable. -/
instance uncountable : Uncountable (Space m) := by
  obtain ⟨s⟩ := id hne
  exact (sigma_mk_injective (i := s)).uncountable

theorem not_finite : ¬Finite (Space m) := fun _ ↦ not_uncountable (α := Space m) inferInstance

end Orbits

/-! ### Separation, compactness and connectedness -/

/-- The slot sum is separable. -/
theorem separableSpace : SeparableSpace (Space m) := inferInstance

/-- The slot sum is metrizable. -/
theorem metrizableSpace : MetrizableSpace (Space m) := inferInstance

/-- There are finitely many slots when the multiplicities eventually vanish. -/
theorem finite_slot (N : ℕ) (hN : ∀ n, N ≤ n → m n = 0) : Finite (Slot m) := by
  refine Finite.of_injective (fun s : Slot m ↦ (⟨⟨s.1, ?_⟩, s.2⟩ : Σ i : Fin N, Fin (m i))) ?_
  · by_contra h
    have := s.2.isLt
    have := hN s.1 (by omega)
    omega
  · rintro ⟨a, x⟩ ⟨b, y⟩ h
    simp only [Sigma.mk.inj_iff, Fin.mk.injEq] at h
    obtain ⟨rfl, h⟩ := h
    rw [heq_iff_eq] at h
    rw [h]

/-- There are infinitely many slots when every multiplicity is positive. -/
theorem infinite_slot (hm : ∀ n, 1 ≤ m n) : Infinite (Slot m) :=
  Infinite.of_injective (fun n ↦ (⟨n, ⟨0, hm n⟩⟩ : Slot m)) fun _ _ h ↦ congrArg Sigma.fst h

/-- The slot sum is compact when there are finitely many slots. -/
theorem compactSpace [Finite (Slot m)] : CompactSpace (Space m) := inferInstance

/-- The slot sum is not compact when there are infinitely many slots. -/
theorem not_compactSpace [Infinite (Slot m)] : ¬CompactSpace (Space m) := fun _ ↦ by
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover
    (fun s : Slot m ↦ range (mk s)) isOpen_range_mk
    (fun p _ ↦ mem_iUnion.2 ⟨p.1, mem_range_mk_iff.2 rfl⟩)
  have : (univ : Set (Slot m)) ⊆ F := fun s _ ↦ by
    obtain ⟨t, ht, hm⟩ := mem_iUnion₂.1 (hF (mem_univ (⟨s, root _⟩ : Space m)))
    have hm' : s = t := mem_range_mk_iff.1 hm
    exact hm' ▸ ht
  exact infinite_univ (F.finite_toSet.subset this)

/-- The slot sum is not connected when there are two slots. -/
theorem not_preconnectedSpace {s t : Slot m} (hst : s ≠ t) : ¬PreconnectedSpace (Space m) :=
  fun _ ↦ by
  have huniv := (isClopen_range_sigmaMk (X := fun s : Slot m ↦ RigidSubtree (2 * s.1))
    (i := s)).eq_univ ⟨_, mem_range_self (root _)⟩
  have : (⟨t, root _⟩ : Space m) ∈ range (mk s) := by
    rw [huniv]
    trivial
  exact hst (mem_range_mk_iff.1 this).symm

/-- A slot sum has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint (Space m) := by
  rintro ⟨⟨s, z⟩, hx⟩
  have := hx.preimage (continuous_mk s)
  have heq : (mk s ⁻¹' {(⟨s, z⟩ : Space m)}) = {z} := by
    ext w
    simp
  exact RigidSubtree.not_isOpen_singleton _ _ (heq ▸ this)

end RigidSlots

end TopologyByExample
