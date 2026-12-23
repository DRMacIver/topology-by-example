/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Poset

/-!
# Reachable and blocked sets of conditions

Let `p` be a condition and let `E` be a finite set of colours. A set `D` of conditions is reachable
below `p` if there is a countable ordinal `a` such that each demand with nodes outside `a` and
colours in `E` which `p` satisfies is satisfied by some `q ≤ p` in `D` of height at most `a`. It is
blocked below `p` if there is a set `Z` of demands with arbitrarily large index and with colours in
`E`, satisfied by `p`, such that no `q ≤ p` in `D` satisfies demands in `Z` of arbitrarily large
index. If the promise `Z` is added to `p`, then no condition in `D` is below the result.

* `reach_or_blocked`: each set of conditions is reachable or blocked;
* `reach_of_dense`: sets which are dense below `p` are reachable;
* `blocked_of_cover`: sets which are covered by two blocked sets are blocked.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D D₁ D₂ E Z a b p q r s u v n : ZFSet.{u}}

/-- The ordinal `a` shows that `D` is reachable below `p`. -/
def ReachAt (V : Set ZFSet.{u}) [TransitiveModel V] (T D p E a : ZFSet.{u}) : Prop :=
  ∀ u ∈ Dem V, (∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u → v ∉ a ∧ n ∈ E) →
    Avoid T (col p) u → ∃ q ∈ D, Str q p ∧ hgt q ⊆ a ∧ Avoid T (col q) u

/-- Demands with nodes far outside and colours in `E` can be satisfied in `D` below `p`. -/
def Reach (V : Set ZFSet.{u}) [TransitiveModel V] (T D p E : ZFSet.{u}) : Prop :=
  ∃ a ∈ aleph1In V, ReachAt V T D p E a

/-- The set `Z` of demands is satisfied by `p` and has colours in `E`, but no condition in `D` below
`p` satisfies demands in `Z` of arbitrarily large index. -/
structure Blocks (V : Set ZFSet.{u}) [TransitiveModel V] (T D p E Z : ZFSet.{u}) : Prop where
  /-- The set consists of indexed demands. -/
  sub : Z ⊆ ZFSet.prod (aleph1In V) (Dem V)
  /-- There are demands of arbitrarily large index. -/
  often : Often V fun b u ↦ ZFSet.pair b u ∈ Z
  /-- The demands are satisfied by `p`. -/
  avoid : ∀ b u, ZFSet.pair b u ∈ Z → Avoid T (col p) u
  /-- The colours belong to `E`. -/
  colour : ∀ b u, ZFSet.pair b u ∈ Z → ∀ v n, ZFSet.pair v n ∈ u → n ∈ E
  /-- Conditions in `D` do not satisfy demands of large index. -/
  not_often : ∀ q ∈ D, Str q p → ¬ Often V fun b u ↦ ZFSet.pair b u ∈ Z ∧ Avoid T (col q) u

/-- Some set of demands blocks `D` below `p`. -/
def Blocked (V : Set ZFSet.{u}) [TransitiveModel V] (T D p E : ZFSet.{u}) : Prop :=
  ∃ Z ∈ V, Blocks V T D p E Z

theorem ReachAt.mono (h : ReachAt V T D p E a) (hs : a ⊆ b) : ReachAt V T D p E b :=
  fun u hu h1 h2 ↦ by
    obtain ⟨q, hq, hqp, hqa, hqu⟩ := h u hu (fun v hv n hn h ↦
      ⟨fun hva ↦ (h1 v hv n hn h).1 (hs hva), (h1 v hv n hn h).2⟩) h2
    exact ⟨q, hq, hqp, fun _ h ↦ hs (hqa h), hqu⟩

/-- A condition which keeps a blocking set is not in `D`. -/
theorem Blocks.notMem (h : Blocks V T D p E Z) (hq : IsCond V T A q) (hqp : Str q p)
    (hZ : Z ∈ pro q) (hA : A ∈ V) : q ∉ D := fun hD ↦
  h.not_often q hD hqp ((hq.keeps Z hZ ∅ (empty_mem_fins hA)
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim).mono fun _ _ _ _ h ↦ ⟨h.1, h.2.1⟩)

