/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Rank
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.Internal.Selector
import Mathlib.Tactic.Ring

/-!
# Pure localization for trees guided by an ultrafilter

Suppose that for every array of natural numbers in the model, with rows bounded by a function `H`,
there is a slalom of width `w` which contains almost all rows, in the sense of the ultrafilter. Then
every name for a function below `H` has the following property: each finite sequence is the stem of
a condition which forces the values of the function into a slalom of the model. The width of this
slalom is `(c + 1) * w`, where `c` is any function in the model which tends to infinity.

For the proof take a slalom for the array of the answers at the immediate successors of each finite
sequence. Prune the tree in such a way that the answers at the successors of `u` lie in the
slalom of `u`, and that they agree with the answer at `u` at all places `j` for which `c j` is at
most the number of `u` in a fixed enumeration. At each place, the answers along a branch can then
change only at the first `c j` sequences and at the stem.

The proof follows notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Hechler Avoid Tower IndependentSplitting PartitionForcing

variable {N : Set ZFSet.{u}} [TransitiveModel N] {F H U j v s t p q r φ ψ χ : ZFSet.{u}}

/-- The number `v` is smaller than the value of `H` at `j`. -/
@[expose] def Below (H j v : ZFSet.{u}) : Prop := ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair j m ∈ H ∧ v ∈ m

/-- The set `F` describes a name for a function on the natural numbers below `H`: if
`((j, v), p) ∈ F` then `p` forces the value `v` at `j`. -/
structure IsWordName (P : ForcingPoset N) (H F : ZFSet.{u}) : Prop where
  mem : F ∈ N
  mono : ∀ j v p q, ZFSet.pair (ZFSet.pair j v) p ∈ F → P.Le q p → ZFSet.pair (ZFSet.pair j v) q ∈ F
  unique : ∀ j v v' p, ZFSet.pair (ZFSet.pair j v) p ∈ F → ZFSet.pair (ZFSet.pair j v') p ∈ F →
    v = v'
  dense : ∀ j ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair j m ∈ H ∧ ∀ p ∈ P.P, ∃ q,
    P.Le q p ∧ ∃ v ∈ m, ZFSet.pair (ZFSet.pair j v) q ∈ F

/-- For each array in the model with rows below `H`, almost all rows are contained in one slalom of
width `w`. -/
@[expose] def CoversRows (N : Set ZFSet.{u}) (U H : ZFSet.{u}) (w : ℕ → ℕ) : Prop :=
  ∀ g ∈ N, ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega.{u} g →
    (∀ k j v, ZFSet.pair (ZFSet.pair k j) v ∈ g → Below H j v) →
    ∃ S, Slim N ZFSet.omega w S ∧ ∃ D ∈ U, ∀ k ∈ D, ∀ j v,
      ZFSet.pair (ZFSet.pair k j) v ∈ g → ZFSet.pair j v ∈ S

/-- It is enough that almost all rows agree at each place with one function or belong there to one
slalom. The function will usually be the limit of the rows. -/
theorem coversRows_of_limit {w : ℕ → ℕ}
    (h : ∀ g ∈ N, ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega.{u} g →
      (∀ k j v, ZFSet.pair (ZFSet.pair k j) v ∈ g → Below H j v) →
      ∃ f ∈ N, ZFSet.IsFunc ZFSet.omega ZFSet.omega f ∧ ∃ S, Slim N ZFSet.omega w S ∧ ∃ D ∈ U,
        ∀ k ∈ D, ∀ j v, ZFSet.pair (ZFSet.pair k j) v ∈ g →
          ZFSet.pair j v ∈ f ∨ ZFSet.pair j v ∈ S) :
    CoversRows N U H fun j ↦ w j + 1 := by
  intro g hg hgf hgb
  obtain ⟨f, hf, hff, S, hS, D, hD, h⟩ := h g hg hgf hgb
  refine ⟨S ∪ f, ⟨union_mem hS.mem hf, fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hS.sub ·)
    (hff.1 ·), fun n ↦ ?_⟩, D, hD, fun k hk j v hv ↦ ZFSet.mem_union.mpr (h k hk j v hv).symm⟩
  have h1 : slice (S ∪ f) n ⊆ slice S n ∪ {apply f (zfNat n)} := fun x hx ↦
    (ZFSet.mem_union.mp hx).imp id fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hff) h).symm
  refine (Set.encard_le_encard h1).trans ((Set.encard_union_le _ _).trans ?_)
  rw [Set.encard_singleton]
  push_cast
  exact add_le_add (hS.bound n) le_rfl

