/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainProducts
import all TopologyByExample.Theorems.DomainProducts

/-!
# Jia's countable well-filtered non-sober dcpo

We use the description of Xiaodong Jia's example in Jean Goubault-Larrecq's
*X. Jia’s well-filtered, non-sober dcpo*. For well-filteredness we only need to
bound the blocks meeting a compact saturated set. Minimal closed transversals
of filtered families are then bounded irreducible closed sets and hence have
generic points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Countably many blocks of columns, each of order type ω + 1. -/
inductive JiaDcpo
  | fin (i j k : ℕ)
  | top (i j : ℕ)

namespace JiaDcpo

private def code : JiaDcpo → ℕ × ℕ × Option ℕ
  | fin i j k => (i, j, some k)
  | top i j => (i, j, none)

instance : Countable JiaDcpo :=
  Function.Injective.countable (f := code) (by
    intro x y
    cases x <;> cases y <;> simp [code])

instance : Nonempty JiaDcpo := ⟨top 0 0⟩
instance : Nontrivial JiaDcpo := ⟨top 0 0, top 0 1, by simp⟩

/-- The block number. -/
def block : JiaDcpo → ℕ
  | fin i _ _ | top i _ => i

/-- The column number within the block. -/
def column : JiaDcpo → ℕ
  | fin _ j _ | top _ j => j

/-- Vertical order with extra comparisons to the next block. -/
def below : JiaDcpo → JiaDcpo → Prop
  | fin i j k, fin a b c => i = a ∧ j = b ∧ k ≤ c
  | fin i j k, top a b => i = a ∧ j = b ∨ i + 1 = a ∧ k ≤ b
  | top _ _, fin _ _ _ => False
  | top i j, top a b => i = a ∧ j = b

instance : PartialOrder JiaDcpo where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_trans x y z := by cases x <;> cases y <;> cases z <;> simp only [below] <;> grind
  le_antisymm x y := by cases x <;> cases y <;> simp only [below] <;> grind

@[simp] theorem fin_le_fin {i j k a b c : ℕ} :
    fin i j k ≤ fin a b c ↔ i = a ∧ j = b ∧ k ≤ c := Iff.rfl

@[simp] theorem fin_le_top {i j k a b : ℕ} :
    fin i j k ≤ top a b ↔ i = a ∧ j = b ∨ i + 1 = a ∧ k ≤ b := Iff.rfl

@[simp] theorem top_le_top {i j a b : ℕ} :
    top i j ≤ top a b ↔ i = a ∧ j = b := Iff.rfl

@[simp] theorem not_top_le_fin {i j a b c : ℕ} : ¬top i j ≤ fin a b c := id

private theorem le_top_self (x : JiaDcpo) : x ≤ top x.block x.column := by
  cases x <;> simp [block, column]

private theorem block_mono {x y : JiaDcpo} (h : x ≤ y) :
    x.block ≤ y.block ∧ y.block ≤ x.block + 1 := by
  cases x <;> cases y <;> simp [block] at * <;> omega

instance : TopologicalSpace JiaDcpo where
  IsOpen U := IsUpperSet U ∧ ∀ i j, top i j ∈ U → ∃ k, fin i j k ∈ U
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter A B ha hb := by
    refine ⟨ha.1.inter hb.1, fun i j h ↦ ?_⟩
    obtain ⟨k, hk⟩ := ha.2 i j h.1
    obtain ⟨l, hl⟩ := hb.2 i j h.2
    exact ⟨max k l, ha.1 (by simp) hk, hb.1 (by simp) hl⟩
  isOpen_sUnion S h := by
    constructor
    · rintro x y hxy ⟨W, hw, hx⟩
      exact ⟨W, hw, (h W hw).1 hxy hx⟩
    · rintro i j ⟨W, hw, ht⟩
      obtain ⟨k, hk⟩ := (h W hw).2 i j ht
      exact ⟨k, W, hw, hk⟩

