/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Choose
public import TopologyByExample.Forcing.PointKept.Limit
import TopologyByExample.Forcing.CreatureQSet.Slaloms
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# The limit of a run

A run of the construction gives a sequence of stages. The nodes which are reached by the pruning
form a condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

section Arithmetic

variable {𝒩 : Set (Set ℕ)} {l : ℕ → ℕ} {O : ℕ → List ℕ → Finset ℕ}
  {R : ℕ → ℕ → List ℕ → Set Str} {e w : ℕ → ℕ → ℕ} {y : ℕ → Str} {L : ℕ → ℕ}
  {B : ℕ → ℕ → Finset ℕ → Prop}

/-- The list of the strings at the active places is determined by its length and its strings. -/
theorem actives_eq_iff {O : List ℕ → Finset ℕ} {R : ℕ → List ℕ → Set Str} {e : ℕ → ℕ} {k i : ℕ}
    {τ : List (Option Str)} : actives O R e y k i = τ ↔ τ.length = i + 1 ∧
      ∀ (j : ℕ) (σ : Str), (τ[j]? = some (some σ) → Active O R e y k i j ∧ y j = σ) ∧
        (Active O R e y k i j ∧ y j = σ → τ[j]? = some (some σ)) := by
  constructor
  · rintro rfl
    refine ⟨length_actives, fun j σ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
    · exact ⟨(getElem?_actives.mp h).1, (getElem?_actives.mp h).2.symm⟩
    · exact getElem?_actives.mpr ⟨h.1, h.2.symm⟩
  · rintro ⟨h1, h2⟩
    have h3 (j : ℕ) (σ : Str) : (actives O R e y k i)[j]? = some (some σ) ↔
        τ[j]? = some (some σ) := by
      rw [getElem?_actives]
      exact ⟨fun h ↦ (h2 j σ).2 ⟨h.1, h.2.symm⟩, fun h ↦ ⟨((h2 j σ).1 h).1, ((h2 j σ).1 h).2.symm⟩⟩
    refine List.ext_getElem? fun j ↦ ?_
    by_cases hj : j < i + 1
    · have h4 : j < (actives O R e y k i).length := by rwa [length_actives]
      have h5 : j < τ.length := by rwa [h1]
      have h6 := h3 j
      rw [List.getElem?_eq_getElem h4, List.getElem?_eq_getElem h5] at h6 ⊢
      simp only [Option.some_inj] at h6 ⊢
      exact Option.ext fun σ ↦ h6 σ
    · rw [List.getElem?_eq_none (by rw [length_actives]; omega), List.getElem?_eq_none (by omega)]

