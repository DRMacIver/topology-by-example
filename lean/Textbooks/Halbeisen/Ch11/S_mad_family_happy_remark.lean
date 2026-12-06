/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch11.I11_4

/-!
# Halbeisen 11.S.mad_family_happy_remark: happy families from mad families

The item first recalls proposition 11.4: every mad family induces a happy family, namely the positive sets of
its mad filter. That recall is already stated in the file for 11.4 (`positiveSets_madFilter_isHappyFamily`) and is
not restated here. The item's own claim is that this construction yields happy families that are not Ramsey
families, and in fact not even P-families; this is what the proof of proposition 11.18 establishes. The claims are
stated with the glossary notions `madFilter`, `positiveSets`, `IsHappyFamily`, `IsRamseyFamily` and `IsPFamily`.

The mad condition on the family is kept explicitly (`IsMADFamily A`), because the glossary definition of the mad
filter is given for every family. The book's standing condition that the filter of positive sets lies in `[ω]^ω`
is not added as a hypothesis: for a mad family it is a consequence of the definitions, so the statements use the
glossary notions unchanged.

Reading choice: the remark says the happy families it produces are not Ramsey, and in fact are not even P-families.
The item's stronger claim is one coupled statement about a single mad family: its positive sets are happy, not
Ramsey and not a P-family. That coupled statement is a theorem of its own. The two separate existentials are kept
as weaker consequences. No implication between Ramsey families and P-families is assumed.

No deferred parts are formalized. No hypothesis is added beyond the book's own mad condition.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen


/-! ### Coding finite sequences of naturals -/

/-- The code of a finite sequence of naturals: fold the entries from the left, pairing the running code with each
entry and adding one. Appending an entry strictly increases the code. -/
private def h18_code (l : List ℕ) : ℕ :=
  l.foldl (fun c a => Nat.pair c a + 1) 0

private lemma h18_code_nil : h18_code [] = 0 := rfl

private lemma h18_code_snoc (l : List ℕ) (a : ℕ) :
    h18_code (l ++ [a]) = Nat.pair (h18_code l) a + 1 := by
  simp [h18_code, List.foldl_append]

/-- Codes increase along initial segments. -/
private lemma h18_code_prefix {l l' : List ℕ} (h : l <+: l') : h18_code l ≤ h18_code l' := by
  obtain ⟨t, rfl⟩ := h
  induction t using List.reverseRecOn with
  | nil => simp
  | append_singleton t a ih =>
    rw [← List.append_assoc, h18_code_snoc]
    have := Nat.left_le_pair (h18_code (l ++ t)) a
    omega

/-- Distinct finite sequences have distinct codes. -/
private lemma h18_code_injective : Function.Injective h18_code := by
  intro l
  induction l using List.reverseRecOn with
  | nil =>
    intro l' h
    cases l' using List.reverseRecOn with
    | nil => rfl
    | append_singleton t b =>
      rw [h18_code_nil, h18_code_snoc] at h
      omega
  | append_singleton t a ih =>
    intro l' h
    cases l' using List.reverseRecOn with
    | nil =>
      rw [h18_code_nil, h18_code_snoc] at h
      omega
    | append_singleton u b =>
      rw [h18_code_snoc, h18_code_snoc] at h
      obtain ⟨h1, h2⟩ :=
        Nat.pair_eq_pair.1 (by omega : Nat.pair (h18_code t) a = Nat.pair (h18_code u) b)
      rw [ih h1, h2]

/-! ### Initial segments of a function `ℕ → ℕ` -/

/-- The initial segment of length `n` of a function, as a list. -/
private def h18_seg (f : ℕ → ℕ) (n : ℕ) : List ℕ :=
  (List.range n).map f

private lemma h18_seg_succ (f : ℕ → ℕ) (n : ℕ) :
    h18_seg f (n + 1) = h18_seg f n ++ [f n] := by
  simp [h18_seg, List.range_succ]

