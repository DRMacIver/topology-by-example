/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Data.Nat.Nth

/-!
# Quasi-components in rim-finite spaces with the weak unique midset property

A metric space has the *weak unique midset property* if for `x ≠ y` there is at most one point with
the same distance to `x` and to `y`. A rim-compact space with this property is rim-finite: every
point has arbitrarily small open neighbourhoods with a finite boundary (`rimFinite`).

Let `X` be a rim-finite Lindelöf metric space with the weak unique midset property. A *cut* is an
open set `U` with a point `p ∉ U` such that `U ∪ {p}` is closed. Between two cuts with points `p`,
`q` in the same quasi-component there is a cut whose point is equidistant from `p` and `q`
(`Cut.exists_between`). The points of an increasing sequence of cuts in one quasi-component converge
(`exists_tendsto_cuts`). By repeated bisection it follows that the quasi-components are connected
(`isPreconnected_quasi`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RimCompactLine

/-- For `x ≠ y` at most one point has the same distance to `x` and to `y`. -/
def Wump (X : Type*) [MetricSpace X] : Prop :=
  ∀ x y p q : X, x ≠ y → dist p x = dist p y → dist q x = dist q y → p = q

/-- Every point has arbitrarily small open neighbourhoods with a finite boundary. -/
def RimFinite (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ (frontier V).Finite

/-- The quasi-component of `x`: the intersection of all clopen sets that contain `x`. -/
def quasi {X : Type*} [TopologicalSpace X] (x : X) : Set X :=
  {y | ∀ K : Set X, IsClopen K → x ∈ K → y ∈ K}

section Quasi

variable {X : Type*} [TopologicalSpace X] {x y : X}

theorem mem_quasi_self (x : X) : x ∈ quasi x := fun _ _ h ↦ h

theorem mem_quasi_symm (h : y ∈ quasi x) : x ∈ quasi y := fun K hK hy ↦ by
  by_contra hx
  exact h Kᶜ hK.compl hx hy

theorem mem_quasi_trans {z : X} (h : y ∈ quasi x) (h' : z ∈ quasi y) : z ∈ quasi x :=
  fun K hK hx ↦ h' K hK (h K hK hx)

theorem quasi_eq_of_mem (h : y ∈ quasi x) : quasi y = quasi x :=
  Subset.antisymm (fun _ hz ↦ mem_quasi_trans h hz)
    fun _ hz ↦ mem_quasi_trans (mem_quasi_symm h) hz

theorem isClosed_quasi (x : X) : IsClosed (quasi x) := by
  have h : quasi x = ⋂ K ∈ {K : Set X | IsClopen K ∧ x ∈ K}, K := by
    ext y
    simp only [quasi, mem_ofPred_eq, mem_iInter, and_imp]
  rw [h]
  exact isClosed_biInter fun K hK ↦ hK.1.isClosed

/-- A cut: an open set `U` and a point `p` outside of `U` such that `U ∪ {p}` is closed. -/
structure Cut (U : Set X) (p : X) : Prop where
  isOpen : IsOpen U
  isClosed : IsClosed (insert p U)
  notMem : p ∉ U

theorem Cut.compl {U : Set X} {p : X} (h : Cut U p) : Cut (insert p U)ᶜ p where
  isOpen := h.isClosed.isOpen_compl
  isClosed := by
    have h1 : insert p (insert p U)ᶜ = Uᶜ := by
      ext z
      simp only [mem_insert_iff, mem_compl_iff, not_or]
      refine ⟨?_, fun hz ↦ ?_⟩
      · rintro (rfl | ⟨-, h1⟩)
        · exact h.notMem
        · exact h1
      · by_cases hzp : z = p
        · exact Or.inl hzp
        · exact Or.inr ⟨hzp, hz⟩
    rw [h1]
    exact h.isOpen.isClosed_compl
  notMem h1 := h1 (mem_insert _ _)

end Quasi

variable {X : Type*} [MetricSpace X]

/-- A rim-compact metric space with the weak unique midset property is rim-finite. -/
theorem rimFinite (hw : Wump X) (hr : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)) : RimFinite X := by
  intro x U hU hx
  obtain ⟨V, hV, hxV, hVU, hc⟩ := hr x U hU hx
  have hne (b : X) (hb : b ∈ frontier V) : b ≠ x := by
    rintro rfl
    rw [hV.frontier_eq] at hb
    exact hb.2 hxV
  obtain ⟨t, htV, ht⟩ := hc.elim_nhds_subcover (fun b ↦ {p | dist p b < dist p x}) fun b hb ↦
    (isOpen_lt (by fun_prop) (by fun_prop)).mem_nhds (by simpa using hne b hb)
  have hWo : IsOpen (V ∩ ⋂ b ∈ t, {p | dist p x < dist p b}) :=
    hV.inter (isOpen_biInter_finset fun b _ ↦ isOpen_lt (by fun_prop) (by fun_prop))
  refine ⟨V ∩ ⋂ b ∈ t, {p | dist p x < dist p b}, hWo, ⟨hxV, ?_⟩, inter_subset_left.trans hVU, ?_⟩
  · simp only [mem_iInter, mem_ofPred_eq, dist_self, dist_pos]
    exact fun b hb ↦ (hne b (htV b hb)).symm
  · refine (t.finite_toSet.biUnion fun b hb ↦
      (Set.Subsingleton.finite (s := {p : X | dist p x = dist p b}) fun p hp q hq ↦
        hw x b p q (hne b (htV b hb)).symm hp hq)).subset fun p hp ↦ ?_
    rw [hWo.frontier_eq] at hp
    obtain ⟨hpc, hpW⟩ := hp
    have hpV : p ∈ V := by
      by_contra hpV
      have h1 : p ∈ frontier V := by
        rw [hV.frontier_eq]
        exact ⟨closure_mono inter_subset_left hpc, hpV⟩
      obtain ⟨b, hb, hpb⟩ := mem_iUnion₂.1 (ht h1)
      have h2 : IsOpen {p : X | dist p b < dist p x} := isOpen_lt (by fun_prop) (by fun_prop)
      obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 hpc _ h2 hpb
      have h3 : dist z x < dist z b := mem_iInter₂.1 hz'.2 b hb
      exact absurd h3 (not_lt.2 (le_of_lt hz))
    have h1 : ∃ b ∈ t, ¬ dist p x < dist p b := by
      by_contra hcon
      push Not at hcon
      exact hpW ⟨hpV, mem_iInter₂.2 hcon⟩
    obtain ⟨b, hb, h2⟩ := h1
    have h3 : dist p x ≤ dist p b := by
      have h4 : IsClosed {p : X | dist p x ≤ dist p b} := isClosed_le (by fun_prop) (by fun_prop)
      have h5 : V ∩ ⋂ b ∈ t, {p | dist p x < dist p b} ⊆ {p : X | dist p x ≤ dist p b} := by
        rintro z ⟨-, hz⟩
        exact (show dist z x < dist z b from mem_iInter₂.1 hz b hb).le
      exact closure_minimal h5 h4 hpc
    exact mem_biUnion hb (le_antisymm h3 (not_lt.1 h2))

/-- Between two cuts with points in one quasi-component there is a cut whose point is equidistant
from the two points. -/
theorem Cut.exists_between (hw : Wump X) {U V : Set X} {p q : X} (hU : Cut U p) (hV : Cut V q)
    (hUV : insert p U ⊆ V) (hpq : q ∈ quasi p) :
    ∃ (N : Set X) (m : X), Cut N m ∧ insert p U ⊆ N ∧ insert m N ⊆ V ∧ m ∈ quasi p ∧
      dist m p = dist m q := by
  have hpV : p ∈ V := hUV (mem_insert _ _)
  have hne : p ≠ q := fun h ↦ hV.notMem (h ▸ hpV)
  let N : Set X := U ∪ (V ∩ {w | dist w p < dist w q})
  have hNo : IsOpen N :=
    hU.isOpen.union (hV.isOpen.inter (isOpen_lt (by fun_prop) (by fun_prop)))
  have hpN : p ∈ N := Or.inr ⟨hpV, by simpa using hne⟩
  have hUN : insert p U ⊆ N := insert_subset hpN subset_union_left
  have hNV : N ⊆ V := union_subset ((subset_insert _ _).trans hUV) inter_subset_left
  have hcl : closure N ⊆ N ∪ {w | w ∈ V ∧ dist w p = dist w q} := by
    have h1 : closure N ⊆ insert p U ∪ (insert q V ∩ {w | dist w p ≤ dist w q}) := by
      refine closure_minimal (union_subset_union (subset_insert _ _)
        (inter_subset_inter (subset_insert _ _) fun w (hw : dist w p < dist w q) ↦
          show dist w p ≤ dist w q from hw.le)) ?_
      exact hU.isClosed.union (hV.isClosed.inter (isClosed_le (by fun_prop) (by fun_prop)))
    intro w hw
    rcases h1 hw with h2 | ⟨h2, h3⟩
    · exact Or.inl (hUN h2)
    · rcases h2 with rfl | h2
      · simp only [mem_ofPred_eq, dist_self, dist_le_zero] at h3
        exact absurd h3.symm hne
      · rcases (show dist w p ≤ dist w q from h3).lt_or_eq with h4 | h4
        · exact Or.inl (Or.inr ⟨h2, h4⟩)
        · exact Or.inr ⟨h2, h4⟩
  have hclopen (K : Set X) (hK : IsClopen K) (hp : p ∈ K)
      (h : ∀ w ∈ K, w ∈ V → dist w p = dist w q → w ∈ N) : False := by
    have h1 : IsClosed (K ∩ N) := by
      refine isClosed_of_closure_subset fun w hw ↦ ?_
      have hwK : w ∈ K := closure_minimal inter_subset_left hK.isClosed hw
      rcases hcl (closure_mono inter_subset_right hw) with h2 | ⟨h2, h3⟩
      · exact ⟨hwK, h2⟩
      · exact ⟨hwK, h w hwK h2 h3⟩
    exact hV.notMem (hNV (hpq (K ∩ N) ⟨h1, hK.isOpen.inter hNo⟩ ⟨hp, hpN⟩).2)
  obtain ⟨m, hmV, hm, hmN⟩ : ∃ m ∈ V, dist m p = dist m q ∧ m ∉ N := by
    by_contra hcon
    push Not at hcon
    exact hclopen univ isClopen_univ (mem_univ _) fun w _ ↦ hcon w
  refine ⟨N, m, ⟨hNo, isClosed_of_closure_subset ?_, hmN⟩, hUN, insert_subset hmV hNV,
    fun K hK hp ↦ ?_, hm⟩
  · rw [insert_eq, closure_union, closure_singleton]
    refine union_subset subset_union_left (hcl.trans (union_subset subset_union_right ?_))
    rintro w ⟨-, h2⟩
    exact Or.inl (hw p q w m hne h2 hm)
  · by_contra hmK
    refine hclopen K hK hp fun w hwK _ h2 ↦ ?_
    exact absurd (hw p q w m hne h2 hm ▸ hwK) hmK

/-! ### Increasing sequences of cuts -/

section Sequence

omit [MetricSpace X]
variable [TopologicalSpace X] {U : ℕ → Set X} {p : ℕ → X}

omit [TopologicalSpace X] in
theorem insert_subset_of_lt (hU : ∀ n, insert (p n) (U n) ⊆ U (n + 1)) {n m : ℕ} (h : n < m) :
    insert (p n) (U n) ⊆ U m := by
  induction m, h using Nat.le_induction with
  | base => exact hU n
  | succ m _ ih => exact ih.trans ((subset_insert _ _).trans (hU m))

/-- The points of consecutive cuts are not separated by an open set whose boundary misses the region
between the cuts. -/
theorem false_of_switch (hc : ∀ n, Cut (U n) (p n)) (hU : ∀ n, insert (p n) (U n) ⊆ U (n + 1))
    (hq : ∀ n, p n ∈ quasi (p 0)) {W : Set X} (hW : IsOpen W) {n : ℕ} (h1 : p n ∈ W)
    (h2 : p (n + 1) ∉ closure W)
    (h3 : ∀ w ∈ frontier W, w ∈ U (n + 1) → w ∈ insert (p n) (U n)) : False := by
  have hpU : p n ∈ U (n + 1) := hU n (mem_insert _ _)
  have hcl : IsClosed (U n ∪ (W ∩ U (n + 1))) := by
    refine isClosed_of_closure_subset fun w hw ↦ ?_
    have key (h : w ∈ insert (p n) (U n)) : w ∈ U n ∪ (W ∩ U (n + 1)) := by
      rcases h with rfl | h
      · exact Or.inr ⟨h1, hpU⟩
      · exact Or.inl h
    rw [closure_union] at hw
    rcases hw with hw | hw
    · exact key (closure_minimal (subset_insert _ _) (hc n).isClosed hw)
    have hwW : w ∈ closure W := closure_mono inter_subset_left hw
    rcases closure_minimal (inter_subset_right.trans (subset_insert _ _))
      (hc (n + 1)).isClosed hw with rfl | h4
    · exact absurd hwW h2
    · by_cases h5 : w ∈ W
      · exact Or.inr ⟨h5, h4⟩
      · exact key (h3 w (by rw [hW.frontier_eq]; exact ⟨hwW, h5⟩) h4)
  have hq' : p (n + 1) ∈ quasi (p n) := mem_quasi_trans (mem_quasi_symm (hq n)) (hq (n + 1))
  rcases hq' _ ⟨hcl, (hc n).isOpen.union (hW.inter (hc (n + 1)).isOpen)⟩ (Or.inr ⟨h1, hpU⟩) with
    h4 | h4
  · exact (hc (n + 1)).notMem (hU n (mem_insert_of_mem _ h4))
  · exact (hc (n + 1)).notMem h4.2

/-- A finite set meets only finitely many of the regions between the cuts. -/
theorem eventually_regions (hc : ∀ n, Cut (U n) (p n))
    (hU : ∀ n, insert (p n) (U n) ⊆ U (n + 1)) {S : Set X} (hS : S.Finite) :
    ∀ᶠ n in atTop, p n ∉ S ∧ ∀ w ∈ S, w ∈ U (n + 1) → w ∈ insert (p n) (U n) := by
  have h1 : ∀ᶠ n in atTop, ∀ w ∈ S, w ≠ p n ∧ (w ∈ U (n + 1) → w ∈ insert (p n) (U n)) := by
    refine (eventually_all_finite hS).2 fun w _ ↦ ?_
    by_cases h : ∃ k, w ∈ insert (p k) (U k)
    · obtain ⟨k, hk⟩ := h
      refine eventually_atTop.2 ⟨k + 1, fun n hn ↦ ?_⟩
      have h2 : w ∈ U n := insert_subset_of_lt hU hn hk
      refine ⟨?_, fun _ ↦ mem_insert_of_mem _ h2⟩
      rintro rfl
      exact (hc n).notMem h2
    · push Not at h
      refine Eventually.of_forall fun n ↦ ⟨?_, fun h2 ↦ absurd (mem_insert_of_mem _ h2) (h (n + 1))⟩
      rintro rfl
      exact h n (mem_insert _ _)
  filter_upwards [h1] with n hn
  exact ⟨fun h ↦ (hn _ h).1 rfl, fun w hw ↦ (hn w hw).2⟩

/-- The points of an increasing sequence of cuts are eventually inside or eventually outside of an
open set with finite boundary. -/
theorem eventually_mem_or (hc : ∀ n, Cut (U n) (p n)) (hU : ∀ n, insert (p n) (U n) ⊆ U (n + 1))
    (hq : ∀ n, p n ∈ quasi (p 0)) {W : Set X} (hW : IsOpen W) (hf : (frontier W).Finite) :
    (∀ᶠ n in atTop, p n ∈ W) ∨ ∀ᶠ n in atTop, p n ∉ closure W := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_regions hc hU hf)
  by_cases h : p N ∈ W
  · refine Or.inl (eventually_atTop.2 ⟨N, fun n hn ↦ ?_⟩)
    induction n, hn using Nat.le_induction with
    | base => exact h
    | succ n hn ih =>
      by_contra h1
      refine false_of_switch hc hU hq hW ih (fun h2 ↦ (hN (n + 1) (by lia)).1 ?_) (hN n hn).2
      rw [hW.frontier_eq]
      exact ⟨h2, h1⟩
  · refine Or.inr (eventually_atTop.2 ⟨N, fun n hn ↦ ?_⟩)
    have h0 : p N ∉ closure W := fun h2 ↦ (hN N le_rfl).1 (by
      rw [hW.frontier_eq]
      exact ⟨h2, h⟩)
    induction n, hn using Nat.le_induction with
    | base => exact h0
    | succ n hn ih =>
      intro h1
      have h2 : p (n + 1) ∈ W := by
        by_contra h2
        refine (hN (n + 1) (by lia)).1 ?_
        rw [hW.frontier_eq]
        exact ⟨h1, h2⟩
      refine false_of_switch hc hU hq (isClosed_closure (s := W)).isOpen_compl ih (fun h3 ↦ ?_)
        fun w hw ↦ (hN n hn).2 w ?_
      · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 h3 W hW h2
        exact hz' (subset_closure hz)
      · rw [frontier_compl] at hw
        exact frontier_closure_subset hw

/-- The points of an increasing sequence of cuts in one quasi-component converge. -/
theorem exists_tendsto_cuts [LindelofSpace X] (hr : RimFinite X) (hc : ∀ n, Cut (U n) (p n))
    (hU : ∀ n, insert (p n) (U n) ⊆ U (n + 1)) (hq : ∀ n, p n ∈ quasi (p 0)) {b : X}
    (hb : b ∈ quasi (p 0)) (hbU : ∀ n, b ∉ U n) : ∃ z, Tendsto p atTop (𝓝 z) := by
  by_contra hcon
  push Not at hcon
  have h1 (z : X) : ∃ W, IsOpen W ∧ z ∈ W ∧ ∃ N, ∀ n ≥ N, p n ∉ closure W ∧
      ∀ w ∈ frontier W, w ∈ U (n + 1) → w ∈ insert (p n) (U n) := by
    by_contra h2
    push Not at h2
    refine hcon z (tendsto_def.2 fun O hO ↦ ?_)
    obtain ⟨O', hO', hO'o, hz⟩ := mem_nhds_iff.1 hO
    obtain ⟨W, hW, hzW, hWO, hf⟩ := hr z O' hO'o hz
    rcases eventually_mem_or hc hU hq hW hf with h3 | h3
    · exact h3.mono fun n hn ↦ hO' (hWO hn)
    · obtain ⟨N, hN⟩ := eventually_atTop.1 (h3.and (eventually_regions hc hU hf))
      obtain ⟨n, hn, h4⟩ := h2 W hW hzW N
      obtain ⟨w, hw, h5, h6⟩ := h4 (hN n hn).1
      exact absurd ((hN n hn).2.2 w hw h5) h6
  choose W hWo hzW N hN using h1
  obtain ⟨s, hs, hsU⟩ := LindelofSpace.elim_nhds_subcover W fun z ↦ (hWo z).mem_nhds (hzW z)
  have hsne : s.Nonempty := by
    obtain ⟨z, hz, -⟩ := mem_iUnion₂.1 (hsU ▸ mem_univ (p 0))
    exact ⟨z, hz⟩
  obtain ⟨z, rfl⟩ := hs.exists_eq_range hsne
  let k : ℕ → ℕ := fun i ↦ N (z i) + i
  let G : Set X := ⋃ i, W (z i) \ insert (p (k i)) (U (k i))
  have hGo : IsOpen G := isOpen_iUnion fun i ↦ (hWo _).sdiff (hc _).isClosed
  have hcover (w : X) (hw : w ∉ G) : ∃ m, w ∈ U m := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.1 (hsU ▸ mem_univ w)
    by_contra h2
    push Not at h2
    refine hw (mem_iUnion.2 ⟨i, hi, fun h3 ↦ h2 (k i + 1) (hU _ h3)⟩)
  have hrel (i : ℕ) {w : X} {m : ℕ} (hwm : w ∈ U m)
      (hw : w ∈ closure (W (z i) \ insert (p (k i)) (U (k i)))) :
      w ∈ W (z i) \ insert (p (k i)) (U (k i)) := by
    have h2 : w ∈ closure (W (z i)) := closure_mono sdiff_subset hw
    have h3 : w ∉ insert (p (k i)) (U (k i)) := by
      rintro (rfl | h3)
      · exact (hN (z i) (k i) (Nat.le_add_right _ _)).1 h2
      · obtain ⟨y, hy, hy'⟩ := mem_closure_iff.1 hw _ (hc (k i)).isOpen h3
        exact hy'.2 (mem_insert_of_mem _ hy)
    refine ⟨?_, h3⟩
    by_contra h4
    have h5 : w ∈ frontier (W (z i)) := by
      rw [(hWo _).frontier_eq]
      exact ⟨h2, h4⟩
    have h6 (n : ℕ) (hn : k i ≤ n) : w ∉ insert (p n) (U n) := by
      induction n, hn using Nat.le_induction with
      | base => exact h3
      | succ n hn ih =>
        have h7 := hN (z i) (n + 1) ((Nat.le_add_right _ _).trans (hn.trans n.le_succ))
        rintro (rfl | h8)
        · exact h7.1 h2
        · exact ih ((hN (z i) n ((Nat.le_add_right _ _).trans hn)).2 w h5 h8)
    exact h6 (max m (k i)) (le_max_right _ _) (by
      rcases (le_max_left m (k i)).eq_or_lt with h7 | h7
      · rw [← h7]
        exact mem_insert_of_mem _ hwm
      · exact mem_insert_of_mem _ (insert_subset_of_lt hU h7 (mem_insert_of_mem _ hwm)))
  have hGc : IsClosed G := by
    refine ⟨isOpen_iff_mem_nhds.2 fun w hw ↦ ?_⟩
    obtain ⟨m, hm⟩ := hcover w hw
    have h2 : U m ∩ ⋂ i ∈ Finset.range m, (closure (W (z i) \ insert (p (k i)) (U (k i))))ᶜ ∈
        𝓝 w := by
      refine (((hc m).isOpen).inter (isOpen_biInter_finset fun i _ ↦
        isClosed_closure.isOpen_compl)).mem_nhds ⟨hm, mem_iInter₂.2 fun i _ h3 ↦ ?_⟩
      exact hw (mem_iUnion.2 ⟨i, hrel i hm h3⟩)
    refine mem_of_superset h2 ?_
    rintro y ⟨hy, hy'⟩ hyG
    obtain ⟨i, hi⟩ := mem_iUnion.1 hyG
    by_cases him : i < m
    · exact mem_iInter₂.1 hy' i (Finset.mem_range.2 him) (subset_closure hi)
    · refine hi.2 ?_
      rcases ((not_lt.1 him).trans (Nat.le_add_left i (N (z i)))).eq_or_lt with h3 | h3
      · exact mem_insert_of_mem _ (show y ∈ U (N (z i) + i) by rwa [← h3])
      · exact mem_insert_of_mem _ (insert_subset_of_lt hU h3 (mem_insert_of_mem _ hy))
  have h0 : p 0 ∈ Gᶜ := by
    intro h2
    obtain ⟨i, hi⟩ := mem_iUnion.1 h2
    refine hi.2 ?_
    rcases (Nat.zero_le (k i)).eq_or_lt with h3 | h3
    · rw [← h3]
      exact mem_insert _ _
    · exact mem_insert_of_mem _ (insert_subset_of_lt hU h3 (mem_insert _ _))
  obtain ⟨m, hm⟩ := hcover b (hb Gᶜ ⟨hGo.isClosed_compl, hGc.isOpen_compl⟩ h0)
  exact hbU m hm

end Sequence

/-! ### Bisection -/

/-- If infinitely many steps of a bisection move the left cut, then the two sides have a common
limit. -/
theorem exists_common_limit [LindelofSpace X] (hr : RimFinite X) {U : ℕ → Set X} {p q : ℕ → X}
    (hc : ∀ n, Cut (U n) (p n)) (hq : ∀ n, p n ∈ quasi (p 0)) {b : X} (hb : b ∈ quasi (p 0))
    (hbU : ∀ n, b ∉ U n) {T : ℕ → Prop} (hT : (Set.ofPred T).Infinite)
    (hT1 : ∀ n, T n → insert (p n) (U n) ⊆ U (n + 1) ∧ dist (p (n + 1)) (p n) =
      dist (p (n + 1)) (q n))
    (hT2 : ∀ n, ¬ T n → U (n + 1) = U n ∧ p (n + 1) = p n) :
    ∃ z, z ∈ closure (range p) ∧ z ∈ closure (range q) := by
  let φ : ℕ → ℕ := Nat.nth T
  have hφ : StrictMono φ := Nat.nth_strictMono hT
  have hφT (k : ℕ) : T (φ k) := Nat.nth_mem_of_infinite hT k
  have hconst (k n : ℕ) (hn : φ k + 1 ≤ n) (hn' : n ≤ φ (k + 1)) :
      U n = U (φ k + 1) ∧ p n = p (φ k + 1) := by
    induction n, hn using Nat.le_induction with
    | base => exact ⟨rfl, rfl⟩
    | succ n hn ih =>
      have h1 : ¬ T n := fun h2 ↦ by
        have h3 : n ≤ φ k := Nat.le_nth_of_lt_nth_succ (by lia) h2
        lia
      rw [(hT2 n h1).1, (hT2 n h1).2]
      exact ih (by lia)
  have hnext (k : ℕ) : U (φ (k + 1)) = U (φ k + 1) ∧ p (φ (k + 1)) = p (φ k + 1) :=
    hconst k _ (hφ k.lt_succ_self) le_rfl
  have hqq (n m : ℕ) : p n ∈ quasi (p m) := mem_quasi_trans (mem_quasi_symm (hq m)) (hq n)
  obtain ⟨z, hz⟩ := exists_tendsto_cuts (U := fun k ↦ U (φ k)) (p := fun k ↦ p (φ k)) hr
    (fun k ↦ hc _) (fun k ↦ by
      rw [(hnext k).1]
      exact (hT1 _ (hφT k)).1) (fun k ↦ hqq _ _)
    (mem_quasi_trans (mem_quasi_symm (hq _)) hb) fun k ↦ hbU _
  have h1 : Tendsto (fun k ↦ p (φ (k + 1))) atTop (𝓝 z) := hz.comp (tendsto_add_atTop_nat 1)
  have h2 : Tendsto (fun k ↦ dist (p (φ (k + 1))) (q (φ k))) atTop (𝓝 0) := by
    have h3 : Tendsto (fun k ↦ dist (p (φ (k + 1))) (p (φ k))) atTop (𝓝 0) := by
      simpa using h1.dist hz
    refine h3.congr fun k ↦ ?_
    rw [(hnext k).2]
    exact (hT1 _ (hφT k)).2
  have h4 : Tendsto (fun k ↦ q (φ k)) atTop (𝓝 z) :=
    (tendsto_iff_of_dist h2).1 h1
  exact ⟨z, mem_closure_of_tendsto hz (Eventually.of_forall fun k ↦ mem_range_self _),
    mem_closure_of_tendsto h4 (Eventually.of_forall fun k ↦ mem_range_self _)⟩

/-- Two nested cuts in the quasi-component of `a`, with points in `A` and in `B`. -/
structure Bracket (A B : Set X) (a b : X) where
  /-- The open set of the left cut. -/
  U : Set X
  /-- The point of the left cut. -/
  p : X
  /-- The open set of the right cut. -/
  V : Set X
  /-- The point of the right cut. -/
  q : X
  cutU : Cut U p
  cutV : Cut V q
  sub : insert p U ⊆ V
  mem_p : p ∈ quasi a ∩ A
  mem_q : q ∈ quasi a ∩ B
  mem_a : a ∈ insert p U
  notMem_b : b ∉ V

/-- The left cut moves to a point equidistant from the two old points. -/
def Bracket.Left {A B : Set X} {a b : X} (s t : Bracket A B a b) : Prop :=
  insert s.p s.U ⊆ t.U ∧ dist t.p s.p = dist t.p s.q ∧ t.V = s.V ∧ t.q = s.q

/-- The right cut moves to a point equidistant from the two old points. -/
def Bracket.Right {A B : Set X} {a b : X} (s t : Bracket A B a b) : Prop :=
  insert t.q t.V ⊆ s.V ∧ dist t.q s.q = dist t.q s.p ∧ t.U = s.U ∧ t.p = s.p

theorem Bracket.exists_next (hw : Wump X) {A B : Set X} {a b : X} (hAB : quasi a ⊆ A ∪ B)
    (s : Bracket A B a b) : ∃ t : Bracket A B a b, s.Left t ∨ s.Right t := by
  obtain ⟨N, m, hN, h1, h2, h3, h4⟩ := s.cutU.exists_between hw s.cutV s.sub
    (mem_quasi_trans (mem_quasi_symm s.mem_p.1) s.mem_q.1)
  have hm : m ∈ quasi a := mem_quasi_trans s.mem_p.1 h3
  rcases hAB hm with h5 | h5
  · exact ⟨⟨N, m, s.V, s.q, hN, s.cutV, h2, ⟨hm, h5⟩, s.mem_q,
      mem_insert_of_mem _ (h1 s.mem_a), s.notMem_b⟩, Or.inl ⟨h1, h4, rfl, rfl⟩⟩
  · exact ⟨⟨s.U, s.p, N, m, s.cutU, hN, h1, s.mem_p, ⟨hm, h5⟩, s.mem_a,
      fun h ↦ s.notMem_b (h2 (mem_insert_of_mem _ h))⟩, Or.inr ⟨h2, h4.symm, rfl, rfl⟩⟩

/-- In a rim-finite Lindelöf metric space with the weak unique midset property the quasi-components
are connected. -/
theorem isPreconnected_quasi [LindelofSpace X] (hw : Wump X) (hr : RimFinite X) (x : X) :
    IsPreconnected (quasi x) := by
  refine isPreconnected_closed_iff.2 fun A B hA hB hAB ⟨a, haQ, haA⟩ ⟨b, hbQ, hbB⟩ ↦ ?_
  by_contra hcon
  have hdisj (z : X) (hz : z ∈ quasi x) (h1 : z ∈ A) (h2 : z ∈ B) : False := hcon ⟨z, hz, h1, h2⟩
  rw [← quasi_eq_of_mem haQ] at hAB hbQ hdisj
  have hab : a ≠ b := by
    rintro rfl
    exact hdisj a (mem_quasi_self a) haA hbB
  let s₀ : Bracket A B a b :=
    { U := ∅
      p := a
      V := {b}ᶜ
      q := b
      cutU := ⟨isOpen_empty, by simp, notMem_empty a⟩
      cutV := ⟨isOpen_compl_singleton, by simp [insert_eq], by simp⟩
      sub := by simpa using hab.symm
      mem_p := ⟨mem_quasi_self a, haA⟩
      mem_q := ⟨hbQ, hbB⟩
      mem_a := mem_insert _ _
      notMem_b := by simp }
  choose next hnext using fun s : Bracket A B a b ↦ s.exists_next hw hAB
  let s : ℕ → Bracket A B a b := fun n ↦ next^[n] s₀
  have hs (n : ℕ) : (s n).Left (s (n + 1)) ∨ (s n).Right (s (n + 1)) := by
    have h1 : s (n + 1) = next (s n) := Function.iterate_succ_apply' _ _ _
    rw [h1]
    exact hnext _
  have hlim (h : ∃ z, z ∈ closure (range fun n ↦ (s n).p) ∧ z ∈ closure (range fun n ↦ (s n).q)) :
      False := by
    obtain ⟨z, h1, h2⟩ := h
    have h3 : z ∈ quasi a ∩ A := closure_minimal (range_subset_iff.2 fun n ↦ (s n).mem_p)
      ((isClosed_quasi a).inter hA) h1
    have h4 : z ∈ quasi a ∩ B := closure_minimal (range_subset_iff.2 fun n ↦ (s n).mem_q)
      ((isClosed_quasi a).inter hB) h2
    exact hdisj z h3.1 h3.2 h4.2
  by_cases hT : (Set.ofPred fun n ↦ (s n).Left (s (n + 1))).Infinite
  · refine hlim (exists_common_limit hr (U := fun n ↦ (s n).U) (fun n ↦ (s n).cutU) (fun n ↦ ?_)
      (b := b) ?_ (fun n h ↦ (s n).notMem_b ((s n).sub (mem_insert_of_mem _ h))) hT
      (fun n hn ↦ ⟨hn.1, hn.2.1⟩) fun n hn ↦ ?_)
    · exact mem_quasi_trans (mem_quasi_symm (s 0).mem_p.1) (s n).mem_p.1
    · exact mem_quasi_trans (mem_quasi_symm (s 0).mem_p.1) hbQ
    · exact ((hs n).resolve_left hn).2.2
  · have hT' : (Set.ofPred fun n ↦ ¬ (s n).Left (s (n + 1))).Infinite :=
      (not_infinite.1 hT).infinite_compl
    refine hlim ((exists_common_limit hr (U := fun n ↦ (insert (s n).q (s n).V)ᶜ)
      (p := fun n ↦ (s n).q) (q := fun n ↦ (s n).p) (b := a) (fun n ↦ (s n).cutV.compl)
      (fun n ↦ mem_quasi_trans (mem_quasi_symm (s 0).mem_q.1) (s n).mem_q.1)
      (mem_quasi_symm (s 0).mem_q.1)
      (fun n h ↦ h (mem_insert_of_mem _ ((s n).sub (s n).mem_a))) hT' (fun n hn ↦ ?_)
      (fun n hn ↦ ?_)).imp fun z hz ↦ ⟨hz.2, hz.1⟩)
    · have h3 := (hs n).resolve_left hn
      refine ⟨insert_subset (fun h ↦ (s n).cutV.notMem (h3.1 h))
        (compl_subset_compl.2 (h3.1.trans (subset_insert _ _))), h3.2.1⟩
    · have h3 := not_not.1 hn
      rw [h3.2.2.1, h3.2.2.2]
      exact ⟨rfl, rfl⟩

end TopologyByExample.OpenProblems.Resolved.RimCompactLine