private theorem isOpen_not_le (y : JiaDcpo) : IsOpen {x | ¬x ≤ y} := by
  refine ⟨fun _ _ hxy hn h ↦ hn (hxy.trans h), fun i j ht ↦ ?_⟩
  cases y with
  | fin a b c => exact ⟨c + 1, by simp⟩
  | top a b =>
    refine ⟨b + 1, ?_⟩
    simpa using ht

/-- Specialisation recovers the indicated order. -/
theorem spec_iff {x y : JiaDcpo} : SpecLE x y ↔ x ≤ y := by
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun h ↦ by_contra fun hn ↦ h _ (isOpen_not_le y) hn le_rfl,
    fun h _ ho hx ↦ ho.1 h hx⟩

instance : T0Space JiaDcpo := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (le_antisymm (spec_iff.mp (not_not.mp h)) (spec_iff.mp hy))

private theorem column_lub (i j : ℕ) :
    IsSpecLUB (range (fin i j)) (top i j) := by
  constructor
  · rintro _ ⟨k, rfl⟩
    simp [spec_iff]
  · intro y hy
    cases y with
    | fin a b c =>
      have h := spec_iff.mp (hy _ (mem_range_self (c + 1)))
      simp at h
    | top a b =>
      have h := spec_iff.mp (hy _ (mem_range_self (b + 1)))
      simpa [spec_iff] using h

private theorem directed_hits {U D : Set JiaDcpo} (ho : IsOpen U) (hne : D.Nonempty)
    (hd : DirectedOn SpecLE D) {x : JiaDcpo} (hs : IsSpecLUB D x) (hx : x ∈ U) :
    (D ∩ U).Nonempty := by
  by_cases htop : ∃ i j, top i j ∈ D
  · obtain ⟨i, j, hij⟩ := htop
    have hmax : ∀ z ∈ D, SpecLE z (top i j) := by
      intro z hz
      obtain ⟨y, _, hy, hzy⟩ := hd _ hij z hz
      have he : y = top i j := by cases y <;> simp [spec_iff] at hy ⊢; grind
      exact he ▸ hzy
    exact ⟨_, hij, ho.1 (spec_iff.mp (hs.2 _ hmax)) hx⟩
  push Not at htop
  obtain ⟨y, hy⟩ := hne
  cases y with
  | top i j => exact (htop i j hy).elim
  | fin i j k =>
    have hfinite (z : JiaDcpo) (hz : z ∈ D) : ∃ l, z = fin i j l := by
      obtain ⟨w, hw, hw₁, hw₂⟩ := hd _ hy z hz
      cases w with
      | top a b => exact (htop a b hw).elim
      | fin a b c =>
        cases z <;> simp [spec_iff] at hw₁ hw₂ ⊢; grind
    have hcol := hs.2 (top i j) (by
      intro z hz
      obtain ⟨l, rfl⟩ := hfinite z hz
      simp [spec_iff])
    obtain ⟨l, hl⟩ := ho.2 i j (ho.1 (spec_iff.mp hcol) hx)
    by_contra h
    let S := {n : ℕ | fin i j n ∈ D}
    have hb : BddAbove S := by
      refine ⟨l, fun n hn ↦ ?_⟩
      exact le_of_not_ge fun he ↦ h ⟨fin i j n, hn, ho.1 (by simpa using he) hl⟩
    have hm : fin i j (sSup S) ∈ D := Nat.sSup_mem (s := S) ⟨k, hy⟩ hb
    have hmax := hs.2 _ (show ∀ z ∈ D, SpecLE z (fin i j (sSup S)) by
      intro z hz
      obtain ⟨n, rfl⟩ := hfinite z hz
      simpa [spec_iff] using le_csSup hb (show n ∈ S from hz))
    exact h ⟨_, hm, ho.1 (spec_iff.mp hmax) hx⟩