private lemma h18_seg_length (f : ℕ → ℕ) (n : ℕ) : (h18_seg f n).length = n := by
  simp [h18_seg]

private lemma h18_seg_prefix (f : ℕ → ℕ) {n m : ℕ} (h : n ≤ m) : h18_seg f n <+: h18_seg f m := by
  induction m, h using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ m _ ih => exact ih.trans (by rw [h18_seg_succ]; exact List.prefix_append _ _)

/-- Appending the value at position `n` strictly increases the code. -/
private lemma h18_code_seg_lt (f : ℕ → ℕ) (n : ℕ) :
    h18_code (h18_seg f n) < h18_code (h18_seg f (n + 1)) := by
  rw [h18_seg_succ, h18_code_snoc]
  have := Nat.left_le_pair (h18_code (h18_seg f n)) (f n)
  omega

/-- The value at position `n` is below the code of the segment of length `n + 1`. -/
private lemma h18_seg_value_lt (f : ℕ → ℕ) (n : ℕ) : f n < h18_code (h18_seg f (n + 1)) := by
  rw [h18_seg_succ, h18_code_snoc]
  have := Nat.right_le_pair (h18_code (h18_seg f n)) (f n)
  omega

/-- Two functions agree below `n` when their segments of length `n` and `m ≥ n` are both initial segments of
one list. -/
private lemma h18_agree {f g : ℕ → ℕ} {n m : ℕ} {τ : List ℕ} (h1 : h18_seg f n <+: τ)
    (h2 : h18_seg g m <+: τ) (hnm : n ≤ m) : ∀ i < n, f i = g i := by
  intro i hi
  have h3 : h18_seg f n <+: h18_seg g m :=
    List.prefix_of_prefix_length_le h1 h2 (by rw [h18_seg_length, h18_seg_length]; exact hnm)
  have h4 := h3.getElem (by rw [h18_seg_length]; exact hi)
  simpa [h18_seg] using h4

/-! ### The sets attached to sequences -/

/-- The codes of the finite sequences that extend `σ`. -/
private def h18_nodeSet (σ : List ℕ) : Set ℕ :=
  {k | ∃ τ : List ℕ, σ <+: τ ∧ h18_code τ = k}

/-- The set attached to a function `f : ℕ → ℕ`: for each `n`, the codes of extensions of the segment of length `n`
that are below the code of the segment of length `n + 1`. -/
private def h18_xfam (f : ℕ → ℕ) : Set ℕ :=
  {k | ∃ n : ℕ, k ∈ h18_nodeSet (h18_seg f n) ∧ k < h18_code (h18_seg f (n + 1))}

private lemma h18_xfam_infinite (f : ℕ → ℕ) : (h18_xfam f).Infinite := by
  refine Set.infinite_of_injective_forall_mem
    (f := fun n => h18_code (h18_seg f n)) (strictMono_nat_of_lt_succ (h18_code_seg_lt f)).injective ?_
  intro n
  exact ⟨n, ⟨h18_seg f n, List.prefix_refl _, rfl⟩, h18_code_seg_lt f n⟩

/-- Two distinct functions give sets meeting in a finite set. -/
private lemma h18_xfam_inter_finite {f g : ℕ → ℕ} (hne : f ≠ g) :
    (h18_xfam f ∩ h18_xfam g).Finite := by
  obtain ⟨d, hd⟩ := Function.ne_iff.1 hne
  refine (Set.finite_Iio (max (h18_code (h18_seg f (d + 1))) (h18_code (h18_seg g (d + 1))))).subset ?_
  rintro k ⟨⟨n, ⟨τ, hτ, hkτ⟩, hkn⟩, ⟨m, ⟨τ', hτ', hkτ'⟩, hkm⟩⟩
  have hττ : τ' = τ := h18_code_injective (hkτ'.trans hkτ.symm)
  rw [hττ] at hτ'
  show k < max _ _
  rcases le_total n m with hnm | hmn
  · have hag := h18_agree hτ hτ' hnm
    have hnd : n ≤ d := by
      by_contra hc
      exact hd (hag d (not_le.1 hc))
    exact lt_of_lt_of_le hkn
      (le_trans (h18_code_prefix (h18_seg_prefix f (show n + 1 ≤ d + 1 by omega))) (le_max_left _ _))
  · have hag := h18_agree hτ' hτ hmn
    have hmd : m ≤ d := by
      by_contra hc
      exact hd (hag d (not_le.1 hc)).symm
    exact lt_of_lt_of_le hkm
      (le_trans (h18_code_prefix (h18_seg_prefix g (show m + 1 ≤ d + 1 by omega))) (le_max_right _ _))

