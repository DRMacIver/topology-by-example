/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.CfpChoice
import Mathlib.Topology.Separation.Hausdorff

/-!
# Compact-countable `cs*`-networks and point-countable `cfp`-networks

There is a Hausdorff sequential space with a compact-countable `cs*`-network that has no
point-countable `cfp`-network. This answers negatively Question 2.4(1) of S. Lin and J. Zhang,
*Some new questions on point-countable covers and sequence-covering mappings*.

The points of the space are indices `ξ`, pairs `(p, a)` and quadruples `(w, p, a, k)`, where `p` is
a finite sequence in `T × O`, `O` is a well-ordered set of type `ω₁`, `a ∈ W` with `|W| = ℵ₂` and
`k` is a natural number. The quadruples are isolated, `(w, p, a, k)` converges to `(p, a)` as `k`
tends to infinity, and a point `ξ` has a sequence `λ ξ` in `T × O` and an element `w ξ` of `O` that
is the least upper bound of the second coordinates. The indices `ξ` enumerate the candidates for
the trace of a point-countable family, and `λ ξ` is chosen so that this family fails at a compact
set containing `ξ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CfpSpace

open SpmAndArxivSurveys

/-- The points of the space. -/
private inductive Pt (A O W Ξ : Type) : Type
  | pt (ξ : Ξ)
  | c (p : List A) (a : W)
  | s (w : O) (p : List A) (a : W) (k : ℕ)

variable {A O W Ξ : Type}

/-- The initial segment of length `n`. -/
private def pre (z : ℕ → A) (n : ℕ) : List A := (List.range n).map z

private theorem length_pre (z : ℕ → A) (n : ℕ) : (pre z n).length = n := by simp [pre]

private theorem pre_prefix (z : ℕ → A) {m n : ℕ} (h : m ≤ n) : pre z m <+: pre z n := by
  rw [List.prefix_iff_eq_take, length_pre, pre, pre, ← List.map_take, List.take_range,
    min_eq_left h]

private theorem exists_pre_ne {y z : ℕ → A} (h : y ≠ z) : ∃ n, pre y n ≠ pre z n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  refine ⟨i + 1, fun h' ↦ hi ?_⟩
  have h1 : (pre y (i + 1))[i]? = (pre z (i + 1))[i]? := by rw [h']
  simpa [pre] using h1

private theorem eq_of_prefix {r r' p : List A} (h : r <+: p) (h' : r' <+: p)
    (hl : r.length = r'.length) : r = r' :=
  (List.prefix_of_prefix_length_le h h' hl.le).eq_of_length hl

variable (lam : Ξ → ℕ → A) (w : Ξ → O)

/-- The points close to the index `ξ`. -/
private def Near (ξ : Ξ) (n : ℕ) : Pt A O W Ξ → Prop
  | .pt η => pre (lam η) n = pre (lam ξ) n
  | .c p _ => pre (lam ξ) n <+: p
  | .s v p _ _ => v = w ξ ∧ pre (lam ξ) n <+: p

/-- The sets that determine the topology. -/
private def B : Pt A O W Ξ → ℕ → Set (Pt A O W Ξ)
  | .pt ξ, n => {z | Near lam w ξ n z}
  | .c p a, n => {z | z = .c p a ∨ ∃ v k, n ≤ k ∧ z = .s v p a k}
  | .s v p a k, _ => {.s v p a k}

/-- The finite sequence `r` is an initial segment of the point. -/
private def Ext (r : List A) : Pt A O W Ξ → Prop
  | .pt η => pre (lam η) r.length = r
  | .c p _ => r <+: p
  | .s _ p _ _ => r <+: p

variable {lam w}

private theorem Near.ext {ξ : Ξ} {n : ℕ} : ∀ {z : Pt A O W Ξ}, Near lam w ξ n z →
    Ext lam (pre (lam ξ) n) z
  | .pt η, h => by
    change pre (lam η) _ = _
    rw [length_pre]
    exact h
  | .c _ _, h => h
  | .s _ _ _ _, h => h.2

private theorem self_mem (z : Pt A O W Ξ) (n : ℕ) : z ∈ B lam w z n := by
  rcases z with ξ | ⟨p, a⟩ | ⟨v, p, a, k⟩
  · exact (rfl : pre (lam ξ) n = pre (lam ξ) n)
  · exact .inl rfl
  · rfl

private theorem anti (z : Pt A O W Ξ) {m n : ℕ} (h : m ≤ n) : B lam w z n ⊆ B lam w z m := by
  rcases z with ξ | ⟨p, a⟩ | ⟨v, p, a, k⟩
  · rintro (η | ⟨p, a⟩ | ⟨v, p, a, k⟩) hz
    · have h1 : pre (lam η) n = pre (lam ξ) n := hz
      refine eq_of_prefix (pre_prefix (lam η) h) ?_ (by simp [length_pre])
      rw [h1]
      exact pre_prefix _ h
    · exact (pre_prefix (lam ξ) h).trans hz
    · exact ⟨hz.1, (pre_prefix (lam ξ) h).trans hz.2⟩
  · rintro z (hz | ⟨v, k, hk, hz⟩)
    · exact .inl hz
    · exact .inr ⟨v, k, h.trans hk, hz⟩
  · exact Subset.rfl

private theorem exists_notMem (hlam : Injective lam) {y z : Pt A O W Ξ} (h : y ≠ z) :
    ∃ n, y ∉ B lam w z n := by
  rcases z with ξ | ⟨p, a⟩ | ⟨v, p, a, k⟩
  · rcases y with η | ⟨p, a⟩ | ⟨v, p, a, k⟩
    · obtain ⟨n, hn⟩ := exists_pre_ne fun h' : lam η = lam ξ ↦ h (congrArg _ (hlam h'))
      exact ⟨n, hn⟩
    · refine ⟨p.length + 1, fun h' ↦ ?_⟩
      have := List.IsPrefix.length_le (show pre (lam ξ) (p.length + 1) <+: p from h')
      simp [length_pre] at this
    · refine ⟨p.length + 1, fun h' ↦ ?_⟩
      have := List.IsPrefix.length_le (show pre (lam ξ) (p.length + 1) <+: p from h'.2)
      simp [length_pre] at this
  · rcases y with η | ⟨p', a'⟩ | ⟨v, p', a', k⟩
    · refine ⟨0, ?_⟩
      rintro (h' | ⟨v, k, -, h'⟩) <;> cases h'
    · refine ⟨0, ?_⟩
      rintro (h' | ⟨v, k, -, h'⟩)
      · exact h h'
      · cases h'
    · refine ⟨k + 1, ?_⟩
      rintro (h' | ⟨v, l, hl, h'⟩)
      · cases h'
      · cases h'
        omega
  · exact ⟨0, h⟩

/-! ### The topology -/

section Topology

variable [TopologicalSpace (Pt A O W Ξ)]
  (ht : ∀ U : Set (Pt A O W Ξ), IsOpen U ↔ ∀ z ∈ U, ∃ n, B lam w z n ⊆ U)

include ht

private theorem tendsto_of_mem {y : ℕ → Pt A O W Ξ} {z : Pt A O W Ξ}
    (h : ∀ n, y n ∈ B lam w z n) : Tendsto y atTop (𝓝 z) := by
  rw [tendsto_nhds]
  intro V hV hz
  obtain ⟨m, hm⟩ := (ht V).mp hV z hz
  filter_upwards [eventually_ge_atTop m] with n hn
  exact hm (anti z hn (h n))

private theorem sequentialSpace : SequentialSpace (Pt A O W Ξ) := by
  refine ⟨fun F hF ↦ isOpen_compl_iff.mp ((ht _).mpr fun z hz ↦ ?_)⟩
  by_contra! hcon
  have h1 (n : ℕ) : ∃ y ∈ B lam w z n, y ∈ F := by
    obtain ⟨y, hy, hyF⟩ := not_subset.mp (hcon n)
    exact ⟨y, hy, not_not.mp hyF⟩
  choose y hy hyF using h1
  exact hz (hF hyF (tendsto_of_mem ht hy))

private theorem isClosed_singleton' (hlam : Injective lam) (y : Pt A O W Ξ) :
    IsClosed ({y} : Set (Pt A O W Ξ)) := by
  refine isOpen_compl_iff.mp ((ht _).mpr fun z hz ↦ ?_)
  obtain ⟨n, hn⟩ := exists_notMem (w := w) hlam (Ne.symm hz)
  exact ⟨n, fun x hx hxy ↦ hn ((show x = y from hxy) ▸ hx)⟩

private theorem isOpen_s (v : O) (p : List A) (a : W) (k : ℕ) :
    IsOpen ({.s v p a k} : Set (Pt A O W Ξ)) := (ht _).mpr fun z hz ↦ by
  cases (show z = .s v p a k from hz)
  exact ⟨0, Subset.rfl⟩

private theorem isOpen_c (p : List A) (a : W) (n : ℕ) :
    IsOpen (B lam w (.c p a) n : Set (Pt A O W Ξ)) := (ht _).mpr fun z hz ↦ by
  rcases hz with rfl | ⟨v, k, hk, rfl⟩
  · exact ⟨n, Subset.rfl⟩
  · refine ⟨0, fun z hz ↦ .inr ⟨v, k, hk, hz⟩⟩

private theorem isOpen_ext (r : List A) : IsOpen {z : Pt A O W Ξ | Ext lam r z} :=
  (ht _).mpr fun z hz ↦ by
    rcases z with ξ | ⟨p, a⟩ | ⟨v, p, a, k⟩
    · refine ⟨r.length, fun z hz' ↦ ?_⟩
      have h1 : pre (lam ξ) r.length = r := hz
      have h2 := Near.ext (show Near lam w ξ r.length z from hz')
      rwa [h1] at h2
    · refine ⟨0, ?_⟩
      rintro _ (rfl | ⟨v, k, -, rfl⟩)
      · exact hz
      · exact hz
    · refine ⟨0, ?_⟩
      rintro _ rfl
      exact hz

/-- A map that is constant on some set of the system at each point takes finitely many values on
compact sets. -/
private theorem finite_image {E : Type} {K : Set (Pt A O W Ξ)} (hK : IsCompact K)
    (h : Pt A O W Ξ → E) (hh : ∀ z, ∃ n, ∀ y ∈ B lam w z n, h y = h z) : (h '' K).Finite := by
  let : TopologicalSpace E := ⊥
  have : DiscreteTopology E := ⟨rfl⟩
  have hc : Continuous h := continuous_def.mpr fun V _ ↦ (ht _).mpr fun z hz ↦ by
    obtain ⟨n, hn⟩ := hh z
    refine ⟨n, fun y hy ↦ ?_⟩
    change h y ∈ V
    rw [hn y hy]
    exact hz
  exact (hK.image hc).finite_of_discrete

private theorem isClosed_c (p : List A) (a : W) :
    IsClosed (B lam w (.c p a) 0 : Set (Pt A O W Ξ)) := by
  refine isOpen_compl_iff.mp ((ht _).mpr fun z hz ↦ ?_)
  rcases z with ξ | ⟨p', a'⟩ | ⟨v, p', a', k⟩
  · refine ⟨p.length + 1, ?_⟩
    have h1 : ¬ pre (lam ξ) (p.length + 1) <+: p := fun h' ↦ by
      have := h'.length_le
      simp [length_pre] at this
    rintro z hz' (rfl | ⟨v, k, -, rfl⟩)
    · exact h1 hz'
    · exact h1 hz'.2
  · refine ⟨0, ?_⟩
    rintro z (rfl | ⟨v, k, -, rfl⟩)
    · exact hz
    · rintro (h | ⟨v', k', -, h⟩)
      · cases h
      · cases h
        exact hz (.inl rfl)
  · refine ⟨0, ?_⟩
    rintro _ rfl
    exact hz

private theorem isClosed_ext (r : List A) : IsClosed {z : Pt A O W Ξ | Ext lam r z} := by
  refine isOpen_compl_iff.mp ((ht _).mpr fun z hz ↦ ?_)
  rcases z with ξ | ⟨p, a⟩ | ⟨v, p, a, k⟩
  · refine ⟨r.length, fun z hz' h ↦ hz ?_⟩
    rcases z with η | ⟨p, a⟩ | ⟨v, p, a, k⟩
    · exact (show pre (lam η) _ = pre (lam ξ) _ from hz').symm.trans h
    · exact eq_of_prefix hz' h (length_pre _ _)
    · exact eq_of_prefix hz'.2 h (length_pre _ _)
  · refine ⟨0, ?_⟩
    rintro _ (rfl | ⟨v, k, -, rfl⟩)
    · exact hz
    · exact hz
  · refine ⟨0, ?_⟩
    rintro _ rfl
    exact hz

private theorem t2Space (hlam : Injective lam) : T2Space (Pt A O W Ξ) := by
  have key (x y : Pt A O W Ξ) (hxy : x ≠ y) : ∃ U, IsOpen U ∧ IsClosed U ∧
      (x ∈ U ∧ y ∉ U ∨ y ∈ U ∧ x ∉ U) := by
    have hs (v : O) (p : List A) (a : W) (k : ℕ) (z : Pt A O W Ξ) (hz : z ≠ .s v p a k) :
        ∃ U, IsOpen U ∧ IsClosed U ∧ .s v p a k ∈ U ∧ z ∉ U :=
      ⟨_, isOpen_s ht v p a k, isClosed_singleton' ht hlam _, rfl, hz⟩
    have hc (p : List A) (a : W) (z : Pt A O W Ξ) (hz : z ∉ B lam w (.c p a) 0) :
        ∃ U, IsOpen U ∧ IsClosed U ∧ .c p a ∈ U ∧ z ∉ U :=
      ⟨_, isOpen_c ht p a 0, isClosed_c ht p a, .inl rfl, hz⟩
    rcases x with ξ | ⟨p, a⟩ | ⟨v, p, a, k⟩
    · rcases y with η | ⟨p, a⟩ | ⟨v, p, a, k⟩
      · obtain ⟨n, hn⟩ := exists_pre_ne fun h : lam η = lam ξ ↦ hxy (congrArg _ (hlam h).symm)
        refine ⟨_, isOpen_ext ht (pre (lam ξ) n), isClosed_ext ht _, .inl ⟨?_, fun h ↦ hn ?_⟩⟩
        · change pre (lam ξ) _ = _
          rw [length_pre]
        · have h1 : pre (lam η) (pre (lam ξ) n).length = pre (lam ξ) n := h
          rwa [length_pre] at h1
      · obtain ⟨U, h1, h2, h3⟩ := hc p a (.pt ξ) (by rintro (h | ⟨v, k, -, h⟩) <;> cases h)
        exact ⟨U, h1, h2, .inr h3⟩
      · obtain ⟨U, h1, h2, h3⟩ := hs v p a k (.pt ξ) hxy
        exact ⟨U, h1, h2, .inr h3⟩
    · rcases y with η | ⟨p', a'⟩ | ⟨v, p', a', k⟩
      · obtain ⟨U, h1, h2, h3⟩ := hc p a (.pt η) (by rintro (h | ⟨v, k, -, h⟩) <;> cases h)
        exact ⟨U, h1, h2, .inl h3⟩
      · obtain ⟨U, h1, h2, h3⟩ := hc p a (.c p' a') (by
          rintro (h | ⟨v, k, -, h⟩)
          · exact hxy h.symm
          · cases h)
        exact ⟨U, h1, h2, .inl h3⟩
      · obtain ⟨U, h1, h2, h3⟩ := hs v p' a' k (.c p a) hxy
        exact ⟨U, h1, h2, .inr h3⟩
    · obtain ⟨U, h1, h2, h3⟩ := hs v p a k y hxy.symm
      exact ⟨U, h1, h2, .inl h3⟩
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨U, hU, hUc, ⟨hx, hy⟩ | ⟨hy, hx⟩⟩ := key x y hxy
  · exact ⟨U, Uᶜ, hU, hUc.isOpen_compl, hx, hy, disjoint_compl_right⟩
  · exact ⟨Uᶜ, U, hUc.isOpen_compl, hU, hx, hy, disjoint_compl_left⟩

/-! ### The `cs*`-network -/

/-- A sequence that converges to an index is in each of its sets infinitely often. -/
private theorem infinite_near (hlam : Injective lam) {y : ℕ → Pt A O W Ξ} {ξ : Ξ}
    (hy : Tendsto y atTop (𝓝 (.pt ξ))) (m : ℕ) : {i | y i ∈ B lam w (.pt ξ) m}.Infinite := by
  intro hfin
  have hG (n : ℕ) : ∀ᶠ i in atTop, Ext lam (pre (lam ξ) n) (y i) :=
    hy.eventually ((isOpen_ext ht _).mem_nhds (by
      change pre (lam ξ) _ = _
      rw [length_pre]))
  obtain ⟨M, hM⟩ := hfin.bddAbove
  obtain ⟨N₁, hN₁⟩ := eventually_atTop.mp ((hG m).and (eventually_gt_atTop M))
  have hno (i : ℕ) (hi : N₁ ≤ i) : y i ∉ B lam w (.pt ξ) m := fun h ↦
    absurd (hM h) (not_le.mpr (hN₁ i hi).2)
  -- the tail of the sequence is closed
  have hE : IsClosed (y '' Ici N₁) := by
    refine isOpen_compl_iff.mp ((ht _).mpr fun z hz ↦ ?_)
    obtain ⟨n₁, N₂, h1⟩ : ∃ n₁ N₂, ∀ i ≥ N₂, N₁ ≤ i → y i ∉ B lam w z n₁ := by
      rcases z with η | ⟨p, a⟩ | ⟨v, p, a, k⟩
      · by_cases hη : η = ξ
        · subst hη
          exact ⟨m, 0, fun i _ hi ↦ hno i hi⟩
        · obtain ⟨n, hn⟩ := exists_pre_ne fun h : lam η = lam ξ ↦ hη (hlam h)
          obtain ⟨N₂, hN₂⟩ := eventually_atTop.mp (hG n)
          refine ⟨n, N₂, fun i hi _ h ↦ hn ?_⟩
          have h2 := hN₂ i hi
          have h3 : Ext lam (pre (lam η) n) (y i) := Near.ext h
          generalize y i = q at h2 h3
          rcases q with ζ | ⟨p, a⟩ | ⟨v, p, a, k⟩
          · have h4 : pre (lam ζ) _ = _ := h2
            have h5 : pre (lam ζ) _ = _ := h3
            rw [length_pre] at h4 h5
            exact h5.symm.trans h4
          · exact eq_of_prefix h3 h2 (by simp [length_pre])
          · exact eq_of_prefix h3 h2 (by simp [length_pre])
      · obtain ⟨N₂, hN₂⟩ := eventually_atTop.mp (hG (p.length + 1))
        refine ⟨0, N₂, fun i hi _ h ↦ ?_⟩
        have h2 := hN₂ i hi
        have h3 : pre (lam ξ) (p.length + 1) <+: p := by
          rcases h with h | ⟨v, k, -, h⟩
          · rw [h] at h2
            exact h2
          · rw [h] at h2
            exact h2
        have := h3.length_le
        simp [length_pre] at this
      · refine ⟨0, 0, fun i _ hi h ↦ hz ⟨i, hi, h⟩⟩
    have h2 (i : ℕ) : ∃ n, N₁ ≤ i → y i ∉ B lam w z n := by
      by_cases hi : N₁ ≤ i
      · obtain ⟨n, hn⟩ := exists_notMem (w := w) hlam fun h : y i = z ↦ hz ⟨i, hi, h⟩
        exact ⟨n, fun _ ↦ hn⟩
      · exact ⟨0, fun h ↦ absurd h hi⟩
    choose n hn using h2
    obtain ⟨n₂, hn₂⟩ := ((Finset.range N₂).image n).exists_le
    refine ⟨max n₁ n₂, ?_⟩
    rintro _ hx ⟨i, hi, rfl⟩
    rcases le_or_gt N₂ i with h | h
    · exact h1 i h hi (anti z (le_max_left _ _) hx)
    · exact hn i hi (anti z ((hn₂ _ (Finset.mem_image_of_mem n (Finset.mem_range.mpr h))).trans
        (le_max_right _ _)) hx)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hy.eventually (hE.isOpen_compl.mem_nhds (by
    rintro ⟨i, hi, h⟩
    exact hno i hi (h ▸ self_mem _ _))))
  exact hN (max N N₁) (le_max_left _ _) ⟨_, le_max_right N N₁, rfl⟩

variable (lam) in
/-- The indices and the pairs that extend `r`. -/
private def P₁ (r : List A) : Set (Pt A O W Ξ) := {z | match z with
  | .pt η => pre (lam η) r.length = r
  | .c p _ => r <+: p
  | .s _ _ _ _ => False}

variable (lam w) in
/-- The indices and the quadruples that extend `r` and have the first coordinate `v`. -/
private def P₂ (v : O) (r : List A) : Set (Pt A O W Ξ) := {z | match z with
  | .pt η => w η = v ∧ pre (lam η) r.length = r
  | .c _ _ => False
  | .s v' p _ _ => v' = v ∧ r <+: p}

variable (lam w) in
/-- The network. -/
private def network : Set (Set (Pt A O W Ξ)) :=
  (range fun i : O × List A × W × ℕ ↦ {.s i.1 i.2.1 i.2.2.1 i.2.2.2}) ∪
  (range fun i : (List A × W) × ℕ ↦ B lam w (.c i.1.1 i.1.2) i.2) ∪
  range (P₁ lam) ∪ range fun i : O × List A ↦ P₂ lam w i.1 i.2

private theorem isCsStarNetwork (hlam : Injective lam) :
    IsCsStarNetwork (network (W := W) lam w) := by
  intro y z U hy hU hz
  obtain ⟨m, hm⟩ := (ht U).mp hU z hz
  have hopen (h : IsOpen (B lam w z m)) : {i | y i ∈ B lam w z m}.Infinite :=
    (hy.eventually (h.mem_nhds (self_mem z m))).frequently |> Nat.frequently_atTop_iff_infinite.mp
  rcases z with ξ | ⟨p, a⟩ | ⟨v, p, a, k⟩
  · have hlen : (pre (lam ξ) m).length = m := length_pre _ _
    have h1 : {i | y i ∈ B lam w (.pt ξ) m} ⊆
        {i | y i ∈ P₁ lam (pre (lam ξ) m)} ∪ {i | y i ∈ P₂ lam w (w ξ) (pre (lam ξ) m)} := by
      intro i hi
      have hi : Near lam w ξ m (y i) := hi
      simp only [mem_union, mem_ofPred_eq]
      generalize y i = q at hi
      rcases q with ζ | ⟨p, a⟩ | ⟨v, p, a, k⟩
      · refine .inl ?_
        change pre (lam ζ) _ = _
        rw [hlen]
        exact hi
      · exact .inl hi
      · exact .inr hi
    rcases infinite_union.mp ((infinite_near ht hlam hy m).mono h1) with h | h
    · refine ⟨_, .inl (.inr ⟨pre (lam ξ) m, rfl⟩), ?_, Subset.trans ?_ hm, h⟩
      · change pre (lam ξ) _ = _
        rw [hlen]
      · rintro (ζ | ⟨p, a⟩ | ⟨v, p, a, k⟩) hq
        · have h2 : pre (lam ζ) _ = _ := hq
          rw [hlen] at h2
          exact h2
        · exact hq
        · exact hq.elim
    · refine ⟨_, .inr ⟨(w ξ, pre (lam ξ) m), rfl⟩, ⟨rfl, ?_⟩, Subset.trans ?_ hm, h⟩
      · rw [hlen]
      · rintro (ζ | ⟨p, a⟩ | ⟨v, p, a, k⟩) hq
        · have h2 : pre (lam ζ) _ = _ := hq.2
          rw [hlen] at h2
          exact h2
        · exact hq.elim
        · exact hq
  · exact ⟨_, .inl (.inl (.inr ⟨((p, a), m), rfl⟩)), .inl rfl, hm, hopen (isOpen_c ht p a m)⟩
  · exact ⟨_, .inl (.inl (.inl ⟨(v, p, a, k), rfl⟩)), rfl, hm, hopen (isOpen_s ht v p a k)⟩

/-- The traces of a compact set on the finite sequences and pairs. -/
private theorem countable_traces {K : Set (Pt A O W Ξ)}
    (hK : IsCompact K) :
    ∃ (R : Set (List A)) (Q : Set (List A × W)), R.Countable ∧ Q.Countable ∧
      (∀ η, .pt η ∈ K → ∀ m, pre (lam η) m ∈ R) ∧ (∀ p a, .c p a ∈ K → (p, a) ∈ Q) ∧
      ∀ v p a k, .s v p a k ∈ K → (p, a) ∈ Q := by
  classical
  let tag (m : ℕ) : Pt A O W Ξ → List A ⊕ List A × W
    | .pt η => .inl (pre (lam η) m)
    | .c p a => if m ≤ p.length then .inl (p.take m) else .inr (p, a)
    | .s _ p a _ => if m ≤ p.length then .inl (p.take m) else .inr (p, a)
  have hprefix {ξ : Ξ} {m : ℕ} {p : List A} (h : pre (lam ξ) m <+: p) :
      m ≤ p.length ∧ p.take m = pre (lam ξ) m := by
    have h1 := h.length_le
    rw [length_pre] at h1
    refine ⟨h1, ?_⟩
    have h2 := List.prefix_iff_eq_take.mp h
    rw [length_pre] at h2
    exact h2.symm
  have htag (m : ℕ) : (tag m '' K).Finite := finite_image (w := w) ht hK _ fun z ↦ by
    rcases z with ξ | ⟨p, a⟩ | ⟨v, p, a, k⟩
    · refine ⟨m, ?_⟩
      rintro (ζ | ⟨p, a⟩ | ⟨v, p, a, k⟩) hq
      · exact congrArg Sum.inl hq
      · obtain ⟨h1, h2⟩ := hprefix hq
        simp only [tag, h1, ite_true, h2]
      · obtain ⟨h1, h2⟩ := hprefix hq.2
        simp only [tag, h1, ite_true, h2]
    · refine ⟨0, ?_⟩
      rintro _ (rfl | ⟨v, k, -, rfl⟩) <;> rfl
    · refine ⟨0, ?_⟩
      rintro _ rfl
      rfl
  refine ⟨⋃ m, Sum.inl ⁻¹' (tag m '' K), ⋃ m, Sum.inr ⁻¹' (tag m '' K),
    countable_iUnion fun m ↦ ((htag m).preimage Sum.inl_injective.injOn).countable,
    countable_iUnion fun m ↦ ((htag m).preimage Sum.inr_injective.injOn).countable,
    fun η hη m ↦ mem_iUnion.mpr ⟨m, _, hη, rfl⟩, fun p a h ↦ mem_iUnion.mpr
      ⟨p.length + 1, _, h, by simp [tag]⟩, fun v p a k h ↦ mem_iUnion.mpr
      ⟨p.length + 1, _, h, by simp [tag]⟩⟩

private theorem countable_quadruples {K : Set (Pt A O W Ξ)}
    (hK : IsCompact K) : {i : O × List A × W × ℕ | .s i.1 i.2.1 i.2.2.1 i.2.2.2 ∈ K}.Countable := by
  classical
  obtain ⟨-, Q, -, hQ, -, -, hQK⟩ := countable_traces (w := w) ht hK
  let h (p : List A) (a : W) (n : ℕ) : Pt A O W Ξ → Option (O × ℕ)
    | .pt _ => none
    | .c _ _ => none
    | .s v p' a' k => if p' = p ∧ a' = a ∧ k < n then some (v, k) else none
  have hfin (p : List A) (a : W) (n : ℕ) : (h p a n '' K).Finite :=
    finite_image (w := w) ht hK _ fun z ↦ by
      rcases z with ξ | ⟨p', a'⟩ | ⟨v, p', a', k⟩
      · refine ⟨p.length + 1, ?_⟩
        rintro (ζ | ⟨p', a'⟩ | ⟨v, p', a', k⟩) hq
        · rfl
        · rfl
        · refine ite_eq_right ?_
          rintro ⟨rfl, -⟩
          have := hq.2.length_le
          simp [length_pre] at this
      · refine ⟨n, ?_⟩
        rintro _ (rfl | ⟨v, k, hk, rfl⟩)
        · rfl
        · exact ite_eq_right fun h ↦ absurd h.2.2 (not_lt.mpr hk)
      · refine ⟨0, ?_⟩
        rintro _ rfl
        rfl
  refine ((hQ.biUnion fun q _ ↦ countable_iUnion fun n ↦
    ((hfin q.1 q.2 n).preimage (Option.some_injective _).injOn).countable.image
      fun i ↦ (i.1, q.1, q.2, i.2))).mono ?_
  rintro ⟨v, p, a, k⟩ hi
  refine mem_iUnion₂.mpr ⟨(p, a), hQK v p a k hi, mem_iUnion.mpr ⟨k + 1, (v, k),
    ⟨_, hi, ?_⟩, rfl⟩⟩
  exact ite_eq_left ⟨rfl, rfl, k.lt_succ_self⟩

end Topology

private theorem isCompactCountable {T : Type} {lam : Ξ → ℕ → T × O} [LinearOrder O]
    [Uncountable O] (hO : ∀ o : O, (Iic o).Countable)
    [TopologicalSpace (Pt (T × O) O W Ξ)]
    (ht : ∀ U : Set (Pt (T × O) O W Ξ), IsOpen U ↔ ∀ z ∈ U, ∃ n, B lam w z n ⊆ U)
    (hw : ∀ ξ o, (∀ i, (lam ξ i).2 < o) → w ξ ≤ o) :
    IsCompactCountable (network (W := W) lam w) := by
  classical
  intro K hK
  obtain ⟨R, Q, hR, hQ, hRK, hQK, hQK'⟩ := countable_traces (w := w) ht hK
  have hS := countable_quadruples (w := w) ht hK
  -- initial segments of the first members of the pairs
  have hR' : (⋃ q ∈ Q, {r | r <+: q.1}).Countable := hQ.biUnion fun q _ ↦
    ((List.finite_toSet q.1.inits).subset fun v hv ↦ (List.mem_inits v _).mpr hv).countable
  -- the values of `w` on the compact set
  have hV : {v | ∃ η, .pt η ∈ K ∧ w η = v}.Countable := by
    have h1 : (⋃ r ∈ R, {o | ∃ a ∈ r, a.2 = o} : Set O).Countable := hR.biUnion fun r _ ↦
      ((List.finite_toSet r).image Prod.snd).countable
    obtain ⟨o, ho⟩ : ∃ o, ∀ e ∈ (⋃ r ∈ R, {o | ∃ a ∈ r, a.2 = o} : Set O), e < o := by
      by_contra! hcon
      refine not_countable_univ (α := O) ((h1.biUnion fun e _ ↦ hO e).mono fun o _ ↦ ?_)
      obtain ⟨e, he, hoe⟩ := hcon o
      exact mem_iUnion₂.mpr ⟨e, he, hoe⟩
    refine (hO o).mono ?_
    rintro _ ⟨η, hη, rfl⟩
    refine hw η o fun i ↦ ho _ (mem_iUnion₂.mpr ⟨_, hRK η hη (i + 1), lam η i, ?_, rfl⟩)
    exact List.mem_map.mpr ⟨i, List.mem_range.mpr i.lt_succ_self, rfl⟩
  have hV' := hS.image Prod.fst
  refine ((((hS.image fun i ↦ {.s i.1 i.2.1 i.2.2.1 i.2.2.2}).union
    ((hQ.prod (to_countable (univ : Set ℕ))).image fun i ↦ B lam w (.c i.1.1 i.1.2) i.2)).union
    ((hR.union hR').image (P₁ lam))).union
    (((hV.union hV').prod (hR.union hR')).image fun i ↦ P₂ lam w i.1 i.2)).mono ?_
  rintro _ ⟨((⟨⟨v, p, a, k⟩, rfl⟩ | ⟨⟨⟨p, a⟩, n⟩, rfl⟩) | ⟨r, rfl⟩) | ⟨⟨v, r⟩, rfl⟩, z, hz, hzK⟩
  · cases (show z = .s v p a k from hz)
    exact .inl (.inl (.inl ⟨(v, p, a, k), hzK, rfl⟩))
  · refine .inl (.inl (.inr ⟨((p, a), n), ⟨?_, mem_univ _⟩, rfl⟩))
    rcases hz with rfl | ⟨v, k, -, rfl⟩
    · exact hQK p a hzK
    · exact hQK' v p a k hzK
  · refine .inl (.inr ⟨r, ?_, rfl⟩)
    rcases z with η | ⟨p, a⟩ | ⟨v, p, a, k⟩
    · have h1 : pre (lam η) r.length = r := hz
      exact .inl (h1 ▸ hRK η hzK _)
    · exact .inr (mem_iUnion₂.mpr ⟨(p, a), hQK p a hzK, hz⟩)
    · exact hz.elim
  · refine .inr ⟨(v, r), ?_, rfl⟩
    rcases z with η | ⟨p, a⟩ | ⟨v', p, a, k⟩
    · obtain ⟨h1, h2⟩ := hz
      exact ⟨.inl ⟨η, hzK, h1⟩, .inl (h2 ▸ hRK η hzK _)⟩
    · exact hz.elim
    · obtain ⟨rfl, h2⟩ := hz
      exact ⟨.inr ⟨(v', p, a, k), hzK, rfl⟩,
        .inr (mem_iUnion₂.mpr ⟨(p, a), hQK' _ p a k hzK, h2⟩)⟩

/-! ### Point-countable families -/

section Final

variable {T O W : Type}

/-- The indices of the pairs and quadruples. -/
private abbrev Dat (T O W : Type) : Type := (List (T × O) × W) ⊕ (O × List (T × O) × W × ℕ)

/-- The pairs and quadruples as points. -/
private def node : Dat T O W → Pt (T × O) O W (Dat T O W → Set T)
  | .inl i => .c i.1 i.2
  | .inr i => .s i.1 i.2.1 i.2.2.1 i.2.2.2

/-- A code for the trace of a point-countable family. -/
private theorem exists_trace (hT : ℵ₀ ≤ #T) (hD : #(Dat T O W) ≤ #T)
    {𝒬 : Set (Set (Pt (T × O) O W (Dat T O W → Set T)))} (h𝒬 : IsPointCountableSet 𝒬) :
    ∃ ξ : Dat T O W → Set T, (∀ z, (ξ z).Countable) ∧
      ∀ Q ∈ 𝒬, ∀ z, node z ∈ Q → ∃ α, ∀ z', α ∈ ξ z' ↔ node z' ∈ Q := by
  classical
  let J (z : Dat T O W) : Set (Set (Pt (T × O) O W (Dat T O W → Set T))) := {Q ∈ 𝒬 | node z ∈ Q}
  have hTne : Nonempty T := mk_ne_zero_iff.mp (aleph0_pos.trans_le hT).ne'
  have hle : #(⋃ z, J z : Set _) ≤ #T := by
    have h2 : ⨆ z, #(J z) ≤ ℵ₀ := ciSup_le' fun z ↦ (h𝒬 (node z)).le_aleph0
    exact (mk_iUnion_le _).trans ((mul_le_mul' hD h2).trans (mul_eq_left hT hT aleph0_ne_zero).le)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
  let e' (Q : Set (Pt (T × O) O W (Dat T O W → Set T))) : T :=
    if h : Q ∈ ⋃ z, J z then e ⟨Q, h⟩ else Classical.arbitrary T
  have he' {Q Q'} (hQ : Q ∈ ⋃ z, J z) (hQ' : Q' ∈ ⋃ z, J z) (h : e' Q = e' Q') : Q = Q' := by
    simp only [e', hQ, hQ', dite_true] at h
    exact congrArg Subtype.val (e.injective h)
  refine ⟨fun z ↦ e' '' J z, fun z ↦ (h𝒬 (node z)).image _, fun Q hQ z hz ↦ ⟨e' Q, fun z' ↦ ?_⟩⟩
  constructor
  · rintro ⟨Q', hQ', h⟩
    rw [← he' (mem_iUnion.mpr ⟨z', hQ'⟩) (mem_iUnion.mpr ⟨z, hQ, hz⟩) h]
    exact hQ'.2
  · exact fun h ↦ ⟨Q, ⟨hQ, h⟩, rfl⟩

variable {Ξ : Type} {lam : Ξ → ℕ → T × O} {w : Ξ → O} [TopologicalSpace (Pt (T × O) O W Ξ)]
  (ht : ∀ U : Set (Pt (T × O) O W Ξ), IsOpen U ↔ ∀ z ∈ U, ∃ n, B lam w z n ⊆ U)

include ht

private theorem tendsto_s (v : O) (p : List (T × O)) (a : W) :
    Tendsto (fun k ↦ (.s v p a k : Pt (T × O) O W Ξ)) atTop (𝓝 (.c p a)) :=
  tendsto_of_mem ht fun n ↦ .inr ⟨v, n, le_rfl, rfl⟩

/-- The compact set at which the family fails. -/
private theorem isCompact_fan (ξ : Ξ) (a : ℕ → W) :
    IsCompact (insert (.pt ξ) (⋃ j, insert (.c (pre (lam ξ) j) (a j))
      (range fun k ↦ .s (w ξ) (pre (lam ξ) j) (a j) k)) : Set (Pt (T × O) O W Ξ)) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hKU ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hKU (mem_insert _ _))
  obtain ⟨m, hm⟩ := (ht _).mp (hU i) _ hi
  obtain ⟨t, htU⟩ := ((finite_Iio m).isCompact_biUnion fun j _ ↦
    (tendsto_s ht (w ξ) (pre (lam ξ) j) (a j)).isCompact_insert_range).elim_finite_subcover U hU
      ((iUnion₂_subset fun j _ ↦ (subset_iUnion _ j).trans (subset_insert _ _)).trans hKU)
  refine ⟨insert i t, ?_⟩
  rintro z (rfl | hz)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp hz
    rcases lt_or_ge j m with h | h
    · obtain ⟨i', hi', hz'⟩ := mem_iUnion₂.mp (htU (mem_iUnion₂.mpr ⟨j, h, hj⟩))
      exact mem_iUnion₂.mpr ⟨i', Finset.mem_insert_of_mem hi', hz'⟩
    · refine mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hm ?_⟩
      rcases hj with rfl | ⟨k, rfl⟩
      · exact pre_prefix (lam ξ) h
      · exact ⟨rfl, pre_prefix (lam ξ) h⟩

/-- A family of quadruples with different third coordinates over initial segments of `lam ξ`, and
with first coordinates different from `w ξ`, is closed. -/
private theorem isClosed_quadruples (hlam : Injective lam) {ξ : Ξ} {ι : Type} {v : ι → O}
    {j k : ι → ℕ} {b : ι → W} (hv : ∀ τ, v τ ≠ w ξ) (hb : Injective b) :
    IsClosed (range fun τ ↦ (.s (v τ) (pre (lam ξ) (j τ)) (b τ) (k τ) : Pt (T × O) O W Ξ)) := by
  refine isOpen_compl_iff.mp ((ht _).mpr fun z hz ↦ ?_)
  rcases z with η | ⟨p, a⟩ | ⟨v', p, a, k'⟩
  · by_cases hη : η = ξ
    · subst hη
      refine ⟨0, ?_⟩
      rintro _ h ⟨τ, rfl⟩
      exact hv τ h.1
    · obtain ⟨n, hn⟩ := exists_pre_ne fun h : lam η = lam ξ ↦ hη (hlam h)
      refine ⟨n, ?_⟩
      rintro _ h ⟨τ, rfl⟩
      have h1 : pre (lam η) n <+: pre (lam ξ) (j τ) := h.2
      have h2 : n ≤ j τ := by simpa [length_pre] using h1.length_le
      exact hn (eq_of_prefix h1 (pre_prefix _ h2) (by simp [length_pre]))
  · by_cases h : ∃ τ, b τ = a
    · obtain ⟨τ, rfl⟩ := h
      refine ⟨k τ + 1, ?_⟩
      rintro z (rfl | ⟨v', k', hk', rfl⟩) ⟨σ, hσ⟩
      · cases hσ
      · obtain ⟨-, -, h1, h2⟩ := Pt.s.inj hσ
        rw [hb h1] at h2
        omega
    · refine ⟨0, ?_⟩
      rintro z (rfl | ⟨v', k', hk', rfl⟩) ⟨σ, hσ⟩
      · cases hσ
      · exact h ⟨σ, (Pt.s.inj hσ).2.2.1⟩
  · refine ⟨0, ?_⟩
    rintro _ rfl
    exact hz

/-- The failure of a point-countable family at an index with a suitable property. -/
private theorem not_isCfpNetwork (hlam : Injective lam) {𝒬 : Set (Set (Pt (T × O) O W Ξ))}
    (h𝒬 : IsPointCountableSet 𝒬) (ξ : Ξ) (a : ℕ → W)
    (h : ∀ Q ∈ 𝒬, ∀ j j', j < j' → ∀ k, .c (pre (lam ξ) j) (a j) ∈ Q →
      .s (w ξ) (pre (lam ξ) j') (a j') k ∈ Q →
        {v | {b | .s v (pre (lam ξ) j') b k ∈ Q}.Infinite}.Infinite) : ¬ IsCfpNetwork 𝒬 := by
  intro hcfp
  let J : Set (Set (Pt (T × O) O W Ξ) × ℕ × ℕ) := {τ | τ.1 ∈ 𝒬 ∧ ∃ j < τ.2.1,
    .c (pre (lam ξ) j) (a j) ∈ τ.1 ∧ .s (w ξ) (pre (lam ξ) τ.2.1) (a τ.2.1) τ.2.2 ∈ τ.1}
  have hJ : J.Countable := by
    refine ((countable_iUnion fun j ↦ h𝒬 (.c (pre (lam ξ) j) (a j))).prod
      (to_countable (univ : Set (ℕ × ℕ)))).mono ?_
    rintro ⟨Q, j', k⟩ ⟨hQ, j, -, hj, -⟩
    exact ⟨mem_iUnion.mpr ⟨j, hQ, hj⟩, mem_univ _⟩
  have := hJ.to_subtype
  have h1 (τ : J) : ∃ v, v ≠ w ξ ∧
      {b | .s v (pre (lam ξ) τ.val.2.1) b τ.val.2.2 ∈ τ.val.1}.Infinite := by
    obtain ⟨⟨Q, j', k⟩, hQ, j, hj, hc, hs⟩ := τ
    obtain ⟨v, hv, hvn⟩ := (h Q hQ j j' hj k hc hs).exists_notMem_finset {w ξ}
    exact ⟨v, fun h' ↦ hvn (Finset.mem_singleton.mpr h'), hv⟩
  choose v hv hvQ using h1
  obtain ⟨b, hb, hbQ⟩ := exists_injective_choice hvQ
  have hE := isClosed_quadruples ht hlam (j := fun τ : J ↦ τ.val.2.1) (k := fun τ ↦ τ.val.2.2) hv hb
  obtain ⟨n, P, F, hPF, hKF⟩ := hcfp _ _ (isCompact_fan ht ξ a) hE.isOpen_compl (by
    rintro _ hz ⟨τ, rfl⟩
    rcases hz with hz | hz
    · cases hz
    · obtain ⟨j, hz | ⟨k, hz⟩⟩ := mem_iUnion.mp hz
      · cases hz
      · exact hv τ (Pt.s.inj hz).1.symm)
  have h2 (j : ℕ) : ∃ i, {k | .s (w ξ) (pre (lam ξ) j) (a j) k ∈ F i}.Infinite := by
    by_contra! hcon
    refine infinite_univ (α := ℕ) ((finite_iUnion hcon).subset fun k _ ↦ ?_)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hKF (.inr (mem_iUnion.mpr ⟨j, .inr ⟨k, rfl⟩⟩)))
    exact mem_iUnion.mpr ⟨i, hi⟩
  choose i hi using h2
  have h3 (j : ℕ) : .c (pre (lam ξ) j) (a j) ∈ F (i j) :=
    (hPF (i j)).2.2.1.mem_of_frequently_of_tendsto
      (Nat.frequently_atTop_iff_infinite.mpr (hi j)) (tendsto_s ht _ _ _)
  have key (j j' : ℕ) (hj : j < j') (hij : i j = i j') : False := by
    obtain ⟨k, hk⟩ := (hi j').nonempty
    have h4 : .c (pre (lam ξ) j) (a j) ∈ P (i j') := ((hPF _).2.2.2 (hij ▸ h3 j)).2
    let τ : J := ⟨(P (i j'), j', k), (hPF _).1, j, hj, h4, ((hPF _).2.2.2 hk).2⟩
    exact (hPF (i j')).2.1 (hbQ τ) ⟨τ, rfl⟩
  obtain ⟨j, j', hne, hij⟩ := Finite.exists_ne_map_eq_of_infinite i
  rcases hne.lt_or_gt with hl | hl
  · exact key j j' hl hij
  · exact key j' j hl hij.symm

end Final

/-- A set `T` with `2 ^ |T| ≤ |T| ^ ℵ₀`, and a set `W` of cardinality greater than `ℵ₁`. -/
private theorem exists_sets : ∃ W T : Type, ℵ₁ < #W ∧ #W ≤ #T ∧
    ∃ f : Set T → ℕ → T, Injective f := by
  let K : ℕ → Type := fun n ↦ Nat.rec (ℵ_ 2 : Cardinal.{0}).out (fun _ B ↦ Set B) n
  have hW : ℵ₁ < #(ℵ_ 2 : Cardinal.{0}).out := by
    rw [mk_out]
    exact aleph_lt_aleph.mpr one_lt_two
  refine ⟨(ℵ_ 2 : Cardinal.{0}).out, Σ n, K n, hW,
    mk_le_of_injective (f := fun w ↦ (⟨0, w⟩ : Σ n, K n)) fun v w h ↦ ?_,
    fun S n ↦ ⟨n + 1, ({a : K n | ⟨n, a⟩ ∈ S} : Set (K n))⟩, fun S S' h ↦ ?_⟩
  · cases h
    rfl
  · ext ⟨n, a⟩
    have h1 := congrFun h n
    have h2 : ({a : K n | ⟨n, a⟩ ∈ S} : Set (K n)) = {a : K n | ⟨n, a⟩ ∈ S'} :=
      eq_of_heq (Sigma.mk.inj h1).2
    exact Set.ext_iff.mp h2 a

private theorem mk_dat_le {T O W : Type} (hT : ℵ₀ ≤ #T) (hO : #O ≤ #T) (hW : #W ≤ #T) :
    #(Dat T O W) ≤ #T := by
  have h2 := mul_eq_self hT
  have h1 : #(List (T × O)) ≤ #T := by
    refine (mk_list_le_max _).trans (max_le hT ?_)
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' le_rfl hO).trans h2.le
  simp only [Dat, mk_sum, mk_prod, lift_id, mk_nat]
  refine add_le_of_le hT ((mul_le_mul' h1 hW).trans h2.le) ?_
  refine (mul_le_mul' hO ((mul_le_mul' h1 ((mul_le_mul' hW hT).trans h2.le)).trans h2.le)).trans
    h2.le

/-- A Hausdorff sequential space with a compact-countable `cs*`-network need not have a
point-countable `cfp`-network (catalogue problem TBE-OP-4137). -/
public theorem op4137 : ¬ LinZhangSequentialCompactCountableCsStarHasPointCountableCfp := by
  classical
  intro H
  obtain ⟨W, T, hW, hWT, f, hf⟩ := exists_sets
  obtain ⟨O, hOc⟩ : ∃ O : Type, #O = ℵ₁ := ⟨_, mk_out _⟩
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt O
  have hO (o : O) : (Iic o).Countable := by
    have h1 : (Iio o).Countable :=
      le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp ((mk_Iio_lt o hord).trans_eq hOc))
    rw [← insert_Iio]
    exact h1.insert o
  have : Uncountable O := aleph0_lt_mk_iff.mp (hOc ▸ aleph0_lt_aleph_one)
  have hOT : #O ≤ #T := hOc.le.trans (hW.le.trans hWT)
  have hT : ℵ₀ ≤ #T := aleph0_lt_aleph_one.le.trans (hW.le.trans hWT)
  have hD := mk_dat_le hT hOT hWT
  -- the first coordinates determine the index
  obtain ⟨c, hc⟩ : ∃ c : (Dat T O W → Set T) → ℕ → T, Injective c := by
    have hle : #(Dat T O W × T) ≤ #T := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' hD le_rfl).trans (mul_eq_self hT).le
    obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
    refine ⟨fun q ↦ f (e '' {p | p.2 ∈ q p.1}), fun q q' h ↦ funext fun l ↦ ?_⟩
    have h1 := image_injective.mpr e.injective (hf h)
    ext α
    exact Set.ext_iff.mp h1 (l, α)
  -- the choice of the sequences
  have hch (ξ : Dat T O W → Set T) : ∃ (a : ℕ → W) (β : ℕ → O), (∀ z, (ξ z).Countable) →
      ∀ δ ∉ range β, ∀ j j', j < j' → ∀ p p' : List (T × O),
      (∀ b ∈ p, b ∈ range (c ξ) ×ˢ range β) → (∀ b ∈ p', b ∈ range (c ξ) ×ˢ range β) → ∀ k,
        ∀ α ∈ ξ (.inl (p, a j)), α ∈ ξ (.inr (δ, p', a j', k)) →
          {v | {b | α ∈ ξ (.inr (v, p', b, k))}.Infinite}.Infinite := by
    by_cases hξ : ∀ z, (ξ z).Countable
    · obtain ⟨a, β, h⟩ := exists_choice (fun p a ↦ ξ (.inl (p, a)))
        (fun v p a k ↦ ξ (.inr (v, p, a, k))) hOc.le hW (fun p a ↦ hξ _) (c ξ)
      exact ⟨a, β, fun _ ↦ h⟩
    · have : Nonempty W := mk_ne_zero_iff.mp ((aleph0_pos.trans aleph0_lt_aleph_one).trans hW).ne'
      exact ⟨fun _ ↦ Classical.arbitrary W, fun _ ↦ Classical.arbitrary O, fun h ↦ absurd h hξ⟩
  choose a β hch using hch
  have hw (ξ : Dat T O W → Set T) : ∃ o, (∀ i, β ξ i < o) ∧ ∀ o', (∀ i, β ξ i < o') → o ≤ o' := by
    have hne : {o | ∀ i, β ξ i < o}.Nonempty := by
      by_contra hcon
      refine not_countable_univ (α := O) ((countable_iUnion fun i ↦ hO (β ξ i)).mono fun o _ ↦ ?_)
      by_contra h
      exact hcon ⟨o, fun i ↦ not_le.mp fun h' ↦ h (mem_iUnion.mpr ⟨i, h'⟩)⟩
    exact ⟨wellFounded_lt.min _ hne, wellFounded_lt.min_mem _ hne,
      fun o' ho' ↦ not_lt.mp (wellFounded_lt.not_lt_min _ ho')⟩
  choose w hw hwm using hw
  let lam : (Dat T O W → Set T) → ℕ → T × O := fun ξ i ↦ (c ξ i, β ξ i)
  have hlam : Injective lam := fun ξ ξ' h ↦ hc (funext fun i ↦ congrArg Prod.fst (congrFun h i))
  let t : TopologicalSpace (Pt (T × O) O W (Dat T O W → Set T)) :=
    { IsOpen := fun U ↦ ∀ z ∈ U, ∃ n, B lam w z n ⊆ U
      isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
      isOpen_inter := fun U V hU hV z hz ↦ by
        obtain ⟨m, hm⟩ := hU z hz.1
        obtain ⟨n, hn⟩ := hV z hz.2
        exact ⟨max m n, fun y hy ↦ ⟨hm (anti z (le_max_left m n) hy),
          hn (anti z (le_max_right m n) hy)⟩⟩
      isOpen_sUnion := fun 𝒰 h𝒰 z ⟨U, hU, hz⟩ ↦ by
        obtain ⟨n, hn⟩ := h𝒰 U hU z hz
        exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩ }
  have ht (U : Set (Pt (T × O) O W (Dat T O W → Set T))) :
      IsOpen U ↔ ∀ z ∈ U, ∃ n, B lam w z n ⊆ U := Iff.rfl
  have := t2Space ht hlam
  have := sequentialSpace ht
  obtain ⟨𝒬, h𝒬, hcfp⟩ := H _ ⟨network lam w, isCompactCountable hO ht hwm, isCsStarNetwork ht hlam⟩
  obtain ⟨ξ, hξ, hξ𝒬⟩ := exists_trace hT hD h𝒬
  have hmem (j : ℕ) : ∀ b ∈ pre (lam ξ) j, b ∈ range (c ξ) ×ˢ range (β ξ) := by
    intro b hb
    obtain ⟨i, -, rfl⟩ := List.mem_map.mp hb
    exact ⟨mem_range_self i, mem_range_self i⟩
  refine not_isCfpNetwork ht hlam h𝒬 ξ (a ξ) (fun Q hQ j j' hj k hc hs ↦ ?_) hcfp
  obtain ⟨α, hα⟩ := hξ𝒬 Q hQ (.inl (pre (lam ξ) j, a ξ j)) hc
  have h1 := hch ξ hξ (w ξ) (by
    rintro ⟨i, hi⟩
    exact (hw ξ i).ne hi) j j' hj _ _ (hmem j) (hmem j') k α ((hα _).mpr hc) ((hα _).mpr hs)
  simp only [hα] at h1
  exact h1

end TopologyByExample.OpenProblems.Resolved.CfpSpace
