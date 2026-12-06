/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.3: ranks below ω₁ and a condition whose branches meet the dense set

The item has two claims, both about an open dense set `D` of Laver conditions and a Laver condition `p` with
stem `s`. First, every node `t` of `p` extending `s` has rank `rk^p_D(t)` below `ω₁`. Second, there is a
condition `p̄` with `p ≤⁰ p̄` such that every branch through `p̄` has an initial segment `η|k` whose condition
`p̄_{η|k}` is `≤⁰` some member of `D`. Both are stated for the glossary's `laverRank`, `zeroLE`, `ptCond`,
`restrictSeq` and `IsBranchThrough`, with `ω₁` as `Ordinal.omega 1`. The ranks take values in
`WithTop Ordinal.{0}`, so the first claim is a strict comparison in that order.

Restored condition (glossary dropped list, `laverRank`): the book takes `D` to be open dense, so both claims
carry the hypothesis `hD : IsOpenDense D`. The rank is defined only on the nodes of `p`, so the first claim
quantifies over nodes `t ∈ p` extending the stem. The index `η|k` in the second claim is a node of `p̄`
because `η` is a branch through `p̄`. As in the book, `k` ranges over all of `ω`: for `k` below the length
of the stem, `η|k` is an initial segment of the stem and `p̄_{η|k} = p̄`, which is the book's own value and
the value of `ptCond` there.

The first claim is proved in two parts. A node extending the stem never has rank `⊤`: if it did, all but
finitely many of its children would have rank `⊤` as well, so the rank-`⊤` nodes above it contain a
condition with the same stem, and density yields a node of that condition with rank `0`, a contradiction.
Then a least counterexample of ordinal rank at least `ω₁` gives a countable family of ranks below `ω₁`
whose supremum is below `ω₁`, which bounds the rank of the node itself. The book's Fact 27.2 is therefore
not used as a hypothesis; the rank facts it supplies are proved here from the glossary definition.

The second claim takes `p̄` to be the set of nodes of `p` along which the rank drops at every node of
positive rank above the stem, with the nodes below a first rank-`0` node restricted to a dense witness of
that node. Every branch then meets a rank-`0` node, which is the required witness.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-! ### Helper lemmas about initial segments and lists -/

private lemma initSeg_antisymm_aux {u t : List ℕ} (h₁ : InitSeg u t) (h₂ : InitSeg t u) : u = t := by
  rw [initSeg_iff_isPrefix] at h₁ h₂
  exact h₁.eq_of_length (le_antisymm h₁.length_le h₂.length_le)

private lemma initSeg_take_aux (u : List ℕ) (i : ℕ) : InitSeg (u.take i) u := by
  rw [initSeg_iff_isPrefix]
  exact List.take_prefix i u

private lemma initSeg_snoc_aux {w u : List ℕ} {n : ℕ} (h : InitSeg w (u ++ [n])) :
    InitSeg w u ∨ w = u ++ [n] := by
  rw [initSeg_iff_isPrefix, List.prefix_concat_iff] at h
  rcases h with h | h
  · exact Or.inr h
  · exact Or.inl ((initSeg_iff_isPrefix _ _).mpr h)

private lemma initSeg_snoc_self_aux (u : List ℕ) (n : ℕ) : InitSeg u (u ++ [n]) := by
  rw [initSeg_iff_isPrefix]
  exact List.prefix_append u [n]

private lemma initSeg_of_len_aux {s t : List ℕ} (hc : InitSeg t s ∨ InitSeg s t)
    (hl : s.length ≤ t.length) : InitSeg s t := by
  rcases hc with h | h
  · have heq : t = s := ((initSeg_iff_isPrefix _ _).mp h).eq_of_length (le_antisymm h.1 hl)
    rw [heq]
    exact initSeg_refl s
  · exact h

private lemma take_take_aux (v : List ℕ) {j m : ℕ} (h : j ≤ m) : (v.take m).take j = v.take j := by
  rw [List.take_take, min_eq_left h]

private lemma take_eq_aux {w u : List ℕ} (h : InitSeg w u) {j : ℕ} (hj : j ≤ w.length) :
    w.take j = u.take j := by
  have hw : u.take w.length = w := h.2
  calc w.take j = (u.take w.length).take j := by rw [hw]
    _ = u.take j := take_take_aux u hj

private lemma restrictSeq_length_aux (η : ℕ → ℕ) (k : ℕ) : (restrictSeq η k).length = k := by
  simp [restrictSeq]

private lemma restrictSeq_take_aux (η : ℕ → ℕ) {j m : ℕ} (h : j ≤ m) :
    (restrictSeq η m).take j = restrictSeq η j := by
  unfold restrictSeq
  rw [← List.map_take, List.take_range, min_eq_left h]