private lemma h18_xfam_injective : Function.Injective h18_xfam := by
  intro f g h
  by_contra hne
  have hfin := h18_xfam_inter_finite hne
  rw [h, Set.inter_self] at hfin
  exact h18_xfam_infinite g hfin

/-! ### A mad family containing the sets of all branches -/

/-- Zorn's lemma: the almost disjoint sets of the family `h18_xfam` extend to a mad family. -/
private lemma h18_exists_mad : ∃ A : Set (Set ℕ), IsMADFamily A ∧ Set.range h18_xfam ⊆ A := by
  have hA0 : IsAlmostDisjointFamily (Set.range h18_xfam) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨f, rfl⟩
      exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, h18_xfam_infinite f⟩
    · rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne
      exact h18_xfam_inter_finite (fun h => hne (by rw [h]))
  let S : Set (Set (Set ℕ)) := {B | IsAlmostDisjointFamily B ∧ Set.range h18_xfam ⊆ B}
  have hS0 : Set.range h18_xfam ∈ S := ⟨hA0, subset_rfl⟩
  have H : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ ub ∈ S, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hc hne
    obtain ⟨s0, hs0⟩ := hne
    refine ⟨⋃₀ c, ⟨⟨?_, ?_⟩, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · intro x hx
      obtain ⟨s, hs, hxs⟩ := hx
      exact (hcS hs).1.1 hxs
    · intro x hx y hy hxy
      obtain ⟨s, hs, hxs⟩ := hx
      obtain ⟨t, ht, hyt⟩ := hy
      rcases hc.total hs ht with h | h
      · exact (hcS ht).1.2 x (h hxs) y hyt hxy
      · exact (hcS hs).1.2 x hxs y (h hyt) hxy
    · exact (hcS hs0).2.trans (Set.subset_sUnion_of_mem hs0)
  obtain ⟨m, hm0, hmax⟩ := zorn_subset_nonempty S H _ hS0
  have hmS : m ∈ S := hmax.1
  obtain ⟨hmAD, _⟩ := hmS
  refine ⟨m, ⟨?_, hmAD, fun A' hA' hmA' => ?_⟩, hm0⟩
  · exact Set.Infinite.mono hm0 (Set.infinite_range_of_injective h18_xfam_injective)
  · have hA's : A' ∈ S := ⟨hA', hm0.trans hmA'⟩
    exact Set.Subset.antisymm (hmax.2 hA's hmA') hmA'

/-! ### Positivity of the node sets -/

