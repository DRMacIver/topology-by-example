/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Consolidated.KorovinOrbits
public import TopologyByExample.Spaces.NovakInvolution

/-!
# Limits of disjoint sequences of ultrafilters

Let `p` and `q` be two sequences of ultrafilters on `ℕ`, each with pairwise disjoint supports, such
that no term of `p` is a term of `q`. Then the limits of `p` and `q` along the same ultrafilter are
different. The proof uses that a function on `ℕ` without fixed points moves some member of a
given ultrafilter off itself.

As a consequence a sequence in the countable power of a set `R` of fewer than `2 ^ 𝔠` nonprincipal
ultrafilters, disjoint from its image under the involution of Novák's construction, has a cluster
point whose coordinates can be added to `R` without losing this property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Filter Topology
open TopologyByExample.NovakAccumulation

namespace TopologyByExample.OpenProblems.Resolved.TwoLimits

/-! ### Functions without fixed points -/

/-- A colouring that alternates along decreasing steps. -/
private def down (g : ℕ → ℕ) (m : ℕ) : Bool := if g m < m then !(down g (g m)) else false
termination_by m

/-- A colouring that alternates along increasing steps below `n`. -/
private def up (g : ℕ → ℕ) (n m : ℕ) : Bool :=
  if m < g m ∧ g m ≤ n then !(up g n (g m)) else false
termination_by n - m

