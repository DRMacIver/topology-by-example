/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeNames
import all TopologyByExample.Forcing.RandomGuess.MillerStep
import TopologyByExample.Forcing.RandomGuess.Limit
import TopologyByExample.Forcing.RandomGuess.MergeTests
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The forcing which codes a set has the one-step property

Let `N` be a good countable elementary submodel which contains the forcing which codes a set of
countable ordinals of the ground model. We apply the fusion which keeps names away from a point. All
names in `N` for sequences of lists are treated, and the requirements are the dense sets in `N` and
the names in `N` for sequences of relations. The resulting condition is generic, and it keeps the
submodel good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {ι r θ N Y d δ l : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {Q : ForcingPoset W} {κ : Type*}
  {x : κ → ℕ → Bool} {Z : Set κ} {S : Set Str} {y : ℕ → Bool} {z' : ℕ → ℕ → Bool} {e' : ℕ → Prop}

/-- Good submodels for a system see its point and its set of strings. -/
theorem sees_of_good (hm : ArithModel W θ N) (hT : (tests V y S d).Mem N)
    (hG : (tests V y S d).Good N) : Sees V (reals N) S y := by
  refine ⟨fun A hA hw ↦ ?_, fun A hA hAV hw ↦ catch_of_good hm hT hG hA hAV hw⟩
  obtain ⟨Q, hQ, hQA⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals N) Q ∧ ∀ i s, s ∈ A i ↔ Q (i, s) :=
    ⟨_, hA, fun _ _ ↦ Iff.rfl⟩
  have hAr := hm.arithClosed
  have h1 : weight (⋃ i, A i) ≠ ∞ := by
    refine ne_top_of_le_ne_top ?_ ((weight_iUnion_le _).trans (tsum_le_tsum hw))
    rw [ENNReal.tsum_geometric]
    simp
  obtain ⟨n, hn⟩ := passes_of_good hm hT hG (E := ⋃ i, A i) (by
    have : Ar (reals N) fun s : Str ↦ ∃ i : ℕ, Q (i, s) := by arith hAr [hQ]
    exact this.of_iff fun s ↦ by simp only [Set.mem_iUnion, hQA]) h1
  refine ⟨n, fun i hi z hz he ↦ hn z.length (hi.trans (le_length hz (hw i))) ?_⟩
  exact Set.mem_iUnion.mpr ⟨i, he ▸ hz⟩

/-- The set of strings of a good submodel catches its sequences of light sets. -/
theorem catches_of_good (hm : ArithModel W θ N) (hT : (tests V y S d).Mem N)
    (hG : (tests V y S d).Good N) {z : ℕ → ℕ → Bool} {f : ℕ → Prop} (hf : ∀ j, ¬ f j) :
    Catches V (reals N) S z f := by
  intro A hA hAV hw k j
  obtain ⟨Q, hQ, hQA⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals N) Q ∧ ∀ i s, s ∈ A i ↔ Q (i, s) :=
    ⟨_, hA, fun _ _ ↦ Iff.rfl⟩
  have hAr := hm.arithClosed
  obtain ⟨i, hi, h⟩ := catch_of_good hm hT hG (τ := fun i ↦ constRel (A i)) (by
    have : Ar (reals N) fun p : ℕ × ℕ ↦ ∃ c s : Str, p.2 = encode (c, s) ∧ Q (p.1, s) := by
      arith hAr [hQ]
    refine this.of_iff fun p ↦ ?_
    simp only [← hQA]
    rfl) (fun i ↦ constRel_mem (hAV i)) (fun i c ↦ by
      rw [valueAt_constRel]
      exact hw i) k
  rw [value_constRel] at h
  exact ⟨i, hi, h, fun j' _ hj ↦ (hf j' hj).elim⟩

/-! ### The requirements -/

