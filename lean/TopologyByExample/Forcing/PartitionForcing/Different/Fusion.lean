/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.PartitionForcing.Different.Reduce
public import TopologyByExample.Forcing.PartitionForcing.Different.Reflect
public import TopologyByExample.Forcing.Sequence.Subtrees
import Mathlib.Tactic.Linarith

/-!
# Fusion of wide trees

Let `K` be a set of wide trees in which each of countably many requirements can be met at a finite
level by a tree which keeps the nodes up to a given length. Then one wide tree meets all of them,
each by a finite set of trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D K p q s t S T U : ZFSet.{u}} {k m n : ℕ}

/-- The empty sequence has length zero. -/
theorem lh_empty : lh (∅ : ZFSet.{u}) = 0 := by
  refine lh_eq empty_mem_finSeqs_omega (ZFSet.ext fun x ↦ ?_)
  exact iff_of_false (fun h ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp h
    exact ZFSet.notMem_empty _ hy) (ZFSet.notMem_empty x)

omit [TransitiveModel V] in
/-- The empty sequence belongs to every wide tree. -/
theorem IsWide.empty_mem (h : IsWide V T) : (∅ : ZFSet.{u}) ∈ T := by
  obtain ⟨s, hs⟩ := h.ne
  exact h.down s hs _ empty_mem_finSeqs_omega (ZFSet.empty_subset _)

/-- Splitting by the size of a set of the model. -/
theorem inj_succs_iff {A : ZFSet.{u}} (hA : A ∈ V) (hn : size A = n) (hT : IsWide V T)
    (ht : t ∈ T) : HasInjectionIn V A (succs T t) ↔ Splits n T t := by
  rw [hasInjectionIn_iff_size hA (succs_mem hT.mem (trans hT.mem ht))
    (Set.encard_ne_top_iff.mpr (finite_succs hT.sub (hT.sub ht))), hn, Splits]