/-- **Each set of conditions is reachable or blocked.** -/
theorem reach_or_blocked (hT : IsTree V T A) (hD : D ∈ V) (hDc : ∀ q ∈ D, IsCond V T A q)
    (hp : IsCond V T A p) (hE : E ∈ V) : Reach V T D p E ∨ Blocked V T D p E := by
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  unfold Reach ReachAt at h
  push Not at h
  have hDem := dem_mem (V := V)
  have hpV : p ∈ V := TransitiveModel.trans (conds_mem hT.T_mem hT.A_mem)
    ((mem_conds hT.A_mem).mpr hp)
  have hcp := hp.col_mem
  let R (a u : ZFSet.{u}) := (∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u →
    v ∉ a ∧ n ∈ E) ∧ Avoid T (col p) u ∧ ∀ q ∈ D, Str q p → hgt q ⊆ a → ¬ Avoid T (col q) u
  have hR : Definable2 V R := by
    tvdef [defTerm_col, defTerm_hgt, definable_str, definable_avoid hT.T_mem]
  have hZ {a u : ZFSet.{u}} : ZFSet.pair a u ∈ ZFSet.pairSep R (aleph1In V) (Dem V) ↔
      a ∈ aleph1In V ∧ u ∈ Dem V ∧ R a u := TreePoset.pair_mem_sep
  refine ⟨_, pairSep_mem hR aleph1In_mem hDem, ?_, fun b hb ↦ ?_, fun b u h ↦ ?_, fun b u h ↦ ?_,
    fun q hq hqp ho ↦ ?_⟩
  · intro z hz
    obtain ⟨a, ha, u, hu, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  · obtain ⟨b', hb', hbb, -⟩ := exists_above hb hb
    obtain ⟨u, hu, h'⟩ := h b' hb'
    exact ⟨b', hb', hbb, u, hu, hZ.mpr ⟨hb', hu, h'⟩⟩
  · exact (hZ.mp h).2.2.2.1
  · intro v n hn
    obtain ⟨-, hu, h, -⟩ := hZ.mp h
    obtain ⟨hv, hnω⟩ := pair_mem_dem hu hn
    exact (h v hv n hnω hn).2
  · obtain ⟨b, hb, hqb, u, -, hbu, hav⟩ := ho _ (hDc q hq).hgt_mem
    exact (hZ.mp hbu).2.2.2.2 q hq hqp
      ((isOrdinal_aleph1In.mem hb).isTransitive _ hqb) hav

/-- A blocking set can be added to the promises. -/
theorem Blocks.exists_cond (hT : IsTree V T A) (hp : IsCond V T A p) (h : Blocks V T D p E Z)
    (hZ : Z ∈ V) (hE : E ∈ fins V ZFSet.omega) :
    ∃ q, IsCond V T A q ∧ Str q p ∧ Z ∈ pro q := by
  obtain ⟨q, hq, hqp, hZ, -⟩ := exists_promise hT hp hE hZ h.sub h.often
    fun b u hbu ↦ ⟨h.avoid b u hbu, h.colour b u hbu⟩
  exact ⟨q, hq, hqp, hZ⟩

/-- A set of conditions which is dense below `p` is reachable. -/
theorem reach_of_dense (hT : IsTree V T A) (hD : D ∈ V) (hDc : ∀ q ∈ D, IsCond V T A q)
    (hp : IsCond V T A p) (hE : E ∈ fins V ZFSet.omega)
    (hd : ∀ r, IsCond V T A r → Str r p → ∃ q ∈ D, Str q r) : Reach V T D p E := by
  refine (reach_or_blocked hT hD hDc hp
    (TransitiveModel.trans (fin_mem omega_mem) hE)).resolve_right ?_
  rintro ⟨Z, hZ, h⟩
  obtain ⟨r, hr, hrp, hZr⟩ := h.exists_cond hT hp hZ hE
  obtain ⟨q, hq, hqr⟩ := hd r hr hrp
  exact h.notMem (hDc q hq) (hqr.trans hrp) (hqr.2.2 hZr) hT.A_mem hq

/-- Subsets of blocked sets are blocked. -/
theorem Blocked.mono (h : Blocked V T D₁ p E) (hs : D ⊆ D₁) : Blocked V T D p E := by
  obtain ⟨Z, hZ, h⟩ := h
  exact ⟨Z, hZ, h.sub, h.often, h.avoid, h.colour, fun q hq ↦ h.not_often q (hs hq)⟩