/-- The requirement with number `k`, given by a listing `l` of the submodel: the condition is
stronger than a member of a dense set, avoids a point, and decides that a term of a sequence of
relations is caught. -/
def Req (Q : ForcingPoset W) (T : TestSystem.{u}) (N l : ZFSet.{u}) (z' : ℕ → ℕ → Bool)
    (e' : ℕ → Prop) (k : ℕ) (F : Set ℕ) : Prop :=
  (∀ X ∈ N, ZFSet.pair (zfNat k.unpair.1) X ∈ l → X ⊆ Q.P → Q.IsDense X → ∃ d ∈ X,
    natSet F ⊆ d) ∧
  (e' k → ∃ m, treeOf F ⊆ avoid (treeOf F) (z' k) m) ∧
  ∀ X ∈ N, ZFSet.pair (zfNat k.unpair.1) X ∈ l → Table Q ZFSet.omega T.B T.U X →
    ∃ n ≥ k, ∃ b ∈ T.hit, ZFSet.pair (natSet F) (ZFSet.pair (zfNat n) b) ∈ X

/-- The requirements are arithmetical. -/
private theorem ar_req {T : TestSystem.{u}} (hT : T.IsIn W) (hN : N ∈ W) (hl : l ∈ W)
    (hz : Ar (reals W) fun p : ℕ × ℕ ↦ z' p.1 p.2 = true) (he : Ar (reals W) e') {b : Set ℕ}
    (hb : b ∈ reals W) : Ar (reals W) fun p : ℕ × ℕ ↦ Req Q T N l z' e' p.1 (row b p.2) := by
  have hA := arithClosed_reals (V := W)
  have hPW := Q.P_mem
  have hlW := Q.le_mem
  have hBW := hT.B
  have hUW := hT.U
  have hhW := hT.hit
  have hω := omega_mem (M := W)
  have hJ := prod_mem hPW (prod_mem hω hBW)
  have hu1 : Primrec fun k : ℕ ↦ k.unpair.1 := Primrec.fst.comp .unpair
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := W) Primrec₂.natPair
  let Tabs := ZFSet.sep (fun K ↦ TableB Q.P Q.le (ZFSet.prod Q.P (ZFSet.prod ZFSet.omega T.B))
    ZFSet.omega T.B T.U K) N
  have hTabs : Tabs ∈ W := sep_mem_of_definable (by unfold TableB; zfdef) hN
  have hmT (K : ZFSet.{u}) : K ∈ Tabs ↔ K ∈ N ∧ Table Q ZFSet.omega T.B T.U K :=
    ZFSet.mem_sep.trans (and_congr_right fun _ ↦ tableB_iff)
  have h1 := (ar_definable (R := fun n F ↦ ∀ X ∈ N, ZFSet.pair n X ∈ l → X ⊆ Q.P → Q.IsDense X →
    ∃ d ∈ X, F ⊆ d) (by unfold ForcingPoset.IsDense ForcingPoset.Le; zfdef) hb).comp hA
      (f := fun p : ℕ × ℕ ↦ (p.1.unpair.1, p.2)) (Primrec.pair (hu1.comp .fst) .snd)
  have h2 := ar_definable (R := fun k F ↦ ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair i j) k ∈ π → ∀ X ∈ Tabs, ZFSet.pair i X ∈ l → ∃ n ∈ ZFSet.omega,
      n ∉ k ∧ ∃ b ∈ T.hit, ZFSet.pair F (ZFSet.pair n b) ∈ X) (by zfdef) hb
  have h3 := ar_treeOf hA hb
  have h4 := ar_lab hA hz
  obtain ⟨T', hT', hTt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals W) Q ∧ ∀ i s,
    s ∈ treeOf (row b i) ↔ Q (i, s) := ⟨_, h3, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBl⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals W) Q ∧ ∀ j m v,
    v = lab (z' j) m ↔ Q ((j, m), v) := ⟨_, h4, fun _ _ _ ↦ Iff.rfl⟩
  have h5 : Ar (reals W) fun p : ℕ × ℕ ↦ (e' p.1 → ∃ m : ℕ, ∀ t : Seq, T' (p.2, t) →
      ∀ (i : ℕ) (v : Str), m ≤ i → t[i]? = some v → ¬ B ((p.1, i), v)) := by
    arith hA [hT', hB, he]
  refine (h1.and hA (h5.and hA h2)).of_iff fun ⟨k, c⟩ ↦ and_congr Iff.rfl (and_congr
    (imp_congr_right fun _ ↦ exists_congr fun m ↦ ?_) ?_)
  · simp only [← hTt, ← hBl]
    refine forall₂_congr fun t ht ↦ ⟨fun h6 ↦ ⟨ht, fun i hi h7 ↦ h6 i _ hi h7 rfl⟩, ?_⟩
    rintro ⟨-, h6⟩ i v hi hv rfl
    exact h6 i hi hv
  · constructor
    · intro h X hX hXl hXt
      obtain ⟨n, hn, hnk, h⟩ := h _ (zfNat_mem_omega k.unpair.1) _ (zfNat_mem_omega k.unpair.2)
        ((hpi _ _ _).mpr (Nat.pair_unpair k).symm) X ((hmT X).mpr ⟨hX, hXt⟩) hXl
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, not_lt.mp fun h ↦ hnk (zfNat_mem_iff.mpr h), h⟩
    · intro h i hi j hj hij X hX hXl
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      have h7 : Nat.pair i j = k := ((hpi _ _ _).mp hij).symm
      obtain ⟨hXN, hXt⟩ := (hmT X).mp hX
      obtain ⟨n, hn, h⟩ := h X hXN (by rwa [← h7, Nat.unpair_pair]) hXt
      exact ⟨_, zfNat_mem_omega n, fun h ↦ (zfNat_mem_iff.mp h).not_ge hn, h⟩

/-- The set `P × (ω × {∅})`. -/
private noncomputable def zeroTable (P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod P (ZFSet.prod ZFSet.omega (zfNat 1))

private theorem mem_one {a : ZFSet.{u}} : a ∈ zfNat 1 ↔ a = zfNat 0 := by
  rw [mem_zfNat]
  exact ⟨fun ⟨m, hm, h⟩ ↦ by obtain rfl : m = 0 := by omega
                             exact h, fun h ↦ ⟨0, by omega, h⟩⟩

private theorem natSet_empty : natSet.{u} ∅ = zfNat 0 := by
  ext a
  constructor
  · intro h
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ h)
    exact (zfNat_mem_natSet.mp h).elim
  · intro h
    obtain ⟨m, hm, -⟩ := mem_zfNat.mp h
    exact absurd hm (Nat.not_lt_zero m)

/-- A name of a sequence of empty lists. -/
private theorem table_zero : Table Q ZFSet.omega (tests V y S d).A (tests V y S d).W
    (zeroTable Q.P) := by
  have h0 : encode ([] : List Str) = 0 := rfl
  have hA : zfNat.{u} 0 ∈ (tests V y S d).A := zfNat_mem_natSet.mpr ⟨[], h0⟩
  have hmem {p x a : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair x a) ∈ zeroTable Q.P ↔
      p ∈ Q.P ∧ x ∈ ZFSet.omega ∧ a = zfNat 0 := by
    rw [zeroTable, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, mem_one]
  refine ⟨fun w hw ↦ ?_, fun {p q x} hle hx ↦ ?_, fun h h' ↦ ?_, fun h ↦ ?_, fun p hp x hx ↦
    ⟨p, _, Q.le_refl p hp, hmem.mpr ⟨hp, hx, rfl⟩⟩⟩
  · obtain ⟨p, hp, w, hw', rfl⟩ := ZFSet.mem_prod.mp hw
    obtain ⟨m, hm, a, ha, rfl⟩ := ZFSet.mem_prod.mp hw'
    exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hm, mem_one.mp ha ▸ hA⟩⟩
  · obtain ⟨m, -, a, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp hx).2
    exact hmem.mpr ⟨hle.mem_left, (hmem.mp hx).2⟩
  · exact (hmem.mp h).2.2.trans (hmem.mp h').2.2.symm
  · obtain ⟨-, hx, rfl⟩ := hmem.mp h
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    refine mem_testsW.mpr ⟨⟨[], h0⟩, ?_⟩
    have : listSet 0 = ∅ := by
      ext s
      refine ⟨fun ⟨L, hL, hs⟩ ↦ ?_, fun h ↦ h.elim⟩
      rw [encode_injective (hL.trans h0.symm)] at hs
      exact (List.not_mem_nil hs).elim
    simp [this, weight]

/-- A name of a sequence of empty relations. -/
private theorem relNames_zero : RelNames V Q.P (zeroTable Q.P) := by
  have hmem {p x a : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair x a) ∈ zeroTable Q.P ↔
      p ∈ Q.P ∧ x ∈ ZFSet.omega ∧ a = zfNat 0 := by
    rw [zeroTable, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, mem_one]
  refine ⟨fun hF _ h ↦ ZFSet.pair_mem_prod.mpr ⟨hF, (ZFSet.pair_mem_prod.mp h).2⟩,
    fun h h' ↦ (hmem.mp h).2.2.trans (hmem.mp h').2.2.symm, fun h ↦ ⟨∅, ?_,
      (hmem.mp h).2.2.trans natSet_empty.symm, fun c ↦ ?_⟩, fun F hF i ↦
        ⟨F, subset_rfl, hF, _, hmem.mpr ⟨hF, zfNat_mem_omega i, rfl⟩⟩⟩
  · change natSet ∅ ∈ V
    exact natSet_empty ▸ nat_mem 0
  · have : valueAt ∅ c = ∅ := by
      ext s
      exact ⟨fun ⟨_, _, h⟩ ↦ h, fun h ↦ h.elim⟩
    simp [this, weight]

/-- Tables of names of sequences of relations. -/
private theorem relNames_of_table (hP : IsCodes V W x Z Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) {X : ZFSet.{u}}
    (hX : Table Q ZFSet.omega (tests V y S d).B (tests V y S d).U X) : RelNames V Q.P X where
  down {F G z} hF hFG h := by
    obtain ⟨m, -, a, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hX.sub h)).2
    exact hX.down ((hle _ _).mpr ⟨hF, (hX.mem h).1, natSet_mono hFG⟩) h
  unique h h' := hX.unique h h'
  small h := by
    obtain ⟨T, rfl⟩ := exists_natSet ((mem_powersetIn omega_mem).mp (hX.mem h).2.2).2
    obtain ⟨h1, h2⟩ := mem_testsU.mp (hX.small h)
    exact ⟨T, h1, rfl, h2⟩
  dense F hF i := by
    obtain ⟨p, a, h1, h2⟩ := hX.dense _ hF _ (zfNat_mem_omega i)
    obtain ⟨hp, -, hpF⟩ := (hle _ _).mp h1
    obtain ⟨F', rfl⟩ := exists_natSet (hP.omega p hp)
    exact ⟨F', subset_of_natSet hpF, hp, a, h2⟩