/-- The zero condition below a node `u` of `p`: a condition `q` with stem `u` whose nodes all lie in `p`
satisfies `p_u ≤⁰ q`. -/
private lemma zeroLE_ptCond_aux (p q : LaverCondition) {u : List ℕ} (hu : u ∈ p)
    (hsu : InitSeg p.stem u) (hqs : q.stem = u) (hqt : ∀ v ∈ q.tree, v ∈ p) :
    zeroLE (p.ptCond u) q := by
  obtain ⟨hst, htr⟩ := LaverCondition.ptCond_of_initSeg hu hsu
  unfold zeroLE
  refine ⟨(LaverCondition.le_iff _ _).mpr ⟨?_, ?_⟩, ?_⟩
  · rw [hst, hqs]
    exact initSeg_refl u
  · rw [htr]
    intro v hv
    have hvp := hqt v hv
    have hcomp : InitSeg v u ∨ InitSeg u v := by
      have := q.isStem.2.1 v hv
      rw [hqs] at this
      exact this
    exact show v ∈ p ∧ (InitSeg v u ∨ InitSeg u v) from ⟨hvp, hcomp⟩
  · rw [hst, hqs]

/-- Consequences of `zeroLE (p.ptCond w) q` for a node `w` of `p` above the stem. -/
private lemma zeroLE_facts_aux {p : LaverCondition} {w : List ℕ} {q : LaverCondition} (hw : w ∈ p)
    (hsw : InitSeg p.stem w) (h : zeroLE (p.ptCond w) q) :
    q.stem = w ∧ ∀ v ∈ q.tree, v ∈ p ∧ (InitSeg v w ∨ InitSeg w v) := by
  obtain ⟨hst, htr⟩ := LaverCondition.ptCond_of_initSeg hw hsw
  unfold zeroLE at h
  obtain ⟨hle, hse⟩ := h
  have hsub : q.tree ⊆ (p.ptCond w).tree := ((LaverCondition.le_iff _ _).mp hle).2
  refine ⟨by rw [← hse, hst], fun v hv => ?_⟩
  have hv' := hsub hv
  rw [htr] at hv'
  exact show v ∈ p ∧ (InitSeg v w ∨ InitSeg w v) from hv'

/-! ### Ranks: the rank of a node above the stem is not `⊤` -/

private def topTree (p : LaverCondition) (rk : List ℕ → WithTop Ordinal.{0}) (t : List ℕ) :
    Set (List ℕ) :=
  {u | u ∈ p ∧ (InitSeg u t ∨ (InitSeg t u ∧ ∀ w, InitSeg t w → InitSeg w u → rk w = ⊤))}

private lemma mem_topTree_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}} {t u : List ℕ} :
    u ∈ topTree p rk t ↔ u ∈ p ∧ (InitSeg u t ∨ (InitSeg t u ∧ ∀ w, InitSeg t w → InitSeg w u → rk w = ⊤)) :=
  Iff.rfl

/-- Along a node `u` of rank `⊤`, all but finitely many children have rank `⊤`. -/
private lemma finite_nontop_aux (p : LaverCondition) (D : Set LaverCondition)
    (rk : List ℕ → WithTop Ordinal.{0}) (hrk : IsLaverRank p D rk) (v : List ℕ) (hv : v ∈ p)
    (htop : rk v = ⊤) : {n | n ∈ p.next v ∧ rk (v ++ [n]) ≠ ⊤}.Finite := by
  have hup := hrk.2.1
  by_contra hinf
  have hval : ∀ n : ℕ, ∃ a : Ordinal.{0}, rk (v ++ [n]) ≠ ⊤ → (a : WithTop Ordinal.{0}) = rk (v ++ [n]) := by
    intro n
    by_cases h : rk (v ++ [n]) = ⊤
    · exact ⟨0, fun h' => absurd h h'⟩
    · obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp h
      exact ⟨a, fun _ => ha⟩
  choose g hg using hval
  have : Countable (Set.range g) := (Set.countable_range g).to_subtype
  obtain ⟨b, hb⟩ := (Ordinal.bddAbove_of_small (s := Set.range g))
  have hgb : ∀ n, g n ≤ b := fun n => hb ⟨n, rfl⟩
  have hsub : {n | n ∈ p.next v ∧ rk (v ++ [n]) ≠ ⊤} ⊆
      {n | n ∈ p.next v ∧ rk (v ++ [n]) < ((b + 1 : Ordinal.{0}) : WithTop Ordinal.{0})} := by
    rintro n ⟨hn, hne⟩
    refine ⟨hn, ?_⟩
    rw [← hg n hne]
    exact WithTop.coe_lt_coe.mpr ((hgb n).trans_lt (lt_add_one b))
  have h2 := hup v hv (b + 1) (Set.Infinite.mono hsub hinf)
  rw [htop] at h2
  exact WithTop.coe_ne_top (top_le_iff.mp h2)

