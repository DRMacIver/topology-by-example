/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.TreeFans
import TopologyByExample.OpenProblems.Resolved.NbhdSystem
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Data.Set.Finite.Lattice

/-!
# A pseudocompact noncompact space with a weakly uniform base

There is a zero-dimensional Hausdorff pseudocompact space with a weakly uniform base that is not
compact. This answers negatively a question of Peregudov (Oxford 2000, Problem 3). The answer
is due to Good, Knight and Mohamad (*On the metrizability of spaces with a sharp base*, Topology
Appl. 125 (2002); erratum, 143 (2004)); the construction here is a variant of theirs.

The points are the infinite sequences in a set of size `𝔠` and the fans of the family constructed
in `TreeFans`. A finite sequence `t` determines the set `E t` of all infinite sequences and
all roots of fans that extend `t`. The sets `E t` and the sets consisting of a fan and of `E t` for
all but finitely many of its nodes `t` form the base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TreeFans

open PearlTopologyProceedings2

variable {K ι : Type}

/-- The initial segment of length `n`. -/
private def pre (z : ℕ → K) (n : ℕ) : List K := (List.range n).map z

private theorem length_pre (z : ℕ → K) (n : ℕ) : (pre z n).length = n := by simp [pre]

private theorem take_pre (z : ℕ → K) (m n : ℕ) : (pre z n).take m = pre z (min m n) := by
  rw [pre, ← List.map_take, List.take_range, pre]

private theorem pre_prefix (z : ℕ → K) {m n : ℕ} (h : m ≤ n) : pre z m <+: pre z n := by
  rw [List.prefix_iff_eq_take, take_pre, length_pre, min_eq_left h]

private theorem pre_eq {y z : ℕ → K} {m n : ℕ} (h : pre y m = pre z n) :
    m = n ∧ ∀ i < m, y i = z i := by
  have h1 : m = n := by rw [← length_pre y m, h, length_pre]
  subst h1
  refine ⟨rfl, fun i hi ↦ ?_⟩
  have h2 := congrArg (fun l ↦ l[i]?) h
  simpa [pre, hi] using h2

variable (T : ι → Fan K)

/-- The finite sequence `t` is an initial segment of the point. -/
private def Pre (t : List K) : (ℕ → K) ⊕ ι → Prop
  | .inl z => ∃ n, t = pre z n
  | .inr γ => t <+: (T γ).root

variable {T}

private theorem Pre.mono {s t : List K} (h : s <+: t) : ∀ {p}, Pre T t p → Pre T s p
  | .inl z, ⟨n, hn⟩ => ⟨min s.length n, by
      rw [← take_pre, ← hn]
      exact List.prefix_iff_eq_take.mp h⟩
  | .inr _, ht => h.trans ht

private theorem Pre.compat {s t : List K} : ∀ {p}, Pre T s p → Pre T t p → s <+: t ∨ t <+: s
  | .inl z, ⟨m, hm⟩, ⟨n, hn⟩ => by
    subst hm hn
    exact (le_total m n).imp (pre_prefix z) (pre_prefix z)
  | .inr _, hs, ht => List.prefix_or_prefix_of_prefix hs ht

private theorem exists_pre [Nonempty K] (t : List K) : ∃ z : ℕ → K, Pre T t (.inl z) := by
  refine ⟨fun i ↦ t.getD i (Classical.arbitrary K), t.length, ?_⟩
  refine List.ext_getElem (length_pre _ _).symm fun i h1 h2 ↦ ?_
  simp [pre, h1]

private theorem finite_common {p q : (ℕ → K) ⊕ ι} (h : p ≠ q) :
    {t | Pre T t p ∧ Pre T t q}.Finite := by
  have hroot (γ : ι) : {t | t <+: (T γ).root}.Finite :=
    (List.finite_toSet (T γ).root.inits).subset fun v hv ↦ (List.mem_inits v _).mpr hv
  rcases p with x | γ
  · rcases q with y | γ
    · have hxy : x ≠ y := fun h' ↦ h (congrArg _ h')
      obtain ⟨i, hi⟩ := Function.ne_iff.mp hxy
      refine ((finite_Iic i).image (pre x)).subset ?_
      rintro _ ⟨⟨n, rfl⟩, m, hm⟩
      exact ⟨n, not_lt.mp fun hlt ↦ hi ((pre_eq hm).2 i hlt), rfl⟩
    · exact (hroot γ).subset fun t ht ↦ ht.2
  · exact (hroot γ).subset fun t ht ↦ ht.1