private lemma h18_finite_inter_sUnion (X : Set ℕ) :
    ∀ s : Finset (Set ℕ), (∀ y ∈ s, (X ∩ y).Finite) → (X ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite := by
  intro s
  induction s using Finset.induction_on with
  | empty => intro _; simp
  | @insert a s ha ih =>
    intro h
    rw [Finset.coe_insert, Set.sUnion_insert, Set.inter_union_distrib_left]
    exact (h a (Finset.mem_insert_self a s)).union (ih fun t ht => h t (Finset.mem_insert_of_mem ht))

/-- Against finitely many members of the mad family, the node set of `σ` stays infinite. -/
private lemma h18_core {A : Set (Set ℕ)} (hA : IsMADFamily A) (hsub : Set.range h18_xfam ⊆ A)
    (σ : List ℕ) (s : Finset (Set ℕ)) (hs : (↑s : Set (Set ℕ)) ⊆ A) :
    (h18_nodeSet σ ∩ (⋃₀ (↑s : Set (Set ℕ)))ᶜ).Infinite := by
  have hex : ∀ a : ℕ, ∃ g : ℕ → ℕ, h18_seg g σ.length = σ ∧ g σ.length = a := by
    intro a
    refine ⟨fun j => if h : j < σ.length then σ[j] else if j = σ.length then a else 0, ?_, by simp⟩
    apply List.ext_getElem
    · simp [h18_seg]
    · intro i h1 h2
      simp [h18_seg, h2]
  choose F hF1 hF2 using hex
  obtain ⟨a, ha⟩ : ∃ a, h18_xfam (F a) ∉ (↑s : Set (Set ℕ)) := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    obtain ⟨a, b, hab, heq⟩ := Set.Finite.exists_lt_map_eq_of_forall_mem hcon (Finset.finite_toSet s)
    have hFab : F a = F b := h18_xfam_injective heq
    have h1 := hF2 a
    have h2 := hF2 b
    rw [hFab] at h1
    omega
  have hXA : h18_xfam (F a) ∈ A := hsub ⟨F a, rfl⟩
  have hfy : ∀ y ∈ s, (h18_xfam (F a) ∩ y).Finite := by
    intro y hy
    refine hA.2.1.2 _ hXA y (hs (Finset.mem_coe.2 hy)) ?_
    rintro rfl
    exact ha (Finset.mem_coe.2 hy)
  have hfinT := h18_finite_inter_sUnion (h18_xfam (F a)) s hfy
  have hφ : StrictMono (fun m : ℕ => h18_code (h18_seg (F a) (σ.length + m))) :=
    strictMono_nat_of_lt_succ fun m => h18_code_seg_lt (F a) (σ.length + m)
  have hmem : ∀ m : ℕ, h18_code (h18_seg (F a) (σ.length + m)) ∈ h18_xfam (F a) ∩ h18_nodeSet σ := by
    intro m
    refine ⟨⟨σ.length + m, ⟨h18_seg (F a) (σ.length + m), List.prefix_refl _, rfl⟩,
      h18_code_seg_lt (F a) (σ.length + m)⟩, ⟨h18_seg (F a) (σ.length + m), ?_, rfl⟩⟩
    have hp := h18_seg_prefix (F a) (show σ.length ≤ σ.length + m by omega)
    rw [hF1 a] at hp
    exact hp
  have hinf : (h18_xfam (F a) ∩ h18_nodeSet σ).Infinite :=
    Set.infinite_of_injective_forall_mem hφ.injective hmem
  refine Set.Infinite.mono ?_ (hinf.sdiff hfinT)
  rintro k ⟨hk1, hk2⟩
  exact ⟨hk1.2, fun hT => hk2 ⟨hk1.1, hT⟩⟩

/-- Every node set is positive for the mad filter of a mad family containing the sets `h18_xfam f`. -/
private lemma h18_nodeSet_mem_positive {A : Set (Set ℕ)} (hA : IsMADFamily A)
    (hsub : Set.range h18_xfam ⊆ A) (σ : List ℕ) : h18_nodeSet σ ∈ positiveSets (madFilter A) := by
  show (h18_nodeSet σ)ᶜ ∉ madFilter A
  intro hmem
  obtain ⟨s, hs, hfin⟩ := (mem_madFilter_iff A _).1 hmem
  have hinf := h18_core hA hsub σ s hs
  rw [show (⋃₀ (↑s : Set (Set ℕ)))ᶜ \ (h18_nodeSet σ)ᶜ = h18_nodeSet σ ∩ (⋃₀ (↑s : Set (Set ℕ)))ᶜ by
    rw [Set.sdiff_compl, Set.inter_comm]] at hfin
  exact hinf hfin

/-! ### The Maiden's strategy -/

/-- The node of a position: the code of the sequence built from the Death moves so far. -/
private def h18_nodeOf (h : List (Set ℕ × Finset ℕ)) : List ℕ :=
  h.foldl (fun σ p => σ ++ [p.2.sup id + 1]) []

/-- The Maiden's move: the node set of the current node. -/
private def h18_strategy (h : List (Set ℕ × Finset ℕ)) : Set ℕ :=
  h18_nodeSet (h18_nodeOf h)

private lemma h18_nodeOf_snoc (h : List (Set ℕ × Finset ℕ)) (p : Set ℕ × Finset ℕ) :
    h18_nodeOf (h ++ [p]) = h18_nodeOf h ++ [p.2.sup id + 1] := by
  simp [h18_nodeOf, List.foldl_append]

/-- The function read off from the Death moves of a run. -/
private def h18_branch (r : Run (Set ℕ) (Finset ℕ)) : ℕ → ℕ :=
  fun j => (r j).2.sup id + 1

private lemma h18_nodeOf_runHistory (r : Run (Set ℕ) (Finset ℕ)) (n : ℕ) :
    h18_nodeOf (runHistory r n) = h18_seg (h18_branch r) n := by
  induction n with
  | zero => simp [h18_nodeOf, runHistory, h18_seg]
  | succ n ih =>
    have hr : runHistory r (n + 1) = runHistory r n ++ [r n] := by
      simp [runHistory, List.range_succ]
    simp only [hr, h18_nodeOf_snoc, ih, h18_seg_succ, h18_branch]

/-- Death's finite set at round `j` lies below the value of the branch at `j`. -/
private lemma h18_node_lt_branch {r : Run (Set ℕ) (Finset ℕ)} {j k : ℕ} (hk : k ∈ (r j).2) :
    k < h18_branch r j := by
  have hle : k ≤ (r j).2.sup id := Finset.le_sup (f := id) hk
  show k < (r j).2.sup id + 1
  omega

/-- A later node set cannot contain a number below an earlier branch value. -/
private lemma h18_notin_later {F : ℕ → ℕ} {i j k : ℕ} (hji : j ≤ i)
    (hk : k ∈ h18_nodeSet (h18_seg F (i + 1))) (hkj : k < F j) : False := by
  obtain ⟨τ, hτ, hkτ⟩ := hk
  have h1 := h18_code_prefix (h18_seg_prefix F (show j + 1 ≤ i + 1 by omega))
  have h2 := h18_code_prefix hτ
  have h3 := h18_seg_value_lt F j
  omega

private lemma h18_winning {A : Set (Set ℕ)} (hA : IsMADFamily A) (hsub : Set.range h18_xfam ⊆ A) :
    IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (positiveSets (madFilter A)))
      (maidenStarDeathWins (positiveSets (madFilter A))) h18_strategy := by
  intro r hfol hdl
  have hnode : ∀ n, (r n).1 = h18_nodeSet (h18_seg (h18_branch r) n) := by
    intro n
    rw [hfol n]
    simp only [h18_strategy, h18_nodeOf_runHistory]
  refine ⟨?_, ?_⟩
  · intro i
    refine ⟨?_, hdl i, ?_⟩
    · rw [hnode i]
      exact h18_nodeSet_mem_positive hA hsub _
    · rw [hnode (i + 1), hnode i]
      intro k hk
      have hk' : k ∈ h18_nodeSet (h18_seg (h18_branch r) i) := by
        obtain ⟨τ, hτ, hkτ⟩ := hk
        exact ⟨τ, (h18_seg_prefix _ (Nat.le_succ i)).trans hτ, hkτ⟩
      refine Set.mem_sdiff_of_mem hk' ?_
      simp only [Set.mem_iUnion, exists_prop]
      rintro ⟨j, hj, hkj⟩
      exact h18_notin_later hj hk (h18_node_lt_branch (Finset.mem_coe.1 hkj))
  · intro hU
    have hU' : (⋃ i, (↑(r i).2 : Set ℕ)) ∈ positiveSets (madFilter A) := hU
    have hsubU : (⋃ i, (↑(r i).2 : Set ℕ)) ⊆ h18_xfam (h18_branch r) := by
      intro k hk
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hk
      have hk1 : k ∈ (r i).1 := hdl i hi
      rw [hnode i] at hk1
      exact ⟨i, hk1, lt_trans (h18_node_lt_branch (Finset.mem_coe.1 hi)) (h18_seg_value_lt (h18_branch r) i)⟩
    have hmemX : h18_xfam (h18_branch r) ∈ A := hsub ⟨h18_branch r, rfl⟩
    have hmem : (⋃ i, (↑(r i).2 : Set ℕ))ᶜ ∈ madFilter A := by
      rw [mem_madFilter_iff]
      refine ⟨{h18_xfam (h18_branch r)}, ?_, ?_⟩
      · rw [Finset.coe_singleton, Set.singleton_subset_iff]
        exact hmemX
      · refine Set.Finite.subset Set.finite_empty ?_
        rintro k ⟨hk1, hk2⟩
        have hkU : k ∈ ⋃ i, (↑(r i).2 : Set ℕ) := not_not.1 hk2
        exact (hk1 (by simpa using hsubU hkU)).elim
    exact hU' hmem