/-- A node of `p` above the stem does not have rank `⊤`. -/
private lemma rank_not_top_aux (p : LaverCondition) (D : Set LaverCondition)
    (rk : List ℕ → WithTop Ordinal.{0}) (hrk : IsLaverRank p D rk)
    (hdens : ∀ r : LaverCondition, ∃ q ∈ D, r ≤ q)
    (t : List ℕ) (ht : t ∈ p) (hst : InitSeg p.stem t) : rk t ≠ ⊤ := by
  have hz := hrk.1
  intro htop
  have hint : ∀ u ∈ topTree p rk t, InitSeg t u → ∀ w, InitSeg t w → InitSeg w u → rk w = ⊤ := by
    intro u hu hsu w hw hwu
    rcases (mem_topTree_aux.mp hu).2 with h | ⟨-, h⟩
    · have hut : u = t := initSeg_antisymm_aux h hsu
      have hwt : w = t := initSeg_antisymm_aux (hut ▸ hwu) hw
      rw [hwt]
      exact htop
    · exact h w hw hwu
  have hsub : ∀ u ∈ topTree p rk t, ∀ w, InitSeg w u → w ∈ topTree p rk t := by
    intro u hu w hwu
    obtain ⟨hup, hcase⟩ := mem_topTree_aux.mp hu
    have hwp : w ∈ p := p.isTree.2 u hup w hwu
    rcases hcase with h | ⟨hsu, h⟩
    · exact mem_topTree_aux.mpr ⟨hwp, Or.inl (initSeg_trans hwu h)⟩
    · by_cases hwt : InitSeg w t
      · exact mem_topTree_aux.mpr ⟨hwp, Or.inl hwt⟩
      · have hcomp : InitSeg w t ∨ InitSeg t w := by
          rcases List.prefix_or_prefix_of_prefix ((initSeg_iff_isPrefix _ _).mp hwu)
              ((initSeg_iff_isPrefix _ _).mp hsu) with h' | h'
          · exact Or.inl ((initSeg_iff_isPrefix _ _).mpr h')
          · exact Or.inr ((initSeg_iff_isPrefix _ _).mpr h')
        rcases hcomp with h' | h'
        · exact absurd h' hwt
        · exact mem_topTree_aux.mpr ⟨hwp, Or.inr ⟨h', fun x hx hxw => h x hx (initSeg_trans hxw hwu)⟩⟩
  have hTree : IsIncTree (topTree p rk t) :=
    ⟨fun u hu => p.isTree.1 (mem_topTree_aux.mp hu).1, fun u hu w hwu => hsub u hu w hwu⟩
  have hStem : IsLaverStem (topTree p rk t) t := by
    refine ⟨mem_topTree_aux.mpr ⟨ht, Or.inl (initSeg_refl t)⟩, fun u hu => ?_, fun u hu hsu => ?_⟩
    · rcases (mem_topTree_aux.mp hu).2 with h | ⟨h, -⟩
      · exact Or.inl h
      · exact Or.inr h
    · obtain ⟨hup, -⟩ := mem_topTree_aux.mp hu
      have hsp : InitSeg p.stem u := initSeg_trans hst hsu
      have hnext : (nextSet p.tree u).Infinite := p.isStem.2.2 u hup hsp
      have hutop : rk u = ⊤ := hint u hu hsu u hsu (initSeg_refl u)
      have hfin := finite_nontop_aux p D rk hrk u hup hutop
      refine Set.Infinite.mono ?_ (hnext.sdiff hfin)
      rintro n ⟨hnp, hnot⟩
      have hchild : rk (u ++ [n]) = ⊤ := by
        by_contra hc
        exact hnot ⟨hnp, hc⟩
      refine mem_topTree_aux.mpr ⟨hnp, Or.inr ⟨initSeg_trans hsu (initSeg_snoc_self_aux u n), ?_⟩⟩
      intro w hw hwn
      rcases initSeg_snoc_aux hwn with h' | h'
      · exact hint u hu hsu w hw h'
      · rw [h']
        exact hchild
  let r : LaverCondition := ⟨t, topTree p rk t, hTree, hStem⟩
  obtain ⟨q, hqD, hrq⟩ := hdens r
  have hrq' := (LaverCondition.le_iff r q).mp hrq
  have hqs_mem : q.stem ∈ topTree p rk t := hrq'.2 q.isStem.1
  have hqs_p : q.stem ∈ p := (mem_topTree_aux.mp hqs_mem).1
  have hqs_rk : rk q.stem = ⊤ := hint q.stem hqs_mem hrq'.1 q.stem hrq'.1 (initSeg_refl _)
  have hzero : rk q.stem = 0 :=
    (hz q.stem hqs_p).mpr ⟨q, hqD, zeroLE_ptCond_aux p q hqs_p (initSeg_trans hst hrq'.1) rfl
      (fun v hv => (mem_topTree_aux.mp (hrq'.2 hv)).1)⟩
  rw [hqs_rk] at hzero
  exact absurd hzero (by simp)

/-- The rank of a node of `p` above the stem is below `ω₁`. -/
private lemma rank_lt_omega_aux (p : LaverCondition) (D : Set LaverCondition)
    (rk : List ℕ → WithTop Ordinal.{0}) (hrk : IsLaverRank p D rk)
    (hnt : ∀ t ∈ p, InitSeg p.stem t → rk t ≠ ⊤) (t : List ℕ) (ht : t ∈ p) (hst : InitSeg p.stem t) :
    rk t < ((Ordinal.omega 1 : Ordinal.{0}) : WithTop Ordinal.{0}) := by
  have hup := hrk.2.1
  have hdn := hrk.2.2
  by_contra hcon
  have hne : ({α : Ordinal.{0} | ∃ u ∈ p, InitSeg p.stem u ∧ rk u = (α : WithTop Ordinal.{0}) ∧
      Ordinal.omega 1 ≤ α} : Set Ordinal.{0}).Nonempty := by
    obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp (hnt t ht hst)
    refine ⟨a, t, ht, hst, ha.symm, ?_⟩
    by_contra hlt
    exact hcon (by rw [← ha]; exact WithTop.coe_lt_coe.mpr (not_le.mp hlt))
  obtain ⟨α₀, hα₀S, hmin⟩ := (wellFounded_lt (α := Ordinal.{0})).has_min _ hne
  obtain ⟨t₀, ht₀, hst₀, hr₀, hα₀⟩ := hα₀S
  have hlt0 : (0 : Ordinal.{0}) < Ordinal.omega 1 := Ordinal.omega_pos 1
  have hpos : (α₀ : WithTop Ordinal.{0}) ≠ 0 := by
    intro h
    have h0 : α₀ = 0 := by exact_mod_cast h
    rw [h0] at hα₀
    exact absurd hα₀ (not_le.mpr hlt0)
  rcases hdn t₀ ht₀ α₀ hr₀.le with h0 | hinf
  · exact absurd h0 (by rw [hr₀]; exact hpos)
  · have hg : ∀ n : ℕ, ∃ β : Ordinal.{0}, (n ∈ {n | n ∈ p.next t₀ ∧
        rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}) →
          rk (t₀ ++ [n]) = (β : WithTop Ordinal.{0}) ∧ β < Ordinal.omega 1 := by
      intro n
      by_cases hn : n ∈ {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}
      · obtain ⟨hnp, hlt⟩ := hn
        have hstn : InitSeg p.stem (t₀ ++ [n]) := initSeg_trans hst₀ (initSeg_snoc_self_aux t₀ n)
        obtain ⟨β, hβ⟩ := WithTop.ne_top_iff_exists.mp (hnt _ hnp hstn)
        refine ⟨β, fun _ => ⟨hβ.symm, ?_⟩⟩
        by_contra hge
        have hlt' : (β : WithTop Ordinal.{0}) < (α₀ : WithTop Ordinal.{0}) := by
          rw [hβ]
          exact hlt
        exact hmin β ⟨t₀ ++ [n], hnp, hstn, hβ.symm, not_lt.mp hge⟩ (WithTop.coe_lt_coe.mp hlt')
      · exact ⟨0, fun h => absurd h hn⟩
    choose g hg using hg
    have hgb : ∀ n ∈ {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})},
        g n ≤ ⨆ i : {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}, g i.1 := by
      intro n hn
      have : Countable (Set.range (fun i : {n | n ∈ p.next t₀ ∧
          rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})} => g i.1)) :=
        (Set.countable_range _).to_subtype
      have hbdd := Ordinal.bddAbove_of_small (s := Set.range (fun i : {n | n ∈ p.next t₀ ∧
          rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})} => g i.1))
      exact le_ciSup hbdd ⟨n, hn⟩
    have hbound : ⨆ i : {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}, g i.1 <
        Ordinal.omega 1 :=
      Ordinal.iSup_lt_omega_one (fun i => (hg i.1 i.2).2)
    obtain ⟨b, hb1, hb2⟩ : ∃ b : Ordinal.{0}, b < Ordinal.omega 1 ∧
        ∀ n ∈ {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}, g n ≤ b :=
      ⟨_, hbound, hgb⟩
    have hb1' : b + 1 < Ordinal.omega 1 :=
      Order.IsSuccLimit.add_one_lt (Cardinal.isSuccLimit_omega 1) hb1
    have hsub : {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})} ⊆
        {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < ((b + 1 : Ordinal.{0}) : WithTop Ordinal.{0})} := by
      intro n hn
      refine ⟨hn.1, ?_⟩
      rw [(hg n hn).1]
      exact WithTop.coe_lt_coe.mpr ((hb2 n hn).trans_lt (lt_add_one b))
    have h2 := hup t₀ ht₀ (b + 1) (Set.Infinite.mono hsub hinf)
    rw [hr₀] at h2
    have h3 : α₀ ≤ b + 1 := WithTop.coe_le_coe.mp h2
    exact absurd (hα₀.trans h3) (not_le.mpr hb1')

/-- Halbeisen 27.3, first claim. Let `D` be open dense and let `t` be a node of `p` extending the stem
of `p`. Then the rank of `t` is an ordinal below `ω₁`. -/
theorem laverRank_lt_omega_one (p : LaverCondition) (D : Set LaverCondition) (hD : IsOpenDense D)
    (t : List ℕ) (ht : t ∈ p) (hst : InitSeg p.stem t) :
    laverRank p D t < ((Ordinal.omega 1 : Ordinal.{0}) : WithTop Ordinal.{0}) := by
  have hdens : ∀ r : LaverCondition, ∃ q ∈ D, r ≤ q := fun r => hD.2 r
  exact rank_lt_omega_aux p D (laverRank p D) (isLaverRank_laverRank p D)
    (fun t' ht' hst' => rank_not_top_aux p D (laverRank p D) (isLaverRank_laverRank p D) hdens t' ht' hst')
    t ht hst

/-! ### The pruned condition -/

/-- The nodes `v` of `p` such that every initial segment of `v` extending the stem satisfies the
pruning condition: a node of positive rank whose predecessors all have positive rank has children of
strictly smaller rank, and below the first node of rank `0` the nodes lie in the witness chosen there. -/
private def GoodList (p : LaverCondition) (rk : List ℕ → WithTop Ordinal.{0})
    (W : List ℕ → LaverCondition) (v : List ℕ) : Prop :=
  ∀ i < v.length, InitSeg p.stem (v.take i) →
    (rk (v.take i) = 0 → (∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0) →
        v ∈ (W (v.take i)).tree) ∧
      (rk (v.take i) ≠ 0 → (∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0) →
        rk (v.take (i + 1)) < rk (v.take i))

private def pbarSet (p : LaverCondition) (rk : List ℕ → WithTop Ordinal.{0})
    (W : List ℕ → LaverCondition) : Set (List ℕ) :=
  {u | u ∈ p ∧ GoodList p rk W u}

private lemma mem_pbarSet_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} {u : List ℕ} :
    u ∈ pbarSet p rk W ↔ u ∈ p ∧ GoodList p rk W u :=
  Iff.rfl