instance : ScottTopologySpace JiaDcpo where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      exact ⟨IsOpen.isSaturated ho, fun _ hn hd _ hs hx ↦ directed_hits ho hn hd hs hx⟩
    intro h
    refine ⟨fun _ _ hxy hx ↦ isSaturated_iff_forall_specLE.mp h.1 _ hx _ (spec_iff.mpr hxy),
      fun i j ht ↦ ?_⟩
    have hd : DirectedOn SpecLE (range (fin i j)) := by
      rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
      exact ⟨_, mem_range_self (max n m), by simp [spec_iff], by simp [spec_iff]⟩
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := h.2 _ (range_nonempty _) hd _ (column_lub i j) ht
    exact ⟨k, hk⟩

private theorem isOpen_avoid (f : ℕ → ℕ) (n : ℕ) :
    IsOpen {x | ∀ a ≥ n, ¬ x ≤ top a (f a)} := by
  refine ⟨fun _ _ hxy hx a ha h ↦ hx a ha (hxy.trans h), fun i j ht ↦ ?_⟩
  refine ⟨f (i + 1) + 1, fun a ha h ↦ ?_⟩
  rcases fin_le_top.mp h with he | ⟨rfl, hbad⟩
  · exact ht a ha (top_le_top.mpr he)
  · omega

/-- Every compact set meets only finitely many blocks. -/
theorem bounded_blocks {K : Set JiaDcpo} (hk : IsCompact K) : BddAbove (block '' K) := by
  classical
  have hp (i : ℕ) : ∃ j, i ∈ block '' K → ∃ x ∈ K, x ≤ top i j := by
    by_cases h : i ∈ block '' K
    · obtain ⟨x, hx, rfl⟩ := h
      exact ⟨x.column, fun _ ↦ ⟨x, hx, le_top_self x⟩⟩
    · exact ⟨0, fun hi ↦ (h hi).elim⟩
  choose f hf using hp
  let U := fun n ↦ {x | ∀ a ≥ n, ¬ x ≤ top a (f a)}
  have hcov : K ⊆ ⋃ n, U n := by
    intro x _
    refine mem_iUnion.mpr ⟨x.block + 2, fun a ha h ↦ ?_⟩
    have hh : a ≤ x.block + 1 := (block_mono h).2
    omega
  have hdir : Directed (· ⊆ ·) U := fun i j ↦
    ⟨max i j, fun _ h a ha ↦ h a ((le_max_left i j).trans ha),
      fun _ h a ha ↦ h a ((le_max_right i j).trans ha)⟩
  obtain ⟨n, hn⟩ := hk.elim_directed_cover U (isOpen_avoid f) hcov hdir
  refine ⟨n, fun i hi ↦ ?_⟩
  obtain ⟨x, hx, hle⟩ := hf i hi
  exact le_of_not_ge fun h ↦ hn hx i h hle

/-- The whole dcpo has unbounded block numbers. -/
theorem not_compactSpace : ¬CompactSpace JiaDcpo := by
  intro h
  obtain ⟨n, hn⟩ := bounded_blocks (isCompact_univ (X := JiaDcpo))
  exact Nat.not_succ_le_self n (hn (mem_image_of_mem block (mem_univ (top (n + 1) 0))))

private theorem block_open (i j : ℕ) :
    IsOpen {x : JiaDcpo | i < x.block ∨ i = x.block ∧ j = x.column} := by
  constructor
  · intro x y hxy hx
    cases x <;> cases y <;> simp [block, column] at * <;> grind
  · intro a b ht
    exact ⟨0, ht⟩