/-- The answer at the stem `s` for the place `j` is `v`. -/
@[expose] def Answer (hU : IsUltrafilterIn N U) (F s j v : ZFSet.{u}) : Prop :=
  v ∈ ZFSet.omega.{u} ∧ ∃ φ ∈ dual N U, ∀ q, (treePoset N hU).Le q (ZFSet.pair s φ) →
    ∃ r, (treePoset N hU).Le r q ∧ ZFSet.pair (ZFSet.pair j v) r ∈ F

variable {hU : IsUltrafilterIn N U}

/-- The answers form a definable relation. -/
theorem definable_answer (hU : IsUltrafilterIn N U) (hF : F ∈ N) :
    Definable3 N (Answer hU F) := by
  have hle := definable_le (treePoset N hU)
  have hP := (treePoset N hU).P_mem
  have hd := dual_mem (N := N) hU.mem
  have h : Definable3 N fun s j v ↦ v ∈ ZFSet.omega.{u} ∧ ∃ φ ∈ dual N U, ∀ q ∈ (treePoset N hU).P,
      (treePoset N hU).Le q (ZFSet.pair s φ) → ∃ r ∈ (treePoset N hU).P, (treePoset N hU).Le r q ∧
        ZFSet.pair (ZFSet.pair j v) r ∈ F := by zfdef [hle]
  refine h.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ exists_congr fun φ ↦ and_congr_right fun _ ↦
    ⟨fun h q hq ↦ ?_, fun h q _ hq ↦ ?_⟩
  · obtain ⟨r, -, h⟩ := h q hq.mem_left hq
    exact ⟨r, h⟩
  · obtain ⟨r, hr, h⟩ := h q hq
    exact ⟨r, hr.mem_left, hr, h⟩

/-- The conditions which decide the value at `j`. -/
private noncomputable def row (P : ForcingPoset N) (F j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun v p ↦ ZFSet.pair (ZFSet.pair j v) p ∈ F) ZFSet.omega P.P

private theorem pair_mem_row {P : ForcingPoset N} : ZFSet.pair v p ∈ row P F j ↔
    v ∈ ZFSet.omega ∧ p ∈ P.P ∧ ZFSet.pair (ZFSet.pair j v) p ∈ F := pair_mem_pairSep

private theorem IsWordName.isCases {P : ForcingPoset N} (h : IsWordName P H F) (hj : j ∈ N) :
    IsCases P (row P F j) := by
  have hF := h.mem
  refine ⟨pairSep_mem (by zfdef) omega_mem P.P_mem, fun i p q hp hq ↦ ?_, fun i i' p h1 h2 ↦
    h.unique _ _ _ _ (pair_mem_row.mp h1).2.2 (pair_mem_row.mp h2).2.2⟩
  obtain ⟨hi, -, hp⟩ := pair_mem_row.mp hp
  exact pair_mem_row.mpr ⟨hi, hq.mem_left, h.mono _ _ _ _ hp hq⟩

private theorem answer_iff (hs : s ∈ FS.{u}) : Answer hU F s j v ↔ v ∈ ZFSet.omega.{u} ∧
    ∃ φ ∈ dual N U, Decides (treePoset N hU) (row (treePoset N hU) F j) v (ZFSet.pair s φ) := by
  refine and_congr_right fun hv ↦ exists_congr fun φ ↦ and_congr_right fun hφ ↦ ?_
  refine (forall₂_congr fun q _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦ ?_).trans
    (and_iff_right (pair_mem_treePoset.mpr ⟨hs, hφ⟩)).symm
  exact ⟨fun h ↦ pair_mem_row.mpr ⟨hv, hr.mem_left, h⟩, fun h ↦ (pair_mem_row.mp h).2.2⟩

