/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ScottRanks
public import TopologyByExample.Theorems.SparseTwin051

/-!
# `TopologyByExample.Theorems.SecondScottSobriety`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ScottFusion
section _Consolidated_001

/-!
# Fusion of finite chains with countable certificates

Keep witnesses of unbounded countable rank at every finite stage. A countable
colouring suffices to fix the next index and all the certificates in a finite
square. Reading one chain from each stage gives eventual constancy separately
at each pair of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter

namespace TopologyByExample.SecondScott

private theorem cofinal_colour {C : Type} [Countable C] (f : OmegaOne → C) :
    ∃ a, ∀ b, ∃ d ≥ b, f d = f a := by
  by_contra! h
  have hb : ∀ c : C, ∃ b : OmegaOne, ∀ d ≥ b, f d ≠ c := by
    intro c
    by_cases hc : c ∈ range f
    · obtain ⟨a, rfl⟩ := hc
      exact h a
    exact ⟨⊥, fun d _ hd ↦ hc ⟨d, hd⟩⟩
  choose b hb using hb
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  exact hb (f d) d (hd (mem_range_self _)) rfl

variable {X : Type*} (r : X → X → Prop) (M : ℕ → Set X) (cert : ℕ → ℕ → X → ℕ)
  (D : OmegaOne → Set X)

private structure Stage (n : ℕ) where
  k : ℕ → ℕ
  c : ℕ → ℕ → ℕ
  bound : ∀ i ≤ n, i ≤ k i
  large : ∀ a : OmegaOne, ∃ f : ℕ → X,
    (∀ i ≤ n, f i ∈ M (k i)) ∧ (∀ i < n, r (f i) (f (i + 1))) ∧
    (∀ i < n, ∀ j < n, cert (k i) j (f i) = c i j) ∧ f n ∈ D a

private theorem extendStage (hd : Antitone D)
    (hs : ∀ i x a, x ∈ M i → x ∈ D a → ∀ β < a, ∃ j ≥ i + 1, ∃ y ∈ M j ∩ D β, r x y)
    (n : ℕ) (s : Stage r M cert D n) :
    ∃ t : Stage r M cert D (n + 1), (∀ i ≤ n, t.k i = s.k i) ∧
      ∀ i < n, ∀ j < n, t.c i j = s.c i j := by
  classical
  have he : ∀ a : OmegaOne, ∃ (f : ℕ → X) (l : ℕ) (y : X),
      (∀ i ≤ n, f i ∈ M (s.k i)) ∧ (∀ i < n, r (f i) (f (i + 1))) ∧
      (∀ i < n, ∀ j < n, cert (s.k i) j (f i) = s.c i j) ∧
      s.k n + 1 ≤ l ∧ y ∈ M l ∩ D a ∧ r (f n) y := by
    intro a
    obtain ⟨b, hab⟩ := exists_gt a
    obtain ⟨f, hm, hr, hc, hfb⟩ := s.large b
    obtain ⟨l, hl, y, hy, hf⟩ := hs _ _ _ (hm n le_rfl) hfb a hab
    exact ⟨f, l, y, hm, hr, hc, hl, hy, hf⟩
  choose f l y hm hr hc hl hy hf using he
  let col (a : OmegaOne) : ℕ × (Fin (n + 1) → Fin (n + 1) → ℕ) :=
    (l a, fun i j ↦ cert (s.k i) j (f a i))
  obtain ⟨a, ha⟩ := cofinal_colour col
  let k : ℕ → ℕ := fun i ↦ if i ≤ n then s.k i else l a
  let c : ℕ → ℕ → ℕ := fun i j ↦ cert (s.k i) j (f a i)
  refine ⟨⟨k, c, ?_, ?_⟩, fun i hi ↦ ite_eq_left hi, hc a⟩
  · intro i hi
    by_cases h : i ≤ n
    · simpa [k, h] using s.bound i h
    have hb := s.bound n le_rfl
    have hla := hl a
    simp only [k, ite_eq_right h]
    omega
  intro b
  obtain ⟨d, hbd, heq⟩ := ha b
  have hed : l d = l a := congrArg Prod.fst heq
  let g := fun i ↦ if i ≤ n then f d i else y d
  refine ⟨g, ?_, ?_, ?_, by simpa [g] using hd hbd (hy d).2⟩
  · intro i hi
    by_cases h : i ≤ n
    · simpa [g, k, h] using hm d i h
    simpa [g, k, h, hed] using (hy d).1
  · intro i hi
    rcases (Nat.lt_succ_iff.mp hi).eq_or_lt with h | h
    · subst i
      simpa [g] using hf d
    simpa [g, h.le, Nat.succ_le_of_lt h] using hr d i h
  · intro i hi j hj
    have e := congrFun (congrFun (congrArg Prod.snd heq) ⟨i, hi⟩) ⟨j, hj⟩
    simpa [g, k, c, col, Nat.lt_succ_iff.mp hi] using e