/-- The Maiden's strategy for the game `G*` in the positive sets of the mad filter. -/
private theorem h18_exists_happy_bad : ∃ E : Set (Set ℕ), IsHappyFamily E ∧
    ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), IsStrategyInto E σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal E) (maidenStarDeathWins E) σ := by
  obtain ⟨A, hA, hsub⟩ := h18_exists_mad
  refine ⟨positiveSets (madFilter A), positiveSets_madFilter_isHappyFamily hA, h18_strategy, ?_,
    h18_winning hA hsub⟩
  intro h _
  exact h18_nodeSet_mem_positive hA hsub _

/-- A winning strategy for the game `G*` gives one for the game `G`, by treating each finite move of Death as
the singleton of its only element. -/
private theorem h18_ramsey {E : Set (Set ℕ)} (σ : MaidenStrategy (Set ℕ) (Finset ℕ))
    (hσ : IsStrategyInto E σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal E) (maidenStarDeathWins E) σ) :
    ∃ τ : MaidenStrategy (Set ℕ) ℕ, IsStrategyInto E τ ∧
      IsWinningStrategy maidenDeathLegal (maidenLegal E) (maidenDeathWins E) τ := by
  obtain ⟨hin, hwin⟩ := hσ
  refine ⟨fun h => σ (h.map fun p => (p.1, {p.2})), ?_, ?_⟩
  · intro h hh
    refine hin _ fun p hp => ?_
    obtain ⟨q, hq, rfl⟩ := List.mem_map.1 hp
    exact hh q hq
  · intro r hfol hdl
    have hrh : ∀ n, runHistory (fun i => ((r i).1, ({(r i).2} : Finset ℕ))) n
        = (runHistory r n).map fun p => (p.1, ({p.2} : Finset ℕ)) := by
      intro n
      simp [runHistory, List.map_map, Function.comp_def]
    have hf : FollowsStrategy σ (fun i => ((r i).1, ({(r i).2} : Finset ℕ))) := by
      intro n
      rw [hrh n]
      exact hfol n
    have hd : maidenStarDeathLegal (fun i => ((r i).1, ({(r i).2} : Finset ℕ))) := by
      intro i
      show ((({(r i).2} : Finset ℕ)) : Set ℕ) ⊆ (r i).1
      rw [Finset.coe_singleton, Set.singleton_subset_iff]
      exact (hdl i).1
    obtain ⟨hL, hW⟩ := hwin _ hf hd
    have hU : (⋃ i, (↑({(r i).2} : Finset ℕ) : Set ℕ)) = Set.range (fun i => (r i).2) := by
      ext k
      constructor
      · intro hk
        obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hk
        exact ⟨i, (Finset.mem_singleton.1 (Finset.mem_coe.1 hi)).symm⟩
      · rintro ⟨i, rfl⟩
        exact Set.mem_iUnion.2 ⟨i, Finset.mem_coe.2 (Finset.mem_singleton_self _)⟩
    refine ⟨fun i => ⟨(hL i).1, (hdl i).1, fun k hk => ((hL i).2.2 hk).1, (hdl i).2⟩, fun hw => hW ?_⟩
    show (⋃ i, (↑({(r i).2} : Finset ℕ) : Set ℕ)) ∈ E
    rw [hU]
    exact hw

