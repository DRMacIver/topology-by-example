/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import all TopologyByExample.Theorems.CoverGames

/-!
# Locally Hausdorff strategically Rothberger spaces are punctiform

Suppose the second player has a winning strategy in the Rothberger game on a locally Hausdorff
space, and let `K` be a compact connected set with two points. At every position of the game there
is a point `x` each of whose open neighbourhoods is the answer to some open cover. Since `K` has no
isolated points, a given open set meeting `K` contains a smaller one that still meets `K` and misses
a neighbourhood of `x`. Repeating this gives a play in which the answers do not cover `K`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RothbergerPunctiform

open CoverGames

variable {X : Type} [TopologicalSpace X]

private theorem exists_smaller [LocallyHausdorffSpace X] {K W : Set X} (hK : IsPreconnected K)
    (hnt : K.Nontrivial) (hW : IsOpen W) (hne : (W ∩ K).Nonempty) (x : X) :
    ∃ O W' : Set X, IsOpen O ∧ x ∈ O ∧ IsOpen W' ∧ W' ⊆ W ∧ (W' ∩ K).Nonempty ∧
      Disjoint O (W' ∩ K) := by
  have := LocallyHausdorffSpace.t1 (X := X)
  obtain ⟨s, hs, _⟩ := LocallyHausdorffSpace.out x
  have hxs : x ∈ interior s := mem_interior_iff_mem_nhds.mpr hs
  by_cases h : (W ∩ interior s ∩ K).Nonempty
  · obtain ⟨z, ⟨hzW, hzs⟩, hzK, hzx⟩ : ∃ z ∈ W ∩ interior s, z ∈ K ∧ z ≠ x := by
      by_contra hn
      push Not at hn
      obtain ⟨z, hz, hzK⟩ := h
      obtain rfl := hn z hz hzK
      obtain ⟨y, hyK, hyz⟩ := hnt.exists_ne z
      obtain ⟨a, haK, haW, haz⟩ := hK (W ∩ interior s) {z}ᶜ (hW.inter isOpen_interior)
        isOpen_compl_singleton (fun a _ ↦ by
          by_cases ha : a = z
          · exact Or.inl (ha ▸ hz)
          · exact Or.inr ha) ⟨z, hzK, hz⟩ ⟨y, hyK, hyz⟩
      exact haz (hn a haW haK)
    obtain ⟨A, B, hA, hB, hxA, hzB, hAB⟩ := t2_separation
      (show (⟨x, interior_subset hxs⟩ : s) ≠ ⟨z, interior_subset hzs⟩ from
        fun h ↦ hzx (congrArg Subtype.val h).symm)
    obtain ⟨A', hA', rfl⟩ := isOpen_induced_iff.mp hA
    obtain ⟨B', hB', rfl⟩ := isOpen_induced_iff.mp hB
    refine ⟨A' ∩ interior s, W ∩ (B' ∩ interior s), hA'.inter isOpen_interior, ⟨hxA, hxs⟩,
      hW.inter (hB'.inter isOpen_interior), inter_subset_left,
      ⟨z, ⟨hzW, hzB, hzs⟩, hzK⟩, disjoint_left.mpr ?_⟩
    rintro a ⟨haA, has⟩ ⟨⟨-, haB, -⟩, -⟩
    exact disjoint_left.mp hAB (show (⟨a, interior_subset has⟩ : s) ∈ _ from haA) haB
  · refine ⟨interior s, W, isOpen_interior, hxs, hW, subset_rfl, hne, disjoint_left.mpr ?_⟩
    exact fun a ha haW ↦ h ⟨a, ⟨haW.1, ha⟩, haW.2⟩

private theorem punctiform [LocallyHausdorffSpace X] [h : Wins .point .one .history X] :
    PunctiformSpace X := by
  obtain ⟨F, hF, hwin⟩ := h.out
  refine ⟨fun K hKc hK ↦ ?_⟩
  by_contra hnt
  rw [not_subsingleton_iff] at hnt
  let Pos := {P : ℕ → Set (Set X) // ∀ n, Legal .point (P n)} ×
    {W : Set X // IsOpen W ∧ (W ∩ K).Nonempty}
  have hstep : ∀ (n : ℕ) (s : Pos), ∃ s' : Pos, (∀ i < n, s'.1.val i = s.1.val i) ∧
      s'.2.val ⊆ s.2.val ∧ ∃ O, IsOpen O ∧ F s'.1.val n = {O} ∧ Disjoint O (s'.2.val ∩ K) := by
    classical
    intro n s
    have hx : ∃ x : X, ∀ O, IsOpen O → x ∈ O → ∃ P : ℕ → Set (Set X), (∀ m, Legal .point (P m)) ∧
        (∀ i < n, P i = s.1.val i) ∧ F P n = {O} := by
      by_contra! hn
      choose O hO hxO hP using hn
      have hl : ∀ m, Legal .point (Function.update s.1.val n (range O) m) := by
        intro m
        by_cases hm : m = n
        · subst hm
          rw [Function.update_self]
          refine ⟨⟨_, mem_range_self hnt.nonempty.some⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
          · rintro _ ⟨x, rfl⟩
            exact hO x
          · rintro _ ⟨x, rfl⟩
            exact ⟨O x, mem_range_self x, singleton_subset_iff.mpr (hxO x)⟩
        · rw [Function.update_of_ne hm]
          exact s.1.property m
      obtain ⟨hsub, A, hA⟩ := (hwin _ hl).1 n
      rw [Function.update_self, hA, singleton_subset_iff] at hsub
      obtain ⟨x, rfl⟩ := hsub
      exact hP x _ hl (fun i hi ↦ Function.update_of_ne hi.ne _ _) hA
    obtain ⟨x, hx⟩ := hx
    obtain ⟨O, W', hO, hxO, hW', hs, hne, hd⟩ :=
      exists_smaller hK hnt s.2.property.1 s.2.property.2 x
    obtain ⟨P, hP, he, hFP⟩ := hx O hO hxO
    exact ⟨⟨⟨P, hP⟩, ⟨W', hW', hne⟩⟩, he, hs, O, hO, hFP, hd⟩
  choose next hagree hsub O hO hFO hd using hstep
  have hlegal : Legal .point ({univ} : Set (Set X)) := by
    refine ⟨singleton_nonempty _, ?_, fun h ↦ (h rfl).elim, fun s _ ↦ ⟨univ, rfl, subset_univ _⟩⟩
    rintro _ rfl
    exact isOpen_univ
  let s : ℕ → Pos := fun n ↦ Nat.rec
    ⟨⟨fun _ ↦ {univ}, fun _ ↦ hlegal⟩, ⟨univ, isOpen_univ, by simpa using hnt.nonempty⟩⟩ next n
  have hs : ∀ n, s (n + 1) = next n (s n) := fun _ ↦ rfl
  have hstable : ∀ i m, i < m → (s m).1.val i = (s (i + 1)).1.val i := by
    intro i m hm
    induction m, hm using Nat.le_induction with
    | base => rfl
    | succ m hm ih => rw [hs m, hagree m (s m) i hm, ih]
  let Q : ℕ → Set (Set X) := fun n ↦ (s (n + 1)).1.val n
  have hFQ : ∀ n, F Q n = {O n (s n)} := by
    intro n
    rw [← hFO n (s n), ← hs n]
    exact hF _ _ _ fun i hi ↦ (hstable i (n + 1) (Nat.lt_succ_of_le hi)).symm
  have hcov := (hwin Q fun n ↦ (s (n + 1)).1.property n).2
  have hanti : Antitone fun n ↦ closure ((s n).2.val ∩ K) := antitone_nat_of_succ_le fun n ↦ by
    rw [hs n]
    exact closure_mono (inter_subset_inter_left _ (hsub n (s n)))
  obtain ⟨z, hzK, hz⟩ : (K ∩ ⋂ n, closure ((s n).2.val ∩ K)).Nonempty := by
    by_contra he
    obtain ⟨n, hn⟩ := hKc.elim_directed_family_closed _ (fun _ ↦ isClosed_closure)
      (disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp he))
      hanti.directed_ge
    obtain ⟨a, ha⟩ := (s n).2.property.2
    exact disjoint_left.mp hn ha.2 (subset_closure ha)
  obtain ⟨u, hu, hzu⟩ := hcov {z} ⟨z, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  rw [hFQ n, mem_singleton_iff] at hn
  subst hn
  have h₁ := (hd n (s n)).closure_right (hO n (s n))
  rw [← hs n] at h₁
  exact disjoint_left.mp h₁ (hzu rfl) (mem_iInter.mp hz (n + 1))

/-- A locally Hausdorff space in which the second player has a winning strategy in the Rothberger
game is punctiform. -/
theorem op11484 : ¬ FrontierMined.RankedTriple0928 := by
  rintro ⟨X, _, _, hp, _⟩
  exact hp punctiform

end TopologyByExample.OpenProblems.Resolved.RothbergerPunctiform