/-- Descending rank sets with arbitrarily extendible finite chains admit
an array of finite chains with eventually constant certificates. -/
theorem fusion (hd : Antitone D) (h0 : ∀ a, (M 0 ∩ D a).Nonempty)
    (hs : ∀ i x a, x ∈ M i → x ∈ D a → ∀ β < a, ∃ j ≥ i + 1, ∃ y ∈ M j ∩ D β, r x y) :
    ∃ (k : ℕ → ℕ) (f : ℕ → ℕ → X), (∀ i, i ≤ k i) ∧
      (∀ i, ∀ᶠ n in atTop, f n i ∈ M (k i) ∧ r (f n i) (f n (i + 1))) ∧
      (∀ i j, ∃ c, ∀ᶠ n in atTop, cert (k i) j (f n i) = c) := by
  classical
  let start : Stage r M cert D 0 :=
    ⟨fun _ ↦ 0, fun _ _ ↦ 0, fun _ h ↦ h, fun a ↦ by
      obtain ⟨x, hx, hy⟩ := h0 a
      exact ⟨fun _ ↦ x, fun _ _ ↦ hx, by simp, by simp, hy⟩⟩
  choose nextStep hk hc using extendStage r M cert D hd hs
  let s : ∀ n, Stage r M cert D n := Nat.rec start nextStep
  let k (i : ℕ) := (s i).k i
  have hki (i n : ℕ) (hin : i ≤ n) : (s n).k i = k i := by
    induction n, hin using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact (hk n (s n) i hn).trans ih
  choose f hm hr he _ using fun n ↦ (s n).large ⊥
  refine ⟨k, f, fun i ↦ (s i).bound i le_rfl, ?_, ?_⟩
  · intro i
    filter_upwards [eventually_gt_atTop i] with n hn
    rw [← hki i n hn.le]
    exact ⟨hm n i hn.le, hr n i hn⟩
  intro i j
  let m := max i j + 1
  have hi : i < m := Nat.lt_succ_of_le (le_max_left _ _)
  have hj : j < m := Nat.lt_succ_of_le (le_max_right _ _)
  refine ⟨(s m).c i j, ?_⟩
  filter_upwards [eventually_ge_atTop m] with n hn
  rw [← hki i n (hi.le.trans hn), he n i (hi.trans_le hn) j (hj.trans_le hn)]
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ n hn ih => exact (hc n (s n) i (hi.trans_le hn) j (hj.trans_le hn)).trans ih

end TopologyByExample.SecondScott

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ScottLimit
section _Consolidated_002

/-!
# Limits of finite chains of minimal elements

Encode minimal points by their membership in basic open sets together with
finite covers witnessing minimality. This implements the countability step
in He and Zhang, arXiv:2610.17759, Theorem 4.13, by a direct diagonal argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X]