private lemma goodList_take_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} {v : List ℕ} (hG : GoodList p rk W v) (m : ℕ) :
    GoodList p rk W (v.take m) := by
  unfold GoodList at hG ⊢
  intro i hi hs
  have him : i < m := by
    rw [List.length_take] at hi
    omega
  have hiv : i < v.length := by
    rw [List.length_take] at hi
    omega
  have hs' : InitSeg p.stem (v.take i) := by
    rw [take_take_aux v him.le] at hs
    exact hs
  obtain ⟨h1, h2⟩ := hG i hiv hs'
  have hprem_of : ∀ j < i, InitSeg p.stem ((v.take m).take j) → rk ((v.take m).take j) ≠ 0 →
      True := fun _ _ _ _ => trivial
  refine ⟨fun h0 hprem => ?_, fun hne hprem => ?_⟩
  · have h0' : rk (v.take i) = 0 := by
      rw [take_take_aux v him.le] at h0
      exact h0
    have hprem' : ∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 := by
      intro j hj hsj
      have := hprem j hj
      rw [take_take_aux v (show j ≤ m by omega)] at this
      exact this hsj
    have hm := h1 h0' hprem'
    have hmt : v.take m ∈ (W (v.take i)).tree :=
      (W (v.take i)).isTree.2 v hm (v.take m) (initSeg_take_aux v m)
    rw [take_take_aux v him.le]
    exact hmt
  · have hne' : rk (v.take i) ≠ 0 := by
      rw [take_take_aux v him.le] at hne
      exact hne
    have hprem' : ∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 := by
      intro j hj hsj
      have := hprem j hj
      rw [take_take_aux v (show j ≤ m by omega)] at this
      exact this hsj
    rw [take_take_aux v him.le, take_take_aux v (show i + 1 ≤ m by omega)]
    exact h2 hne' hprem'

