/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.RandomGuess.CodeRead
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# The names of a submodel

Let `N` be a countable elementary submodel which contains the forcing which codes a set. All tables
of names of sequences of tests in `N` are the rows of one table in the model, which begins with a
given table in `N`. Each finite part of this table belongs to `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N B D K X d : ZFSet.{u}}
  {Q : ForcingPoset W} {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ} {S : Set Str} {y : ℕ → Bool}

/-- Nonempty countable sets are listed by functions in the model. -/
theorem exists_listing_of (hX : X ∈ W) (hc : IsCountableIn W X) (hne : K ∈ X) :
    ∃ e ∈ W, IsFunction e ∧ (∀ k : ℕ, ∃ D ∈ X, ZFSet.pair (zfNat k) D ∈ e) ∧
      ∀ D ∈ X, ∃ k : ℕ, ZFSet.pair (zfNat k) D ∈ e := by
  rcases (isCountableIn_iff_empty_or_surj hX).mp hc with rfl | ⟨e, he, hef, hes⟩
  · exact (ZFSet.notMem_empty _ hne).elim
  have hf := isFunction_of_isFunc hef
  refine ⟨e, he, hf, fun k ↦ ?_, fun D hD ↦ ?_⟩
  · have h := pair_apply_mem hf (a := zfNat k) (by
      rw [dom_eq_of_isFunc hef]
      exact zfNat_mem_omega k)
    exact ⟨_, (ZFSet.pair_mem_prod.mp (hef.1 h)).2, h⟩
  · obtain ⟨n, hn, h⟩ := hes D hD
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, h⟩

/-- The relation given by a table of names of double sequences of lists. -/
def tabDc (B : ZFSet.{u}) (F : Set ℕ) (e m a : ℕ) : Prop :=
  ZFSet.pair (natSet F) (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ B

/-- Inclusions of sets of natural numbers. -/
theorem natSet_mono {F G : Set ℕ} (h : F ⊆ G) : natSet.{u} F ⊆ natSet G := fun y hy ↦ by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
  exact zfNat_mem_natSet.mpr (h (zfNat_mem_natSet.mp hy))

/-- Inclusions of coded sets of natural numbers. -/
theorem subset_of_natSet {F G : Set ℕ} (h : natSet.{u} F ⊆ natSet G) : F ⊆ G := fun _ hn ↦
  zfNat_mem_natSet.mp (h (zfNat_mem_natSet.mpr hn))

/-- Restricting a stronger condition at the same node preserves inclusion. -/
theorem cut_subset_of (hP : IsCodes V W x Z Q.P) {R G F : Set ℕ} {t : Seq}
    (hR : natSet R ∈ Q.P) (hRG : R ⊆ G) (ht : t ∈ treeOf R)
    (h : restrict (treeOf G) t ⊆ treeOf F) : cut R t ⊆ F :=
  hP.subset (hP.cut_mem hR ht) (treeOf_cut R t ▸ fun _ hs ↦ h ⟨hRG hs.1, hs.2⟩)

/-- Tables of names give decisions. -/
theorem decided_of_table (hP : IsCodes V W x Z Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q)
    (hB : Table Q natPairs (tests V y S d).A (wide (tests V y S d).A (tests V y S d).W) B) :
    Decided Q.P (tabDc B) where
  down hF hFG h := hB.down ((hle _ _).mpr ⟨hF, (hB.mem h).1, natSet_mono hFG⟩) h
  unique h h' := zfNat_injective (hB.unique h h')
  small h := (mem_testsW.mp (mem_wide.mp (hB.small h)).2.2.2).2
  dense F hF e m := by
    obtain ⟨p, a, h1, h2⟩ := hB.dense _ hF (ZFSet.pair (zfNat e) (zfNat m))
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)
    obtain ⟨hp, -, hpF⟩ := (hle _ _).mp h1
    obtain ⟨F', rfl⟩ := exists_natSet (hP.omega p hp)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (natSet_subset _ (hB.mem h2).2.2)
    exact ⟨F', subset_of_natSet hpF, hp, a, h2⟩

section

variable {T : TestSystem.{u}}

/-- The names of a double sequence with the row `n` given by a name of a sequence. -/
theorem exists_replaced (hm : Model W θ N) (hQN : Has N Q) (hA : T.A ∈ N)
    (hBN : B ∈ N) (hB : Table Q natPairs T.A (wide T.A T.W) B) (hKN : K ∈ N)
    (hK : Table Q ZFSet.omega T.A T.W K) (n : ℕ) : ∃ B' ∈ N,
      Table Q natPairs T.A (wide T.A T.W) B' ∧ ∀ p a, ∀ e m : ℕ,
        ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ B' ↔
          (e ≠ n ∧ ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ B) ∨
            (e = n ∧ ZFSet.pair p (ZFSet.pair (zfNat m) a) ∈ K) := by
  have hω := omega_in hm hQN
  have hgr := grid_in hm hQN
  have hP := hQN.carrier
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hn : zfNat.{u} n ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 hne (zfNat_mem_omega n)
  have hgA := Model.prod_mem hm hgr hA
  let B' := ZFSet.sep (fun x ↦ ∃ p ∈ Q.P, ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ s ∈ natPairs,
    s = ZFSet.pair e m ∧ ∃ a ∈ T.A, ∃ y ∈ ZFSet.prod natPairs T.A, y = ZFSet.pair s a ∧
      x = ZFSet.pair p y ∧ ((e ≠ zfNat n ∧ x ∈ B) ∨
        (e = zfNat n ∧ ZFSet.pair p (ZFSet.pair m a) ∈ K)))
    (ZFSet.prod Q.P (ZFSet.prod natPairs T.A))
  have hB'N : B' ∈ N := sep_mem_model hm (Model.prod_mem hm hP hgA) (by bdef hne)
  have hmem (p a : ZFSet.{u}) (e m : ℕ) :
      ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ B' ↔
        (e ≠ n ∧ ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ B) ∨
          (e = n ∧ ZFSet.pair p (ZFSet.pair (zfNat m) a) ∈ K) := by
    have hen : zfNat.{u} e = zfNat n ↔ e = n := zfNat_injective.eq_iff
    constructor
    · intro hx
      obtain ⟨-, p', -, e', -, m', -, s, -, rfl, a', -, y, -, rfl, h1, h2⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨rfl, h3⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h3
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      rwa [ne_eq, hen] at h2
    · intro hx
      have h1 : p ∈ Q.P ∧ a ∈ T.A := by
        rcases hx with ⟨-, h1⟩ | ⟨-, h1⟩
        · exact ⟨(hB.mem h1).1, (hB.mem h1).2.2⟩
        · exact ⟨(hK.mem h1).1, (hK.mem h1).2.2⟩
      have h2 : ZFSet.pair (zfNat.{u} e) (zfNat m) ∈ natPairs :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩
      have h3 := ZFSet.pair_mem_prod.mpr ⟨h2, h1.2⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1.1, h3⟩, p, h1.1, _, zfNat_mem_omega e,
        _, zfNat_mem_omega m, _, h2, rfl, a, h1.2, _, h3, rfl, rfl, ?_⟩
      rwa [ne_eq, hen]
  have hsub {p x a : ZFSet.{u}} (hx : ZFSet.pair p (ZFSet.pair x a) ∈ B') :
      ∃ e m : ℕ, x = ZFSet.pair (zfNat e) (zfNat m) ∧ a ∈ T.A := by
    obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp h1
    obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp h1
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨e, m, rfl, h2⟩
  refine ⟨B', hB'N, ⟨ZFSet.sep_subset, fun {p q x} hle hx ↦ ?_, fun {p x a b} h1 h2 ↦ ?_,
    fun {p x a} hx ↦ ?_, fun p hp x hx ↦ ?_⟩, hmem⟩
  · obtain ⟨x, -, a, -, rfl⟩ := ZFSet.mem_prod.mp
      (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).2
    obtain ⟨e, m, rfl, -⟩ := hsub hx
    exact (hmem ..).mpr (((hmem ..).mp hx).imp (fun h ↦ ⟨h.1, hB.down hle h.2⟩)
      fun h ↦ ⟨h.1, hK.down hle h.2⟩)
  · obtain ⟨e, m, rfl, -⟩ := hsub h1
    rcases (hmem ..).mp h1 with ⟨h3, h4⟩ | ⟨h3, h4⟩ <;>
      rcases (hmem ..).mp h2 with ⟨h5, h6⟩ | ⟨h5, h6⟩
    · exact hB.unique h4 h6
    · exact (h3 h5).elim
    · exact (h5 h3).elim
    · exact hK.unique h4 h6
  · obtain ⟨e, m, rfl, ha⟩ := hsub hx
    rcases (hmem ..).mp hx with ⟨-, h⟩ | ⟨-, h⟩
    · exact hB.small h
    · exact mem_wide.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m, ha, hK.small h⟩
  · obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    by_cases h : e = n
    · obtain ⟨q, a, h1, h2⟩ := hK.dense p hp _ (zfNat_mem_omega m)
      exact ⟨q, a, h1, (hmem ..).mpr (.inr ⟨h, h2⟩)⟩
    · obtain ⟨q, a, h1, h2⟩ := hB.dense p hp _ hx
      exact ⟨q, a, h1, (hmem ..).mpr (.inl ⟨h, h2⟩)⟩

/-- **All names in the submodel.** There is a table in the model whose first `c` rows are given and
whose other rows are the tables in the submodel for sequences of tests. Its finite parts belong to
the submodel. -/
theorem exists_all_names (hm : Model W θ N) (hQN : Has N Q) (hTm : T.Mem N) (hTI : T.IsIn W)
    (hDN : D ∈ N) (hD : Table Q natPairs T.A (wide T.A T.W) D) (c : ℕ) {K₀ : ZFSet.{u}}
    (hK₀ : K₀ ∈ N)
    (hK₀t : Table Q ZFSet.omega T.A T.W K₀) : ∃ A ∈ W, ∃ R : ℕ → ZFSet.{u},
      (∀ K ∈ N, Table Q ZFSet.omega T.A T.W K → ∃ j, R j = K) ∧
      (∀ p a, ∀ e m : ℕ, e < c →
        (ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ A ↔
          ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D)) ∧
      (∀ p a, ∀ j m : ℕ,
        ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat (c + j)) (zfNat m)) a) ∈ A ↔
          ZFSet.pair p (ZFSet.pair (zfNat m) a) ∈ R j) ∧
      ∀ k, ∃ B ∈ N, Table Q natPairs T.A (wide T.A T.W) B ∧ ∀ p a, ∀ e m : ℕ, e < c + k →
        (ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ B ↔
          ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ A) := by
  have hNW := hm.elem.1
  have hPW := Q.P_mem
  have hlW := Q.le_mem
  have hAW := hTI.A
  have hWW := hTI.W
  have hω := omega_mem (M := W)
  have hgW : natPairs ∈ W := prod_mem hω hω
  have hJ := prod_mem hPW (prod_mem hω hAW)
  have hDW := hm.trans hDN
  let Tabs := ZFSet.sep (fun K ↦ TableB Q.P Q.le (ZFSet.prod Q.P (ZFSet.prod ZFSet.omega T.A))
    ZFSet.omega T.A T.W K) N
  have hTabs : Tabs ∈ W := sep_mem_of_definable (by unfold TableB; zfdef) hNW
  have hmT (K : ZFSet.{u}) : K ∈ Tabs ↔ K ∈ N ∧ Table Q ZFSet.omega T.A T.W K :=
    ZFSet.mem_sep.trans (and_congr_right fun _ ↦ tableB_iff)
  obtain ⟨l, hl, hlf, hlT, hlK⟩ := exists_listing_of hTabs
    (isCountableIn_of_subset hTabs hNW ZFSet.sep_subset hm.elem.2.1) ((hmT K₀).mpr ⟨hK₀, hK₀t⟩)
  choose R hRT hRl using hlT
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := W) Primrec.nat_add
  have hc := zfNat_mem (M := W) c
  let A := ZFSet.sep (fun x ↦ ∃ p ∈ Q.P, ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ s ∈ natPairs,
    s = ZFSet.pair e m ∧ ∃ a ∈ T.A, x = ZFSet.pair p (ZFSet.pair s a) ∧
      ((e ∈ zfNat c ∧ x ∈ D) ∨ (e ∉ zfNat c ∧ ∃ j ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair (zfNat c) j) e ∈ π ∧ ∃ K ∈ Tabs, ZFSet.pair j K ∈ l ∧
          ZFSet.pair p (ZFSet.pair m a) ∈ K))) (ZFSet.prod Q.P (ZFSet.prod natPairs T.A))
  have hA : A ∈ W := sep_mem_of_definable (by zfdef) (prod_mem hPW (prod_mem hgW hAW))
  have hmem (p a : ZFSet.{u}) (e m : ℕ) :
      ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ A ↔
        (e < c ∧ ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D) ∨
          (∃ j, c + j = e ∧ ZFSet.pair p (ZFSet.pair (zfNat m) a) ∈ R j) := by
    constructor
    · intro hx
      obtain ⟨-, p', -, e', -, m', -, s, -, rfl, a', -, h1, h2⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨rfl, h3⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h3
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      refine h2.imp (fun h ↦ ⟨zfNat_mem_iff.mp h.1, h.2⟩) ?_
      rintro ⟨-, j, hj, h3, K, -, h4, h5⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      refine ⟨j, ?_, hlf.2 _ _ _ (hRl j) h4 ▸ h5⟩
      have := (hpi _ _ _).mp h3
      omega
    · intro hx
      have h1 : p ∈ Q.P ∧ a ∈ T.A := by
        rcases hx with ⟨-, h1⟩ | ⟨j, -, h1⟩
        · exact ⟨(hD.mem h1).1, (hD.mem h1).2.2⟩
        · have := ((hmT _).mp (hRT j)).2.mem h1
          exact ⟨this.1, this.2.2⟩
      have h2 : ZFSet.pair (zfNat.{u} e) (zfNat m) ∈ natPairs :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1.1, ZFSet.pair_mem_prod.mpr ⟨h2, h1.2⟩⟩,
        p, h1.1, _, zfNat_mem_omega e, _, zfNat_mem_omega m, _, h2, rfl, a, h1.2, rfl, ?_⟩
      refine hx.imp (fun h ↦ ⟨zfNat_mem_iff.mpr h.1, h.2⟩) ?_
      rintro ⟨j, rfl, h3⟩
      exact ⟨fun h ↦ absurd (zfNat_mem_iff.mp h) (by omega), _,
        zfNat_mem_omega j, (hpi _ _ _).mpr rfl,
        _, hRT j, hRl j, h3⟩
  have hlow (p a : ZFSet.{u}) (e m : ℕ) (he : e < c) :
      ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ A ↔
        ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D := by
    rw [hmem]
    exact ⟨fun h ↦ h.elim And.right fun ⟨j, h, _⟩ ↦ by omega, fun h ↦ .inl ⟨he, h⟩⟩
  have hhigh (p a : ZFSet.{u}) (j m : ℕ) :
      ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat (c + j)) (zfNat m)) a) ∈ A ↔
        ZFSet.pair p (ZFSet.pair (zfNat m) a) ∈ R j := by
    rw [hmem]
    refine ⟨fun h ↦ h.elim (fun h ↦ by omega) fun ⟨i, h, h'⟩ ↦ ?_, fun h ↦ .inr ⟨j, rfl, h⟩⟩
    obtain rfl : i = j := by omega
    exact h'
  refine ⟨A, hA, R, fun K hK hKt ↦ (hlK K ((hmT K).mpr ⟨hK, hKt⟩)).imp fun j hj ↦
    hlf.2 _ _ _ (hRl j) hj, hlow, hhigh, fun k ↦ ?_⟩
  induction k with
  | zero => exact ⟨D, hDN, hD, fun p a e m he ↦ (hlow p a e m he).symm⟩
  | succ k ih =>
    obtain ⟨B, hBN, hB, hBA⟩ := ih
    obtain ⟨h1, h2⟩ := (hmT _).mp (hRT k)
    obtain ⟨B', hBN', hB', hBA'⟩ := exists_replaced hm hQN hTm.A hBN hB h1 h2 (c + k)
    refine ⟨B', hBN', hB', fun p a e m he ↦ ?_⟩
    rw [hBA']
    by_cases h : e = c + k
    · subst h
      rw [hhigh]
      simp
    · rw [hBA p a e m (by omega)]
      simp [h]

end

end TopologyByExample.Forcing.RandomGuess
