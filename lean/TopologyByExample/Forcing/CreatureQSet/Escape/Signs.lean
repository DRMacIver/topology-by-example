/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Homogeneous
public import TopologyByExample.Forcing.SouslinFree.Countable.PairRows

/-!
# Consistent signs and decisions on a finite block

At a node of a reading tree there are two possible outcomes. For every
pair of compatible promises, thin the labels first to respect both
promises, then to make the outcome constant. Consequently some outcome
can be attained for every single promise, with a different thinning
allowed for each promise. At levels outside the prescribed set there is no
size or sign requirement, so a nonempty set of labels suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit RowHitting
open TrivialInPowerRows

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {p B T Y a b C E X u v i : ZFSet.{u}} {l n L : ℕ}

/-- Prescriptions that can be imposed together at every level from `l` on. -/
def Aligned (D : Params M) (Y a : ZFSet.{u}) (l : ℕ) : Prop :=
  a ⊆ aleph1In M ∧ (∃ F : Finset ZFSet.{u}, (∀ α, α ∈ F ↔ α ∈ a) ∧ 2 * F.card ≤ l) ∧
    ∀ j ≥ l, ∀ α ∈ a, ∀ β ∈ a, D.pt α j = D.pt β j → (α ∈ Y ↔ β ∈ Y)

/-- Cover finite promises by countably many classes, with compatible signs
for each pair of promises in a class. -/
def SignCover (D : Params M) (V : Set ZFSet.{u}) (Y : ZFSet.{u}) : Prop :=
  ∃ Z ∈ V, IsCountableIn V Z ∧ ∀ a ∈ V, a ⊆ aleph1In M → {z | z ∈ a}.Finite →
    ∃ B ∈ Z, a ∈ B ∧ ∃ k, ∀ b ∈ B, ∀ b' ∈ B, D.Aligned Y (b ∪ b') k

/-- The tree has some right successor for each of the prescribed indices. -/
def Offers (D : Params M) (T Y p a : ZFSet.{u}) (l : ℕ) : Prop :=
  ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∈ T →
    ∀ α ∈ a, ∃ d ∈ nums (lab p t), D.Right Y α (lh t) d

/-- A table entry for the original reading tree. -/
def Reports (C X p v i : ZFSet.{u}) : Prop :=
  ∃ r ∈ C, ZFSet.pair r i ∈ X ∧ subtreeAt p v ⊆ r