private lemma goodList_snoc_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} {v : List ℕ} (hG : GoodList p rk W v) (n : ℕ)
    (hzone : ∀ j < v.length, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0)
    (hpos : rk v ≠ 0) (hlt : rk (v ++ [n]) < rk v) :
    GoodList p rk W (v ++ [n]) := by
  unfold GoodList at hG ⊢
  intro i hi hs
  rcases Nat.lt_or_ge i v.length with hiv | hiv
  · have hA : (v ++ [n]).take i = v.take i := List.take_append_of_le_length hiv.le
    have hB : (v ++ [n]).take (i + 1) = v.take (i + 1) := List.take_append_of_le_length (by omega)
    have hs' : InitSeg p.stem (v.take i) := by
      rw [hA] at hs
      exact hs
    obtain ⟨h1, h2⟩ := hG i hiv hs'
    have hpv : ∀ j ≤ i, (v ++ [n]).take j = v.take j := fun j hj =>
      List.take_append_of_le_length (by omega)
    refine ⟨fun h0 _ => ?_, fun hne hprem => ?_⟩
    · exfalso
      rw [hA] at h0
      exact hzone i hiv hs' h0
    · have hprem' : ∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 := by
        intro j hj hsj
        have := hprem j hj
        rw [hpv j (by omega)] at this
        exact this hsj
      have hne' : rk (v.take i) ≠ 0 := by
        rw [hA] at hne
        exact hne
      rw [hB, hA]
      exact h2 hne' hprem'
  · have hi' : i = v.length := by
      simp only [List.length_append, List.length_singleton] at hi
      omega
    subst hi'
    have hA : (v ++ [n]).take v.length = v := by
      rw [List.take_append_of_le_length le_rfl, List.take_length]
    have hB : (v ++ [n]).take (v.length + 1) = v ++ [n] :=
      List.take_of_length_le (by simp)
    refine ⟨fun h0 _ => ?_, fun _ _ => ?_⟩
    · rw [hA] at h0
      exact absurd h0 hpos
    · rw [hB, hA]
      exact hlt

