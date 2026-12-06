/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27
import Halbeisen.Ch27.I27_3

/-!
# Halbeisen 27.4: fronts inside countably many open dense sets

Given countably many open dense sets `D n` of Laver conditions and a condition `p₀`, there is a condition `q`
with `p₀ ≤⁰ q` (the order `zeroLE`, which keeps the stem) such that for every `n` the nodes `t` of `q` whose
condition `q_t` (the glossary's `LaverCondition.ptCond`) lies in `D n` contain a front of `q` (`IsFront`).
The Lean statement uses the glossary's `LaverCondition`, its order, `IsOpenDense` and `IsFront`; the
book's sets `D n ⊆ L` are indexed by `ℕ`, and the claim is stated with the book's quantifiers.

The proof follows the book's induction on `ω`, organised as a fusion argument. A single step takes a
condition `p` with stem `s`, a level `L ≥ |s|` and one open dense set `D`. Above each node `t` of `p` of
length `L`, Fact 27.3 gives a condition whose branches all reach a node with a witness in `D`; gluing these
conditions together, and then gluing the witnesses in at the first such node of each branch, gives a
condition `q` with `p ≤⁰ q` which keeps every node of `p` of length at most `L`, and along each of whose
branches some `q_t` lies in `D`. Doing this for `D n` at level `|s| + n` gives a sequence whose
intersection is again a condition, because the nodes of each length are eventually fixed. Since `D n` is
open, the property obtained at step `n` passes to the intersection, and the first nodes along the
branches with `q_t ∈ D n` form the required front.

This item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-! ### Initial segments and restrictions of branches -/

/-- Helper for 27.4: an initial segment at least as long as the list is the list itself. -/
private lemma initSeg_eq_of_len' {a b : List ℕ} (h : InitSeg a b) (hl : b.length ≤ a.length) :
    a = b :=
  ((initSeg_iff_isPrefix a b).mp h).eq_of_length_le hl

/-- Helper for 27.4: two initial segments of one list are comparable. -/
private lemma initSeg_comparable' {a b c : List ℕ} (ha : InitSeg a c) (hb : InitSeg b c) :
    InitSeg a b ∨ InitSeg b a := by
  rw [initSeg_iff_isPrefix] at ha hb
  rw [initSeg_iff_isPrefix, initSeg_iff_isPrefix]
  exact List.prefix_or_prefix_of_prefix ha hb

/-- Helper for 27.4: of two comparable lists, the shorter one is an initial segment of the longer. -/
private lemma initSeg_of_comp_len' {a b : List ℕ} (h : InitSeg b a ∨ InitSeg a b)
    (hl : a.length ≤ b.length) : InitSeg a b := by
  rcases h with h | h
  · rw [initSeg_eq_of_len' h hl]
    exact initSeg_refl a
  · exact h

/-- Helper for 27.4: a proper initial segment is strictly shorter. -/
private lemma initSeg_len_lt' {a b : List ℕ} (h : InitSeg a b) (hne : a ≠ b) :
    a.length < b.length :=
  lt_of_le_of_ne h.1 fun hl => hne (initSeg_eq_of_len' h hl.ge)

/-- Helper for 27.4: an initial segment of `t⌢n` is an initial segment of `t` or is `t⌢n`. -/
private lemma initSeg_snoc' {u t : List ℕ} {n : ℕ} (h : InitSeg u (t ++ [n])) :
    u = t ++ [n] ∨ InitSeg u t := by
  rw [initSeg_iff_isPrefix] at h
  rw [initSeg_iff_isPrefix]
  exact List.prefix_concat_iff.mp h

/-- Helper for 27.4: `t` is an initial segment of `t⌢n`. -/
private lemma initSeg_snoc_self' (t : List ℕ) (n : ℕ) : InitSeg t (t ++ [n]) := by
  rw [initSeg_iff_isPrefix]
  exact List.prefix_append t [n]

/-- Helper for 27.4: `η|k` has length `k`. -/
private lemma restrictSeq_length' (η : ℕ → ℕ) (k : ℕ) : (restrictSeq η k).length = k := by
  simp [restrictSeq]

/-- Helper for 27.4: the first `j` entries of `η|k` form `η|j` when `j ≤ k`. -/
private lemma restrictSeq_take' (η : ℕ → ℕ) {j k : ℕ} (h : j ≤ k) :
    (restrictSeq η k).take j = restrictSeq η j := by
  simp [restrictSeq, ← List.map_take, List.take_range, min_eq_left h]

/-- Helper for 27.4: `η|j` is an initial segment of `η|k` when `j ≤ k`. -/
private lemma restrictSeq_initSeg' (η : ℕ → ℕ) {j k : ℕ} (h : j ≤ k) :
    InitSeg (restrictSeq η j) (restrictSeq η k) :=
  ⟨by rw [restrictSeq_length', restrictSeq_length']; exact h, by
    rw [restrictSeq_length', restrictSeq_take' η h]⟩

/-- Helper for 27.4: the tree of `p_t` is contained in the tree of `p`. -/
private lemma ptCond_tree_sub' (p : LaverCondition) (t : List ℕ) : (p.ptCond t).tree ⊆ p.tree := by
  unfold LaverCondition.ptCond
  split_ifs
  · exact fun v hv => hv.1
  · exact subset_refl _

/-- Helper for 27.4: a node of `p` at least as long as the stem extends the stem. -/
private lemma stem_initSeg_of_len' (p : LaverCondition) {u : List ℕ} (hu : u ∈ p.tree)
    (hl : p.stem.length ≤ u.length) : InitSeg p.stem u :=
  initSeg_of_comp_len' (p.isStem.2.1 u hu) hl

/-- Helper for 27.4: the stem belongs to the tree. -/
private lemma stem_mem' (p : LaverCondition) {u : List ℕ} (h : p.stem = u) : u ∈ p.tree := by
  rw [← h]
  exact p.isStem.1

/-- Helper for 27.4: `≤⁰` is transitive. -/
private lemma zeroLE_trans' {a b c : LaverCondition} (h₁ : zeroLE a b) (h₂ : zeroLE b c) :
    zeroLE a c :=
  ⟨le_trans h₁.1 h₂.1, h₁.2.trans h₂.2⟩

/-! ### Gluing conditions above an antichain of nodes -/

/-- Helper for 27.4: the nodes of `p` which, whenever they pass through some `u ∈ K`, lie in `r u`. -/
private def amalgTree (p : LaverCondition) (K : Set (List ℕ)) (r : List ℕ → LaverCondition) :
    Set (List ℕ) :=
  {v | v ∈ p.tree ∧ ∀ u ∈ K, InitSeg u v → v ∈ (r u).tree}

/-- Helper for 27.4: given an antichain `K` of nodes of `p` above its stem and, for each `u ∈ K`, a
condition `r u` with stem `u` inside `p`, the condition obtained from `p` by replacing the part above each
`u ∈ K` with `r u`. -/
private def amalg (p : LaverCondition) (K : Set (List ℕ)) (r : List ℕ → LaverCondition)
    (hext : ∀ u ∈ K, InitSeg p.stem u) (hanti : ∀ u ∈ K, ∀ u' ∈ K, InitSeg u u' → u = u')
    (hstem : ∀ u ∈ K, (r u).stem = u) (htree : ∀ u ∈ K, (r u).tree ⊆ p.tree) : LaverCondition where
  stem := p.stem
  tree := amalgTree p K r
  isTree := ⟨fun v hv => p.isTree.1 hv.1, fun v hv w hw =>
    ⟨p.isTree.2 v hv.1 w hw, fun u hu huw => (r u).isTree.2 v (hv.2 u hu (initSeg_trans huw hw)) w hw⟩⟩
  isStem := by
    refine ⟨⟨p.isStem.1, fun u hu hus => ?_⟩, fun t ht => p.isStem.2.1 t ht.1, fun t ht hst => ?_⟩
    · have he : u = p.stem := initSeg_eq_of_len' hus (hext u hu).1
      rw [← he]
      exact stem_mem' (r u) (hstem u hu)
    · by_cases h : ∃ u ∈ K, InitSeg u t
      · obtain ⟨u, hu, hut⟩ := h
        have htu : t ∈ (r u).tree := ht.2 u hu hut
        have hinf := (r u).isStem.2.2 t htu (by rw [hstem u hu]; exact hut)
        refine hinf.mono fun n hn => ⟨htree u hu hn, fun u' hu' hu'n => ?_⟩
        have hun : InitSeg u (t ++ [n]) := initSeg_trans hut (initSeg_snoc_self' t n)
        rcases initSeg_comparable' hun hu'n with h' | h'
        · rw [← hanti u hu u' hu' h']
          exact hn
        · rw [hanti u' hu' u hu h']
          exact hn
      · push Not at h
        refine (p.isStem.2.2 t ht.1 hst).mono fun n hn => ⟨hn, fun u hu hun => ?_⟩
        rcases initSeg_snoc' hun with h' | h'
        · exact stem_mem' (r u) ((hstem u hu).trans h')
        · exact absurd h' (h u hu)

section amalg

variable {p : LaverCondition} {K : Set (List ℕ)} {r : List ℕ → LaverCondition}
  {hext : ∀ u ∈ K, InitSeg p.stem u} {hanti : ∀ u ∈ K, ∀ u' ∈ K, InitSeg u u' → u = u'}
  {hstem : ∀ u ∈ K, (r u).stem = u} {htree : ∀ u ∈ K, (r u).tree ⊆ p.tree}

/-- Helper for 27.4: the glued condition has the stem of `p` and a smaller tree. -/
private lemma zeroLE_amalg : zeroLE p (amalg p K r hext hanti hstem htree) :=
  ⟨⟨initSeg_refl _, fun _ hv => hv.1⟩, rfl⟩

/-- Helper for 27.4: a node of `p` passing through no member of `K` other than itself is kept. -/
private lemma mem_amalg_of {v : List ℕ} (hv : v ∈ p.tree) (h : ∀ u ∈ K, InitSeg u v → u = v) :
    v ∈ (amalg p K r hext hanti hstem htree).tree :=
  ⟨hv, fun u hu huv => by
    rw [← h u hu huv]
    exact stem_mem' (r u) (hstem u hu)⟩

/-- Helper for 27.4: each glued-in condition lies inside the glued condition. -/
private lemma tree_sub_amalg {u : List ℕ} (hu : u ∈ K) :
    (r u).tree ⊆ (amalg p K r hext hanti hstem htree).tree := by
  intro v hv
  refine ⟨htree u hu hv, fun u' hu' hu'v => ?_⟩
  rcases (r u).isStem.2.1 v hv with h | h
  · rw [hstem u hu] at h
    rw [hanti u' hu' u hu (initSeg_trans hu'v h)]
    exact hv
  · rw [hstem u hu] at h
    rcases initSeg_comparable' h hu'v with h' | h'
    · rw [← hanti u hu u' hu' h']
      exact hv
    · rw [hanti u' hu' u hu h']
      exact hv

/-- Helper for 27.4: if `r u ∈ D` for an open set `D`, then the glued condition's `q_u` is in `D`. -/
private lemma ptCond_amalg_mem {D : Set LaverCondition} (hD : IsUpperSet D) {u : List ℕ} (hu : u ∈ K)
    (hr : r u ∈ D) : (amalg p K r hext hanti hstem htree).ptCond u ∈ D := by
  have huq : u ∈ (amalg p K r hext hanti hstem htree).tree :=
    tree_sub_amalg hu (stem_mem' (r u) (hstem u hu))
  obtain ⟨h1, h2⟩ := LaverCondition.ptCond_of_initSeg huq (hext u hu)
  refine hD ⟨by rw [h1, hstem u hu]; exact initSeg_refl _, ?_⟩ hr
  rw [h2]
  rintro v ⟨hv, hc⟩
  rcases hc with h | h
  · exact (r u).isTree.2 u (stem_mem' (r u) (hstem u hu)) v h
  · exact hv.2 u hu h

end amalg

/-! ### One step of the fusion -/

/-- Helper for 27.4: the property, for a set `D`, that every branch through `q` has an initial segment
`t` with `q_t ∈ D`. -/
private def BranchesMeet (q : LaverCondition) (D : Set LaverCondition) : Prop :=
  ∀ η : ℕ → ℕ, IsBranchThrough q η → ∃ k, q.ptCond (restrictSeq η k) ∈ D

/-- Helper for 27.4: for an open set `D`, the property `BranchesMeet` passes to `≤⁰`-stronger
conditions. -/
private lemma branchesMeet_mono {a b : LaverCondition} {D : Set LaverCondition} (hD : IsUpperSet D)
    (hab : zeroLE a b) (ha : BranchesMeet a D) : BranchesMeet b D := by
  intro η hη
  obtain ⟨k, hk⟩ := ha η fun k => hab.1.2 (hη k)
  refine ⟨k, hD ?_ hk⟩
  by_cases hs : InitSeg b.stem (restrictSeq η k)
  · have hsa : InitSeg a.stem (restrictSeq η k) := by rw [hab.2]; exact hs
    obtain ⟨hb1, hb2⟩ := LaverCondition.ptCond_of_initSeg (hη k) hs
    obtain ⟨ha1, ha2⟩ := LaverCondition.ptCond_of_initSeg (hab.1.2 (hη k)) hsa
    refine ⟨by rw [ha1, hb1]; exact initSeg_refl _, ?_⟩
    rw [ha2, hb2]
    rintro v ⟨hv, hc⟩
    exact ⟨hab.1.2 hv, hc⟩
  · have hsa : ¬ InitSeg a.stem (restrictSeq η k) := by rw [hab.2]; exact hs
    rw [LaverCondition.ptCond_of_not (fun h => hs h.2), LaverCondition.ptCond_of_not (fun h => hsa h.2)]
    exact hab.1

/-- Helper for 27.4: one step of the fusion. For an open dense `D` and a level `n`, there is `q` with
`p ≤⁰ q` which keeps every node of `p` of length at most `|stem p| + n`, and every branch through which
has an initial segment `t` with `q_t ∈ D`. -/
private lemma fusion_step (p : LaverCondition) (D : Set LaverCondition) (hD : IsOpenDense D) (n : ℕ) :
    ∃ q : LaverCondition, zeroLE p q ∧
      (∀ v ∈ p.tree, v.length ≤ p.stem.length + n → v ∈ q.tree) ∧ BranchesMeet q D := by
  classical
  set L := p.stem.length + n with hLdef
  have hL : p.stem.length ≤ L := Nat.le_add_right _ _
  -- First gluing: above each node of length `L`, a condition from Fact 27.3.
  let T : Set (List ℕ) := {t | t ∈ p.tree ∧ t.length = L}
  let r1 : List ℕ → LaverCondition := fun t =>
    Classical.choose (exists_zeroLE_branch_ptCond_le_mem (p.ptCond t) D hD)
  have hr1 : ∀ t, zeroLE (p.ptCond t) (r1 t) ∧ ∀ η : ℕ → ℕ, IsBranchThrough (r1 t) η →
      ∃ k : ℕ, ∃ q ∈ D, zeroLE ((r1 t).ptCond (restrictSeq η k)) q := fun t =>
    Classical.choose_spec (exists_zeroLE_branch_ptCond_le_mem (p.ptCond t) D hD)
  have hText : ∀ t ∈ T, InitSeg p.stem t := fun t ht =>
    stem_initSeg_of_len' p ht.1 (by rw [ht.2]; exact hL)
  have hTanti : ∀ u ∈ T, ∀ u' ∈ T, InitSeg u u' → u = u' := fun u hu u' hu' h =>
    initSeg_eq_of_len' h (by rw [hu.2, hu'.2])
  have hr1stem : ∀ t ∈ T, (r1 t).stem = t := by
    intro t ht
    rw [← (hr1 t).1.2]
    exact (LaverCondition.ptCond_of_initSeg ht.1 (hText t ht)).1
  have hr1tree : ∀ t ∈ T, (r1 t).tree ⊆ p.tree := fun t _ =>
    (hr1 t).1.1.2.trans (ptCond_tree_sub' p t)
  let p1 := amalg p T r1 hText hTanti hr1stem hr1tree
  have hp1stem : p1.stem = p.stem := rfl
  -- Second gluing: at the first node of length at least `L` with a witness in `D`.
  let Good : List ℕ → Prop := fun u => ∃ r ∈ D, zeroLE (p1.ptCond u) r
  let K : Set (List ℕ) := {u | u ∈ p1.tree ∧ L ≤ u.length ∧ Good u ∧
    ∀ j, L ≤ j → j < u.length → ¬ Good (u.take j)}
  let r2 : List ℕ → LaverCondition := fun u => if h : Good u then Classical.choose h else p1
  have hr2 : ∀ u, Good u → r2 u ∈ D ∧ zeroLE (p1.ptCond u) (r2 u) := by
    intro u h
    simp only [r2, h, ↓reduceDIte]
    exact Classical.choose_spec h
  have hKext : ∀ u ∈ K, InitSeg p1.stem u := fun u hu =>
    stem_initSeg_of_len' p1 hu.1 (by rw [hp1stem]; exact hL.trans hu.2.1)
  have hKanti : ∀ u ∈ K, ∀ u' ∈ K, InitSeg u u' → u = u' := by
    intro u hu u' hu' h
    by_contra hne
    apply hu'.2.2.2 u.length hu.2.1 (initSeg_len_lt' h hne)
    rw [h.2]
    exact hu.2.2.1
  have hr2stem : ∀ u ∈ K, (r2 u).stem = u := by
    intro u hu
    rw [← (hr2 u hu.2.2.1).2.2]
    exact (LaverCondition.ptCond_of_initSeg hu.1 (hKext u hu)).1
  have hr2tree : ∀ u ∈ K, (r2 u).tree ⊆ p1.tree := fun u hu =>
    (hr2 u hu.2.2.1).2.1.2.trans (ptCond_tree_sub' p1 u)
  refine ⟨amalg p1 K r2 hKext hKanti hr2stem hr2tree, zeroLE_trans' zeroLE_amalg zeroLE_amalg,
    fun v hv hvL => ?_, fun η hη => ?_⟩
  · refine mem_amalg_of (mem_amalg_of hv fun u hu huv => ?_) fun u hu huv => ?_
    · exact initSeg_eq_of_len' huv (by rw [hu.2]; exact hvL)
    · exact initSeg_eq_of_len' huv (hvL.trans hu.2.1)
  · have hη1 : IsBranchThrough p1 η := fun k => (hη k).1
    have ht : restrictSeq η L ∈ T := ⟨(hη1 L).1, restrictSeq_length' η L⟩
    have hηr : IsBranchThrough (r1 (restrictSeq η L)) η := by
      intro k
      rcases le_total k L with hk | hk
      · exact (r1 _).isTree.2 _ (stem_mem' _ (hr1stem _ ht)) _ (restrictSeq_initSeg' η hk)
      · exact (hη1 k).2 _ ht (restrictSeq_initSeg' η hk)
    obtain ⟨k, r, hrD, hr⟩ := (hr1 _).2 η hηr
    have hw : r.stem = restrictSeq η (max k L) ∧ r.tree ⊆ (r1 (restrictSeq η L)).tree := by
      refine ⟨?_, hr.1.2.trans (ptCond_tree_sub' _ _)⟩
      rw [← hr.2]
      by_cases hkL : L ≤ k
      · rw [max_eq_left hkL]
        exact (LaverCondition.ptCond_of_initSeg (hηr k)
          (by rw [hr1stem _ ht]; exact restrictSeq_initSeg' η hkL)).1
      · rw [max_eq_right (le_of_not_ge hkL), LaverCondition.ptCond_of_not]
        · exact hr1stem _ ht
        · rintro ⟨-, h⟩
          rw [hr1stem _ ht] at h
          have := h.1
          rw [restrictSeq_length', restrictSeq_length'] at this
          exact hkL this
    have hgood : Good (restrictSeq η (max k L)) := by
      refine ⟨r, hrD, ?_⟩
      have hwl : p1.stem.length ≤ (restrictSeq η (max k L)).length := by
        rw [restrictSeq_length', hp1stem]
        exact hL.trans (le_max_right _ _)
      obtain ⟨hs1, ht1⟩ :=
        LaverCondition.ptCond_of_initSeg (hη1 _) (stem_initSeg_of_len' p1 (hη1 _) hwl)
      refine ⟨⟨by rw [hs1, hw.1]; exact initSeg_refl _, ?_⟩, by rw [hs1, hw.1]⟩
      rw [ht1]
      intro v hv
      refine ⟨tree_sub_amalg ht (hw.2 hv), ?_⟩
      rw [← hw.1]
      exact r.isStem.2.1 v hv
    have hex : ∃ j, L ≤ j ∧ Good (restrictSeq η j) := ⟨max k L, le_max_right _ _, hgood⟩
    have hK : restrictSeq η (Nat.find hex) ∈ K := by
      refine ⟨hη1 _, by rw [restrictSeq_length']; exact (Nat.find_spec hex).1,
        (Nat.find_spec hex).2, fun j hLj hj hg => ?_⟩
      rw [restrictSeq_length'] at hj
      rw [restrictSeq_take' η hj.le] at hg
      exact Nat.find_min hex hj ⟨hLj, hg⟩
    exact ⟨Nat.find hex, ptCond_amalg_mem hD.1 hK (hr2 _ hK.2.2.1).1⟩

/-! ### The fusion sequence and its limit -/

/-- Helper for 27.4: the fusion sequence; step `n + 1` handles `D n` at level `|stem| + n`. -/
private noncomputable def fusionSeq (D : ℕ → Set LaverCondition) (hD : ∀ n, IsOpenDense (D n))
    (p₀ : LaverCondition) : ℕ → LaverCondition
  | 0 => p₀
  | n + 1 => Classical.choose (fusion_step (fusionSeq D hD p₀ n) (D n) (hD n) n)

section fusion

variable (D : ℕ → Set LaverCondition) (hD : ∀ n, IsOpenDense (D n)) (p₀ : LaverCondition)

/-- Helper for 27.4: the properties of one step of the fusion sequence. -/
private lemma fusionSeq_spec (n : ℕ) :
    zeroLE (fusionSeq D hD p₀ n) (fusionSeq D hD p₀ (n + 1)) ∧
      (∀ v ∈ (fusionSeq D hD p₀ n).tree, v.length ≤ (fusionSeq D hD p₀ n).stem.length + n →
        v ∈ (fusionSeq D hD p₀ (n + 1)).tree) ∧
      BranchesMeet (fusionSeq D hD p₀ (n + 1)) (D n) :=
  Classical.choose_spec (fusion_step (fusionSeq D hD p₀ n) (D n) (hD n) n)

/-- Helper for 27.4: every condition of the fusion sequence has the stem of `p₀`. -/
private lemma fusionSeq_stem (n : ℕ) : (fusionSeq D hD p₀ n).stem = p₀.stem := by
  induction n with
  | zero => rfl
  | succ n ih => exact ((fusionSeq_spec D hD p₀ n).1.2).symm.trans ih

/-- Helper for 27.4: the trees of the fusion sequence decrease. -/
private lemma fusionSeq_antitone {m i : ℕ} (h : m ≤ i) :
    (fusionSeq D hD p₀ i).tree ⊆ (fusionSeq D hD p₀ m).tree := by
  induction i, h using Nat.le_induction with
  | base => exact subset_refl _
  | succ i _ ih => exact ((fusionSeq_spec D hD p₀ i).1.1.2).trans ih

/-- Helper for 27.4: a node of length at most `|stem| + m` in step `m` stays in all later steps. -/
private lemma fusionSeq_agree {m : ℕ} {v : List ℕ} (hv : v ∈ (fusionSeq D hD p₀ m).tree)
    (hl : v.length ≤ p₀.stem.length + m) {i : ℕ} (h : m ≤ i) : v ∈ (fusionSeq D hD p₀ i).tree := by
  induction i, h using Nat.le_induction with
  | base => exact hv
  | succ i hmi ih =>
    exact (fusionSeq_spec D hD p₀ i).2.1 v ih (by rw [fusionSeq_stem]; omega)

/-- Helper for 27.4: the intersection of the fusion sequence, a condition with the stem of `p₀`. -/
private noncomputable def fusionLimit : LaverCondition where
  stem := p₀.stem
  tree := ⋂ n, (fusionSeq D hD p₀ n).tree
  isTree := ⟨fun v hv => p₀.isTree.1 (Set.mem_iInter.mp hv 0), fun v hv w hw =>
    Set.mem_iInter.mpr fun n => (fusionSeq D hD p₀ n).isTree.2 v (Set.mem_iInter.mp hv n) w hw⟩
  isStem := by
    refine ⟨Set.mem_iInter.mpr fun n => stem_mem' _ (fusionSeq_stem D hD p₀ n),
      fun t ht => p₀.isStem.2.1 t (Set.mem_iInter.mp ht 0), fun t ht hst => ?_⟩
    have htm : t ∈ (fusionSeq D hD p₀ (t.length + 1)).tree := Set.mem_iInter.mp ht _
    have hinf := (fusionSeq D hD p₀ (t.length + 1)).isStem.2.2 t htm
      (by rw [fusionSeq_stem]; exact hst)
    refine hinf.mono fun n hn => Set.mem_iInter.mpr fun i => ?_
    rcases le_total i (t.length + 1) with hi | hi
    · exact fusionSeq_antitone D hD p₀ hi hn
    · exact fusionSeq_agree D hD p₀ hn (by simp) hi

end fusion

/-- Halbeisen 27.4. If `D n` is an open dense set of Laver conditions for each `n`, and `p₀` is a Laver
condition, then there is `q` with `p₀ ≤⁰ q` such that for every `n` some front of `q` consists of nodes
`t` of `q` with `q_t ∈ D n`. -/
theorem exists_zeroLE_front_in_open_dense_sets (D : ℕ → Set LaverCondition)
    (hD : ∀ n, IsOpenDense (D n)) (p₀ : LaverCondition) :
    ∃ q : LaverCondition, zeroLE p₀ q ∧
      ∀ n, ∃ F : Set (List ℕ), IsFront q F ∧
        F ⊆ {t : List ℕ | t ∈ q ∧ q.ptCond t ∈ D n} := by
  classical
  let q := fusionLimit D hD p₀
  have hq : ∀ n, zeroLE (fusionSeq D hD p₀ n) q := fun n =>
    ⟨⟨by rw [fusionSeq_stem]; exact initSeg_refl _, fun v hv => Set.mem_iInter.mp hv n⟩,
      fusionSeq_stem D hD p₀ n⟩
  refine ⟨q, hq 0, fun n => ?_⟩
  have hP : BranchesMeet q (D n) :=
    branchesMeet_mono (hD n).1 (hq (n + 1)) (fusionSeq_spec D hD p₀ n).2.2
  refine ⟨{t | t ∈ q.tree ∧ q.ptCond t ∈ D n ∧ ∀ j < t.length, q.ptCond (t.take j) ∉ D n},
    ⟨fun t ht => ht.1, ?_, ?_⟩, fun t ht => ⟨ht.1, ht.2.1⟩⟩
  · rintro a ha b hb ⟨hab, hne⟩
    apply hb.2.2 a.length (initSeg_len_lt' hab hne)
    rw [hab.2]
    exact ha.2.1
  · intro η hη
    have hex := hP η hη
    refine ⟨Nat.find hex, hη _, Nat.find_spec hex, fun j hj => ?_⟩
    rw [restrictSeq_length'] at hj
    rw [restrictSeq_take' η hj.le]
    exact Nat.find_min hex hj

end Halbeisen