/-- Each requirement is met by conditions in a dense open set which is definable in the submodel. -/
private theorem exists_req (h : IsGround V ι r U) (hm : ArithModel W θ N) (hr : r ∈ N)
    (hPV : powersetIn V ZFSet.omega ∈ N) (hP : IsCodes V W (points V U) (indices V Y) Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hPN : Q.P ∈ N) (hlf : IsFunction l)
    (hlN : ∀ k : ℕ, ∃ X ∈ N, ZFSet.pair (zfNat k) X ∈ l)
    (he : ∀ j, e' j → ∃ l ∈ aleph1In V, l ∈ N ∧ l ∉ Y ∧ z' j = ptX (U l)) (k : ℕ) :
    ∃ K : ZFSet.{u} → Prop, BDef N (fun ρ ↦ K (ρ 1)) ∧
      (∀ F F', natSet F' ∈ Q.P → F' ⊆ F → K (natSet F) → K (natSet F')) ∧
      (∀ F, natSet F ∈ Q.P → ∃ F' ⊆ F, natSet F' ∈ Q.P ∧ K (natSet F')) ∧
      ∃ q ∈ N, RelNames V Q.P q ∧ ∀ F, natSet F ∈ Q.P → K (natSet F) → ∀ n ≥ k, ∀ T,
        ZFSet.pair (natSet F) (ZFSet.pair (zfNat n) (natSet T)) ∈ q → value T y ⊆ S →
          Req Q (tests V y S d) N l z' e' k F := by
  have hne := hm.nonempty
  have hω := hm.omega
  obtain ⟨X, hX, hXl⟩ := hlN k.unpair.1
  have hu {X'} (h : ZFSet.pair (zfNat k.unpair.1) X' ∈ l) : X' = X := hlf.2 _ _ _ h hXl
  -- the dense set
  obtain ⟨K₁, hK₁, hK₁o, hK₁d, hK₁R⟩ : ∃ K : ZFSet.{u} → Prop, BDef N (fun ρ ↦ K (ρ 1)) ∧
      (∀ F F', natSet F' ∈ Q.P → F' ⊆ F → K (natSet F) → K (natSet F')) ∧
      (∀ F, natSet F ∈ Q.P → ∃ F' ⊆ F, natSet F' ∈ Q.P ∧ K (natSet F')) ∧
      ∀ F, K (natSet F) → X ⊆ Q.P → Q.IsDense X → ∃ d ∈ X, natSet F ⊆ d := by
    by_cases hd : X ⊆ Q.P ∧ Q.IsDense X
    · refine ⟨fun F ↦ ∃ d ∈ X, ∀ n ∈ F, n ∈ d, by bdef hne, fun F F' _ hFF ⟨d, hd, h⟩ ↦
        ⟨d, hd, fun n hn ↦ h n (natSet_mono hFF hn)⟩, fun F hF ↦ ?_, fun F ⟨d, hd, h⟩ _ _ ↦
          ⟨d, hd, fun n hn ↦ h n hn⟩⟩
      obtain ⟨p, hpX, hp⟩ := hd.2 _ hF
      obtain ⟨hpP, -, hpF⟩ := (hle _ _).mp hp
      obtain ⟨F', rfl⟩ := exists_natSet (hP.omega p hpP)
      exact ⟨F', subset_of_natSet hpF, hpP, _, hpX, fun _ h ↦ h⟩
    · exact ⟨fun F ↦ F = F, by bdef hne, fun _ _ _ _ _ ↦ rfl, fun F hF ↦ ⟨F, subset_rfl, hF, rfl⟩,
        fun F _ h1 h2 ↦ (hd ⟨h1, h2⟩).elim⟩
  -- the point which is avoided
  obtain ⟨K₂, hK₂, hK₂o, hK₂d, hK₂R⟩ : ∃ K : ZFSet.{u} → Prop, BDef N (fun ρ ↦ K (ρ 1)) ∧
      (∀ F F', natSet F' ∈ Q.P → F' ⊆ F → K (natSet F) → K (natSet F')) ∧
      (∀ F, natSet F ∈ Q.P → ∃ F' ⊆ F, natSet F' ∈ Q.P ∧ K (natSet F')) ∧
      ∀ F, K (natSet F) → e' k → ∃ m, treeOf F ⊆ avoid (treeOf F) (z' k) m := by
    by_cases hk : e' k
    · obtain ⟨β, hβ, hβN, hβY, hz⟩ := he k hk
      obtain ⟨K, hK, hKa⟩ := par_avoid.bdef hm (h.stage_mem hm hr hPV hβ hβN)
      have h0 := hm.nat 0
      refine ⟨fun F ↦ K (zfNat 0) F, ?_, fun F F' _ hFF h1 ↦ ?_, fun F hF ↦ ?_, fun F h1 _ ↦ ?_⟩
      · have e : BDef N fun ρ ↦ ∃ o ∈ ZFSet.omega, o = zfNat 0 ∧ K o (ρ 1) := by
          have e' : BDef N fun ρ ↦ K (ρ 0) (ρ 2) := bdef_reindex hK fun | 0 => 0 | _ => 2
          bdef hne [e', hK]
        refine e.of_iff fun ρ ↦ ⟨fun ⟨o, _, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, zfNat_mem_omega 0, rfl, h⟩⟩
      · obtain ⟨m, hm'⟩ := (hKa 0 F).mp h1
        exact (hKa 0 F').mpr ⟨m, fun s hs ↦ ⟨hs, (hm' (hFF hs)).2⟩⟩
      · obtain ⟨F', h1, h2, h3⟩ := exists_avoiding h hP hF hβ hβY
        exact ⟨F', h1, h2, (hKa 0 F').mpr h3⟩
      · rw [hz]
        exact (hKa 0 F).mp h1
    · exact ⟨fun F ↦ F = F, by bdef hne, fun _ _ _ _ _ ↦ rfl, fun F hF ↦ ⟨F, subset_rfl, hF, rfl⟩,
        fun F _ h ↦ (hk h).elim⟩
  -- the names
  obtain ⟨q, hq, hqr, hqR⟩ : ∃ q ∈ N, RelNames V Q.P q ∧
      (Table Q ZFSet.omega (tests V y S d).B (tests V y S d).U X → q = X) := by
    by_cases hXt : Table Q ZFSet.omega (tests V y S d).B (tests V y S d).U X
    · exact ⟨X, hX, relNames_of_table hP hle hXt, fun _ ↦ rfl⟩
    · exact ⟨_, prod_in hm.model hPN (prod_in hm.model hω (hm.nat 1)), relNames_zero,
        fun h ↦ (hXt h).elim⟩
  refine ⟨fun F ↦ K₁ F ∧ K₂ F, by bdef hne [hK₁, hK₂], fun F F' hF hFF h ↦
    ⟨hK₁o F F' hF hFF h.1, hK₂o F F' hF hFF h.2⟩, fun F hF ↦ ?_, q, hq, hqr,
    fun F hF hK n hn T hT hv ↦ ⟨fun X' _ hX' h1 h2 ↦ ?_, hK₂R F hK.2, fun X' _ hX' ht ↦ ?_⟩⟩
  · obtain ⟨F₁, h1, h2, h3⟩ := hK₁d F hF
    obtain ⟨F₂, h4, h5, h6⟩ := hK₂d F₁ h2
    exact ⟨F₂, h4.trans h1, h5, hK₁o _ _ h5 h4 h3, h6⟩
  · obtain rfl := hu hX'
    exact hK₁R F hK.1 h1 h2
  · obtain rfl := hu hX'
    obtain rfl := hqR ht
    obtain ⟨T', hT', he', -⟩ := hqr.small hT
    obtain rfl := natSet_injective he'
    exact ⟨n, hn, _, mem_testsHit.mpr ⟨hT', hv⟩, hT⟩

/-! ### The condition -/

/-- Restrictions of stronger conditions are contained in the conditions of the submodel. -/
private theorem cut_subset_of (hP : IsCodes V W x Z Q.P) {R G F : Set ℕ} {t : Seq}
    (hR : natSet R ∈ Q.P) (hRG : R ⊆ G) (ht : t ∈ treeOf R)
    (h : restrict (treeOf G) t ⊆ treeOf F) : cut R t ⊆ F :=
  hP.subset (hP.cut_mem hR ht) (treeOf_cut R t ▸ fun _ hs ↦ h ⟨hRG hs.1, hs.2⟩)

/-- **The result of the fusion for a good submodel.** -/
private theorem exists_fused_condition (h : IsGround V ι r U) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hr : r ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N) (hY : Y ∈ W)
    (hP : IsCodes V W (points V U) (indices V Y) Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hQN : Has N Q) (hδ : δ ∈ aleph1In V)
    (hT : (sys V U δ).Mem N) (hG : (sys V U δ).Good N) {D R : ZFSet.{u}} (hDN : D ∈ N)
    (hD : Table Q grid (sys V U δ).A (wide (sys V U δ).A (sys V U δ).W) D) (hRN : R ∈ N)
    (hRf : ZFSet.IsFunc ZFSet.omega Q.P R) {c : ℕ} {g : ℕ → ℕ → ℕ} {n : ℕ → ℕ}
    (hgi : ∀ i, ∀ e < c, ∀ m < i, ZFSet.pair (apply R (zfNat i))
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat (g e m))) ∈ D)
    (hgy : ∀ e < c, ∀ m ≥ n e, FreeAt (ptY (U δ)) (g e m)) :
    ∃ G : Set ℕ, natSet G ∈ Q.P ∧ (∃ i : ℕ, natSet G ⊆ apply R (zfNat i)) ∧
      (∀ X ∈ N, X ⊆ Q.P → Q.IsDense X → ∃ m, ∀ t ∈ treeOf G, m ≤ t.length →
        ∃ F ∈ reals N, natSet F ∈ Q.P ∧ (∃ d ∈ X, natSet F ⊆ d) ∧
          restrict (treeOf G) t ⊆ treeOf F) ∧
      (∀ X ∈ N, Table Q ZFSet.omega (sys V U δ).B (sys V U δ).U X → ∀ k, ∃ m, ∀ t ∈ treeOf G,
        m ≤ t.length → ∃ F, natSet F ∈ Q.P ∧ restrict (treeOf G) t ⊆ treeOf F ∧
          ∃ n ≥ k, ∃ b ∈ (sys V U δ).hit, ZFSet.pair (natSet F) (ZFSet.pair (zfNat n) b) ∈ X) ∧
      (∀ e < c, ∃ m, ∀ t ∈ treeOf G, m ≤ t.length → ∀ m' ≥ n e, ∃ m₁, ∀ t' ∈ treeOf G, t <+: t' →
        m₁ ≤ t'.length → ∃ F a, natSet F ∈ Q.P ∧ restrict (treeOf G) t' ⊆ treeOf F ∧
          ZFSet.pair (natSet F) (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m')) (zfNat a)) ∈ D ∧
            FreeAt (ptY (U δ)) a) ∧
      ∀ K ∈ N, Table Q ZFSet.omega (sys V U δ).A (sys V U δ).W K → ∃ m, ∀ t ∈ treeOf G,
        m ≤ t.length → ∃ q, ∀ m' ≥ q, ∃ m₁, ∀ t' ∈ treeOf G, t <+: t' → m₁ ≤ t'.length →
          ∃ F a, natSet F ∈ Q.P ∧ restrict (treeOf G) t' ⊆ treeOf F ∧
            ZFSet.pair (natSet F) (ZFSet.pair (zfNat m') (zfNat a)) ∈ K ∧
              FreeAt (ptY (U δ)) a := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hPN := hQN.carrier
  have hNW : N ∈ W := hm.model.elem.1
  have hTI : (sys V U δ).IsIn W := by
    have := h.isIn ⟨δ, hδ, rfl⟩
    exact ⟨hP.sub this.A, hP.sub this.W, hP.sub this.bad, hP.sub this.B, hP.sub this.U,
      hP.sub this.hit, hP.sub this.X, hP.sub this.K⟩
  have hf (z : ℕ → ℕ → Bool) (f : ℕ → Prop) (hf : ∀ j, f j → ∃ β ∈ δ, β ∉ N) (j : ℕ) : ¬ f j := by
    intro hj
    obtain ⟨β, hβ, hβN⟩ := hf j hj
    exact hβN ((hG.trace β (isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ)).mpr hβ)
  obtain ⟨z, z', f, e, e', b, hL, he, hfN⟩ := exists_lists_at h hP.sub hm hr hPV Q.P_mem hY hδ
    fun z f h1 ↦ catches_of_good hm hT hG (hf z f fun j hj ↦
      let ⟨β, h2, h3, _⟩ := h1 j hj
      ⟨β, h2, h3⟩)
  obtain rfl : f = fun _ ↦ False := funext fun j ↦ propext ⟨hf z f hfN j, False.elim⟩
  obtain ⟨l, hl, hlf, hlN, hlX⟩ := exists_listing hm
  obtain ⟨A, hA, K, hK, hAlow, hAhigh, hAB⟩ := exists_all_names hm.model hQN hT hTI hDN hD c
    (prod_in hm.model hPN (prod_in hm.model hω (hm.nat 1))) table_zero
  -- the tables
  have htab (k : ℕ) : ∃ Dc', Decided Q.P Dc' ∧ TabledIn N Dc' ∧
      ∀ F e m a, e < c + k → (Dc' F e m a ↔ tabDc A F e m a) := by
    obtain ⟨B, hBN, hB, hBA⟩ := hAB k
    exact ⟨tabDc B, decided_of_table hP hle hB, ⟨B, hBN, fun _ _ _ _ ↦ Iff.rfl⟩,
      fun F e m a he ↦ hBA _ _ e m he⟩
  have hnames : Decided Q.P (tabDc A) := by
    have h1 (e : ℕ) := htab (e + 1)
    choose Dc' h1 _ h2 using h1
    have h3 (F : Set ℕ) (e m a : ℕ) : Dc' e F e m a ↔ tabDc A F e m a := h2 e F e m a (by omega)
    refine ⟨fun {F G e m a} hF hFG h ↦ (h3 ..).mp ((h1 e).down hF hFG ((h3 ..).mpr h)),
      fun {F e m a a'} h h' ↦ (h1 e).unique ((h3 ..).mpr h) ((h3 ..).mpr h'),
      fun {F e m a} h ↦ (h1 e).small ((h3 ..).mpr h), fun F hF e m ↦ ?_⟩
    obtain ⟨F', h4, h5, a, h6⟩ := (h1 e).dense F hF e m
    exact ⟨F', h4, h5, a, (h3 ..).mp h6⟩
  have hag : Agenda V W N Q.P (setS (U δ)) (ptY (U δ)) (tabDc A)
      (Req Q (sys V U δ) N l z' e') c := by
    refine ⟨hnames, fun b hb ↦ ar_decided hA (fun _ _ _ _ ↦ Iff.rfl) hb,
      fun b hb ↦ ar_req hTI hNW hl hL.near hL.ar_e' hb, htab, fun Dc' h1 ⟨B, hBN, hB⟩ F hF d ↦
        exists_readsC h hc hY Q.P_mem hP h1 (hm.model.trans hBN) hB hF d,
      exists_req h hm hr hPV hP hle hPN hlf hlN fun j hj ↦ (he j hj).2⟩
  -- the start
  have hRfn := isFunction_of_isFunc hRf
  have hRP (i : ℕ) : apply R (zfNat i) ∈ Q.P := apply_mem_codomain hRf (zfNat_mem_omega i)
  have hRm (i : ℕ) : ZFSet.pair (zfNat i) (apply R (zfNat i)) ∈ R :=
    pair_apply_mem hRfn ((dom_eq_of_isFunc hRf).symm ▸ zfNat_mem_omega i)
  have hRs (i : ℕ) : ∃ F : Set ℕ, apply R (zfNat i) = natSet F := by
    obtain ⟨F, hF⟩ := exists_natSet (hP.omega _ (hRP i))
    exact ⟨F, hF.symm⟩
  choose ρ hρ using hRs
  have hρA : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ ρ (2 * p.1 + c + 2) := by
    have h1 := (ar_of_bdef hm (R := fun i m _ _ _ ↦ ∃ p ∈ Q.P, ZFSet.pair i p ∈ R ∧ m ∈ p)
      (by bdef hne)).comp hm.arithClosed (f := fun p : ℕ × ℕ ↦ (2 * p.1 + c + 2, p.2, 0, 0, 0))
        (by have := hm.arithClosed; arith this [Primrec.nat_mul])
    refine h1.of_iff fun ⟨i, m⟩ ↦ ⟨fun ⟨p, _, hp, hmp⟩ ↦ ?_, fun h ↦
      ⟨_, hRP _, hRm (2 * i + c + 2), (hρ _).symm ▸ zfNat_mem_natSet.mpr h⟩⟩
    have h2 := hRfn.2 _ _ _ hp (hRm _)
    exact zfNat_mem_natSet.mp (hρ (2 * i + c + 2) ▸ h2 ▸ hmp)
  obtain ⟨G, -, hGP, ⟨i, hGr⟩, hGk, hGe⟩ := hag.exists_condition hm hP hPN hPV hL
    (sees_of_good hm hT hG) (ar_mono hP.sub (V := V) (by
      have := row_mem (arithClosed_reals (V := V)) (h.real δ hδ).1 0
      simpa [Ar, ptY, pt] using this)) (fun j hj F _ h ↦ h.2.1 hj)
    (r := fun i ↦ ρ (2 * i + c + 2)) hρA
    (fun i ↦ hρ _ ▸ hRP _) (n := n) (g := g) (fun i e he m hm' ↦ by
      have h1 := hgi (2 * i + c + 2) e he m (by omega)
      rw [hρ] at h1
      exact (hAlow _ _ e m he).mpr h1) hgy
  refine ⟨G, hGP, ⟨2 * i + c + 2, hρ _ ▸ natSet_mono hGr⟩, fun X hX hXP hXd ↦ ?_,
    fun X hX hXt k ↦ ?_, fun e he ↦ ?_, fun X hX hXt ↦ ?_⟩
  · obtain ⟨k, hk⟩ := hlX X hX
    refine (hGk (Nat.pair k 0)).imp fun m h1 t ht hl ↦ ?_
    obtain ⟨F, hF, hFP, h2, h3⟩ := h1 t ht hl
    exact ⟨F, hF, hFP, h2.1 X hX (by rwa [Nat.unpair_pair]) hXP hXd, h3⟩
  · obtain ⟨j, hj⟩ := hlX X hX
    refine (hGk (Nat.pair j k)).imp fun m h1 t ht hl ↦ ?_
    obtain ⟨F, hF, hFP, h2, h3⟩ := h1 t ht hl
    obtain ⟨n, hn, h4⟩ := h2.2.2 X hX (by rwa [Nat.unpair_pair]) hXt
    exact ⟨F, hFP, h3, n, (Nat.right_le_pair j k).trans hn, h4⟩
  · refine (hGe e).imp fun m h1 t ht hl m' hm' ↦ ?_
    obtain ⟨q, hq, h2⟩ := h1 t ht hl
    refine (h2 m' (hq he ▸ hm')).imp fun m₁ h3 t' ht' htt hl' ↦ ?_
    obtain ⟨F, -, hFP, h4, a, h5, h6⟩ := h3 t' ht' htt hl'
    exact ⟨F, a, hFP, h4, (hAlow _ _ e m' he).mp h5, h6⟩
  · obtain ⟨j, rfl⟩ := hK X hX hXt
    refine (hGe (c + j)).imp fun m h1 t ht hl ↦ ?_
    obtain ⟨q, -, h2⟩ := h1 t ht hl
    refine ⟨q, fun m' hm' ↦ (h2 m' hm').imp fun m₁ h3 t' ht' htt hl' ↦ ?_⟩
    obtain ⟨F, -, hFP, h4, a, h5, h6⟩ := h3 t' ht' htt hl'
    exact ⟨F, a, hFP, h4, (hAhigh _ _ j m').mp h5, h6⟩

/-! ### The one-step property -/

/-- Lists which are not bad avoid the point. -/
private theorem freeAt_iff {a : ℕ} : FreeAt y a ↔ zfNat a ∉ (tests V y S d).bad := by
  rw [mem_testsBad]
  exact ⟨fun h ⟨s, hs, he⟩ ↦ h s hs he, fun h s hs he ↦ h ⟨s, hs, he⟩⟩

section

variable {M : CTM.{u}} {O J D g q r₀ : ZFSet.{u}}

/-- The weakest condition belongs to the submodels. -/
private theorem one_mem_submodel (hm : ArithModel W θ N) : codeT.{u} fullTree ∈ N := by
  have hA := hm.arithClosed
  have : Ar (reals N) fun n : ℕ ↦ ∃ s : Seq, (∀ (i : ℕ) (v : Str), s[i]? = some v →
      v.length = len i) ∧ encode s = n := by arith hA [primrec_len]
  unfold Ar at this
  have h : {n | ∃ s ∈ fullTree, encode s = n} ∈ reals N := by
    simpa [fullTree] using this
  exact h

/-- **The one-step property for a good submodel.** -/
private theorem oneStep_of_param (h : IsGround V ι r U) (hVM : V ⊆ M.carrier) (hY : Y ∈ M.carrier)
    (hc : Catching V M.carrier U) (hδ : δ ∈ aleph1In V) (hJ : (sys V U δ).Merges O J)
    {z : ZFSet.{u}} (hz : ∀ θ N, Model M.carrier θ N → z ∈ N → ArithModel M.carrier θ N ∧
      r ∈ N ∧ powersetIn V ZFSet.omega ∈ N ∧ O ∈ N ∧ J ∈ N) :
    OneStep M (sys V U δ) (codePoset h hVM hY) z := by
  intro θ N D r₀ g c n hθ hθr hθ1 hpow hNe hPN hlN hzN hT hG hDN hD hrN hgN hint hfree
  obtain ⟨hm, hr, hPV, hO, hJN⟩ := hz θ N ⟨hθ, hθr, hθ1, hNe⟩ hzN
  let Q := codePoset h hVM hY
  have hP : IsCodes V M.carrier (points V U) (indices V Y) Q.P := isCodes_codePoset h hVM hY hc
  have hle (p q : ZFSet.{u}) : Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q := codePoset_le h hVM hY
  have hQN : Has N Q := ⟨hPN, hlN⟩
  have hTI : (sys V U δ).IsIn M.carrier := by
    have := h.isIn ⟨δ, hδ, rfl⟩
    exact ⟨hVM this.A, hVM this.W, hVM this.bad, hVM this.B, hVM this.U, hVM this.hit,
      hVM this.X, hVM this.K⟩
  obtain ⟨D₀, hD₀, h1, h2, -, -⟩ := exists_start_table hm.model hQN hT hDN hD hgN hint
  -- the given values
  have hga (e m : ℕ) : ∃ a : ℕ, apply g (ZFSet.pair (zfNat e) (zfNat m)) = zfNat a := by
    have := apply_mem_codomain hint.double.func
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)
    obtain ⟨a, ha⟩ := mem_omega_iff.mp (natSet_subset _ this)
    exact ⟨a, ha⟩
  choose a ha using hga
  obtain ⟨G, hGP, ⟨i, hGi⟩, hgen, hcat, hlow, hrow⟩ := exists_fused_condition h hc hm hr hPV hY hP
    hle hQN hδ hT hG hD₀ h1 hrN hint.func (g := a) (n := n) (fun i e he m hm' ↦
      (h2 _ _ (zfNat_mem_iff.mpr he) _ _).mp (ha e m ▸ hint.decides i e he m hm'))
    fun e he m hm' ↦ freeAt_iff.mpr (ha e m ▸ hfree e he m hm')
  -- conditions below the new condition
  have hbel {u : ZFSet.{u}} (hu : Q.Le u (natSet G)) :
      ∃ R : Set ℕ, u = natSet R ∧ natSet R ∈ Q.P ∧ R ⊆ G := by
    obtain ⟨huP, -, huG⟩ := (hle _ _).mp hu
    obtain ⟨R, rfl⟩ := exists_natSet (hP.omega u huP)
    exact ⟨R, rfl, huP, subset_of_natSet huG⟩
  have hlong {R : Set ℕ} (hR : natSet R ∈ Q.P) (m : ℕ) : ∃ t ∈ treeOf R, m ≤ t.length := by
    have hRc := ((hP.mem R).mp hR).2.2
    obtain ⟨t, ht, -, hl⟩ := hRc.exists_length hRc.root m
    exact ⟨t, ht, hl⟩
  have hcutF {R F : Set ℕ} {t : Seq} (hR : natSet R ∈ Q.P) (hRG : R ⊆ G) (ht : t ∈ treeOf R)
      (hF : natSet F ∈ Q.P) (h : restrict (treeOf G) t ⊆ treeOf F) :
      Q.Le (natSet (cut R t)) (natSet F) :=
    (hle _ _).mpr ⟨hP.cut_mem hR ht, hF, natSet_mono (cut_subset_of hP hR hRG ht h)⟩
  have hcutR {R : Set ℕ} {t : Seq} (hR : natSet R ∈ Q.P) (ht : t ∈ treeOf R) :
      Q.Le (natSet (cut R t)) (natSet R) :=
    (hle _ _).mpr ⟨hP.cut_mem hR ht, hR, natSet_mono (cut_subset R t)⟩
  have hNg : IsNGenericIn M.carrier Q N (natSet G) := by
    refine generic_of_fusion hP hle hGP fun X hX hXP hXd ↦ (hgen X hX hXP hXd).imp
      fun m h3 t ht hl ↦ ?_
    obtain ⟨F, hF, hFP, hFd, h4⟩ := h3 t ht hl
    have hne := hm.nonempty
    have hFN : natSet F ∈ N := hF
    obtain ⟨d, hdN, hd⟩ := hm.model.pick (sep_mem_model hm.model hX
      (R := fun d ↦ ∀ n ∈ natSet F, n ∈ d) (by bdef hne)) (by
        obtain ⟨d, hd, h5⟩ := hFd
        exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, fun n hn ↦ h5 hn⟩⟩)
    obtain ⟨hdX, hFd⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨F', rfl⟩ := exists_natSet (hP.omega d (hXP hdX))
    exact ⟨F', hdN, hdX, fun s hs ↦ subset_of_natSet (fun n hn ↦ hFd n hn) (h4 hs)⟩
  have hR : ({(sys V U δ).W} : ZFSet.{u}) ∈ N := by
    have := elemSubmodel_upair_mem hm.model.mem hm.model.regular hm.model.omega
      hm.model.elem.2.2 hT.W hT.W
    simpa using this
  have hgood : GoodAt (sys V U δ) {(sys V U δ).W} Q N (natSet G) := by
    refine goodAt_iff.mpr (Relative.goodAt_of_rows hm.model hQN hT hR hO hJN hJ.relative
      (fun _ a b hab hb ↦ by_contra fun hb' ↦ hJ.up a b hab hb' hb) (fun _ _ _ _ h ↦ h)
      (fun ρ hρ K hK hKt u hu ↦ ?_) fun X hX hXt u hu k ↦ ?_)
    · obtain rfl := ZFSet.mem_singleton.mp hρ
      obtain ⟨R, rfl, hRP, hRG⟩ := hbel hu
      obtain ⟨m, h3⟩ := hrow K hK hKt
      obtain ⟨t, ht, hl⟩ := hlong hRP m
      obtain ⟨k, h4⟩ := h3 t (hRG ht) hl
      refine ⟨_, hcutR hRP ht, k, fun m' hm' w hw b hb hbad ↦ ?_⟩
      obtain ⟨hwP, -, hwR⟩ := (hle _ _).mp hw
      obtain ⟨R', rfl⟩ := exists_natSet (hP.omega w hwP)
      have hsub := subset_of_natSet hwR
      obtain ⟨m₁, h5⟩ := h4 m' hm'
      obtain ⟨t', ht', hl'⟩ := hlong hwP (max m₁ t.length)
      have htt : t <+: t' := by
        have h6 : t' ∈ restrict (treeOf R) t := treeOf_cut R t ▸ hsub ht'
        rcases h6.2 with h7 | h7
        · exact (h7.eq_of_length_le ((le_max_right ..).trans hl')) ▸ List.prefix_rfl
        · exact h7
      have hRG' := (hsub.trans (cut_subset R t)).trans hRG
      obtain ⟨F, a', hFP, h6, h7, h8⟩ := h5 t' (hRG' ht') htt ((le_max_left ..).trans hl')
      obtain rfl := hKt.unique (hKt.down (hcutR hwP ht') hb)
        (hKt.down (hcutF hwP hRG' ht' hFP h6) h7)
      exact freeAt_iff.mp h8 hbad
    · obtain ⟨R, rfl, hRP, hRG⟩ := hbel hu
      obtain ⟨m, h3⟩ := hcat X hX hXt k
      obtain ⟨t, ht, hl⟩ := hlong hRP m
      obtain ⟨F, hFP, h4, n', hn, b, hb, h5⟩ := h3 t (hRG ht) hl
      exact ⟨_, hcutR hRP ht, n', hn, b, hb, hXt.down (hcutF hRP hRG ht hFP h4) h5⟩
  refine ⟨natSet G, ((hle _ _).mpr ⟨hGP, (hint.below i).mem_left, hGi⟩ : Q.Le _ _).trans
    (hint.below i), hNg, fun 𝒢 h𝒢 hG𝒢 ↦ ⟨goodR_singleton.mp (goodR_of_goodAt hm.model hpow hQN
      (one_mem_submodel hm) hT hTI hR hG.trace hNg hgood h𝒢 hG𝒢),
        fun e he m' hm' p hp b hb hbad ↦ ?_⟩⟩
  obtain ⟨w, hw, hwp, hwG⟩ := h𝒢.directed hp hG𝒢
  obtain ⟨R, rfl, hRP, hRG⟩ := hbel hwG
  obtain ⟨m, h3⟩ := hlow e he
  obtain ⟨t, ht, hl⟩ := hlong hRP m
  obtain ⟨m₁, h4⟩ := h3 t (hRG ht) hl m' hm'
  obtain ⟨t', ht', htt, hl'⟩ := ((hP.mem R).mp hRP).2.2.exists_length ht m₁
  obtain ⟨F, a', hFP, h5, h6, h7⟩ := h4 t' (hRG ht') htt hl'
  have h8 := (h2 _ _ (zfNat_mem_iff.mpr he) _ _).mp hb
  obtain rfl := h1.unique (h1.down ((hcutR hRP ht').trans hwp) h8)
    (h1.down (hcutF hRP hRG ht' hFP h5) h6)
  exact freeAt_iff.mp h7 hbad

/-- **The forcing which codes a set has the one-step property** for the systems of tests of the
ground model, in all larger models which are supplied with good submodels. The parameter `p₀` does
not depend on the larger model and on the set. -/
theorem exists_oneStep_codePoset (h : IsGround V ι r U) : ∃ p₀ ∈ V, ∀ (M : CTM.{u})
    (hVM : V ⊆ M.carrier), Supplied M.carrier (systems V U) → ∀ T ∈ systems V U,
      ∀ (Y : ZFSet.{u}) (hY : Y ∈ M.carrier) (z : ZFSet.{u}),
        (∀ θ N, Model M.carrier θ N → z ∈ N → p₀ ∈ N) → OneStep M T (codePoset h hVM hY) z := by
  obtain ⟨c, hcV, hcN⟩ := exists_fusion_param h
  obtain ⟨O, hO, J, hJ, hm⟩ := exists_merges_systems V U
  refine ⟨ZFSet.pair c (ZFSet.pair O J), pair_mem hcV (pair_mem hO hJ),
    fun M hVM hs T hT Y hY z hz ↦ ?_⟩
  have hc := catching_of_supplied hVM hs
  have hmT := hm T hT
  obtain ⟨δ, hδ, rfl⟩ := hT
  suffices hz' : ∀ θ N, Model M.carrier θ N → z ∈ N → ArithModel M.carrier θ N ∧ r ∈ N ∧
      powersetIn V ZFSet.omega ∈ N ∧ O ∈ N ∧ J ∈ N from
    fun {_ _ _ _ _ _ _} ↦ oneStep_of_param h hVM hY hc hδ hmT hz'
  intro θ N hN hzN
  have hp {x y} (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hN.mem hN.regular
    hN.elem.2.2 h
  obtain ⟨h1, h2⟩ := hp (hz θ N hN hzN)
  obtain ⟨h3, h4, -, h5⟩ := hcN M.carrier θ N hN h1
  exact ⟨h3, h4, h5, hp h2⟩

end

end TopologyByExample.Forcing.RandomGuess