/-- The step of the fusion. -/
private def Next (V : Set ZFSet.{u}) (D n T b U b' : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega.{u}, ∃ m' ∈ ZFSet.omega.{u}, ∃ h ∈ ZFSet.omega.{u},
    (∃ h₀ ∈ ZFSet.omega.{u}, b = ZFSet.pair m h₀) ∧ b' = ZFSet.pair m' h ∧ U ⊆ T ∧
    (∀ t ∈ T, dom t ⊆ m → t ∈ U) ∧
    (∀ t ∈ U, m ⊆ dom t → HasInjectionIn V (insert n n) (succs U t)) ∧
    (∀ t ∈ U, h ⊆ dom t → ZFSet.pair n (subtreeAt U t) ∈ D) ∧ m ∈ m' ∧
    ∀ t ∈ U, m' ⊆ dom t →
      HasInjectionIn V (ZFSet.prod (zfNat 2) (insert (insert n n) (insert n n))) (succs U t)

private theorem definable_next (hD : D ∈ V) : DefinablePred V fun ρ ↦
    Next V D (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hi := definable_hasInjectionIn (V := V)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  unfold Next
  zfdef [hi, DefTerm.succs (.var _) (.var _), DefTerm.subtreeAt (.var _) (.var _),
    DefTerm.prod (.const h2) (.succ (.succ (.var _)))]

/-- A sequence of trees produced by the fusion. -/
private structure Chain (V : Set ZFSet.{u}) (K D : ZFSet.{u}) (a : ℕ → ZFSet.{u}) (μ η : ℕ → ℕ) :
    Prop where
  mem : ∀ i, a i ∈ K
  wide : ∀ i, IsWide V (a i)
  sub : ∀ i, a (i + 1) ⊆ a i
  low : ∀ i, ∀ t ∈ a i, lh t ≤ μ i → t ∈ a (i + 1)
  thick : ∀ i, ∀ t ∈ a (i + 1), μ i ≤ lh t → Splits (i + 1) (a (i + 1)) t
  hit : ∀ i, ∀ t ∈ a (i + 1), η (i + 1) ≤ lh t → ZFSet.pair (zfNat i) (subtreeAt (a (i + 1)) t) ∈ D
  inc : ∀ i, μ i < μ (i + 1)

private theorem exists_chain (hK : K ∈ V) (hKw : ∀ T ∈ K, IsWide V T) (hD : D ∈ V)
    (hstep : ∀ (n : ℕ), ∀ T ∈ K, ∀ m k, 1 ≤ k → (∀ t ∈ T, m ≤ lh t → Splits (2 * k) T t) →
      ∃ U ∈ K, ∃ h, Reduced V (sectionOf D (zfNat n)) T m k U h) (hp : p ∈ K) :
    ∃ e ∈ V, ∃ a μ η, a 0 = p ∧ Chain V K D a μ η ∧ ZFSet.IsFunc ZFSet.omega
      (ZFSet.prod K (ZFSet.prod ZFSet.omega ZFSet.omega)) e ∧
      ∀ i, apply e (zfNat i) = ZFSet.pair (a i) (ZFSet.pair (zfNat (μ i)) (zfNat (η i))) := by
  obtain ⟨m₀, hm₀⟩ := (hKw p hp).wide 2
  obtain ⟨e, he, hef, a, b, ha0, hb0, hab, hs⟩ := partial_sequence (V := V) (A := K)
    (B := ZFSet.prod ZFSet.omega ZFSet.omega) hK (prod_mem omega_mem omega_mem) hp
    (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m₀, zfNat_mem_omega 0⟩) (R := Next V D)
    (definable_next hD)
  have hmem (i : ℕ) : a i ∈ K ∧ b i ∈ ZFSet.prod ZFSet.omega ZFSet.omega := by
    have := apply_mem_codomain hef (zfNat_mem_omega i)
    rw [hab] at this
    exact ZFSet.pair_mem_prod.mp this
  have hb (i : ℕ) : ∃ m h : ℕ, b i = ZFSet.pair (zfNat m) (zfNat h) := by
    obtain ⟨x, hx, y, hy, h⟩ := ZFSet.mem_prod.mp (hmem i).2
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    exact ⟨m, n, h⟩
  choose μ η hμ using hb
  have hw i := hKw _ (hmem i).1
  have hn (i : ℕ) : zfNat.{u} i ∈ V := trans omega_mem (zfNat_mem_omega i)
  have h2 (i : ℕ) : size (ZFSet.prod (zfNat.{u} 2) (zfNat (i + 2))) = (2 * (i + 2) : ℕ) := by
    rw [size_prod, size_zfNat, size_zfNat]; norm_cast
  have hread (i : ℕ) (h : Next V D (zfNat i) (a i) (b i) (a (i + 1)) (b (i + 1))) :
      a (i + 1) ⊆ a i ∧ (∀ t ∈ a i, lh t ≤ μ i → t ∈ a (i + 1)) ∧
      (∀ t ∈ a (i + 1), μ i ≤ lh t → Splits (i + 1) (a (i + 1)) t) ∧
      (∀ t ∈ a (i + 1), η (i + 1) ≤ lh t → ZFSet.pair (zfNat i) (subtreeAt (a (i + 1)) t) ∈ D) ∧
      μ i < μ (i + 1) ∧
      ∀ t ∈ a (i + 1), μ (i + 1) ≤ lh t → Splits (2 * (i + 2)) (a (i + 1)) t := by
    obtain ⟨m, -, m', -, h, -, ⟨h₀, -, h₁⟩, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩ := h
    rw [hμ] at h₁ h₂
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    have hl {t} (ht : t ∈ a (i + 1)) (n : ℕ) := le_lh (n := n) ((hw (i + 1)).seq ht)
    refine ⟨h₃, fun t ht hl ↦ h₄ t ht ?_, fun t ht h ↦ ?_, fun t ht h ↦ h₆ t ht ((hl ht _).mpr h),
      zfNat_mem_iff.mp h₇, fun t ht h ↦ ?_⟩
    · rw [dom_eq ((hw i).seq ht)]
      exact zfNat_subset_iff.mpr hl
    · exact (inj_succs_iff (hn (i + 1)) (size_zfNat _) (hw _) ht).mp (h₅ t ht ((hl ht _).mpr h))
    · exact (inj_succs_iff (prod_mem (hn 2) (hn (i + 2))) (h2 i) (hw _) ht).mp
        (h₈ t ht ((hl ht _).mpr h))
  have hnext (i : ℕ) (h : ∀ t ∈ a i, μ i ≤ lh t → Splits (2 * (i + 1)) (a i) t) :
      Next V D (zfNat i) (a i) (b i) (a (i + 1)) (b (i + 1)) := by
    refine hs i ?_
    obtain ⟨U, hU, h, hr⟩ := hstep i _ (hmem i).1 (μ i) (i + 1) (by omega) h
    obtain ⟨m, hm⟩ := hr.wide.wide (2 * (i + 2))
    have hl {t} (ht : t ∈ U) (n : ℕ) := le_lh (n := n) (hr.wide.seq ht)
    refine ⟨U, hU, ZFSet.pair (zfNat (max m (μ i + 1))) (zfNat h), ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, _, zfNat_mem_omega (μ i), _, zfNat_mem_omega _, _,
      zfNat_mem_omega h, ⟨_, zfNat_mem_omega (η i), hμ i⟩, rfl, hr.sub, fun t ht hd ↦ ?_,
      fun t ht hd ↦ ?_, fun t ht hd ↦ mem_sectionOf.mp (hr.hit t ht ((hl ht _).mp hd)),
      zfNat_mem_iff.mpr (by omega), fun t ht hd ↦ ?_⟩
    · rw [dom_eq ((hw i).seq ht)] at hd
      exact hr.low t ht (zfNat_subset_iff.mp hd)
    · exact (inj_succs_iff (hn (i + 1)) (size_zfNat _) hr.wide ht).mpr
        (hr.thick t ht ((hl ht _).mp hd))
    · exact (inj_succs_iff (prod_mem (hn 2) (hn (i + 2))) (h2 i) hr.wide ht).mpr
        (hm t ht ((le_max_left _ _).trans ((hl ht _).mp hd)))
  have hinv (i : ℕ) : ∀ t ∈ a i, μ i ≤ lh t → Splits (2 * (i + 1)) (a i) t := by
    induction i with
    | zero =>
      have := hμ 0
      rw [hb0] at this
      obtain rfl := zfNat_injective (ZFSet.pair_inj.mp this).1
      rw [ha0]
      exact hm₀
    | succ i ih => exact (hread i (hnext i ih)).2.2.2.2.2
  have hall i := hread i (hnext i (hinv i))
  exact ⟨e, he, a, μ, η, ha0, ⟨fun i ↦ (hmem i).1, hw, fun i ↦ (hall i).1,
    fun i ↦ (hall i).2.1, fun i ↦ (hall i).2.2.1, fun i ↦ (hall i).2.2.2.1,
    fun i ↦ (hall i).2.2.2.2.1⟩, hef, fun i ↦ (hab i).trans (by rw [hμ])⟩

omit [TransitiveModel V] in
/-- The nodes common to all trees of the chain form a wide tree. -/
private theorem Chain.fusion {a : ℕ → ZFSet.{u}} {μ η : ℕ → ℕ} (h : Chain V K D a μ η)
    (hq : q ∈ V) (hqi : ∀ t, t ∈ q ↔ ∀ i, t ∈ a i) : IsWide V q := by
  have hmono : ∀ i j, i ≤ j → a j ⊆ a i := fun i j hij ↦ by
    induction hij with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun _ hx ↦ ih (h.sub _ hx)
  have hμ : StrictMono μ := strictMono_nat_of_lt_succ h.inc
  have hstab {i t} (ht : t ∈ a i) (hl : lh t ≤ μ i) : t ∈ q := by
    refine (hqi t).mpr fun j ↦ ?_
    rcases le_total j i with hij | hij
    · exact hmono j i hij ht
    · induction hij with
      | refl => exact ht
      | step hij ih => exact h.low _ t ih (hl.trans (hμ.monotone hij))
  have hsuccs {i t} (hl : lh t < μ i) (ht : t ∈ q) : succs (a i) t ⊆ succs q t := fun v hv ↦ by
    obtain ⟨hva, -, hlv⟩ := ((h.wide i).mem_succs ((hqi t).mp ht i)).mp hv
    exact ZFSet.mem_sep.mpr ⟨hstab hva (by omega), (ZFSet.mem_sep.mp hv).2⟩
  refine ⟨hq, fun t ht ↦ (h.wide 0).sub ((hqi t).mp ht 0),
    ⟨∅, (hqi _).mpr fun i ↦ (h.wide i).empty_mem⟩,
    fun t ht s hs hst ↦ (hqi s).mpr fun i ↦ (h.wide i).down t ((hqi t).mp ht i) s hs hst,
    fun t ht ↦ ?_, fun k ↦ ⟨μ k, fun t ht hl ↦ ?_⟩⟩
  · obtain ⟨v, hv⟩ := (h.wide (lh t + 1)).next t ((hqi t).mp ht _)
    exact ⟨v, hsuccs (hμ.id_le (lh t + 1)) ht hv⟩
  · classical
    have hex : ∃ i, lh t < μ i := ⟨lh t + 1, hμ.id_le (lh t + 1)⟩
    obtain ⟨i, hi, hmin⟩ : ∃ i, lh t < μ i ∧ ∀ j < i, μ j ≤ lh t :=
      ⟨Nat.find hex, Nat.find_spec hex, fun j hj ↦ not_lt.mp (Nat.find_min hex hj)⟩
    have hki : k < i := hμ.lt_iff_lt.mp (hl.trans_lt hi)
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' (Nat.succ_le_of_lt (Nat.zero_lt_of_lt hki))
    have := h.thick i t ((hqi t).mp ht _) (hmin i (Nat.lt_succ_self i))
    exact (this.trans (size_mono (hsuccs hi ht))).trans' (Nat.cast_le.mpr (by omega))

/-- **Fusion.** Countably many requirements which can be met one at a time at finite levels are met
by one wide tree. -/
theorem exists_fusion (hK : K ∈ V) (hKw : ∀ T ∈ K, IsWide V T) (hD : D ∈ V)
    (hstep : ∀ (n : ℕ), ∀ T ∈ K, ∀ m k, 1 ≤ k → (∀ t ∈ T, m ≤ lh t → Splits (2 * k) T t) →
      ∃ U ∈ K, ∃ h, Reduced V (sectionOf D (zfNat n)) T m k U h) (hp : p ∈ K) :
    ∃ q, IsWide V q ∧ q ⊆ p ∧ ∃ A ∈ V, A ⊆ D ∧
      (∀ n a, ZFSet.pair n a ∈ A → ∃ U ∈ K, ∃ t ∈ U, a = subtreeAt U t) ∧
      ∀ n : ℕ, {a | ZFSet.pair (zfNat n) a ∈ A}.Finite ∧ ∀ r, IsWide V r → r ⊆ q →
        ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ ∃ r', IsWide V r' ∧ r' ⊆ r ∧ r' ⊆ a := by
  obtain ⟨e, he, a, μ, η, ha0, hc, hef, hea⟩ := exists_chain hK hKw hD hstep hp
  have hent {i : ℕ} {x} : ZFSet.pair (zfNat i) x ∈ e ↔
      x = ZFSet.pair (a i) (ZFSet.pair (zfNat (μ i)) (zfNat (η i))) := by
    rw [← hea]
    exact ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hef) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega i)⟩
  let q := ZFSet.sep (fun t ↦ ∀ i ∈ ZFSet.omega.{u}, ∀ U ∈ K, ∀ m ∈ ZFSet.omega.{u},
    ∀ h ∈ ZFSet.omega.{u}, ZFSet.pair i (ZFSet.pair U (ZFSet.pair m h)) ∈ e → t ∈ U) p
  have hpV : p ∈ V := trans hK hp
  have hq : q ∈ V := sep_mem_of_definable (by zfdef) hpV
  have hqi t : t ∈ q ↔ ∀ i, t ∈ a i := by
    rw [ZFSet.mem_sep]
    constructor
    · exact fun ⟨_, h⟩ i ↦ h _ (zfNat_mem_omega i) _ (hc.mem i) _ (zfNat_mem_omega _) _
        (zfNat_mem_omega _) (hent.mpr rfl)
    · refine fun h ↦ ⟨ha0 ▸ h 0, fun i hi U _ m _ h' _ hx ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain rfl := (ZFSet.pair_inj.mp (hent.mp hx)).1
      exact h i
  have hw := hc.fusion hq hqi
  let A := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ U ∈ K, ∃ m ∈ ZFSet.omega.{u},
    ∃ h ∈ ZFSet.omega.{u}, ZFSet.pair (insert n n) (ZFSet.pair U (ZFSet.pair m h)) ∈ e ∧
      ∃ t ∈ U, dom t = h ∧ z = ZFSet.pair n (subtreeAt U t)) D
  have hA : A ∈ V :=
    sep_mem_of_definable (by zfdef [DefTerm.subtreeAt (.var _) (.var _)]) hD
  have hAi {n : ℕ} {x} (h : ZFSet.pair (zfNat n) x ∈ A) :
      ∃ t ∈ a (n + 1), lh t = η (n + 1) ∧ x = subtreeAt (a (n + 1)) t := by
    obtain ⟨-, i, -, U, hU, m, -, h, -, hx, t, ht, hd, heq⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp (hent (i := n + 1).mp hx)
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨t, ht, lh_eq ((hc.wide _).seq ht) hd, rfl⟩
  refine ⟨q, hw, fun t ht ↦ (ZFSet.mem_sep.mp ht).1, A, hA, ZFSet.sep_subset, fun n x hx ↦ ?_,
    fun n ↦ ⟨?_, fun r hr hrq ↦ ?_⟩⟩
  · obtain ⟨-, i, -, U, hU, m, -, h, -, -, t, ht, -, heq⟩ := ZFSet.mem_sep.mp hx
    exact ⟨U, hU, t, ht, (ZFSet.pair_inj.mp heq).2⟩
  · refine ((finite_level (η (n + 1))).image (subtreeAt (a (n + 1)))).subset fun x hx ↦ ?_
    obtain ⟨t, ht, hl, rfl⟩ := hAi hx
    exact ⟨t, ⟨(hc.wide _).sub ht, hl⟩, rfl⟩
  · obtain ⟨t, ht, -, hl⟩ := hr.exists_above hr.empty_mem (n := η (n + 1))
      (lh_empty ▸ Nat.zero_le _)
    have hra : r ⊆ a (n + 1) := fun x hx ↦ (hqi x).mp (hrq hx) _
    refine ⟨subtreeAt (a (n + 1)) t, ZFSet.mem_sep.mpr ⟨hc.hit n t (hra ht) hl.ge, _,
      zfNat_mem_omega n, _, hc.mem _, _, zfNat_mem_omega _, _, zfNat_mem_omega _,
      hent (i := n + 1).mpr rfl, t, hra ht, ?_, rfl⟩, subtreeAt r t, hr.cone ht, subtreeAt_subset,
      subtreeAt_mono hra⟩
    rw [dom_eq (hr.seq ht), hl]

end TopologyByExample.Forcing.PartitionForcing.Different
