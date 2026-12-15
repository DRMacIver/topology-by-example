/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiSpace
public import TopologyByExample.Theorems.EventualBounds
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Sequences

/-!
# A Mrówka space of weight `𝔟` that embeds in no first-countable countably compact space

Bardyla, Nyikos and Zdomskyy observed that there is an almost disjoint family of size `𝔟` whose
Mrówka space `ψ(𝒜)` embeds in no first-countable, countably compact Hausdorff space. This file
proves it. An unbounded family `H ⊆ ℕ → ℕ` of size `𝔟` is replaced by a family `B` of strictly
increasing functions that pairwise agree on finite sets only (via a prefix code, so no recursion of
length `𝔟` is needed). The family `𝒜` consists of the columns `{(i, m) | m ∈ ℕ}` and the graphs of
the members of `B`.

If `e : ψ(𝒜) → Y` were an embedding, the column points would have a convergent subsequence with
limit `y`. The columns along the subsequence converge to `y` uniformly in no bounded way, so a
function of `B` escapes the bound infinitely often; the graph point of that function then lies in
the closure of the preimage of every member of a neighbourhood basis of `y`, so it is mapped to `y`,
and a basic neighbourhood of the graph point contradicts the convergence of the columns.

## Main results

* `TopologyByExample.MrowkaBounding.not_isEmbedding`: for an unbounded family `B` of monotone
  functions with finite pairwise agreement sets, `ψ(𝒜)` embeds in no Hausdorff, first-countable,
  countably compact space.
* `TopologyByExample.MrowkaBounding.exists_mrowka_weight_le_boundingNumber`: such a family exists
  with `ψ(𝒜)` having a basis of cardinality at most `𝔟`.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MrowkaBounding

open CardinalCharacteristics PsiSpace

/-! ### The prefix code -/

/-- The prefix code of a function: `code h k` determines `h 0, …, h k`, and `code h` is strictly
increasing and bounds `h` pointwise. -/
def code (h : ℕ → ℕ) : ℕ → ℕ
  | 0 => h 0 + 1
  | k + 1 => Nat.pair (code h k) (h (k + 1)) + 1

theorem le_code (h : ℕ → ℕ) (k : ℕ) : h k ≤ code h k := by
  cases k with
  | zero => exact Nat.le_succ _
  | succ k => exact (Nat.right_le_pair _ _).trans (Nat.le_succ _)

theorem code_lt_succ (h : ℕ → ℕ) (k : ℕ) : code h k < code h (k + 1) :=
  Nat.lt_succ_of_le (Nat.left_le_pair _ _)

theorem strictMono_code (h : ℕ → ℕ) : StrictMono (code h) :=
  strictMono_nat_of_lt_succ (code_lt_succ h)

