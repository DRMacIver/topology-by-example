/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingTrees.Split
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Set.Finite.List
import Mathlib.Order.Bounds.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith

/-!
# Fusion of splitting trees with fronts

We strengthen the step of the fusion of splitting trees, for a requirement which passes to smaller
trees. The new tree has finitely many nodes such that its cones there satisfy the requirement, and
each splitting subtree contains one of these nodes. So the finitely many pieces of the tree are
determined by the tree and by nodes.

* `Family.exists_front`: the step.
* `fusion_limit`: the limit of a fusion keeps nodes and bounds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SplittingTrees

variable {E D : Set (Set (List Bool))} {p q : Set (List Bool)} {u : List Bool}

/-- The set `Z` of nodes of `q` above `u` is finite. The cones of `q` at these nodes belong to `D`,
and each splitting subtree of `q` which contains `u` contains one of them. -/
private def FrontAt (D : Set (Set (List Bool))) (q : Set (List Bool)) (u : List Bool) : Prop :=
  ∃ Z ⊆ q, Z.Finite ∧ (∀ w ∈ Z, cone q w ∈ D) ∧
    ∀ r ⊆ q, IsSplitting r → u ∈ r → ∃ w ∈ Z, w ∈ r

private theorem FrontAt.mono {q' : Set (List Bool)} (hE : Family E)
    (hDo : ∀ S ∈ D, ∀ T ∈ E, T ⊆ S → T ∈ D) (h : FrontAt D q u) (hq' : q' ∈ E) (hq : q' ⊆ q) :
    FrontAt D q' u := by
  obtain ⟨Z, -, hZf, h1, h2⟩ := h
  refine ⟨Z ∩ q', inter_subset_right, hZf.subset inter_subset_left, fun w hw ↦ ?_,
    fun r hr hrs hu ↦ ?_⟩
  · exact hDo _ (h1 w hw.1) _ (hE.cone_mem q' hq' w hw.2) fun t ht ↦ ⟨hq ht.1, ht.2⟩
  · obtain ⟨w, hw, hwr⟩ := h2 r (hr.trans hq) hrs hu
    exact ⟨w, ⟨hw, hr hwr⟩, hwr⟩

/-- The part of a tree above one node is replaced, such that a front of cones belongs to `D` there.
Up to the level `L` nothing changes, and from some level on the node is served. -/
private theorem exists_above (hE : Family E) (hD : ∀ T ∈ E, ∃ S ∈ E, S ∈ D ∧ S ⊆ T)
    (hDo : ∀ S ∈ D, ∀ T ∈ E, T ⊆ S → T ∈ D)
    (hp : p ∈ E) (hu : u ∈ p) {L : ℕ} (hL : u.length ≤ L) :
    ∃ q ∈ E, q ⊆ p ∧ (∀ t ∈ p, u <+: t → t.length ≤ L → t ∈ q) ∧ (∀ t ∈ p, ¬ u <+: t → t ∈ q) ∧
      (∃ K, ∀ k ≥ K, Serves q u k) ∧ FrontAt D q u := by
  have key (Z : Set (List Bool)) (hZ : Z.Finite) : (∀ w ∈ Z, w ∈ p ∧ u <+: w ∧ w.length = L) →
      ∃ q ∈ E, q ⊆ p ∧ (∀ t ∈ p, (∀ w ∈ Z, w <+: t → t = w) → t ∈ q) ∧
        ∀ w ∈ Z, w ∈ q ∧ cone q w ∈ D := by
    induction Z, hZ using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨p, hp, subset_rfl, fun t ht _ ↦ ht, fun _ h ↦ h.elim⟩
    | @insert w Z hw _ ih =>
      intro h
      obtain ⟨q, hq, hqp, h1, h2⟩ := ih fun w hw ↦ h w (.inr hw)
      obtain ⟨hwp, huw, hwL⟩ := h w (.inl rfl)
      have hinc {w' t : List Bool} (hw' : w' ∈ Z) (h3 : w' <+: t) (h4 : w <+: t) : False := by
        have h5 := (List.prefix_of_prefix_length_le h3 h4
          ((h w' (.inr hw')).2.2.trans hwL.symm).le).eq_of_length
          ((h w' (.inr hw')).2.2.trans hwL.symm)
        exact hw (h5 ▸ hw')
      have hwq : w ∈ q := h1 w hwp fun w' hw' h3 ↦ (hinc hw' h3 List.prefix_rfl).elim
      obtain ⟨S, hS, hSD, hSq⟩ := hD _ (hE.cone_mem q hq w hwq)
      have hwS : w ∈ S := by
        obtain ⟨t, ht, -, h1⟩ := (hE.splitting S hS).exists_extension
          (hE.splitting S hS).nil_mem (n := w.length) (by simp)
        rcases (hSq ht).2 with h2 | h2
        · exact h2.eq_of_length h1 ▸ ht
        · exact h2.eq_of_length h1.symm ▸ ht
      have hsub : replace q w S ⊆ q := by
        rintro t (ht | ht)
        exacts [ht.1, (hSq ht).1]
      have hq' := hE.replace_mem q hq w hwq S hS hSq
      refine ⟨_, hq', hsub.trans hqp, fun t ht h3 ↦ ?_, ?_⟩
      · by_cases h4 : w <+: t
        · exact .inr (h3 w (.inl rfl) h4 ▸ hwS)
        · exact .inl ⟨h1 t ht fun w' hw' ↦ h3 w' (.inr hw'), h4⟩
      · rintro w' (rfl | hw')
        · refine ⟨.inr hwS, hDo S hSD _ (hE.cone_mem _ hq' _ (.inr hwS)) ?_⟩
          rintro t ⟨ht | ht, h3⟩
          · exact (hE.splitting S hS).down _ hwS t (h3.resolve_right ht.2)
          · exact ht
        · obtain ⟨h3, h4⟩ := h2 w' hw'
          have h5 : w' ∈ replace q w S := .inl ⟨h3, hinc hw' List.prefix_rfl⟩
          exact ⟨h5, hDo _ h4 _ (hE.cone_mem _ hq' _ h5) fun t ht ↦ ⟨hsub ht.1, ht.2⟩⟩
  obtain ⟨q, hq, hqp, h1, h2⟩ := key {w | w ∈ p ∧ u <+: w ∧ w.length = L}
    ((List.finite_length_le Bool L).subset fun w hw ↦ hw.2.2.le) fun w hw ↦ hw
  have hqs := hE.splitting q hq
  have h3 : ∀ t ∈ p, u <+: t → t.length ≤ L → t ∈ q := fun t ht _ hl ↦ h1 t ht fun w hw h3 ↦
    (h3.eq_of_length (le_antisymm h3.length_le (hl.trans hw.2.2.ge))).symm
  refine ⟨q, hq, hqp, h3, fun t ht hut ↦ h1 t ht fun w hw h4 ↦ (hut (hw.2.1.trans h4)).elim,
    hqs.serves u (h3 u hu List.prefix_rfl hL), {w | w ∈ p ∧ u <+: w ∧ w.length = L},
    fun w hw ↦ (h2 w hw).1, (List.finite_length_le Bool L).subset fun w hw ↦ hw.2.2.le,
    fun w hw ↦ (h2 w hw).2, fun r hr hrs hur ↦ ?_⟩
  obtain ⟨w, hw, huw, hwL⟩ := hrs.exists_extension hur hL
  exact ⟨w, ⟨hqp (hr hw), huw, hwL⟩, hw⟩

/-- **The step of a fusion with a front.** Let the part `D` of the family be dense and closed under
smaller members of the family. For each `n`, a member of the family has a subtree in the family with
the same nodes up to the level `n`, such that above each of these nodes the subtree serves all
levels from any bound from which the tree serves them. The cones of the subtree at finitely many
nodes belong to `D`, and each splitting subtree contains one of these nodes. -/
theorem Family.exists_front (hE : Family E) (hD : ∀ T ∈ E, ∃ S ∈ E, S ∈ D ∧ S ⊆ T)
    (hDo : ∀ S ∈ D, ∀ T ∈ E, T ⊆ S → T ∈ D) (hp : p ∈ E) (n : ℕ) : ∃ q ∈ E, q ⊆ p ∧
      (∀ t ∈ p, t.length ≤ n → t ∈ q) ∧
      (∀ s, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves p s k) → ∀ k ≥ K, Serves q s k) ∧
      ∃ Z ⊆ q, Z.Finite ∧ (∀ w ∈ Z, cone q w ∈ D) ∧
        ∀ r ⊆ q, IsSplitting r → ∃ w ∈ Z, w ∈ r := by
  have hps := hE.splitting p hp
  -- a level with two extensions of each short node
  obtain ⟨N, hnN, hN⟩ : ∃ N ≥ n, ∀ s ∈ p, s.length ≤ n → ∃ t ∈ p, ∃ t' ∈ p,
      s <+: t ∧ s <+: t' ∧ t.length = N ∧ t'.length = N ∧ t ≠ t' := by
    choose! K hK using fun s (hs : s ∈ p) ↦ hps.exists_two hs
    obtain ⟨B, hB⟩ := ((List.finite_length_le Bool n).image K).bddAbove
    exact ⟨max n B, le_max_left _ _, fun s hs hsn ↦
      hK s hs _ ((hB ⟨s, hsn, rfl⟩).trans (le_max_right _ _))⟩
  let W : Set (List Bool) := {w | w ∈ p ∧ w.length = N}
  have hWf : W.Finite := (List.finite_length_le Bool N).subset fun w hw ↦ hw.2.le
  -- a level from which all nodes of that length are served
  obtain ⟨L₀, hNL, hL₀⟩ : ∃ L₀ ≥ N, ∀ w ∈ W, ∀ k ≥ L₀, Serves p w k := by
    choose! K hK using fun w (hw : w ∈ W) ↦ hps.serves w hw.1
    obtain ⟨B, hB⟩ := (hWf.image K).bddAbove
    exact ⟨max N B, le_max_left _ _, fun w hw k hk ↦
      hK w hw k (((hB ⟨w, hw, rfl⟩).trans (le_max_right _ _)).trans hk)⟩
  have hdis {w w' t : List Bool} (hw : w ∈ W) (hw' : w' ∈ W) (h1 : w <+: t) (h2 : w' <+: t) :
      w = w' := (List.prefix_of_prefix_length_le h1 h2 (hw.2.trans hw'.2.symm).le).eq_of_length
        (hw.2.trans hw'.2.symm)
  have key (Z : Set (List Bool)) (hZ : Z.Finite) : Z ⊆ W → ∃ q ∈ E, q ⊆ p ∧
      (∀ t ∈ p, t.length ≤ L₀ → t ∈ q) ∧ (∀ w ∈ W, w ∉ Z → ∀ t ∈ p, w <+: t → t ∈ q) ∧
      (∃ L ≥ L₀, ∀ w ∈ Z, ∀ k ≥ L, Serves q w k) ∧
      (∀ w ∈ W, ∀ w' ∈ W, w ≠ w' → ∀ k ≥ L₀, Serves q w k ∨ Serves q w' k) ∧
      ∀ w ∈ Z, FrontAt D q w := by
    induction Z, hZ using Set.Finite.induction_on with
    | empty =>
      exact fun _ ↦ ⟨p, hp, subset_rfl, fun t ht _ ↦ ht, fun _ _ _ t ht _ ↦ ht,
        ⟨L₀, le_rfl, fun _ h ↦ h.elim⟩, fun w hw _ _ _ k hk ↦ .inl (hL₀ w hw k hk),
        fun _ h ↦ h.elim⟩
    | @insert u Z hu _ ih =>
      intro hZW
      obtain ⟨q, hq, hqp, h1, h2, ⟨L, hL, h3⟩, h4, h5⟩ :=
        ih fun w hw ↦ hZW (.inr hw)
      have huW : u ∈ W := hZW (.inl rfl)
      have huq : u ∈ q := h1 u huW.1 (huW.2.trans_le hNL)
      obtain ⟨q', hq', hqq, h6, h7, ⟨K, hK⟩, h8⟩ :=
        exists_above hE hD hDo hq huq (huW.2.trans_le (hNL.trans hL))
      -- nothing changes above the other nodes
      have h9 {w : List Bool} (hw : w ∈ W) (hwu : w ≠ u) {k : ℕ} (h : Serves q w k) :
          Serves q' w k :=
        h.congr fun t ht hwt _ ↦ h7 t ht fun hut ↦ hwu (hdis hw huW hwt hut)
      -- the node is served up to the level `L`
      have h10 {k : ℕ} (hk : L₀ ≤ k) (hkL : k < L) : Serves q' u k :=
        ((hL₀ u huW k hk).congr fun t ht hut _ ↦ h2 u huW hu t ht hut).congr
          fun t ht hut hl ↦ h6 t ht hut (by omega)
      have h11 {w : List Bool} (hw : w ∈ W) (hwu : w ≠ u) {k : ℕ} (hk : L₀ ≤ k) :
          Serves q' u k ∨ Serves q' w k := by
        by_cases hwZ : w ∈ Z
        · by_cases hkL : k < L
          · exact .inl (h10 hk hkL)
          · exact .inr (h9 hw hwu (h3 w hwZ k (not_lt.mp hkL)))
        · exact .inr (h9 hw hwu ((hL₀ w hw k hk).congr fun t ht hwt _ ↦ h2 w hw hwZ t ht hwt))
      refine ⟨q', hq', hqq.trans hqp, fun t ht hl ↦ ?_, fun w hw hwZ t ht hwt ↦ ?_,
        ⟨max L K, hL.trans (le_max_left _ _), ?_⟩, fun w hw w' hw' hne k hk ↦ ?_,
        ?_⟩
      · by_cases hut : u <+: t
        · exact h6 t (h1 t ht hl) hut (hl.trans hL)
        · exact h7 t (h1 t ht hl) hut
      · have hwu : w ≠ u := fun h ↦ hwZ (.inl h)
        exact h7 t (h2 w hw (fun h ↦ hwZ (.inr h)) t ht hwt) fun hut ↦ hwu (hdis hw huW hwt hut)
      · rintro w (rfl | hw) k hk
        · exact hK k ((le_max_right _ _).trans hk)
        · exact h9 (hZW (.inr hw)) (fun h ↦ hu (h ▸ hw)) (h3 w hw k ((le_max_left _ _).trans hk))
      · by_cases hwu : w = u
        · exact hwu ▸ h11 hw' (fun h ↦ hne (hwu.trans h.symm)) hk
        · by_cases hwu' : w' = u
          · exact hwu' ▸ (h11 hw hwu hk).symm
          · exact (h4 w hw w' hw' hne k hk).imp (h9 hw hwu) (h9 hw' hwu')
      · rintro w (rfl | hw)
        · exact h8
        · exact (h5 w hw).mono hE hDo hq' hqq
  obtain ⟨q, hq, hqp, h1, -, -, h4, h5⟩ := key W hWf subset_rfl
  refine ⟨q, hq, hqp, fun t ht hl ↦ h1 t ht (hl.trans (hnN.trans hNL)), fun s hs K hK k hk ↦ ?_,
    ?_⟩
  · by_cases hkL : k < L₀
    · exact (hK k hk).congr fun t ht _ hl ↦ h1 t ht (by omega)
    · obtain ⟨v, hsv, -, hv⟩ := hK K le_rfl
      have hsp : s ∈ p := hps.down _ (hv true) s (hsv.trans (List.prefix_append _ _))
      obtain ⟨t, ht, t', ht', h6, h7, h8, h9, h10⟩ := hN s hsp hs
      exact (h4 t ⟨ht, h8⟩ t' ⟨ht', h9⟩ h10 k (not_lt.mp hkL)).elim (·.mono h6) (·.mono h7)
  · choose! Z hZ hZf h6 h7 using h5
    refine ⟨⋃ w ∈ W, Z w, iUnion₂_subset hZ, hWf.biUnion hZf, fun w hw ↦ ?_, fun r hr hrs ↦ ?_⟩
    · obtain ⟨v, hv, hw⟩ := mem_iUnion₂.mp hw
      exact h6 v hv w hw
    · obtain ⟨w, hw, -, hwN⟩ := hrs.exists_extension hrs.nil_mem (n := N) (by simp)
      have hwW : w ∈ W := ⟨hqp (hr hw), hwN⟩
      obtain ⟨v, hv, hvr⟩ := h7 w hwW r hr hrs hw
      exact ⟨v, mem_iUnion₂.mpr ⟨w, hwW, hv⟩, hvr⟩

/-- **The limit of a fusion** keeps the nodes and the bounds of all trees of the sequence. -/
theorem fusion_limit {q : ℕ → Set (List Bool)} (hsub : ∀ n, q (n + 1) ⊆ q n)
    (hagree : ∀ n, ∀ t ∈ q n, t.length ≤ n → t ∈ q (n + 1))
    (hserve : ∀ n s, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves (q n) s k) →
      ∀ k ≥ K, Serves (q (n + 1)) s k) (n : ℕ) :
    (∀ t ∈ q n, t.length ≤ n → t ∈ ⋂ n, q n) ∧
      ∀ s, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves (q n) s k) → ∀ k ≥ K, Serves (⋂ n, q n) s k := by
  have hanti : Antitone q := antitone_nat_of_succ_le hsub
  have hall {n : ℕ} {t : List Bool} (ht : t ∈ q n) (hn : t.length ≤ n) : t ∈ ⋂ n, q n := by
    refine mem_iInter.mpr fun m ↦ ?_
    rcases le_total m n with h | h
    · exact hanti h ht
    · induction m, h using Nat.le_induction with
      | base => exact ht
      | succ m h ih => exact hagree m t ih (hn.trans h)
  refine ⟨fun t ↦ hall, fun s hs K hK k hk ↦ ?_⟩
  have h1 (m : ℕ) (hm : n ≤ m) : ∀ k ≥ K, Serves (q m) s k := by
    induction m, hm using Nat.le_induction with
    | base => exact hK
    | succ m hm ih => exact hserve m s (hs.trans hm) K ih
  exact (h1 (max n (k + 1)) (le_max_left _ _) k hk).congr
    fun t ht _ hl ↦ hall ht (hl ▸ le_max_right _ _)

end TopologyByExample.SplittingTrees