/-- There is an answer at each stem, below the given bound. -/
theorem IsWordName.exists_answer (h : IsWordName (treePoset N hU) H F) (hs : s ∈ FS.{u})
    (hj : j ∈ ZFSet.omega.{u}) : ∃ v, Below H j v ∧ Answer hU F s j v := by
  obtain ⟨m, hm, hjm, hd⟩ := h.dense j hj
  have hvw {v : ZFSet.{u}} (hv : v ∈ m) := isOrdinal_omega.isTransitive _ hm hv
  obtain ⟨v, hv, h'⟩ := exists_pure_decision (h.isCases (trans omega_mem hj)) hm (fun p hp ↦ by
    obtain ⟨q, hq, v, hv, h'⟩ := hd p hp
    exact ⟨q, hq, v, hv, pair_mem_row.mpr ⟨hvw hv, hq.mem_left, h'⟩⟩) hs
  exact ⟨v, ⟨m, hm, hjm, hv⟩, (answer_iff hs).mpr ⟨hvw hv, h'⟩⟩

/-- The answer at a stem is unique. -/
theorem IsWordName.answer_unique (h : IsWordName (treePoset N hU) H F) (hj : j ∈ N) {v' : ZFSet.{u}}
    (hs : s ∈ FS.{u}) (h1 : Answer hU F s j v) (h2 : Answer hU F s j v') : v = v' := by
  obtain ⟨-, φ, -, h1⟩ := (answer_iff hs).mp h1
  obtain ⟨-, ψ, -, h2⟩ := (answer_iff hs).mp h2
  exact (h.isCases hj).eq_of_stem h1 h2

/-- The answers at almost all immediate successors agree with the answer at the stem. -/
theorem Answer.successors (h : Answer hU F s j v) (hs : s ∈ FS.{u}) :
    ∃ D ∈ U, D ⊆ ZFSet.omega.{u} ∧ ∀ k ∈ D, Answer hU F (snoc s k) j v := by
  obtain ⟨hv, φ, hφ, h⟩ := (answer_iff hs).mp h
  obtain ⟨D, hD, hDw, h⟩ := successors_mem hs h
  exact ⟨D, hD, hDw, fun k hk ↦
    (answer_iff (snoc_mem_finSeqs hs (hDw hk))).mpr ⟨hv, φ, hφ, h k hk⟩⟩

/-- A condition which forces a value gives the answer at its stem. -/
theorem IsWordName.answer_of_mem (h : IsWordName (treePoset N hU) H F) (hv : v ∈ ZFSet.omega.{u})
    (hφ : φ ∈ dual N U) (hF : ZFSet.pair (ZFSet.pair j v) (ZFSet.pair s φ) ∈ F) :
    Answer hU F s j v :=
  ⟨hv, φ, hφ, fun q hq ↦ ⟨q, .refl hq.mem_left, h.mono _ _ _ _ hF hq⟩⟩

/-- A slalom for the answers at the immediate successors. -/
private theorem exists_slalom (h : IsWordName (treePoset N hU) H F) {w : ℕ → ℕ}
    (hw : CoversRows N U H w) (hs : s ∈ FS.{u}) :
    ∃ S, Slim N ZFSet.omega w S ∧ ∃ D ∈ U, ∀ k ∈ D, k ∈ ZFSet.omega.{u} → ∀ j ∈ ZFSet.omega.{u},
      ∀ v ∈ ZFSet.omega.{u}, Answer hU F (snoc s k) j v → ZFSet.pair j v ∈ S := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hsN : s ∈ N := trans FS_mem hs
  have ha := definable_answer hU h.mem
  have hsn := definable_snoc (N := N)
  let g := ZFSet.pairSep (fun z v ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
    z = ZFSet.pair k j ∧ Answer hU F (snoc s k) j v) (ZFSet.prod ZFSet.omega ZFSet.omega)
      ZFSet.omega
  have hgm {k j v : ZFSet.{u}} : ZFSet.pair (ZFSet.pair k j) v ∈ g ↔ k ∈ ZFSet.omega ∧
      j ∈ ZFSet.omega ∧ v ∈ ZFSet.omega ∧ Answer hU F (snoc s k) j v := by
    refine pair_mem_pairSep.trans ⟨fun ⟨_, hv, k', hk, j', hj, he, h⟩ ↦ ?_,
      fun ⟨hk, hj, hv, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hj⟩, hv, k, hk, j, hj, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hk, hj, hv, h⟩
  have hg : g ∈ N := pairSep_mem (by zfdef [ha, hsn]; exact fun a ha b hb ↦ snoc_mem ha hb)
    (prod_mem hω hω) hω
  suffices h' : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega g ∧
      ∀ k j v, ZFSet.pair (ZFSet.pair k j) v ∈ g → Below H j v by
    obtain ⟨S, hS, D, hD, h'⟩ := hw g hg h'.1 h'.2
    exact ⟨S, hS, D, hD, fun k hk hkw j hj v hv hA ↦ h' k hk j v (hgm.mpr ⟨hkw, hj, hv, hA⟩)⟩
  refine ⟨⟨pairSep_subset, fun z hz ↦ ?_⟩, fun k j v hz ↦ ?_⟩
  · obtain ⟨k, hk, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
    have hsk := snoc_mem_finSeqs hs hk
    obtain ⟨v, -, hv⟩ := h.exists_answer hsk hj
    exact ⟨v, hgm.mpr ⟨hk, hj, hv.1, hv⟩, fun v' hv' ↦
      h.answer_unique (trans hω hj) hsk (hgm.mp hv').2.2.2 hv⟩
  · obtain ⟨hk, hj, -, hv⟩ := hgm.mp hz
    have hsk := snoc_mem_finSeqs hs hk
    obtain ⟨v', hb, hv'⟩ := h.exists_answer hsk hj
    exact h.answer_unique (trans hω hj) hsk hv' hv ▸ hb

/-- **Pure localization.** Suppose that slaloms of width `w` cover almost all rows of each array
below `H`. Then for each name of a function below `H`, every finite sequence is the stem of a
condition which forces the function into a slalom of width `(c + 1) * w`. -/
theorem IsWordName.exists_pure_slalom (h : IsWordName (treePoset N hU) H F) {w c : ℕ → ℕ}
    {ω' γ : ZFSet.{u}} (hω' : Width N w ω') (hc : Width N c γ) (hcg : Grows c)
    (hw : CoversRows N U H w) (hs : s ∈ FS.{u}) :
    ∃ S, Slim N ZFSet.omega (fun j ↦ (c j + 1) * w j) S ∧ ∃ φ ∈ dual N U, ∀ q,
      (treePoset N hU).Le q (ZFSet.pair s φ) → ∀ j ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair j v) q ∈ F → ZFSet.pair j v ∈ S := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  have hsN : s ∈ N := trans hFS hs
  have hUN := hU.mem
  have hγ := hc.mem
  have ha := definable_answer hU h.mem
  have hsn := definable_snoc (N := N)
  have hsm : ∀ a ∈ N, ∀ b ∈ N, snoc a b ∈ N := fun a ha b hb ↦ snoc_mem ha hb
  have hsl := definable_slim hω' hω
  have hR := powersetIn_mem (prod_mem hω hω)
  obtain ⟨e, he, hef, hei⟩ := isCountableIn_finSeqs_omega (M := N)
  obtain ⟨L, hL, hLf, hLs⟩ := exists_selector_of_definable hFS hR
    (P := fun s S ↦ Slim N ZFSet.omega w S ∧ ∃ D ∈ U, ∀ k ∈ D, k ∈ ZFSet.omega.{u} →
      ∀ j ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, Answer hU F (snoc s k) j v →
        ZFSet.pair j v ∈ S)
    (by zfdef [hsl, ha, hsn]; exact hsm) fun s hs ↦
      let ⟨S, hS, h⟩ := exists_slalom h hw hs
      ⟨S, (mem_powersetIn (prod_mem hω hω)).mpr ⟨hS.mem, hS.sub⟩, hS, h⟩
  have hLp {t : ZFSet.{u}} (ht : t ∈ FS.{u}) : ZFSet.pair t (apply L t) ∈ L :=
    pair_apply_mem (isFunction_of_isFunc hLf) ((dom_eq_of_isFunc hLf).symm ▸ ht)
  have hLv {t z : ZFSet.{u}} (h : ZFSet.pair t z ∈ L) : apply L t = z :=
    apply_eq_of_mem (isFunction_of_isFunc hLf) h
  -- the sequence `t` is among the first `c j`
  let Early (t j : ZFSet.{u}) : Prop := ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair j m ∈ γ ∧
    ∃ i ∈ m, ZFSet.pair t i ∈ e
  have hEarly : Definable2 N Early := by zfdef
  let Bad (t k : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    Answer hU F (snoc t k) j v ∧ ((∃ S ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega),
      ZFSet.pair t S ∈ L ∧ ZFSet.pair j v ∉ S) ∨ (¬ Early t j ∧ ¬ Answer hU F t j v))
  have hBad : Definable2 N Bad := by
    zfdef [hEarly, ha, hsn]
    exact hsm
  have hφ : ZFSet.pairSep Bad FS ZFSet.omega ∈ dual N U := by
    refine pairSep_mem_dual hBad fun t ht ↦ ?_
    obtain ⟨-, D, hD, hDL⟩ := hLs t ht
    obtain ⟨i, hi⟩ := mem_dom.mp (show t ∈ dom e from (dom_eq_of_isFunc hef).symm ▸ ht)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hef.1 hi)).2
    obtain ⟨m, hm⟩ := hcg (i + 1)
    have hfin (n : ℕ) : ∃ E ∈ U, ∀ k ∈ E, k ∈ ZFSet.omega ∧ ∀ l < n, ∀ v ∈ ZFSet.omega.{u},
        Answer hU F (snoc t k) (zfNat l) v → Answer hU F t (zfNat l) v := by
      induction n with
      | zero =>
        exact ⟨_, above_mem hU ZFSet.omega_zero, fun k hk ↦ ⟨(ZFSet.mem_sep.mp hk).1,
          fun l hl ↦ absurd hl (Nat.not_lt_zero l)⟩⟩
      | succ n ih =>
        obtain ⟨E, hE, h1⟩ := ih
        obtain ⟨v, -, hv⟩ := h.exists_answer ht (zfNat_mem_omega n)
        obtain ⟨D', hD', hDw, h2⟩ := hv.successors ht
        refine ⟨_, hU.inter E hE D' hD', fun k hk ↦ ?_⟩
        obtain ⟨hk, hk'⟩ := ZFSet.mem_inter.mp hk
        refine ⟨hDw hk', fun l hl v' hv' hA ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hl with hl | rfl
        · exact (h1 k hk).2 l hl v' hv' hA
        · exact h.answer_unique (trans hω (zfNat_mem_omega l)) (snoc_mem_finSeqs ht (hDw hk')) hA
            (h2 k hk') ▸ hv
    obtain ⟨E, hE, h1⟩ := hfin m
    refine ⟨_, hU.inter D hD E hE, fun k hk ⟨j, hj, v, hv, hA, h'⟩ ↦ ?_⟩
    obtain ⟨hkD, hkE⟩ := ZFSet.mem_inter.mp hk
    obtain ⟨hkw, h1⟩ := h1 k hkE
    rcases h' with ⟨S, -, hS, hn⟩ | ⟨h2, h3⟩
    · exact hn (hLv hS ▸ hDL k hkD hkw j hj v hv hA)
    · obtain ⟨l, rfl⟩ := mem_omega_iff.mp hj
      by_cases hl : l < m
      · exact h3 (h1 l hl v hv hA)
      · exact h2 ⟨_, zfNat_mem_omega _, hc.val l, _, zfNat_mem_iff.mpr (hm l (not_lt.mp hl)), hi⟩
  let S := ZFSet.pairSep (fun j v ↦ ∃ t ∈ FS.{u}, (t = s ∨ Early t j) ∧
    ∃ S ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), ZFSet.pair t S ∈ L ∧
      ZFSet.pair j v ∈ S) ZFSet.omega ZFSet.omega
  have hSm {j v t : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) (hv : v ∈ ZFSet.omega.{u})
      (ht : t ∈ FS.{u}) (h1 : t = s ∨ Early t j) (h2 : ZFSet.pair j v ∈ apply L t) :
      ZFSet.pair j v ∈ S :=
    pair_mem_pairSep.mpr ⟨hj, hv, t, ht, h1, _, apply_mem_codomain hLf ht, hLp ht, h2⟩
  refine ⟨S, ⟨pairSep_mem (by zfdef [hEarly]) hω hω, pairSep_subset, fun n ↦ ?_⟩, _, hφ,
    fun q hq j hj v hv hF ↦ ?_⟩
  · -- the slice is a union of `c n + 1` small sets
    classical
    let T (i : ℕ) : Set ZFSet.{u} := {v | ∃ t ∈ FS.{u}, ZFSet.pair t (zfNat i) ∈ e ∧
      ZFSet.pair (zfNat n) v ∈ apply L t}
    have hT (i : ℕ) : (T i).encard ≤ w n := by
      by_cases hi : ∃ t ∈ FS.{u}, ZFSet.pair t (zfNat i) ∈ e
      · obtain ⟨t, ht, hti⟩ := hi
        refine (Set.encard_le_encard fun v ↦ ?_).trans ((hLs t ht).1.bound n)
        rintro ⟨t', ht', hti', hv⟩
        exact hei t ht t' ht' _ (zfNat_mem_omega i) hti hti' ▸ hv
      · rw [show T i = ∅ from Set.eq_empty_of_forall_notMem fun v ⟨t, ht, h, _⟩ ↦ hi ⟨t, ht, h⟩]
        simp
    have hsub : slice S n ⊆ slice (apply L s) n ∪ ⋃ i ∈ Finset.range (c n), T i := by
      intro v hv
      obtain ⟨-, -, t, ht, h1, S', -, hS', h2⟩ := pair_mem_pairSep.mp hv
      obtain rfl := hLv hS'
      rcases h1 with rfl | ⟨m, hm, hnm, i, hi, hti⟩
      · exact .inl h2
      · obtain rfl := hc.eq hnm
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hm hi)
        exact .inr (Set.mem_biUnion (Finset.mem_coe.mpr (Finset.mem_range.mpr
          (zfNat_mem_iff.mp hi))) ⟨t, ht, hti, h2⟩)
    have hU' := encard_biUnion_le (d := w n) (Finset.range (c n)) T fun i _ ↦ hT i
    rw [Finset.card_range] at hU'
    refine (Set.encard_le_encard hsub).trans ((Set.encard_union_le _ _).trans
      ((add_le_add ((hLs s hs).1.bound n) hU').trans_eq ?_))
    push_cast
    ring
  · obtain ⟨t, ht, χ, hχ, rfl, hle⟩ := exists_of_le hq
    have key {t : ZFSet.{u}} (ht : t ∈ FS.{u}) (hle : ALe t (ZFSet.pairSep Bad FS ZFSet.omega) s
        (ZFSet.pairSep Bad FS ZFSet.omega)) :
        t = s ∨ ∀ v ∈ ZFSet.omega.{u}, Answer hU F t j v → ZFSet.pair j v ∈ S := by
      refine ale_induction (P := fun t ↦ t = s ∨ ∀ v ∈ ZFSet.omega.{u}, Answer hU F t j v →
        ZFSet.pair j v ∈ S) hs (.inl rfl) (fun r hr _ k hk hrk ih ↦ .inr fun v hv hA ↦ ?_) ht hle
      have hn : ¬ Bad r k := fun h ↦ hrk (pair_mem_pairSep.mpr ⟨hr, hk, h⟩)
      have h1 : ZFSet.pair j v ∈ apply L r := by
        by_contra h1
        exact hn ⟨j, hj, v, hv, hA, .inl ⟨_, apply_mem_codomain hLf hr, hLp hr, h1⟩⟩
      by_cases h2 : r = s ∨ Early r j
      · exact hSm hj hv hr h2 h1
      · obtain ⟨h2, h3⟩ := not_or.mp h2
        refine ih.resolve_left h2 v hv ?_
        by_contra h4
        exact hn ⟨j, hj, v, hv, hA, .inr ⟨h3, h4⟩⟩
    by_cases hts : t = s
    · subst hts
      obtain ⟨k, hk, -, hkE⟩ := hU.often _ (allowed_mem hU hχ ht) ∅ ZFSet.omega_zero
      have hkχ := (ZFSet.mem_sep.mp hkE).2
      have htk := snoc_mem_finSeqs ht hk
      have hl := snoc_le (hU := hU) ht hχ hk hkχ
      obtain ⟨-, -, hl'⟩ := treePoset_le_iff.mp (hl.trans hq)
      refine (key htk (ale_self hl')).resolve_left (fun he ↦ ?_) v hv
        (h.answer_of_mem hv hχ (h.mono _ _ _ _ hF hl))
      have : ZFSet.pair (dom t) k ∈ t :=
        (ZFSet.ext_iff.mp he _).mp (mem_snoc.mpr (.inl rfl))
      exact ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, this⟩)
    · exact (key ht (ale_self hle)).resolve_left hts v hv (h.answer_of_mem hv hχ hF)

end TopologyByExample.EightModels.Trees