private lemma goodList_of_zero_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} {w : List ℕ} (hGw : GoodList p rk W w)
    (hsw : InitSeg p.stem w) (hz : rk w = 0)
    (hfirst : ∀ j < w.length, InitSeg p.stem (w.take j) → rk (w.take j) ≠ 0)
    {u : List ℕ} (hu : u ∈ (W w).tree) (hwu : InitSeg w u) : GoodList p rk W u := by
  unfold GoodList at hGw ⊢
  intro i hi hs
  have hwu' : u.take w.length = w := hwu.2
  rcases lt_trichotomy i w.length with hiw | hiw | hiw
  · have hA : u.take i = w.take i := (take_eq_aux hwu hiw.le).symm
    have hB : u.take (i + 1) = w.take (i + 1) := (take_eq_aux hwu (by omega)).symm
    have hs' : InitSeg p.stem (w.take i) := by
      rw [hA] at hs
      exact hs
    obtain ⟨h1, h2⟩ := hGw i hiw hs'
    have hpw : ∀ j ≤ i, u.take j = w.take j := fun j hj => (take_eq_aux hwu (by omega)).symm
    refine ⟨fun h0 _ => ?_, fun hne hprem => ?_⟩
    · exfalso
      rw [hA] at h0
      exact hfirst i hiw hs' h0
    · have hprem' : ∀ j < i, InitSeg p.stem (w.take j) → rk (w.take j) ≠ 0 := by
        intro j hj hsj
        have := hprem j hj
        rw [hpw j (by omega)] at this
        exact this hsj
      have hne' : rk (u.take i) ≠ 0 := hne
      rw [hA] at hne'
      rw [hB, hA]
      exact h2 hne' hprem'
  · subst hiw
    refine ⟨fun h0 _ => ?_, fun hne _ => ?_⟩
    · rw [hwu']
      exact hu
    · rw [hwu'] at hne
      exact absurd hz hne
  · have hnz : InitSeg p.stem (u.take w.length) := by
      rw [hwu']
      exact hsw
    refine ⟨fun _ hprem => ?_, fun _ hprem => ?_⟩
    · have h := hprem w.length hiw hnz
      rw [hwu'] at h
      exact absurd hz h
    · have h := hprem w.length hiw hnz
      rw [hwu'] at h
      exact absurd hz h

/-- The stem is in the pruned tree and the pruned tree is closed under initial segments. -/
private lemma pbar_stem_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} (u : List ℕ) (hu : u ∈ pbarSet p rk W) (w : List ℕ)
    (hwu : InitSeg w u) : w ∈ pbarSet p rk W := by
  obtain ⟨hup, hG⟩ := mem_pbarSet_aux.mp hu
  refine mem_pbarSet_aux.mpr ⟨p.isTree.2 u hup w hwu, ?_⟩
  have h := goodList_take_aux hG w.length
  rw [hwu.2] at h
  exact h

/-- In the pruned set, a node above the stem has infinitely many children. -/
private lemma pbar_next_infinite_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition}
    (hdn : ∀ t ∈ p, ∀ α : Ordinal.{0}, rk t ≤ (α : WithTop Ordinal.{0}) →
      rk t = 0 ∨ {n | n ∈ p.next t ∧ rk (t ++ [n]) < (α : WithTop Ordinal.{0})}.Infinite)
    (hnt : ∀ t ∈ p, InitSeg p.stem t → rk t ≠ ⊤)
    (hW : ∀ w, w ∈ p → InitSeg p.stem w → rk w = 0 → zeroLE (p.ptCond w) (W w))
    {v : List ℕ} (hvp : v ∈ p) (hsv : InitSeg p.stem v) (hG : GoodList p rk W v) :
    (nextSet (pbarSet p rk W) v).Infinite := by
  classical
  by_cases hX : ∃ i, i ≤ v.length ∧ InitSeg p.stem (v.take i) ∧ rk (v.take i) = 0
  · have hkey : ∃ i, i ≤ v.length ∧ InitSeg p.stem (v.take i) ∧ rk (v.take i) = 0 ∧
        ∀ j < i, ¬ (j ≤ v.length ∧ InitSeg p.stem (v.take j) ∧ rk (v.take j) = 0) :=
      ⟨Nat.find hX, (Nat.find_spec hX).1, (Nat.find_spec hX).2.1, (Nat.find_spec hX).2.2,
        fun j hj => Nat.find_min hX hj⟩
    obtain ⟨i, hile, hsi, hzi, hmin⟩ := hkey
    have hfirst_v : ∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 :=
      fun j hj hsj hzj => hmin j hj ⟨by omega, hsj, hzj⟩
    have hwp : v.take i ∈ p := p.isTree.2 v hvp (v.take i) (initSeg_take_aux v i)
    have hwG : GoodList p rk W (v.take i) := goodList_take_aux hG i
    obtain ⟨hstemW, hsubW⟩ := zeroLE_facts_aux hwp hsi (hW (v.take i) hwp hsi hzi)
    have hvW : v ∈ (W (v.take i)).tree := by
      rcases Nat.lt_or_ge i v.length with hlt | hge
      · exact (hG i hlt hsi).1 hzi hfirst_v
      · have htk : v.take i = v := by
          rw [show i = v.length by omega, List.take_length]
        rw [htk]
        have h1 := (W v).isStem.1
        rw [htk] at hstemW
        rw [hstemW] at h1
        exact h1
    have hinf := (W (v.take i)).isStem.2.2 v hvW (by rw [hstemW]; exact initSeg_take_aux v i)
    have hfirst_w : ∀ j < (v.take i).length, InitSeg p.stem ((v.take i).take j) →
        rk ((v.take i).take j) ≠ 0 := by
      intro j hj hsj
      rw [List.length_take] at hj
      rw [take_take_aux v (show j ≤ i by omega)] at hsj ⊢
      exact hfirst_v j (by omega) hsj
    refine Set.Infinite.mono ?_ hinf
    intro n hn
    have hn' : v ++ [n] ∈ (W (v.take i)).tree := hn
    have hpn : v ++ [n] ∈ p := (hsubW _ hn').1
    have hwu : InitSeg (v.take i) (v ++ [n]) :=
      (initSeg_iff_isPrefix _ _).mpr ((List.take_prefix i v).trans (List.prefix_append v [n]))
    exact mem_pbarSet_aux.mpr ⟨hpn, goodList_of_zero_aux hwG hsi hzi hfirst_w hn' hwu⟩
  · push Not at hX
    have hzone : ∀ j < v.length, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 :=
      fun j hj hsj => hX j hj.le hsj
    have hpos : rk v ≠ 0 := by
      have := hX v.length le_rfl (by rw [List.take_length]; exact hsv)
      rwa [List.take_length] at this
    obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp (hnt v hvp hsv)
    rcases hdn v hvp a ha.symm.le with h0 | hinf
    · exact absurd h0 hpos
    · refine Set.Infinite.mono ?_ hinf
      intro n hn
      obtain ⟨hnp, hlt⟩ := hn
      have hlt' : rk (v ++ [n]) < rk v := by
        rw [← ha]
        exact hlt
      exact mem_pbarSet_aux.mpr ⟨hnp, goodList_snoc_aux hG n hzone hpos hlt'⟩

private lemma pbarSet_isIncTree_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} : IsIncTree (pbarSet p rk W) :=
  ⟨fun _ hu => p.isTree.1 (mem_pbarSet_aux.mp hu).1, fun u hu w hwu => pbar_stem_aux u hu w hwu⟩

private lemma claim2_aux (p : LaverCondition) (D : Set LaverCondition)
    (rk : List ℕ → WithTop Ordinal.{0}) (hrk : IsLaverRank p D rk)
    (hnt : ∀ t ∈ p, InitSeg p.stem t → rk t ≠ ⊤) :
    ∃ pbar : LaverCondition, zeroLE p pbar ∧
      ∀ η : ℕ → ℕ, IsBranchThrough pbar η →
        ∃ k : ℕ, ∃ q ∈ D, zeroLE (pbar.ptCond (restrictSeq η k)) q := by
  classical
  have hz := hrk.1
  have hdn := hrk.2.2
  have hWex : ∀ w : List ℕ, ∃ q : LaverCondition, w ∈ p → InitSeg p.stem w → rk w = 0 →
      q ∈ D ∧ zeroLE (p.ptCond w) q := by
    intro w
    by_cases h : w ∈ p ∧ InitSeg p.stem w ∧ rk w = 0
    · obtain ⟨q, hq, hzq⟩ := (hz w h.1).mp h.2.2
      exact ⟨q, fun _ _ _ => ⟨hq, hzq⟩⟩
    · exact ⟨p, fun h1 h2 h3 => absurd ⟨h1, h2, h3⟩ h⟩
  choose W hW using hWex
  have hStem : IsLaverStem (pbarSet p rk W) p.stem := by
    refine ⟨mem_pbarSet_aux.mpr ⟨p.isStem.1, ?_⟩, fun u hu => p.isStem.2.1 u (mem_pbarSet_aux.mp hu).1,
      fun u hu hsu => ?_⟩
    · unfold GoodList
      intro i hi hs
      exfalso
      have h := hs.1
      rw [List.length_take] at h
      omega
    · exact pbar_next_infinite_aux hdn hnt (fun w h1 h2 h3 => (hW w h1 h2 h3).2)
        (mem_pbarSet_aux.mp hu).1 hsu (mem_pbarSet_aux.mp hu).2
  refine ⟨⟨p.stem, pbarSet p rk W, pbarSet_isIncTree_aux, hStem⟩, ?_, ?_⟩
  · unfold zeroLE
    refine ⟨(LaverCondition.le_iff _ _).mpr ⟨initSeg_refl _, fun u hu => (mem_pbarSet_aux.mp hu).1⟩, rfl⟩
  · intro η hη
    have hRp : ∀ k, restrictSeq η k ∈ p := fun k => (mem_pbarSet_aux.mp (hη k)).1
    have hRG : ∀ k, GoodList p rk W (restrictSeq η k) := fun k => (mem_pbarSet_aux.mp (hη k)).2
    have hcomp : ∀ k, InitSeg (restrictSeq η k) p.stem ∨ InitSeg p.stem (restrictSeq η k) :=
      fun k => p.isStem.2.1 _ (hRp k)
    have hex : ∃ k, InitSeg p.stem (restrictSeq η k) ∧ rk (restrictSeq η k) = 0 := by
      by_contra hcon
      push Not at hcon
      have hdec : ∀ j, rk (restrictSeq η (p.stem.length + j + 1)) <
          rk (restrictSeq η (p.stem.length + j)) := by
        intro j
        generalize hk : p.stem.length + j = k
        have hsk : InitSeg p.stem (restrictSeq η k) :=
          initSeg_of_len_aux (hcomp k) (by rw [restrictSeq_length_aux]; omega)
        have hA : (restrictSeq η (k + 1)).take k = restrictSeq η k :=
          restrictSeq_take_aux η (by omega)
        have hB : (restrictSeq η (k + 1)).take (k + 1) = restrictSeq η (k + 1) :=
          List.take_of_length_le (by rw [restrictSeq_length_aux])
        have hG := hRG (k + 1) k (by rw [restrictSeq_length_aux]; omega) (by rw [hA]; exact hsk)
        have hpr : ∀ j' < k, InitSeg p.stem ((restrictSeq η (k + 1)).take j') →
            rk ((restrictSeq η (k + 1)).take j') ≠ 0 := by
          intro j' hj' hsj'
          rw [restrictSeq_take_aux η (by omega : j' ≤ k + 1)] at hsj' ⊢
          exact hcon j' hsj'
        have h2 := hG.2 (by rw [hA]; exact hcon k hsk) hpr
        rw [hB, hA] at h2
        exact h2
      have hdec' : StrictAnti (fun j => rk (restrictSeq η (p.stem.length + j))) :=
        strictAnti_nat_of_succ_lt hdec
      exact not_strictAnti_of_wellFoundedLT _ hdec'
    obtain ⟨k0, hk0⟩ : ∃ k0, k0 = Nat.find hex := ⟨_, rfl⟩
    have hsk0 : InitSeg p.stem (restrictSeq η k0) := hk0 ▸ (Nat.find_spec hex).1
    have hzk0 : rk (restrictSeq η k0) = 0 := hk0 ▸ (Nat.find_spec hex).2
    have hmin : ∀ j < k0, ¬ (InitSeg p.stem (restrictSeq η j) ∧ rk (restrictSeq η j) = 0) := by
      intro j hj
      rw [hk0] at hj
      exact Nat.find_min hex hj
    have hfirst : ∀ j < (restrictSeq η k0).length, InitSeg p.stem ((restrictSeq η k0).take j) →
        rk ((restrictSeq η k0).take j) ≠ 0 := by
      intro j hj hsj hzj
      rw [restrictSeq_length_aux] at hj
      rw [restrictSeq_take_aux η (by omega : j ≤ k0)] at hsj hzj
      exact hmin j hj ⟨hsj, hzj⟩
    obtain ⟨hWD, hzW⟩ := hW (restrictSeq η k0) (hRp k0) hsk0 hzk0
    refine ⟨k0, W (restrictSeq η k0), hWD, ?_⟩
    obtain ⟨hcs, hct⟩ := LaverCondition.ptCond_of_initSeg (hη k0) hsk0
    obtain ⟨hstemW, hsubW⟩ := zeroLE_facts_aux (hRp k0) hsk0 hzW
    unfold zeroLE
    refine ⟨(LaverCondition.le_iff _ _).mpr ⟨?_, ?_⟩, ?_⟩
    · rw [hcs, hstemW]
      exact initSeg_refl _
    · rw [hct]
      intro v hv
      obtain ⟨hvp, hcv⟩ := hsubW v hv
      refine ⟨mem_pbarSet_aux.mpr ⟨hvp, ?_⟩, hcv⟩
      rcases hcv with h' | h'
      · have hv_eq : v = (restrictSeq η k0).take v.length := h'.2.symm
        have hgt := goodList_take_aux (hRG k0) v.length
        rw [← hv_eq] at hgt
        exact hgt
      · exact goodList_of_zero_aux (hRG k0) hsk0 hzk0 hfirst hv h'
    · rw [hcs, hstemW]

/-- Halbeisen 27.3, second claim. Let `D` be open dense and let `p` be a Laver condition. Then there is a
condition `p̄` with `p ≤⁰ p̄` such that for every branch `η` through `p̄` there are some `k` and some
`q ∈ D` with `p̄_{η|k} ≤⁰ q`. -/
theorem exists_zeroLE_branch_ptCond_le_mem (p : LaverCondition) (D : Set LaverCondition)
    (hD : IsOpenDense D) :
    ∃ pbar : LaverCondition, zeroLE p pbar ∧
      ∀ η : ℕ → ℕ, IsBranchThrough pbar η →
        ∃ k : ℕ, ∃ q ∈ D, zeroLE (pbar.ptCond (restrictSeq η k)) q := by
  have hdens : ∀ r : LaverCondition, ∃ q ∈ D, r ≤ q := fun r => hD.2 r
  exact claim2_aux p D (laverRank p D) (isLaverRank_laverRank p D)
    (fun t ht hst => rank_not_top_aux p D (laverRank p D) (isLaverRank_laverRank p D) hdens t ht hst)

end Halbeisen