/-- **The nodes which are reached by the pruning are arithmetical.** -/
theorem ReadsSeq.ar_pruned (h : ReadsSeq 𝒩 l O R e w) (h𝒩 : ArithClosed 𝒩)
    (hBA : Ar 𝒩 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset)
    (hy : Ar 𝒩 fun p : ℕ × Str ↦ y p.1 = p.2) (hL : Ar 𝒩 fun p : ℕ × ℕ ↦ L p.1 = p.2)
    (hm : StrictMono L) : Ar 𝒩 (Pruned B O R e y L) := by
  classical
  obtain ⟨H, hH, hHh⟩ : ∃ H : ℕ × ℕ × ℕ × Str → Prop, Ar 𝒩 H ∧
    ∀ L i j σ, Heavy (O L) (R L) (e L) i j σ ↔ H (L, i, j, σ) :=
      ⟨_, h.ar_heavy h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCc⟩ : ∃ C : (ℕ × List ℕ × List (Option Str)) × List ℕ → Prop, Ar 𝒩 C ∧
    ∀ n t τ o, cut B (O n) (R n) (e n) t τ = List.toFinset o ↔ C ((n, t, τ), o) :=
      ⟨_, h.ar_cut h𝒩 hBA, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨S, hS, hSO⟩ : ∃ S : ℕ × List ℕ × ℕ → Prop, Ar 𝒩 S ∧ ∀ n t d, d ∈ O n t ↔ S (n, t, d) :=
    ⟨_, h.arO, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Y, hY, hYy⟩ : ∃ Y : ℕ × Str → Prop, Ar 𝒩 Y ∧ ∀ j σ, y j = σ ↔ Y (j, σ) :=
    ⟨_, hy, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨E, hE, hEL⟩ : ∃ E : ℕ × ℕ → Prop, Ar 𝒩 E ∧ ∀ n v, L n = v ↔ E (n, v) :=
    ⟨_, hL, fun _ _ ↦ Iff.rfl⟩
  -- The lists of active places.
  obtain ⟨A, hA, hAa⟩ : ∃ A : (ℕ × ℕ) × List (Option Str) → Prop, Ar 𝒩 A ∧ ∀ n i τ,
      actives (O n) (R n) (e n) y (L 0) i = τ ↔ A ((n, i), τ) := by
    refine ⟨fun p ↦ actives (O p.1.1) (R p.1.1) (e p.1.1) y (L 0) p.1.2 = p.2, ?_,
      fun _ _ _ ↦ Iff.rfl⟩
    have h1 : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ × Str ↦ (∃ v, E (0, v) ∧ v ≤ p.2.1) ∧ p.2.1 ≤ p.1.2 ∧
        H (p.1.1, p.1.2, p.2.1, p.2.2) ∧ Y (p.2.1, p.2.2) := by
      arith h𝒩 [hE, hH, hY]
    obtain ⟨K, hK, hKk⟩ : ∃ K : (ℕ × ℕ) × ℕ × Str → Prop, Ar 𝒩 K ∧ ∀ n i j σ,
        Active (O n) (R n) (e n) y (L 0) i j ∧ y j = σ ↔ K ((n, i), j, σ) := by
      refine ⟨_, h1, fun n i j σ ↦ ?_⟩
      simp only [← hEL, exists_eq_left', ← hHh, ← hYy, Active]
      constructor
      · rintro ⟨⟨h1, h2, h3⟩, rfl⟩
        exact ⟨h1, h2, h3, rfl⟩
      · rintro ⟨h1, h2, h3, rfl⟩
        exact ⟨⟨h1, h2, h3⟩, rfl⟩
    simp only [actives_eq_iff, hKk]
    arith h𝒩 [hK]
  -- The labels which are kept.
  obtain ⟨K, hK, hKk⟩ : ∃ K : List ℕ × ℕ → Prop, Ar 𝒩 K ∧ ∀ t d, d ∈ keep B O R e y L t ↔
      K (t, d) := by
    have h1 : Ar 𝒩 fun p : List ℕ × ℕ ↦
        ((∃ v, E (0, v) ∧ p.1.length < v) ∧ S (0, p.1, p.2)) ∨
        ((∃ v, E (0, v) ∧ v ≤ p.1.length) ∧ ∃ n, (∃ v, E (n, v) ∧ v ≤ p.1.length) ∧
          (∃ v, E (n + 1, v) ∧ p.1.length < v) ∧ ∃ τ, A ((n, p.1.length), τ) ∧
            ∃ o : List ℕ, C ((n, p.1, τ), o) ∧ p.2 ∈ o) := by
      arith h𝒩 [hE, hS, hA, hC]
    refine ⟨_, h1, fun t d ↦ ?_⟩
    simp only [← hEL, exists_eq_left', ← hAa, ← hCc, ← hSO]
    by_cases ht : t.length < L 0
    · rw [keep, ite_eq_left ht]
      exact ⟨fun h ↦ .inl ⟨ht, h⟩, fun h ↦ h.elim And.right fun h ↦ absurd h.1 (not_le.mpr ht)⟩
    · rw [keep, ite_eq_right ht]
      constructor
      · intro hd
        refine .inr ⟨not_lt.mp ht, _, le_of_stageOf (not_lt.mp ht), lt_of_stageOf hm, ?_⟩
        exact ⟨_, (Finset.toList_toFinset _).symm, Finset.mem_toList.mpr hd⟩
      · rintro (⟨h1, -⟩ | ⟨-, n, h1, h2, o, ho, hd⟩)
        · exact absurd h1 ht
        · rw [stageOf_eq hm h1 h2, ho]
          exact List.mem_toFinset.mpr hd
  have : Ar 𝒩 fun u : List ℕ ↦ ∀ i d : ℕ, u[i]? = some d → ∃ t : List ℕ, t = u.take i ∧
      K (t, d) := by
    have ht : Primrec₂ fun (i : ℕ) (u : List ℕ) ↦ u.take i := Primrec.list_take
    arith h𝒩 [hK, ht]
  refine this.of_iff fun u ↦ ?_
  simp only [Pruned, hKk, exists_eq_left]

end Arithmetic

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N : ZFSet.{u}} {l : ℕ → ℕ} {x : ℕ → Bool} {S F b G : ℕ → ZFSet.{u}}
  {L lv c : ℕ → ℕ}

/-- **Arithmetical sets of lists of numbers give sets of finite sequences.** -/
theorem exists_nodeSet (hN : ArithModel V θ N) {P : List ℕ → Prop} (hP : Ar (reals V) P) :
    ∃ q ∈ V, q ⊆ Seqs.{u} ∧ ∀ u, node u ∈ q ↔ P u := by
  have h𝒩 := hN.arithClosed
  have h𝒱 := arithClosed_reals (V := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : Seqs.{u} ∈ V := finSeqs_mem_of_mem hω
  obtain ⟨ψ, hψ, hψi⟩ := exists_rel_model hN (R := fun n i v ↦ ∃ l : List ℕ,
    encode l = n ∧ l[i]? = some v) (by arith h𝒩)
  have hψV := hN.model.trans hψ
  have hXV : natSet.{u} {n | ∃ u, encode u = n ∧ P u} ∈ V := by
    have : Ar (reals V) fun n : ℕ ↦ ∃ u : List ℕ, encode u = n ∧ P u := by arith h𝒱 [hP]
    unfold Ar at this
    have : {n : ℕ | ∃ u, encode u = n ∧ P u} ∈ reals V := by simpa using this
    exact this
  have hψ' (u : List ℕ) (i v : ℕ) : ZFSet.pair (zfNat (encode u))
      (ZFSet.pair (zfNat i) (zfNat v)) ∈ ψ ↔ ZFSet.pair (zfNat i) (zfNat v) ∈ node.{u} u := by
    rw [hψi, pair_mem_node]
    exact ⟨fun ⟨l, h1, h2⟩ ↦ encode_injective h1 ▸ h2, fun h ↦ ⟨u, rfl, h⟩⟩
  refine ⟨ZFSet.sep (fun t ↦ ∃ n ∈ natSet.{u} {n | ∃ u, encode u = n ∧ P u},
    ∀ i ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair i v) ∈ ψ ↔
      ZFSet.pair i v ∈ t) Seqs, sep_mem_of_definable (by zfdef) hF, ZFSet.sep_subset, fun u ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right (node_mem u)]
  constructor
  · rintro ⟨n, hn, h1⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hn)
    obtain ⟨u', rfl, h2⟩ := zfNat_mem_natSet.mp hn
    have h3 {i v : ℕ} : ZFSet.pair (zfNat i) (zfNat v) ∈ node.{u} u' ↔
        ZFSet.pair (zfNat i) (zfNat v) ∈ node.{u} u :=
      (hψ' u' i v).symm.trans (h1 _ (zfNat_mem_omega i) _ (zfNat_mem_omega v))
    have h4 : node.{u} u' = node u := subset_antisymm
      ((seq_subset_iff (node_mem u')).mpr fun i v ↦ h3.mp)
      ((seq_subset_iff (node_mem u)).mpr fun i v ↦ h3.mpr)
    exact node_injective h4 ▸ h2
  · intro h1
    refine ⟨_, zfNat_mem_natSet.mpr ⟨u, rfl, h1⟩, fun i hi v hv ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    exact hψ' u i v

namespace Run

variable {h : Setting D V T Y H θ N l}

/-- The labels in a tree of a run. -/
theorem labs_eq (R : Run h x S F b G L lv c) (n : ℕ) :
    labs l (c n) (S n) (F n) = succs (fun t ↦ node t ∈ S n) := by
  rw [labs, fixTree_eq (R.decides n)]

/-- The strings which are read by a tree of a run. -/
theorem rds_eq (R : Run h x S F b G L lv c) (n : ℕ) :
    rds l (c n) (S n) (F n) = strs (codesAt (S n) (F n)) := by
  rw [rds, fixCodes_eq (R.decides n)]

/-- The levels at which the lists are decided by a tree of a run. -/
theorem levs_eq (R : Run h x S F b G L lv c) (n : ℕ) :
    levs l (c n) (S n) (F n) = lev (fun t ↦ node t ∈ S n) (codesAt (S n) (F n)) := by
  rw [levs, fixTree_eq (R.decides n), fixCodes_eq (R.decides n)]

/-- The members of a run are conditions. -/
theorem mem_conds (R : Run h x S F b G L lv c) (n : ℕ) : S n ∈ D.conds V T Y :=
  (R.readable n).choose_spec.cond

/-- The members of a run are conditions. -/
theorem isCond (R : Run h x S F b G L lv c) (n : ℕ) : D.IsCond T Y (S n) :=
  ((mem_conds_of_valid h.sub h.valid).mp (R.mem_conds n)).2

/-- The values at the places before the next stage are decided at the next level. -/
theorem decidesAt (R : Run h x S F b G L lv c) {n j : ℕ} (hj : j < L (n + 1)) {k : ℕ}
    {G' : ZFSet.{u}} (hG : ZFSet.pair (zfNat k) G' ∈ F n) :
    (∃ e, IsTable l e (D.poset h.sub h.T_mem h.Y_mem) G') ∧
      ∀ i ≤ j, DecidesAt (S n) G' i j (lv (n + 1)) :=
  ⟨(R.readable n).imp fun _ he ↦ (he.isTable hG).1, fun i hi ↦ (R.good n).below j hj i hi k G' hG⟩

/-- **A run gives a sequence of stages.** -/
theorem stages (R : Run h x S F b G L lv c) (h1 : 1 ≤ L 0)
    (hfit : ∀ i ≥ L 0, (i + 1) * 2 ^ (i + 2) ≤ 2 ^ (Num.k i).sqrt) :
    Stages (fun n t ↦ node t ∈ S n) (fun n ↦ labs l (c n) (S n) (F n))
      (fun n ↦ rds l (c n) (S n) (F n)) (fun n ↦ levs l (c n) (S n) (F n))
        (fun n ↦ readWidth (c n) (c n)) (fun j ↦ seg x (l j)) L lv := by
  have hold {n j k : ℕ} {G' : ZFSet.{u}} (hj : j < L (n + 1)) (hk : k ≤ j)
      (hG : ZFSet.pair (zfNat k) G' ∈ F (n + 1)) : ZFSet.pair (zfNat k) G' ∈ F n := by
    rcases ((R.good n).mem _).mp hG with hG | hG
    · exact hG
    · have := zfNat_injective (ZFSet.pair_inj.mp hG).1
      omega
  have hlow {n : ℕ} {t : List ℕ} (ht : node t ∈ S n) (hl : t.length ≤ lv (n + 1)) :
      node t ∈ S (n + 1) := (R.good n).step.low _ ht (by rwa [lh_node])
  have hanti {n : ℕ} {t : List ℕ} (ht : node t ∈ S (n + 1)) : node t ∈ S n :=
    (R.good n).step.sub ht
  refine ⟨fun n ↦ ?_, fun n t d hd ↦ ?_, fun n ↦ (R.isCond n).ne, fun n t d ht ↦ ?_,
    fun n t ↦ hanti, fun n t ↦ hlow, fun n t ht ↦ ?_, h1, fun n ↦ (R.good n).lt, R.next,
    R.next_level, fun n j hj ↦ ?_, fun n j hj ↦ ?_, fun n j hj v hv ↦ ?_, R.light, hfit⟩
  · rw [R.labs_eq, R.rds_eq, R.levs_eq]
    exact (R.decides n).reads
  · rw [R.labs_eq] at hd
    exact lt_of_mem_succs hd
  · rw [R.labs_eq]
    exact ((R.decides n).mem_succs ht).symm
  · classical
    rw [R.labs_eq, R.labs_eq]
    by_cases h2 : node t ∈ S n
    · refine Finset.ext fun d ↦ ?_
      rw [(R.decides _).mem_succs (hlow h2 ht.le), (R.decides _).mem_succs h2]
      exact ⟨hanti, fun h3 ↦ hlow h3 (by rw [length_app]; exact ht)⟩
    · rw [succs, succs, ite_eq_right h2, ite_eq_right fun h3 ↦ h2 (hanti h3)]
  · rw [R.levs_eq]
    obtain ⟨e, he⟩ := R.readable n
    exact lev_le (settled_of_decidesAt h.valid (R.mem_conds n) fun k hk G' hG ↦
      ⟨(he.isTable hG).1, (R.decidesAt hj hG).2⟩)
  · rw [R.levs_eq]
    obtain ⟨e, he⟩ := R.readable n
    refine lev_le (settled_of_decidesAt (hMV := h.sub) (hT := h.T_mem) (hY := h.Y_mem) (l := l)
      (e := e) h.valid (R.mem_conds (n + 1)) fun k hk G' hG ↦ ?_)
    have h2 := hold hj hk hG
    exact ⟨(he.isTable h2).1, fun i hi ↦ ((R.decidesAt hj h2).2 i hi).mono h.valid
      (he.isTable h2).1 (R.mem_conds n) (R.mem_conds (n + 1)) (R.good n).step.sub le_rfl⟩
  · rw [R.rds_eq, R.rds_eq]
    obtain ⟨e, he⟩ := R.readable n
    have h2 := codesAt_eq h.valid (R.mem_conds n) (R.mem_conds (n + 1)) (R.good n).step.sub
      (F := F n) (j := j) (m := lv (n + 1)) (v := v) (fun k _ G' hG ↦
        ⟨(he.isTable hG).1, (R.decidesAt hj hG).2⟩) hv.ge fun h3 ↦ hlow h3 hv.le
    have h3 : codesAt (S (n + 1)) (F (n + 1)) j v = codesAt (S (n + 1)) (F n) j v := by
      refine Set.ext fun a ↦ and_congr_right fun _ ↦ exists_congr fun k ↦
        and_congr_right fun hk ↦ exists_congr fun G' ↦ and_congr_left fun _ ↦
          ⟨hold hj hk, fun h ↦ ((R.good n).mem _).mpr (.inl h)⟩
    ext σ
    simp only [strs, h3, h2]

/-- The labels in a tree of a run are the labels of the condition. -/
theorem coe_labs (R : Run h x S F b G L lv c) {n : ℕ} {t : List ℕ} (ht : node t ∈ S n) :
    (labs l (c n) (S n) (F n) t : Set ℕ) = nums (lab (S n) (node t)) := Set.ext fun d ↦ by
  rw [Finset.mem_coe, R.labs_eq, (R.decides n).mem_succs ht, mem_nums_lab, ← node_concat]
  rfl

/-- From the beginning of a stage on the sets of labels are big, and the labels are right. -/
theorem big_right (R : Run h x S F b G L lv c) (hs : Stages (fun n t ↦ node t ∈ S n)
    (fun n ↦ labs l (c n) (S n) (F n)) (fun n ↦ rds l (c n) (S n) (F n))
      (fun n ↦ levs l (c n) (S n) (F n)) (fun n ↦ readWidth (c n) (c n))
        (fun j ↦ seg x (l j)) L lv) {n : ℕ} {t : List ℕ} (ht : node t ∈ S (n + 2))
    (hl : L (n + 2) ≤ t.length) (hT : zfNat t.length ∈ T) :
    D.BigAt t.length (n + 1) (labs l (c (n + 2)) (S (n + 2)) (F (n + 2)) t) ∧
      ∀ α, α ∈ b n → α ∈ b (n + 1) → ∀ d ∈ labs l (c (n + 2)) (S (n + 2)) (F (n + 2)) t,
        D.Right Y α t.length d := by
  have key {m : ℕ} (hm : node t ∈ S (m + 1)) (hlm : lv (m + 1) ≤ t.length) :
      D.BigAt t.length (m + 1) (labs l (c (m + 1)) (S (m + 1)) (F (m + 1)) t) ∧
        ∀ α ∈ b m, ∀ d ∈ labs l (c (m + 1)) (S (m + 1)) (F (m + 1)) t,
          D.Right Y α t.length d := by
    have h1 := (R.good m).step.big _ hm (by rwa [lh_node]) (by rwa [lh_node])
    have h2 := (R.good m).step.right _ hm (by rwa [lh_node]) (by rwa [lh_node])
    rw [lh_node, ← R.coe_labs hm] at h1 h2
    exact ⟨h1, fun α hα d hd ↦ h2 d (Finset.mem_coe.mpr hd) α hα⟩
  rcases Nat.lt_or_ge t.length (lv (n + 2)) with h1 | h1
  · have h2 := key (hs.anti _ _ ht) ((R.next_level (n + 1)).le.trans hl)
    have h3 := hs.agree (n + 1) t h1
    rw [h3]
    exact ⟨h2.1, fun α hα _ ↦ h2.2 α hα⟩
  · have h2 := key ht h1
    exact ⟨h2.1.mono (by omega), fun α _ hα ↦ h2.2 α hα⟩

/-- **The nodes which are reached by the pruning form a condition.** -/
theorem exists_limit (R : Run h x S F b G L lv c) (hs : Stages (fun n t ↦ node t ∈ S n)
    (fun n ↦ labs l (c n) (S n) (F n)) (fun n ↦ rds l (c n) (S n) (F n))
      (fun n ↦ levs l (c n) (S n) (F n)) (fun n ↦ readWidth (c n) (c n))
        (fun j ↦ seg x (l j)) L lv)
    (hR : ReadsSeq (reals V) l (fun n ↦ labs l (c n) (S n) (F n))
      (fun n ↦ rds l (c n) (S n) (F n)) (fun n ↦ levs l (c n) (S n) (F n))
        (fun n ↦ readWidth (c n) (c n)))
    (hL : Ar (reals V) fun p : ℕ × ℕ ↦ L p.1 = p.2) (hx : Ar (reals V) fun n ↦ x n = true) :
    ∃ q ∈ D.conds V T Y, ∀ u, node u ∈ q ↔ Pruned (BigIn D T)
      (fun n ↦ labs l (c n) (S n) (F n)) (fun n ↦ rds l (c n) (S n) (F n))
        (fun n ↦ levs l (c n) (S n) (F n)) (fun j ↦ seg x (l j)) L u := by
  have h𝒱 : ArithClosed (reals V) := arithClosed_reals
  have hsub : reals N ⊆ reals V := fun _ hS ↦ h.model.model.trans hS
  have hB := thins_bigIn h.thins T
  have hm := hs.strictMono
  obtain ⟨q, hqV, hqS, hq⟩ := exists_nodeSet h.model (hR.ar_pruned (y := fun j ↦ seg x (l j)) h𝒱
    (hsub (ar_bigIn h.model h.large h.env)) (ar_seg_eq h𝒱 hx (hsub h.ar)) hL hm)
  refine ⟨q, (mem_conds_of_valid h.sub h.valid).mpr ⟨hqV, ?_⟩, hq⟩
  -- The labels of a node of the limit.
  have hlab {u : List ℕ} (hu : node u ∈ q) : nums (lab q (node u)) =
      (keep (BigIn D T) (fun n ↦ labs l (c n) (S n) (F n)) (fun n ↦ rds l (c n) (S n) (F n))
        (fun n ↦ levs l (c n) (S n) (F n)) (fun j ↦ seg x (l j)) L u : Set ℕ) :=
    Set.ext fun d ↦ by
      rw [mem_nums_lab, ← node_concat, hq]
      exact pruned_app.trans (and_iff_right ((hq u).mp hu))
  -- The stage of a late node.
  have hst (i : ℕ) {u : List ℕ} (hu : node u ∈ q) (hl : L (i + 2) ≤ u.length) :
      ∃ n ≥ i, stageOf L u.length = n + 2 ∧ node u ∈ S (n + 2) ∧ L (n + 2) ≤ u.length ∧
        L 0 ≤ u.length := by
    have h0 := (hm.monotone (Nat.zero_le _)).trans hl
    have h1 := lt_of_stageOf (i := u.length) hm
    have h2 := hm.lt_iff_lt.mp (hl.trans_lt h1)
    obtain ⟨n, hn⟩ : ∃ n, stageOf L u.length = n + 2 := ⟨stageOf L u.length - 2, by omega⟩
    exact ⟨n, by omega, hn, hs.mem_of_pruned hB ((hq u).mp hu) _, hn ▸ le_of_stageOf h0, h0⟩
  refine ⟨fun t ht ↦ ?_, (hq []).mpr pruned_nil, fun t ht s hsS hst' ↦ ?_, fun t ht ↦ ?_,
    fun n ↦ ⟨L (n + 2), fun t ht hl hT ↦ ?_⟩, fun α hα ↦ ?_⟩
  · obtain ⟨u, rfl⟩ := exists_node (hqS ht)
    exact (R.isCond 0).sub (hs.mem_of_pruned hB ((hq u).mp ht) 0)
  · obtain ⟨u, rfl⟩ := exists_node (hqS ht)
    obtain ⟨v, rfl⟩ := exists_node hsS
    obtain ⟨w, rfl⟩ := node_subset_iff.mp hst'
    refine (hq v).mpr fun i d hd ↦ ?_
    have hi := (List.getElem?_eq_some_iff.mp hd).1
    have h1 := (hq _).mp ht i d (by rw [List.getElem?_append_left hi, hd])
    rwa [List.take_append_of_le_length hi.le] at h1
  · obtain ⟨u, rfl⟩ := exists_node (hqS ht)
    obtain ⟨d, hd⟩ := hs.keep_nonempty (t := u) hB
    refine ⟨d, ?_⟩
    rw [← node_concat]
    exact (hq _).mpr (pruned_app.mpr ⟨(hq u).mp ht, hd⟩)
  · obtain ⟨u, rfl⟩ := exists_node (hqS ht)
    rw [lh_node] at hl hT ⊢
    obtain ⟨k, hk, hk1, hk2, hk3, hk4⟩ := hst n ht hl
    have h1 := hs.isCut_keep hB hk4
    rw [hk1] at h1
    rw [hlab ht]
    exact h1.big n (fun hT ↦ (R.big_right hs hk2 hk3 hT).1.mono (by omega)) hT
  · by_cases hαN : α ∈ N
    · obtain ⟨i, hi⟩ := R.right α hα hαN
      refine ⟨L (i + 2), fun t ht hl hT ↦ ?_⟩
      obtain ⟨u, rfl⟩ := exists_node (hqS ht)
      rw [lh_node] at hl hT ⊢
      obtain ⟨k, hk, hk1, hk2, hk3, hk4⟩ := hst i ht hl
      have h1 := hs.isCut_keep hB hk4
      rw [hk1] at h1
      obtain ⟨d, hd⟩ := h1.ne
      exact ⟨d, mem_nums_lab.mp (hlab ht ▸ Finset.mem_coe.mpr hd),
        (R.big_right hs hk2 hk3 hT).2 α (hi _ hk) (hi _ (by omega)) d (h1.sub hd)⟩
    · obtain ⟨i, hi⟩ := eventually_atTop.mp (R.avoid α hα hαN)
      refine ⟨L (i + 2), fun t ht hl hT ↦ ?_⟩
      obtain ⟨u, rfl⟩ := exists_node (hqS ht)
      rw [lh_node] at hl hT ⊢
      obtain ⟨k, hk, hk1, hk2, hk3, hk4⟩ := hst i ht hl
      have h1 := hs.isCut_keep hB hk4
      have h2 : ¬ D.Fixes α u.length (nums (lab q (node u))) := by
        rw [hlab ht]
        intro hf
        refine hi (k + 2) (by omega) u.length hk3 ⟨u, _, hs.full_of_pruned hB ((hq u).mp ht), rfl,
          heavyList_actives (y := fun j ↦ seg x (l j)) (k := L 0), ?_⟩
        rw [keep, ite_eq_right (not_lt.mpr hk4), hk1] at h1 hf
        exact ⟨h1.big 0 fun hT ↦ (R.big_right hs hk2 hk3 hT).1.mono (by omega), hT, α, hα,
          (pair_mem_x hα).mpr rfl, hf⟩
      obtain ⟨d, hd, hr⟩ := exists_right_of_not_fixes (Y := Y) h2
      exact ⟨d, mem_nums_lab.mp hd, hr⟩

end Run

end TopologyByExample.Forcing.PointKept