private theorem h18_madWitness : ∃ A : Set (Set ℕ), IsMADFamily A ∧
    IsHappyFamily (positiveSets (madFilter A)) ∧ ¬ IsRamseyFamily (positiveSets (madFilter A)) ∧
    ¬ IsPFamily (positiveSets (madFilter A)) := by
  obtain ⟨A, hA, hsub⟩ := h18_exists_mad
  have hσ : IsStrategyInto (positiveSets (madFilter A)) h18_strategy ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (positiveSets (madFilter A)))
        (maidenStarDeathWins (positiveSets (madFilter A))) h18_strategy :=
    ⟨fun h _ => h18_nodeSet_mem_positive hA hsub _, h18_winning hA hsub⟩
  refine ⟨A, hA, positiveSets_madFilter_isHappyFamily hA, ?_, ?_⟩
  · obtain ⟨τ, hτ, hτw⟩ := h18_ramsey h18_strategy hσ
    intro hR
    unfold IsRamseyFamily at hR
    exact hR.2 ⟨τ, hτ, hτw⟩
  · intro hP
    unfold IsPFamily at hP
    exact hP.2 ⟨h18_strategy, hσ⟩

/-- Halbeisen 11.S.mad_family_happy_remark. There is a mad family `A` whose positive sets form a happy family
that is not a Ramsey family. -/
theorem exists_mad_family_positiveSets_madFilter_happy_not_ramsey :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧
      IsHappyFamily (positiveSets (madFilter A)) ∧ ¬ IsRamseyFamily (positiveSets (madFilter A)) := by
  obtain ⟨A, hA, hhappy, hnr, _⟩ := h18_madWitness
  exact ⟨A, hA, hhappy, hnr⟩

/-- Halbeisen 11.S.mad_family_happy_remark. There is a mad family `A` whose positive sets form a happy family
that is neither a Ramsey family nor a P-family. -/
theorem exists_mad_family_positiveSets_madFilter_happy_not_ramsey_and_not_pFamily :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧
      IsHappyFamily (positiveSets (madFilter A)) ∧
      ¬ IsRamseyFamily (positiveSets (madFilter A)) ∧ ¬ IsPFamily (positiveSets (madFilter A)) := by
  obtain ⟨A, hA, hhappy, hnr, hnp⟩ := h18_madWitness
  exact ⟨A, hA, hhappy, hnr, hnp⟩

/-- Halbeisen 11.S.mad_family_happy_remark. There is a mad family `A` whose positive sets form a happy family
that is not even a P-family. -/
theorem exists_mad_family_positiveSets_madFilter_happy_not_pFamily :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧
      IsHappyFamily (positiveSets (madFilter A)) ∧ ¬ IsPFamily (positiveSets (madFilter A)) := by
  obtain ⟨A, hA, hhappy, _, hnp⟩ := h18_madWitness
  exact ⟨A, hA, hhappy, hnp⟩

end Halbeisen