/-- A function without fixed points moves some member of an ultrafilter off itself. -/
theorem exists_free (u : Ultrafilter ℕ) {g : ℕ → ℕ} (hg : ∀ m, g m ≠ m) :
    ∃ N ∈ u, ∀ m ∈ N, g m ∉ N := by
  have key {D : Set ℕ} (hD : D ∈ u) (c : ℕ → Prop) (hc : ∀ m ∈ D, (c m ↔ ¬ c (g m))) :
      ∃ N ∈ u, ∀ m ∈ N, g m ∉ N := by
    rcases u.mem_or_compl_mem {m | c m} with h | h
    · exact ⟨_, inter_mem hD h, fun m hm hm' ↦ (hc m hm.1).mp hm.2 hm'.2⟩
    · exact ⟨_, inter_mem hD h, fun m hm hm' ↦ hm.2 ((hc m hm.1).mpr hm'.2)⟩
  rcases u.mem_or_compl_mem {m | g m < m} with h | h
  · refine key h (fun m ↦ down g m = true) fun m (hm : g m < m) ↦ ?_
    rw [down, ite_eq_left hm]
    simp
  · refine key h (fun m ↦ ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), up g n m = true)
      fun m (hm : ¬ g m < m) ↦ ?_
    have hm' : m < g m := lt_of_le_of_ne (not_lt.mp hm) (hg m).symm
    rw [← Ultrafilter.eventually_not]
    refine eventually_congr ?_
    have h1 : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), g m ≤ n :=
      (eventually_ge_atTop (g m)).filter_mono Nat.hyperfilter_le_atTop
    filter_upwards [h1] with n hn
    rw [up, ite_eq_left ⟨hm', hn⟩]
    simp

/-! ### Separating two sequences -/

/-- Two sequences with disjoint supports and without common terms are separated by one set on a
member of a given ultrafilter. -/
theorem exists_separating {u : Ultrafilter ℕ} {J : Set ℕ} (hJ : J ∈ u)
    {p q : ℕ → Ultrafilter ℕ} {A B : ℕ → Set ℕ} (hA : ∀ n ∈ J, A n ∈ p n)
    (hAd : Pairwise fun m n ↦ Disjoint (A m) (A n)) (hB : ∀ n ∈ J, B n ∈ q n)
    (hBd : Pairwise fun m n ↦ Disjoint (B m) (B n)) (hpq : ∀ n, p n ≠ q n) :
    ∃ S : Set ℕ, (∀ᶠ n in (u : Filter ℕ), S ∈ p n) ∧ ∀ᶠ n in (u : Filter ℕ), S ∉ q n := by
  classical
  have hS (n : ℕ) : ∃ S, S ∈ p n ∧ S ∉ q n := by
    by_contra! h
    exact hpq n (Ultrafilter.eq_of_le fun S hS ↦ by
      by_contra hn
      exact Ultrafilter.compl_mem_iff_notMem.mp
        (h _ (Ultrafilter.compl_mem_iff_notMem.mpr hn)) hS)
  choose S hSp hSq using hS
  -- a function without fixed points which records the member of a disjoint family in `r m`
  have hfun (r : ℕ → Ultrafilter ℕ) (C : ℕ → Set ℕ)
      (hC : Pairwise fun m n ↦ Disjoint (C m) (C n)) (hr : ∀ m, C m ∉ r m) :
      ∃ g : ℕ → ℕ, (∀ m, g m ≠ m) ∧ ∀ m n, C n ∈ r m → g m = n := by
    refine ⟨fun m ↦ if h : ∃ n, C n ∈ r m then h.choose else m + 1, fun m ↦ ?_, fun m n h ↦ ?_⟩
    · by_cases h : ∃ n, C n ∈ r m
      · simp only [dite_eq_left h]
        intro he
        have := h.choose_spec
        rw [he] at this
        exact hr m this
      · simp only [dite_eq_right h]
        omega
    · have h' : ∃ n, C n ∈ r m := ⟨n, h⟩
      simp only [dite_eq_left h']
      by_contra hne
      obtain ⟨x, hx, hx'⟩ := Ultrafilter.nonempty_of_mem (inter_mem h'.choose_spec h)
      exact disjoint_left.mp (hC hne) hx hx'
  obtain ⟨g, hg, hgA⟩ := hfun q (fun n ↦ A n ∩ S n)
    (fun m n h ↦ (hAd h).mono inter_subset_left inter_subset_left)
    fun m h ↦ hSq m (mem_of_superset h inter_subset_right)
  obtain ⟨h, hh, hhB⟩ := hfun p (fun n ↦ B n ∩ (S n)ᶜ)
    (fun m n h ↦ (hBd h).mono inter_subset_left inter_subset_left)
    fun m h ↦ (Ultrafilter.compl_mem_iff_notMem.mp (mem_of_superset h inter_subset_right)) (hSp m)
  obtain ⟨N₁, hN₁, h₁⟩ := exists_free u hg
  obtain ⟨N₂, hN₂, h₂⟩ := exists_free u hh
  let N := J ∩ (N₁ ∩ N₂)
  have hN : N ∈ u := inter_mem hJ (inter_mem hN₁ hN₂)
  let A' (n : ℕ) : Set ℕ := A n ∩ S n
  let B' (n : ℕ) : Set ℕ := B n ∩ (S n)ᶜ
  have hB' {m n : ℕ} (hm : m ∈ N) (hn : n ∈ N) : (B' m)ᶜ ∈ p n :=
    Ultrafilter.compl_mem_iff_notMem.mpr fun hmem ↦ h₂ n hn.2.2 (hhB n m hmem ▸ hm.2.2)
  have hA' {m n : ℕ} (hm : m ∈ N) (hn : n ∈ N) : (A' m)ᶜ ∈ q n :=
    Ultrafilter.compl_mem_iff_notMem.mpr fun hmem ↦ h₁ n hn.2.1 (hgA n m hmem ▸ hm.2.1)
  refine ⟨⋃ n ∈ N, A' n ∩ ⋂ i ∈ {i | i ≤ n ∧ i ∈ N}, (B' i)ᶜ, ?_, ?_⟩
  · filter_upwards [hN] with n hn
    refine mem_of_superset (inter_mem (inter_mem (hA n hn.1) (hSp n)) ?_)
      (subset_biUnion_of_mem (u := fun n ↦ A' n ∩ ⋂ i ∈ {i | i ≤ n ∧ i ∈ N}, (B' i)ᶜ) hn)
    exact (biInter_mem ((finite_Iic n).subset (t := {i | i ≤ n ∧ i ∈ N}) fun i hi ↦ hi.1)).mpr
      fun i hi ↦ hB' hi.2 hn
  · filter_upwards [hN] with m hm hmem
    have hB'' : B' m ∈ q m := inter_mem (hB m hm.1) (Ultrafilter.compl_mem_iff_notMem.mpr (hSq m))
    have hT : (⋂ i ∈ {i | i ≤ m ∧ i ∈ N}, (A' i)ᶜ) ∈ q m :=
      (biInter_mem ((finite_Iic m).subset (t := {i | i ≤ m ∧ i ∈ N}) fun i hi ↦ hi.1)).mpr
        fun i hi ↦ hA' hi.2 hm
    obtain ⟨x, hx, hxB, hxT⟩ := Ultrafilter.nonempty_of_mem (inter_mem hmem (inter_mem hB'' hT))
    obtain ⟨n, hn, hxA, hxn⟩ := mem_iUnion₂.mp hx
    rcases le_total n m with h3 | h3
    · exact mem_iInter₂.mp hxT n ⟨h3, hn⟩ hxA
    · exact mem_iInter₂.mp hxn m ⟨h3, hm⟩ hxB

/-! ### Cluster points -/

open NovakInvolution

open OpenProblems.Solutions.KorovinOrbits OpenProblems.Solutions.KorovinOrbits.BetaAvoid

/-- A sequence in the countable power of a small set `R` has a cluster point whose coordinates can
be added to `R` while keeping `R` disjoint from its image. -/
theorem exists_cluster {R : Set (Ultrafilter ℕ)} (hc : #R < κ) (hR : ∀ x ∈ R, x ∉ principals)
    (hd : ∀ x ∈ R, ∀ y ∈ R, x ≠ extension y) {s : ℕ → ℕ → Ultrafilter ℕ} (hs : ∀ n k, s n k ∈ R) :
    ∃ y : ℕ → Ultrafilter ℕ, MapClusterPt y atTop s ∧ (∀ k, y k ∉ principals) ∧
      (∀ k, ∀ x ∈ R, y k ≠ extension x) ∧ ∀ k l, y k ≠ extension (y l) := by
  let t : ℕ → ℕ → Ultrafilter ℕ := s ∘ pick s
  obtain ⟨y, hy, hyD⟩ := exists_mapClusterPt_avoiding t (principals ∪ extension '' R)
    ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_kappa.le
      ((le_aleph0_iff_set_countable.mpr principals_countable).trans_lt aleph0_lt_kappa)
      (mk_image_le.trans_lt hc)))
  have h1 (k : ℕ) : y k ∉ principals ∧ ∀ x ∈ R, y k ≠ extension x := by
    rcases hyD k with ⟨n, hn⟩ | h
    · have h2 : y k ∈ R := hn ▸ hs _ _
      exact ⟨hR _ h2, fun x hx ↦ hd _ h2 x hx⟩
    · exact ⟨fun h2 ↦ h (Or.inl h2), fun x hx h2 ↦ h (Or.inr ⟨x, hx, h2.symm⟩)⟩
  refine ⟨y, hy.of_comp (pick_strictMono s).tendsto_atTop, fun k ↦ (h1 k).1, fun k ↦ (h1 k).2,
    fun k l hkl ↦ ?_⟩
  obtain ⟨u, hu, hut⟩ := mapClusterPt_iff_ultrafilter.mp hy
  have hlim (k : ℕ) {S : Set ℕ} (hS : S ∈ y k) : ∀ᶠ n in (u : Filter ℕ), S ∈ t n k :=
    (tendsto_pi_nhds.mp hut k).eventually ((ultrafilter_isOpen_basic S).mem_nhds hS)
  have hmem (k : ℕ) {S : Set ℕ} (h : ∀ᶠ n in (u : Filter ℕ), S ∈ t n k) : S ∈ y k := by
    by_contra hn
    obtain ⟨n, h2, h3⟩ := (h.and (hlim k (Ultrafilter.compl_mem_iff_notMem.mpr hn))).exists
    exact Ultrafilter.compl_mem_iff_notMem.mp h3 h2
  have hJ (k : ℕ) : {n | pick s n ∈ (chain s k).val} ∈ u := by
    refine hu (mem_of_superset (Ici_mem_atTop k) fun n hn ↦ ?_)
    exact chain_antitone s hn (pick_mem s n)
  -- a coordinate which is constant takes a value in `R`
  have hconst (k : ℕ) {c : Ultrafilter ℕ} (h : ∀ n ∈ (chain s k).val, s n k = c) : y k ∈ R := by
    have h2 : c = y k := Ultrafilter.eq_of_le fun S hS ↦ by
      obtain ⟨n, h3, h4⟩ := ((hlim k hS).and (hJ k)).exists
      have h5 : t n k = c := h _ h4
      exact h5 ▸ h3
    rw [← h2, ← h _ (pick_mem s k)]
    exact hs _ _
  rcases chain_tame s k with ⟨c, hk⟩ | ⟨A, hA, hAd⟩
  · refine (h1 l).2 _ (hconst k hk) ?_
    rw [hkl, extension_involutive]
  rcases chain_tame s l with ⟨c, hl⟩ | ⟨B, hB, hBd⟩
  · exact (h1 k).2 _ (hconst l hl) hkl
  have hinj := (pick_strictMono s).injective
  obtain ⟨S, h2, h3⟩ := exists_separating (inter_mem (hJ k) (hJ l))
    (p := fun n ↦ t n k) (q := fun n ↦ extension (t n l)) (A := fun n ↦ A (pick s n))
    (B := fun n ↦ swap ⁻¹' B (pick s n)) (fun n hn ↦ hA _ hn.1) (fun m n h ↦ hAd (hinj.ne h))
    (fun n hn ↦ by
      change swap ⁻¹' (swap ⁻¹' B (pick s n)) ∈ t n l
      rw [← preimage_comp, swap_involutive.comp_self]
      exact hB _ hn.2)
    (fun m n h ↦ (hBd (hinj.ne h)).preimage _) (fun n ↦ hd _ (hs _ _) _ (hs _ _))
  have h4 : S ∈ extension (y l) := hkl ▸ hmem k h2
  obtain ⟨n, h5, h6⟩ := ((hlim l (S := swap ⁻¹' S) h4).and h3).exists
  exact h6 h5

end TopologyByExample.OpenProblems.Resolved.TwoLimits