private theorem generic_of_bounded {A : Set JiaDcpo} (hir : IsIrreducible A)
    (hc : IsClosed A) (hb : BddAbove (block '' A)) : ∃ x, IsGenericPoint x A := by
  let i := sSup (block '' A)
  obtain ⟨y, hy, hby⟩ := Nat.sSup_mem (hir.nonempty.image block) hb
  let j := y.column
  let W := {x : JiaDcpo | i < x.block ∨ i = x.block ∧ j = x.column}
  have hyw : y ∈ W := Or.inr ⟨hby.symm, rfl⟩
  have hw (x : JiaDcpo) (hx : x ∈ A ∩ W) : x.block = i ∧ x.column = j := by
    have hle : x.block ≤ i := le_csSup hb (mem_image_of_mem block hx.1)
    exact ⟨((hx.2.resolve_left hle.not_gt).1).symm, ((hx.2.resolve_left hle.not_gt).2).symm⟩
  have hm : ∃ p ∈ A, ∀ x ∈ A ∩ W, x ≤ p := by
    by_cases ht : top i j ∈ A
    · refine ⟨top i j, ht, fun x hx ↦ ?_⟩
      simpa only [(hw x hx).1, (hw x hx).2] using le_top_self x
    have hfin (x : JiaDcpo) (hx : x ∈ A ∩ W) : ∃ k, x = fin i j k := by
      obtain ⟨ha, hb⟩ := hw x hx
      cases x <;> simp [block, column] at ha hb ⊢ <;> grind
    obtain ⟨l, hl⟩ := hc.isOpen_compl.2 i j ht
    let S := {n : ℕ | fin i j n ∈ A}
    have hb' : BddAbove S := by
      refine ⟨l, fun n hn ↦ ?_⟩
      exact le_of_not_ge fun he ↦ hc.isOpen_compl.1
        (show fin i j l ≤ fin i j n by simpa using he) hl hn
    have hne : S.Nonempty := by
      obtain ⟨k, hk⟩ := hfin y ⟨hy, hyw⟩
      exact ⟨k, show fin i j k ∈ A from hk ▸ hy⟩
    refine ⟨fin i j (sSup S), Nat.sSup_mem hne hb', fun x hx ↦ ?_⟩
    obtain ⟨k, rfl⟩ := hfin x hx
    exact fin_le_fin.mpr ⟨rfl, rfl, le_csSup hb' hx.1⟩
  obtain ⟨p, hp, hmax⟩ := hm
  refine ⟨p, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hp) hc) ?_⟩
  intro x hx
  apply mem_closure_iff.mpr
  intro U hu hxu
  obtain ⟨z, hz, hzw, hzu⟩ := hir.isPreirreducible W U (block_open i j) hu
    ⟨y, hy, hyw⟩ ⟨x, hx, hxu⟩
  exact ⟨p, hu.1 (hmax z ⟨hz, hzw⟩) hzu, rfl⟩

/-- A minimal closed transversal is bounded in block number and hence has a generic point. -/
theorem wellFilteredSpace : WellFilteredSpace JiaDcpo := by
  apply wellFiltered_of_generic
  rintro A ⟨𝒦, ⟨K, hK⟩, hd, hk, hm⟩ hir hc
  apply generic_of_bounded hir hc
  obtain ⟨n, hn⟩ := bounded_blocks (hk K hK).1
  let F := {x : JiaDcpo | x.block ≤ n}
  have hF : IsClosed F := by
    apply isOpen_compl_iff.mp
    exact ⟨fun _ _ hx h h' ↦ h ((block_mono hx).1.trans h'), fun _ _ ht ↦ ⟨0, ht⟩⟩
  have hmeet : ∀ L ∈ 𝒦, (L ∩ (A ∩ F)).Nonempty := by
    intro L hL
    obtain ⟨M, hM, hmk, hml⟩ := hd K hK L hL
    obtain ⟨z, hz, hza⟩ := hm.prop.2 M hM
    exact ⟨z, hml hz, hza, hn (mem_image_of_mem block (hmk hz))⟩
  have ha : A ⊆ F := (hm.2 ⟨hc.inter hF, hmeet⟩ inter_subset_left).trans inter_subset_right
  exact ⟨n, by rintro _ ⟨x, hx, rfl⟩; exact ha hx⟩