/-- A chain through the selected compact sets, possibly skipping indices. -/
theorem compact_chain (K M : ℕ → Set X) (b : ℕ → Set X) (hb : IsTopologicalBasis (range b))
    (hk : ∀ i, IsCompact (K i))
    (hm : ∀ i, ∀ y ∈ M i, y ∈ K i ∧ ∀ z ∈ K i, SpecLE z y → z = y)
    (D : OmegaOne → Set X) (hd : Antitone D) (h0 : ∀ a, (M 0 ∩ D a).Nonempty)
    (hs : ∀ i x a, x ∈ M i → x ∈ D a → ∀ β < a, ∃ j ≥ i + 1, ∃ y ∈ M j ∩ D β, SpecLE x y) :
    ∃ z : ℕ → X, (∀ i, ∃ j ≥ i, z i ∈ K j) ∧ ∀ i, SpecLE (z i) (z (i+1)) := by
  classical
  have cover (i j : ℕ) (x : X) : ∃ s : Finset ℕ, x ∈ M i → x ∈ b j →
      K i \ b j ⊆ ⋃ l ∈ s, b l ∧ ∀ l ∈ s, x ∉ b l := by
    by_cases h : x ∈ M i ∧ x ∈ b j
    · obtain ⟨s, h'⟩ := minimal_finite_cover (hk i) hb (hm i x h.1).2 h.2
      exact ⟨s, fun _ _ ↦ h'⟩
    · exact ⟨∅, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  choose s hs' using cover
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Bool × Finset ℕ)
  let cert := fun i j x ↦ e (decide (x ∈ b j), s i j x)
  obtain ⟨k, f, hki, hf, hc⟩ := fusion SpecLE M cert D hd h0 hs
  have lim (i : ℕ) : ∃ z ∈ K (k i), ∀ j, z ∈ b j ↔ ∀ᶠ n in atTop, f n i ∈ b j := by
    let y := fun n ↦ if h : f n i ∈ M (k i) then f n i else f (hf i).exists.choose i
    have hy (n) : y n ∈ M (k i) := by
      unfold y
      split
      · assumption
      · exact (hf i).exists.choose_spec.1
    have eq : ∀ᶠ n in atTop, y n = f n i := (hf i).mono fun n hn ↦ dite_eq_left hn.1
    have fix (j) : ∃ x ∈ M (k i), ∀ᶠ n in atTop,
        (y n ∈ b j ↔ x ∈ b j) ∧ s (k i) j (y n) = s (k i) j x := by
      obtain ⟨c, h⟩ := hc i j
      have ev : ∀ᶠ n in atTop, cert (k i) j (y n) = c := by
        filter_upwards [eq, h] with n hn h' using hn.symm ▸ h'
      obtain ⟨m, hm'⟩ := ev.exists
      refine ⟨y m, hy m, ev.mono fun n hn ↦ ?_⟩
      have hpair := he (hn.trans hm'.symm)
      simpa using hpair
    have stable (j) : (∀ᶠ n in atTop, y n ∈ b j) ∨ (∀ᶠ n in atTop, y n ∉ b j) := by
      obtain ⟨x, _, h⟩ := fix j
      by_cases hx : x ∈ b j
      · exact Or.inl (h.mono fun _ hn ↦ hn.1.mpr hx)
      · exact Or.inr (h.mono fun _ hn h' ↦ hx (hn.1.mp h'))
    have covers (j) (hj : ∀ᶠ n in atTop, y n ∈ b j) :
        ∃ t : Finset ℕ, K (k i) \ b j ⊆ ⋃ l ∈ t, b l ∧ ∀ l ∈ t, ∀ᶠ n in atTop, y n ∉ b l := by
      obtain ⟨x, hx, h⟩ := fix j
      obtain ⟨m, hm', hm''⟩ := (h.and hj).exists
      refine ⟨s (k i) j x, (hs' _ _ _ hx (hm'.1.mp hm'')).1, fun l hl ↦ ?_⟩
      filter_upwards [h, hj] with n hn hn'
      exact (hs' _ _ _ (hy n) hn').2 l (hn.2.symm ▸ hl)
    obtain ⟨z, hz, h⟩ := exists_limit_trace (hk (k i)) hb
      (fun n ↦ (hm _ _ (hy n)).1) stable covers
    exact ⟨z, hz, fun j ↦ (h j).trans (eventually_congr (eq.mono fun n hn ↦ by rw [hn]))⟩
  choose z hz h using lim
  refine ⟨z, fun i ↦ ⟨_, hki i, hz i⟩, fun i ↦ specLE_iff_forall_isOpen.mpr ?_⟩
  intro U ho hu
  obtain ⟨_, ⟨j, rfl⟩, hj, hsub⟩ := hb.exists_subset_of_mem_open hu ho
  apply hsub
  apply (h (i+1) j).mpr
  filter_upwards [hf i, (h i j).mp hj] with n hn hn'
  exact specLE_iff_forall_isOpen.mp hn.2 _ (hb.isOpen (mem_range_self j)) hn'