/-! ### The basic sets -/

variable (T) in
private def E (t : List K) : Set ((ℕ → K) ⊕ ι) := {p | Pre T t p}

variable (T) in
private def N (γ : ι) (n : ℕ) : Set ((ℕ → K) ⊕ ι) :=
  {p | p = .inr γ ∨ ∃ k ≥ n, Pre T ((T γ).node k) p}

variable (T) in
private def g (n : ℕ) : (ℕ → K) ⊕ ι → Set ((ℕ → K) ⊕ ι)
  | .inl z => E T (pre z n)
  | .inr γ => N T γ n

private theorem anti_N (γ : ι) : Antitone (N T γ) := by
  rintro m n hmn p (h | ⟨k, hk, h⟩)
  · exact .inl h
  · exact .inr ⟨k, hmn.trans hk, h⟩

private theorem anti_g : ∀ p, Antitone fun n ↦ g T n p
  | .inl z => fun _ _ hmn _ hp ↦ Pre.mono (pre_prefix z hmn) hp
  | .inr γ => anti_N γ

private theorem nbhd_E {t : List K} : ∀ {w}, w ∈ E T t → ∃ k, g T k w ⊆ E T t
  | .inl z, ⟨n, hn⟩ => ⟨n, by rw [hn]; exact Subset.rfl⟩
  | .inr γ, (h : t <+: _) => ⟨0, by
      rintro p (rfl | ⟨k, -, hk⟩)
      · exact h
      · exact Pre.mono (h.trans ((T γ).root_prefix k)) hk⟩

private theorem nbhd_g (n : ℕ) : ∀ z, ∀ w ∈ g T n z, ∃ k, g T k w ⊆ g T n z
  | .inl _, _, hw => nbhd_E hw
  | .inr γ, w, hw => by
    rcases hw with rfl | ⟨k, hk, h⟩
    · exact ⟨n, Subset.rfl⟩
    · obtain ⟨m, hm⟩ := nbhd_E (T := T) h
      exact ⟨m, hm.trans fun p hp ↦ .inr ⟨k, hk, hp⟩⟩

private theorem exists_notMem_N {γ : ι} {p : (ℕ → K) ⊕ ι} (hp : p ≠ .inr γ) :
    ∃ n, p ∉ N T γ n := by
  by_cases h : ∃ k, Pre T ((T γ).node k) p
  · obtain ⟨k, hk⟩ := h
    refine ⟨k + 1, ?_⟩
    rintro (h | ⟨j, hj, h⟩)
    · exact hp h
    · have : j = k := (h.compat hk).elim (T γ).node_injective
        fun h ↦ ((T γ).node_injective h).symm
      omega
  · refine ⟨0, ?_⟩
    rintro (h' | ⟨j, -, h'⟩)
    · exact hp h'
    · exact h ⟨j, h'⟩

variable (T) in
private def system : NbhdSystem ((ℕ → K) ⊕ ι) where
  g := g T
  self n p := match p with
    | .inl _ => ⟨n, rfl⟩
    | .inr _ => .inl rfl
  anti := anti_g
  nbhd := nbhd_g

/-! ### Separation -/