private theorem hits_later {U : Set JiaDcpo} (ho : IsOpen U) {x : JiaDcpo} (hx : x ∈ U)
    {n : ℕ} (hn : x.block < n) : ∃ k, ∀ j ≥ k, top n j ∈ U := by
  have step (i j : ℕ) (ht : top i j ∈ U) : ∃ k, ∀ l ≥ k, top (i + 1) l ∈ U := by
    obtain ⟨k, hk⟩ := ho.2 i j ht
    exact ⟨k, fun l hl ↦ ho.1 (fin_le_top.mpr (Or.inr ⟨rfl, hl⟩)) hk⟩
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : x.block = n
    · subst n
      exact step _ _ (ho.1 (le_top_self x) hx)
    obtain ⟨k, hk⟩ := ih (by omega)
    exact step n k (hk k le_rfl)

instance : PreirreducibleSpace JiaDcpo where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    let n := max x.block y.block + 1
    obtain ⟨k, hk⟩ := hits_later hu hx (n := n) (by dsimp [n]; omega)
    obtain ⟨l, hl⟩ := hits_later hv hy (n := n) (by dsimp [n]; omega)
    exact ⟨top n (max k l), trivial, hk _ (le_max_left _ _), hl _ (le_max_right _ _)⟩

/-- The irreducible whole space has no greatest element. -/
theorem not_soberSpace : ¬SoberSpace JiaDcpo := by
  intro h
  have hi : IsIrreducible (univ : Set JiaDcpo) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  have hle : top (x.block + 1) 0 ≤ x :=
    spec_iff.mp (specLE_iff_specializes.mpr (hx.specializes trivial))
  exact Nat.not_succ_le_self _ (block_mono hle).1

/-- The open tails of blocks are dense and have empty intersection. -/
theorem not_baireSpace : ¬BaireSpace JiaDcpo := by
  intro h
  let U := fun n ↦ {x : JiaDcpo | n < x.block}
  have ho (n : ℕ) : IsOpen (U n) :=
    ⟨fun _ _ hxy hx ↦ lt_of_lt_of_le hx (block_mono hxy).1, fun _ _ ht ↦ ⟨0, ht⟩⟩
  have hd (n : ℕ) : Dense (U n) := by
    apply dense_iff_inter_open.mpr
    rintro W hw ⟨x, hx⟩
    let m := max n x.block + 1
    obtain ⟨k, hk⟩ := hits_later hw hx (n := m) (by dsimp [m]; omega)
    exact ⟨top m k, hk k le_rfl, show n < m by dsimp [m]; omega⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact (lt_irrefl x.block) (mem_iInter.mp hx x.block)

/-- The intersection of two principal upper sets can be a discrete infinite top row. -/
theorem not_coherentSpace : ¬CoherentSpace JiaDcpo := by
  intro h
  let A := fun j : ℕ ↦ saturation ({fin 0 j 0} : Set JiaDcpo)
  have hc : IsCompact (A 0 ∩ A 1) :=
    h.isCompact_inter _ _ (isCompact_saturation_singleton _) (isSaturated_saturation _)
      (isCompact_saturation_singleton _) (isSaturated_saturation _)
  have he : A 0 ∩ A 1 = range (top 1) := by
    ext x
    cases x <;> simp [A, saturation_singleton_eq, spec_iff] <;> grind
  rw [he] at hc
  let W := fun j ↦ {x : JiaDcpo | 1 < x.block ∨ 1 = x.block ∧ j = x.column}
  have hcov : range (top 1) ⊆ ⋃ j, W j := by
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.mpr ⟨j, Or.inr ⟨rfl, rfl⟩⟩
  obtain ⟨I, hi⟩ := hc.elim_finite_subcover W (block_open 1) hcov
  obtain ⟨j, hj⟩ := I.finite_toSet.exists_notMem
  obtain ⟨k, hk, hkj⟩ := mem_iUnion₂.mp (hi (mem_range_self j))
  have heq : k = j := by simpa [W, block, column] using hkj
  exact hj (heq ▸ hk)

end JiaDcpo

end TopologyByExample