end TopologyByExample.SecondScott

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.SecondScottSobriety
section _Consolidated_003

/-!
# Sobriety of second-countable locally compact dcpos

He and Zhang, arXiv:2610.17759, Theorem 4.13. In each irreducible closed set,
take minimal points in compact sets refining all the basic opens it meets.
A diagonal choice of finite chains of unbounded countable rank gives a
dense increasing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
  [LocallyCompactSpace X] {A : Set X}

private theorem compact_sets (hi : IsIrreducible A) :
    ∃ K : ℕ → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, (A ∩ interior (K i)).Nonempty) ∧
      ∀ U : Set X, IsOpen U → (A ∩ U).Nonempty → ∀ᶠ i in atTop, K i ⊆ U := by
  classical
  obtain ⟨B, hb, _, hb'⟩ := exists_countable_basis X
  let C := {U ∈ B | (A ∩ U).Nonempty}
  have fine (U : Set X) (ho : IsOpen U) (hn : (A ∩ U).Nonempty) : ∃ V ∈ C, V ⊆ U := by
    obtain ⟨x, hx, hx'⟩ := hn
    obtain ⟨V, hv, hxv, hsub⟩ := hb'.exists_subset_of_mem_open hx' ho
    exact ⟨V, ⟨hv, x, hx, hxv⟩, hsub⟩
  obtain ⟨U, hu, -⟩ := fine univ isOpen_univ (by simpa using hi.nonempty)
  obtain ⟨u, he⟩ := (hb.mono (show C ⊆ B from fun _ h ↦ h.1)).exists_eq_range ⟨U, hu⟩
  have hmem (n) : u n ∈ C := he.symm ▸ mem_range_self n
  let V := fun n ↦ ⋂ j ∈ Finset.range (n+1), u j
  have hv (n) : IsOpen (V n) := isOpen_biInter_finset fun j _ ↦ hb'.isOpen (hmem j).1
  have ne (s : Finset ℕ) : (A ∩ ⋂ j ∈ s, u j).Nonempty := by
    induction s using Finset.induction_on with
    | empty => simpa using hi.nonempty
    | @insert n s _ ih =>
      rw [Finset.set_biInter_insert]
      exact hi.isPreirreducible _ _ (hb'.isOpen (hmem n).1)
        (isOpen_biInter_finset fun j _ ↦ hb'.isOpen (hmem j).1) (hmem n).2 ih
  have sel (n) : ∃ K : Set X, IsCompact K ∧ (A ∩ interior K).Nonempty ∧ K ⊆ V n := by
    obtain ⟨x, hx, hx'⟩ := ne (Finset.range (n+1))
    obtain ⟨K, hn, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x _ ((hv n).mem_nhds hx')
    exact ⟨K, hk, ⟨x, hx, mem_interior_iff_mem_nhds.mpr hn⟩, hs⟩
  choose K hk hn hs using sel
  refine ⟨K, hk, hn, fun W ho hw ↦ ?_⟩
  obtain ⟨T, ht, htw⟩ := fine W ho hw
  rw [he] at ht
  obtain ⟨j, rfl⟩ := ht
  filter_upwards [eventually_ge_atTop j] with n hj
  exact fun x hx ↦ htw (mem_iInter₂.mp (hs n hx) j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)))

/-- Every second-countable locally compact dcpo in its Scott topology is sober. -/
theorem soberSpace [ScottTopologySpace X] [DSpace X] : SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi ha := by
    let : T0Space X := DSpace.t0
    obtain ⟨K, hk, hn, ht⟩ := compact_sets hi
    let L := fun n ↦ K n ∩ A
    have hl (i) : IsCompact (L i) := (hk i).inter_right ha
    let M := fun i ↦ {x ∈ L i | ∀ y ∈ L i, SpecLE y x → y = x}
    have hm (i) (x) (hx : x ∈ L i) : ∃ y ∈ M i, SpecLE y x := by
      obtain ⟨y, hy, hxy, hmin⟩ := exists_minimal_below (hl i) hx
      exact ⟨y, ⟨hy, hmin⟩, hxy⟩
    have hne (i) : (M i).Nonempty := by
      obtain ⟨x, hx, hx'⟩ := hn i
      obtain ⟨y, hy, -⟩ := hm i x ⟨interior_subset hx', hx⟩
      exact ⟨y, hy⟩
    have h0 (a) : (M 0 ∩ survivors M a).Nonempty := by
      apply survivors_nonempty M K hk hne A ha (fun _ _ h ↦ h.1.2) _ a 0
      intro i
      obtain ⟨j, hj⟩ := (ht _ isOpen_interior (hn i)).exists
      refine ⟨_, isOpen_interior, fun x hx ↦ hm i x ⟨interior_subset hx.1, hx.2⟩, j, hj, ?_⟩
      filter_upwards [ht _ isOpen_interior (hn j)] with n hnj
      exact fun _ h ↦ interior_subset (hnj h.1.1)
    obtain ⟨B, hc, _, hB⟩ := exists_countable_basis X
    obtain ⟨x, hx⟩ := hi.nonempty
    obtain ⟨U, hu, -⟩ := hB.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
    obtain ⟨z, hz, hs⟩ := compact_chain L M b hB hl (fun _ _ h ↦ h)
      (survivors M) (survivors_antitone M) h0 (fun i _ _ _ h β hβ ↦ extend M h β hβ (i+1))
    have hle (i j : ℕ) (hij : i ≤ j) : SpecLE (z i) (z j) := by
      induction hij with
      | refl => exact specLE_refl _
      | step h ih => exact ih.trans (hs _)
    have hd : DirectedOn SpecLE (range z) :=
      directedOn_range.mpr fun i j ↦
        ⟨max i j, hle i _ (le_max_left _ _), hle j _ (le_max_right _ _)⟩
    obtain ⟨p, hp, hp'⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty z) hd
    have sub : range z ⊆ A := by
      rintro _ ⟨i, rfl⟩
      obtain ⟨j, -, hj⟩ := hz i
      exact hj.2
    refine ⟨p, subset_antisymm
      (closure_minimal (singleton_subset_iff.mpr (closure_minimal sub ha hp')) ha) ?_⟩
    intro y hy
    apply specLE_iff_forall_isOpen.mpr
    intro V ho hv
    obtain ⟨i, hi'⟩ := eventually_atTop.mp (ht V ho ⟨y, hy, hv⟩)
    obtain ⟨j, hij, hj⟩ := hz i
    exact specLE_iff_forall_isOpen.mp (hp.1 _ (mem_range_self i)) V ho (hi' j hij hj.1)

end TopologyByExample.SecondScott

end
end _Consolidated_003