/-- At some late level each node decides a member of the given row. -/
def ReadsRows (C E X p : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∀ l : ℕ, ∃ L > l, ∀ v ∈ p, lh v = L →
    ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ E ∧ Reports C X p v i

/-- The restrictions on the successors within a block. -/
def Block (D : Params M) (T Y p a : ZFSet.{u}) (n l L : ℕ) (G : ZFSet.{u}) : Prop :=
  ∀ t ∈ p, l ≤ lh t → lh t < L → sectionOf G t ⊆ lab p t ∧
    (∃ d ∈ sectionOf G t, d ∈ ZFSet.omega) ∧
    (zfNat (lh t) ∈ T → D.BigAt (lh t) n (nums (sectionOf G t)) ∧
    ∀ d ∈ nums (sectionOf G t), ∀ α ∈ a, D.Right Y α (lh t) d)

/-- A block starting at `u` can make every remaining extension report `i`. -/
def Can (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y C X p u a : ZFSet.{u})
    (n l : ℕ) (i : ZFSet.{u}) : Prop :=
  ∃ L > l, ∃ G ∈ powersetIn V (ZFSet.prod D.full ZFSet.omega),
    D.Block T Y p a n l L G ∧ ∀ v ∈ p, lh v = L → u ⊆ v →
      Follows p (sectionOf G) u v → Reports C X p v i

private theorem colours (j : ℕ) : ∏ _ ∈ Finset.range j, (2 : ℕ) ≤ Num.C j := by
  rw [Finset.prod_const, Finset.card_range]
  cases j with
  | zero => have := Num.add_two_le_C 0; omega
  | succ j =>
    unfold Num.C CreatureQSet.colours
    apply Nat.pow_le_pow_right two_pos
    exact ((Nat.le_add_left _ _).trans (Nat.le_add_right _ 2)).trans (le_tower j _)

/-- Two compatible promises have a common possible decision at the node. -/
private theorem common (hMV : M ⊆ V) (hpV : p ∈ V) (hp : D.IsCond T Y p)
    (hu : u ∈ p) (hul : lh u = l) (hl : 0 < l)
    (hbig : ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∈ T →
      D.BigAt (lh t) (n + 3) (nums (lab p t)))
    (ha : D.Aligned Y (a ∪ b) l) (h₁ : D.Offers T Y p a l) (h₂ : D.Offers T Y p b l)
    {x y : ZFSet.{u}} (hL : l < L)
    (h : ∀ v ∈ p, lh v = L → ∃ i ∈ ({x, y} : Set ZFSet.{u}), Reports C X p v i) :
    ∃ i ∈ ({x, y} : Set ZFSet.{u}), D.Can V T Y C X p u a n l i ∧ D.Can V T Y C X p u b n l i := by
  classical
  let F := ZFSet.prod ZFSet.omega ({x, y} : ZFSet.{u})
  have hf (j : ℕ) : slice F j = {x, y} := by
    ext z
    change ZFSet.pair (zfNat j) z ∈ F ↔ _
    rw [ZFSet.pair_mem_prod, and_iff_right (zfNat_mem_omega _)]
    simp
  let U := ZFSet.pairSep (fun v w ↦ ∃ i ∈ ({x, y} : ZFSet.{u}), w = ZFSet.pair ∅ i ∧
    Reports C X p v i) p F
  have hUi {v j i : ZFSet.{u}} (h : ZFSet.pair v (ZFSet.pair j i) ∈ U) :
      ZFSet.pair j i ∈ F ∧ Reports C X p v i := by
    obtain ⟨_, _, _, hF, he, _, _, he', hr⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hF, hr⟩
  have hd : DecidedAt U p L 0 := by
    intro v hv hvl
    obtain ⟨i, hi, h⟩ := h v hv hvl
    have hif : ZFSet.pair (zfNat 0) i ∈ F := show i ∈ slice F 0 from (hf 0).symm ▸ hi
    exact ⟨i, ZFSet.mem_pairSep.mpr ⟨v, hv, _, hif, rfl, i, (ZFSet.pair_mem_prod.mp hif).2,
      rfl, h⟩⟩
  have hright (t) (ht : t ∈ p) (hlt : l ≤ lh t) (htT : zfNat (lh t) ∈ T) :
      D.HasBig (lh t) (n + 1) (D.rightOn Y (a ∪ b) (lh t) (nums (lab p t))) := by
    obtain ⟨hr, ⟨F, hF, hc⟩, hs⟩ := ha
    refine (hbig t ht hlt htT).hasBig_rightOn hr (B := F) (fun {α} ↦ hF α) (hc.trans hlt)
      (fun α hα ↦ ?_) (hs _ hlt)
    exact (ZFSet.mem_union.mp hα).elim (h₁ t ht hlt htT α) (h₂ t ht hlt htT α)
  obtain ⟨G, hG, hg⟩ := hp.exists_block_assignment (a := a ∪ b) (c := ∅) (n₀ := n)
    (b := fun _ ↦ 2) (F := F) (β₀ := l) (β := l) (β' := L) (U := U) hpV
    (fun _ _ _ h ↦ (hUi h).1)
    (fun j ↦ by
      rw [hf]
      simpa [one_add_one_eq_two] using Set.encard_insert_le ({y} : Set ZFSet.{u}) x)
    (fun j ↦ by rw [hf]; exact ⟨x, .inl rfl⟩) (fun j _ _ ↦ colours j)
    hright le_rfl
  · obtain ⟨i, hi, hreport⟩ := (hg u hu hul.ge (hul ▸ hL)).2 0 (by omega) hd
    have hfull := (mem_powersetIn (prod_mem hpV omega_mem)).mp hG
    have hGF := (mem_powersetIn (prod_mem (hMV D.full_mem) omega_mem)).mpr
      ⟨hfull.1, fun z hz ↦ by
        obtain ⟨t, ht, d, hd, rfl⟩ := ZFSet.mem_prod.mp (hfull.2 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hp.sub ht, hd⟩⟩
    have key (s : ZFSet.{u}) (hs : s ⊆ a ∪ b) : D.Can V T Y C X p u s n l i := by
      refine ⟨L, hL, G, hGF, fun t ht hlt hL' ↦ ?_, fun v hv he he' hf ↦
        (hUi (hreport v hv he he' hf)).2⟩
      have ht' := (hg t ht hlt hL').1
      obtain ⟨d, hd⟩ := ht'.ne
      exact ⟨ht'.sub, ⟨d, hd, (ZFSet.mem_sep.mp (ht'.sub hd)).1⟩, fun htT ↦ ⟨ht'.big htT,
          fun d hd α hα ↦
        ht'.right htT d hd α (hs hα)⟩⟩
    exact ⟨i, hf 0 ▸ hi, key a (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
      key b (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩
/-- An outcome available for every admissible promise. -/
def Reliable (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y C X p u B : ZFSet.{u})
    (n l : ℕ) (i : ZFSet.{u}) : Prop :=
  ∀ a ∈ B, D.Offers T Y p a l → D.Can V T Y C X p u a n l i

/-- In a binary row a pairwise intersecting family of sets of outcomes
has a common outcome. -/
theorem reliable_meets {c₀ c₁ : ZFSet.{u}} (hc : Digits c₀ c₁)
    (hMV : M ⊆ V) (hpV : p ∈ V) (hp : D.IsCond T Y p)
    (hu : u ∈ p) (hul : lh u = l) (hl : 0 < l)
    (hbig : ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∈ T →
      D.BigAt (lh t) (n + 3) (nums (lab p t)))
    (ha : ∀ a ∈ B, ∀ b ∈ B, D.Aligned Y (a ∪ b) l)
    (hr : ReadsRows C (c₀ ∪ c₁) X p) :
    MeetsSet (c₀ ∪ c₁) (ZFSet.sep (D.Reliable V T Y C X p u B n l) ZFSet.omega) := by
  refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := hc.zero.1.2 m hm
  obtain ⟨y, hy, hy'⟩ := hc.one.1.2 m hm
  by_cases h : D.Reliable V T Y C X p u B n l x
  · exact ⟨x, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hc.zero.1.1 hx)).2, h⟩,
      ZFSet.mem_union.mpr (.inl hx)⟩
  refine ⟨y, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hc.one.1.1 hy)).2, ?_⟩,
    ZFSet.mem_union.mpr (.inr hy)⟩
  unfold Reliable at h
  push Not at h
  obtain ⟨a, haB, h₁, h⟩ := h
  intro b hbB h₂
  obtain ⟨L, hL, hd⟩ := hr m hm l
  obtain ⟨i, hi, h₃, h₄⟩ := common hMV hpV hp hu hul hl hbig (ha a haB b hbB) h₁ h₂
    (x := x) (y := y) (C := C) (X := X) hL (fun v hv hvl ↦ by
      obtain ⟨i, _, hi, hi'⟩ := hd v hv hvl
      exact ⟨i, (ZFSet.mem_union.mp hi).elim (fun h ↦ .inl (hx' _ h))
        (fun h ↦ .inr (hy' _ h)), hi'⟩)
  rcases Set.mem_insert_iff.mp hi with rfl | hi
  · exact (h h₃).elim
  exact Set.mem_singleton_iff.mp hi ▸ h₄

end TopologyByExample.Forcing.CreatureQSet.Params