theorem eq_of_code_eq {h h' : ℕ → ℕ} :
    ∀ k, code h k = code h' k → ∀ i ≤ k, h i = h' i
  | 0, hk, i, hi => by
    obtain rfl : i = 0 := Nat.le_zero.mp hi
    simpa [code] using hk
  | k + 1, hk, i, hi => by
    have hk' : Nat.pair (code h k) (h (k + 1)) = Nat.pair (code h' k) (h' (k + 1)) :=
      Nat.succ_injective hk
    obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp hk'
    rcases Nat.lt_or_ge i (k + 1) with hlt | hge
    · exact eq_of_code_eq k h1 i (Nat.le_of_lt_succ hlt)
    · obtain rfl : i = k + 1 := le_antisymm hi hge
      exact h2

/-- Two distinct functions have codes that agree at only finitely many places. -/
theorem finite_agree_code {h h' : ℕ → ℕ} (hne : h ≠ h') :
    {k | code h k = code h' k}.Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine (Set.finite_lt_nat i).subset fun k hk => ?_
  by_contra hki
  exact hi (eq_of_code_eq k hk i (not_lt.mp hki))

/-! ### The almost disjoint family -/

/-- The `i`-th column of `ℕ × ℕ`, coded in `ℕ`. -/
def col (i : ℕ) : Set ℕ := range (Nat.pair i)

/-- The graph of a function, coded in `ℕ`. -/
def graph (b : ℕ → ℕ) : Set ℕ := range fun k => Nat.pair k (b k)

/-- The family of all columns and of the graphs of members of `B`. -/
def fam (B : Set (ℕ → ℕ)) : Set (Set ℕ) := range col ∪ graph '' B

theorem col_mem_fam (B : Set (ℕ → ℕ)) (i : ℕ) : col i ∈ fam B := Or.inl ⟨i, rfl⟩

theorem graph_mem_fam {B : Set (ℕ → ℕ)} {b : ℕ → ℕ} (hb : b ∈ B) : graph b ∈ fam B :=
  Or.inr ⟨b, hb, rfl⟩

theorem col_injective : Function.Injective col := by
  intro i j hij
  have : Nat.pair i 0 ∈ col j := hij ▸ ⟨0, rfl⟩
  obtain ⟨m, hm⟩ := this
  exact (Nat.pair_eq_pair.mp hm).1.symm

theorem col_ne_graph (i : ℕ) (b : ℕ → ℕ) : col i ≠ graph b := by
  intro h
  have : Nat.pair i (b i + 1) ∈ graph b := h ▸ ⟨b i + 1, rfl⟩
  obtain ⟨k, hk⟩ := this
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk
  omega

theorem graph_injective_of {b b' : ℕ → ℕ} (h : graph b = graph b') : b = b' := by
  funext k
  have : Nat.pair k (b k) ∈ graph b' := h ▸ ⟨k, rfl⟩
  obtain ⟨k', hk'⟩ := this
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk'
  exact h2.symm

theorem infinite_col (i : ℕ) : (col i).Infinite :=
  Set.infinite_range_of_injective fun _ _ h => (Nat.pair_eq_pair.mp h).2

theorem infinite_graph (b : ℕ → ℕ) : (graph b).Infinite :=
  Set.infinite_range_of_injective fun _ _ h => (Nat.pair_eq_pair.mp h).1

theorem finite_inter_col_graph (i : ℕ) (b : ℕ → ℕ) : (col i ∩ graph b).Finite := by
  refine (Set.finite_singleton (Nat.pair i (b i))).subset ?_
  rintro x ⟨⟨m, rfl⟩, k, hk⟩
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk
  simp [h2]

theorem finite_inter_col_col {i j : ℕ} (hij : i ≠ j) : (col i ∩ col j).Finite := by
  refine (Set.finite_empty).subset ?_
  rintro x ⟨⟨m, rfl⟩, m', hm'⟩
  exact hij (Nat.pair_eq_pair.mp hm').1.symm

theorem finite_inter_graph_graph {b b' : ℕ → ℕ} (h : {k | b k = b' k}.Finite) :
    (graph b ∩ graph b').Finite := by
  refine (h.image fun k => Nat.pair k (b k)).subset ?_
  rintro x ⟨⟨k, rfl⟩, k', hk'⟩
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk'
  exact ⟨_, h2.symm, rfl⟩

/-- Under finite pairwise agreement, the family is almost disjoint. -/
theorem fam_pairwise {B : Set (ℕ → ℕ)}
    (hB : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → {k | b k = b' k}.Finite) :
    (fam B).Pairwise fun A A' => (A ∩ A').Finite := by
  rintro A (⟨i, rfl⟩ | ⟨b, hb, rfl⟩) A' (⟨j, rfl⟩ | ⟨b', hb', rfl⟩) hne
  · exact finite_inter_col_col fun h => hne (h ▸ rfl)
  · exact finite_inter_col_graph i b'
  · rw [inter_comm]; exact finite_inter_col_graph j b
  · exact finite_inter_graph_graph (hB b hb b' hb' fun h => hne (h ▸ rfl))

/-! ### Non-embeddability -/

/-- The point of `ψ(fam B)` attached to the `i`-th column. -/
def colPt (B : Set (ℕ → ℕ)) (i : ℕ) : PsiSpace (fam B) :=
  PsiSpace.point ⟨col i, col_mem_fam B i⟩

/-- **Non-embedding.** If `B` is an unbounded family of monotone functions, then `ψ(fam B)`
embeds in no Hausdorff, first-countable, countably compact space. -/
theorem not_isEmbedding {B : Set (ℕ → ℕ)} (hmono : ∀ b ∈ B, Monotone b) (hunb : IsUnbounded B)
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] [FirstCountableTopology Y]
    [CountablyCompactSpace Y] (e : PsiSpace (fam B) → Y) : ¬ IsEmbedding e := by
  intro he
  -- a convergent subsequence of the column points
  obtain ⟨y, φ, hφ, hlim⟩ := SeqCompactSpace.tendsto_subseq fun i => e (colPt B i)
  obtain ⟨W, hW⟩ := (𝓝 y).exists_antitone_basis
  -- the open sets `O n`
  set O : ℕ → Set Y := fun n => interior (W n) with hO
  have hOopen : ∀ n, IsOpen (O n) := fun n => isOpen_interior
  have hOmem : ∀ n, O n ∈ 𝓝 y := fun n =>
    interior_mem_nhds.mpr (hW.toHasBasis.mem_of_mem trivial)
  -- step 7: tails of the columns along `φ` lie in `O n`
  have key : ∀ n, ∃ N, ∀ k, N ≤ k → ∃ M, ∀ m, M ≤ m →
      e (PsiSpace.nat (Nat.pair (φ k) m)) ∈ O n := by
    intro n
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually (hOmem n))
    refine ⟨N, fun k hk => ?_⟩
    have hopen : IsOpen (e ⁻¹' O n) := (hOopen n).preimage he.continuous
    have hfin := (PsiSpace.isOpen_iff.mp hopen) ⟨col (φ k), col_mem_fam B _⟩ (hN k hk)
    obtain ⟨M, hM⟩ := hfin.bddAbove
    refine ⟨M + 1, fun m hm => ?_⟩
    by_contra hnot
    have hmem : Nat.pair (φ k) m ∈ (col (φ k) \ PsiSpace.nat ⁻¹' (e ⁻¹' O n)) :=
      ⟨⟨m, rfl⟩, hnot⟩
    have := hM hmem
    have h2 := Nat.right_le_pair (φ k) m
    omega
  choose N hN using key
  have key2 : ∀ n k, ∃ M, N n ≤ k → ∀ m, M ≤ m →
      e (PsiSpace.nat (Nat.pair (φ k) m)) ∈ O n := by
    intro n k
    by_cases hk : N n ≤ k
    · obtain ⟨M, hM⟩ := hN n k hk
      exact ⟨M, fun _ => hM⟩
    · exact ⟨0, fun h => absurd h hk⟩
  choose f hf using key2
  -- step 8: the diagonal bound
  set g : ℕ → ℕ := fun k => (Finset.range (k + 1)).sup fun n => f n k with hg
  have hex : ∀ j, ∃ k, j ≤ φ k := fun j => ⟨j, hφ.id_le j⟩
  set κ : ℕ → ℕ := fun j => Nat.find (hex j) with hκ
  have hκspec : ∀ j, j ≤ φ (κ j) := fun j => Nat.find_spec (hex j)
  have hκlarge : ∀ j a, φ a < j → a < κ j := by
    intro j a hj
    by_contra hle
    have := hφ.monotone (not_lt.mp hle)
    have := hκspec j
    omega
  obtain ⟨b, hbB, hb⟩ : ∃ b ∈ B, ∃ᶠ j in atTop, g (κ j) < b j := by
    by_contra hcon
    refine hunb ⟨fun j => g (κ j), fun b hb => ?_⟩
    have h1 : ¬ ∃ᶠ j in atTop, g (κ j) < b j := fun h => hcon ⟨b, hb, h⟩
    rw [Filter.not_frequently] at h1
    exact h1.mono fun j hj => not_lt.mp hj
  have hbm := hmono b hbB
  -- infinitely many good indices
  have good : ∀ n a, ∃ k, a ≤ k ∧ n ≤ k ∧ N n ≤ k ∧ g k < b (φ k) := by
    intro n a
    obtain ⟨j, hj, hjb⟩ := frequently_atTop.mp hb (φ (max a (max n (N n))) + 1)
    have hlt : max a (max n (N n)) < κ j := hκlarge j _ (by omega)
    refine ⟨κ j, ?_, ?_, ?_, ?_⟩
    · exact (le_max_left _ _).trans hlt.le
    · exact ((le_max_left _ _).trans (le_max_right _ _)).trans hlt.le
    · exact ((le_max_right _ _).trans (le_max_right _ _)).trans hlt.le
    · exact hjb.trans_le (hbm (hκspec j))
  -- step 9: the graph point maps to `y`
  let A : fam B := ⟨graph b, graph_mem_fam hbB⟩
  have hclos : ∀ n, e (PsiSpace.point A) ∈ closure (O n) := by
    intro n
    have hcl : PsiSpace.point A ∈ closure (e ⁻¹' O n) := by
      rw [mem_closure_iff_nhds]
      intro t ht
      obtain ⟨F, hF⟩ := PsiSpace.mem_nhds_point_iff.mp ht
      obtain ⟨k, hak, hnk, hNk, hgk⟩ := good n (F.sup id + 1)
      have hfk : f n k ≤ g k :=
        Finset.le_sup (f := fun n => f n k) (Finset.mem_range.mpr (Nat.lt_succ_of_le hnk))
      have hO' := hf n k hNk (b (φ k)) (hfk.trans hgk.le)
      have hx : Nat.pair (φ k) (b (φ k)) ∈ graph b := ⟨φ k, rfl⟩
      have hxk : k ≤ Nat.pair (φ k) (b (φ k)) :=
        (hφ.id_le k).trans (Nat.left_le_pair _ _)
      have hxF : Nat.pair (φ k) (b (φ k)) ∉ F := by
        intro hxF
        have := Finset.le_sup (f := id) hxF
        simp only [id] at this
        omega
      exact ⟨PsiSpace.nat _, hF (PsiSpace.inl_mem_basic_iff.mpr ⟨hx, hxF⟩), hO'⟩
    exact map_mem_closure he.continuous hcl fun x hx => hx
  have hey : e (PsiSpace.point A) = y := by
    by_contra hne
    obtain ⟨P, P', hP, hP', hzP, hyP', hdis⟩ := t2_separation hne
    obtain ⟨n, -, hn⟩ := hW.toHasBasis.mem_iff.mp (hP'.mem_nhds hyP')
    have hsub : O n ⊆ P' := interior_subset.trans hn
    obtain ⟨x, hxP, hxO⟩ := mem_closure_iff_nhds.mp (hclos n) P (hP.mem_nhds hzP)
    exact Set.disjoint_left.mp hdis hxP (hsub hxO)
  -- step 10: a basic neighbourhood of the graph point contradicts the convergence
  obtain ⟨T, hT, hTe⟩ := he.isInducing.isOpen_iff.mp (PsiSpace.isOpen_basic A ∅)
  have hyT : y ∈ T := by
    rw [← hey]
    exact (Set.ext_iff.mp hTe (PsiSpace.point A)).mpr (PsiSpace.mem_basic A ∅)
  obtain ⟨k, hk⟩ := (hlim.eventually (hT.mem_nhds hyT)).exists
  have hmem : colPt B (φ k) ∈ PsiSpace.basic A ∅ := by
    rw [← hTe]; exact hk
  have := PsiSpace.inr_mem_basic_iff.mp hmem
  exact col_ne_graph (φ k) b (congrArg Subtype.val this)

/-! ### The weight -/

/-- A family space of an infinite-size-bounded family has a basis of at most that size. -/
theorem exists_basis_card_le {𝒜 : Set (Set ℕ)} {c : Cardinal.{0}} (hc : ℵ₀ ≤ c)
    (h𝒜 : #𝒜 ≤ c) :
    ∃ 𝔅 : Set (Set (PsiSpace 𝒜)), IsTopologicalBasis 𝔅 ∧ #𝔅 ≤ c := by
  refine ⟨range (fun n : ℕ => ({PsiSpace.nat n} : Set (PsiSpace 𝒜))) ∪
    range (fun p : 𝒜 × Finset ℕ => PsiSpace.basic p.1 p.2), ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨n, rfl⟩ | ⟨p, rfl⟩)
      · exact PsiSpace.isOpen_singleton_nat n
      · exact PsiSpace.isOpen_basic p.1 p.2
    · intro x U hxU hU
      cases x with
      | nat n =>
        exact ⟨{PsiSpace.nat n}, Or.inl ⟨n, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩
      | point A =>
        obtain ⟨F, hF⟩ := PsiSpace.exists_basic_subset hU hxU
        exact ⟨PsiSpace.basic A F, Or.inr ⟨(A, F), rfl⟩, PsiSpace.mem_basic A F, hF⟩
  · refine (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le hc ?_ ?_)
    · exact Cardinal.mk_range_le.trans (by simpa using hc)
    · refine Cardinal.mk_range_le.trans ?_
      rw [Cardinal.mk_prod, Cardinal.mk_finset_of_infinite]
      simp only [Cardinal.lift_id, Cardinal.mk_nat]
      exact Cardinal.mul_le_of_le hc h𝒜 hc

/-- There is an almost disjoint family on `ℕ` whose Mrówka space has a basis of size at most
`𝔟` and embeds in no Hausdorff, first-countable, countably compact space. -/
theorem exists_mrowka_weight_le_boundingNumber :
    ∃ 𝒜 : Set (Set ℕ), (𝒜.Pairwise fun A A' => (A ∩ A').Finite) ∧
      (∃ 𝔅 : Set (Set (PsiSpace 𝒜)), IsTopologicalBasis 𝔅 ∧ #𝔅 ≤ boundingNumber) ∧
      ∀ (Y : Type) [TopologicalSpace Y] [T2Space Y] [FirstCountableTopology Y]
        [CountablyCompactSpace Y] (e : PsiSpace 𝒜 → Y), ¬ IsEmbedding e := by
  obtain ⟨H, hH, hcH⟩ := exists_unbounded_cardinal_eq
  set B : Set (ℕ → ℕ) := code '' H with hBdef
  have hBun : IsUnbounded B := by
    rintro ⟨g, hg⟩
    refine hH ⟨g, fun h hh => ?_⟩
    exact (hg _ ⟨h, hh, rfl⟩).mono fun x hx => (le_code h x).trans hx
  have hBmono : ∀ b ∈ B, Monotone b := by
    rintro _ ⟨h, -, rfl⟩
    exact (strictMono_code h).monotone
  have hBfin : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → {k | b k = b' k}.Finite := by
    rintro _ ⟨h, -, rfl⟩ _ ⟨h', -, rfl⟩ hne
    exact finite_agree_code fun heq => hne (heq ▸ rfl)
  have hℵ : ℵ₀ ≤ boundingNumber := aleph0_lt_boundingNumber.le
  have hBcard : #B ≤ boundingNumber := hcH ▸ Cardinal.mk_image_le
  have hfam : #(fam B) ≤ boundingNumber := by
    refine (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le
      hℵ ?_ ?_)
    · exact Cardinal.mk_range_le.trans (by simpa using
        hℵ)
    · exact Cardinal.mk_image_le.trans hBcard
  refine ⟨fam B, fam_pairwise hBfin,
    exists_basis_card_le hℵ hfam, ?_⟩
  intro Y _ _ _ _ e
  exact not_isEmbedding hBmono hBun e

end TopologyByExample.MrowkaBounding