/-- **Blocked sets form an ideal.** If below each condition in `D` which is below `p` there is a
condition in one of two blocked sets, then `D` is blocked. -/
theorem blocked_of_cover (hT : IsTree V T A) (hDc : ∀ q ∈ D, IsCond V T A q)
    (hE : E ∈ fins V ZFSet.omega) (h₁ : Blocked V T D₁ p E) (h₂ : Blocked V T D₂ p E)
    (hc : ∀ q ∈ D, Str q p → ∀ r, IsCond V T A r → Str r q →
      ∃ s, IsCond V T A s ∧ Str s r ∧ (s ∈ D₁ ∨ s ∈ D₂)) : Blocked V T D p E := by
  obtain ⟨Z₁, hZ₁, h₁⟩ := h₁
  obtain ⟨Z₂, hZ₂, h₂⟩ := h₂
  have hDem := dem_mem (V := V)
  let R (b u : ZFSet.{u}) := ∃ b₁ ∈ aleph1In V, ∃ b₂ ∈ aleph1In V, ∃ u₁ ∈ Dem V, ∃ u₂ ∈ Dem V,
    b ∈ b₁ ∧ b ∈ b₂ ∧ ZFSet.pair b₁ u₁ ∈ Z₁ ∧ ZFSet.pair b₂ u₂ ∈ Z₂ ∧ u = u₁ ∪ u₂
  have hR : Definable2 V R := by tvdef
  have hZ {b u : ZFSet.{u}} : ZFSet.pair b u ∈ ZFSet.pairSep R (aleph1In V) (Dem V) ↔
      b ∈ aleph1In V ∧ u ∈ Dem V ∧ R b u := TreePoset.pair_mem_sep
  have hZV : ZFSet.pairSep R (aleph1In V) (Dem V) ∈ V := pairSep_mem hR aleph1In_mem hDem
  have hav {c u₁ u₂ : ZFSet.{u}} (h : Avoid T c (u₁ ∪ u₂)) : Avoid T c u₁ ∧ Avoid T c u₂ :=
    ⟨fun s v n hn ↦ h s v n (ZFSet.mem_union.mpr (.inl hn)),
      fun s v n hn ↦ h s v n (ZFSet.mem_union.mpr (.inr hn))⟩
  have hcolour (b u) (hbu : ZFSet.pair b u ∈ ZFSet.pairSep R (aleph1In V) (Dem V)) (v n)
      (hn : ZFSet.pair v n ∈ u) : n ∈ E := by
    obtain ⟨-, -, b₁, -, b₂, -, u₁, -, u₂, -, -, -, h3, h4, rfl⟩ := hZ.mp hbu
    exact (ZFSet.mem_union.mp hn).elim (h₁.colour _ _ h3 v n) (h₂.colour _ _ h4 v n)
  refine ⟨_, hZV, fun z hz ↦ ?_, fun b hb ↦ ?_, fun b u h ↦ ?_, hcolour, fun q hq hqp ho ↦ ?_⟩
  · obtain ⟨b, hb, u, hu, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hb, hu⟩
  · obtain ⟨b', hb', hbb, -⟩ := exists_above hb hb
    obtain ⟨b₁, hb₁, h1, u₁, hu₁, h1'⟩ := h₁.often b' hb'
    obtain ⟨b₂, hb₂, h2, u₂, hu₂, h2'⟩ := h₂.often b' hb'
    have hu := union_mem_fins nodes_mem hu₁ hu₂
    exact ⟨b', hb', hbb, _, hu, hZ.mpr ⟨hb', hu, b₁, hb₁, b₂, hb₂, u₁, hu₁, u₂, hu₂, h1, h2, h1',
      h2', rfl⟩⟩
  · obtain ⟨-, -, b₁, -, b₂, -, u₁, -, u₂, -, -, -, h3, h4, rfl⟩ := hZ.mp h
    intro s v n hn
    exact (ZFSet.mem_union.mp hn).elim (h₁.avoid _ _ h3 s v n) (h₂.avoid _ _ h4 s v n)
  · -- keep the demands which `q` satisfies
    have hqV := (hDc q hq).col_mem
    let Q (b u : ZFSet.{u}) := ZFSet.pair b u ∈ ZFSet.pairSep R (aleph1In V) (Dem V) ∧
      Avoid T (col q) u
    have hQ : Definable2 V Q := by tvdef [definable_avoid hT.T_mem]
    have hY {b u : ZFSet.{u}} : ZFSet.pair b u ∈ ZFSet.pairSep Q (aleph1In V) (Dem V) ↔
      b ∈ aleph1In V ∧ u ∈ Dem V ∧ Q b u := TreePoset.pair_mem_sep
    obtain ⟨r, hr, hrq, hYr, -⟩ := exists_promise hT (hDc q hq) hE
      (pairSep_mem hQ aleph1In_mem hDem) (fun z hz ↦ by
        obtain ⟨b, hb, u, hu, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hb, hu⟩)
      (ho.mono fun b hb u hu h ↦ hY.mpr ⟨hb, hu, h⟩)
      fun b u h ↦ ⟨(hY.mp h).2.2.2, hcolour b u (hY.mp h).2.2.1⟩
    obtain ⟨s, hs, hsr, hsD⟩ := hc q hq hqp r hr hrq
    have hk := hs.keeps _ (hsr.2.2 hYr) ∅ (empty_mem_fins hT.A_mem)
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    have hsp := (hsr.trans hrq).trans hqp
    rcases hsD with hsD | hsD
    · refine h₁.not_often s hsD hsp fun b hb ↦ ?_
      obtain ⟨b', hb', hbb, u, hu, hbu, h', -⟩ := hk b hb
      obtain ⟨-, -, b₁, hb₁, b₂, -, u₁, hu₁, u₂, -, h1, -, h3, -, rfl⟩ :=
        hZ.mp (hY.mp hbu).2.2.1
      exact ⟨b₁, hb₁, mem_of_mem hb₁ hbb h1, u₁, hu₁, h3, (hav h').1⟩
    · refine h₂.not_often s hsD hsp fun b hb ↦ ?_
      obtain ⟨b', hb', hbb, u, hu, hbu, h', -⟩ := hk b hb
      obtain ⟨-, -, b₁, -, b₂, hb₂, u₁, -, u₂, hu₂, -, h2, -, h4, rfl⟩ :=
        hZ.mp (hY.mp hbu).2.2.1
      exact ⟨b₂, hb₂, mem_of_mem hb₂ hbb h2, u₂, hu₂, h4, (hav h').2⟩

end TopologyByExample.Forcing.SealingTree