private theorem sep_E {t : List K} : ∀ {w}, w ∉ E T t → ∃ k, Disjoint (g T k w) (E T t)
  | .inl z, hw => by
    refine ⟨t.length, disjoint_left.mpr fun p hp ht ↦ hw ⟨t.length, ?_⟩⟩
    rcases Pre.compat (T := T) hp ht with h | h
    · exact (h.eq_of_length (length_pre _ _)).symm
    · exact h.eq_of_length (length_pre _ _).symm
  | .inr γ, hw => by
    by_cases h : ∃ k, (T γ).node k <+: t ∨ t <+: (T γ).node k
    · obtain ⟨k, hk⟩ := h
      refine ⟨k + 1, disjoint_left.mpr ?_⟩
      rintro p (rfl | ⟨j, hj, h⟩) ht
      · exact hw ht
      · have : j = k := (T γ).eq_of_prefix hw (h.compat ht) hk
        omega
    · refine ⟨0, disjoint_left.mpr ?_⟩
      rintro p (rfl | ⟨j, hj, h'⟩) ht
      · exact hw ht
      · exact h ⟨j, h'.compat ht⟩

section Order

variable [LinearOrder ι] (hT : ∀ α γ, α < γ → Rel (T α) (T γ))

include hT

private theorem compat_unique {α γ : ι} (hne : γ ≠ α) {n : ℕ}
    (hn : ∀ j ≥ n, ¬ (T α).node j <+: (T γ).root) :
    ∃ k₀, ∀ k, ∀ j ≥ n, ((T γ).node k <+: (T α).node j ∨ (T α).node j <+: (T γ).node k) →
      k = k₀ := by
  by_cases hex : ∃ k, ∃ j ≥ n, (T γ).node k <+: (T α).node j ∨ (T α).node j <+: (T γ).node k
  swap
  · exact ⟨0, fun k j hj h ↦ absurd ⟨k, j, hj, h⟩ hex⟩
  obtain ⟨k₀, j₀, hj₀, h₀⟩ := hex
  refine ⟨k₀, fun k j hj h ↦ ?_⟩
  rcases hne.lt_or_gt with hlt | hlt
  · have hR := hT _ _ hlt
    replace h := h.resolve_right (hR.1 _ _)
    replace h₀ := h₀.resolve_right (hR.1 _ _)
    by_cases hr : ∀ l, ¬ (T γ).node l <+: (T α).root
    · exact (hR.2 hr _ _ _ _ h h₀).2
    · obtain ⟨l, hl⟩ := not_forall_not.mp hr
      have key {k j : ℕ} (h : (T γ).node k <+: (T α).node j) : k = l :=
        (List.prefix_or_prefix_of_prefix h (hl.trans ((T α).root_prefix j))).elim
          (T γ).node_injective fun h ↦ ((T γ).node_injective h).symm
      exact (key h).trans (key h₀).symm
  · have hR := hT _ _ hlt
    replace h := h.resolve_left (hR.1 _ _)
    replace h₀ := h₀.resolve_left (hR.1 _ _)
    by_cases hr : ∀ l, ¬ (T α).node l <+: (T γ).root
    · exact (hR.2 hr _ _ _ _ h h₀).1
    · obtain ⟨l, hl⟩ := not_forall_not.mp hr
      have hjl : j = l :=
        (List.prefix_or_prefix_of_prefix h (hl.trans ((T γ).root_prefix k))).elim
          (T α).node_injective fun h ↦ ((T α).node_injective h).symm
      exact absurd hl (hn l (hjl ▸ hj))

private theorem sep_N {α : ι} {n : ℕ} : ∀ {w}, w ∉ N T α n → ∃ k, Disjoint (g T k w) (N T α n)
  | .inl z, hw => by
    let m := (T α).root.length + 1
    have hu : ¬ pre z m <+: (T α).root := fun h ↦ by
      have := h.length_le
      rw [length_pre] at this
      omega
    by_cases h : ∃ j ≥ n, (T α).node j <+: pre z m ∨ pre z m <+: (T α).node j
    · obtain ⟨j, hj, hjm⟩ := h
      obtain ⟨k, hk⟩ := sep_E (T := T) (t := (T α).node j) (w := .inl z)
        fun h ↦ hw (.inr ⟨j, hj, h⟩)
      refine ⟨max k m, disjoint_left.mpr ?_⟩
      rintro p hp (rfl | ⟨i, hi, h⟩)
      · exact hu (anti_g (T := T) (.inl z) (le_max_right k m) hp)
      · have hpm : Pre T (pre z m) p := anti_g (T := T) (.inl z) (le_max_right k m) hp
        have : i = j := (T α).eq_of_prefix hu (h.compat hpm) hjm
        subst this
        exact disjoint_left.mp hk (anti_g (T := T) (.inl z) (le_max_left k m) hp) h
    · refine ⟨m, disjoint_left.mpr ?_⟩
      rintro p hp (rfl | ⟨i, hi, h'⟩)
      · exact hu hp
      · exact h ⟨i, hi, h'.compat hp⟩
  | .inr γ, hw => by
    have hne : γ ≠ α := fun h ↦ hw (.inl (h ▸ rfl))
    obtain ⟨k₀, hk₀⟩ := compat_unique hT hne (n := n) fun j hj h ↦ hw (.inr ⟨j, hj, h⟩)
    refine ⟨k₀ + 1, disjoint_left.mpr ?_⟩
    rintro p (rfl | ⟨k, hk, h⟩) hp
    · exact hw hp
    · have : k = k₀ := by
        rcases hp with rfl | ⟨j, hj, h'⟩
        · exact hk₀ k n le_rfl (.inl (List.IsPrefix.trans h ((T α).root_prefix n)))
        · exact hk₀ k j hj (h.compat h')
      omega

private theorem sep_g (n : ℕ) : ∀ z, ∀ w ∉ (system T).g n z, ∃ k,
    Disjoint ((system T).g k w) ((system T).g n z)
  | .inl _, _, hw => sep_E hw
  | .inr _, _, hw => sep_N hT hw

/-! ### The weakly uniform base -/

private theorem finite_fans {p q : (ℕ → K) ⊕ ι} (h : p ≠ q) :
    {γ | p ∈ N T γ 0 ∧ q ∈ N T γ 0}.Finite := by
  classical
  let W : Set (List K) := {t | Pre T t p ∧ Pre T t q}
  have hnode {α γ : ι} {j k : ℕ} (h : (T α).node j = (T γ).node k) : α = γ := by
    rcases lt_trichotomy α γ with hl | hl | hl
    · exact absurd (h ▸ List.prefix_rfl) ((hT _ _ hl).1 k j)
    · exact hl
    · exact absurd (h ▸ List.prefix_rfl) ((hT _ _ hl).1 j k)
  have h1 : {γ | ∃ k, (T γ).node k ∈ W}.Finite := by
    have h2 (γ : ι) : ∃ k, (∃ k, (T γ).node k ∈ W) → (T γ).node k ∈ W := by
      by_cases hγ : ∃ k, (T γ).node k ∈ W
      · exact ⟨hγ.choose, fun _ ↦ hγ.choose_spec⟩
      · exact ⟨0, fun h ↦ absurd h hγ⟩
    choose k hk using h2
    exact Set.Finite.of_injOn (f := fun γ ↦ (T γ).node (k γ)) (fun γ hγ ↦ hk γ hγ)
      (fun α _ γ _ h ↦ hnode h) (finite_common h)
  have h3 (r : (ℕ → K) ⊕ ι) : {γ | r = .inr γ}.Finite :=
    Set.Subsingleton.finite fun α hα γ hγ ↦ Sum.inr_injective (hα.symm.trans hγ)
  let R : Set ι := {γ | (∃ k, Pre T ((T γ).node k) p) ∧ (∃ k, Pre T ((T γ).node k) q) ∧
    ∀ k, (T γ).node k ∉ W}
  have h4 : R.Finite := by
    refine Set.Subsingleton.finite ?_
    have key {α γ : ι} (hα : α ∈ R) (hγ : γ ∈ R) (hlt : α < γ) : False := by
      obtain ⟨⟨i, hi⟩, ⟨j, hj⟩, hαW⟩ := hα
      obtain ⟨⟨k, hk⟩, ⟨l, hl⟩, -⟩ := hγ
      have hR := hT _ _ hlt
      have h5 := (hR.2 (fun m hm ↦ hαW m ⟨Pre.mono (hm.trans ((T γ).root_prefix k)) hk,
        Pre.mono (hm.trans ((T γ).root_prefix l)) hl⟩) _ _ _ _
        ((hi.compat hk).resolve_right (hR.1 _ _)) ((hj.compat hl).resolve_right (hR.1 _ _))).2
      exact hαW i ⟨hi, h5 ▸ hj⟩
    intro α hα γ hγ
    rcases lt_trichotomy α γ with hl | hl | hl
    · exact (key hα hγ hl).elim
    · exact hl
    · exact (key hγ hα hl).elim
  refine (((h3 p).union (h3 q)).union (h1.union h4)).subset ?_
  rintro γ ⟨hp | ⟨i, -, hi⟩, hq | ⟨j, -, hj⟩⟩
  · exact .inl (.inl hp)
  · exact .inl (.inl hp)
  · exact .inl (.inr hq)
  · by_cases hW : ∃ k, (T γ).node k ∈ W
    · exact .inr (.inl hW)
    · exact .inr (.inr ⟨⟨i, hi⟩, ⟨j, hj⟩, not_exists.mp hW⟩)

private theorem finite_base {p q : (ℕ → K) ⊕ ι} (h : p ≠ q) :
    {B ∈ {U | ∃ n z, U = (system T).g n z} | p ∈ B ∧ q ∈ B}.Finite := by
  have h1 (γ : ι) : {n | p ∈ N T γ n ∧ q ∈ N T γ n}.Finite := by
    have h2 {r : (ℕ → K) ⊕ ι} (hr : r ≠ .inr γ) : {n | r ∈ N T γ n}.Finite := by
      obtain ⟨n, hn⟩ := exists_notMem_N hr
      exact (finite_Iio n).subset fun m hm ↦ not_le.mp fun hnm ↦ hn (anti_N γ hnm hm)
    by_cases hp : p = .inr γ
    · exact (h2 (hp ▸ h.symm)).subset fun n hn ↦ hn.2
    · exact (h2 hp).subset fun n hn ↦ hn.1
  refine (((finite_common (T := T) h).image (E T)).union
    ((finite_fans hT h).biUnion fun γ _ ↦ (h1 γ).image (N T γ))).subset ?_
  rintro _ ⟨⟨n, z | γ, rfl⟩, hp, hq⟩
  · exact .inl ⟨pre z n, ⟨hp, hq⟩, rfl⟩
  · exact .inr (mem_iUnion₂.mpr ⟨γ, ⟨anti_N γ n.zero_le hp, anti_N γ n.zero_le hq⟩, n,
      ⟨hp, hq⟩, rfl⟩)

end Order

/-! ### Pseudocompactness and noncompactness -/

private theorem exists_point [Nonempty K]
    (hS : ∀ S : ℕ → List K, (∀ i j, S i <+: S j → i = j) →
        (∃ z : ℕ → K, ∀ n, {i | (List.range n).map z <+: S i}.Infinite) ∨
        ∃ α, ∀ n, {i | ∃ j ≥ n, (T α).node j <+: S i ∨ S i <+: (T α).node j}.Infinite)
    {S : ℕ → List K} (h : ∀ i j, S i <+: S j → i = j) :
    ∃ p, ∀ n, {i | (g T n p ∩ E T (S i)).Nonempty}.Infinite := by
  rcases hS S h with ⟨z, hz⟩ | ⟨α, hα⟩
  · refine ⟨.inl z, fun n ↦ (hz n).mono fun i hi ↦ ?_⟩
    obtain ⟨y, hy⟩ := exists_pre (T := T) (S i)
    exact ⟨_, Pre.mono hi hy, hy⟩
  · refine ⟨.inr α, fun n ↦ (hα n).mono ?_⟩
    rintro i ⟨j, hj, hi | hi⟩
    · obtain ⟨y, hy⟩ := exists_pre (T := T) (S i)
      exact ⟨_, .inr ⟨j, hj, Pre.mono hi hy⟩, hy⟩
    · obtain ⟨y, hy⟩ := exists_pre (T := T) ((T α).node j)
      exact ⟨_, .inr ⟨j, hj, hy⟩, Pre.mono hi hy⟩

private theorem exists_E_subset : ∀ (n : ℕ) (p : (ℕ → K) ⊕ ι), ∃ t, E T t ⊆ g T n p
  | n, .inl z => ⟨pre z n, Subset.rfl⟩
  | n, .inr γ => ⟨(T γ).node n, fun _ hp ↦ .inr ⟨n, le_rfl, hp⟩⟩

private theorem bounded [Nonempty K] [TopologicalSpace ((ℕ → K) ⊕ ι)] [(system T).Compatible]
    (hS : ∀ S : ℕ → List K, (∀ i j, S i <+: S j → i = j) →
        (∃ z : ℕ → K, ∀ n, {i | (List.range n).map z <+: S i}.Infinite) ∨
        ∃ α, ∀ n, {i | ∃ j ≥ n, (T α).node j <+: S i ∨ S i <+: (T α).node j}.Infinite)
    {f : (ℕ → K) ⊕ ι → ℝ} (hf : Continuous f) : ∃ M, ∀ p, |f p| ≤ M := by
  classical
  by_contra! hcon
  have hstep (M : ℝ) : ∃ x : List K × ℝ, (∀ p ∈ E T x.1, x.2 < |f p| ∧ |f p| < x.2 + 2) ∧
      M ≤ x.2 := by
    obtain ⟨p, hp⟩ := hcon (M + 1)
    have ho : IsOpen {q | |f p| - 1 < |f q| ∧ |f q| < |f p| + 1} :=
      (isOpen_lt continuous_const hf.abs).inter (isOpen_lt hf.abs continuous_const)
    obtain ⟨n, hn⟩ := (system T).isOpen_iff.mp ho p ⟨by linarith, by linarith⟩
    obtain ⟨t, ht⟩ := exists_E_subset (T := T) n p
    refine ⟨(t, |f p| - 1), fun q hq ↦ ?_, by linarith⟩
    have h1 := hn (ht hq)
    exact ⟨h1.1, by linarith [h1.2]⟩
  obtain ⟨x, hx, hxr⟩ := exists_seq_of_forall_finset_exists
    (fun x : List K × ℝ ↦ ∀ p ∈ E T x.1, x.2 < |f p| ∧ |f p| < x.2 + 2)
    (fun x y ↦ x.2 + 2 ≤ y.2) fun s _ ↦ by
      obtain ⟨M, hM⟩ := (s.image fun x ↦ x.2 + 2).exists_le
      obtain ⟨y, hy, hyM⟩ := hstep M
      exact ⟨y, hy, fun x hx ↦ (hM _ (Finset.mem_image_of_mem _ hx)).trans hyM⟩
  have hinc (i j : ℕ) (h : (x i).1 <+: (x j).1) : i = j := by
    obtain ⟨z, hz⟩ := exists_pre (T := T) (x j).1
    have h1 := hx j (.inl z) hz
    have h2 := hx i (.inl z) (Pre.mono h hz)
    rcases lt_trichotomy i j with hl | hl | hl
    · linarith [hxr i j hl]
    · exact hl
    · linarith [hxr j i hl]
  have hgrow (n : ℕ) : (x 0).2 + n ≤ (x n).2 := by
    induction n with
    | zero => simp
    | succ n ih =>
      push_cast
      linarith [hxr n (n + 1) n.lt_succ_self]
  obtain ⟨p, hp⟩ := exists_point hS hinc
  have ho : IsOpen {q | |f q| < |f p| + 1} := isOpen_lt hf.abs continuous_const
  obtain ⟨n, hn⟩ := (system T).isOpen_iff.mp ho p (lt_add_one |f p|)
  refine hp n ((finite_Iic ⌈|f p| + 1 - (x 0).2⌉₊).subset ?_)
  rintro i ⟨q, hq, hqi⟩
  have h1 : |f q| < |f p| + 1 := hn hq
  have h2 : (i : ℝ) ≤ ⌈|f p| + 1 - (x 0).2⌉₊ := by
    linarith [(hx i q hqi).1, hgrow i, Nat.le_ceil (|f p| + 1 - (x 0).2)]
  exact_mod_cast h2

private theorem not_compactSpace [Uncountable K] [TopologicalSpace ((ℕ → K) ⊕ ι)]
    [(system T).Compatible] : ¬ CompactSpace ((ℕ → K) ⊕ ι) := by
  intro hc
  have h1 : ∀ p, ∃ U ∈ 𝓝 p, {c | ∃ z : ℕ → K, z 0 = c ∧ .inl z ∈ (U : Set ((ℕ → K) ⊕ ι))}.Countable
    | .inl z => by
      refine ⟨_, (system T).mem_nhds 1 (.inl z), (countable_singleton (z 0)).mono ?_⟩
      rintro _ ⟨y, rfl, n, hn⟩
      exact ((pre_eq hn).2 0 one_pos).symm
    | .inr γ => by
      refine ⟨_, (system T).mem_nhds 0 (.inr γ),
        ((countable_range fun k ↦ ((T γ).node k).head?).preimage (Option.some_injective K)).mono ?_⟩
      rintro _ ⟨y, rfl, h | ⟨k, -, n, hn⟩⟩
      · cases h
      · refine ⟨k, ?_⟩
        cases n with
        | zero => simp [Fan.node, pre] at hn
        | succ n => simp [hn, pre, List.range_succ_eq_map]
  choose U hU hUc using h1
  obtain ⟨s, hs⟩ := isCompact_univ.elim_nhds_subcover U fun p _ ↦ hU p
  refine not_countable (α := K) (countable_univ_iff.mp
    ((s.countable_toSet.biUnion fun p _ ↦ hUc p).mono fun c _ ↦ ?_))
  obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp (hs.2 (mem_univ (.inl fun _ ↦ c)))
  exact mem_iUnion₂.mpr ⟨p, hp, fun _ ↦ c, rfl, h⟩

/-- A pseudocompact Tychonoff space with a weakly uniform base need not be compact (catalogue
problem TBE-OP-3475). -/
public theorem op3475 : ¬ OxfordPeregudov3PseudocompactWeaklyUniformBaseCompact := by
  intro H
  have hK : #(ℕ → Bool) = 𝔠 := by simp
  have : Uncountable (ℕ → Bool) :=
    aleph0_lt_mk_iff.mp (hK ▸ aleph0_lt_continuum)
  obtain ⟨ι, _, T, hT, hS⟩ := exists_fans hK
  let : TopologicalSpace ((ℕ → ℕ → Bool) ⊕ ι) := (system T).topology
  have : (system T).Compatible := ⟨rfl⟩
  have : T1Space ((ℕ → ℕ → Bool) ⊕ ι) := (system T).t1Space fun z w hzw ↦ by
    rcases z with x | γ
    · have h1 : {n | w ∈ g T n (.inl x)}.Finite :=
        ((finite_common (T := T) hzw).preimage (f := pre x) fun m _ n _ h ↦ (pre_eq h).1).subset
          fun n hn ↦ ⟨⟨n, rfl⟩, hn⟩
      exact h1.exists_notMem
    · exact exists_notMem_N hzw.symm
  have hcl (n : ℕ) (z) : IsClopen ((system T).g n z) :=
    ⟨(system T).isClosed (sep_g hT n z), (system T).isOpen n z⟩
  have : ZeroDimensionalSpace ((ℕ → ℕ → Bool) ⊕ ι) :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
      (isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.isOpen)
      fun p U hp hU ↦ by
        obtain ⟨n, hn⟩ := (system T).isOpen_iff.mp hU p hp
        exact ⟨_, hcl n p, (system T).self n p, hn⟩)
  refine not_compactSpace (T := T) (H _ {} ⟨fun f ↦ ?_⟩
    ⟨_, (system T).isTopologicalBasis, fun p q h ↦ finite_base hT h⟩)
  obtain ⟨M, hM⟩ := bounded hS f.continuous
  exact ⟨⟨M, forall_mem_range.mpr fun p ↦ (abs_le.mp (hM p)).2⟩,
    ⟨-M, forall_mem_range.mpr fun p ↦ (abs_le.mp (hM p)).1⟩⟩

end TopologyByExample.OpenProblems.Resolved.TreeFans
